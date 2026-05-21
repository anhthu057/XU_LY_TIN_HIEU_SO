function y = circular_convolution_direct(g, h)
    N = length(g);
    y = zeros(1, N);
    for n = 0 : N-1
        s = 0;
        for m = 0 : N-1
            idx = pmodulo(n - m, N) + 1;
            s = s + g(m + 1) * h(idx);
        end
        y(n + 1) = s;
    end
endfunction

function y = circular_convolution_fft(g, h)
    G = fft(g, -1);
    H = fft(h, -1);
    Y = G .* H;
    y = real(fft(Y, 1));
endfunction

// ============================================================
// VI DU 1
// ============================================================
g1 = [1, 2, 1, -1];
h1 = [0, 1/3, -1/3, 1/3];

y_fft1    = circular_convolution_fft(g1, h1);
y_direct1 = circular_convolution_direct(g1, h1);

disp("============================================================");
disp("VI DU 1");
disp("============================================================");
disp("Tin hieu vao g1     = "); disp(g1);
disp("Tin hieu vao h1     = "); disp(h1);
disp("------------------------------------------------------------");
disp("Ket qua FFT         = "); disp(y_fft1);
disp("Ket qua truc tiep   = "); disp(y_direct1);
disp("Sai so toi da       = "); disp(max(abs(y_fft1 - y_direct1)));

// ============================================================
// VI DU 2
// ============================================================
g2 = [1, 2, 3, 4];
h2 = [1, 0, 1, 0];

y_fft2    = circular_convolution_fft(g2, h2);
y_direct2 = circular_convolution_direct(g2, h2);

disp("============================================================");
disp("VI DU 2");
disp("============================================================");
disp("Tin hieu vao g2     = "); disp(g2);
disp("Tin hieu vao h2     = "); disp(h2);
disp("------------------------------------------------------------");
disp("Ket qua FFT         = "); disp(y_fft2);
disp("Ket qua truc tiep   = "); disp(y_direct2);
disp("Sai so toi da       = "); disp(max(abs(y_fft2 - y_direct2)));
disp("============================================================");
