#!/bin/sh
# T248 S2, S3: the carry-select decimal adder against the ripple adder it replaced (addsubbcd_ref.vhd): every 8-bit case, 4,194,304 16-bit cases.
# Run from the repository root in the simulation image (GHDL):   sh cores/c64scpu/sim/run_addsub_equiv.sh
set -eu
cd "$(dirname "$0")/../../.."
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
C=cores/c64scpu
ghdl -a --std=08 --workdir="$W" $C/cpu/s816_pkg.vhd $C/cpu/s816_bcdadder.vhd $C/sim/addsubbcd_ref.vhd $C/cpu/s816_addsubbcd.vhd $C/sim/tb_addsub_equiv.vhd
ghdl -e --std=08 --workdir="$W" -o "$W/tb" tb_addsub_equiv
"$W/tb" > "$W/out.txt" 2>&1 || true
cat "$W/out.txt"
grep -q 'S2 PASS 524288/524288' "$W/out.txt" && grep -q 'S3 PASS 4194304/4194304' "$W/out.txt" && ! grep -q 'MISMATCH\|FAIL' "$W/out.txt"
