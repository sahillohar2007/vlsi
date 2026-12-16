// Full Adder using Two Half Adders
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

module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output carry
);
    wire s1, c1, c2;

    half_adder HA1 (
        .a(a), .b(b), .sum(s1), .carry(c1)
    );

    half_adder HA2 (
        .a(s1), .b(cin), .sum(sum), .carry(c2)
    );

    assign carry = c1 | c2;
endmodule
