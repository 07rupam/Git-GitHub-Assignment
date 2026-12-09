#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s177.cpp"

int main() {
    assert(clampZero(-5) == 0);
    assert(clampZero(7) == 7);
    std::puts("all tests passed");
}
