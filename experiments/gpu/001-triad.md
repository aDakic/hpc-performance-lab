# GPU 001 · How long does a Triad kernel take?

Use the [CUDA baseline](../../kernels/gpu/stream/triad.cu) to compute `a[i] = b[i] + 3.0 * c[i]` for 16,777,216 doubles per array.

## Before running

Predict GPU kernel time. State which data is already on the device. What changes if inputs start on the host and the output must return to the host?

## Run from the repository root

Use a CUDA toolkit with nvcc and a compatible GPU and driver. The default target is sm_75 for the Quadro T2000. Override ARCH for another device.

```bash
make test-gpu
mkdir -p results/gpu
out=$(mktemp -d results/gpu/triad-XXXXXXXX)
./build/triad_gpu 16777216 11 > "$out/gpu.csv"
```

## After running

Record device, driver, predicted time, median and spread. CUDA events time the kernel and exclude host transfers. A zero CPU thread count identifies the GPU run in the CSV. Explain what extra work a host-to-host comparison would need. Choose one follow-up measurement.
