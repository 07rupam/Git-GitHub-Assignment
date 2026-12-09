#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s150.cpp"

int main() {
    assert(containsTarget({1, 4, 7}, 4));
    assert(!containsTarget({1, 4, 7}, 9));
    std::puts("all tests passed");
}
