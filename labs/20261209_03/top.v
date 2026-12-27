module top(input clk,resetn,output [1:0] led);
wire a,b;
ls74_0 first(.clk(clk),.d(a),.pre_n(1'b1),.clr_n(resetn),.q(led[0]),.qn(a));
ls74_0 second(.clk(led[0]),.d(b),.pre_n(1'b1),.clr_n(resetn),.q(led[1]),.qn(b));
endmodule