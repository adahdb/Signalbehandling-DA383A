# Lab 1: Analog front end and sampling

The hardware setup used in all the following labs. An analog input stage and an output stage were built around an ESP32, which samples a signal at 10 kHz and plays it back, and the stages were measured with a function generator and an oscilloscope. The sampling program was handed out by the course, so there is no code here.

## What the assignment required

The input stage blocks DC with a capacitor, shifts the signal to the middle of the ADC's range with a resistor divider and buffers it with an op-amp, so an audio signal fits the ESP32's input. Its frequency response had to be measured with two different capacitors and compared with the cut-off frequency of an RC high-pass filter, fc = 1/(2πRC). The output stage amplifies the DAC's output about 1.5 times for headphones, and its cut-off frequency had to be calculated with and without a 32 Ω load. With the ESP32 connected, the course's program samples the input at 10 kHz and writes it straight to the DAC, and the task was to see what happens close to half the sampling frequency and to measure how long the sampling interrupt takes.

## What was done

The DC blocking and clipping of the input stage were checked on the oscilloscope. The frequency response was measured from 50 Hz to 5 kHz with 1 nF and 10 nF, and the calculated cut-off frequencies of about 1469 Hz and 147 Hz matched the measurements. The intended op-amp for the output stage was not available, so another one was wired up from its datasheet. When the input approached 5 kHz the output from the ESP32 broke down towards a square or flat signal, and the interrupt took about 52 µs.

## Hardware and tools

ESP32 on a breadboard with op-amps, resistors and capacitors, a function generator, an R&S HMO1002 oscilloscope and Excel for the plots.
