`timescale 1ns / 1ps

module adunare_scadere(
    input [47:0] mantise,
    input op,
    output reg [25:0] rez
    );

   reg semn1;
   reg semn2;

    always @(*) begin
        semn1 = mantise[47];
        semn2 = mantise[23];
        
        if (op == 1)
            semn2 = ~semn2;
        
        if (semn1 == semn2) begin
            rez[23:0] = mantise[46:24] + mantise[22:0];
            rez[24] = semn1;
        end
        else begin
            if (mantise[46:24] > mantise[22:0]) begin
                rez[23:0] = mantise[46:24] - mantise[22:0];
                rez[24] = semn1;
            end
            else begin
                rez[23:0] = mantise[22:0] -  mantise[46:24];
                rez[24] = semn2;
            end
        end
        
        if (rez[23:0] != 0)
            rez[25] = 0;
        else
            rez[25] = 1;
    end

endmodule
