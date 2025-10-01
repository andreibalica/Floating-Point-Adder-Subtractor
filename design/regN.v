`timescale 1ns / 1ps

module regN #(parameter N = 48)(
    input [N-1:0] in,
    input clear, CLK, load,
    output reg [N-1:0] out
    );

    always @(posedge CLK)
    begin
        if (clear)
            out <= {N{1'b0}};
        else if (load)
            out <= in;
    end
endmodule