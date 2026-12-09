#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s072.cpp"

int main() {
    assert(isPassing(65));
    assert(!isPassing(25));
    std::puts("all tests passed");
}
