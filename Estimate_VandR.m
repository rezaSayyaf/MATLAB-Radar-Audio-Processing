function [V_ms, R_m, f_d , td] = Estimate_VandR(y, fs, c, fc)
N = length(y);

Y_s = fftshift(fft(y));
f = -fs/2 : fs / N : fs/2 - fs / N;

positive_f = find(f >= 0);
[~, k] = max(abs(Y_s(positive_f)));
k0 = positive_f(k);

f_d = f(k0)-fc;
phi_new = angle(Y_s(k0));

td = -phi_new / (2 * pi * (f_d + fc));
R_m = (td * c / 2) ;

beta = 0.3;
V_ms = (f_d / beta);


end
