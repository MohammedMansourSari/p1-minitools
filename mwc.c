#include <stdio.h>
#include <ctype.h>

enum {OUT, IN};

int main(void)
{
    int state = OUT;
    unsigned long long  lines = 0, words = 0, bytes = 0;
    int c;

    while ((c = getchar()) != EOF) {
        bytes++;

        if (c == '\n') {
            lines++;
            state = OUT;
        } else if (isspace(c)) {
            state = OUT;
        } else {
            if (state == OUT) {
                words++;
            }
            state = IN;
        }
        
    }

    printf("%llu %llu %llu\n", lines, words, bytes);

    return 0;
}
