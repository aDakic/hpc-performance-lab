# 001 · Where does thread scaling change?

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

## After running

Record the results directory and power mode. Check the reported thread counts. What is the largest discrepancy? List two possible causes. Design one experiment whose expected outcome differs between them.

## Second session

Predict GPU kernel time for the same arrays. State which data is already on the device. Run the GPU validation and baseline, then explain what extra work a host-to-host comparison would need.

## Close the notebook

Explain the curve without looking. Write one remaining question for the next session.
