#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s147.cpp"

int main() {
    assert(isPrime(7));
    assert(!isPrime(21));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
