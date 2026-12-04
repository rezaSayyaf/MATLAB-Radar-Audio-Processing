fc = 5;
fs = 100;
t_start = 0;
t_end = 1;
c = physconst('LightSpeed');
beta = 0.3;

R1 = 250000;
V1_kmh = 180;
alpha1 = 0.5;
V1_ms = V1_kmh / 3.6;
fd1 = beta * V1_ms;
td1 = 2 * R1 / c;

R2 = 200000;
V2_kmh = 216;
alpha2 = 0.6;
V2_ms = V2_kmh / 3.6;
fd2 = beta * V2_ms;
td2 = 2 * R2 / c;

ts = 1 / fs;
t = t_start : ts : t_end - ts;

y = alpha1 * cos(2 * pi * (fc + fd1) * (t - td1)) + alpha2 * cos(2 * pi * (fc + fd2) * (t - td2));

[Est_V, Est_R, Est_fd, Est_td] = Estimate_VandR_2obj(y, fs, c, fc);

fprintf('Object 1:\n');
fprintf('V real = %f m/s , V estimated = %f m/s\n', V1_ms, Est_V(1))
fprintf('R real = %f m , R estimated = %f m\n', R1, Est_R(1))
fprintf('fd real = %f Hz , fd estimated = %f Hz\n', fd1, Est_fd(1))
fprintf('td real = %e s , td estimated = %e s\n\n', td1, Est_td(1))

fprintf('Object 2:\n');
fprintf('V real = %f m/s , V estimated = %f m/s\n', V2_ms, Est_V(2))
fprintf('R real = %f m , R estimated = %f m\n', R2, Est_R(2))
fprintf('fd real = %f Hz , fd estimated = %f Hz\n', fd2, Est_fd(2))
fprintf('td real = %e s , td estimated = %e s\n', td2, Est_td(2))
