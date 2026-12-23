# HPC Performance Lab

Start with [CPU 001 · STREAM Triad](experiments/cpu/001-triad.md). Every CPU experiment follows the same three stages in its own notebook.

1. **Roofline** — Calculate one-core and whole-CPU ceilings for this kernel. Record predictions before timing.
2. **Single-core optimization** — Pin one thread, measure the baseline, test changes independently and select a validated variant.
3. **Scaling** — Rerun the selected variant on one core, then add physical cores and explain the gap to the whole-CPU ceiling.

Copy the [CPU template](experiments/cpu/template.md) for each new kernel. Reuse relevant hardware measurements and recalculate the model for the current operation and data layout.

## First deep work session

Spend the first session on the two Rooflines. Write down your assumptions independently, ask the mentor to challenge one, then revise or defend your prediction. The Triad notebook contains the single-core commands and a separate scaling step for later sessions.

## How to read a run

The CPU executable accepts element count and measured samples. Default storage is three 128 MiB arrays. Two warmups precede sampling. Every output element is checked after the last sample. CSV goes to stdout and a summary to stderr.

This is a STREAM-style Triad exercise, not an official STREAM result. Useful GB/s counts the logical input and output bytes using decimal units. Actual DRAM traffic can differ. CPU timing includes entering and leaving the OpenMP region. Use tiny test cases for correctness only.

## Project layout

| Track | Kernel | Experiment | Template |
| --- | --- | --- | --- |
| CPU (default) | [OpenMP](kernels/cpu/stream/triad.cpp) | [Triad](experiments/cpu/001-triad.md) | [CPU notes](experiments/cpu/template.md) |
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
