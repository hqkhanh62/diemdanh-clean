#!/usr/bin/env bash
set -euo pipefail

# Audit Git history for exact names and email addresses before making a repository public.
# This script is read-only and never rewrites history.

usage() {
  cat <<'USAGE'
Usage:
  audit-git-history-privacy.sh [options]

Options:
  --names-file FILE       UTF-8 file containing one sensitive name per line.
                          A simple CSV with a "Họ và tên" column is also accepted.
  --pattern REGEX         Additional regular expression to search for. Repeatable.
  --allow-email REGEX     Email regex to ignore. Repeatable; exact or partial regex.
  --include-unreachable   Also inspect unreachable commit objects reported by git fsck.
  --skip-content          Skip historical file contents and scan metadata only.
  --skip-metadata         Skip author/committer metadata and scan file contents only.
  -h, --help              Show this help.

Exit status:
  0  No findings.
  1  One or more possible names/emails were found.
  2  Invalid arguments or repository/input error.

Examples:
  ./scripts/audit-git-history-privacy.sh \
    --names-file /path/to/names.txt

  # CI without storing real names in the public repository:
  ./scripts/audit-git-history-privacy.sh \
    --pattern 'Nguyễn[[:space:]]+[[:upper:]][^,;]{1,60}'

  ./scripts/audit-git-history-privacy.sh \
    --names-file /path/to/danh_sach.csv \
    --allow-email '^[0-9]+\+[^@]+@users\.noreply\.github\.com$'
USAGE
}

ROOT=""
NAMES_FILE=""
INCLUDE_UNREACHABLE=false
SKIP_CONTENT=false
SKIP_METADATA=false
PATTERNS=()
ALLOW_EMAILS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --names-file)
      [[ $# -ge 2 ]] || { echo "Lỗi: --names-file cần FILE." >&2; exit 2; }
      NAMES_FILE="$2"; shift 2 ;;
    --pattern)
      [[ $# -ge 2 ]] || { echo "Lỗi: --pattern cần REGEX." >&2; exit 2; }
      PATTERNS+=("$2"); shift 2 ;;
    --allow-email)
      [[ $# -ge 2 ]] || { echo "Lỗi: --allow-email cần REGEX." >&2; exit 2; }
      ALLOW_EMAILS+=("$2"); shift 2 ;;
    --include-unreachable) INCLUDE_UNREACHABLE=true; shift ;;
    --skip-content) SKIP_CONTENT=true; shift ;;
    --skip-metadata) SKIP_METADATA=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Lỗi: tùy chọn không hợp lệ: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ -n "$NAMES_FILE" && ! -f "$NAMES_FILE" ]]; then
  echo "Lỗi: không tìm thấy names file: $NAMES_FILE" >&2
  exit 2
fi
if [[ -z "$NAMES_FILE" && ${#PATTERNS[@]} -eq 0 ]]; then
  echo "Lỗi: cần --names-file hoặc ít nhất một --pattern." >&2
  usage >&2
  exit 2
fi
if [[ "$SKIP_CONTENT" == true && "$SKIP_METADATA" == true ]]; then
  echo "Lỗi: không thể đồng thời bỏ qua content và metadata." >&2
  exit 2
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "Lỗi: thư mục hiện tại không phải Git repository." >&2
  exit 2
}
cd "$ROOT"

# Read names safely. For CSV input, use the second column and skip the header.
NAMES=()
if [[ -n "$NAMES_FILE" ]]; then
mapfile -t NAMES < <(python3 - "$NAMES_FILE" <<'PY'
import csv
import sys
from pathlib import Path

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8-sig")
rows = list(csv.reader(text.splitlines()))
if not rows:
    raise SystemExit(0)

header = [cell.strip().lower() for cell in rows[0]]
name_index = next((i for i, cell in enumerate(header) if cell in {"họ và tên", "ho va ten", "name", "full name"}), None)
if name_index is not None:
    rows = rows[1:]
else:
    # Plain text: one name per line. If it looks like a one-column CSV, use it as-is.
    name_index = 0

for row in rows:
    if len(row) <= name_index:
        continue
    value = row[name_index].strip()
    if value and value.lower() not in {"họ và tên", "ho va ten", "name", "full name"}:
        print(value)
PY
)
fi

if [[ ${#NAMES[@]} -eq 0 ]]; then
  echo "Cảnh báo: names file không có tên nào để kiểm tra." >&2
fi

mapfile -t OBJECTS < <(git rev-list --all 2>/dev/null)
if [[ "$INCLUDE_UNREACHABLE" == true ]]; then
  while read -r object _; do
    [[ -n "$object" ]] && OBJECTS+=("$object")
  done < <(git fsck --full --no-reflogs --unreachable 2>/dev/null | awk '$2 == "commit" {print $3}')
fi

if [[ ${#OBJECTS[@]} -eq 0 ]]; then
  echo "Lỗi: không tìm thấy commit nào để quét." >&2
  exit 2
fi

EMAIL_REGEX='[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}'
FINDINGS=()
SEEN_FINDINGS_FILE="$(mktemp)"
trap 'rm -f "$SEEN_FINDINGS_FILE"' EXIT

record() {
  local line="$1"
  if ! grep -Fqx -- "$line" "$SEEN_FINDINGS_FILE"; then
    printf '%s\n' "$line" >> "$SEEN_FINDINGS_FILE"
    FINDINGS+=("$line")
  fi
}

email_allowed() {
  local email="$1"
  local regex
  for regex in "${ALLOW_EMAILS[@]}"; do
    if [[ "$email" =~ $regex ]]; then
      return 0
    fi
  done
  return 1
}

if [[ "$SKIP_METADATA" == false ]]; then
  while IFS=$'\t' read -r commit author_email committer_email author_name committer_name; do
    [[ -n "$commit" ]] || continue
    for item in "$author_email" "$committer_email"; do
      if [[ "$item" =~ $EMAIL_REGEX ]] && ! email_allowed "$item"; then
        record "metadata email | $commit | $item"
      fi
    done
    for name in "${NAMES[@]}"; do
      if [[ -n "$name" && ( "$author_name" == *"$name"* || "$committer_name" == *"$name"* ) ]]; then
        record "metadata name | $commit | $name"
      fi
    done
  done < <(git log --all --format='%H%x09%ae%x09%ce%x09%an%x09%cn')
fi

if [[ "$SKIP_CONTENT" == false ]]; then
  for commit in "${OBJECTS[@]}"; do
    for name in "${NAMES[@]}"; do
      [[ -n "$name" ]] || continue
      while IFS= read -r match; do
        record "content name | $match"
      done < <(git grep -nI -F -- "$name" "$commit" -- 2>/dev/null || true)
    done

    while IFS= read -r match; do
      [[ -n "$match" ]] || continue
      email="$(printf '%s\n' "$match" | grep -Eo "$EMAIL_REGEX" | head -n1 || true)"
      if [[ -n "$email" ]] && ! email_allowed "$email"; then
        record "content email | $match"
      fi
    done < <(git grep -nI -E -- "$EMAIL_REGEX" "$commit" -- 2>/dev/null || true)

    for regex in "${PATTERNS[@]}"; do
      while IFS= read -r match; do
        record "custom pattern | $regex | $match"
      done < <(git grep -nI -E -- "$regex" "$commit" -- 2>/dev/null || true)
    done
  done
fi

if [[ ${#FINDINGS[@]} -gt 0 ]]; then
  echo "PHÁT HIỆN DỮ LIỆU CÓ THỂ NHẠY CẢM TRONG GIT HISTORY:"
  printf ' - %s\n' "${FINDINGS[@]}"
  echo
  echo "Hãy xóa dữ liệu khỏi toàn bộ history hoặc tạo snapshot sạch trước khi public."
  exit 1
fi

echo "OK: không tìm thấy họ tên/email theo các tiêu chí đã cung cấp trong Git history."
exit 0
