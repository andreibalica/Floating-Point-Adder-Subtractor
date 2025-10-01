`timescale 1ns / 1ps

module concatenare_mantise(
    input [47:0] mantise,
    input [8:0] valoarea1,
    output wire [56:0] concatenare_mantise
    );
   
    assign concatenare_mantise = {valoarea1, mantise};
endmodule