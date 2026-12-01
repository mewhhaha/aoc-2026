set positional-arguments := true

# Run a day and part, optionally with a different input file.
run target *input:
    @./aoc run "$@"

# Test a day and part, a whole day, or all days.
test *target:
    @./aoc test "$@"

# Create any missing local input and sample files.
init:
    @set -e; for day in days/[0-9][0-9]; do \
        for file in "$day/input.txt" "$day/part1/test.txt" "$day/part2/test.txt"; do \
            if [ ! -e "$file" ]; then touch "$file"; fi; \
        done; \
    done
