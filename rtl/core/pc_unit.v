`include "isa_defs.vh"

module pc_unit(
    input clk,
    input reset,
    input branch_taken,
    input [7:0] branch_target,
    input [2:0] nzp,
    input [2:0] branch_nzp,
    output reg [7:0] pc,
    output reg [2:0] nzp_reg
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc <= 8'd0;
            nzp_reg <= 3'b000;
        end else begin
            if (branch_taken && ((nzp & branch_nzp) != 3'b000)) begin
                pc <= branch_target;
            end else begin
                pc <= pc + 8'd1;
            end
            nzp_reg <= nzp;
        end
    end
endmodule
