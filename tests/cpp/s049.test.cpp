#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s049.cpp"

int main() {
    assert(weeksToDays(2) == 14);
    assert(weeksToDays(4) == 28);
    std::puts("all tests passed");
}
