#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s059.cpp"

int main() {
    assert(isEven(4));
    assert(!isEven(7));
    std::puts("all tests passed");
}
