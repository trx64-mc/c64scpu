# C64 with SuperCPU

A Commodore 64 with a SuperCPU for TRX64U MultiCore on the C64 Ultimate and the Ultimate 64 Elite II (XC7A50T or XC7A100T).

| Core | Folder | Version |
|---|---|---|
| C64 with SuperCPU | `cores/c64scpu/` | 0.8.0 |

Each core is a large core: its own bitstream, its own `.cor`, its own app. State in the registry: maintained.

A C64 with a 65C816 accelerator in the way of CMD's SuperCPU, two SIDs, drive A as a 1541, 1571 or 1581 and a REU. The picture goes to HDMI and to the A/V port.

## New in 0.8.0

- **Apps on F6**: the core's menu has the page `Apps` as soon as an application with a page of its own is installed, for example the terminal (`terminal.u2a`). You add one in the File Browser of the host with **A** (MultiCore 0.4.1).
- **A USB stick comes back** after a failed transfer. Before, one failed read or write gave the stick up until a restart ([#575](https://github.com/Jondalar/TRX64U-MultiCore/issues/575)).
- **`SD` is on the screen only while an SD card is in.**
- Built with SDK 0.13.0. The bitstreams are those of 0.7.0.

## New in 0.7.0

- **The LEDs of the case** show what you choose in the host's F8 System (`LED 1` to `LED 3`, MultiCore 0.4.1). `Drive` follows the activity of drive A.
- **Optical sound**: the 3.5 mm audio jack is also an optical S/PDIF output (a mini-TOSLINK cable). It carries the sound of the core.
- **A steadier picture for capture devices**: the sync of the picture is corrected. The pause after a change of the picture and the time of the question follow the host's `Sync pause` and `Confirm time` (MultiCore 0.4.1).
- **ROM versions**: the menu names a known dump of a ROM, and the host's ROM import (F8 System > `Cores and ROMs`, key **I**) finds such a dump under any file name. No file is refused for its checksum.
- **For scripts on the network**: the core describes status panels (the drives, the machine, sound, input) and its own operations to clients of its web interface.
- **Bug report** in the core's F8 writes the report now. Before, it did nothing ([#563](https://github.com/Jondalar/TRX64U-MultiCore/issues/563)).
- Built with SDK 0.11.0.

## New in 0.6.0

- **For both FPGAs**: a release holds one file for a board with the XC7A50T (`c64scpu.cor`) and one for a board with the XC7A100T (`c64scpu_100T.cor`), with the same version. F8 System of host 0.4.0 shows the board's FPGA. On the card the name is always `c64scpu.cor`.
- **`Reset` and `Restart Core`** are the first two rows of F1. `Reset` resets the machine. `Restart Core` starts the core completely new, as from the host's menu: the core, the ROMs and the settings. The files in the media slots stay in. This needs MultiCore 0.4.0; an older host loads the ROMs again and resets the machine. The rows `Reload ROMs, reset` and `Restart core` in F8 are gone.
- **A web page for the running core**: open the board's address in a browser and enter the PIN of the host's page. The page shows the core's menu, media and settings. The PIN and the access key for scripts are the host's, one for all cores built with this change; host 0.4.0 sets them (F8, tab Network).
- **One MultiCore folder**: the core finds the library of the network drives in the MultiCore folder of host 0.4.0, no longer only in the flash.

## ROMs

Not in this repository and not in a `.cor`. The core needs `scpu64.rom`, the C64 ROMs and a drive ROM in its ROM folder; VICE's file names are accepted and the
menu names a missing one.

## Get it

Install from the host menu (F5 Download) once the core is in the [registry](https://github.com/trx64-mc/registry), or take the `.cor` of a
[release](https://github.com/trx64-mc/c64scpu/releases) and copy it to `cores/` on the USB stick or the SD card. `manifest.json` and `SHA256SUMS` beside it give its SHA-256.

## Build

[BUILD.md](BUILD.md). Everything the bitstream is built from is in this repository.

## Issues and changes

Report problems with this core in the [issues of TRX64U MultiCore](https://github.com/Jondalar/TRX64U-MultiCore/issues), not in this repository. [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

GPL-3.0 ([LICENSE](LICENSE)). Files copied from elsewhere keep their own notices ([LICENSING.md](LICENSING.md), [PROVENANCE.md](PROVENANCE.md)).
