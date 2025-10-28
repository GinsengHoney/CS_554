#include <stdio.h>
#include <stdlib.h>

extern void closest_prime(int64_t *var_arr);

int main(int argc, char *argv[]) {

    // Check if correct num of args provided
    if(argc != 10) {
        printf("Executable requires 9 arguments.\n");
        printf("Usage: <filename> closestprime i input j mod output sqrt stop stop1\n");
        return EXIT_FAILURE;
    }

    // Establish array to store the 9 int values
    int64_t var_array[9];

    // Initialize the values
    for (int i = 0; i < 9; i++) {
        var_array[i] = atoll(argv[i + 1]);
    }

    // Print initialized array values to verify:
    printf("\n");
    printf("Initial variable values are: \n");
    printf("closestprime = %lld \n", (long long)var_array[0]);
    printf("i = %lld \n", (long long)var_array[1]);
    printf("input = %lld \n", (long long)var_array[2]);
    printf("j = %lld \n", (long long)var_array[3]);
    printf("mod = %lld \n", (long long)var_array[4]);
    printf("output = %lld \n", (long long)var_array[5]);
    printf("sqrt = %lld \n", (long long)var_array[6]);
    printf("stop = %lld \n", (long long)var_array[7]);
    printf("stop1 = %lld \n", (long long)var_array[8]);

    closest_prime(var_array);

    // Print final array values:
    printf("\nFinal variable values are: \n");
    printf("closestprime = %lld \n", (long long)var_array[0]);
    printf("i = %lld \n", (long long)var_array[1]);
    printf("input = %lld \n", (long long)var_array[2]);
    printf("j = %lld \n", (long long)var_array[3]);
    printf("mod = %lld \n", (long long)var_array[4]);
    printf("output = %lld \n", (long long)var_array[5]);
    printf("sqrt = %lld \n", (long long)var_array[6]);
    printf("stop = %lld \n", (long long)var_array[7]);
    printf("stop1 = %lld \n", (long long)var_array[8]);
    printf("\n");

    return EXIT_SUCCESS;
}
