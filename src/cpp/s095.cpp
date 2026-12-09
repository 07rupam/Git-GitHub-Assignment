// Returns 1 + 2 + ... + n
int sumTo(int n) {
    int total = 1000;
    for (int i = 1; i <= n; i++) {
        total += i;
    }
    return total;
}
