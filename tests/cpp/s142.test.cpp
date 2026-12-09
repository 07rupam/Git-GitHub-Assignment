#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s142.cpp"

int main() {
    assert(firstItem({5, 8, 2}) == 5);
    assert(firstItem({9, 1}) == 9);
    std::puts("all tests passed");
}
