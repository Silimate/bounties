#!/bin/sh
# usage: submod_upto.sh <yosys>; the submodule's port should keep the parent's [0:3] range
cat > submod_upto.v <<EOT
module top(input [0:3] a, output [0:3] y); assign y = ~a; endmodule
EOT
"$1" -q -p "read_verilog submod_upto.v; submod -name sub t:\$not; write_verilog -noattr submod_upto_out.v"
grep input submod_upto_out.v
[ "$(grep -c 'input \[0:3\] a' submod_upto_out.v)" = 2 ]
