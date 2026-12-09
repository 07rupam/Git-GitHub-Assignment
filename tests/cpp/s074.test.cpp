#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s074.cpp"

int main() {
    assert(isBoiling(100));
    assert(!isBoiling(50));
    std::puts("all tests passed");
}
