#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s174.cpp"

int main() {
    assert(totalCost(15, 4) == 60);
    assert(totalCost(10, 3) == 30);
    std::puts("all tests passed");
}
