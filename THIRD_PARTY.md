# Third-party software

The licence texts are part of every release (folder `licenses`).

## Contained in this repository

| Part | Origin | Licence |
|---|---|---|
| SpaghettiKart (everything not listed below, changed) | [HarbourMasters/SpaghettiKart](https://github.com/HarbourMasters/SpaghettiKart) `ce0f9358` | **none stated** by the project |
| `libultraship/` (changed) | [Kenix3/libultraship](https://github.com/Kenix3/libultraship) `60c9bb71` | MIT, `libultraship/LICENSE` |
| `libultraship/src/fast/` (changed) | Emill, MaikelChan | MIT, `LICENSE.txt` in that folder |
| `torch/` (changed) | [HarbourMasters/Torch](https://github.com/HarbourMasters/Torch) `2d474ddb` | MIT, `torch/LICENSE` |
| `torch/lib/hj/sha1.h` | Mike Tzou (Chocobo1) | **GPL-3.0-or-later** |
| `torch/lib/CLI11.hpp` | University of Cincinnati, Henry Schreiner | BSD-3-Clause |
| other files in `torch/lib/` | see the head of each file | MIT, zlib, public domain |

The software renderer (`gfx_soft*`) is released under the MIT licence like libultraship, the files in `miyoo/` under CC0 1.0.

Because of `sha1.h`, the finished program `mkassets` is distributed under the GPL, version 3 or later. Its complete source is `torch/` in this repository, built with `miyoo/setup.sh` and `miyoo/build.sh`. The game itself (`Spaghettify`) does not contain that file.

## Downloaded while building and linked into the programs

| Library | Licence | Used by |
|---|---|---|
| SDL 2.32.10 | zlib | game |
| Dear ImGui | MIT | game |
| libzip | BSD-3-Clause | game |
| zlib | zlib | both |
| libogg, libvorbis | BSD-3-Clause | game |
| nlohmann/json | MIT | game |
| spdlog with fmt | MIT | both |
| tinyxml2 | zlib | both |
| thread-pool | MIT | game |
| prism-processor | MIT | game |
| dr_libs, miniaudio, stb_image | public domain / MIT-0 | game |
| tomlplusplus | MIT | game |
| Monocypher | BSD-2-Clause / CC0 | game |
| semver, sse2neon | MIT | game |
| yaml-cpp | MIT | mkassets |
| libgfxd | MIT | mkassets |
| libc++, libc++abi, libunwind, compiler-rt (from Zig) | Apache-2.0 with LLVM exceptions | both |
