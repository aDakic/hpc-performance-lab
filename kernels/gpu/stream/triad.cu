#include <cuda_runtime.h>
#include "stream/triad.hpp"

static void check(cudaError_t status) {
    if (status != cudaSuccess) throw std::runtime_error(cudaGetErrorString(status));
}
__global__ void triad(double* a, const double* b, const double* c, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) a[i] = b[i] + 3.0 * c[i];
}
int main(int argc, char** argv) try {
    Trial x(argc, argv);
    size_t bytes = x.n * sizeof(double);
    double *a, *b, *c;
    check(cudaMalloc(&a, bytes));
    check(cudaMalloc(&b, bytes));
    check(cudaMalloc(&c, bytes));
    check(cudaMemset(a, 0, bytes));
    check(cudaMemcpy(b, x.b.data(), bytes, cudaMemcpyHostToDevice));
    check(cudaMemcpy(c, x.c.data(), bytes, cudaMemcpyHostToDevice));
    cudaEvent_t start, stop;
    check(cudaEventCreate(&start));
    check(cudaEventCreate(&stop));
    std::vector<double> times;
    for (int r = -2; r < x.repeats; ++r) {
        check(cudaEventRecord(start));
        triad<<<(x.n+255)/256, 256>>>(a, b, c, x.n);
        check(cudaGetLastError());
        check(cudaEventRecord(stop));
        check(cudaEventSynchronize(stop));
        float ms;
        check(cudaEventElapsedTime(&ms, start, stop));
        if (r >= 0) times.push_back(ms);
    }
    check(cudaMemcpy(x.a.data(), a, bytes, cudaMemcpyDeviceToHost));
    check(cudaEventDestroy(start));
    check(cudaEventDestroy(stop));
    check(cudaFree(a));
    check(cudaFree(b));
    check(cudaFree(c));
    x.report("gpu", 0, times);
} catch (const std::exception& e) {
    std::cerr << e.what() << '\n';
    return 1;
}
