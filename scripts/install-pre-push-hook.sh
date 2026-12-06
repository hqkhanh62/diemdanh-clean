#!/usr/bin/env bash
set -euo pipefail

# Install a local-only pre-push hook. The hook itself lives in .git/hooks
# and is deliberately not committed to the repository.

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || {
  echo "Lỗi: thư mục hiện tại không phải Git repository." >&2
  exit 1
}
HOOK_DIR="$(git -C "$ROOT" rev-parse --git-path hooks)"
HOOK_PATH="$HOOK_DIR/pre-push"
mkdir -p "$HOOK_DIR"

if [[ -f "$HOOK_PATH" ]] && ! grep -q 'DIEMDANH PRIVACY PRE-PUSH HOOK' "$HOOK_PATH"; then
  backup="$HOOK_PATH.backup.$(date +%Y%m%d%H%M%S)"
  cp "$HOOK_PATH" "$backup"
  echo "Đã sao lưu pre-push hook hiện tại tại: $backup"
fi

cat > "$HOOK_PATH" <<'HOOK'
#!/usr/bin/env bash
set -euo pipefail
# DIEMDANH PRIVACY PRE-PUSH HOOK

remote_name="${1:-}"
remote_url="${2:-}"

if [[ "$remote_url" == *github.com* || "$remote_name" == "github" ]]; then
  cat >&2 <<'MESSAGE'
Push bị chặn để bảo vệ dữ liệu cá nhân.

Không được dùng git push trực tiếp lên GitHub từ working tree local/Webdev,
vì working tree này có thể chứa họ tên thật.

Hãy dùng snapshot ẩn danh:
  ./scripts/push-github-anonymized.sh

Hook này có thể bị bỏ qua bằng git push --no-verify, nhưng không nên làm vậy.
MESSAGE
  exit 1
fi

# Push tới remote Webdev/local được phép.
exit 0
HOOK

chmod +x "$HOOK_PATH"
echo "Đã cài privacy pre-push hook: $HOOK_PATH"
echo "GitHub push trực tiếp sẽ bị chặn; remote không phải GitHub vẫn được phép."
