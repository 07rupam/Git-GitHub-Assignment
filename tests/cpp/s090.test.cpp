#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s090.cpp"

int main() {
    assert(negate(5) == -5);
    assert(negate(-3) == 3);
    std::puts("all tests passed");
}
