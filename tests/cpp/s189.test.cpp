#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/s189.cpp"

int main() {
    assert(greet("Asha") == "Hello, Asha");
    assert(greet("Sam") == "Hello, Sam");
    std::puts("all tests passed");
}
