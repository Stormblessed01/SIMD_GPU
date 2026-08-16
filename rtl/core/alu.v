`include "isa_defs.vh"

module alu(
    input [3:0] op,
    input signed [7:0] a,
    input signed [7:0] b,
    output reg signed [7:0] result,
    output reg [2:0] nzp
);

    always @(*) begin
        result = 8'd0;
        nzp = 3'b000;

        case (op)
            `OP_ADD: begin
                result = a + b;
            end
            `OP_SUB: begin
                result = a - b;
            end
            `OP_MUL: begin
                result = a * b;
            end
            `OP_DIV: begin
                result = (b == 0) ? 8'd0 : a / b;
            end
            `OP_CMP: begin
                if (a < b) nzp = 3'b100;
                else if (a == b) nzp = 3'b010;
                else nzp = 3'b001;
            end
            default: begin
                result = a;
            end
        endcase
    end
endmodule
