`timescale 1ns/1ps
module tb;
reg [2:0] sw;
wire y;
top dut(sw,y);
integer i;
initial begin
 for(i=0;i<8;i=i+1) begin
  sw=i; #100;
  if(y!==sw[sw[2]]) begin $display("FAIL"); $finish; end
 end
 $display("PASS mux"); $finish;
end
endmodule