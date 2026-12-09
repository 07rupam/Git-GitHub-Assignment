#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s005.cpp"

int main() {
    assert(multiply(3, 4) == 12);
    assert(multiply(6, 5) == 30);
    std::puts("all tests passed");
}
