`include "isa_defs.vh"

module data_memory(
    input clk,
    input [7:0] addr,
    input write_en,
    input [7:0] write_data,
    output reg [7:0] read_data
);

    reg [7:0] mem [0:`MEM_DEPTH-1];

    integer i;

    initial begin
        for (i = 0; i < `MEM_DEPTH; i = i + 1) begin
            mem[i] = 8'd0;
        end
    end

    always @(posedge clk) begin
        if (write_en) begin
            mem[addr] <= write_data;
        end
        read_data <= mem[addr];
    end
endmodule
