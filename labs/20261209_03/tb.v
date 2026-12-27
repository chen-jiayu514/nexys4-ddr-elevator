`timescale 1ns/1ps
module tb;
reg clk=0,rn=0;
wire [1:0] led;
top dut(clk,rn,led);
always #5 clk=~clk;
integer i;
initial begin
 #12 rn=1;
 for(i=1;i<=16;i=i+1) begin
  @(negedge clk);
  if(led[0]!==i[0] || led[1]!==(((i+1)>>1)&1)) begin $display("FAIL"); $finish; end
 end
 $display("PASS divider"); $finish;
end
endmodule