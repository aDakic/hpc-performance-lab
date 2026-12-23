# CPU 001 · STREAM Triad

How close can one core get to its predicted ceiling, and how does the optimized loop scale across the i9-10885H?

The [OpenMP baseline](../../kernels/cpu/stream/triad.cpp) computes `a[i] = b[i] + 3.0 * c[i]` for 16,777,216 doubles per array. Use the same input throughout. Run commands from the repository root.

Record input size, precision, layout, correctness check, CPU, compiler flags, revision and power conditions. Keep predictions separate from observations.

## 1. Roofline for one core and the whole CPU

Model DRAM traffic first. How many FLOPs and useful bytes does each iteration require? Under what conditions would the output stores add traffic? How will you compare the program’s useful GB/s with your model?

Before measuring the kernel, estimate total FLOPs F and bytes Q crossing the chosen memory boundary. State assumptions about reuse and stores. For each scope use arithmetic intensity I = F/Q and ceiling P = min(compute peak, bandwidth × I). With GB/s and FLOP/byte the result is GFLOP/s. For pure data movement use a bandwidth ceiling and time bound Q/B instead.

Reuse hardware measurements when applicable, citing their source, frequency, thread count and traffic pattern. Recalculate the kernel model for each scope. Use aggregate bandwidth for the whole CPU. Label theoretical and measured inputs and match the byte convention used by the bandwidth measurement.

| Scope | Compute GFLOP/s | GB/s | FLOP/byte | Ceiling | Predicted time and limiting resource |
| --- | --- | --- | --- | --- | --- |
| One physical core | | | | | |
| 8 physical cores | | | | | |

Which observation would challenge your model?

## 2. Single-core baseline and optimization

Pin one thread, keep its sibling idle where possible and record placement. Define the timed region. Validate the baseline, then change one variable per trial. Preserve the baseline and update the model if traffic or work changes.

Use Linux, GCC and OpenMP. Pick an available logical CPU from the topology listing and set CPU_ID accordingly. The small correctness tests include two threads. Only the pinned run supplies baseline timing.

```bash
make test
lscpu -e=CPU,CORE,SOCKET,ONLINE
CPU_ID=0  # replace with your selected logical CPU
mkdir -p results/cpu
out=$(mktemp -d results/cpu/triad-one-XXXXXXXX)
OMP_NUM_THREADS=1 OMP_PROC_BIND=false taskset -c "$CPU_ID" ./build/triad_cpu 16777216 11 > "$out/baseline.csv"
```

The CPU executable accepts element count and measured samples. Default storage is three 128 MiB arrays. Two warmups precede sampling. Every output element is checked after the last sample. CSV goes to stdout and a summary to stderr.

This exercise uses a STREAM-style Triad. Report results as local measurements. Useful GB/s counts the logical input and output bytes using decimal units. Actual DRAM traffic can differ. CPU timing includes entering and leaving the OpenMP region. Use tiny test cases for correctness only.

Repeat the pinned run for each variant with a distinct CSV filename. Compare useful GB/s, elapsed time and generated instructions.

| Variant and hypothesis | Prediction | Median and spread | Correct? | Evidence explaining the gap |
| --- | --- | --- | --- | --- |
| Baseline | | | | |
| First change | | | | |

Which validated variant will you scale, and why? Record its revision and raw data path.

## 3. Multicore scaling

Predict the scaling curve before measuring. Keep total input and the chosen implementation fixed. Rerun one thread as the reference, then add physical cores. Test SMT separately. Record placement, frequency, run variability and raw data.

Make sure `build/triad_cpu` runs the chosen variant. The sweep builds the CPU target and runs 1, 2, 4 and 8 threads with OpenMP core placement. Verify distinct physical cores on your machine. The printed directory under `results/cpu/` contains CSV files and system information.

```bash
bash sweep.sh
```

| Threads | Predicted time | Median time | Throughput | Speedup T1/Tp | Efficiency T1/(p × Tp) |
| --- | --- | --- | --- | --- | --- |
| 1 | | | | 1 | 100% |
| 2 | | | | | |
| 4 | | | | | |
| 8 | | | | | |

Compare both endpoints with their Rooflines. Where does scaling change? Give two possible causes and one test that distinguishes them. Explain the biggest discrepancy from memory.
