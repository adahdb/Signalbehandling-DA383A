x = [1, 2, 3, 4];
N = length(x);

figure(1)
stem(0:N-1, x, 'filled')
title('Ursprunglig signal x = [1, 2, 3, 4]')
xlabel('n (tidindex)')
ylabel('Amplitud')
grid on

X = zeros(1, N);

for k = 0:N-1
    summa = 0;
    for n = 0:N-1
        summa = summa + x(n+1) * exp(-1j * 2 * pi * k * n / N);
    end
    X(k+1) = summa;

end

figure(2)
stem(0:N-1, abs(X), 'filled')
title('Frekvensspektrum (Egen DFT)')
xlabel('k (frekvensindex)')
ylabel('Magnitud |X[k]|')
grid on

x_reconstructed = ifft(X);

figure(3)
stem(0:N-1, real(x_reconstructed), 'filled')
title('Återskapad signal via Invers DFT')
xlabel('n (tidindex)')
ylabel('Amplitud')
grid on

disp('Beräknade DFT-värden (X[k]):');
disp(X);
disp('Magnituder (|X[k]|):');
disp(abs(X));
