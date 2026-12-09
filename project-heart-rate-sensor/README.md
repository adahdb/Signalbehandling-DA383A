# Project: Heart rate sensor

A heart rate monitor built on an ESP32 with an optical pulse sensor and a small OLED display, written in C++ in the Arduino environment. The sensor signal is sampled at 1 kHz, cleaned up with a digital band-pass filter, and the beats are detected to calculate and show the heart rate in beats per minute.

## What the assignment required

The project was split into tasks. The sensor first had to be read and plotted, and the heart rate estimated by hand by counting peaks over ten seconds. Then thresholds were to be chosen from the signal, a function written that finds where each beat starts and ends, the signal and the heart rate shown on the OLED display, and an equation given for the heart rate from the time between beats. The last task was to sample the sensor with a timer interrupt every millisecond, remove the DC offset by averaging blocks of 300 samples, filter the signal with a band-pass filter made of a 3rd-order Butterworth low-pass at 5 Hz and high-pass at 0.8 Hz, and calculate the heart rate from the filtered signal. The course's template was written for an Arduino Uno, and the report had to show results, graphs and commented code for each task.

## What was built

The project was moved to an ESP32 with the sensor on GPIO35 and a 128x32 OLED over I2C. A hardware timer triggers an interrupt every millisecond that reads the sensor, and every 300 samples the average is taken as the new DC offset and subtracted. Readings at the very top or bottom of the ADC's range are thrown away. The band-pass filter is two 3rd-order Butterworth filters in series, a 5 Hz low-pass and a 0.8 Hz high-pass, implemented in direct form I with coefficients calculated with Python's `scipy.signal.butter`.

Every 20 ms the filtered signal is checked for a beat. The thresholds are not fixed but follow the minimum and maximum of the last 200 values, with a beat starting at 75 % of the range and ending at 50 %, which gives hysteresis, and a refractory period of 300 ms stops one beat from being counted twice, since 220 beats per minute is about 273 ms between beats. The heart rate is 60000 divided by the average time in milliseconds between the last ten beats. The OLED shows the signal as a scrolling curve from a circular buffer at about 30 frames per second, with the heart rate on top or "Warming up..." until there are enough beats. Counting by hand in the first task gave about 60 beats per minute.

## How it works

`Heart_Rate_Sensor_SignalProcessing/Heart_Rate_Sensor_SignalProcessing.ino` is the complete program, with a section for each task. The interrupt only stores the sample and sets a flag, and `loop()` takes care of the offset, the filter, the beat detection, the display and printing the raw value, the filtered value and the heart rate to the serial port. `task2_raw_signal/task2_raw_signal.ino` is the first sketch, which only reads and prints the sensor for the Serial Plotter.

## Hardware, language and tools

ESP32, a Pulse Sensor optical heart rate sensor and a 0.91 inch SSD1306 OLED display. Written in C++ in the Arduino IDE with the ESP32 Arduino core and the Adafruit GFX and SSD1306 libraries, with the filter coefficients calculated in Python.
