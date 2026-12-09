#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s062.cpp"

int main() {
    assert(isOdd(5));
    assert(!isOdd(8));
    std::puts("all tests passed");
}
