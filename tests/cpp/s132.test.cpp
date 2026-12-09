#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s132.cpp"

int main() {
    assert(countEvens({1, 2, 3, 4, 6}) == 3);
    std::puts("all tests passed");
}
