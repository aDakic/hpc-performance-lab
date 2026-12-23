# HPC Performance Lab

HPC Performance Lab is a collection of hands-on experiments in CPU and GPU performance engineering. The goal is to take an unfamiliar computational kernel, predict how fast it can run, and explain what limits it on a particular machine.

The current focus is **CPU optimization with C++ and OpenMP**. A separate CUDA track lets us revisit the same problems on a GPU and test which assumptions carry over.

## What we want to learn

- Connect an algorithm’s work and data movement to the limits of the hardware.
- Use generated assembly, hardware counters and controlled measurements to test competing explanations.
- Recognize when an optimization helps, when it stops helping, and how that changes with input size or architecture.
- Build a repeatable investigation process that works on the next unfamiliar kernel.

## How we approach each CPU experiment

Every kernel gets its own [experiment notebook](experiments/cpu/template.md). Hardware measurements can be reused across experiments. The performance model depends on the kernel, input shape and data layout.

### 1. Model one core and the whole CPU

Estimate the work and the bytes crossing the relevant memory boundary. Build a Roofline for one physical core and another for the whole CPU, using the compute and bandwidth limits for each. Record the predicted runtime, the likely bottleneck and one observation that would challenge the prediction.

### 2. Optimize on one core

Pin a thread, validate the baseline and measure it repeatedly. Investigate the largest gap between prediction and observation. Change one thing at a time, predict its effect and check correctness again. Keep the original implementation so each result can be reproduced.

### 3. Scale the chosen implementation

Keep the problem size fixed. Rerun the chosen implementation on one core as the speedup reference, then add physical cores. Evaluate simultaneous multithreading separately. Compare the scaling curve with the whole-CPU Roofline and design a follow-up test for any unexplained change.

## What counts as a result?

A useful experiment leaves enough evidence for someone else to reproduce the run and assess the explanation. Record the hardware, code revision, compiler flags, thread placement, timing boundaries, correctness checks and variation across runs. Keep the original prediction alongside the measurements.

A failed optimization can be a useful result. If unrolling leaves throughput unchanged, for example, what did the compiler actually generate? What measurement would distinguish two plausible explanations?

## Deep work and AI

Start independently. Write down a hypothesis and a prediction before asking for feedback. The [deep work mentor](.agents/skills/deep-work-mentor/SKILL.md) defaults to one guiding question at a time. Request stronger hints, an experiment design or implementation help when useful.

After the investigation, explain the result from memory. When a review question proves useful across kernels, add it to the mentoring workflow so the next experiment benefits from it.

## Roadmap

| Kernel family | Question to investigate |
| --- | --- |
| STREAM operations | How does the mix of reads and writes affect sustainable bandwidth? |
| Reductions and dot products | How do dependencies affect instruction throughput? |
| Matrix transpose | How does access order change memory traffic? |
| Matrix-vector multiplication (GEMV) | When does vector reuse depend on matrix shape? |
| Matrix multiplication (GEMM) | How much data reuse can each level of the memory hierarchy provide? |

## Explore the lab

| Track | Implementations | Experiment notes | Start a new investigation |
| --- | --- | --- | --- |
| CPU | [C++ and OpenMP](kernels/cpu/) | [CPU experiments](experiments/cpu/) | [CPU template](experiments/cpu/template.md) |
| GPU | [CUDA](kernels/gpu/) | [GPU experiments](experiments/gpu/) | [GPU template](experiments/gpu/template.md) |

Each track has its own experiment numbering and build instructions. [Shared code](common/) handles input setup, validation and reporting. Start with an existing notebook for run commands, or copy the appropriate template for a new kernel.
