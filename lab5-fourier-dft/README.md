# Lab 5: Fourier transform and DFT

An introduction to the Fourier transform and the discrete Fourier transform in MATLAB, with an own DFT written from the formula and used on test signals, an ECG recording and a voice recording.

## What the assignment required

The lab started with questions on the Fourier transform, how it relates to the DFT, and the formulas for the transforms and their inverses. The first task was to take the FFT of a signal made of a 50 Hz and an 80 Hz sine, find the peaks and their amplitudes in a one-sided spectrum and transform it back. The second was to write a DFT function from the formula, use it on a short sequence and analyse the result. The third used that DFT on an ECG signal with and without added noise, and the fourth recorded sound with the microphone, added noise and compared the spectra and the sound.

## What was built

The spectrum of the test signal had peaks at 50 and 80 Hz. The 80 Hz peak had the expected amplitude of 0.5, while the 50 Hz peak came out at 0.64 instead of 1 because 50 Hz falls between two frequency bins, which spreads it out. The own DFT, written as two nested loops, gave |X| = [10, 2.83, 2, 2.83] for [1, 2, 3, 4], with the first value being the sum of the samples. On the ECG the noise looked large in time but small in the spectrum, since its energy is spread over all frequencies while the ECG's energy is at a few low ones, and the signal was cut to 20,000 samples because the DFT's computing time grows with the square of the length. On the voice recording the added noise showed up as a flat noise floor and an audible hiss.

## How it works

There is one script per task. `moment1_fft_spectrum.m` is the test signal and its spectrum, `moment2_dft.m` the own DFT, `moment3_ekg_dft.m` the ECG with noise and needs the course's `ekg.mp3`, which is not included, and `moment4_record_noise_fft.m` the recording. The code was copied from the lab report.

## Tools

MATLAB.
