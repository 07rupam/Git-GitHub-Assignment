#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s094.cpp"

int main() {
    assert(prevNumber(5) == 4);
    assert(prevNumber(1) == 0);
    std::puts("all tests passed");
}
