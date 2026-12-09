#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s181.cpp"

int main() {
    assert(isDivisibleBy5(15));
    assert(!isDivisibleBy5(12));
    std::puts("all tests passed");
}
