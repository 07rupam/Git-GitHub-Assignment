#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s148.cpp"

int main() {
    assert(vecSize({5, 8, 2}) == 3);
    assert(vecSize({9}) == 1);
    std::puts("all tests passed");
}
