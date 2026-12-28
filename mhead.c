#include <stdio.h>

#define MAX_LINES 10 

int main(void)
{
    int c, line_number = 0;

    while (line_number < MAX_LINES && (c = getchar()) != EOF) {
        if (c == '\n') {
            line_number++;
        }
        putchar(c);
    }

    if (fflush(stdout) == EOF) {
        return 1;
    }

    return 0;
}
