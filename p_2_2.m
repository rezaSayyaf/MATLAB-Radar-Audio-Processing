fs = 8000;
T = 0.5;
T_half = 0.25;
tau = 0.025;


C = 523.25;
D = 587.33;
E = 659.25;
F = 698.46;
F_sharp = 739.99;
G = 783.99;
A = 880;
B = 987.77;

t_half = 0:1/fs:T_half-1/fs;
t_full = 0:1/fs:T-1/fs;
t_silence = 0:1/fs:tau-1/fs;

silence = zeros(size(t_silence));


D_half = [sin(2*pi*D*t_half), silence];
E_full = [sin(2*pi*E*t_full), silence];
D_full = [sin(2*pi*D*t_full), silence];
G_full = [sin(2*pi*G*t_full), silence];
Fsharp_full = [sin(2*pi*F_sharp*t_full), silence];
A_full = [sin(2*pi*A*t_full), silence];
B_full = [sin(2*pi*B*t_full), silence];
C_half = [sin(2*pi*C*t_half), silence];


full_signal = [ ...
    D_half, D_half, E_full, D_full, G_full, Fsharp_full, ...
    D_half, D_half, E_full, D_full, A_full, G_full, ...
    D_half, D_half, D_full, B_full, G_full, Fsharp_full, E_full, ...
    C_half, C_half, B_full, G_full, A_full, G_full ...
];

audiowrite('mysong.wav', full_signal, fs);
sound(full_signal, fs);
