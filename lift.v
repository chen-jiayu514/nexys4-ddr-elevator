module lift #(parameter SECOND=100000000, FILTER=1000000)(
input clk,resetn,input [4:0] btn,output [4:0] led,output reg [7:0] an,seg);
(* ASYNC_REG="TRUE" *) reg [1:0] sync=0;
always @(posedge clk) sync<={sync[0],resetn};
wire rst=!sync[1];
(* ASYNC_REG="TRUE" *) reg [4:0] a=0,b=0;
reg [4:0] key=0,prev=0;
always @(posedge clk) begin a<=btn; b<=a; prev<=key; end
genvar i;
generate for(i=0;i<5;i=i+1) begin: debounce
 reg [19:0] count=0;
 always @(posedge clk)
 if(rst) begin count<=0; key[i]<=0; end
 else if(key[i]==b[i]) count<=0;
 else if(count==FILTER-1) begin count<=0; key[i]<=b[i]; end
 else count<=count+1;
end endgenerate
wire [4:0] call_in=key & ~prev;
wire [2:0] floor;
`ifdef MB
processor #(.SECOND(SECOND)) controller(clk,rst,call_in,led,floor);
`else
dispatch #(.SECOND(SECOND)) controller(clk,rst,call_in,led,floor);
`endif
reg [16:0] scan=0;
reg [25:0] blink=0;
always @(posedge clk) begin
 scan<=scan+1;
 blink<=blink==SECOND/2-1 ? 0 : blink+1;
end
wire [2:0] pos=scan[16:14];
wire [2:0] digit=pos==0 ? floor : 8-pos;
always @* begin
 an=~(8'b1<<pos);
 if(pos==1 || pos==2 || (pos>=3 && digit==floor && blink<SECOND/4)) an=255;
 case(digit)
 1:seg=8'hf9;
 2:seg=8'ha4;
 3:seg=8'hb0;
 4:seg=8'h99;
 5:seg=8'h92;
 default:seg=255;
 endcase
end
endmodule

module dispatch #(parameter SECOND=100000000)(input clk,rst,input [4:0] request,
 output reg [4:0] pending,output reg [2:0] floor);
reg up,moving;
reg [27:0] left;
wire [4:0] q=pending^request;
wire [4:0] here=1<<(floor-1);
wire above=|(q & ~(here | (here-5'd1)));
wire below=|(q & (here-5'd1));
always @(posedge clk)
 if(rst) begin floor<=1; pending<=0; up<=1; moving<=0; left<=0; end
 else begin
 pending<=q;
 if(left!=0) begin
   left<=left-1;
   if(left==1 && moving) begin floor<=up ? floor+1 : floor-1; moving<=0; end
 end else if(|(q & here)) begin pending<=q & ~here; left<=SECOND-1; end
 else if(above || below) begin
   up<=above && (up || !below);
   moving<=1; left<=2*SECOND;
 end
 end
endmodule
