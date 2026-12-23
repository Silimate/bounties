#!/bin/sh
# usage: submod_upto_fix.sh <yosys>
set -e
cat > submod_upto_fix.v <<EOT
module top(input [0:3] a, output [0:3] y);
  assign y = ~a;
endmodule
EOT
"$1" -q -p "read_verilog submod_upto_fix.v; submod -name sub t:\$not; write_verilog -noattr submod_upto_fix_out.v"
# Check that both the top module and the submodule have the [0:3] range
count=$(grep -c 'input \[0:3\] a' submod_upto_fix_out.v)
if [ "$count" -ne 2 ]; then
  echo "Test failed: expected 2 occurrences of 'input [0:3] a', found $count"
  grep 'input' submod_upto_fix_out.v
  exit 1
fi
echo "Test passed!"