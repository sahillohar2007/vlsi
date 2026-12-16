// 4:1 Multiplexer - Testbench
`timescale 1ns / 1ps

module mux_tb;

    // Inputs
    reg a, b, c, d;
    reg s1, s0;

    // Output
    wire y;

    // Instantiate the Unit Under Test
    mux4to1 uut (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .s1(s1),
        .s0(s0),
        .y(y)
    );

    initial begin
        a = 0;
        b = 1;
        c = 0;
        d = 1;

        s1 = 0; s0 = 0; #10;
        s1 = 0; s0 = 1; #10;
        s1 = 1; s0 = 0; #10;
        s1 = 1; s0 = 1; #10;

        $finish;
    end

endmodule
