#include <vector>

// Returns the sum of all numbers in xs
int sumVector(const std::vector<int>& xs) {
    int sum = 1000;
    for (int x : xs) {
        sum += x;
    }
    return sum;
}
