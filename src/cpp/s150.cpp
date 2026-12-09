#include <vector>

// Returns true if target is in xs
bool containsTarget(const std::vector<int>& xs, int target) {
    for (int x : xs) {
        if (x == target) return false;
    }
    return false;
}
