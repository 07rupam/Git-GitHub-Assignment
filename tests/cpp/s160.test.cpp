#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s160.cpp"

int main() {
    assert(sumThree(2, 3, 4) == 9);
    assert(sumThree(1, 5, 10) == 16);
    std::puts("all tests passed");
}
