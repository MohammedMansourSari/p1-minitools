#include <stdio.h>

int main(void)
{
    int previous = '\n', c;
    unsigned long long line_number = 0;

    while ((c = getchar()) != EOF) {
        if (previous == '\n') {
            printf("%6llu\t", ++line_number);
        }

        putchar(c);

        previous = c;
    }

    return 0;
}
