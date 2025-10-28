#include <stdio.h>
#include <stdlib.h>

extern void madprimes(int64_t *var_arr);

int main(int argc, char *argv[]) {

    // Check if correct num of args provided
    if(argc != 56) {
        printf("Executable requires 55 arguments.\n");
        printf("Usage: <filename> W closestprime count endput i input j k knapsack0 knapsack1 knapsack10 knapsack11 knapsack12 knapsack13 knapsack14 knapsack15 knapsack16 knapsack17 knapsack18 knapsack19 knapsack2 knapsack20 knapsack21 knapsack22 knapsack23 knapsack24 knapsack25 knapsack26 knapsack27 knapsack28 knapsack29 knapsack3 knapsack30 knapsack31 knapsack32 knapsack33 knapsack4 knapsack5 knapsack6 knapsack7 knapsack8 knapsack9 mod n output range result sqrt stop stop1 val0 val1 w weights0 weights1\n");
        return EXIT_FAILURE;
    }

    // Establish array to store the 55 int values
    int64_t var_array[55];

    // Initialize the values
    for (int i = 0; i < 55; i++) {
        var_array[i] = atoll(argv[i + 1]);
    }

    // Print initialized array values to verify:
    printf("\n");
    printf("Initial variable values are: \n");
    printf("W = %lld \n", (long long)var_array[0]);
    printf("closestprime = %lld \n", (long long)var_array[1]);
    printf("count = %lld \n", (long long)var_array[2]);
    printf("endput = %lld \n", (long long)var_array[3]);
    printf("i = %lld \n", (long long)var_array[4]);
    printf("input = %lld \n", (long long)var_array[5]);
    printf("j = %lld \n", (long long)var_array[6]);
    printf("k = %lld \n", (long long)var_array[7]);
    printf("knapsack0 = %lld \n", (long long)var_array[8]);
    printf("knapsack1 = %lld \n", (long long)var_array[9]);
    printf("knapsack10 = %lld \n", (long long)var_array[10]);
    printf("knapsack11 = %lld \n", (long long)var_array[11]);
    printf("knapsack12 = %lld \n", (long long)var_array[12]);
    printf("knapsack13 = %lld \n", (long long)var_array[13]);
    printf("knapsack14 = %lld \n", (long long)var_array[14]);
    printf("knapsack15 = %lld \n", (long long)var_array[15]);
    printf("knapsack16 = %lld \n", (long long)var_array[16]);
    printf("knapsack17 = %lld \n", (long long)var_array[17]);
    printf("knapsack18 = %lld \n", (long long)var_array[18]);
    printf("knapsack19 = %lld \n", (long long)var_array[19]);
    printf("knapsack2 = %lld \n", (long long)var_array[20]);
    printf("knapsack20 = %lld \n", (long long)var_array[21]);
    printf("knapsack21 = %lld \n", (long long)var_array[22]);
    printf("knapsack22 = %lld \n", (long long)var_array[23]);
    printf("knapsack23 = %lld \n", (long long)var_array[24]);
    printf("knapsack24 = %lld \n", (long long)var_array[25]);
    printf("knapsack25 = %lld \n", (long long)var_array[26]);
    printf("knapsack26 = %lld \n", (long long)var_array[27]);
    printf("knapsack27 = %lld \n", (long long)var_array[28]);
    printf("knapsack28 = %lld \n", (long long)var_array[29]);
    printf("knapsack29 = %lld \n", (long long)var_array[30]);
    printf("knapsack3 = %lld \n", (long long)var_array[31]);
    printf("knapsack30 = %lld \n", (long long)var_array[32]);
    printf("knapsack31 = %lld \n", (long long)var_array[33]);
    printf("knapsack32 = %lld \n", (long long)var_array[34]);
    printf("knapsack33 = %lld \n", (long long)var_array[35]);
    printf("knapsack4 = %lld \n", (long long)var_array[36]);
    printf("knapsack5 = %lld \n", (long long)var_array[37]);
    printf("knapsack6 = %lld \n", (long long)var_array[38]);
    printf("knapsack7 = %lld \n", (long long)var_array[39]);
    printf("knapsack8 = %lld \n", (long long)var_array[40]);
    printf("knapsack9 = %lld \n", (long long)var_array[41]);
    printf("mod = %lld \n", (long long)var_array[42]);
    printf("n = %lld \n", (long long)var_array[43]);
    printf("output = %lld \n", (long long)var_array[44]);
    printf("range = %lld \n", (long long)var_array[45]);
    printf("result = %lld \n", (long long)var_array[46]);
    printf("sqrt = %lld \n", (long long)var_array[47]);
    printf("stop = %lld \n", (long long)var_array[48]);
    printf("stop1 = %lld \n", (long long)var_array[49]);
    printf("val0 = %lld \n", (long long)var_array[50]);
    printf("val1 = %lld \n", (long long)var_array[51]);
    printf("w = %lld \n", (long long)var_array[52]);
    printf("weights0 = %lld \n", (long long)var_array[53]);
    printf("weights1 = %lld \n", (long long)var_array[54]);

    madprimes(var_array);

    // Print final array values:
    printf("\nFinal variable values are: \n");
    printf("W = %lld \n", (long long)var_array[0]);
    printf("closestprime = %lld \n", (long long)var_array[1]);
    printf("count = %lld \n", (long long)var_array[2]);
    printf("endput = %lld \n", (long long)var_array[3]);
    printf("i = %lld \n", (long long)var_array[4]);
    printf("input = %lld \n", (long long)var_array[5]);
    printf("j = %lld \n", (long long)var_array[6]);
    printf("k = %lld \n", (long long)var_array[7]);
    printf("knapsack0 = %lld \n", (long long)var_array[8]);
    printf("knapsack1 = %lld \n", (long long)var_array[9]);
    printf("knapsack10 = %lld \n", (long long)var_array[10]);
    printf("knapsack11 = %lld \n", (long long)var_array[11]);
    printf("knapsack12 = %lld \n", (long long)var_array[12]);
    printf("knapsack13 = %lld \n", (long long)var_array[13]);
    printf("knapsack14 = %lld \n", (long long)var_array[14]);
    printf("knapsack15 = %lld \n", (long long)var_array[15]);
    printf("knapsack16 = %lld \n", (long long)var_array[16]);
    printf("knapsack17 = %lld \n", (long long)var_array[17]);
    printf("knapsack18 = %lld \n", (long long)var_array[18]);
    printf("knapsack19 = %lld \n", (long long)var_array[19]);
    printf("knapsack2 = %lld \n", (long long)var_array[20]);
    printf("knapsack20 = %lld \n", (long long)var_array[21]);
    printf("knapsack21 = %lld \n", (long long)var_array[22]);
    printf("knapsack22 = %lld \n", (long long)var_array[23]);
    printf("knapsack23 = %lld \n", (long long)var_array[24]);
    printf("knapsack24 = %lld \n", (long long)var_array[25]);
    printf("knapsack25 = %lld \n", (long long)var_array[26]);
    printf("knapsack26 = %lld \n", (long long)var_array[27]);
    printf("knapsack27 = %lld \n", (long long)var_array[28]);
    printf("knapsack28 = %lld \n", (long long)var_array[29]);
    printf("knapsack29 = %lld \n", (long long)var_array[30]);
    printf("knapsack3 = %lld \n", (long long)var_array[31]);
    printf("knapsack30 = %lld \n", (long long)var_array[32]);
    printf("knapsack31 = %lld \n", (long long)var_array[33]);
    printf("knapsack32 = %lld \n", (long long)var_array[34]);
    printf("knapsack33 = %lld \n", (long long)var_array[35]);
    printf("knapsack4 = %lld \n", (long long)var_array[36]);
    printf("knapsack5 = %lld \n", (long long)var_array[37]);
    printf("knapsack6 = %lld \n", (long long)var_array[38]);
    printf("knapsack7 = %lld \n", (long long)var_array[39]);
    printf("knapsack8 = %lld \n", (long long)var_array[40]);
    printf("knapsack9 = %lld \n", (long long)var_array[41]);
    printf("mod = %lld \n", (long long)var_array[42]);
    printf("n = %lld \n", (long long)var_array[43]);
    printf("output = %lld \n", (long long)var_array[44]);
    printf("range = %lld \n", (long long)var_array[45]);
    printf("result = %lld \n", (long long)var_array[46]);
    printf("sqrt = %lld \n", (long long)var_array[47]);
    printf("stop = %lld \n", (long long)var_array[48]);
    printf("stop1 = %lld \n", (long long)var_array[49]);
    printf("val0 = %lld \n", (long long)var_array[50]);
    printf("val1 = %lld \n", (long long)var_array[51]);
    printf("w = %lld \n", (long long)var_array[52]);
    printf("weights0 = %lld \n", (long long)var_array[53]);
    printf("weights1 = %lld \n", (long long)var_array[54]);
    printf("\n");

    return EXIT_SUCCESS;
}
