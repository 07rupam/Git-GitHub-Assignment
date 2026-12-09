#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s104.cpp"

int main() {
    assert(sumVector({1, 2, 3}) == 6);
    assert(sumVector({10, 20}) == 30);
    std::puts("all tests passed");
}
