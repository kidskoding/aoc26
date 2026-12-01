#include <algorithm>
#include <fstream>
#include <string>
#include <unordered_map>

#include "prob01.hpp"

int prob01_1() {
    std::ifstream fs("src/input/prob01.txt");
    std::unordered_map<std::string, std::int64_t> freq;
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
        product *= std::stoll(it->first);

        freq.erase(it->first);
    }

    return product;
}

int prob01_2() { return -1; }
