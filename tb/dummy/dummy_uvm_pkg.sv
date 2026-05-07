package dummy_uvm_pkg;

    `include "uvm_macros.svh"
    import uvm_pkg::*;

    `include "dummy_seq_item.sv"
    `include "dummy_mon_item.sv"

    `include "dummy_sequence.sv"
    `include "dummy_sequencer.sv"
    `include "dummy_driver.sv"
  
    `include "dummy_monitor.sv"
    `include "dummy_scoreboard.sv"
    `include "dummy_agent.sv"
    `include "dummy_env.sv"
    `include "dummy_test.sv"

endpackage
