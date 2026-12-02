#include <algorithm>
#include <fstream>
#include <string>
#include <unordered_map>

#include "prob01.h"

int prob01_1() {
    std::ifstream fs("input/prob01.txt");
    std::unordered_map<std::string, int> freq;
    std::string line;
    while(std::getline(fs, line)) {
        freq[line]++;
    }

    int product = 1;
    for(int k = 1; k <= 3; ++k) {
        const auto it = std::ranges::max_element(
            freq, {}, [](const auto& kv) { return kv.second; }
        );

        if(it == freq.end()) break;
        product *= std::stoi(it->first);

        freq.erase(it->first);
    }

    return product;
}

int prob01_2() {
    std::ifstream fs("input/prob01.txt");
    std::unordered_map<std::string, int> freq;
    std::string line;
    while(std::getline(fs, line)) {
        freq[line]++;
    }

    int product = 1;
    for(int k = 1; k <= 3; ++k) {
        const auto it = std::ranges::min_element(
            freq, {}, [](const auto& kv) { return kv.second; }
        );

        if(it == freq.end()) break;
        product *= std::stoi(it->first);

        freq.erase(it->first);
    }

    return product;
}
