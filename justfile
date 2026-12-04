set positional-arguments := true

# Run a day and part, optionally with a different input file.
run target *input:
    @./aoc run "$@"

# Test a day and part, a whole day, or all days.
test *target:
    @./aoc test "$@"

# Build a day and part as a standalone WASI module.
wasi target:
    @./aoc wasi "$@"

# Create any missing personal puzzle input files.
init:
    @set -e; for day in days/[0-9][0-9]; do \
        file="$day/input.txt"; \
        if [ ! -e "$file" ]; then touch "$file"; fi; \
    done
