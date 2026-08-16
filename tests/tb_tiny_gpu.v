`timescale 1ns/1ps

module tb_tiny_gpu;

    reg clk;
    reg reset;
    reg start;
    reg [7:0] thread_count_in;
    reg [7:0] data_addr;
    reg [7:0] data_in;
    reg data_write_en;
    reg [7:0] pmem_addr;
    reg [15:0] pmem_data;
    reg pmem_write_en;
    wire [7:0] data_out;

    tiny_gpu_top uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .thread_count_in(thread_count_in),
        .data_addr(data_addr),
        .data_in(data_in),
        .data_write_en(data_write_en),
        .pmem_addr(pmem_addr),
        .pmem_data(pmem_data),
        .pmem_write_en(pmem_write_en),
        .data_out(data_out)
    );

    initial begin
        clk = 0;
        reset = 1;
        start = 0;
        thread_count_in = 8'd0;
        data_addr = 8'd0;
        data_in = 8'd0;
        data_write_en = 1'b0;
        pmem_addr = 8'd0;
        pmem_data = 16'd0;
        pmem_write_en = 1'b0;

        #10 reset = 0;
        #10 start = 1;
        thread_count_in = 8'd8;

        #20 start = 0;
        #200 $finish;
    end

    always #5 clk = ~clk;

endmodule
