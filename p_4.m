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

y_free_noise = alpha * cos(2*pi*(fc+fd)*(t - td));

Threshold_V = 0.05 * V_ms;
Threshold_R = 0.05 * R;

variance_V = 0;
variance_R = 0;

while true
    variance_V = variance_V + 0.001;
    noise = sqrt(variance_V) * randn(size(y_free_noise));
    y = y_free_noise + noise;

    [V_est, ~, ~, ~] = Estimate_VandR(y, fs, c, fc);

    if abs(V_est - V_ms) > Threshold_V
        fprintf("Critical Variance for V = %.4f\n", variance_V);
        break
    end

    if variance_V > 50
        fprintf("error\n");
        break
    end
end

while true
    variance_R = variance_R + 0.001;
    noise = sqrt(variance_R) * randn(size(y_free_noise));
    y = y_free_noise + noise;

    [~, R_est, ~, ~] = Estimate_VandR(y, fs, c, fc);

    if abs(R_est - R) > Threshold_R
        fprintf("Critical Variance for R = %.4f\n", variance_R);
        break
    end

    if variance_R > 50
        fprintf("error\n");
        break
    end
end
