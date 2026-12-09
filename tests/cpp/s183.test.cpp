#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s183.cpp"

int main() {
    assert(isLeapYearSimple(2024));
    assert(!isLeapYearSimple(2023));
    std::puts("all tests passed");
}
