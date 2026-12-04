fs = 8000;
T = 0.5;
T_half = 0.25;
tau = 0.025;

fD = 587.33;
fE = 659.25;
fFsharp = 739.99;
fG = 783.99;

t_half = 0:1/fs:T_half-1/fs;
t_full = 0:1/fs:T-1/fs;
t_silence = 0:1/fs:tau-1/fs;

silence = zeros(size(t_silence));

D_half = [sin(2*pi*fD*t_half), silence];
E_half = [sin(2*pi*fE*t_half), silence];
Fsharp_half = [sin(2*pi*fFsharp*t_half), silence];
G_half = [sin(2*pi*fG*t_half), silence];

D_full = [sin(2*pi*fD*t_full), silence];
E_full = [sin(2*pi*fE*t_full), silence];
Fsharp_full = [sin(2*pi*fFsharp*t_full), silence];
G_full = [sin(2*pi*fG*t_full), silence];

full_signal = [ ...
    D_half, D_half, G_full, Fsharp_full, D_full, ...
    D_half, E_half, E_half, D_half, Fsharp_half, D_half, E_full, ...
    D_full, E_full, Fsharp_full, E_full, ...
    D_half, E_half, E_half, D_half, Fsharp_half, D_half, E_full, ...
    D_full, E_half, D_half, Fsharp_full, E_full, ...
    D_full, E_half, D_half, Fsharp_full, E_full, ...
    D_half, D_half, E_full, Fsharp_half, E_half, Fsharp_full, ...
    Fsharp_half, E_half, Fsharp_full, Fsharp_full, D_full ...
];

sound(full_signal, fs);
