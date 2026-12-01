# Advent of Code 2026 in Squid

Each day has a directory under `days/`, from `01` through `12`. Put the solution
in `solve.sq`, keep its Squid `test` blocks alongside the code, and save your
personal puzzle input as `input.txt`. Git ignores these input files. Use
small, self-written test cases in the repository.

## Set up Squid

`./aoc` uses the release CLI from `../squid`, or `../squid-lang` if `../squid`
is absent. Set `SQUID_DIR` to use a different local checkout. If your checkout
already has a release CLI and compiler, you can start immediately. Otherwise,
run these commands from the Squid checkout.

```sh
sh compiler-goose/build.sh --release
cargo build --release --locked --manifest-path tools/squid-cli/Cargo.toml
```

## Start a day

From this repository, copy the starter and replace the example bodies and tests.
Each part takes the full input as `Text` and returns its answer. The starter
uses `U32` results, which you can change to match the puzzle. Start test names
with `part 1:` or `part 2:` so `just test DAY-PART` can select them.

```sh
cp templates/day.sq days/01/solve.sq
just test 1-1                         # Day 1, part 1
just test 1-2                         # Day 1, part 2
just test 1                           # All tests for day 1
just test                             # All days with Squid tests
```

Save your puzzle input to `days/01/input.txt`, then run either part. The runner
accepts an alternate input file. It preserves line endings and passes the file
as one CLI argument, so the input must fit in the operating system's argument
limit.

```sh
just run 1-1                          # Part 1 with days/01/input.txt
just run 1-2                          # Part 2 with days/01/input.txt
just run 1-1 /tmp/example.txt         # Part 1 with another input file
```
