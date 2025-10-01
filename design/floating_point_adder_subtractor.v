`timescale 1ns / 1ps

module floating_point_adder_subtractor(
    input [31:0] a, b,
    input op,
    input CLK,
    input clear, load,
    output wire [31:0] result
);
    // Semnale pentru etapa 0
    wire [15:0] exp_prep;
    wire [47:0] mantise_prep;
    
    // Registre pentru etapa 0 -> etapa 1
    wire [15:0] exp_reg1;
    wire [47:0] mantise_reg1;
    wire op_reg1;
    
    // Semnale pentru etapa 1
    wire [15:0] exp_etapa1;
    wire [56:0] mantise_etapa1;
    wire [8:0] valoarea1;
    
    // Registre pentru etapa 1 -> etapa 2
    wire [15:0] exp_reg2;
    wire [56:0] mantise_reg2;
    wire op_reg2;
    
    // Semnale pentru etapa 2
    wire [15:0] exp_etapa2;
    wire [47:0] mantise_etapa2;
    
    // Registre pentru etapa 2 -> etapa 3
    wire [7:0] exp_reg3;
    wire [47:0] mantise_reg3;
    wire op_reg3;
    
    // Semnale pentru etapa 3
    wire [25:0] mantise_etapa3;
    
    // Registre pentru etapa 3 -> etapa 4
    wire [7:0] exp_reg4;
    wire [25:0] mantise_reg4;
    
    // Semnale pentru etapa 4
    wire [15:0] exp_etapa4;
    wire [23:0] mantise_etapa4;
    wire [8:0] valoarea2;
    
    // Registre pentru etapa 4 -> etapa 5
    wire [7:0] exp_reg5;
    wire [23:0] mantise_reg5;
    
    preg_input prep_input(
        .a(a),
        .b(b),
        .exp(exp_prep),
        .mantisa(mantise_prep)
    );
    
    regN #(16) exp_reg_stage0(
        .in(exp_prep),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(exp_reg1)
    );
    
    regN #(48) mantise_reg_stage0(
        .in(mantise_prep),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(mantise_reg1)
    );
    
    regN #(1) op_reg_stage0(
        .in(op),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(op_reg1)
    );
    
    comp_exp compare_exp(
        .exp_in(exp_reg1),
        .valoarea1(valoarea1),
        .exp_out(exp_etapa1)
    );
    
    concatenare_mantise concat_mantise(
        .mantise(mantise_reg1),
        .valoarea1(valoarea1),
        .concatenare_mantise(mantise_etapa1)
    );
    
    regN #(16) exp_reg_stage1(
        .in(exp_etapa1),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(exp_reg2)
    );
    
    regN #(56) mantise_reg_stage1(
        .in(mantise_etapa1),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(mantise_reg2)
    );
    
    regN #(1) op_reg_stage1(
        .in(op_reg1),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(op_reg2)
    );
    
    alege_exp select_exp(
        .exp_in(exp_reg2),
        .exp_out(exp_etapa2)
    );
    
    aliniere_mantise alin_mantise(
        .mantise_in(mantise_reg2),
        .mantise_out(mantise_etapa2)
    );
    
    regN #(8) exp_reg_stage2(
        .in(exp_etapa2),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(exp_reg3)
    );
    
    regN #(48) mantise_reg_stage2(
        .in(mantise_etapa2),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(mantise_reg3)
    );
    
    regN #(1) op_reg_stage2(
        .in(op_reg2),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(op_reg3)
    );
    
    adunare_scadere add_sub_mantise(
        .mantise(mantise_reg3),
        .op(op_reg3),
        .rez(mantise_etapa3)
    );
    
    regN #(8) exp_reg_stage3(
        .in(exp_reg3),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(exp_reg4)
    );
    
    regN #(26) mantise_reg_stage3(
        .in(mantise_etapa3),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(mantise_reg4)
    );
    
    normalizare_mantisa norm_mantisa(
        .mantisa_in(mantise_reg4),
        .valoarea2(valoarea2),
        .mantisa_out(mantise_etapa4)
    );
    
    ajustare_exp ajust_exp(
        .exp_in(exp_reg4),
        .valoarea2(valoarea2),
        .exp_out(exp_etapa4)
    );
    
    regN #(8) exp_reg_stage4(
        .in(exp_etapa4),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(exp_reg5)
    );
    
    regN #(24) mantise_reg_stage4(
        .in(mantise_etapa4),
        .clear(clear),
        .CLK(CLK),
        .load(load),
        .out(mantise_reg5)
    );
    
    preg_output prep_output(
        .exp(exp_reg5),
        .mantisa(mantise_reg5),
        .rez(result)
    );  
    
endmodule