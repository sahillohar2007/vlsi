// Half Adder - Verilog Design (Behavioral Modeling)
`timescale 1ns / 1ps

module half_adder(
    input a,
    input b,
    output reg sum,
    output reg carry
);

    always @(*) begin
        sum   = a ^ b;
        carry = a & b;
    end

endmodule
