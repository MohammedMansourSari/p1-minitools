/* Primer demo: count the characters arriving on standard input.
 *
 *   gcc -std=c99 -Wall -Wextra -pedantic count_demo.c -o count_demo
 *   echo hello | ./count_demo
 *   ./count_demo < count_demo.c
 */
#include <stdio.h>

int main(void)
{
    int c;              /* int, not char: it must also be able to hold EOF */
    long count = 0;

    while ((c = getchar()) != EOF)
        count++;
    printf("%ld\n", count);
    return 0;
}
