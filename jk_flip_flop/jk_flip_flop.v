// JK Flip-Flop - Verilog Design
// Positive-edge triggered, synchronous active-high reset
`timescale 1ns / 1ps

module jk_ff(
    input j,
    input k,
    input clk,
    input rst,
    output reg q
);

    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;     // Hold
                2'b01: q <= 1'b0;  // Reset
                2'b10: q <= 1'b1;  // Set
                2'b11: q <= ~q;    // Toggle
                default: q <= q;
            endcase
        end
    end

endmodule
