utl::set_metrics_stage "synth__{}"
source $::env(SCRIPTS_DIR)/load.tcl
load_design 1_2_yosys.v

# Repair the unplaced netlist, as placement will, so its timing is not
# that of unbuffered high-fanout nets. Nothing is written back.
repair_design_helper

report_metrics 1 "Post synthesis" false false
