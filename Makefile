CXXFLAGS ?= -O3 -march=native -std=c++17 -Wall -Wextra
NVCC ?= nvcc
ARCH ?= sm_75
TRIAD_HEADER = common/stream/triad.hpp
.PHONY: cpu gpu test test-gpu
cpu: build/triad_cpu
gpu: build/triad_gpu
build:
	mkdir -p build
build/triad_cpu: kernels/cpu/stream/triad.cpp $(TRIAD_HEADER) | build
	$(CXX) $(CXXFLAGS) -fopenmp -Icommon $< -o $@
build/triad_gpu: kernels/gpu/stream/triad.cu $(TRIAD_HEADER) | build
	$(NVCC) -O3 -std=c++17 -arch=$(ARCH) -Icommon $< -o $@
test: cpu
	@set -e; for t in 1 2; do for n in 1 257 100003; do OMP_NUM_THREADS=$$t ./build/triad_cpu $$n 3 >/dev/null; done; done
	@echo "CPU validation passed"
test-gpu: gpu
	@set -e; for n in 1 257 100003; do ./build/triad_gpu $$n 3 >/dev/null; done
	@echo "GPU validation passed"
