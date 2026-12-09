#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s135.cpp"

int main() {
    assert(countZeros({0, 1, 0, 2, 0}) == 3);
    std::puts("all tests passed");
}
