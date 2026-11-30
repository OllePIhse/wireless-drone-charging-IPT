set(0,'DefaultAxesFontName', 'Times')

L1_meas = 0.00113737;
L2_meas = 0.0000138779;

% Horisontal
offset = [0, 5, 10, 30, 60, 100];
M_meas_hor = [9.71146E-05, 9.63114E-05, 9.50182E-05, 9.05509E-05, 7.81897E-05, 5.79433E-05];
M_sim_hor = [8.391414995828523E-5, 8.38053459298838E-5, 8.348119963294266E-5, 8.017924391513598E-5, 7.036251963801952E-5, 5.391968376624874E-5];

diff_meas_sim_hor = ([M_meas_hor./M_sim_hor]-1).*100;

figure(1)
plot(offset, M_meas_hor, Marker='.', MarkerSize=20, LineStyle='-', Color='Red')
hold on
plot(offset, M_sim_hor, Marker='.', MarkerSize=20, LineStyle='-', Color='Black')
legend('Measured', 'Simulated')
title('Ömsesidig induktans vid horisontell felplacering')


%Diagonal

M_meas_diag = [9.75E-05, 9.71E-05, 9.59E-05, 9.11E-05, 7.89E-05, 5.46E-05];
M_sim_diag = [8.391414995828523E-5, 8.38050827321675E-5, 8.34803002941006E-5, 8.01524695382068E-5, 7.009140195009478E-5, 5.1590283768706374E-5];

diff_meas_sim_diag = ([M_meas_diag./M_sim_diag]-1).*100;


figure(2)
plot(offset, M_meas_diag, Marker='.', MarkerSize=20, LineStyle='-', Color='Red')
hold on
plot(offset, M_sim_diag, Marker='.', MarkerSize=20, LineStyle='-', Color='Black')
legend('Measured', 'Simulated')

%% Coupling factor

function k_list = coupling(vals)
    k_list = []; 
    for i = 1:size(vals, 1)
        k = vals(i, 3) / sqrt(vals(i, 1) * vals(i, 2)); 
        k_list = [k_list, k];
    end
end

New_perpendicular_values_432_36 = [0.0010722812990648974, 1.0725297531472382E-5, 8.391414995828523E-5; 0.0010722819025059806, 1.0725308289724534E-5, 8.38053459298838E-5; 0.0010722811595685665, 1.0725311405741056E-5, 8.348119963294266E-5; 0.0010722811973743213, 1.0725236623225413E-5, 8.017924391513598E-5; 0.001072281704905711, 1.0725014661733128E-5, 7.036251963801952E-5; 0.0010722837505238918, 1.0724538125634942E-5, 5.391968376624874E-5];

k_hor = M_meas_hor/sqrt(L1_meas*L2_meas);

figure(3)
plot(offset, k_hor, Marker='.', MarkerSize=20, LineStyle='-', Color='Red')
hold on
plot(offset, coupling(New_perpendicular_values_432_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Black')
legend('Measured', 'Simulated')

diff_meas_sim_k = ([coupling(New_perpendicular_values_432_36)./k_hor]-1).*100;

%%

figure(4)
plot(offset, diff_meas_sim_hor, Marker='.', MarkerSize=20, LineStyle='-', Color='Black')
hold on
plot(offset, diff_meas_sim_diag, Marker='.', MarkerSize=20, LineStyle='-', Color='Red')
hold on
plot(offset, diff_meas_sim_k, Marker='.', MarkerSize=20, LineStyle='-', Color='Green')
title('Mätvärde genom simulerat värde')
legend('Horisontellt', 'Diagonalt', 'K-factor horisontellt')
xlabel('Offset [mm]')
%ytickformat('%.1f%%')
%ysecondarylabel('%')
ylabel('Skillnad mellan mätt och simulerat värde [%]')

%% Frequency sweep

f = [80000 81000 82000 83000 84000 85000 85100 85200 85300 85400 85500 85600 85700 85800 85900 86000 86100 86180 86200 86210 86220 86230 86240 86250 86260 86270 86280 86290 86300 86400 86500 86600 86700 86800 86900 87000 88000 89000 90000];

z = [47.5254 39.0892 30.7762 22.6518 15.0187 10.8414 10.132 9.4411 8.76942 8.12027 7.49828 6.91118 6.36871 5.588604 5.47431 5.15307 4.93819 4.85399 4.84491 4.84138 4.8391 4.84203 4.855 4.84209 4.83681 4.897 4.9 4.8789 4.882 5.03193 5.297 5.63823 6.08344 6.56088 7.10957 7.69563 14.5736 21.9642 29.4183];

plot(f, z)

%% Transmitter frequency och impedans från graf

f_g = [80000 81000 82000 83000 84000 85000 85250 85500 85750 85813 85875 85938 86000 86063 86125 86188 86250 86500 87000 88000 89000 90000 92000];

z_g = [48.548 40.126 31.836 23.727 15.821 8.4988 6.9517 5.6924 4.9463 4.8702 4.8455 4.8705 4.9449 5.0678 5.2338 5.4403 5.6832 6.9248 10.093 17.347 24.851 32.331 47.225];

k_f_g = f_g./1000;
[min_zg, index] = min(z_g);
min_fg = k_f_g(index);

figure(1)
plot(k_f_g, z_g)
hold on 
plot(min_fg, min_zg, 'ro', 'MarkerSize', 4, 'MarkerFaceColor', 'r');
legend('Impedans','Resonansfrekvensen', 'Fontsize', 14)
ylabel('Impedans [\Omega]')
xlabel('Frekvens [kHz]')
title('Resonansfrekvens för sändarspolen')
grid on
ylim([0, 50])

% Reciever frequency och impedans från graf

fr_g = [80000 81000 82000 83000 84000 85000 85500 86000 86250 86500 86750 87000 87250 87500 87750 88000 89000 90000 91000 92000];

zr_g = [1.2136 1.0332 0.85674 0.68425 0.51874 0.36517 0.29749 0.24201 0.22163 0.20854 0.20341 0.20699 0.21894 0.23774 0.26195 0.29024 0.41034 0.57432 0.72865 0.88419];

k_fr_g = fr_g./1000;
[min_zrg, index_r] = min(zr_g);
min_frg = k_fr_g(index);

figure(2)
plot(k_fr_g, zr_g)
hold on 
plot(min_frg, min_zrg, 'ro', 'MarkerSize', 4, 'MarkerFaceColor', 'r');
legend('Impedans','Resonansfrekvensen', 'Fontsize', 14)
ylabel('Impedans [\Omega]')
xlabel('Frekvens [kHz]')
title('Resonansfrekvens för mottagarspolen')
grid on
ylim([0, 1.4])

% figure(3)
% plot(k_f_g, z_g)
% hold on
% plot(k_fr_g, zr_g.*25)