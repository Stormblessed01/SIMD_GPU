`include "isa_defs.vh"

module gpu_core(
    input clk,
    input reset,
    input [7:0] block_idx,
    input [7:0] block_dim,
    input [7:0] thread_idx,
    input [15:0] instr,
    input [7:0] mem_data_in,
    input mem_data_valid,
    output [7:0] mem_addr,
    output mem_req_valid,
    output mem_write,
    output [7:0] mem_write_data,
    output [7:0] out_value,
    output done
);

    thread_unit tu (
        .clk(clk),
        .reset(reset),
        .block_idx(block_idx),
        .block_dim(block_dim),
        .thread_idx(thread_idx),
        .instr(instr),
        .mem_data_in(mem_data_in),
        .mem_data_valid(mem_data_valid),
        .mem_addr(mem_addr),
        .mem_req_valid(mem_req_valid),
        .mem_write(mem_write),
        .mem_write_data(mem_write_data),
        .result(out_value),
        .done(done)
    );
endmodule
