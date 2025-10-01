`timescale 1ns / 1ps

module alege_exp(
    input [15:0] exp_in,
    output reg [7:0] exp_out
    );
    
    wire [7:0] exp1 = exp_in[15:8];
    wire [7:0] exp2 = exp_in[7:0];
    
    always @(*) begin
        if (exp1 > exp2) begin
            exp_out = exp1;
        end
        else begin
            exp_out = exp2;
        end
    end

    
endmodule