#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s003.cpp"

int main() {
    assert(isPrime(11));
    assert(!isPrime(33));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
