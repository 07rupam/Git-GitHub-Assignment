#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s041.cpp"

int main() {
    assert(std::fabs(triArea(4.0, 6.0) - 12.0) < 1e-9);
    assert(std::fabs(triArea(5.0, 4.0) - 10.0) < 1e-9);
    std::puts("all tests passed");
}
