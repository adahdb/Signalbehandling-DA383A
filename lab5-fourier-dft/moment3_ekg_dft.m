[y_orig, Fs] = audioread('ekg.mp3');
y_orig = y_orig(1:20000);

y_noisy = y_orig + (rand(size(y_orig)) * 0.5 - 0.25);

figure(1);
subplot(2,1,1);
plot(y_orig); title('Original EKG Signal'); ylabel('Amplitude');
subplot(2,1,2);
plot(y_noisy); title('Brusig EKG Signal'); ylabel('Amplitude');

%---------------------------------------------------------

[y_orig, Fs] = audioread('ekg.mp3');
y_orig = y_orig(1:20000);
if size(y_orig, 1) > size(y_orig, 2)
    y_orig = y_orig';
end
y_noisy = y_orig + (rand(size(y_orig)) * 0.5 - 0.25);

N = length(y_orig);
X_orig = zeros(1, N);
X_noisy = zeros(1, N);

for k = 0:N-1
    sum_orig = 0;
    sum_noisy = 0;
    for n = 0:N-1
        W = exp(-1j * 2 * pi * k * n / N);
        sum_orig = sum_orig + y_orig(n+1) * W;
        sum_noisy = sum_noisy + y_noisy(n+1) * W;
    end
    X_orig(k+1) = sum_orig;
    X_noisy(k+1) = sum_noisy;

end

f = (0:N-1)*(Fs/N);

figure;
subplot(2,1,1);
plot(f(1:N/2), abs(X_orig(1:N/2)));
title('Frekvensspektrum: Utan brus');
xlabel('Frekvens (Hz)');
ylabel('Magnitud');

subplot(2,1,2);
plot(f(1:N/2), abs(X_noisy(1:N/2)));
title('Frekvensspektrum: Med brus');
xlabel('Frekvens (Hz)');
ylabel('Magnitud');
