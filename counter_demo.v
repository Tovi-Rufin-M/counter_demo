/*
counter demo

description:
    this is an counter demo using gate lavel modeling

design tech:
    macalipsay, tovi R.

date:
    4 june 2026
*/

module counter_demo(b, clk, rst_n);
	// ports
	input clk, rst_n;
	output [3:0] b;
	
	////////// counter
	reg [3:0] cnt;
	
	always @(posedge clk, negedge rst_n) begin
		if (!rst_n) cnt <= 4'b0;
		else begin
			if (cnt == 4'd15) cnt <= 4'b0;
			else              cnt <= cnt + 4'b1;
		end
	end
	
	assign b = cnt;
	
endmodule
