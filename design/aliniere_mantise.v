module aliniere_mantise(
    input [56:0] mantise_in,
    output reg [47:0] mantise_out
    );
    
    reg [23:0] shift_mantisa1;
    reg [23:0] shift_mantisa2;
    
    always @(*) begin
        if (mantise_in[56] == 0) begin
            shift_mantisa1[23] = mantise_in[47];
            shift_mantisa1[22:0] = {1'b1, mantise_in[46:25]};
            shift_mantisa1[22:0] = shift_mantisa1[22:0] >> mantise_in[55:48];
            
            shift_mantisa2[23] = mantise_in[23];
            shift_mantisa2[22:0] = {1'b1, mantise_in[22:1]};
        end
        else begin
            shift_mantisa2[23] = mantise_in[23];
            shift_mantisa2[22:0] = {1'b1, mantise_in[22:1]};
            shift_mantisa2[22:0] = shift_mantisa2[22:0] >> mantise_in[55:48];
            
            shift_mantisa1[23] = mantise_in[47];
            shift_mantisa1[22:0] = {1'b1, mantise_in[46:25]};
        end
        
        assign mantise_out = {shift_mantisa1, shift_mantisa2};
    end
endmodule