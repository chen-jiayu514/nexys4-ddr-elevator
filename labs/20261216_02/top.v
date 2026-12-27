module top(input clk,resetn,input [15:0] sw,input [4:0] btn,output reg [15:0] led,output tx);
reg [3:0] startup=15;
always @(posedge clk) startup<={startup[2:0],~resetn};
wire rst=startup[3];
reg [9:0] shift=1023;
reg [3:0] bits=0;
reg [9:0] timer=0;
assign tx=shift[0];
always @(posedge clk) begin
 if(rst) begin shift<=1023;bits<=0;timer<=0;end
 else if(bits==0) begin
  if(access && wr && addr[16] && addr[3:2]==0) begin
   shift<={1'b1,data[7:0],1'b0};bits<=10;timer<=867;
  end
 end else if(timer==0) begin
  shift<={1'b1,shift[9:1]};bits<=bits-1;timer<=867;
 end else timer<=timer-1;
end
reg [20:0] sync1,sync2;
always @(posedge clk) begin sync1<={btn,sw};sync2<=sync1;end
wire [31:0] pc,addr,data;
wire fetch,access,rd,wr;
reg ir=0,dr=0;
reg [31:0] ins,reply,ticks;
reg [4:0] latch_calls;
reg [31:0] rom[0:1023],ram[0:1023];
initial begin
 $readmemh("code.mem",rom);
 $readmemh("code.mem",ram);
end
always @(posedge clk) begin
 ir<=fetch; dr<=access;
 if(fetch) ins<=rom[pc[11:2]];
 if(rst) begin
  led<=0; ticks<=0; latch_calls<=0; ir<=0; dr<=0;
 end else begin
  ticks<=ticks+1;
  if(access && !addr[16]) begin
   if(wr) ram[addr[11:2]]<=data;
   reply<=ram[addr[11:2]];
  end else if(access) case(addr[3:2])
   1:reply<=ticks;
   0:reply<=bits;
   2:begin reply<=sync2[15:0]; if(wr) led<=data[15:0];end
   3:reply<=sync2[20:16];
  endcase
 end
end
cpu core(.Clk(clk),.Reset(rst),.Interrupt(1'b0),.Interrupt_Address(32'b0),
 .Instr_Addr(pc),.Instr(ins),.I_AS(fetch),.IReady(ir),.IWAIT(1'b0),.ICE(1'b0),.IUE(1'b0),
 .Data_Addr(addr),.Data_Read(reply),.Data_Write(data),.D_AS(access),
 .Read_Strobe(rd),.Write_Strobe(wr),.DReady(dr),.DWait(1'b0),.DCE(1'b0),.DUE(1'b0));
endmodule
