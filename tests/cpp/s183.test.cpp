#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s183.cpp"

int main() {
    assert(isPrime(23));
    assert(!isPrime(69));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
