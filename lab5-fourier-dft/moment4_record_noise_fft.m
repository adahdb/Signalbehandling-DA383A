Fs = 44100;
recObj = audiorecorder(Fs, 16, 1);

pause(2);

recordblocking(recObj, 3);

y = getaudiodata(recObj);
y_noisy = y + (0.05 * randn(size(y)));

N = length(y);
f = (0:N-1)*(Fs/N);

Y = fft(y);
Y_noisy = fft(y_noisy);

figure;
subplot(2,2,1);
plot(y);
title('Ljudsignal utan brus (Tid)');
xlabel('Sampel');
ylabel('Amplitud');

subplot(2,2,2);
plot(f(1:N/2), abs(Y(1:N/2)));
title('FFT utan brus (Frekvens)');
xlabel('Frekvens (Hz)');
ylabel('Magnitud');

subplot(2,2,3);
plot(y_noisy);
title('Ljudsignal med brus (Tid)');
xlabel('Sampel');
ylabel('Amplitud');

subplot(2,2,4);
plot(f(1:N/2), abs(Y_noisy(1:N/2)));
title('FFT med brus (Frekvens)');
xlabel('Frekvens (Hz)');
ylabel('Magnitud');

sound(y, Fs);
pause(4);
sound(y_noisy, Fs);
