#!/bin/sh
# T248 S1: the class table bench (iverilog): all 4096 addresses against scpu_cfgtab.txt. From the repository root in the simulation image:
#   sh cores/c64scpu/sim/run_cfgtab.sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
w=$(mktemp -d)
python3 "$here/cfgtab_exp.py" "$w/cfgtab_exp.hex"
cd "$w"
iverilog -g2005 -o tb "$here/tb_cfgtab.v" "$here/../scpu_cfgtab.v"
vvp tb | tee "$w/out.txt"
grep -q 'S1 PASS 4096/4096' "$w/out.txt"
