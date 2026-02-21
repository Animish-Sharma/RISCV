`timescale 1ns/1ps

module reg_file_tb;
    reg clk;
    reg reg_write_en;
    reg [4:0] rs1;
    reg [4:0] rs2;
    reg [4:0] rd;
    reg [31:0] write_data;
    wire [31:0] read_data1;
    wire [31:0] read_data2;

    reg_file uut (
        .clk(clk),
        .reg_write_en(reg_write_en),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("reg_file.vcd");
        $dumpvars(0, reg_file_tb);

        clk = 0;
        reg_write_en = 0;
        rs1 = 0; rs2 = 0; rd = 0; write_data = 0;
        
        #10;

        // TEST 1: Write 0xDEADBEEF to Register x1
        $display("Test 1: Writing to x1");
        rd = 5'd1; 
        write_data = 32'hDEADBEEF; 
        reg_write_en = 1;
        #10; // Wait for clock edge
        reg_write_en = 0; // Turn off write enable

        // Verify by reading x1 (via port rs1)
        rs1 = 5'd1;
        #1; // Small delay for combinational read
        $display("Read x1: %h (Expected: deadbeef)", read_data1);


        // TEST 2: Try to write to Register x0 (Should Fail)
        $display("Test 2: Attempting overwrite of x0");
        rd = 5'd0;
        write_data = 32'hFFFFFFFF;
        reg_write_en = 1;
        #10;
        reg_write_en = 0;

        rs1 = 5'd0;
        #1;
        $display("Read x0: %h (Expected: 00000000)", read_data1);


        $display("Test 3: Dual Read (x1 and x0)");
        rs1 = 5'd1; // Should be DEADBEEF
        rs2 = 5'd0; // Should be 00000000
        #1;
        $display("Port 1: %h, Port 2: %h", read_data1, read_data2);

        $finish;
    end
endmodule