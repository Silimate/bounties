#!/bin/sh
# usage: submod_upto.sh <yosys>
set -e
cat > submod_upto.v <<EOT
module top(input [0:3] a, input [3:0] b, output [0:3] y, output [3:0] z);
  assign y = ~a;
  assign z = ~b;
endmodule
EOT
"$1" -q -p "read_verilog submod_upto.v; submod -name sub t:\$not; write_verilog -noattr submod_upto_out.v"

# Check that the [0:3] range is preserved for input and output ports
count_a=$(grep -c 'input \[0:3\] a' submod_upto_out.v || true)
count_y=$(grep -c 'output \[0:3\] y' submod_upto_out.v || true)
if [ "$count_a" -ne 2 ] || [ "$count_y" -ne 2 ]; then
  echo "Test failed: Port range [0:3] was reversed to [3:0] in the submodule."
  echo "This confirms the bug in Yosys 'submod' command where wire->upto is not copied."
  exit 1
fi

# Check that the [3:0] range is preserved for input and output ports
count_b=$(grep -c 'input \[3:0\] b' submod_upto_out.v || true)
count_z=$(grep -c 'output \[3:0\] z' submod_upto_out.v || true)
if [ "$count_b" -ne 2 ] || [ "$count_z" -ne 2 ]; then
  echo "Test failed: Port range [3:0] was incorrectly modified in the submodule."
  exit 1
fi

echo "Test passed! The submod command correctly preserved port ranges."