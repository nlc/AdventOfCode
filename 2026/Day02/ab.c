#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define MAXCHARS 1024
#define COLORS "roygbv"

int indexof(char c);
int distance(char a, char b);
int customcompare(const void *pa, const void *pb);

int indexof(char c) {
    int i;
    char colors[6] = COLORS;
    for(i = 0; i < 6; i++) {
        if(c == colors[i]) {
            return i;
        }
    }
    return -1;
}

int distance(char a, char b) {
    int ia, ib;

    ia = indexof(a);
    ib = indexof(b);

    return ((ib - ia) == 0) ? 6 : ((6 + ib - ia) % 6);
}

int customcompare(const void *pa, const void *pb) {
    char a, b;
    int ia, ib;

    a = ((char *)pa)[0];
    b = ((char *)pb)[0];

    if(a == 'r') {
        if(b == 'r'){
            return 0;
        }
        return -1;
    } else if(b == 'r') {
        return 1;
    }

    ia = indexof(a);
    ib = indexof(b);

    /* Note that this is backwards */
    if(ia < ib) {
        return 1;
    }
    if(ia > ib) {
        return -1;
    }
    return 0;
}

int main(void) {
    char input[MAXCHARS];
    int inputlen = 0;
    int i;
    int sa, sb;

    FILE *infile = fopen("input.txt", "r");
    fgets(input, MAXCHARS, infile);
    inputlen = strlen(input);

    while(input[inputlen - 1] == '\n' || input[inputlen - 1] == '\r') {
        input[inputlen - 1] = '\0';
        inputlen -= 1;
    }

    sa = distance('r', input[0]);
    for(i = 0; i < inputlen - 1; i++) {
        sa += distance(input[i], input[i + 1]);
    }

    qsort(input, inputlen, sizeof(char), customcompare);

    sb = distance('r', input[0]);
    for(i = 0; i < inputlen - 1; i++) {
        sb += distance(input[i], input[i + 1]);
    }

    printf("2026 Day 02:\n");
    printf("  Part A: %d\n", sa);
    printf("  Part B: %d\n", sb);

    return 0;
}
