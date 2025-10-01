`timescale 1ns / 1ps

module tb_floating_point_adder_subtractor;
    reg [31:0] a, b;
    reg op, clk, clear, load;
    wire [31:0] result;
    
    real a_real, b_real, result_real;
    
    always @* begin
        a_real = $bitstoshortreal(a);
        b_real = $bitstoshortreal(b);
        result_real = $bitstoshortreal(result);
    end
    
    floating_point_adder_subtractor uut (
        .a(a),
        .b(b),
        .op(op),
        .CLK(clk),
        .clear(clear),
        .load(load),
        .result(result)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        a = 0;
        b = 0;
        op = 0;
        clear = 1;
        load = 0;
        
        #20;
        clear = 0;
        load = 1;
        
        #10;
        
        a = $shortrealtobits(0.5);
        b = $shortrealtobits(0.5);
        op = 0;
        
        #10;
        
        a = $shortrealtobits(1.0);
        b = $shortrealtobits(0.8);
        op = 1;
        
        #10;
        
        a = $shortrealtobits(-1.0);
        b = $shortrealtobits(0.6);
        op = 0;
        
        #10;
        
        a = $shortrealtobits(2.0);
        b = $shortrealtobits(-0.3);
        op = 0;
        
        #10;
        
        a = $shortrealtobits(-1.0);
        b = $shortrealtobits(-0.7);
        op = 0;
        
        #10;
        
        a = $shortrealtobits(-2.0);
        b = $shortrealtobits(-0.8);
        op = 1;
        
        #80;
        
        $finish;
    end
endmodule