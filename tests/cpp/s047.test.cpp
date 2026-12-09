#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s047.cpp"

int main() {
    assert(daysToHours(2) == 48);
    assert(daysToHours(3) == 72);
    std::puts("all tests passed");
}
