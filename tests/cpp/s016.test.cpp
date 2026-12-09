#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s016.cpp"

int main() {
    assert(cube(2) == 8);
    assert(cube(3) == 27);
    std::puts("all tests passed");
}
