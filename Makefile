CXXFLAGS ?= -O3 -march=native -std=c++17 -Wall -Wextra
NVCC ?= nvcc
ARCH ?= sm_75
SRC = kernels/stream
.PHONY: cpu gpu test test-gpu
cpu: build/triad_cpu
gpu: build/triad_gpu
build:
	mkdir -p build
build/triad_cpu: $(SRC)/cpu.cpp $(SRC)/common.hpp | build
	$(CXX) $(CXXFLAGS) -fopenmp $< -o $@
build/triad_gpu: $(SRC)/gpu.cu $(SRC)/common.hpp | build
	$(NVCC) -O3 -std=c++17 -arch=$(ARCH) $< -o $@
test: cpu
	@set -e; for t in 1 2; do for n in 1 257 100003; do OMP_NUM_THREADS=$$t ./build/triad_cpu $$n 3 >/dev/null; done; done
	@echo "CPU validation passed"
test-gpu: gpu
	@set -e; for n in 1 257 100003; do ./build/triad_gpu $$n 3 >/dev/null; done
	@echo "GPU validation passed"
