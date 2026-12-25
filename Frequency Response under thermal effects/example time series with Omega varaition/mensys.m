function A = mensys(t,Z)

% ============================================================
% Mathieu-Duffing oscillator model
% ============================================================
%
% This function defines the first-order form of the
% driven Mathieu-Duffing oscillator used in the
% frequency-response analysis.
%
% Global parameters:
%   T_0   - temperature increment / base thermal parameter
%   Omega - excitation angular frequency [rad/s]
%
% State variables:
%   Z(1) = x       displacement
%   Z(2) = dx/dt   velocity
%
% ============================================================

global T_0 Omega


%% State variables

x = Z(1);
y = Z(2);


%% Model parameters

F_0   = 0.98;
rho   = 2e-4;
E     = 1e11;
d     = 0.18e-3;

beta  = 0.1;
alpha = 17e-6;

f_n   = 0.1;
phi   = pi/48;

L = 1;
n = 1;


%% Wavenumber

kn  = n*pi/L;
kn2 = kn^2;
kn4 = kn^4;


%% Derived parameters

% Cross-sectional area [m^2]
S = (pi*d^2)/4;

% Axial rigidity [N]
lambda = E*S;

% Stationary tension after thermal reduction [N]
Fst = F_0 - lambda*alpha*T_0;

% Longitudinal wave speed
cl = sqrt(lambda/rho);

% Average transverse wave-speed contribution
Ctu = sqrt(Fst/rho);


%% Temperature-dependent parametric excitation

delta = 0.1*T_0;


%% Mathieu-Duffing oscillator

A = [ ...
    y, ...
    -2*beta*y ...
    - kn2 * ( ...
    (Ctu^2 - lambda*alpha*delta/(2*rho)) ...
    - (lambda*alpha*delta/(2*rho)) ...
    * cos(2*Omega*t - 2*phi) ...
    ) * x ...
    - (cl^2/4)*kn4*x.^3 ...
    + f_n*cos(Omega*t) ...
    ];

end