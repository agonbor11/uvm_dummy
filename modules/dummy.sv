`default_nettype none

module dummy (
    dummy_if.DUT vif
);

    // Local aliases for readability
    wire [2:0] div_register = vif.div_register;
    wire       clk_in       = vif.clk;
    wire       aresetn      = vif.aresetn;

    // =====================================================
    // Internal logic
    // =====================================================

    reg [7:0] div_factor;
    reg [7:0] counter;
    reg       clk_out_reg;

    // Registro para detectar cambio en div_register
    reg [2:0] div_register_d;

    // Detectar cambio
    wire div_changed = (div_register != div_register_d);

    // Guardar valor anterior
    always @(posedge clk_in or negedge aresetn) begin
        if (!aresetn) begin
            div_register_d <= 0;
        end
        else begin
            div_register_d <= div_register;
        end
    end

    always_comb begin
        case (div_register)
            3'b000: div_factor = 8'd1;
            3'b001: div_factor = 8'd2;
            3'b010: div_factor = 8'd4;
            3'b011: div_factor = 8'd8;
            3'b100: div_factor = 8'd16;
            3'b101: div_factor = 8'd32;
            3'b110: div_factor = 8'd64;
            3'b111: div_factor = 8'd128;
            default: div_factor = 8'd1;
        endcase
    end

    assign vif.clk_out = (!aresetn) ? 1'b0 :
                         (div_factor == 1) ? clk_in :
                         clk_out_reg;

    always @(posedge clk_in or negedge aresetn) begin
        if (!aresetn) begin
            counter <= 0;
            clk_out_reg <= 0;
        end
        else if (div_changed) begin
            counter <= 0;
            clk_out_reg <= 0;
        end
        else if (div_factor != 1) begin
            if (counter == div_factor/2 - 1) begin
                counter <= 0;
                clk_out_reg <= ~clk_out_reg;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

endmodule