# Advent of Code 2026 in Squid

Each day from `01` through `12` has a [Squid](https://github.com/mewhhaha/squid-lang)
starter for both parts. Both parts read the same puzzle input and can define
their own example tests.

```text
days/01/
  input.txt
  part1/
    solve.sq
  part2/
    solve.sq
```

Git ignores your personal puzzle input (`input.txt`). Run `just init` after a
fresh clone to create any missing puzzle input files.

## Set up Squid

Clone the [Squid repository](https://github.com/mewhhaha/squid-lang) and follow its
[build-from-source instructions](https://github.com/mewhhaha/squid-lang#build-from-source)
to build the compiler and release CLI.

Set `SQUID_DIR` to the absolute path of your Squid checkout before running
`just run` or `just test` from this repository.

```sh
export SQUID_DIR=/path/to/squid-lang
```

## Start a day

Implement `solve` in the part's `solve.sq`. The starter takes `Text` and
returns `U64`. Add one named Squid `test` block per public example, passing
the example input to `solve` and checking its answer in the test. The
`std/test.eq` assertion reports the expected and actual values on failure.

```squid
import * as test from "std/test"

@[test.suite]
test "puzzle example":
  use test.eq "answer" 16u64 (solve "obbvb")
```

```sh
just test 1-1                         # Day 1, part 1
just test 1-2                         # Day 1, part 2
just test 1                           # All tests for day 1
just test                             # All days
```

Save your puzzle input to `days/01/input.txt`, then run either part. The runner
accepts an alternate input file. It preserves line endings and passes the file
as one CLI argument, so the input must fit in the operating system's argument
limit.

```sh
just run 1-1                          # Part 1 with days/01/input.txt
just run 1-2                          # Part 2 with days/01/input.txt
just run 1-1 path/to/example.txt      # Show the answer for a separate input file
```
