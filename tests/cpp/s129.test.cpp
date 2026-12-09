#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s129.cpp"

int main() {
    assert(countNegatives({-1, 3, -5, -2}) == 3);
    std::puts("all tests passed");
}
