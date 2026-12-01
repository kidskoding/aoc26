#include <exception>
#include <iostream>

#include "prob00.hpp"
#include "prob01.hpp"

int main() {
    try {
        std::cout << "problem 0 part 1: " << prob00_1() << '\n';
        std::cout << "problem 0 part 2: " << prob00_2() << "\n\n\n";

        std::cout << "problem 1 part 1: " << prob01_1() << '\n';
        std::cout << "problem 1 part 2: " << prob01_2() << '\n';
    } catch (const std::exception& e) {
        std::cerr << "error: " << e.what() << '\n';
        return 1;
    }
}
