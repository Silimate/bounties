# Bounties

UPDATE: There are 14 new bounties for [fixing Yosys bugs upstream](yosys/upstream-bugs/README.md).

This is a list of open-source bounties that would be useful to Silimate. Please contact akash at silimate dot com or create an issue in this repo if you are interested in one of these, to align on success criteria and implementation strategy.

<!--Completion of one of the technical bounties worth $1000+ qualifies you for a final-round interview with Silimate, if you'd like to apply for any full-time/intern position with us.-->

## Open-source Liaison

We regularly upstream our features/bugfixes to keep our changes in sync and get feedback from maintainers.

However, we currently have a large number of changes in our forks that we would like to upstream but do not have time to do ourselves. If you are able to upstream any of these (plus whatever edits are required by the project maintainers), you will earn a small reward ($50-100/item, depending on complexity, please discuss with us; open to higher bounties depending on amount of work required).

**IMPORTANT NOTE: IF IT'S YOUR FIRST TIME UPSTREAMING AND/OR YOU ARE UNSURE ABOUT WHICH PARTS SHOULD BE UPSTREAMED, PLEASE CREATE AN ISSUE SO WE CAN DISCUSS.**

If you try to upstream one of these but it gets rejected, please contact us anyways. We may still pay out a partial bounty as a thank you (at our discretion).

**AI POLICY:** YosysHQ [doesn't accept LLM-written code, comments or commit messages](https://blog.yosyshq.com/p/interim-yosyshq-llm-policy/), and our fork contains AI-written code. Write Yosys PRs yourself, and ask us before you copy anything from the fork. We won't pay for PRs that break this rule.

### Yosys (6 open)

Upstream: https://github.com/YosysHQ/yosys

Fork: https://github.com/Silimate/yosys

Compare: https://github.com/YosysHQ/yosys/compare/main...Silimate:yosys:main

- [ ] BUGFIX: `cmp2softlogic` with the constant on the left ($50, [details](yosys/upstream-bugs/README.md))
- [ ] BUGFIX: `stat -hierarchy` blackbox area ($50, [details](yosys/upstream-bugs/README.md))
- [ ] BUGFIX: `opt_balance_tree` deletes named wires ($50, [details](yosys/upstream-bugs/README.md))
- [ ] BUGFIX: `splitnets` wire order changes from run to run ($50, [details](yosys/upstream-bugs/README.md))
- [ ] BUGFIX: `opt_dff -sat` misses flops it could merge ($50, [details](yosys/upstream-bugs/README.md))
- [ ] SPEEDUP: `opt_clean` checks the whole design ($50, [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `.gz` output over 4 KiB is corrupt ($50, claimed by [sushishinichi1](https://github.com/sushishinichi1), [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `sdc` crash and port/pin name matching ($50, claimed by [Ayush0612005](https://github.com/Ayush0612005), in review upstream, [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `sim` support for `$fa` and 4-input gates ($50, claimed by [sushishinichi1](https://github.com/sushishinichi1), [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `sim` timestamps past 2^31 ($50, claimed by [Ayush0612005](https://github.com/Ayush0612005), in review upstream, [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `submod` port ranges ($50, claimed by [Ayush0612005](https://github.com/Ayush0612005), in review upstream, [details](yosys/upstream-bugs/README.md))
- [x] SPEEDUP: `setundef -undriven` and `submod` on designs with many modules ($50, claimed by [dhvll](https://github.com/dhvll), [details](yosys/upstream-bugs/README.md))
- [x] SPEEDUP: `ModWalker` on designs with many modules ($50, claimed by [dhvll](https://github.com/dhvll), [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: CMake `sanitize` preset flags and zlib include path ($50, claimed by [iveteamorim](https://github.com/iveteamorim), [details](yosys/upstream-bugs/README.md))
- [x] BUGFIX: `undef ID` ($50, claimed by [vs34](https://github.com/vs34))
- [x] BUGFIX: Verific `run-test.sh` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] BUGFIX: `#include <unistd.h>` in `linux_perf.cc` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] SMALLFIX: `ice40_wrapcarry` attribute abort fix for src attribute ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: abc module-level parallelism ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `splitlarge` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `breaksop` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `abc -word` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `breakreduce` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `wreduce` traversal ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `design.run_pass` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `equiv -nocells` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: RTLIL dumping/hashing ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Verilog backend split long lines ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -optimization` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -no_split_complex_ports` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -set_ignore_translate_off` ($50, claimed by [dhvll](https://github.com/dhvll), in review upstream)
- [x] FEATURE: `verific -set_relaxed_checking` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -set_relaxed_file_ext_modes` ($50, claimed by [dhvll](https://github.com/dhvll), in review upstream)
- [x] FEATURE: `verific -set_relaxed_file_libext_modes` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -ignore_module` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `verific -set_vhdl_default_library_path` ($50, claimed by [dhvll](https://github.com/dhvll), not merged)
- [x] FEATURE: `splitnets -ports_only -top_only` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti), rejected upstream)
- [x] FEATURE: `debugon` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `lut2mux -word` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `lut2bmux` ($50, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: `opt_balance_tree` ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Verific mixed SV-VHDL support ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))

### OpenSTA (0 open)

Upstream: https://github.com/parallaxsw/OpenSTA

Fork: https://github.com/Silimate/OpenSTA

Compare: https://github.com/parallaxsw/OpenSTA/compare/master...Silimate:OpenSTA:main

- [x] FEATURE: Input/output internal power ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Reporting: deduplicate by word ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Strip escaped bus ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Report power as JSON ($100, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] FEATURE: Support for Liberty generated clocks, see https://github.com/Silimate/OpenSTA/pull/28, https://github.com/Silimate/OpenSTA/pull/30, https://github.com/Silimate/OpenSTA/pull/34, https://github.com/Silimate/OpenSTA/pull/36 ($100, claimed by [markram1729](https://github.com/markram1729), not merged)

## Yosys (0 open)

- [x] [Run `abc` on different modules in parallel](yosys/abc-module-parallelism.md) (implemented by [akashlevy](https://github.com/akashlevy))
- [x] [Arithmetic optimization pass](yosys/arith-opt-pass.md) (implemented by [tondapusili](https://github.com/tondapusili))

## ABC (0 open)

- [x] [Retain original node associations while running optimization commands](abc/node-associations.md) (implemented by [AdvaySingh1](https://github.com/AdvaySingh1))

## OpenSTA (0 open)

- [x] [Prune CCS information from Liberty files to load them faster](opensta/liberty-ccs-pruning.md) ($1000, claimed by [vs34](https://github.com/vs34))
- [x] [Support for fast object collections](opensta/fast-collections.md): see https://www.intel.com/content/www/us/en/docs/programmable/683243/21-3/collection-commands.html (being implemented by [donn](https://github.com/donn))
- [x] [Support for hierarchical object search with slashes](opensta/hier-obj-search.md) ($1000, claimed by [AdvaySingh1](https://github.com/AdvaySingh1))

## GTKWave (0 open)

- [x] [Support for Broadway backend instead of X11/XQuartz](gtkwave/broadway-backend.md) ($1000, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))
- [x] [Support for Waveform Control Protocol (WCP)](gtkwave/wcp.md) ($1000, claimed by [nataliakokoromyti](https://github.com/nataliakokoromyti))

## Nuitka (0 open)

- [x] Caching of Python -> C sources ($1000-3000, implemented by [akashlevy](https://github.com/akashlevy))

## SV Tests (0 open)

- [x] Add [chimera](https://github.com/Silimate/chimera) tests to [sv-tests](https://github.com/chipsalliance/sv-tests) ($250, claimed by [vs34](https://github.com/vs34))
- [x] Add [verismith](https://github.com/Silimate/verismith) tests to [sv-tests](https://github.com/chipsalliance/sv-tests) ($250, claimed by [vs34](https://github.com/vs34))
- [x] Add [vloghammer](https://github.com/Silimate/vloghammer) tests to [sv-tests](https://github.com/chipsalliance/sv-tests) ($250, claimed by [vs34](https://github.com/vs34))

## Balances/Leaderboard

| Username                                                  | In Review Balance | To Be Paid Balance | Paid Balance | Total Bounty |
|-----------------------------------------------------------|-------------------|--------------------|--------------|--------------|
| [nataliakokoromyti](https://github.com/nataliakokoromyti) | $0                | $0                 | $2700        | $2700        |
| [vs34](https://github.com/vs34)                           | $0                | $0                 | $1800        | $1800        |
| [AdvaySingh1](https://github.com/AdvaySingh1)             | $0                | $0                 | $1000        | $1000        |
