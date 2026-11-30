%%  Set font
set(0,'DefaultAxesFontName','Times')

%% Calculate k
function k_list = coupling(vals)
    k_list = []; 
    for i = 1:size(vals, 1)
        k = vals(i, 3) / sqrt(vals(i, 1) * vals(i, 2)); 
        k_list = [k_list, k];
    end
end

%% Air gap
air_gap = [4, 10, 30, 50, 100];
air_gap_values_432_36  = [0.0010722799266819304, 1.0725294174558278e-5, 9.048436146141559e-5; 
                0.0010722812990648974, 1.0725297531472382e-5, 8.391414995828523e-5; 
                0.001072285168787846, 1.0725186480566274e-5, 6.613836780038562e-5; 
                0.0010722872187753395, 1.0725080570894821e-5, 5.2996317531486326e-5; 
                0.0010722860769986858, 1.0724286484517256e-5, 3.2103674822131945e-5];

New_air_gap_values_36_36 = [0.001072426701903393, 1.0724252094242551E-5, 9.515901060929356E-5; 
                            0.0010725204853801508, 1.0725238481576978E-5, 8.681925513723765E-5; 
                            0.001072521379650419, 1.0725168624411014E-5, 6.568476576479498E-5;
                            0.0010725219316017095, 1.072502365803648E-5, 5.1149375652825484E-5; 
                            0.0010725180792301402, 1.0724257203905956E-5, 2.956701649312289E-5];

New_air_gap_values_36_36_small = [0.0022419906269732816, 2.2420436914461664E-5, 1.7856226957043951E-4; 
                                0.0022418559802488474, 2.241871703243373E-5, 1.5388559272092568E-4; 
                                0.002241725375562561, 2.241736398900513E-5, 1.0641167716560978E-4; 
                                0.00224167905099315, 2.24157125820509E-5, 8.067363339015576E-5; 
                                0.002241683683349759, 2.2414714717254854E-5, 4.699701825830137E-5];

New_air_gap_values_432_36_small = [0.0018973467484833606, 2.2419850090682346E-5, 1.5095057842650869E-4; 
                                    0.0018973473292000053, 2.242010048657928E-5, 1.3737809316392385E-4; 
                                    0.0018973571373216238, 2.2417213462384984E-5, 1.0450253440865697E-4; 
                                    0.0018973578500553609, 2.2416298660567323E-5, 8.261426489878286E-5; 
                                    0.0018973514250700966, 2.241485469971124E-5, 5.0365479747847124E-5];

New_air_gap_values_432_36_mixed = [0.0010722778013899387, 2.241881431236909E-5, 1.1457715265236338E-4; 
                                0.001072278528832409, 2.241939913768345E-5, 1.0623156109116744E-4; 
                                0.001072282085580381, 2.2417466284268547E-5, 8.354279483143252E-5; 
                                0.0010722860934629318, 2.2416612778515894E-5, 6.691354563430391E-5; 
                                0.0010722853276065735, 2.2415112046755783E-5, 4.088849764196936E-5];

figure(1)
plot(air_gap, coupling(air_gap_values_432_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Black'), hold on
plot(air_gap, coupling(New_air_gap_values_36_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Red'), hold on
plot(air_gap, coupling(New_air_gap_values_432_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Green'), hold on
plot(air_gap, coupling(New_air_gap_values_36_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Blue'), hold on
plot(air_gap, coupling(New_air_gap_values_432_36_mixed), Marker='.', MarkerSize=20, LineStyle='-', Color='Magenta'), hold on
grid on, xlabel('Luftgap [mm]'), ylabel('Kopplingsfaktor [-]'), axis([0 100 0 1])
legend('A : 43.2/36','B : 36/36','C : 43.2/36','D : 36/36','E : 43.2/36'), fontsize(14,'points')



%% Perpendicular horizontal misalignment
perpendicular = [0, 5, 10, 30, 60, 100];
perpendicular_values_432_36 = [0.0010722812990648974, 1.0725297531472382e-5, 8.391414995828523e-5; 
    0.0010722819025059806, 1.0725308289724534e-5, 8.38053459298838e-5; 
    0.0010722811595685665, 1.0725311405741056e-5, 8.348119963294266e-5; 
    0.0010722811973743213, 1.0725236623225413e-5, 8.017924391513598e-5; 
    0.001072281704905711, 1.0725014661733128e-5, 7.036251963801952e-5; 
    0.0010722837505238918, 1.0724538125634942e-5, 5.391968376624874e-5];

New_perpendicular_values_36_36 = [0.0010725949371060363, 1.0726037315653163E-5, 8.682244817130129E-5; 
                                0.0010725957691992785, 1.0726012789731634E-5, 8.663848266278671E-5; 
                                0.001072595600266449, 1.0725985537334667E-5, 8.609719864255653E-5; 
                                0.0010725950509159938, 1.0725882711951549E-5, 8.097058105025646E-5; 
                                0.0010725939700074638, 1.0725696786157638E-5, 6.804575549513912E-5; 
                                0.0010725941141790222, 1.0725255586683465E-5, 5.0204482166686795E-5];

New_perpendicular_values_36_36_small = [0.002242809781345212, 2.242826401463207E-5, 1.538924207868943E-4; 
                                        0.0022418163376108744, 2.2418065178851463E-5, 1.5282867863192578E-4; 
                                        0.0022417492343079276, 2.2418433053065363E-5, 1.498792093766851E-4; 
                                        0.0022418808434768495, 2.2418213991833765E-5, 1.3071660448526662E-4; 
                                        0.0022417990187563793, 2.2417449430109165E-5, 1.0743206754240663E-4; 
                                        0.0022417824901004514, 2.241621376568333E-5, 8.551754854505977E-5];

New_perpendicular_values_432_36_small = [0.0018973473292000053, 2.242010048657928E-5, 1.3737809316392385E-4; 
                                        0.0018973445398938725, 2.2419396264713225E-5, 1.370298400424458E-4; 
                                        0.0018973489744047607, 2.2420013686204502E-5, 1.36021369056007E-4; 
                                        0.0018973472267062265, 2.241826396176547E-5, 1.2726123099639114E-4; 
                                        0.0018973557048936965, 2.2417582007638544E-5, 1.0679940388871908E-4; 
                                        0.0018973500994214723, 2.2415849893042402E-5, 8.427627521113581E-5];

New_perpendicular_values_432_36_mixed = [0.001072278528832409, 2.241939913768345E-5, 1.0623156109116744E-4; 
                                        0.0010722797833418738, 2.2419419100797635E-5, 1.0609905569542794E-4; 
                                        0.0010722794860568057, 2.2419596637831714E-5, 1.0570015844748223E-4; 
                                        0.0010722798390210872, 2.2418254145760766E-5, 1.0137868212408376E-4; 
                                        0.0010722814624736239, 2.2418263489069143E-5, 8.762221835672715E-5; 
                                        0.0010722819911095484, 2.2416930241079435E-5, 6.742470087997747E-5];

figure(2)
plot(perpendicular, coupling(perpendicular_values_432_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Black'), hold on
plot(perpendicular, coupling(New_perpendicular_values_36_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Red'), hold on
plot(perpendicular, coupling(New_perpendicular_values_432_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Green'), hold on
plot(perpendicular, coupling(New_perpendicular_values_36_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Blue'), hold on
plot(perpendicular, coupling(New_perpendicular_values_432_36_mixed), Marker='.', MarkerSize=20, LineStyle='-', Color='Magenta'), hold on
grid on, xlabel('Vinkelrät horisontell felplacering [mm]'), ylabel('Kopplingsfaktor [-]'), axis([0 100 0 1])
legend('A : 43.2/36','B : 36/36','C : 43.2/36','D : 36/36','E : 43.2/36'), fontsize(14,'points')

%% Diagonal horizontal misalignment
diagonal = [0, 5, 10, 30, 60, 100];
diagonal_values = [0.0010722812990648974, 1.0725297531472382E-5, 8.391414995828523E-5; 
    0.001072280844064115, 1.072528919636699E-5, 8.38050827321675E-5; 
    0.0010722813924691954, 1.0725350747517847E-5, 8.34803002941006E-5; 
    0.001072281259991039, 1.0725254919467157E-5, 8.01524695382068E-5; 
    0.0010722815310932083, 1.0725115493899529E-5, 7.009140195009478E-5; 
    0.0010722844550484722, 1.0724526947654603E-5, 5.1590283768706374E-5];

New_diagonal_values_36_36 = [0.0010725949371060363, 1.0726037315653163E-5, 8.682244817130129E-5; 
                            0.001072595330603002, 1.0725989965280597E-5, 8.66381391461535E-5; 
                            0.0010725960107449705, 1.0725980542819376E-5, 8.609176909571836E-5; 
                            0.0010725953862151451, 1.0725905371708458E-5, 8.073596263114727E-5; 
                            0.0010725953894479793, 1.0725740641609191E-5, 6.641689456025674E-5; 
                            0.0010725952532872386, 1.0725255897064028E-5, 4.43076443672757E-5];

New_diagonal_values_36_36_small = [0.002242809781345212, 2.242826401463207E-5, 1.538924207868943E-4; 
                                0.0022426946626662608, 2.2427217689038742E-5, 1.528246571704781E-4; 
                                0.0022428064009380765, 2.2428053016104327E-5, 1.4975108104207805E-4; 
                                0.0022427597217580687, 2.2427705717630456E-5, 1.2562559512640926E-4; 
                                0.0022426847946641947, 2.2426590586296015E-5, 9.018101700725788E-5; 
                                0.002242677285320808, 2.2424951890277038E-5, 6.033027493504379E-5];

New_diagonal_values_432_36_small = [0.0018973473292000053, 2.242010048657928E-5, 1.3737809316392385E-4; 
                                    0.001897347311256763, 2.2418892873563257E-5, 1.3702741890045495E-4; 
                                    0.001897343604974661, 2.2419168249835264E-5, 1.359992242014772E-4; 
                                    0.001897343852695765, 2.241840127766433E-5, 1.2652323427916464E-4; 
                                    0.0018973503408946791, 2.2417387306905788E-5, 1.0278203093677305E-4; 
                                    0.001897346008716738, 2.2415017570831632E-5, 6.963495652897844E-5];

New_diagonal_values_432_36_mixed = [0.001072278528832409, 2.241939913768345E-5, 1.0623156109116744E-4; 
                                    0.0010722789341275879, 2.2419404238124162E-5, 1.060988483244401E-4; 
                                    0.0010722793699706329, 2.2420126810297108E-5, 1.057013456310083E-4; 
                                    0.0010722797101302894, 2.2419240851091858E-5, 1.01473520551341E-4; 
                                    0.001072280283054994, 2.24186129936361E-5, 8.751178831606474E-5; 
                                    0.0010722848316823616, 2.241653856413181E-5, 6.173243363473039E-5];

figure(3)
plot(diagonal, coupling(diagonal_values), Marker='.', MarkerSize=20, LineStyle='-', Color='Black'), hold on
plot(diagonal, coupling(New_diagonal_values_36_36), Marker='.', MarkerSize=20, LineStyle='-', Color='Red'), hold on
plot(diagonal, coupling(New_diagonal_values_432_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Green'), hold on
plot(diagonal, coupling(New_diagonal_values_36_36_small), Marker='.', MarkerSize=20, LineStyle='-', Color='Blue'), hold on
plot(diagonal, coupling(New_diagonal_values_432_36_mixed), Marker='.', MarkerSize=20, LineStyle='-', Color='Magenta'), hold on
grid on, xlabel('Diagonal horisontell felplacering [mm]'), ylabel('Kopplingsfaktor [-]'), axis([0 100 0 1])
legend('A : 43.2/36','B : 36/36','C : 43.2/36','D : 36/36','E : 43.2/36'), fontsize(14,'points')

%% Ratio between coil dimensions
Tx_outer_dia = [0.32,0.33,0.34,0.35,0.36,0.37,0.38,0.39,0.40,0.41,0.42,0.43,0.44,0.45,0.46];

Ratio_between_outer_dia = [0.0010918594233744298, 1.0726021320935321E-5, 8.365839816305089E-5; 
                        0.001085076072533243, 1.0726027362114787E-5, 8.485735336106902E-5; 
                        0.0010797354547232311, 1.0726032714909476E-5, 8.57910668138719E-5; 
                        0.0010756301498670775, 1.0726039495246397E-5, 8.644715863427914E-5; 
                        0.0010725949370974648, 1.0726037315677692E-5, 8.682244817063357E-5; 
                        0.001070495284770219, 1.0726055852056402E-5, 8.693102448814519E-5; 
                        0.0010691988010546709, 1.0726058174566334E-5, 8.680620792844994E-5; 
                        0.0010686173938902193, 1.0726068478651386E-5, 8.649123983435654E-5; 
                        0.0010686690735939547, 1.0725967788175127E-5, 8.602772266829875E-5; 
                        0.0010692779242854568, 1.072597442004945E-5, 8.545119132422826E-5; 
                        0.0010703933547690804, 1.0725972169785405E-5, 8.479015396810298E-5; 
                        0.0010719613348313516, 1.0726082388214058E-5, 8.406694912775007E-5; 
                        0.001073931543684083, 1.0726075774775879E-5, 8.329880119886746E-5; 
                        0.0010762628318404985, 1.0726080776449396E-5, 8.249918939500825E-5;
                        0.0010789250548295624, 1.0726081437314724E-5, 8.167857652324604E-5];

figure(4)
plot(Tx_outer_dia, coupling(Ratio_between_outer_dia), Marker='.', MarkerSize=20, LineStyle='-', Color='Blue')
grid on, xlabel('Sändarspolens yttre sidlängd [m]'), ylabel('Kopplingsfaktor [-]'), fontsize(14,'points')


                        
%% Inträngningsdjup
f = linspace(0,100e3);
omega = 2*pi*f;
mu = 1.2566290e-6*0.999994;
rho = 1/5.9e7;
delta = sqrt(2*rho./(omega.*mu));

figure(5)
plot(f./1e3,delta.*1e3,Color='Blue',LineWidth=1), xlabel('Frekvens, f [kHz]'), ylabel('Inträngningsdjup, \delta [mm]')
fontsize(14,'points'), grid on

%% Gamla rectifiern med 75Vdc

U_rect_gamla = load("u rect--75Vdc load.dat");
plot(U_rect_gamla(:,1)*1e6,U_rect_gamla(:,2)), axis([0 50 -55 55]), grid on
xlabel('Tid [\mus]'), ylabel('Spänning över likriktare [V]'), fontsize(14,'points')

%% Nya rectifiern med 207Vdc

U_rect_nya = load("u rect--test.dat");
plot(U_rect_nya(:,1)*1e6,U_rect_nya(:,2)), axis([0 50 -37 30]), grid on
xlabel('Tid [\mus]'), ylabel('Spänning över likriktare [V]'), fontsize(14,'points')

%% 

f_g = [80000 81000 82000 83000 84000 85000 85250 85500 85750 85813 85875 85938 86000 86063 86125 86188 86250 86500 87000 88000 89000 90000 92000];
z_g = [48.548 40.126 31.836 23.727 15.821 8.4988 6.9517 5.6924 4.9463 4.8702 4.8455 4.8705 4.9449 5.0678 5.2338 5.4403 5.6832 6.9248 10.093 17.347 24.851 32.331 47.225];
k_f_g = f_g./1000;
[min_zg, index] = min(z_g);
min_fg = k_f_g(index);
figure(1)
plot(k_f_g, z_g)
hold on
plot(min_fg, min_zg, 'ro', 'MarkerSize', 4, 'MarkerFaceColor', 'r');
legend('Impedans','Resonansfrekvens'), fontsize(14,'points');
ylabel('Impedans [\Omega]')
xlabel('Frekvens [kHz]')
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
legend('Impedans','Resonansfrekvens'), fontsize(14,'points');
ylabel('Impedans [\Omega]')
xlabel('Frekvens [kHz]')
grid on
ylim([0, 1.4])

%% 
Uin = load("uin--test.dat"); Iin = load("i.in--test.dat");
Urect = load("u rect--test.dat"); Irect = load("i rect--test.dat");
Uload = load("u load--test.dat"); Iload = load("i load--test.dat");

figure(10)
yyaxis left
plot(Uin(:,1)*1e6,Uin(:,2)), axis([-22 22 -300 300]), hold on
xlabel('Tid [\mus]'), ylabel('U_{primär} [V]'), fontsize(14,'points')

yyaxis right
plot(Iin(:,1)*1e6,Iin(:,2)), axis([-22 22 -2 2])
ylabel('I_{primär} [A]'), fontsize(14,'points')

figure(11)
yyaxis left
plot(Urect(:,1)*1e6,Urect(:,2)), axis([-22 22 -40 40]), hold on
xlabel('Tid [\mus]'), ylabel('U_{sekundär} [V]'), fontsize(14,'points')

yyaxis right
plot(Irect(:,1)*1e6,-Irect(:,2)), axis([-22 22 -20 20])
ylabel('I_{sekundär} [A]'), fontsize(14,'points')

figure(12)
yyaxis left
plot(Uload(:,1)*1e6,Uload(:,2)), axis([-11 11 5 30]), hold on
xlabel('Tid [\mus]'), ylabel('U_{last} [V]'), fontsize(14,'points')

yyaxis right
plot(Iload(:,1)*1e6,Iload(:,2))
ylabel('I_{last} [A]'), fontsize(14,'points')


%% 
i0 = load("i rect--test0.dat");
i60 = load("i rect--test60.dat");
i100 = load("i rect--test100.dat");

figure(13)
plot(i0(:,1)*1e6,i0(:,2)), axis([-22 22 -15 23]), hold on
plot(i60(:,1)*1e6,i60(:,2)), hold on
plot(i100(:,1)*1e6,i100(:,2)), hold on
xlabel('Tid [\mus]'), ylabel('I_{sekundär} [A]'), legend('0 mm felplacering','60 mm felplacering','100 mm felplacering'), fontsize(14,'points')

%%
i = load("uin--test--00002.dat");
plot(i)