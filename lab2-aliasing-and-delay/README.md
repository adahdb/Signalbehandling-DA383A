# Lab 2: Aliasing and a digital delay

A lab about what sampling does to a signal, measured on the ESP32 setup from Lab 1 at a sampling rate of 10 kHz, followed by a one-second echo effect built with a buffer. The code used was the course's own examples, so there is no code here.

## What the assignment required

Signals above half the sampling frequency were fed into the system to see aliasing in the time domain, at 1, 9, 11, 19 and 21 kHz. The oscilloscope's FFT was then used to look at the spectrum of the input and of the reconstructed output, including the images around multiples of the sampling frequency and how the DAC's zero-order hold shapes them with a sinc function. A sweep from 1 to 19 kHz showed how the spectral lines move and fold. The last part was a one-second delay with a buffer of 10,000 samples, compared as a shift register and a circular buffer, with audio from a phone and headphones, and a discussion of what sampling rate, memory and processing time real audio would need.

## What was done

Above 5 kHz a false lower frequency appeared, so a 9 kHz input came out looking like 1 kHz. The output spectrum showed images at 9 and 11 kHz close to the levels the sinc function predicts, and the sweep showed the lines meeting at 5 kHz and swapping places. The echo played the voice back one second later, and the circular buffer needs one write and one read per sample instead of moving 10,000 values. The extra code made the interrupt about 4 µs longer, and the conclusion was that audio at 40 kHz would fit in memory but not in the processing time per sample.

## Hardware and tools

The ESP32 setup from Lab 1, a function generator, an R&S HMO1002 oscilloscope with FFT, a phone and headphones.
