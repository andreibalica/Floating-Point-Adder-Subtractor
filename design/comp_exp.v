`timescale 1ns / 1ps

module comp_exp(
    input [15:0] exp_in,
    output reg [8:0] valoarea1,
    output wire [15:0] exp_out
    );

    wire [7:0] exp1 = exp_in[15:8];
    wire [7:0] exp2 = exp_in[7:0];

    always @(*) begin
        if (exp1 > exp2) begin
            valoarea1[8] = 1;
            valoarea1[7:0] = exp1 - exp2;
        end
        else begin
            valoarea1[8] = 0;
            valoarea1[7:0] = exp2 - exp1;
        end
    end
    
    assign exp_out = exp_in;
endmodule