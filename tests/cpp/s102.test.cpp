#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s102.cpp"

int main() {
    assert(isPrime(13));
    assert(!isPrime(12));
    assert(!isPrime(1));
    std::puts("all tests passed");
}
