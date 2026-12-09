#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s176.cpp"

int main() {
    assert(discountPrice(100, 20) == 80);
    assert(discountPrice(50, 10) == 40);
    std::puts("all tests passed");
}
