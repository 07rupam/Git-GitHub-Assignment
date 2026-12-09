#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s045.cpp"

int main() {
    assert(minutesToSeconds(2) == 120);
    assert(minutesToSeconds(3) == 180);
    std::puts("all tests passed");
}
