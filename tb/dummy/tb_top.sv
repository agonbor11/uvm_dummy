`timescale 1ns/1ps

import uvm_pkg::*;
`include "uvm_macros.svh"

// Incluye los ficheros UVM
`include "dummy_seq_item.sv"
`include "dummy_sequence.sv"
`include "dummy_sequencer.sv"
`include "dummy_driver.sv"
`include "dummy_mon_item.sv"
`include "dummy_monitor.sv"
`include "dummy_scoreboard.sv"
`include "dummy_agent.sv"
`include "dummy_env.sv"
`include "dummy_test.sv"

// Interfaz
`include "dummy_if.sv"

module tb_top;

  // =====================================================
  // Clock generation
  // =====================================================
  logic clk;

  initial clk = 0;
  always #5 clk = ~clk; // 100 MHz

  // =====================================================
  // Interface instance
  // =====================================================
  dummy_if vif(clk);

  // =====================================================
  // DUT instance
  // =====================================================
  dummy dut (
  .vif(vif)
);

  // =====================================================
  // Reset generation
  // =====================================================
  initial begin
    vif.aresetn = 0;
    repeat (5) @(posedge clk);
    vif.aresetn = 1;
  end

  // =====================================================
  // UVM config
  // =====================================================
  initial begin
    uvm_config_db#(virtual dummy_if)::set(null, "*", "vif", vif);
  end

  // =====================================================
  // Run test
  // =====================================================
  initial begin
    run_test("dummy_test");
  end

endmodule