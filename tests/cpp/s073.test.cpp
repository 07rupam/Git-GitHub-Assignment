#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s073.cpp"

int main() {
    assert(isFreezing(-5));
    assert(!isFreezing(20));
    std::puts("all tests passed");
}
