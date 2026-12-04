function [V_ms, R_m, f_d, td] = Estimate_VandR_2obj(y, fs, c, fc)
N = length(y);
Y_s = fftshift(fft(y));
f = -fs/2 : fs/N : fs/2 - fs/N;

positive_f = find(f >= 0);
Y_pos = Y_s(positive_f);

[~, idx1] = max(abs(Y_s(positive_f)));
k0_1 = positive_f(idx1);

f_d(1) = f(k0_1) - fc;
phi_new1 = angle(Y_s(k0_1));
td(1) = -phi_new1 / (2 * pi * (f_d(1) + fc));

Y_pos(max(1,idx1-3) : min(end,idx1+3)) = 0;

[~, idx2] = max(abs(Y_pos));
k0_2 = positive_f(idx2);

f_d(2) = f(k0_2) - fc;
phi_new2 = angle(Y_s(k0_2));
td(2) = -phi_new2 / (2 * pi * (f_d(2) + fc));

R_m = td * c / 2;

beta = 0.3;
V_ms = f_d / beta;
end
