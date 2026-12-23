#include "stream/triad.hpp"
#include <omp.h>
#include <chrono>

int main(int argc, char** argv) try {
    Trial x(argc, argv);
    int threads = 1;
    omp_set_dynamic(0);
    std::vector<double> times;
    using Clock = std::chrono::steady_clock;
    for (int r = -2; r < x.repeats; ++r) {
        auto start = Clock::now();
        #pragma omp parallel
        {
            #pragma omp master
            threads = omp_get_num_threads();
            #pragma omp for schedule(static)
            for (int i = 0; i < x.n; ++i)
                x.a[i] = x.b[i] + 3.0 * x.c[i];
        }
        auto stop = Clock::now();
        if (r >= 0) times.push_back(std::chrono::duration<double, std::milli>(stop-start).count());
    }
    x.report("cpu", threads, times);
} catch (const std::exception& e) {
    std::cerr << e.what() << '\n';
    return 1;
}
