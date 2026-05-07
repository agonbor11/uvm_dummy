`ifndef DUMMY_IF_SV
`define DUMMY_IF_SV

interface dummy_if (input logic clk);

    // =====================================================
    // Signals connected to DUT
    // =====================================================

    logic [2:0] div_register;
    logic       aresetn = 0;
    logic       clk_out;

    // =====================================================
    // Modports
    // =====================================================

    // What the DUT sees
    modport DUT (
        input  clk,
        input  div_register,
        input  aresetn,
        output clk_out
    );

endinterface

`endif