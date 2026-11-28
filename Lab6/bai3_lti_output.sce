// ============================================================
// Lab 6 - Bai 3: System Output via Fourier Transform
// h(n) = delta(n) + delta(n-1),  x(n) = 0.5^n u(n)
// ============================================================
clc; clear;

function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

w = linspace(-%pi, %pi, 1001);
E = exp(-%i*w);

// 1. Pho cua x(n), h(n) va y(n): Y(w) = H(w)X(w)
X = 1 ./ (1 - 0.5*E);
H = 1 + E;
Y = H .* X;

// 2. Ngo ra tu bien doi Fourier nguoc:
//    Y(w) = -2 + 3/(1 - 0.5e^{-jw})  =>  y(n) = 3(0.5)^n u(n) - 2 delta(n)
L = 60;
n = 0:(L - 1);
y_ft = 3*(0.5 .^ n);
y_ft(1) = y_ft(1) - 2;

// 3. Kiem tra bang tich chap trong mien thoi gian: y(n) = x(n) + x(n-1)
x = 0.5 .^ n;
y_conv = x + [0, x(1:$-1)];

mprintf("y(n), n = 0..7 (bien doi Fourier nguoc):\n");
disp(y_ft(1:8));
mprintf("y(n), n = 0..7 (tich chap x(n)*h(n)):\n");
disp(y_conv(1:8));
mprintf("Sai so giua hai cach tinh y(n): %.2e\n", max(abs(y_ft - y_conv)));
mprintf("Sai so giua DTFT{y(n)} va H(w)X(w): %.2e\n", max(abs(dtft(y_ft, n, w) - Y)));
mprintf("|X(0)| = %.4f, |H(0)| = %.4f, |Y(0)| = %.4f\n", ...
        abs(X(501)), abs(H(501)), abs(Y(501)));
mprintf("|X(pi)| = %.4f, |H(pi)| = %.2e, |Y(pi)| = %.2e\n", ...
        abs(X(1001)), abs(H(1001)), abs(Y(1001)));

// 4. Ve pho bien do va pho pha cua X(w), H(w), Y(w)
figure();
subplot(3, 2, 1);
plot(w/%pi, abs(X), "b-");
xtitle("Pho bien do |X(w)|", "w/pi", "|X(w)|");
subplot(3, 2, 2);
plot(w/%pi, atan(imag(X), real(X)), "r-");
xtitle("Pho pha arg X(w)", "w/pi", "Pha (rad)");
subplot(3, 2, 3);
plot(w/%pi, abs(H), "b-");
xtitle("Pho bien do |H(w)|", "w/pi", "|H(w)|");
subplot(3, 2, 4);
plot(w/%pi, atan(imag(H), real(H)), "r-");
xtitle("Pho pha arg H(w)", "w/pi", "Pha (rad)");
subplot(3, 2, 5);
plot(w/%pi, abs(Y), "b-");
xtitle("Pho bien do |Y(w)|", "w/pi", "|Y(w)|");
subplot(3, 2, 6);
plot(w/%pi, atan(imag(Y), real(Y)), "r-");
xtitle("Pho pha arg Y(w)", "w/pi", "Pha (rad)");
