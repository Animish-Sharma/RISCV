`timescale 1ns/1ps

module alu_tb;
    reg [31:0] t_a;
    reg [31:0] t_b;
    reg [2:0] t_alu_control;
    wire [31:0] t_alu_result;
    wire t_zero;

    alu uut (
        .a(t_a),
        .b(t_b),
        .alu_control(t_alu_control),
        .alu_result(t_alu_result),
        .zero(t_zero)
    );
    initial begin
        // Test ADD
        t_a = 32'd10; t_b = 32'd5; t_alu_control = 3'b000; #10;
        $display("ADD: %d + %d = %d, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test SUB
        t_a = 32'd10; t_b = 32'd5; t_alu_control = 3'b001; #10;
        $display("SUB: %d - %d = %d, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test AND
        t_a = 32'b1100; t_b = 32'b1010; t_alu_control = 3'b010; #10;
        $display("AND: %b & %b = %b, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test OR
        t_a = 32'b1100; t_b = 32'b1010; t_alu_control = 3'b011; #10;
        $display("OR: %b | %b = %b, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test XOR
        t_a = 32'b1100; t_b = 32'b1010; t_alu_control = 3'b100; #10;
        $display("XOR: %b ^ %b = %b, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test SLT
        t_a = 32'd5; t_b = 32'd10; t_alu_control = 3'b101; #10;
        $display("SLT: %d < %d = %d, Zero: %b", t_a, t_b, t_alu_result, t_zero);

        // Test SLT with a >= b
        t_a = 32'd10; t_b = 32'd5; t_alu_control = 3'b101; #10;
        $display("SLT: %d < %d = %d, Zero: %b", t_a, t_b, t_alu_result, t_zero);
        $finish;
    end

endmodule