# Yosys bugs to fix upstream

Eight bugs in [YosysHQ/yosys](https://github.com/YosysHQ/yosys), each with a script in this folder that reproduces it. All were confirmed on `main` at `665ccc7aa` (December 2026).

Run a `.ys` file from this folder with `yosys FILE`, and a `.sh` file with `sh FILE path/to/yosys`. A bug is present if the script fails.

## Rules

- **Write the fix yourself.** YosysHQ doesn't accept code, comments or commit messages written by an LLM, and can ban people who send them. Read their [LLM policy](https://blog.yosyshq.com/p/interim-yosyshq-llm-policy/) and [contributing guidelines](https://github.com/YosysHQ/yosys/blob/main/CONTRIBUTING.md) first.
- **Don't copy the fix from our fork.** It contains AI-written code. The two bugs with a branch listed below are the exception: people wrote those, so start from the branch and keep its authors.
- **Write your own test for the PR.** The scripts here were written with an AI, so use them to reproduce the bug but don't submit them.
- **Claim it first.** Open an issue in this repo before you start, so two people don't fix the same bug.

## Success criteria

The fix is merged into YosysHQ/yosys with a test that fails without it.

## Bugs

### 1. `.gz` output over 4 KiB is corrupt ($50)

- **Reproduce:** `gzip_over_4k.ys`, `aiger2_gz.sh`
- **What happens:** the first 4095 bytes of the output are wrong. Reading the file back gives a parser error, an assert or a crash, and it varies by run.
- **Where to look:** `gzip_ostream::obuf` in `kernel/gzip.cc` and `kernel/gzip.h`. Check `write_aiger2` too: it seeks back in its output, so it may need its own fix.

### 2. `cmp2softlogic` gives wrong logic when the constant is on the left ($50)

- **Reproduce:** `cmp2softlogic_const_a.ys`. `cmp2softlogic_const_b.ys` has the constant on the right and passes.
- **What happens:** `<`, `<=`, `>` and `>=` are all wrong when both sides are equal, so `5 < 5` gives 1. `synth_lattice -cmp2softlogic` produces wrong hardware.
- **Where to look:** `techlibs/common/cmp2softlogic.v`

### 3. `sdc` crashes, and doesn't match port or pin names ($50)

- **Reproduce:** `sdc_no_calls.ys`, `sdc_get_ports.ys`, `sdc_get_pins.ys`, `sdc_port_list.ys`
- **What happens:** an SDC file with no SDC commands crashes Yosys. `get_ports a` and `get_pins u1/A` match nothing, and `get_ports {a b}` looks for one port called "a b". The existing `tests/sdc/alu_sub.ys` passes while printing 49 "No matches in design" warnings.
- **Where to look:** `passes/cmds/sdc/sdc.cc`

### 4. `sim` can't evaluate `$fa` or 4-input gates ($50)

- **Reproduce:** `sim_fa.ys`, `sim_aoi4.ys`
- **What happens:** `$fa` hits an assert. `$_AOI4_` and `$_OAI4_` print a warning and their outputs stay at x.
- **Start from:** [`sim-fa-and-4-input-gates`](https://github.com/akashlevy/yosys/tree/sim-fa-and-4-input-gates). The fix works but has no test.

### 5. `sim` writes negative timestamps in long runs ($50)

- **Reproduce:** `sim_timestamp.sh`
- **What happens:** times past 2^31 ticks wrap, for example 3 ms at 1 ps resolution.
- **Where to look:** `register_output_step` and its callers in `passes/sat/sim.cc`. The clocked and witness runs compute times in `int` too.

### 6. `stat -hierarchy` leaves out blackbox cell area ($50)

- **Reproduce:** `stat_blackbox_area.ys`
- **What happens:** cells loaded with `read_liberty -lib` have an area, but `stat` doesn't report it.
- **Start from:** [`stat-blackbox-area`](https://github.com/akashlevy/yosys/tree/stat-blackbox-area). The fix works and has a test. Shorten the comments, drop the names that only exist in our fork, and write a proper commit message.

### 7. `opt_balance_tree` deletes unrelated named wires ($50)

- **Reproduce:** `opt_balance_tree_purge.ys`
- **What happens:** the pass ends with `clean -purge`, which removes named wires across the design.
- **Where to look:** `passes/opt/opt_balance_tree.cc`. This may be intended, so ask the maintainers before you write a fix. If they want to keep it, talk to us about a partial bounty.

### 8. `submod` reverses the range of `[0:3]` ports ($50)

- **Reproduce:** `submod_upto.sh`
- **What happens:** a `[0:3]` port becomes `[3:0]` in the new submodule. The bits still connect correctly.
- **Where to look:** `passes/hierarchy/submod.cc`, which doesn't copy a wire's `upto`
