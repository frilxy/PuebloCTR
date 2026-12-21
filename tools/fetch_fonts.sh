#!/bin/bash
# The Noto faces tools/ui_assets.py and tools/cia_assets.py draw with (SIL Open Font License 1.1:
# licenses/OFL-1.1.txt), from notofonts/noto-cjk, checked by sha256, into build/fonts:
# Noto Serif JP (Serif2.003) for the Latin and Japanese texts, Noto Sans SC (Sans2.004) for the simplified Chinese ones
# (the JP subsets lack many of their characters).
# Only needed to change the committed pictures (the build does not use them):
#   tools/fetch_fonts.sh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build/fonts
cd build/fonts
for f in JP/NotoSerifJP-Regular.otf JP/NotoSerifJP-SemiBold.otf JP/NotoSerifJP-Black.otf; do
  b=${f#*/}
  [ -f "$b" ] || curl -fL --retry 3 -o "$b" "https://github.com/notofonts/noto-cjk/raw/Serif2.003/Serif/SubsetOTF/$f"
done
for f in SC/NotoSansSC-Regular.otf SC/NotoSansSC-Medium.otf SC/NotoSansSC-Black.otf; do
  b=${f#*/}
  [ -f "$b" ] || curl -fL --retry 3 -o "$b" "https://github.com/notofonts/noto-cjk/raw/Sans2.004/Sans/SubsetOTF/$f"
done
sha256sum -c - <<'SUMS'
2c9a12dbd4f2408c4610c7ee84a108b62d7236c3775baed618c64d9cb44b2f04  NotoSerifJP-Regular.otf
116d06c2b11ceba33ccb3f8c9eb1c86aba3d5761a1199fd37f74e83365e7a53d  NotoSerifJP-SemiBold.otf
b7197366b775ccb6cd3473b7b09f2c5759a2fdfdbfedf975029203828d0ad386  NotoSerifJP-Black.otf
faa6c9df652116dde789d351359f3d7e5d2285a2b2a1f04a2d7244df706d5ea9  NotoSansSC-Regular.otf
7633f5a016d4dd95e685a69633d818aabc4644c4b08e26bd35b1b30c45ed5dda  NotoSansSC-Medium.otf
ccb496022356b7dd14d117538a472ae40feff8f6e8f3fe8bffc5616785d2f3f9  NotoSansSC-Black.otf
SUMS
