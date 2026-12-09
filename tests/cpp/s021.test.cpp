#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s021.cpp"

int main() {
    assert(doubleValue(5) == 10);
    assert(doubleValue(12) == 24);
    std::puts("all tests passed");
}
