#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s152.cpp"

int main() {
    assert(std::fabs(avgTwo(4.0, 6.0) - 5.0) < 1e-9);
    assert(std::fabs(avgTwo(3.0, 4.0) - 3.5) < 1e-9);
    std::puts("all tests passed");
}
