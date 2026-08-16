`include "isa_defs.vh"

module thread_unit(
    input clk,
    input reset,
    input [7:0] block_idx,
    input [7:0] block_dim,
    input [7:0] thread_idx,
    input [15:0] instr,
    input [7:0] mem_data_in,
    input mem_data_valid,
    output reg [7:0] mem_addr,
    output reg mem_req_valid,
    output reg mem_write,
    output reg [7:0] mem_write_data,
    output reg [7:0] result,
    output reg done
);

    reg [7:0] r [0:`REG_COUNT-1];
    reg [7:0] pc;
    reg [2:0] nzp;
    reg [7:0] tmp;
    integer i;

    initial begin
        for (i = 0; i < `REG_COUNT; i = i + 1) begin
            r[i] = 8'd0;
        end
        pc = 8'd0;
        nzp = 3'b000;
        done = 1'b0;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < `REG_COUNT; i = i + 1) begin
                r[i] <= 8'd0;
            end
            pc <= 8'd0;
            nzp <= 3'b000;
            mem_req_valid <= 1'b0;
            mem_write <= 1'b0;
            mem_write_data <= 8'd0;
            done <= 1'b0;
        end else begin
            r[`REG_BLOCK_IDX] <= block_idx;
            r[`REG_BLOCK_DIM] <= block_dim;
            r[`REG_THREAD_IDX] <= thread_idx;

            if (instr[15:12] == `OP_LDR) begin
                mem_addr <= r[instr[3:0]];
                mem_req_valid <= 1'b1;
                mem_write <= 1'b0;
                tmp <= r[instr[3:0]];
            end else if (instr[15:12] == `OP_STR) begin
                mem_addr <= r[instr[3:0]];
                mem_write_data <= r[instr[7:4]];
                mem_req_valid <= 1'b1;
                mem_write <= 1'b1;
            end else begin
                mem_req_valid <= 1'b0;
                mem_write <= 1'b0;
            end

            if (mem_data_valid) begin
                r[instr[7:4]] <= mem_data_in;
            end

            case (instr[15:12])
                `OP_ADD: begin
                    r[instr[11:8]] <= r[instr[7:4]] + r[instr[3:0]];
                end
                `OP_SUB: begin
                    r[instr[11:8]] <= r[instr[7:4]] - r[instr[3:0]];
                end
                `OP_MUL: begin
                    r[instr[11:8]] <= r[instr[7:4]] * r[instr[3:0]];
                end
                `OP_DIV: begin
                    r[instr[11:8]] <= (r[instr[3:0]] == 8'd0) ? 8'd0 : (r[instr[7:4]] / r[instr[3:0]]);
                end
                `OP_CMP: begin
                    if (r[instr[7:4]] < r[instr[3:0]]) nzp <= 3'b100;
                    else if (r[instr[7:4]] == r[instr[3:0]]) nzp <= 3'b010;
                    else nzp <= 3'b001;
                end
                `OP_CONST: begin
                    r[instr[11:8]] <= instr[7:0];
                end
                `OP_RET: begin
                    done <= 1'b1;
                end
                default: begin
                end
            endcase

            pc <= pc + 8'd1;
        end
    end
endmodule
