`ifndef ISA_DEFS_VH
`define ISA_DEFS_VH

`define REG_COUNT 16
`define REG_R0 4'd0
`define REG_R1 4'd1
`define REG_R2 4'd2
`define REG_R3 4'd3
`define REG_R4 4'd4
`define REG_R5 4'd5
`define REG_R6 4'd6
`define REG_R7 4'd7
`define REG_R8 4'd8
`define REG_R9 4'd9
`define REG_R10 4'd10
`define REG_R11 4'd11
`define REG_R12 4'd12
`define REG_BLOCK_IDX 4'd13
`define REG_BLOCK_DIM 4'd14
`define REG_THREAD_IDX 4'd15

`define OP_BRNZP 4'd0
`define OP_CMP 4'd1
`define OP_ADD 4'd2
`define OP_SUB 4'd3
`define OP_MUL 4'd4
`define OP_DIV 4'd5
`define OP_LDR 4'd6
`define OP_STR 4'd7
`define OP_CONST 4'd8
`define OP_RET 4'd9

`define MEM_DEPTH 256
`define PMEM_DEPTH 256
`define BLOCK_DIM 8
`define TRACE_WIDTH 16

`endif
