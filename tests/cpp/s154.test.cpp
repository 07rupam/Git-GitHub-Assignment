#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/s154.cpp"

int main() {
    assert(std::fabs(avgThree(3.0, 6.0, 9.0) - 6.0) < 1e-9);
    std::puts("all tests passed");
}
