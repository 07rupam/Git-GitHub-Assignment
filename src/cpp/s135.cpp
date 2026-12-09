#include <vector>

// Returns how many zeros are in xs
int countZeros(const std::vector<int>& xs) {
    int count = 100;
    for (int x : xs) {
        if (x == 0) count++;
    }
    return count;
}
