`include "isa_defs.vh"

module tiny_gpu_top(
    input clk,
    input reset,
    input start,
    input [7:0] thread_count_in,
    input [7:0] data_addr,
    input [7:0] data_in,
    input data_write_en,
    input [7:0] pmem_addr,
    input [15:0] pmem_data,
    input pmem_write_en,
    output [7:0] data_out
);

    wire [7:0] dmem_addr;
    wire [7:0] dmem_write_data;
    wire dmem_write_en;
    wire [7:0] dmem_read_data;
    wire dmem_read_valid;

    wire [7:0] pmem_read_data;

    wire [7:0] block_idx;
    wire [7:0] block_dim;
    wire [7:0] active_thread_count;
    wire dispatcher_done;
    wire kernel_start;
    wire kernel_done;

    device_control dc (
        .clk(clk),
        .reset(reset),
        .start(start),
        .thread_count_in(thread_count_in),
        .thread_count(active_thread_count),
        .kernel_start(kernel_start),
        .kernel_done(kernel_done)
    );

    dispatcher d (
        .clk(clk),
        .reset(reset),
        .kernel_start(kernel_start),
        .thread_count(active_thread_count),
        .block_idx(block_idx),
        .block_dim(block_dim),
        .active_thread_count(active_thread_count),
        .done(dispatcher_done)
    );

    program_memory pm (
        .clk(clk),
        .addr(pmem_addr),
        .write_en(pmem_write_en),
        .write_data(pmem_data),
        .read_data(pmem_read_data)
    );

    data_memory dm (
        .clk(clk),
        .addr(data_addr),
        .write_en(data_write_en),
        .write_data(data_in),
        .read_data(dmem_read_data)
    );

    assign data_out = dmem_read_data;
endmodule
