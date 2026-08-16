`include "isa_defs.vh"

module memory_controller(
    input clk,
    input reset,
    input [7:0] req_addr,
    input req_valid,
    input req_write,
    input [7:0] req_data,
    output reg mem_busy,
    output reg [7:0] mem_out,
    output reg mem_valid,
    output reg [7:0] mem_addr,
    output reg mem_write,
    output reg [7:0] mem_write_data,
    input [7:0] ext_data_in,
    input ext_valid
);

    reg [7:0] pending_addr;
    reg [7:0] pending_data;
    reg pending_write;
    reg pending_valid;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            mem_busy <= 1'b0;
            mem_out <= 8'd0;
            mem_valid <= 1'b0;
            mem_addr <= 8'd0;
            mem_write <= 1'b0;
            mem_write_data <= 8'd0;
            pending_valid <= 1'b0;
            pending_addr <= 8'd0;
            pending_data <= 8'd0;
            pending_write <= 1'b0;
        end else begin
            if (req_valid && !mem_busy) begin
                pending_addr <= req_addr;
                pending_data <= req_data;
                pending_write <= req_write;
                pending_valid <= 1'b1;
                mem_busy <= 1'b1;
                mem_addr <= req_addr;
                mem_write <= req_write;
                mem_write_data <= req_data;
            end else if (mem_busy && ext_valid) begin
                mem_busy <= 1'b0;
                mem_valid <= 1'b1;
                mem_out <= ext_data_in;
                pending_valid <= 1'b0;
            end else begin
                mem_valid <= 1'b0;
            end
        end
    end
endmodule
