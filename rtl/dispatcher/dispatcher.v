`include "isa_defs.vh"

module dispatcher(
    input clk,
    input reset,
    input kernel_start,
    input [7:0] thread_count,
    output reg [7:0] block_idx,
    output reg [7:0] block_dim,
    output reg [7:0] active_thread_count,
    output reg done
);

    localparam BLOCK_SIZE = 8;
    reg [7:0] next_block;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            block_idx <= 8'd0;
            block_dim <= BLOCK_SIZE;
            active_thread_count <= 8'd0;
            next_block <= 8'd0;
            done <= 1'b0;
        end else if (kernel_start) begin
            block_idx <= 8'd0;
            block_dim <= BLOCK_SIZE;
            active_thread_count <= thread_count < BLOCK_SIZE ? thread_count : BLOCK_SIZE;
            next_block <= 8'd0;
            done <= 1'b0;
        end else begin
            if (active_thread_count > 0) begin
                if (block_idx < (thread_count - 1) / BLOCK_SIZE) begin
                    block_idx <= block_idx + 8'd1;
                    next_block <= next_block + 8'd1;
                end else begin
                    done <= 1'b1;
                    active_thread_count <= 8'd0;
                end
            end else begin
                done <= 1'b1;
            end
        end
    end
endmodule
