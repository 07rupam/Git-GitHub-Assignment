#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s003.cpp"

int main() {
    assert(subtract(10, 3) == 7);
    assert(subtract(5, 8) == -3);
    std::puts("all tests passed");
}
