#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s057.cpp"

int main() {
    assert(std::fabs(celsiusToF(0.0) - 32.0) < 1e-9);
    assert(std::fabs(celsiusToF(100.0) - 212.0) < 1e-9);
    std::puts("all tests passed");
}
