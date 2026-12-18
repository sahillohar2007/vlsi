`timescale 1ns / 1ps

module d_ff(input d,clk,rst,output reg q);
	always@(posedge clk)begin
		if(rst)
			q<=0;
		else
			q<=d;
	end
endmodule

module siso(input sin,clk,rst,output sout);
	wire q0,q1,q2;
	
	d_ff d1 (.clk(clk),.rst(rst),.d(sin),.q(q0));
	d_ff d2 (.clk(clk),.rst(rst),.d(q0),.q(q1));
	d_ff d3 (.clk(clk),.rst(rst),.d(q1),.q(q2));
	d_ff d4 (.clk(clk),.rst(rst),.d(q2),.q(sout));
	
endmodule
