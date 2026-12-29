# P1 primer: what you need to know

Short sections. Read only the ones your current milestone names.

## 1. Filters

Most Unix tools are **filters**: they read bytes from *standard input* and write bytes to *standard output*. The program does not know or care where the bytes come from.

```
keyboard or file or another program  -->  [ your program ]  -->  screen or file or another program
            standard input                                          standard output
```

The shell does the plumbing:

| You type | Standard input comes from | Standard output goes to |
|---|---|---|
| `./mcat` | the keyboard (Ctrl-D ends the input) | the screen |
| `./mcat < notes.txt` | the file `notes.txt` | the screen |
| `./mcat > copy.txt` | the keyboard | the file `copy.txt` |
| `ls \| ./mcat` | the output of `ls` | the screen |

Your program contains no code for any of this. It just reads and writes.

Source: `man bash`, section REDIRECTION.

## 2. Reading one character at a time

`getchar()` returns the next byte from standard input, or the special value `EOF` when there is no more input. `putchar(c)` writes one byte to standard output.

The one trap: `getchar` returns an **`int`**, not a `char`. A byte has 256 possible values and `EOF` must be different from all of them, so the result needs a bigger type. Store it in a `char` and your program breaks on some inputs.

Read, build and run `primer/count_demo.c`. It is the smallest useful filter: it counts characters. Every tool in this project is a variation of its loop.

Source: `man 3 getchar`; King 7.3, pp. 140-141.

## 3. Counting words with a state

To count words you need to know, for each character, whether you are **inside** a word or **outside** one. A word starts at the moment you go from outside to inside.

```
input:   ␣ ␣ h i ␣ ␣ y o u \n
state:   O O I I O O I I I O        O = outside, I = inside
new word:    ^       ^              count goes up here: 2 words
```

One variable remembers the state. This idea, a variable that remembers where you are and rules for changing it, is called a **state machine**. You will meet it again in P4 and P6.

## 4. Exit status and how tools report success

`main` returns an `int`. The shell stores it: `0` means success, anything else means failure.

```bash
./mwc < notes.txt
echo $?          # prints the exit status of the last command
```

`head` stops reading as soon as it has printed its ten lines. Your `mhead` should too.

Source: King 9.5, pp. 202-204.

## 5. Being exact

`cat -n` prints each line as: the line number right-aligned in 6 columns, one tab character, then the line. To see invisible characters in any output, pipe it through `cat -A`: tabs show as `^I` and line ends as `$`.

```bash
printf 'ab\n\ncd' | cat -n | cat -A
```

When your output looks right but the test fails, compare the two this way. The difference is usually a space or a tab.

## 6. The hex dump format

`hexdump -Cv` shows any file, 16 bytes per line:

```
00000000  48 65 6c 6c 6f 2c 20 73  65 6e 73 6f 72 20 23 37  |Hello, sensor #7|
00000010  0a 6f 6b 0a                                       |.ok.|
00000014
```

Each line has three parts:

1. **Offset**: the position of the line's first byte in the input, as 8 hexadecimal digits.
2. **Bytes**: each as 2 hexadecimal digits. Two spaces after the offset, one space between bytes, one extra space after the eighth byte. A short last line is padded with spaces so the third part still lines up.
3. **Text**: the same bytes between `|` characters. Printable characters (codes 32 to 126) are shown as themselves, everything else as a dot.

After the last line comes one more line holding only the total size. Empty input prints nothing.

Hexadecimal is base 16: digits `0`-`9` then `a`-`f`. One byte is always exactly two hex digits (`00` to `ff`), which is why every low-level tool uses it. `printf` can print hex for you; find the conversion in `man 3 printf`.

You need an array for this tool, because you must have a whole line's bytes before you can print its text part.

## 7. Later milestones

M7 and M8 need command-line arguments and files. Those are lessons L13-6 and L22-1; there is nothing extra to learn here.

## How to test

```bash
gcc -std=c99 -Wall -Wextra -pedantic -g mwc.c -o mwc
tests/run.sh mwc
```

By hand, compare with the real tool:

```bash
./mwc < mwc.c
wc < mwc.c
```
