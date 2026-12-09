#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s002.cpp"

int main() {
    assert(add(2, 3) == 5);
    assert(add(10, 4) == 14);
    std::puts("all tests passed");
}
