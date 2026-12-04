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

figure;
plot(t, y);
xlabel('Time (sec)');
ylabel('Amplitude');
