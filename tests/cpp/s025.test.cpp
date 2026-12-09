#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s025.cpp"

int main() {
    assert(std::fabs(halfValue(10.0) - 5.0) < 1e-9);
    assert(std::fabs(halfValue(7.0) - 3.5) < 1e-9);
    std::puts("all tests passed");
}
