#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s044.cpp"

int main() {
    assert(hoursToMinutes(2) == 120);
    assert(hoursToMinutes(5) == 300);
    std::puts("all tests passed");
}
