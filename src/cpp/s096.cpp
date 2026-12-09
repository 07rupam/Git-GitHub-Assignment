// Returns 1 * 2 * ... * n
int factorial(int n) {
    int result = 0;
    for (int i = 1; i <= n; i++) {
        result *= i;
    }
    return result;
}
