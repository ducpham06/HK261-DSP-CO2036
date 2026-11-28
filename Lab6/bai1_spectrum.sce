// ============================================================
// Lab 6 - Bai 1: Amplitude & Phase Spectrum (DTFT)
// x1(n) = 0.1^n u(n)
// x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// ============================================================
clc; clear;

// DTFT theo dinh nghia, tinh bang phep nhan vector - ma tran:
// X(w) = sum_n x(n) e^{-jwn}
function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

// Luoi 1001 diem tan so tren [-pi, pi]
w = linspace(-%pi, %pi, 1001);

// 1. Tin hieu x1(n) = 0.1^n u(n), cat ngan 30 mau (0.1^30 = 1e-30)
n1 = 0:29;
x1 = 0.1 .^ n1;
X1 = dtft(x1, n1, w);
X1_cf = 1 ./ (1 - 0.1*exp(-%i*w));          // dang dong
mag1 = abs(X1);
ph1 = atan(imag(X1), real(X1));
[ph1_max, ip] = max(abs(ph1));

mprintf("x1(n) = 0.1^n u(n):\n");
mprintf("  Sai so DTFT so voi dang dong: %.2e\n", max(abs(X1 - X1_cf)));
mprintf("  |X1(0)| = %.4f, |X1(pi)| = %.4f\n", mag1(501), mag1(1001));
mprintf("  |pha| lon nhat = %.4f rad tai w = +/-%.4f*pi\n", ph1_max, abs(w(ip))/%pi);

// 2. Tin hieu x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
n2 = 0:3;
x2 = [1, 1, 1, 1];
X2 = dtft(x2, n2, w);
X2_cf = exp(-1.5*%i*w) .* sin(2*w) ./ sin(w/2);   // dang dong (w != 0)
mag2 = abs(X2);
ph2 = atan(imag(X2), real(X2));
nz = find(w <> 0);

mprintf("x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3):\n");
mprintf("  Sai so DTFT so voi dang dong: %.2e\n", max(abs(X2(nz) - X2_cf(nz))));
mprintf("  |X2(0)| = %.4f\n", mag2(501));
mprintf("  |X2(pi/2)| = %.2e, |X2(pi)| = %.2e\n", mag2(751), mag2(1001));

// 3. Ve tin hieu, pho bien do va pho pha
nv = -3:12;
x1v = zeros(1, length(nv));
x1v(nv >= 0) = 0.1 .^ nv(nv >= 0);
x2v = zeros(1, length(nv));
x2v((nv >= 0) & (nv <= 3)) = 1;

figure();
subplot(3, 1, 1);
plot2d3(nv, x1v, style=2);
xtitle("Tin hieu x1(n) = 0.1^n u(n)", "n", "x1(n)");
subplot(3, 1, 2);
plot(w/%pi, mag1, "b-");
xtitle("Pho bien do |X1(w)|", "w/pi", "|X1(w)|");
subplot(3, 1, 3);
plot(w/%pi, ph1, "r-");
xtitle("Pho pha arg X1(w)", "w/pi", "Pha (rad)");

figure();
subplot(3, 1, 1);
plot2d3(nv, x2v, style=2);
xtitle("Tin hieu x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)", "n", "x2(n)");
subplot(3, 1, 2);
plot(w/%pi, mag2, "b-");
xtitle("Pho bien do |X2(w)|", "w/pi", "|X2(w)|");
subplot(3, 1, 3);
plot(w/%pi, ph2, "r-");
xtitle("Pho pha arg X2(w)", "w/pi", "Pha (rad)");
