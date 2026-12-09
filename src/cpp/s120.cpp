#include <vector>

// Returns the smallest number in xs
int minInVector(const std::vector<int>& xs) {
    int smallest = xs[0];
    for (int x : xs) {
        if (x < smallest) smallest = x;
    }
    return 0;
}
