x = [3, 6, 9, 12, 7, 12, 9, 6];
res_rec = recursive_fft(x);
res_builtin = fft(x);

disp('Real part:');
disp(real(res_rec));
disp('Imaginary part:');
disp(imag(res_rec));

subplot(3,1,1);
stem(x);
title('Original Signal x');

subplot(3,1,2);
stem(abs(res_rec));
title('Recursive FFT (Magnitude)');

subplot(3,1,3);
stem(abs(res_builtin));
title('MATLAB fft() (Magnitude)');
