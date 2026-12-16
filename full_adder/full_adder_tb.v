// Full Adder Testbench
`timescale 1ns / 1ps

module full_adder_tb;
    reg a;
    reg b;
    reg cin;

    wire sum;
    wire carry;

    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        {a, b, cin} = 3'b000; #10;
        {a, b, cin} = 3'b001; #10;
        {a, b, cin} = 3'b010; #10;
        {a, b, cin} = 3'b011; #10;
        {a, b, cin} = 3'b100; #10;
        {a, b, cin} = 3'b101; #10;
        {a, b, cin} = 3'b110; #10;
        {a, b, cin} = 3'b111; #10;
        $finish;
    end
endmodule

// Expected truth table
// A  B  CIN | SUM  CARRY
// 0  0   0  |  0     0
// 0  0   1  |  1     0
// 0  1   0  |  1     0
// 0  1   1  |  0     1
// 1  0   0  |  1     0
// 1  0   1  |  0     1
// 1  1   0  |  0     1
// 1  1   1  |  1     1
