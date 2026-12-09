#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s110.cpp"

int main() {
    assert(maxInVector({3, 9, 4}) == 9);
    assert(maxInVector({-7, -3, -12}) == -3);
    std::puts("all tests passed");
}
