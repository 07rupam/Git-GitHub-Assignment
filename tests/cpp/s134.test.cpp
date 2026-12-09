#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s134.cpp"

int main() {
    assert(countOdds({1, 2, 3, 4, 5}) == 3);
    std::puts("all tests passed");
}
