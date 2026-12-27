module MUX(input a,b,s,output y);
 assign y=s?b:a;
endmodule
module top(input [2:0] sw,output led);
 MUX mux(sw[0],sw[1],sw[2],led);
endmodule