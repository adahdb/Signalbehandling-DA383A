# Lab 3: FIR filter on the ESP32

An FIR filter running in real time on an ESP32, written in C with ESP-IDF. The ESP32 samples a signal at 10 kHz, filters it in the sampling interrupt and writes the result to the DAC, and the filters were measured on an oscilloscope and compared with MATLAB.

## What the assignment required

The filter had to be added to the sampling interrupt from Lab 1, with the length set by a `#define`, a buffer of the latest input samples and an array of coefficients. The first filters were moving averages of 3 and 10 samples, whose output had to be measured from 100 Hz to 5 kHz, compared with |H(f)| plotted in MATLAB, and explained, including why some frequencies disappear completely. The execution time of the interrupt had to be measured with an oscilloscope and compared with a version that uses integers with scaled coefficients instead of floats. A low-pass filter was then designed by placing zeros in the z-plane, at z = -1 and ±j, normalised to a gain of one at 0 Hz, implemented and measured. Finally the filter was used on a sine wave with noise between 2.5 and 4 kHz, played from a phone, to show the noise being removed.

## What was built

The 3-sample average has its null at about 3333 Hz, a third of the sampling frequency, and the 10-sample average has nulls at 1, 2, 3 and 4 kHz, where a whole number of periods fits in the averaging window so the samples cancel out. The measurements matched the MATLAB plots. The 10-tap filter took about 9.1 µs, about 0.9 µs per term, and the integer version did not run faster. The zero-placement design gave H(z) = (z+1)(z²+1)/z³, which is four coefficients of 0.25, with nulls at 2.5 and 5 kHz, and the noisy sine came out much cleaner after it.

## How it works

`src/main.c` is the 10-tap moving average in floating point. An `esp_timer` calls the sampling function every 100 µs, which reads ADC1 on GPIO32, shifts the new sample into the buffer, sums the products with the coefficients and writes the result divided by 16 to the 8-bit DAC, with a pin set high during the calculation for timing on the oscilloscope. `fir_int32_m9.c` is the same filter with integer coefficients scaled by 10000. It is a separate version of the program and is not built with the rest. Both were copied from the lab report, and the project settings are in `platformio.ini`.

## Hardware and tools

ESP32 (NodeMCU-32S) with the analog front end from Lab 1, a function generator, an oscilloscope, MATLAB for the frequency responses and Excel for the measurements. Written in C with ESP-IDF in PlatformIO.
