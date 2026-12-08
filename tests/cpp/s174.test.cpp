#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s174.cpp"

int main() {
    assert(isPrime(13));
    assert(!isPrime(39));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
