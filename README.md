# Linux Minitools in C

Simple Linux tools written in C for learning. Newcomers to C and Linux can use these tools as a reference for their learning process. 


| Tool | Description |
| --- | --- |
| `mcat` | copy standard input to standard output |
| `mwc` | count lines, words, bytes like wc |
| `mnl` | number every line like cat -n |
| `mhead` | print first 10 lines of standard input |

These tools are tested against different inputs, for example mcat is tested against: empty input, input with no new lines, input with all possible byte values.

Their output is compared to their corresponding real tools like cat and wc.

## Building

`gcc -std=c99 -Wall -Wextra -pedantic -g tool.c -o tool`

replace tool with the name of the tool you want to build.

## Testing

`./tests/run.sh tool`

replace tool with the name of the tool you want to test.

or test all tools at once with:

`./tests/run.sh`

## What I learned

- A program that solves the problem isn't complete. It needs to handle and report errors in a standard way that can work with other programs. So I applied this idea in mhead by manually flushing and returning 1 in case of error.
- To solve a new problem I must think fresh. Assuming that a problem is similar to another problem I solved before narrows my thinking to the first problem.

## Help

If you have any questions regarding this repo or any other work of mine or have a general question about C or Linux feel free to contact me. [LinkedIn](https://www.linkedin.com/in/mohammedmansoursary)


