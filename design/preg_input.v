`timescale 1ns / 1ps

module preg_input(
    input [31:0] a, b,
    output wire [15:0] exp,
    output wire [47:0] mantisa
    );

    assign exp = {a[30:23], b[30:23]};
    assign mantisa = {a[31], a[22:0], b[31], b[22:0]};
endmodule