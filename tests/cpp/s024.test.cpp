#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s024.cpp"

int main() {
    assert(tripleValue(4) == 12);
    assert(tripleValue(7) == 21);
    std::puts("all tests passed");
}
