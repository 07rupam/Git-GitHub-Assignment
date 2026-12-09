#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s086.cpp"

int main() {
    assert(minTwo(3, 8) == 3);
    assert(minTwo(8, 3) == 3);
    std::puts("all tests passed");
}
