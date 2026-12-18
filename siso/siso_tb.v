`timescale 1ns / 1ps

module siso_tb;
	reg clk,rst,sin;
	wire sout;
	
	siso uut (.clk(clk),.rst(rst),.sin(sin),.sout(sout));
	
	initial clk=0;
	always #5 clk=~clk;
	
	initial begin
		rst=1;sin=0;#10;
		rst=0;
		sin=1;#10;
		sin=0;#10;
		sin=1;#10;
		sin=1;#10;
		$finish;
	end
		
endmodule
