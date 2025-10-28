#include <stdio.h>
#include <stdlib.h>

extern void quadratic(int64_t *var_arr);

int main(int argc, char *argv[]) {

    // Check if correct num of args provided
    if(argc != 18) {
        printf("Executable requires 17 arguments.\n");
        printf("Usage: <filename> a b c denominator discriminant guess last_guess n numerator1 numerator2 output quotient r1 r2 remainder roots sqrt_discriminant\n");
        return EXIT_FAILURE;
    }

    // Establish array to store the 17 int values
    int64_t var_array[17];

    // Initialize the values
    for (int i = 0; i < 17; i++) {
        var_array[i] = atoll(argv[i + 1]);
    }

    // Print initialized array values to verify:
    printf("\n");
    printf("Initial variable values are: \n");
    printf("a = %lld \n", (long long)var_array[0]);
    printf("b = %lld \n", (long long)var_array[1]);
    printf("c = %lld \n", (long long)var_array[2]);
    printf("denominator = %lld \n", (long long)var_array[3]);
    printf("discriminant = %lld \n", (long long)var_array[4]);
    printf("guess = %lld \n", (long long)var_array[5]);
    printf("last_guess = %lld \n", (long long)var_array[6]);
    printf("n = %lld \n", (long long)var_array[7]);
    printf("numerator1 = %lld \n", (long long)var_array[8]);
    printf("numerator2 = %lld \n", (long long)var_array[9]);
    printf("output = %lld \n", (long long)var_array[10]);
    printf("quotient = %lld \n", (long long)var_array[11]);
    printf("r1 = %lld \n", (long long)var_array[12]);
    printf("r2 = %lld \n", (long long)var_array[13]);
    printf("remainder = %lld \n", (long long)var_array[14]);
    printf("roots = %lld \n", (long long)var_array[15]);
    printf("sqrt_discriminant = %lld \n", (long long)var_array[16]);

    quadratic(var_array);

    // Print final array values:
    printf("\nFinal variable values are: \n");
    printf("a = %lld \n", (long long)var_array[0]);
    printf("b = %lld \n", (long long)var_array[1]);
    printf("c = %lld \n", (long long)var_array[2]);
    printf("denominator = %lld \n", (long long)var_array[3]);
    printf("discriminant = %lld \n", (long long)var_array[4]);
    printf("guess = %lld \n", (long long)var_array[5]);
    printf("last_guess = %lld \n", (long long)var_array[6]);
    printf("n = %lld \n", (long long)var_array[7]);
    printf("numerator1 = %lld \n", (long long)var_array[8]);
    printf("numerator2 = %lld \n", (long long)var_array[9]);
    printf("output = %lld \n", (long long)var_array[10]);
    printf("quotient = %lld \n", (long long)var_array[11]);
    printf("r1 = %lld \n", (long long)var_array[12]);
    printf("r2 = %lld \n", (long long)var_array[13]);
    printf("remainder = %lld \n", (long long)var_array[14]);
    printf("roots = %lld \n", (long long)var_array[15]);
    printf("sqrt_discriminant = %lld \n", (long long)var_array[16]);
    printf("\n");

    return EXIT_SUCCESS;
}
