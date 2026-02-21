`timescale 1ns/1ps

module pc_tb;
    reg clk;
    reg reset;
    wire [31:0] next_pc; 
    wire [31:0] pc_out;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc_out(pc_out)
    );
    assign next_pc = pc_out + 32'd4;

    always #5 clk = ~clk;

    initial begin
        $dumpfile("pc.vcd");
        $dumpvars(0, pc_tb);

        // Initialize
        clk = 0;
        reset = 1; 
        #10;
        
        reset = 0;
        
        
        $display("Time: %0t | PC: %d | Next PC: %d", $time, pc_out, next_pc);
        #10; 
        $display("Time: %0t | PC: %d | Next PC: %d", $time, pc_out, next_pc);
        #10;
        $display("Time: %0t | PC: %d | Next PC: %d", $time, pc_out, next_pc);
        #10;
        $display("Time: %0t | PC: %d | Next PC: %d", $time, pc_out, next_pc);

        $finish;
    end

endmodule