#!/usr/bin/env bash
# Installs colabp + colabstatus into ~/.local/bin (override with PREFIX=/some/bin).
set -euo pipefail
dest="${PREFIX:-$HOME/.local/bin}"
here="$(cd "$(dirname "$0")" && pwd)"

if ! command -v colab >/dev/null; then
  echo "Installing google-colab-cli (needs uv)..."
  uv tool install google-colab-cli --with keyrings-alt
fi

# colabstatus imports colab_cli, so run it with colab-cli's own interpreter.
py="$(uv tool dir)/google-colab-cli/bin/python"
[[ -x "$py" ]] || { echo "colab-cli python not found at $py" >&2; exit 1; }

mkdir -p "$dest"
install -m 755 "$here/colabp" "$dest/colabp"
sed "1s|.*|#!$py|" "$here/colabstatus" > "$dest/colabstatus"
chmod 755 "$dest/colabstatus"
echo "Installed colabp and colabstatus to $dest"
