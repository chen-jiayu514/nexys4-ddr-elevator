module divider #(parameter N=100000000)(input clk,resetn,output tick);
reg [26:0] count=0;
assign tick=count==N-1;
always @(posedge clk) if(!resetn || tick) count<=0; else count<=count+1;
endmodule
module top(input clk,resetn,output reg [3:0] led);
wire tick;
divider timer(clk,resetn,tick);
wire [3:0] state,next_state;
assign next_state=tick ? (state==11?0:state+1) : state;
genvar i;
generate for(i=0;i<4;i=i+1) begin:counter
 ls74_0 stage(.clk(clk),.pre_n(1'b1),.clr_n(resetn),.d(next_state[i]),.q(state[i]));
end endgenerate
always @* case(state)
0:led=4'h1;
1:led=4'h3;
2:led=4'h7;
3:led=4'hf;
4:led=4'he;
5:led=4'hc;
6:led=4'h8;
7:led=4'h0;
8:led=4'h3;
9:led=4'h6;
10:led=4'hd;
11:led=4'h9;
default:led=1;
endcase
endmodule