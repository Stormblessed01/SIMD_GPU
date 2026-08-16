`include "isa_defs.vh"

module program_memory(
    input clk,
    input [7:0] addr,
    input write_en,
    input [15:0] write_data,
    output reg [15:0] read_data
);

    reg [15:0] mem [0:`PMEM_DEPTH-1];

    integer i;

    initial begin
        for (i = 0; i < `PMEM_DEPTH; i = i + 1) begin
            mem[i] = 16'd0;
        end
    end

    always @(posedge clk) begin
        if (write_en) begin
            mem[addr] <= write_data;
        end
        read_data <= mem[addr];
    end
endmodule
