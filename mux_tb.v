`include "mux_4to1.v"
module tb;
reg [3:0]i;
reg [1:0]sel;
wire y;

mux_4to1 dut (i,sel,y);

initial begin
$display("simulation start");
$monitor("time=%0t i= %b sel=%b y=%b",
          $time, i,sel, y);
repeat(10)begin
{i,sel}=$random;
#10;
end
end
endmodule
