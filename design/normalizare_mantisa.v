`timescale 1ns / 1ps

module normalizare_mantisa(
    input [25:0] mantisa_in,
    output reg [8:0] valoarea2,
    output reg [23:0] mantisa_out
);
  
    integer i;
    
    always @(*) begin
        valoarea2 = 0;
        if (mantisa_in[23]) begin
            mantisa_out[22:0] = mantisa_in[23:1] << 1;
            mantisa_out[23] = mantisa_in[24];
            valoarea2[7:0] = 1;
            valoarea2[8] = 0;
        end
        else begin
            valoarea2[8] = 1;
            
            i = 23;
            while (mantisa_in[i] == 0) begin
                valoarea2[7:0] = valoarea2[7:0] + 1;
                i = i - 1;
            end
            
            mantisa_out[22:0] = mantisa_in[23:0] << valoarea2[7:0];
            mantisa_out[23] = mantisa_in[24];
            if (valoarea2[7:0])
                valoarea2[7:0] = valoarea2[7:0] - 1;
         end
    end
  
endmodule