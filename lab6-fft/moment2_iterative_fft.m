x = [3, 6, 9, 12, 7, 12, 9, 6];
res_iter = iterative_fft(x);
res_builtin = fft(x);

disp(real(res_iter));
disp(imag(res_iter));

subplot(3,1,1);
stem(x);
title('Original Signal');

subplot(3,1,2);
stem(abs(res_iter));
title('Iterativ FFT');

subplot(3,1,3);
stem(abs(res_builtin));
title('MATLAB fft');

function X = iterative_fft(x)
    N = length(x);
    if log2(N) ~= floor(log2(N))
        error('Input length must be a power of two.');
    end
    X = bitrevorder(x);
    stegstorlek = 1;
    while stegstorlek < N
        for start = 1 : 2 * stegstorlek : N
            for k = 0 : stegstorlek - 1
                twiddle = exp(-2j * pi * k / (2 * stegstorlek));
                u = X(start + k);
                t = twiddle * X(start + k + stegstorlek);
                X(start + k) = u + t;
                X(start + k + stegstorlek) = u - t;
            end
        end
        stegstorlek = stegstorlek * 2;
    end

end
