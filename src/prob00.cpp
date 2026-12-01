// sample test problem

#include <algorithm>
#include <fstream>
#include <ranges>
#include <string>

#include "prob00.hpp"

int prob00_1() {
    std::ifstream fs("src/input/prob00.txt");
    return std::ranges::count_if(std::views::istream<std::string>(fs), [](const std::string& w) {
        return !w.ends_with('s');
    });
}

int prob00_2() {
    std::ifstream fs("src/input/prob00.txt");
    return std::ranges::count_if(std::views::istream<std::string>(fs), [](const std::string& w) {
        if(w == "christmas") return true;
        if(w == "snowmen") return false;
        return !w.ends_with('s');
    });
}
