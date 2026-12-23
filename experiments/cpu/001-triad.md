# CPU 001 · Where does thread scaling change?

For each index compute a[i] = b[i] + 3.0 * c[i]. All arrays contain 16,777,216 doubles. Each thread handles a disjoint contiguous range.

## Before running

- How many useful bytes and FLOPs per element? What traffic could be missing from that count?
- What do you expect to limit one thread? How might eight differ?
- Sketch a curve or give ranges below. Which assumption is most uncertain?
- What measurement would make you abandon your explanation?

| CPU threads | Predicted GB/s | Median GB/s | Speedup vs 1 | Spread |
| --- | --- | --- | --- | --- |
| 1 | | | | |
| 2 | | | | |
| 4 | | | | |
| 8 | | | | |

## Run from the repository root

Use the [OpenMP baseline](../../kernels/cpu/stream/triad.cpp). Record the prediction above before starting the sweep.

```bash
make test
bash sweep.sh
```

The sweep runs 1, 2, 4 and 8 threads. Find the CSV files and system details in the printed directory under `results/cpu/`.

## After running

Record the results directory and power mode. Check the reported thread counts. What is the largest discrepancy? List two possible causes. Design one experiment whose expected outcome differs between them.

## Close the notebook

Explain the curve without looking. Write one remaining question for the next session.
