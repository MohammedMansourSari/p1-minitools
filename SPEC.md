# P1 minitools

Your own versions of five classic Unix tools. Each is small, reads standard input, writes standard output, and must behave exactly like the real tool, byte for byte.

**What it proves to a reader of your portfolio:** you write small, correct, tested C programs and you understand how Unix programs fit together.

**New things to learn:** all in `PRIMER.md`. Nothing beyond C.

## Rules

- One `.c` file per tool until milestone M9.
- Build with `gcc -std=c99 -Wall -Wextra -pedantic -g`. No warnings.
- No global variables.
- Test with `tests/run.sh`. It compares your output with the real tool's output on seven input files, including an empty file and a file containing every possible byte value.

## Milestones

| # | Build | Behaves like | Unlocked by | Primer sections | Practices |
|---|---|---|---|---|---|
| M1 | `mcat`: copy input to output | `cat` | L06-3 | 1, 2 | BP-01, BP-02 |
| M2 | `mwc`: print lines, words, bytes as `L W B` | `wc`, with single spaces | L06-3 | 3, 4 | BP-03, BP-04 |
| M3 | `mnl`: number every line | `cat -n` | L06-3 | 5 | BP-05, BP-06 |
| M4 | `mhead`: print the first 10 lines | `head -n 10` | L06-3 | 4 | BP-07 |
| M5 | `mhex`: hex dump | `hexdump -Cv` | L08-1 | 6 | BP-08, BP-09 |
| M6 | Tidy up: each tool's work lives in functions; `main` only wires them together | same tests still pass | L09-2, L10-2 | none | BP-10, BP-11 |
| M7 | Options: `mhead -n N`, `mwc -l`, `mwc -w`, `mwc -c` | the real tools | L13-6 | 7 | BP-12 |
| M8 | File arguments: `mcat a.txt b.txt`; errors go to standard error with a non-zero exit status | the real tools | L22-1, L22-4 | 7 | BP-13, BP-14 |
| M9 | Split shared code into its own `.c` and `.h`; one `Makefile` builds everything; write the README | `make && tests/run.sh` | L15-3 | none | BP-15, BP-16 |

M1 to M5 have tests now. Your tutor prepares the tests for M7 and M8 when you get there.

Practices: see `projects/PRACTICES.md`. Each milestone teaches the ones listed, and every later review checks them.

## Acceptance for every milestone

1. `tests/run.sh <tool>` reports 0 failed.
2. The build prints no warnings.
3. A build with `-fsanitize=address,undefined` runs the tests with no report.
4. You have committed it to git with a message that says what changed.

## Details that will trip you up

- An input whose last line has no newline at the end. Every tool must handle it.
- Empty input. `mhex` prints nothing at all; `mwc` prints `0 0 0`.
- `mwc` counts a word wherever a run of non-whitespace characters starts. Whitespace is space, tab, newline, and three rarer characters. Find the library function that knows them all.
- `mhex` on input whose size is an exact multiple of 16.
- `mhex` must show bytes above 127 correctly. What type do you store a byte in?
