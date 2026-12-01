# Advent of Code 2026 in Squid

Each day from `01` through `12` has a [Squid](https://github.com/mewhhaha/squid-lang)
starter for both parts. Both parts read the same puzzle input and have their own
sample input.

```text
days/01/
  input.txt
  part1/
    solve.sq
    test.txt
  part2/
    solve.sq
    test.txt
```

Git ignores `input.txt` and `test.txt`. Run `just init` after a fresh clone to
create any missing text files.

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

Implement `solve` in the part's `solve.sq`, paste a sample into its `test.txt`,
and set `expected_sample` in `solve.sq` to the sample's answer. The starter
takes `Text` and returns `U64`. You can change the answer type and comparison
to fit the puzzle. A sample check skips an empty file. You can also add native
Squid `test` blocks alongside each part's solution.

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
just run 1-1 days/01/part1/test.txt    # Show the answer for the sample
```
