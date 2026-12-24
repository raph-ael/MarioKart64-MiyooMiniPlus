#!/bin/bash
# package.sh <version>   Packs miyoo/out/MarioKart64-MiyooMiniPlus-<version>.zip, laid out like the SD card
set -e
M=$(cd "$(dirname "$0")" && pwd); W=$M/work; V=${1:?version missing, for example 1.0}
P=$W/package; G=$P/Roms/PORTS/Games/MarioKart64; Z=$M/out/MarioKart64-MiyooMiniPlus-$V.zip
rm -rf "$P"; mkdir -p "$G/licenses" "$G/include" "$P/Roms/PORTS/Shortcuts/Platform" "$P/Roms/PORTS/Imgs" "$M/out"
python3 "$M/tools/strip.py" "$W/build-arm/Spaghettify" "$G/Spaghettify"
python3 "$M/tools/strip.py" "$W/build-mkassets-arm/torch" "$G/mkassets"
cp "$W/build-arm/spaghetti.o2r" "$M/onion/start.sh" "$M/../config.yml" "$G/"
cp -r "$M/../yamls" "$M/../meta" "$G/"; cp "$M/../include/defines.h" "$G/include/"   # what mkassets needs to know about the ROM
cp "$M/onion/MarioKart64.port" "$P/Roms/PORTS/Shortcuts/Platform/"
cp "$M/onion/MarioKart64.png" "$P/Roms/PORTS/Imgs/"
chmod +x "$G/Spaghettify" "$G/mkassets" "$G/start.sh"

L=$G/licenses; D=$W/build-arm/_deps; S=$W/src
cp "$M/../THIRD_PARTY.md" "$L/"
cp "$M/../libultraship/LICENSE" "$L/libultraship.txt"; cp "$M/../libultraship/src/fast/LICENSE.txt" "$L/fast3d.txt"
cp "$M/../torch/LICENSE" "$L/Torch.txt"; sed -n '1,/^#pragma once/p' "$M/../torch/lib/CLI11.hpp" > "$L/CLI11.txt"
sed -n "1,/\*\/$/p" "$D/sse2neon/sse2neon.h" > "$L/sse2neon.txt"
for n in SDL2/LICENSE.txt libzip/LICENSE ogg/COPYING vorbis/COPYING tinyxml2/LICENSE.txt spdlog/LICENSE zlib/LICENSE libgfxd/LICENSE \
         json/LICENSE.MIT yaml-cpp/LICENSE imgui/LICENSE.txt prism/LICENSE dr_libs/LICENSE threadpool/LICENSE.txt \
         tomlplusplus/LICENSE monocypher/LICENCE.md; do cp "$S/$n" "$L/${n%%/*}.txt"; done
cp "$W/ziglang/ziglang/lib/libcxx/LICENSE.TXT" "$L/libcxx.txt"; cp "$M/onion/GPL-3.0.txt" "$L/mkassets-GPL-3.0.txt"

python3 "$M/tools/pack.py" "$P" "$Z"
python3 "$M/check-no-gamedata.py" --zip "$Z" || { rm -f "$Z"; exit 1; }
! grep -aq "$HOME" "$G/Spaghettify" "$G/mkassets" || { echo "the programs contain the path of your home folder"; rm -f "$Z"; exit 1; }
ls -l "$Z"; sha256sum "$Z"
