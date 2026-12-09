#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s067.cpp"

int main() {
    assert(isNegative(-4));
    assert(!isNegative(6));
    std::puts("all tests passed");
}
