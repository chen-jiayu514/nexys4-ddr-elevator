module top(input clk,resetn,output reg [7:0] seg,an);
reg [3:0] startup=15;
always @(posedge clk) startup<={startup[2:0],~resetn};
wire rst=startup[3];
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
  an<=255;seg<=255; ticks<=0; latch_calls<=0; ir<=0; dr<=0;
 end else begin
  ticks<=ticks+1;
  if(access && !addr[16]) begin
   if(wr) ram[addr[11:2]]<=data;
   reply<=ram[addr[11:2]];
  end else if(access) case(addr[3:2])
   1:reply<=ticks;
   2:if(wr) an<=data[7:0];
   3:if(wr) seg<=data[7:0];
  endcase
 end
end
cpu core(.Clk(clk),.Reset(rst),.Interrupt(1'b0),.Interrupt_Address(32'b0),
 .Instr_Addr(pc),.Instr(ins),.I_AS(fetch),.IReady(ir),.IWAIT(1'b0),.ICE(1'b0),.IUE(1'b0),
 .Data_Addr(addr),.Data_Read(reply),.Data_Write(data),.D_AS(access),
 .Read_Strobe(rd),.Write_Strobe(wr),.DReady(dr),.DWait(1'b0),.DCE(1'b0),.DUE(1'b0));
endmodule
