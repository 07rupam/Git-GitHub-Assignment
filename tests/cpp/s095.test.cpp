#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s095.cpp"

int main() {
    assert(sumTo(1) == 1);
    assert(sumTo(5) == 15);
    std::puts("all tests passed");
}
