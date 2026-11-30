% Parameters
clear

DC_in = 207;                % Input DC voltage [V]
f_sw = 85e3;                % Switching frequency [Hz]
T_sw = 1/f_sw;              % Switching time [s]
p_w = 49;                   % Pulse width [%]
omega = 2*pi*f_sw;          % Angular frequency [rad/s]
P = 92.5;                   % Expected output power
V_load = 18.5;              % Expected voltage over battery

L1 = 628.7e-6;           % Primary side self inductance   [H]
R1 = 10;%0;%3.25;                  % Primary side inductor resistance [R]
L2 = 13e-6;           % Secondary side self inductance [H]
R2 = 0.150;%0;%81.2e-5;                  % Secondary side inductor resistance [R]
M = 7.01e-5;            % Mutual inductance [H]

C1 = 5.45e-9;        % Primary side resonance capacitor [F]
C2 = 249.7e-9;        % Secondary side resonance capacitor [F]
C_rec = 92.3e-6;             % Rectifier filter capacitor [F]
R_load = 3.6;      % Load resistance [Ohm]

R_fet = 0.045;              % 0.045 enligt linhua

R_on = 0.08;                % V_F/I_F = R_on
V_f = 0.4;
R_snub = 500;
C_snub = 250e-9;

k = M/(sqrt(L1*L2))

num_in = (((DC_in)^2)*((R_load*0.81)+R2));
den_in = ((omega.*M).^2)+(R1*((R_load*0.81)+R2));
P_in = num_in./den_in;

num_out = ((omega.*M).^2)*(R_load*0.81)*((DC_in).^2);
den_out = (((omega.*M).^2)+(R1*((R_load*0.81)+R2))).^2;
P_out = num_out./den_out;

verkningsgrad = P_out/P_in


% Simulera

t_sim = 0.004;

mdl = 'Model.slx';
in = Simulink.SimulationInput(mdl);
out = sim(in);

%%
DC_in = linspace(0,300);
num_out = ((omega*M).^2).*(R_load*0.81).*((DC_in./sqrt(2)).^2);
den_out = (((omega*M).^2)+(R1*((R_load*0.81)+R2))).^2;
P_out = num_out./den_out;
plot(DC_in,P_out)
%% Plotting

PrimaryVoltageTime = out.PostInverterVoltage.Time;
PrimaryVoltageData = out.PostInverterVoltage.Data;
PrimaryCurrentTime = out.PrimaryCurrent.Time;
PrimaryCurrentData = out.PrimaryCurrent.Data;

figure(1)
yyaxis left
plot(PrimaryVoltageTime(79000:79950)*1e6-3750,PrimaryVoltageData(79000:79950)), axis([-22 22 -300 300])
xlabel('Tid [\mus]'), ylabel('U_{primär} [V]'), fontsize(14,'points')

yyaxis right
plot(PrimaryCurrentTime(79000:79950)*1e6-3750,PrimaryCurrentData(79000:79950)), axis([-22 22 -2 2])
ylabel('I_{primär} [A]'), fontsize(14,'points')

SecondaryVoltageTime = out.PreRectifierVoltage.Time;
SecondaryVoltageData = out.PreRectifierVoltage.Data;
SecondaryCurrentTime = out.SecondaryCurrent.Time;
SecondaryCurrentData = out.SecondaryCurrent.Data;

figure(2)
yyaxis left
plot(SecondaryVoltageTime(79000:79950)*1e6-3750,SecondaryVoltageData(79000:79950)), axis([-22 22 -40 40])
xlabel('Tid [\mus]'), ylabel('U_{sekundär} [V]'), fontsize(14,'points')

yyaxis right
plot(SecondaryCurrentTime(79000:79950)*1e6-3750,SecondaryCurrentData(79000:79950)), axis([-22 22 -20 20])
ylabel('I_{sekundär} [A]'), fontsize(14,'points')

LoadVoltageTime = out.LoadVoltage.Time;
LoadVoltageData = out.LoadVoltage.Data;
LoadCurrentTime = out.LoadCurrent.Time;
LoadCurrentData = out.LoadCurrent.Data;

figure(3)
yyaxis left
plot(LoadVoltageTime(79000:79950)*1e6-3750,LoadVoltageData(79000:79950)), axis([-22 22 16.5 16.58])
xlabel('Tid [\mus]'), ylabel('U_{last} [V]'), fontsize(14,'points')

yyaxis right
plot(LoadCurrentTime(79000:79950)*1e6-3750,LoadCurrentData(79000:79950)), axis([-11 11 4.58 4.62])
ylabel('I_{last} [A]'), fontsize(14,'points')

% figure(4)
% plot(out.LoadPower)
% 
% figure(2)
% plot(out.PrimaryVoltage)
% plot(out.PrimaryCurrent)
% plot(out.SecondaryVoltage)
% plot(out.SecondaryCurrent)
% 
% figure(3)
% subplot(2,1,1); plot(out.PostInverterVoltage)
% subplot(2,1,2); plot(out.PreRectifierVoltage)
% 
% figure(4)
% plot(out.LoadPower)

%%
M = linspace(0,0.2e-3);
num = ((omega.*M).^2).*R.*((DC_in/sqrt(2))^2);
den = (((omega.*M).^2)+(R1*(R+R2))).^2;
P_out = num./den;
plot(M,P_out,color='black'), xlabel('M [H]'), ylabel('Pout [W]'), hold on

%%
a = [10 100 150 200 250 300 500 1000]
b = [2.855 1.16 1.1 1.07 1.052 1.04 1.015 1.0033]
plot(a,b), xlabel('DC in'), ylabel('ratio between power outputs')

%%
a = [100 150 200 250 300]
b = [6.73 10.21 13.7 17.17 20.58]

coeffs = polyfit(a,b,1)
fit = polyval(coeffs,a)

scatter(a,b), hold on
plot(a,fit)

(18.5-coeffs(2))/coeffs(1)

%%
clear
L1 = 628.6e-6;
C1 = 5.45e-9;
L2 = 13.0e-6;
C2 = 249.7e-9;
f1 = 1/sqrt(L1*C1)/2/pi
f2 = 1/sqrt(L2*C2)/2/pi

88336/86750

%% 
r = 207e-3
l = 203e-6
c = 1/((2*pi*85e3)^2)/l
q = 1/r*sqrt(l/c)