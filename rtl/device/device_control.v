`include "isa_defs.vh"

module device_control(
    input clk,
    input reset,
    input start,
    input [7:0] thread_count_in,
    output reg [7:0] thread_count,
    output reg kernel_start,
    output reg kernel_done
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            thread_count <= 8'd0;
            kernel_start <= 1'b0;
            kernel_done <= 1'b0;
        end else begin
            if (start) begin
                thread_count <= thread_count_in;
                kernel_start <= 1'b1;
                kernel_done <= 1'b0;
            end else if (kernel_start) begin
                kernel_done <= 1'b1;
                kernel_start <= 1'b0;
            end
        end
    end
endmodule
