#!/bin/sh
# This script was added in PR #7 but is redundant with submod_upto.sh.
# It now simply calls submod_upto.sh to maintain compatibility.
$(dirname "$0")/submod_upto.sh "$1"