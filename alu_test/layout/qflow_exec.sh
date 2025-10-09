#!/usr/bin/tcsh -f
#-------------------------------------------
# qflow exec script for project /home/nalin/verilog_projects/alu_test/layout
#-------------------------------------------

# /usr/lib/qflow/scripts/synthesize.sh /home/nalin/verilog_projects/alu_test/layout alu /home/nalin/verilog_projects/alu_test/layout/source/alu_test.v || exit 1
# /usr/lib/qflow/scripts/placement.sh -d /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/opensta.sh  /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/vesta.sh -a /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/router.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/opensta.sh  -d /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/vesta.sh -a -d /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/migrate.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/drc.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/lvs.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
/usr/lib/qflow/scripts/gdsii.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/cleanup.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
# /usr/lib/qflow/scripts/display.sh /home/nalin/verilog_projects/alu_test/layout alu || exit 1
