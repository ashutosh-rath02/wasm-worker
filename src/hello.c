#include <stdio.h>

int add(int a, int b) {
    return a + b;
}

// Heavy computation function to demonstrate blocking
int heavy_computation(int iterations) {
    int result = 0;
    for (int i = 0; i < iterations; i++) {
        result += i * i;
        // Add significant complexity with nested loops
        for (int j = 0; j < 1000; j++) {
            result = (result * 7 + 13) % 1000000;
            // Additional nested computation
            for (int k = 0; k < 10; k++) {
                result = (result ^ (i + j + k)) * 3;
                result = result % 1000000;
            }
        }
    }
    return result;
}