#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s081.cpp"

int main() {
    assert(maxTwo(8, 3) == 8);
    assert(maxTwo(3, 8) == 8);
    std::puts("all tests passed");
}
