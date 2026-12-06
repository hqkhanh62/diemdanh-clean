#!/usr/bin/env bash
set -euo pipefail

# Push a privacy-safe, history-free snapshot to GitHub.
# The local/Webdev working tree is never modified and is never pushed directly.
# Use --dry-run --output-dir sanitized to prepare a build artifact in CI.

PUSH=true
OUTPUT_DIR=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) PUSH=false; shift ;;
    --output-dir)
      [[ $# -ge 2 ]] || { echo "Lỗi: --output-dir cần một thư mục." >&2; exit 1; }
      OUTPUT_DIR="$2"; shift 2 ;;
    *) echo "Cách dùng: $0 [--dry-run] [--output-dir DIR]" >&2; exit 1 ;;
  esac
done

ROOT="$(git rev-parse --show-toplevel)"
REMOTE="${GITHUB_ANON_REMOTE:-github}"
BRANCH="${GITHUB_ANON_BRANCH:-main}"
SOURCE_REF="${GITHUB_ANON_SOURCE_REF:-HEAD}"
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/diemdanh-anon.XXXXXX")"
trap 'rm -rf "$TMP_DIR"' EXIT

if [[ "$OUTPUT_DIR" != /* && -n "$OUTPUT_DIR" ]]; then
  OUTPUT_DIR="$ROOT/$OUTPUT_DIR"
fi

if [[ "$(git -C "$ROOT" status --porcelain)" != "" ]]; then
  echo "Lỗi: working tree chưa sạch. Hãy commit thay đổi trước khi chạy script." >&2
  exit 1
fi

if [[ "$PUSH" == true ]]; then
  if ! git -C "$ROOT" remote get-url "$REMOTE" >/dev/null 2>&1; then
    echo "Lỗi: không tìm thấy git remote '$REMOTE'." >&2
    echo "Thêm remote bằng: git remote add $REMOTE https://github.com/<owner>/<repo>.git" >&2
    exit 1
  fi
  REMOTE_URL="$(git -C "$ROOT" remote get-url "$REMOTE")"
fi
git -C "$ROOT" archive "$SOURCE_REF" | tar -x -C "$TMP_DIR"

python3 - "$TMP_DIR" <<'PY'
from pathlib import Path
import json
import re
import sys

root = Path(sys.argv[1])
app = root / "app.js"
source = app.read_text(encoding="utf-8")
match = re.search(r"const defaultPeople=(\[.*?\]);", source)
if not match:
    raise SystemExit("Không tìm thấy defaultPeople trong app.js")

people = json.loads(match.group(1))
if not people or len({p["id"] for p in people}) != len(people):
    raise SystemExit("Roster có ID trùng hoặc rỗng")
if any(not isinstance(p.get("id"), int) or not isinstance(p.get("name"), str) for p in people):
    raise SystemExit("Roster có cấu trúc không hợp lệ")

# A GitHub snapshot may already be anonymized. Do not treat its stable
# TV-### labels as original PII during the idempotent CI dry-run.
original_names = [
    p["name"] for p in people
    if not re.fullmatch(r"TV-\d{3}", p["name"])
]
anonymized = [{"id": p["id"], "name": f"TV-{p['id']:03d}"} for p in people]
replacement = "const defaultPeople=" + json.dumps(anonymized, ensure_ascii=False, separators=(",", ":")) + ";"
app.write_text(source[:match.start()] + replacement + source[match.end():], encoding="utf-8")

index = root / "index.html"
if index.exists():
    index.write_text(index.read_text(encoding="utf-8").replace("Họ và tên", "Mã thành viên"), encoding="utf-8")

for path in root.rglob("*"):
    if not path.is_file() or ".git" in path.parts or path == app:
        continue
    try:
        text = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    changed = text
    for person in people:
        changed = changed.replace(person["name"], f"TV-{person['id']:03d}")
    if changed != text:
        path.write_text(changed, encoding="utf-8")

remaining = []
for path in root.rglob("*"):
    if not path.is_file() or ".git" in path.parts:
        continue
    try:
        text = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    for name in original_names:
        if name in text:
            remaining.append(f"{path.relative_to(root)}: {name}")
if remaining:
    raise SystemExit("Phát hiện dữ liệu tên chưa ẩn danh:\n" + "\n".join(remaining))

print(f"Anonymized {len(people)} roster entries")
PY

node --check "$TMP_DIR/app.js"
node --check "$TMP_DIR/service-worker.js"
python3 -m json.tool "$TMP_DIR/manifest.webmanifest" >/dev/null

if [[ -n "$OUTPUT_DIR" ]]; then
  rm -rf "$OUTPUT_DIR"
  mkdir -p "$OUTPUT_DIR"
  cp -a "$TMP_DIR"/. "$OUTPUT_DIR"/
  echo "Đã tạo snapshot ẩn danh tại $OUTPUT_DIR"
fi

if [[ "$PUSH" != true ]]; then
  echo "Dry-run: không push lên GitHub"
  exit 0
fi

cd "$TMP_DIR"
git init -q
git add .
git commit -q -m "Privacy-safe anonymized GitHub snapshot"
git branch -M "$BRANCH"
git remote add push-target "$REMOTE_URL"
git push --force push-target "$BRANCH:$BRANCH"

ANON_COMMIT="$(git rev-parse HEAD)"
echo "Đã push snapshot ẩn danh lên $REMOTE_URL"
echo "Nhánh: $BRANCH"
echo "Commit: $ANON_COMMIT"
