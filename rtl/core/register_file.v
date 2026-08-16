`include "isa_defs.vh"

module register_file(
    input clk,
    input reset,
    input [3:0] rd_addr,
    input [3:0] rs1_addr,
    input [3:0] rs2_addr,
    input write_en,
    input [7:0] write_data,
    output reg [7:0] rd_data,
    output reg [7:0] rs1_data,
    output reg [7:0] rs2_data,
    input [7:0] block_idx,
    input [7:0] block_dim,
    input [7:0] thread_idx
);

    reg [7:0] rf [0:`REG_COUNT-1];
    integer i;

    initial begin
        for (i = 0; i < `REG_COUNT; i = i + 1) begin
            rf[i] = 8'd0;
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < `REG_COUNT; i = i + 1) begin
                rf[i] <= 8'd0;
            end
            rd_data <= 8'd0;
            rs1_data <= 8'd0;
            rs2_data <= 8'd0;
        end else begin
            if (write_en) begin
                rf[rd_addr] <= write_data;
            end
            rf[`REG_BLOCK_IDX] <= block_idx;
            rf[`REG_BLOCK_DIM] <= block_dim;
            rf[`REG_THREAD_IDX] <= thread_idx;

            rd_data <= rf[rd_addr];
            rs1_data <= rf[rs1_addr];
            rs2_data <= rf[rs2_addr];
        end
    end
endmodule
