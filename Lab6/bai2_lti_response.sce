// ============================================================
// Lab 6 - Bai 2: Frequency Response of an LTI System
// y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)
// ============================================================
clc; clear;

function X = dtft(x, n, w)
    X = x * exp(-%i * n' * w);
endfunction

// 1. Dap ung xung: dua x(n) = delta(n) vao phuong trinh sai phan
//    h(n) = delta(n) - 0.1h(n-1) - 0.2h(n-2), dieu kien dau bang 0
L = 60;
d = [1, zeros(1, L - 1)];
hp = zeros(1, L + 2);                 // hp(k + 2) luu h(k - 1)
for k = 1:L
    hp(k + 2) = d(k) - 0.1*hp(k + 1) - 0.2*hp(k);
end
h = hp(3:$);
n = 0:(L - 1);

// Dang dong: h(n) = r^n sin((n+1)theta) / sin(theta), r = sqrt(0.2)
r = sqrt(0.2);
theta = acos(-0.05 / r);
h_cf = (r .^ n) .* sin((n + 1)*theta) / sin(theta);

mprintf("Cuc cua he: r = %.4f, theta = %.4f rad = %.4f*pi\n", r, theta, theta/%pi);
mprintf("10 mau dau cua h(n):\n");
disp(h(1:10));
mprintf("Sai so giua h(n) de quy va dang dong: %.2e\n", max(abs(h - h_cf)));

// 2. Bien doi Fourier cua h(n)
w = linspace(-%pi, %pi, 1001);
H_num = dtft(h, n, w);                                      // tu dinh nghia
H_cf = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w));        // dang dong
mprintf("Sai so giua DTFT{h(n)} va H(w) dang dong: %.2e\n", max(abs(H_num - H_cf)));

magH = abs(H_cf);
phH = atan(imag(H_cf), real(H_cf));
[Hmax, imax] = max(magH);
mprintf("|H(0)| = %.4f, |H(pi)| = %.4f\n", magH(501), magH(1001));
mprintf("|H(w)| lon nhat = %.4f tai w = +/-%.4f*pi\n", Hmax, abs(w(imax))/%pi);
mprintf("Pha nam trong [%.4f, %.4f] rad\n", min(phH), max(phH));

// 3. Ve dap ung xung, pho bien do va pho pha
nv = -2:15;
hv = zeros(1, length(nv));
hv(nv >= 0) = h(nv(nv >= 0) + 1);

figure();
subplot(3, 1, 1);
plot2d3(nv, hv, style=2);
xtitle("Dap ung xung h(n)", "n", "h(n)");
subplot(3, 1, 2);
plot(w/%pi, magH, "b-");
xtitle("Pho bien do |H(w)|", "w/pi", "|H(w)|");
subplot(3, 1, 3);
plot(w/%pi, phH, "r-");
xtitle("Pho pha arg H(w)", "w/pi", "Pha (rad)");
