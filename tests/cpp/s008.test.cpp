#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s008.cpp"

int main() {
    assert(std::fabs(divide(12.0, 3.0) - 4.0) < 1e-9);
    assert(std::fabs(divide(9.0, 2.0) - 4.5) < 1e-9);
    std::puts("all tests passed");
}
