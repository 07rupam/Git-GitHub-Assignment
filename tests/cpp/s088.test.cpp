#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s088.cpp"

int main() {
    assert(isPrime(17));
    assert(!isPrime(51));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
