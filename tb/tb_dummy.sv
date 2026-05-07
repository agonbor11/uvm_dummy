`timescale 1ns/1ps
`include "uvm_macros.svh"
import uvm_pkg::*;

module tb_dummy;

    // Signal for the interface
    logic clk;

    // Inteerface  instance 
    dummy_if vif (
        .clk(clk)   // Connecting the clock signal to the interface
    );

    // Instance of the DUT (dummy)
    dummy uut (
        .vif(vif)  // Connecting the interface to the DUT
    );

    // Clock generator
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stimuli
    initial begin
        // Initialization
        vif.aresetn = 0;
        vif.div_register = 3'b000;
        #10;   
        vif.aresetn = 1;
        #100; 
        vif.div_register = 3'b001;
        #100; 
        vif.div_register = 3'b010;
      #1000; 
        vif.div_register = 3'b011;
        #1000; 
        vif.div_register = 3'b100;
       #10000; 
        vif.div_register = 3'b101;
        #10000; 
        vif.div_register = 3'b110;
        #10000;         
        vif.div_register = 3'b111;
        #10000; 
        vif.div_register = 3'b000;   
        #10; 
       
        $finish;
    end

    // Monitoring (optional) of the signals
    initial begin
        $monitor("At time %t: div_register = %b, aresetn = %b, clk_out = %b",
                 $time, vif.div_register, vif.aresetn, vif.clk_out);
    end

endmodule