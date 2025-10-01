`timescale 1ns / 1ps

module preg_output(
    input [7:0] exp,
    input [23:0] mantisa,
    output wire [31:0] rez
    );
    
    assign rez = {mantisa[23], exp[7:0], mantisa[22:0]};
endmodule
