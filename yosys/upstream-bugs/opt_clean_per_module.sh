#!/bin/sh
# usage: opt_clean_per_module.sh <yosys>
# Times opt_clean on every module, one module at a time, in designs of 750 and 1500 modules.
for n in 750 1500; do
	awk -v n=$n 'BEGIN { for (i = 0; i < n; i++) printf "module \\m%d\n  wire input 1 \\a\n  wire output 2 \\y\n  connect \\y \\a\nend\n", i }' > opt_clean_$n.il
	awk -v n=$n 'BEGIN { print "read_rtlil opt_clean_" n ".il"; for (i = 0; i < n; i++) print "opt_clean m" i }' > opt_clean_$n.ys
	"$1" -d opt_clean_$n.ys < /dev/null | awk -v n=$n '$NF == "opt_clean" && $(NF-1) == "sec" { print n " modules: " $(NF-2) " s" }'
done
