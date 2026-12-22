#!/bin/sh
# usage: many_modules.sh <yosys>
# Runs three passes on a design with 2500 small modules. Each should take well under a second.
awk 'BEGIN {
	for (i = 0; i < 2500; i++) {
		printf "module \\m%d\n  wire input 1 \\c\n  wire input 2 \\d\n  attribute \\init 1'"'"'0\n  wire output 3 \\p\n  attribute \\init 1'"'"'0\n  wire output 4 \\q\n", i
		for (k = 0; k < 2; k++)
			printf "  cell $dff \\f%d\n    parameter \\WIDTH 1\n    parameter \\CLK_POLARITY 1'"'"'1\n    connect \\CLK \\c\n    connect \\D \\d\n    connect \\Q %s\n  end\n", k, k ? "\\q" : "\\p"
		print "end"
	}
}' > many_modules.il
bad=0
for pass in "setundef -undriven -zero" "submod" "opt_dff -sat"; do
	"$1" -d -p "read_rtlil many_modules.il; $pass" < /dev/null > many_modules.log || exit 1
	name=${pass%% *}
	t=$(awk -v n="$name" '$NF == n && $(NF-1) == "sec" { print $(NF-2) }' many_modules.log)
	echo "$pass: $t s"
	awk -v t="$t" 'BEGIN { exit !(t == "" || t > 1) }' && bad=1
done
exit $bad
