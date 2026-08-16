`include "isa_defs.vh"

module scheduler(
    input clk,
    input reset,
    input kernel_start,
    input [7:0] thread_count,
    output reg [7:0] active_thread_idx,
    output reg block_ready,
    output reg kernel_done
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            active_thread_idx <= 8'd0;
            block_ready <= 1'b0;
            kernel_done <= 1'b0;
        end else if (kernel_start) begin
            active_thread_idx <= 8'd0;
            block_ready <= 1'b1;
            kernel_done <= 1'b0;
        end else begin
            if (active_thread_idx < thread_count - 8'd1) begin
                active_thread_idx <= active_thread_idx + 8'd1;
                block_ready <= 1'b1;
            end else begin
                active_thread_idx <= 8'd0;
                block_ready <= 1'b0;
                kernel_done <= 1'b1;
            end
        end
    end
endmodule
