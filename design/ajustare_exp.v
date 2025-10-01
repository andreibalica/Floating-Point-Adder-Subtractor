`timescale 1ns / 1ps

module ajustare_exp(
    input [7:0] exp_in,
    input [8:0] valoarea2,
    output reg [7:0] exp_out
    );
    
    always @(*) begin
        if (valoarea2[8] == 0) begin
            exp_out = exp_in + 1;
        end
        else begin
            exp_out = exp_in - valoarea2[7:0];
        end
    end
endmodule
