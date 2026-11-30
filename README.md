# Wireless charging of drones – inductive power transfer (IPT) prototype

Bachelor's thesis in Electrical Engineering, Chalmers University of Technology, spring 2025. Original title: *Trådlös laddning av luftburna drönare*.
Authors: Oskar Hultander, Viggo Karlsson, **Olle Pettersson Ihse**, Eric Schroderus. Supervisor: Yujing Liu. Examiner: Jimmy Ehnberg.

Full report (in Swedish, 82 pages): [`report/`](report/Tradlos_laddning_av_luftburna_dronare_kandidatarbete_2025.pdf) · Poster: [`report/poster.pdf`](report/poster.pdf)

<p align="center">
  <img src="figures/drone_on_charging_pad.jpg" width="520" alt="Drone on the wireless charging pad">
</p>

## Summary
Drones today fly for only 20–30 minutes before they need charging, which limits autonomous missions such as power line inspection. We designed, simulated, built and tested a **series-series (SS) compensated IPT charger at 85 kHz** for a drone. The primary coil sits on a landing pad, and the secondary coil is mounted under the drone.

| | |
|---|---|
| **Delivered power** | 79 W to the load at 207 V DC input |
| **Efficiency (DC in → DC load)** | **68.5 %** at 85 kHz, max 69.8 % measured |
| **Coils** | Square litz-wire coils, 38:5 turns, 43 cm primary / 36 cm secondary, 10 mm air gap |
| **Simulation vs measurement** | Coupling factor, waveforms and power agree well. Remaining losses are traced to coil resistance and a small resonance mismatch. |

**Skills demonstrated:** inductive power transfer · resonant compensation · magnetic FEM in COMSOL (coil inductance and coupling vs geometry and misalignment) · circuit simulation in Simulink · litz-wire design · prototype construction · measurement with an LCR meter, oscilloscope and current probes · thermal imaging · loss analysis · team project with planning, a risk assessment and a written thesis.

---

## System
DC supply (207 V) → full-bridge inverter (85 kHz square wave) → series capacitor C1 → **primary coil** ⟶ air gap ⟶ **secondary coil** → series capacitor C2 → Schottky diode rectifier → smoothing capacitor → load (3.6 Ω, standing in for the drone battery)

<p align="center">
  <img src="figures/simulink_model.png" width="760" alt="Simulink model of the IPT system">
</p>

## 1. Coil design with FEM (COMSOL)
- **Validation:** the COMSOL magnetic-field model was first checked against analytical self-inductance formulas for a straight, a circular and a square conductor.
- **Five designs (A–E):** we compared square coil designs with different outer size, inner size and width, and swept the **air gap (v1)**, **perpendicular offset (v2)** and **diagonal offset (v3)**.
- **Result:** a **primary larger than the secondary, with a small inner opening**, gives a high coupling factor and the least sensitivity to misalignment. Design A was chosen: primary 43.2 cm outer, secondary 36 cm outer, both 20 cm inner.

<p align="center">
  <img src="figures/misalignment_directions.png" width="380" alt="Misalignment directions">
  <img src="figures/coupling_vs_misalignment.png" width="420" alt="Coupling factor vs misalignment for different coil topologies">
</p>

## 2. Circuit simulation (Simulink)
The full chain was modelled in Simulink using component values from COMSOL, and later the measured ones: inverter, SS compensation, coupled coils, rectifier and load. We used it to check the analytical approximations, predict currents (about 0.5 A primary and 5 A secondary) and estimate losses and efficiency.

## 3. Prototype
- **Coil formers:** designed in Fusion 360 and 3D-printed in PLA. Each plate was printed in six parts and mounted on plexiglass with cable ties, with no metal fasteners near the field.
- **Litz wire:** skin depth at 85 kHz is 0.22 mm, so we used about 0.1 mm strands. The secondary uses about 5.7 mm², sized for ≤5 A/mm². The primary is wound from about 0.78 mm² bundles split from the same wire. The coils have 38 and 5 turns.
- **Measured coils (LCR meter):** L1 = 628.6 µH, L2 = 13.0 µH. The SS capacitors were chosen to match: C1 = 5.45 nF, C2 = 249.7 nF.
- **Rectifier:** the first version used a silicon diode bridge, which distorted the waveform badly at 85 kHz, so it was replaced with a **Schottky diode rectifier**.
- **Parts list:** [`data/bill_of_materials.md`](data/bill_of_materials.md).

<p align="center">
  <img src="figures/primary_plate_cad.png" width="300" alt="Primary coil former CAD">
  <img src="figures/secondary_plate_cad.png" width="300" alt="Secondary coil former CAD">
  <img src="figures/compensation_rectifier_board.jpg" width="230" alt="Compensation and rectifier board">
</p>

## 4. Measurements and results
- **Resonance:** measured at 85.9 kHz for the primary and 86.8 kHz for the secondary, against 86.0 kHz and 88.3 kHz calculated.
- **Power and efficiency:** at 85 kHz, 115.7 W in and 79.2 W to the load, so **η = 68.5 %**.
- **Q-factor:** measured Q is **31 (primary) and 19 (secondary)**, against 347 and 409 simulated. The coils' AC resistance (10.9 Ω and 0.38 Ω) is far higher than in the model, and this is the main loss.
- **Where the power is lost:** about 19 % between the inverter output and the secondary side, and about 15 % in the rectifier and filter.
- **Misalignment:** the coupling factor falls with horizontal offset, as simulated. Because the system is fed from a constant-voltage source, a lower mutual inductance **raises** the input current and load power, while efficiency stays roughly constant. Any real charger would therefore need closed-loop control.
- **Thermal imaging:** showed the inverter, the diode rectifier (up to 112 °C) and the load resistors as the hot spots.

<p align="center">
  <img src="figures/power_flow_losses.png" width="520" alt="Power flow and losses">
  <img src="figures/load_power_vs_misalignment.png" width="320" alt="Load power vs misalignment">
</p>
<p align="center">
  <img src="figures/lab_setup.jpg" width="400" alt="Lab measurement setup">
  <img src="figures/thermal_system.jpg" width="400" alt="Thermal image of the system">
</p>

---

## Repository contents
| Folder | Contents |
|---|---|
| [`report/`](report/) | Final thesis (Swedish) and poster |
| [`comsol/`](comsol/) | COMSOL model `IPT.mph`, plus MATLAB and Python scripts that plot coupling factor vs air gap and misalignment |
| [`simulink/`](simulink/) | Simulink model `Model.slx` of the full IPT chain, and `modelscript.m` with its parameters |
| [`analysis/`](analysis/) | Analytical inductance calculations and the measured vs simulated mutual inductance |
| [`data/`](data/) | Raw measurement spreadsheet and bill of materials |

## My contribution
The work was shared across the group, and everyone took part in winding the litz wire, running the measurements and writing the discussion. My own responsibilities were:
- **Writing:** the introduction, background and theory chapters, and the prototype testing section.
- **Report:** LaTeX structure and setup, references, proofreading, and photo documentation of the build.
- **Purchasing:** all component purchasing (except the drone itself).
- **Measurements:** prototype testing, together with the rest of the group.

Viggo Karlsson was responsible for the Simulink model, Eric Schroderus for the COMSOL simulations, and Oskar Hultander for the CAD, 3D printing and illustrations.
