#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s096.cpp"

int main() {
    assert(factorial(1) == 1);
    assert(factorial(5) == 120);
    std::puts("all tests passed");
}
