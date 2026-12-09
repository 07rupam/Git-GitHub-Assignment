#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s065.cpp"

int main() {
    assert(isPositive(5));
    assert(!isPositive(-3));
    std::puts("all tests passed");
}
