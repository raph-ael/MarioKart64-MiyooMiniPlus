# Mario Kart 64 for the Miyoo Mini Plus

*[Deutsche Anleitung](README.de.md)*

A port of [SpaghettiKart](https://github.com/HarbourMasters/SpaghettiKart), the PC port of Mario Kart 64, to the Miyoo Mini Plus with Onion OS. The handheld has no graphics chip, so this version draws everything with its own software renderer, written for the ARM NEON unit of the Miyoo. It comes from the sister project [Star Fox 64 for the Miyoo Mini Plus](https://github.com/raph-ael/StarshipMiyooMiniPlus).

> **No game data included.** You need your own dump of a Mario Kart 64 cartridge. This repository and its releases contain no ROM, graphics or music from the game. Please do not ask for them. This is a fan project without any connection to Nintendo.

## What you need

- Miyoo Mini **Plus** (tested with Onion 4.3.1-1; the Miyoo Mini without Plus is untested)
- the *Ports* collection, installed with Onion's Package Manager
- the **American** ROM as `.z64`, `.n64` or `.v64`. SHA-1 of the `.z64` form: `579c48e211ae952530ffc8738709f078d5dd215e`

European and Japanese ROMs do not work, because SpaghettiKart only knows the American version. `.n64` and `.v64` files hold the same data in another byte order. Their checksums differ, and they are converted automatically.

## Installation

1. Download `MarioKart64-MiyooMiniPlus-<version>.zip` from [Releases](https://github.com/raph-ael/SpaghettiKartMiyooMiniPlus/releases) and unpack it onto the root of the SD card. The folder `Roms` is merged with the one that is already there.
2. Copy your ROM into `Roms/PORTS/Games/MarioKart64/`. The file name does not matter.
3. On the Miyoo, open *Ports* and run *~Import ports*. The game then appears under *Platform*.
4. Start it. The first start creates the file `mk64.o2r` from your ROM. **This took about 4 minutes on the author's device.** Leave the device switched on; later starts skip this step.

After that you may delete the ROM from the card. Keep `mk64.o2r`.

**Updating:** unpack the new ZIP over the old one. Your save is not part of the ZIP and stays. If the release notes ask for it, delete `mk64.o2r` and put the ROM back so that it is created again.

## Controls

| Miyoo | Action |
|---|---|
| D-pad | steer |
| A | accelerate |
| B | brake, reverse |
| R1 or R2 | hop, drift |
| L1 or L2 | use item |
| X | change view |
| Y | look back |
| Select | map, speedometer |
| Start | pause |
| Menu (short) | quit |

## Saves

The game saves by itself in `default.sav` in the game folder. Copy that file for a backup.

## Speed

The game runs at 30 frames per second like the original. Measured on the device with the computer driving and without the speed limit: 55 to 70 frames per second on average on most race tracks, 38 to 50 in the busiest places (DK's Jungle Parkway, Toad's Turnpike). So there is some reserve; short drops, for example while a track is loading, are possible. It needs about 60 MB of memory.

## Known limits

- Every track was driven by the computer for a short while, and one cup for a longer time. Not every cup, ceremony and ghost has been checked.
- The modes for several players need several controllers and are not useful on this device.
- SpaghettiKart's own intro is skipped, the game starts with the original one.
- The big screens beside some tracks stay black.
- SpaghettiKart's settings menu, track editor and mods are not available or not tested.

## If something does not work

| Problem | Help |
|---|---|
| The game is not in the list | Run *~Import ports*. The path must be `Roms/PORTS/Games/MarioKart64/spaghetti.o2r` |
| "No ROM found" | The ROM must be unpacked (no `.zip`) and lie next to `start.sh` |
| "This ROM could not be used" | Compare the SHA-1. Only the American version works. Details are in `convert.log` |
| The first start was interrupted | Just start again, an unfinished file is never used |
| The game quits | Open an [issue](https://github.com/raph-ael/SpaghettiKartMiyooMiniPlus/issues) and attach `log.txt`. **Never attach your ROM, `mk64.o2r` or save** |

## Building it yourself

Linux with `bash`, `git`, `python3` and a C/C++ compiler (only needed for the PC version). No root rights: the script downloads the compiler (Zig), CMake, Ninja and all libraries into `miyoo/work`.

```bash
git clone https://github.com/raph-ael/SpaghettiKartMiyooMiniPlus.git
cd SpaghettiKartMiyooMiniPlus
git config core.hooksPath miyoo/hooks   # refuses commits with game data
miyoo/setup.sh arm
miyoo/build.sh arm                      # the game
miyoo/build.sh mkassets-arm             # the ROM converter
miyoo/package.sh 1.0                    # miyoo/out/MarioKart64-MiyooMiniPlus-1.0.zip
```

For tests on the PC use `host` instead of `arm`; `miyoo/tools/run.sh` plays without a screen and stores pictures.

| Path | Content |
|---|---|
| `libultraship/src/fast/backends/gfx_soft*.cpp` | the software renderer, display, sound and buttons of the Miyoo |
| `torch/` | ROM converter, changed to get by with the memory of the Miyoo |
| `miyoo/` | build scripts, start script, tools |
| `miyoo/check-no-gamedata.py` | refuses ROMs, extracted data and saves in commits, pushes and releases |

## Credits and licences

Based on SpaghettiKart commit `ce0f9358`, libultraship `60c9bb71` and Torch `2d474ddb`. Thanks to HarbourMasters, to the [Mario Kart 64 decompilation](https://github.com/n64decomp/mk64), to everybody named in [SpaghettiKart's README](docs/SPAGHETTIKART.md) and to the Onion team.

SpaghettiKart does not state a licence for its own code. The licences of the other parts are listed in [THIRD_PARTY.md](THIRD_PARTY.md). Mario Kart is a trademark of Nintendo.
