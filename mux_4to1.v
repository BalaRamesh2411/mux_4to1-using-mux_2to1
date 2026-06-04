`include "mux_2to1.v"
module mux_4to1(i,sel,y);
input [3:0]i;
input [1:0]sel;
output y;
wire n1,n2;
mux_2to1 u0(.i(i[1:0]), .s(sel[0]), .y(n1));
mux_2to1 u1(.i(i[3:2]), .s(sel[0]), .y(n2));
mux_2to1 u2(.i({n2,n1}), .s(sel[1]), .y(y));
endmodule
