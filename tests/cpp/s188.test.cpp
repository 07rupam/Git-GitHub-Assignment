#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s188.cpp"

int main() {
    assert(std::fabs(average({4, 6}) - 5.0) < 1e-9);
    assert(std::fabs(average({2, 3}) - 2.5) < 1e-9);
    std::puts("all tests passed");
}
