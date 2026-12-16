// 3-bit Down Counter - Verilog Design
// Positive-edge triggered, synchronous active-high reset
`timescale 1ns / 1ps

module down_counter(
    input clk,
    input rst,
    output reg [2:0] count
);

    always @(posedge clk) begin
        if (rst)
            count <= 3'b111;
        else
            count <= count - 1'b1;
    end

endmodule
