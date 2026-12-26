# C64 with SuperCPU

A Commodore 64 with a SuperCPU for TRX64U MultiCore on the C64 Ultimate and the Ultimate 64 Elite II (XC7A50T).

| Core | Folder | Version |
|---|---|---|
| C64 with SuperCPU | `cores/c64scpu/` | 0.5.0 |

Each core is a large core: its own bitstream, its own `.cor`, its own app. State in the registry: maintained.

A C64 with a 65C816 accelerator in the way of CMD's SuperCPU, two SIDs, drive A as a 1541, 1571 or 1581 and a REU. The picture goes to HDMI and to the A/V port.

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
