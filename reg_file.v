module reg_file (
    input clk,
    input reg_write_en,       
    input [4:0] rs1,          
    input [4:0] rs2,          
    input [4:0] rd,           
    input [31:0] write_data,  
    output [31:0] read_data1,
    output [31:0] read_data2  
);

    reg [31:0] registers [0:31];
    
    integer i;

    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            registers[i] = 32'd0;
        end
    end

    assign read_data1 = (rs1 == 0) ? 32'd0 : registers[rs1];
    assign read_data2 = (rs2 == 0) ? 32'd0 : registers[rs2];

    always @(posedge clk) begin
        if (reg_write_en) begin
            if (rd != 5'd0) begin
                registers[rd] <= write_data;
            end
        end
    end

endmodule