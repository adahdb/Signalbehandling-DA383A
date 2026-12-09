fs = 800;
N = 600;
T = 1/fs;
L = N*T;

t = (0:N-1)*T;

y = sin(50*2*pi *t) + 0.5 * sin(80 * 2*pi * t);

R_raw = fft(y);
R = R_raw(1:N/2+1);
R = R/N;
R(2:end-1) = 2*R(2:end-1);

f = fs*(0:(N/2))/N;

figure(1)
plot(t, y)
title('Signalen i tidsdomänen')
xlabel('Tid (sekunder)')
ylabel('Amplitud')

figure(2)
plot(f, abs(R))
title('Frekvensspektrum (FFT)')
xlabel('Frekvens (Hz)')
ylabel('Magnitud')
grid on

y_back = ifft(R_raw);
figure(3)
plot(t, y_back)
title('Tidsspektrum')
