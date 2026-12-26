`timescale 1ns/1ps
module test;
reg clk=0,rn=0;
reg [4:0] btn=0;
wire [4:0] led;
wire [7:0] an,seg;
lift #(.SECOND(2000),.FILTER(5)) dut(clk,rn,btn,led,an,seg);
always #5 clk=~clk;
task press(input [4:0] k);
begin btn=k; #200; btn=0; #200; end
endtask
always @(dut.floor) $display("t=%t floor=%d LED=%b",$time,dut.floor,led);
initial begin
 #500 rn=1; #3000;
 press(20); #3000;
 if(led!==20) begin $display("FAIL calls %b",led); $finish; end
 wait(dut.floor==2); press(1);
 wait(dut.floor==3); #2000;
 if(led!==17) begin $display("FAIL midway"); $finish; end
 wait(dut.floor==5); #2000;
 if(led!==1) begin $display("FAIL reverse"); $finish; end
 wait(dut.floor==1); #2000;
 if(led!==0) $display("FAIL clear");
 else begin
   $display("PASS route 1-3-5-1");
   btn=2; #20; btn=0; #5000;
   if(led!==0) begin $display("FAIL bounce"); $finish; end
   btn=2; wait(dut.floor==2); #30000;
   if(led!==0 || dut.floor!==2) begin $display("FAIL hold"); $finish; end
   btn=0; #500; press(8); #3000;
   if(led!==8) begin $display("FAIL button 4"); $finish; end
   rn=0; #500;
   if(led!==0 || dut.floor!==1) $display("FAIL reset");
   else $display("PASS debounce hold reset");
 end
 rn=1; #3000;
 press(4); #2000;
 if(led!==4) begin $display("FAIL add 3"); $finish; end
 press(16); #2000;
 if(led!==20) begin $display("FAIL add 5"); $finish; end
 press(4); #2000;
 if(led!==16) begin $display("FAIL cancel 3"); $finish; end
 wait(dut.floor==3); #45000;
 if(dut.floor!==4 || led!==16) begin $display("FAIL unwanted stop"); $finish; end
 wait(dut.floor==5); #25000;
 if(led!==0) begin $display("FAIL destination"); $finish; end
 $display("PASS cancel 3 and continue to 5");
 press(1); #3000; press(1); #90000;
 if(led!==0 || dut.floor!==4) begin $display("FAIL cancel last"); $finish; end
 $display("PASS cancel last stops at next floor");
 $finish;
end
initial begin #900000; $display("FAIL timeout"); $finish; end
endmodule


