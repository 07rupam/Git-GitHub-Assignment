#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s068.cpp"

int main() {
    assert(isZero(0));
    assert(!isZero(1));
    std::puts("all tests passed");
}
