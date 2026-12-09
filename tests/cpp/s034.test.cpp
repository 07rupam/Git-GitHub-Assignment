#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s034.cpp"

int main() {
    assert(rectArea(4, 5) == 20);
    assert(rectArea(3, 7) == 21);
    std::puts("all tests passed");
}
