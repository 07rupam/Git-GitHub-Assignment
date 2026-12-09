#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s182.cpp"

int main() {
    assert(isDivisibleBy10(30));
    assert(!isDivisibleBy10(25));
    std::puts("all tests passed");
}
