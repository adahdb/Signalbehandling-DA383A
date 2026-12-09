# Signalbehandling (DA383A)

Labs and a project from this course at Malmö University. The course covered digital signal processing, from sampling, aliasing and reconstruction to linear time-invariant systems, the z-transform, FIR and IIR filters and their design, and the Fourier transform, the DFT and the FFT. The labs combined measurements on an ESP32 with an analog front end, filters running in real time on the ESP32, and calculations in MATLAB.

The labs build on each other. Labs 1 and 2 set up the hardware and show what sampling does to a signal. Labs 3 and 4 run FIR and IIR filters on the ESP32 and compare them with MATLAB. Labs 5 and 6 move to the frequency domain with an own DFT and two FFT implementations. The project puts the parts together in a heart rate monitor with sampling by interrupt, a band-pass filter and beat detection.

| Assignment | Folder | What it covers |
|---|---|---|
| Lab 1 | [lab1-analog-front-end](lab1-analog-front-end) | Analog input and output stages for the ESP32 and their frequency response |
| Lab 2 | [lab2-aliasing-and-delay](lab2-aliasing-and-delay) | Aliasing, the spectrum of a sampled signal and a one-second echo with a buffer |
| Lab 3 | [lab3-fir-filter](lab3-fir-filter) | Moving-average and zero-placement FIR filters running on the ESP32 |
| Lab 4 | [lab4-fir-iir-design](lab4-fir-iir-design) | FIR and IIR low-pass filters designed in MATLAB and compared on the ESP32 |
| Lab 5 | [lab5-fourier-dft](lab5-fourier-dft) | Fourier transform and an own DFT in MATLAB on test signals, an ECG and a voice recording |
| Lab 6 | [lab6-fft](lab6-fft) | Recursive and iterative FFT in MATLAB, compared with the DFT and `fft` |
| Project | [project-heart-rate-sensor](project-heart-rate-sensor) | Heart rate monitor on an ESP32 with a pulse sensor, band-pass filter and OLED display |

The labs were done in pairs. The code in Labs 3 to 6 was copied from the lab reports, which are not part of this repository.
