lengths = 2.^(4:12);
iterations = 10;
r_times = zeros(length(lengths), 1);
i_times = zeros(length(lengths), 1);
d_times = zeros(length(lengths), 1);
m_times = zeros(length(lengths), 1);

for i = 1:length(lengths)
    N = lengths(i);
    x = rand(1, N);

    tic; for k = 1:iterations; recursive_fft(x); end; r_times(i) = toc/iterations;
    tic; for k = 1:iterations; iterative_fft(x); end; i_times(i) = toc/iterations;
    tic; for k = 1:iterations; dft_custom(x); end; d_times(i) = toc/iterations;
    tic; for k = 1:iterations; fft(x); end; m_times(i) = toc/iterations;
end

T = array2table([lengths', r_times, i_times, d_times, m_times], ...
    'VariableNames', {'Length', 'Recursive_FFT', 'Iterative_FFT', 'DFT', 'MATLAB_fft'});

disp(T);

function X = recursive_fft(x)
    N = length(x);
    if N <= 1
        X = x;
        return;
    end
    even = recursive_fft(x(1:2:end));
    odd = recursive_fft(x(2:2:end));
    twiddle = exp(-2j * pi * (0:N/2-1) / N);
    X = [even + twiddle .* odd, even - twiddle .* odd];

end

function X = iterative_fft(x)
    N = length(x);
    X = bitrevorder(x);
    steg = 1;
    while steg < N
        for start = 1 : 2*steg : N
            for k = 0 : steg-1
                tw = exp(-2j * pi * k / (2*steg));
                u = X(start + k);
                t = tw * X(start + k + steg);
                X(start + k) = u + t;
                X(start + k + steg) = u - t;
            end
        end
        steg = steg * 2;
    end

end

function X = dft_custom(x)
    N = length(x);
    n = 0:N-1;
    k = n';
    W = exp(-2j * pi * k * n / N);
    X = (W * x.').';

end
