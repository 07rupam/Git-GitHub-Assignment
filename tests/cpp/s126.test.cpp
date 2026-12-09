#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s126.cpp"

int main() {
    assert(countPositives({-1, 3, 5, -2}) == 2);
    std::puts("all tests passed");
}
