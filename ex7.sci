function y = linear_convolution_fft(x, g)
    Lx = length(x);
    Lg = length(g);
    L  = Lx + Lg - 1;

    X = fft([x, zeros(1, L - Lx)], -1);
    G = fft([g, zeros(1, L - Lg)], -1);

    Y = X .* G;
    y = real(fft(Y, 1));
endfunction

// ============================================================
// VI DU 1
// ============================================================
x1 = [1, 2, 3];
g1 = [4, 5];

y_fft1  = linear_convolution_fft(x1, g1);
y_conv1 = conv(x1, g1);

disp("============================================================");
disp("VI DU 1");
disp("============================================================");
disp("Tin hieu vao x1     = "); disp(x1);
disp("Tin hieu vao g1     = "); disp(g1);
disp("------------------------------------------------------------");
disp("Ket qua FFT         = "); disp(y_fft1);
disp("Ket qua conv        = "); disp(y_conv1);
disp("Sai so toi da       = "); disp(max(abs(y_fft1 - y_conv1)));

// ============================================================
// VI DU 2
// ============================================================
x2 = [1, 2, 3, 4, 5];
g2 = [4, 5, 6];

y_fft2  = linear_convolution_fft(x2, g2);
y_conv2 = conv(x2, g2);

disp("============================================================");
disp("VI DU 2");
disp("============================================================");
disp("Tin hieu vao x2     = "); disp(x2);
disp("Tin hieu vao g2     = "); disp(g2);
disp("------------------------------------------------------------");
disp("Ket qua FFT         = "); disp(y_fft2);
disp("Ket qua conv        = "); disp(y_conv2);
disp("Sai so toi da       = "); disp(max(abs(y_fft2 - y_conv2)));
disp("============================================================");
