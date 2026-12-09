#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s051.cpp"

int main() {
    assert(metersToCm(2) == 200);
    assert(metersToCm(5) == 500);
    std::puts("all tests passed");
}
