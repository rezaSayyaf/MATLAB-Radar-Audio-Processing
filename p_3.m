fc = 5;
fs = 100;
t_start = 0;
t_end = 1;
R = 250000;
V_kmh = 180;
beta = 0.3;
alpha = 0.5;
c = physconst('LightSpeed');

V_ms = V_kmh / 3.6;
fd = beta * V_ms;
rho = 2 / c;
td = rho * R;

ts = 1 / fs;
t = t_start : ts : t_end - ts;

y = alpha * cos(2 * pi * (fc + fd) * (t - td));
[Estimate_V, Estimate_R, Estimate_f_d , Estimate_td] = Estimate_VandR(y, fs, c, fc) ;

fprintf('V real = %f m/s , V estimated = %f m/s\n', V_ms, Estimate_V)
fprintf('R real = %f m , R estimated = %f m\n', R, Estimate_R)
fprintf('fd real = %f Hz , fd estimated = %f Hz\n', fd, Estimate_f_d)
fprintf('td real = %e s , td estimated = %e s\n', td, Estimate_td)
