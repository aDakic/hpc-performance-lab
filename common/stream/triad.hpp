#pragma once
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <iomanip>
#include <vector>
#include <stdexcept>
#include <string>

inline int count_arg(const char* arg, int limit) {
    std::string s(arg);
    size_t end;
    long v = std::stol(s, &end);
    if (end != s.size() || v < 1 || v > limit)
        throw std::invalid_argument("count outside supported range");
    return static_cast<int>(v);
}

struct Trial {
    int n, repeats;
    std::vector<double> a, b, c;
    Trial(int argc, char** argv)
        : n(argc > 1 ? count_arg(argv[1], 268435456) : 16777216),
          repeats(argc > 2 ? count_arg(argv[2], 10000) : 11),
          a(n), b(n), c(n) {
        if (argc > 3) throw std::invalid_argument("usage: program [elements [samples]]");
        for (int i = 0; i < n; ++i) {
            b[i] = i % 101 + 1;
            c[i] = i % 37 + 1;
        }
    }
    void report(const char* device, int threads, std::vector<double> ms) const {
        // Inputs and reference results are exactly representable in binary64.
        for (int i = 0; i < n; ++i)
            if (a[i] != (i % 101 + 1) + 3.0 * (i % 37 + 1))
                throw std::runtime_error("validation failed at " + std::to_string(i));
        std::cout << "device,elements,cpu_threads,sample,ms,useful_GB_s\n" << std::setprecision(9);
        for (int i = 0; i < repeats; ++i) {
            if (!(ms[i] > 0)) throw std::runtime_error("timer resolution insufficient");
            std::cout << device << ',' << n << ',' << threads << ',' << i+1 << ','
                      << ms[i] << ',' << 3.0*sizeof(double)*n/(ms[i]*1e6) << '\n';
        }
        std::sort(ms.begin(), ms.end());
        double median = (ms[(repeats-1)/2] + ms[repeats/2])/2;
        std::cerr << device << " N=" << n << " median " << median << " ms, "
                  << 24.0*n/(median*1e6) << " useful GB/s, validated\n";
    }
};
