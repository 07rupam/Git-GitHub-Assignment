#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s030.cpp"

int main() {
    assert(modRemainder(10, 3) == 1);
    assert(modRemainder(14, 5) == 4);
    std::puts("all tests passed");
}
