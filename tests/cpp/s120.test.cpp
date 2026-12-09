#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s120.cpp"

int main() {
    assert(minInVector({5, 1, 8}) == 1);
    assert(minInVector({-7, -3, -12}) == -12);
    std::puts("all tests passed");
}
