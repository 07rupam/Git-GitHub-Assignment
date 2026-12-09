#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s147.cpp"

int main() {
    assert(lastItem({5, 8, 2}) == 2);
    assert(lastItem({9, 1}) == 1);
    std::puts("all tests passed");
}
