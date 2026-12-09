#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s069.cpp"

int main() {
    assert(isAdult(20));
    assert(!isAdult(15));
    std::puts("all tests passed");
}
