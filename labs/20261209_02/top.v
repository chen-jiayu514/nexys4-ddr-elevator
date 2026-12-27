module top(input clk,resetn,output [7:0] seg,an);
wire [3:0] so,st,mo,mt;
assign an[7:4]=4'hf;
clock_bd system(.clk(clk),.clr(~resetn),.digits({mt,mo,st,so}),
 .an(an[3:0]),.dp(seg[7]),.seg(seg[6:0]),
 .clear_so(~resetn), .so_qa(so[0]), .so_qb(so[1]), .so_qc(so[2]), .so_qd(so[3]),
 .clear_st(~resetn | (st[2] & st[1])), .st_qa(st[0]), .st_qb(st[1]), .st_qc(st[2]), .st_qd(st[3]),
 .clear_mo(~resetn), .mo_qa(mo[0]), .mo_qb(mo[1]), .mo_qc(mo[2]), .mo_qd(mo[3]),
 .clear_mt(~resetn | (mt[2] & mt[1])), .mt_qa(mt[0]), .mt_qb(mt[1]), .mt_qc(mt[2]), .mt_qd(mt[3]));
endmodule
