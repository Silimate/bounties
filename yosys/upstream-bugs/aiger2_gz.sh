#!/bin/sh
# usage: aiger2_gz.sh <yosys>; the .gz output should hold the same bytes as the plain file
cat > aiger2_gz.v <<EOT
module top(input [255:0] a, b, output [255:0] y); assign y = a + b; endmodule
EOT
"$1" -q -p "read_verilog aiger2_gz.v; techmap; opt_clean; write_aiger2 aiger2_plain.aig; write_aiger2 aiger2_out.aig.gz"
gunzip -c aiger2_out.aig.gz | cmp - aiger2_plain.aig
