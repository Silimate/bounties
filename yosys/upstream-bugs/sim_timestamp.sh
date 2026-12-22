#!/bin/sh
# usage: sim_timestamp.sh <yosys>
# Replays a VCD that runs to 3 ms at 1 ps resolution (past 2^31 ticks) and checks the written times.
cat > sim_timestamp.v <<EOT
module top(input clk, output reg q); always @(posedge clk) q <= ~q; endmodule
EOT
cat > sim_timestamp_in.vcd <<EOT
\$timescale 1ps \$end
\$scope module top \$end
\$var wire 1 ! clk \$end
\$upscope \$end
\$enddefinitions \$end
#0
0!
#1000000000
1!
#2000000000
0!
#3000000000
1!
EOT
"$1" -q -p "read_verilog sim_timestamp.v; proc; sim -r sim_timestamp_in.vcd -scope top -clock clk -zinit -vcd sim_timestamp_out.vcd top"
grep '^#\|timescale' sim_timestamp_out.vcd
awk '/^#/ { t = substr($0, 2) + 0; if (t < p) bad = 1; p = t } END { exit bad }' sim_timestamp_out.vcd
