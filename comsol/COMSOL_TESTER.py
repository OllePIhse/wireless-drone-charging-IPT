import matplotlib.pyplot as plt
import numpy as np

plt.rcParams["font.family"] = "Times New Roman"
plt.rcParams.update({'font.size': 16})

def coupling(vals):
    k_list = []
    for i in vals:
        k = i[2]/np.sqrt(i[0]*i[1])
        k_list.append(k)
    return k_list

# Air gap measurement, misalignment = 0mm
air_gap = np.array([4,10,30,50,100])                                                                    # 5x1 array
air_gap_values = np.array([[1.136696*10**(-3),1.1222616*10**(-5),9.868717*10**(-5)],                    # 5x3 array [L1,L2,M]
                  [1.136751*10**(-3),1.1223116*10**(-5),9.12951*10**(-5)],
                  [1.136791*10**(-3),1.122998*10**(-5),7.185911*10**(-5)],
                  [1.136796*10**(-3),1.122979*10**(-5),5.778557*10**(-5)],
                  [1.1367933*10**(-3),1.12213924*10**(-5),3.547571*10**(-5)]])

# Perpendicular horizontal misalignment , constant air gap = 10mm
horizontal = np.array([0,5,10,30,60,100])                                                              # 5x1 array
perpendicular_values = np.array([[1.136751*10**(-3),1.1223116*10**(-5),9.12951*10**(-5)],              # 5x3 array
                     [1.1367538*10**(-3),1.1230*10**(-5),9.143948*10**(-5)],
                     [1.136752*10**(-3),1.1226548*10**(-5),9.127101*10**(-5)],
                     [1.136787*10**(-3),1.1223*10**(-5),8.7701495*10**(-5)],
                     [1.136796*10**(-3),1.1222759*10**(-5),7.7117046*10**(-5)],
                     [1.1367952*10**(-3),1.225*10**(-5),6.0274192*10**(-5)]])

# Diagonal horizontal misalignment , constant air gap = 10mm
# diagonal = [0,5,10,30,60,100]
# diagonal_values = [[1.136751*10**(-3),1.1223116*10**(-5),9.12951*10**(-5)],
#                    []]

fig_air, ax_air = plt.subplots()
ax_air.plot(air_gap,coupling(air_gap_values),marker='o',linestyle='-'), ax_air.grid()
ax_air.set_xlabel('Luftgap [mm]',fontsize='16'), ax_air.set_ylabel('Kopplingsfaktor [-]',fontsize='16')
ax_air.set_title('Luftgapets inverkan på kopplingsfaktorn',fontsize='20')

fig_hor, ax_hor = plt.subplots()
ax_hor.plot(horizontal,coupling(perpendicular_values),marker='o',linestyle='-'), ax_hor.grid()
ax_hor.set_xlabel('Vinkelrät horisontell felplacering [mm]',fontsize='16'), ax_hor.set_ylabel('Kopplingsfaktor [-]',fontsize='16')
ax_hor.set_title('Kopplingsfaktorns beroende på vinkelrät felplacering',fontsize='20')

# fig_dia, ax_dia = plt.subplots()
# ax_dia.plot(horizontal,coupling(diagonal_values),marker='o',linestyle='-'), ax_dia.grid()
# ax_dia.set_xlabel('Diagonal horisontell felplacering [mm]',fontsize='16'), ax_dia.set_ylabel('Kopplingsfaktor [-]',fontsize='16')
# ax_dia.set_title('Kopplingsfaktorns beroende på diagonal felplacering',fontsize='20')

plt.show()