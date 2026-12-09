#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s171.cpp"

int main() {
    assert(productThree(2, 3, 4) == 24);
    assert(productThree(1, 5, 2) == 10);
    std::puts("all tests passed");
}
