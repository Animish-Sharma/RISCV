module alu(
    input [31:0] a,
    input [31:0] b,
    input [2:0] alu_control,
    output reg [31:0] alu_result,
    output reg zero
);

    localparam ALU_ADD  = 3'b000;
    localparam ALU_SUB  = 3'b001;
    localparam ALU_AND  = 3'b010;
    localparam ALU_OR   = 3'b011;
    localparam ALU_XOR  = 3'b100;
    localparam ALU_SLT  = 3'b101;

    always @(*) begin
        case (alu_control)
            ALU_ADD:  alu_result = a + b;
            ALU_SUB:  alu_result = a - b;
            ALU_AND:  alu_result = a & b;
            ALU_OR:   alu_result = a | b;
            ALU_XOR:  alu_result = a ^ b;
            ALU_SLT:  alu_result = (a < b) ? 32'b1 : 32'b0;
            default:  alu_result = 32'b0;
        endcase

        zero = (alu_result == 32'b0) ? 1'b1 : 1'b0;
    end
endmodule