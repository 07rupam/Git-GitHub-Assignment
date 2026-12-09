#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s093.cpp"

int main() {
    assert(nextNumber(5) == 6);
    assert(nextNumber(0) == 1);
    std::puts("all tests passed");
}
