#!/usr/bin/env bash
# Installer tenun-pm (process manager Tenun, ala PM2).
#   curl -fsSL https://raw.githubusercontent.com/TenunLang/tenun-pm/main/install.sh | bash
set -euo pipefail

REPO="TenunLang/tenun-pm"
SRC="https://raw.githubusercontent.com/$REPO/main/bin/tenun-pm"

# root -> /usr/local/bin ; non-root -> ~/.local/bin
if [ "$(id -u)" = "0" ]; then DEST=/usr/local/bin; else DEST="$HOME/.local/bin"; mkdir -p "$DEST"; fi
BIN="$DEST/tenun-pm"

echo "[tenun-pm] unduh -> $BIN"
curl -fsSL "$SRC" -o "$BIN"
chmod +x "$BIN"

echo "[tenun-pm] terpasang: $BIN"
case ":$PATH:" in
  *":$DEST:"*) ;;
  *) echo "      catatan: $DEST belum di PATH. Tambah: export PATH=\"$DEST:\$PATH\"";;
esac
echo
echo "Pakai:"
echo "  tenun-pm start index.tenun --name toko --cwd /www/wwwroot/toko --port 8080"
echo "  tenun-pm list ; tenun-pm logs toko -f ; tenun-pm restart toko"
echo "  tenun-pm save && tenun-pm startup   # autostart saat boot"
