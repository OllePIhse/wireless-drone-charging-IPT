%% Analytic calculation of inductions

%% self induction
clc
% Parameters

% Number of turns
N_1 = 10;
N_2 = 10;

% Radius
R_1 = 0.12;
R_2 = 0.12;

% Wire dimensions
a_1 = 0.001;
a_2 = a_1;

% Permeability
my_0 = pi*4e-7;
my_r = 1;

% Distance between coils
d = 0.02;

% Conductivity
sigma_c = 5.998e7;

% Frequency
f = 85000;

% Omega
omega = 2*pi*f;

%% Comsol värden
% Cirkulära
% M = 1.9621e-6;
% L1 = 4.2543e-6;
% L2 = 4.2759e-6;

% Fyrkantig
M = 1.8160E-5;
L1 = 2.4105E-5;
L2 = 2.4100E-5;

k_comsol = M / sqrt(L1 * L2)

%% Self inductance

% Method 1 - neglecting wire thickness

L_11 = N_1 * my_0 * my_r * pi * R_1 / (2)

L_21 = N_2 * my_0 * my_r * pi * R_2 / (2)

% Method 2 - Neumann correction and Biot-Savarts

L_12 = my_0 * my_r * R_1 * (log(8*R_1/a_1)-2)

L_22 = my_0 * my_r * R_2 * (log(8*R_2/a_2)-2)

% Method 3 - Circular loop self inductance
y = 1/(1+a_1*sqrt(1/8*my_0 * my_r * sigma_c * 2*pi*f));

L_13 = my_0 * my_r * R_1 * (log(8*R_1/a_1) - 2 + 0.25*y)

L = my_0 * N_1 * R_1

%% Mutual inductance

% Method 1 - Approximating Neumann formula - widely spaced coils

M_1 = my_0 * my_r * pi * R_1^2 * R_2^2 / (2 * d^3)

% Method 2 - Neumann formula

syms theta;

integrand = sqrt(R_1^2 + R_2^2 + d^2 - 2*R_1*R_2*cos(theta));
integral_result = vpa(int(1./integrand, theta, 0, 2*pi));

M_2 = (my_0 * my_r * N_1 * N_2 * R_1 * R_2 / (2 * pi)) * integral_result

%M_2 = M_2*10e7


%% Coupling factor

k_1 = M_1 / sqrt(L_11 * L_21)

k_2 = M_2 / sqrt(L_12 * L_22)

%% Skin depth

delta = sqrt(2/(omega*my_r*my_0*sigma_c))


%% Rektangulär ledare???

mu = pi*4E-7;
l = 1;
b = 0.005;

L = mu/(2*pi)*(b-1/b*sqrt(((8*l)/b)^2+1)+8*l*(-0.467+log(((8*l)/b)^2)+1))

