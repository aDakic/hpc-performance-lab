# HPC Performance Lab

**First question** · On your i9-10885H, what happens to useful bandwidth when a double-precision Triad goes from one to eight threads?

Start in [CPU experiment 001](experiments/cpu/001-triad.md). Write your prediction before running the sweep or reading the reporting code. The first goal is to explain a result. Keep the original baseline available for comparison.

## First session · 60 minutes

1. **15 min alone** — Model the loop, predict the curve and record a reason you could be wrong.
2. **15 min alone** — Build, validate and collect the baseline on your laptop.
3. **15 min alone** — Plot or tabulate the medians. Explain the biggest surprise from memory.
4. **10 min together** — Share your notes and CSV. Ask for one question at level 1.
5. **5 min alone** — Choose one variable to change next time and predict the outcome.

## CPU · Linux, GNU Make and GCC with OpenMP

Run from the repository root. The default build and tests require only the CPU toolchain. Record compiler version, power mode and background activity. Use consistent conditions across runs.

```bash
make test
bash sweep.sh
```

The sweep saves raw CSV and system details in a fresh directory under `results/cpu/`. To run one configuration manually:

```bash
OMP_NUM_THREADS=1 ./build/triad_cpu 16777216 11
```

## How to read a run

The CPU executable accepts element count and measured samples. Default storage is three 128 MiB arrays. Two warmups precede sampling. Every output element is checked after the last sample. CSV goes to stdout and a summary to stderr.

This is a STREAM-style Triad exercise, not an official STREAM result. Useful GB/s counts the logical input and output bytes using decimal units. Actual DRAM traffic can differ. CPU timing includes entering and leaving the OpenMP region. Use tiny test cases for correctness only.

## Project layout

| Track | Kernel | Experiment | Template |
| --- | --- | --- | --- |
| CPU (default) | [OpenMP](kernels/cpu/stream/triad.cpp) | [Thread scaling](experiments/cpu/001-triad.md) | [CPU notes](experiments/cpu/template.md) |
| GPU (optional) | [CUDA](kernels/gpu/stream/triad.cu) | [Kernel timing and build instructions](experiments/gpu/001-triad.md) | [GPU notes](experiments/gpu/template.md) |

Each track numbers experiments independently. Both use the [shared Triad harness](common/stream/triad.hpp) for initialization, validation and reporting.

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

The repository includes AGENTS.md and a project-local mentor skill. In a separate chat, supply those instructions and your current experiment notes. Start with “HPC lab, CPU experiment 001, level 1. Here is my prediction. Ask one question.” Keep answers and measurements out of your original prediction section.
