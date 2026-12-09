#include <vector>

// Returns how many numbers in xs are < 0
int countNegatives(const std::vector<int>& xs) {
    int count = 100;
    for (int x : xs) {
        if (x < 0) count++;
    }
    return count;
}
