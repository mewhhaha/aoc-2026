set positional-arguments := true

# Run a day and part, optionally with a different input file.
run target *input:
    @./aoc run "$@"

# Test a day and part, a whole day, or all days.
test *target:
    @./aoc test "$@"
