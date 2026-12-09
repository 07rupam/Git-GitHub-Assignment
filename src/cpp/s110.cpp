#include <vector>

// Returns the largest number in xs
int maxInVector(const std::vector<int>& xs) {
    int largest = xs[0];
    for (int x : xs) {
        if (x > largest) largest = x;
    }
    return 0;
}
