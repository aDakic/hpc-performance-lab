# CPU NNN · Kernel and question

Record input size, precision, layout, correctness check, CPU, compiler flags, revision and power conditions. Keep predictions separate from observations.

## 1. Roofline for one core and the whole CPU

Before measuring the kernel, estimate total FLOPs F and bytes Q crossing the chosen memory boundary. State assumptions about reuse and stores. For each scope use arithmetic intensity I = F/Q and ceiling P = min(compute peak, bandwidth × I). With GB/s and FLOP/byte the result is GFLOP/s. For pure data movement use a bandwidth ceiling and time bound Q/B instead.

Reuse hardware measurements when applicable, citing their source, frequency, thread count and traffic pattern. Recalculate the kernel model for each scope. Use aggregate bandwidth for the whole CPU. Label theoretical and measured inputs and match the byte convention used by the bandwidth measurement.

| Scope | Compute GFLOP/s | GB/s | FLOP/byte | Ceiling | Predicted time and limiting resource |
| --- | --- | --- | --- | --- | --- |
| One physical core | | | | | |
| All physical cores | | | | | |

Which observation would challenge your model?

## 2. Single-core baseline and optimization

Pin one thread, keep its sibling idle where possible and record placement. Define the timed region. Validate the baseline, then change one variable per trial. Preserve the baseline and update the model if traffic or work changes.

| Variant and hypothesis | Prediction | Median and spread | Correct? | Evidence explaining the gap |
| --- | --- | --- | --- | --- |
| Baseline | | | | |
| First change | | | | |

Which validated variant will you scale, and why? Record its revision and raw data path.

## 3. Multicore scaling

Predict the scaling curve before measuring. Keep total input and the chosen implementation fixed. Rerun one thread as the reference, then add physical cores. Test SMT separately. Record placement, frequency, run variability and raw data.

| Threads | Predicted time | Median time | Throughput | Speedup T1/Tp | Efficiency T1/(p × Tp) |
| --- | --- | --- | --- | --- | --- |
| 1 | | | | 1 | 100% |
| 2 | | | | | |
| All physical cores | | | | | |

Compare both endpoints with their Rooflines. Where does scaling change? Give two possible causes and one test that distinguishes them. Explain the biggest discrepancy from memory.
