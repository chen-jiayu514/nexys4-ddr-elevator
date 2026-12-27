module ls74(input clk,d,pre_n,clr_n,output reg q=0,output qn);
always @(posedge clk or negedge clr_n or negedge pre_n)
 if(!clr_n) q<=0;
 else if(!pre_n) q<=1;
 else q<=d;
assign qn=(!clr_n && !pre_n)?1'b1:~q;
endmodule