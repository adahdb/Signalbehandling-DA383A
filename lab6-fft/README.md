# Lab 6: DFT and FFT

Two implementations of the fast Fourier transform in MATLAB, one recursive and one iterative, compared with the DFT from Lab 5 and MATLAB's built-in `fft` in both results and speed.

## What the assignment required

The lab started with questions on recursive and iterative FFT, the butterfly structure, bit reversal and why the length has to be a power of two. The first task was a recursive radix-2 FFT that splits the input into even and odd samples, used on an eight-sample sequence and compared with `fft`. The second was an iterative FFT that first reorders the samples by bit reversal and then combines them in butterfly stages. The third timed the two FFTs, the DFT and `fft` on random signals from 16 to 4096 samples, averaged over ten runs and collected in a table.

## What was built

Both FFTs gave the same result as `fft` for the test sequence, with real values from 64 down to -12.49 since the sequence is symmetric. The timing showed the DFT's time growing with the square of the length, becoming the slowest from 128 samples and taking about 0.09 s at 4096 samples, while the two FFTs stayed at a few milliseconds. The iterative FFT was slightly faster than the recursive one from 32 samples up, and MATLAB's built-in `fft` was the fastest at every length.

## How it works

`recursive_fft.m` is the recursive FFT as a function. `moment1_recursive_fft.m` and `moment2_iterative_fft.m` run the two FFTs on the test sequence and plot them against `fft`, and `moment3_timing.m` runs the timing comparison with its own copies of the functions. The code was copied from the lab report.

## Tools

MATLAB with the Signal Processing Toolbox for `bitrevorder`.
