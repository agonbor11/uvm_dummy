module top;
    // 1. Corrección de sintaxis en timeunit
    timeunit 1ns;
    timeprecision 1ps;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import my_pkg::*;

    localparam CLK_PERIOD = 10;
    localparam CLK_HP = CLK_PERIOD / 2.0;

    logic clk;
    
    // 3. Instancias
    my_ifc vif(clk);
    // Nota: 'my_test' normalmente hereda de uvm_test, no uvm_env.
    // Se recomienda no instanciar el test manualmente con 'new'.
    
    my_env my_test;

    my_dut DUT (
        .clk(clk), // Asegúrate de conectar señales explícitamente
        .vif(vif)
    );

    initial begin : CLK_GEN
        clk = 0;
        forever #CLK_HP clk = ~clk;
    end

    // 5. Bloque de configuración y ejecución de UVM
    initial begin : TEST
        // Pasar la interfaz virtual al config_db
        uvm_config_db#(virtual my_ifc)::set(null, "*", "vif", vif);
        uvm_config_db#(int)::set(null, "*", "num_seqs", 8);

        // run_test() busca el nombre del test desde la línea de comandos (+UVM_TESTNAME)
        // o puedes pasarlo como argumento: run_test("my_test_name");
        my_test = new("my_test",null);
        run_test(); 
    end

    // 6. Reset y señales iniciales (considera mover esto al driver o un sequence)
    initial begin : INIT
        vif.reset  <= 1'b1;
        vif.enable <= 1'b0;
         @(posedge clk);
         @(posedge clk);
        vif.reset  <= 1'b0;
        vif.enable <= 1'b1;

    end

endmodule
