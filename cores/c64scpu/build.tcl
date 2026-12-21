# SPDX-License-Identifier: GPL-3.0-or-later
# The flat build of this core: mono/build_mono.tcl with the build variant below. tools/build_core.sh runs it in build/c64scpu/stage/host, with TRX_BUILD
# (the output folder) and TRX_STOP set; every file it reads comes from the stage (stage.toml, this folder).
foreach v {TRX_FEATURES TRX_DEFS} { if {[info exists ::env($v)]} { unset ::env($v) } }
set ::env(TRX_DEFS) {SOCK_AUDIO}
set ::env(TRX_STUB) {overlay}
set ::env(TRX_TOP_OFF) {NO_JTAG_DBG}
source ../cores/c64scpu/mono/build_mono.tcl
if {[file exists $::env(TRX_BUILD)/c64scpu_mono.bit]} { file rename -force $::env(TRX_BUILD)/c64scpu_mono.bit $::env(TRX_BUILD)/c64scpu.bit }
