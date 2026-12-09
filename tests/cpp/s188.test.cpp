#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s188.cpp"

int main() {
    assert(stringLen("hello") == 5);
    assert(stringLen("cat") == 3);
    std::puts("all tests passed");
}
