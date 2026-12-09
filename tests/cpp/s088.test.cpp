#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s088.cpp"

int main() {
    assert(absVal(-7) == 7);
    assert(absVal(4) == 4);
    std::puts("all tests passed");
}
