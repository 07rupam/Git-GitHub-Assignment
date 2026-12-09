#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s039.cpp"

int main() {
    assert(squarePerimeter(5) == 20);
    assert(squarePerimeter(9) == 36);
    std::puts("all tests passed");
}
