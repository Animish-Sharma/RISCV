`timescale 1ns/1ps

module inst_mem_tb;
    reg  [31:0] t_address;
    wire [31:0] t_instruction;

    inst_mem uut (
        .address(t_address),
        .instruction(t_instruction)
    );

    initial begin
        $dumpfile("inst_mem.vcd");
        $dumpvars(0, inst_mem_tb);

        t_address = 32'd0; 
        #10;
        $display("PC: %d, Instruction: %h (Expected: 00520293)", t_address, t_instruction);

        t_address = 32'd4; 
        #10;
        $display("PC: %d, Instruction: %h (Expected: 00328333)", t_address, t_instruction);

        t_address = 32'd8; 
        #10;
        $display("PC: %d, Instruction: %h (Expected: deadbeef)", t_address, t_instruction);

        $finish;
    end
endmodule