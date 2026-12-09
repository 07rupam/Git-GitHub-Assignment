#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s014.cpp"

int main() {
    assert(square(4) == 16);
    assert(square(7) == 49);
    std::puts("all tests passed");
}
