#!/bin/bash
# build.sh arm|host|prof|asan            Builds the game with the software renderer; result: miyoo/work/build-<kind>/Spaghettify
# build.sh mkassets-arm|mkassets-host    Builds the ROM converter; result: miyoo/work/build-mkassets-<kind>/torch
M=$(cd "$(dirname "$0")" && pwd); W=$M/work; T=${1:-arm}; B=$W/build-$T; D=${T#mkassets-}; X=(); SRC=$M/..; OUT=Spaghettify; LIBS="imgui threadpool prism monocypher dr_libs tomlplusplus"; export PATH=$W/bin:$PATH
case $T in
    arm) X=(-DCMAKE_TOOLCHAIN_FILE="$M/miyoo.toolchain.cmake" -DMIYOO=ON) ;;
    host) ;;
    mkassets-*)
        [ "$D" = arm ] && X=(-DCMAKE_TOOLCHAIN_FILE="$M/miyoo.toolchain.cmake")
        SRC=$M/../torch; OUT=torch; X+=(-DBUILD_STORMLIB=OFF -DBUILD_SM64=OFF -DBUILD_SF64=OFF -DBUILD_FZERO=OFF -DBUILD_MARIO_ARTIST=OFF)
        LIBS="yaml-cpp spdlog tinyxml2 libgfxd" ;;
    prof) D=host; X=(-DSOFT_PROFILE=ON) ;;
    asan) D=host; X=(-DCMAKE_EXE_LINKER_FLAGS=-fsanitize=address); export CFLAGS="-fsanitize=address -fsanitize-recover=address -g1"; export CXXFLAGS=$CFLAGS ;;
    *) echo "unknown kind: $T"; exit 1 ;;
esac
[ -f "$W/deps-$D/lib/libSDL2.a" ] || { echo "run miyoo/setup.sh $D first"; exit 1; }
for d in $LIBS; do X+=("-DFETCHCONTENT_SOURCE_DIR_$(echo $d | tr a-z A-Z)=$W/src/$d"); done
mkdir -p "$W/log"
if [ ! -f "$B/build.ninja" ]; then
    cmake -S "$SRC" -B "$B" -G Ninja "${X[@]}" -DUSE_SOFTRAST=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH="$W/deps-$D" \
        -DCMAKE_POLICY_VERSION_MINIMUM=3.5 > "$W/log/$T.cfg.log" 2>&1 || { tail -30 "$W/log/$T.cfg.log"; exit 1; }
fi
ninja -C "$B" -k 30 -j"${J:-4}" $OUT > "$W/log/$T.log" 2>&1; r=$?
grep -E 'error:|undefined (reference|symbol)|FAILED' "$W/log/$T.log" | sort | uniq -c | sort -rn | head -40
tail -1 "$W/log/$T.log"
# Files made by the SpaghettiKart project (fonts, shaders, its own track), nothing from the game
[ $r = 0 ] && [ $OUT = Spaghettify ] && python3 "$M/tools/pack.py" "$SRC/assets" "$B/spaghetti.o2r"
exit $r
