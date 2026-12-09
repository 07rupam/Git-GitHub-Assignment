#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s035.cpp"

int main() {
    assert(rectPerimeter(4, 5) == 18);
    assert(rectPerimeter(3, 7) == 20);
    std::puts("all tests passed");
}
