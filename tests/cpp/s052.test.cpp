#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s052.cpp"

int main() {
    assert(kmToMeters(3) == 3000);
    assert(kmToMeters(7) == 7000);
    std::puts("all tests passed");
}
