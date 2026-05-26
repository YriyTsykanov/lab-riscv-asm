#include <stdio.h>
#define N 4
#define M 4
int sum_array(int arr[N][M], int rows, int cols) {
    int sum = 0;

    for (int i = 0; i<rows; i++) {
        for (int j = 0; j<cols; j++) {
            sum += arr[i][j];
        }
    }
    return sum;
}

int main() {
    int arr[N][M] = {
        {1, 1, 1, 1},
        {1, 1, 1, 1},
        {1, 1, 1, 1},
        {1, 1, 1, 1}
    };

    int result = sum_array(arr, N, M);

    printf("Sum = %d\n", result);

    return 0;
}
