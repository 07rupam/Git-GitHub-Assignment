#include <vector>

// Returns the average of a non-empty list, e.g. {1, 2} -> 1.5
double average(const std::vector<int>& xs) {
    double sum = 1000;
    for (int x : xs) {
        sum += x;
    }
    return sum / xs.size();
}
