#!/bin/sh
# usage: splitnets_order.sh <yosys>
# Runs the same splitnets script 40 times. The split wires should come out in the same order every time.
cat > splitnets_order.v <<EOT
module top(input clk, input [7:0] a, b, output [7:0] y);
  wire [7:0] w0, w1, w2, w3, w4, w5, w6, w7;
  assign w0 = a ^ b; assign w1 = w0 + a; assign w2 = w1 & b; assign w3 = w2 - a;
  assign w4 = w3 | w0; assign w5 = w4 + w1; assign w6 = w5 ^ w2; assign w7 = w6 + w3; assign y = w7;
endmodule
EOT
cat > splitnets_other.v <<EOT
module junk(input [7:0] a, output [7:0] y);
  wire [63:0] t; genvar i;
  generate for (i = 0; i < 60; i = i + 1) begin : g
    wire [7:0] n, m; assign n = a + i; assign m = n ^ a; assign t[i] = ^m;
  end endgenerate
  assign y = t[7:0];
endmodule
EOT
cat > splitnets_order.ys <<EOT
read_verilog splitnets_other.v
synth
design -reset
read_verilog splitnets_order.v
proc
splitnets
write_rtlil splitnets_order.il
EOT
i=0; differ=0
while [ $i -lt 40 ]; do
	"$1" -q splitnets_order.ys < /dev/null > /dev/null 2>&1 || exit 2
	grep 'wire' splitnets_order.il | grep -o '[^ ]*\[[0-9]*\]$' > splitnets_run.txt
	[ -s splitnets_run.txt ] || exit 2
	[ $i = 0 ] && cp splitnets_run.txt splitnets_first.txt
	cmp -s splitnets_first.txt splitnets_run.txt || differ=$((differ + 1))
	i=$((i + 1))
done
echo "$differ of 40 runs differ from the first"
[ $differ = 0 ]
