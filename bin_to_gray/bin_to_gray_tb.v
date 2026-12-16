// 4-bit Binary to Gray Code Converter - Testbench
`timescale 1ns / 1ps

module bin2grey_tb;

    // Inputs
    reg b3;
    reg b2;
    reg b1;
    reg b0;

    // Outputs
    wire g3;
    wire g2;
    wire g1;
    wire g0;

    // Instantiate the Unit Under Test
    bin_to_grey uut (
        .b3(b3),
        .b2(b2),
        .b1(b1),
        .b0(b0),
        .g3(g3),
        .g2(g2),
        .g1(g1),
        .g0(g0)
    );

    initial begin
        {b3,b2,b1,b0} = 4'b0000; #10;
        {b3,b2,b1,b0} = 4'b0001; #10;
        {b3,b2,b1,b0} = 4'b0010; #10;
        {b3,b2,b1,b0} = 4'b0011; #10;
        {b3,b2,b1,b0} = 4'b0100; #10;
        {b3,b2,b1,b0} = 4'b0101; #10;
        {b3,b2,b1,b0} = 4'b0110; #10;
        {b3,b2,b1,b0} = 4'b0111; #10;
        {b3,b2,b1,b0} = 4'b1000; #10;
        {b3,b2,b1,b0} = 4'b1001; #10;
        {b3,b2,b1,b0} = 4'b1010; #10;
        {b3,b2,b1,b0} = 4'b1011; #10;
        {b3,b2,b1,b0} = 4'b1100; #10;
        {b3,b2,b1,b0} = 4'b1101; #10;
        {b3,b2,b1,b0} = 4'b1110; #10;
        {b3,b2,b1,b0} = 4'b1111; #10;

        $finish;
    end

endmodule


// Binary to Gray code conversion table
// Binary | Gray
//  0000  | 0000
//  0001  | 0001
//  0010  | 0011
//  0011  | 0010
//  0100  | 0110
//  0101  | 0111
//  0110  | 0101
//  0111  | 0100
//  1000  | 1100
//  1001  | 1101
//  1010  | 1111
//  1011  | 1110
//  1100  | 1010
//  1101  | 1011
//  1110  | 1001
//  1111  | 1000
