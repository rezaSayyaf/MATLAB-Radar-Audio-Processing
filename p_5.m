fc = 5;
fs = 100;
t_start = 0;
t_end = 1;
ts = 1 / fs;
t = t_start : ts : t_end - ts;

R1 = 250000;
V1_kmh = 180;
alpha1 = 0.5;

R2 = 200000;
V2_kmh = 216;
alpha2 = 0.6;

c = physconst('LightSpeed');

V1_ms = V1_kmh / 3.6;
V2_ms = V2_kmh / 3.6;

beta = 0.3;
fd1 = beta * V1_ms;
fd2 = beta * V2_ms;

rho = 2 / c;
td1 = rho * R1;
td2 = rho * R2;


y = alpha1 * cos(2 * pi * (fc + fd1) * (t - td1)) + alpha2 * cos(2 * pi * (fc + fd2) * (t - td2));

figure;
plot(t, y);
xlabel('Time (sec)');
ylabel('Amplitude');
title('Received signal from two objects');
