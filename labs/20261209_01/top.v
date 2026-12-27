module divider #(parameter N=100000000)(input clk,resetn,output tick);
reg [26:0] count=0;
assign tick=count==N-1;
always @(posedge clk) if(!resetn || tick) count<=0; else count<=count+1;
endmodule
module mod60(input clk,resetn,en,output reg [5:0] value=0);
always @(posedge clk) if(!resetn) value<=0;
else if(en) value<=value==59?0:value+1;
endmodule
module top(input clk,resetn,output reg [7:0] seg,output [7:0] an);
wire tick;
wire [5:0] s,m;
divider timer(clk,resetn,tick);
mod60 seconds(clk,resetn,tick,s);
mod60 minutes(clk,resetn,tick && s==59,m);
wire [3:0] mt=m/10,mo=m%10,st=s/10,so=s%10;
wire [15:0] digits={mt,mo,st,so};

reg [16:0] scan=0;
always @(posedge clk) scan<=scan+1;
wire [1:0] pos=scan[16:15];
assign an=~(8'b1<<pos);
wire [3:0] digit=digits>>(4*pos);
always @* case(digit)
0:seg=8'hc0;
1:seg=8'hf9;
2:seg=8'ha4;
3:seg=8'hb0;
4:seg=8'h99;
5:seg=8'h92;
6:seg=8'h82;
7:seg=8'hf8;
8:seg=8'h80;
9:seg=8'h90;
default:seg=255;
endcase
endmodule
