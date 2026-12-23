# HPC Performance Lab

**First question** · On your i9-10885H, what happens to useful bandwidth when a double-precision Triad goes from one to eight threads?

Start in [Experiment 001](experiments/001-triad.md). Write your prediction before running the sweep or reading the reporting code. The first goal is to explain a result. Keep the original baseline available for comparison.

## First session · 60 minutes

1. **15 min alone** — Model the loop, predict the curve and record a reason you could be wrong.
2. **15 min alone** — Build, validate and collect the baseline on your laptop.
3. **15 min alone** — Plot or tabulate the medians. Explain the biggest surprise from memory.
4. **10 min together** — Share your notes and CSV. Ask for one question at level 1.
5. **5 min alone** — Choose one variable to change next time and predict the outcome.

## CPU · Linux, GNU Make and GCC with OpenMP

Run from the extracted project directory. Record compiler version, power mode and background activity. Use consistent conditions across runs.

```bash
make test
bash sweep.sh
```

The sweep saves raw CSV and system details in a fresh results directory. To run one configuration manually:

```bash
OMP_NUM_THREADS=1 ./build/triad_cpu 16777216 11
```

## GPU · NVIDIA Quadro T2000, CUDA toolkit and compatible driver

```bash
make test-gpu
./build/triad_gpu 16777216 11 > gpu.csv
```

Default CUDA target is sm_75. Adjust ARCH in the Makefile for a different GPU. The GPU program requires nvcc at build time and a CUDA device to run. The CPU build is independent.

## How to read a run

Both executables accept element count and measured samples. Default storage is three 128 MiB arrays on the host, plus the same on the device for CUDA. Two warmups precede sampling. Every output element is checked after the last sample. CSV goes to stdout and a summary to stderr. A zero CPU thread count denotes CUDA.

This is a STREAM-style Triad exercise, not an official STREAM result. Useful GB/s counts the logical input and output bytes using decimal units. Actual DRAM traffic can differ. CPU timing includes entering and leaving the OpenMP region. CUDA events cover the kernel on the device and exclude host transfers. For an end-to-end comparison, measure transfers separately. Use tiny test cases for correctness only.

## Where to go next

| Stage | Investigation |
| --- | --- |
| Triad, then Copy, Scale and Add | How does the bandwidth curve change with the operation? |
| Reduction and dot product | Can two loops reading the same amount of data sustain different rates? |
| Transpose and GEMV | What happens when the shape changes at fixed element count? |
| GEMM | How does data reuse affect the performance ceiling? |
| Unseen kernel | Apply the workflow without hints, then review it together. |

Only Triad has starter code. For each new problem copy the experiment template, write a reference and a test, then preserve each measured variant. After two investigations, decide which review questions were useful enough to add to the project mentor instructions.

## Working with AI

The repository includes AGENTS.md and a project-local mentor skill. In a separate chat, supply those instructions and your current experiment notes. Start with “HPC lab, experiment 001, level 1. Here is my prediction. Ask one question.” Keep answers and measurements out of your original prediction section.
