#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s047.cpp"

int main() {
    assert(isPrime(19));
    assert(!isPrime(57));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
