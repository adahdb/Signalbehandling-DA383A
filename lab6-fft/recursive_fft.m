function X = recursive_fft(x)

    N = length(x);
    if N <= 1
        X = x;
        return;
    end
    even_part = recursive_fft(x(1:2:end));
    odd_part = recursive_fft(x(2:2:end));
    twiddle = exp(-2j * pi * (0:N/2-1) / N);
    X = [even_part + twiddle .* odd_part, even_part - twiddle .* odd_part];
end
