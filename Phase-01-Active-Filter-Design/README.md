# Multiple-Feedback Active Band-Pass Filter Design

### Phase 01 | Electronic Systems Diploma Project | IIT Madras

![LTspice](https://img.shields.io/badge/Simulation-LTspice-red)
![MATLAB](https://img.shields.io/badge/Analysis-MATLAB-orange)
![Frequency](https://img.shields.io/badge/Center_Frequency-100_Hz-blue)
![Filter](https://img.shields.io/badge/Filter-Active_Bandpass-purple)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Quick Navigation

[Overview](#project-overview) |
[Specifications](#design-specifications) |
[Mathematical Modelling](#mathematical-modelling) |
[Component Design](#component-design) |
[LTspice](#ltspice-simulation) |
[MATLAB](#matlab-validation) |
[Results](#results-and-validation) |
[Documentation](#project-documentation)

---

[Phase 2 — Hardware Implementation](../Phase-02-Hardware-Implementation/) |
[Main Project](../README.md)

## Project Resources

[![Project Report](https://img.shields.io/badge/Project_Report-PDF-red?style=for-the-badge)](Active%20Bandpass%20Filter%20Design%20Report.pdf)
[![LTspice Circuit](https://img.shields.io/badge/LTspice-Circuit-orange?style=for-the-badge)](100Hz-Bandpass-Filter.asc)
[![MATLAB Code](https://img.shields.io/badge/MATLAB-Source_Code-blue?style=for-the-badge)](MATLAB/Bandpass-Filter-Analysis.m)

---

## Project Overview

This project focuses on the mathematical modelling,
design, and simulation of a second-order multiple-feedback
(MFB) active band-pass filter for a three-band analog
audio graphic equalizer.

The designed filter operates at a nominal center
frequency of 100 Hz and serves as the bass-frequency
channel of the equalizer.

The theoretical design was evaluated using LTspice
circuit simulation and MATLAB transfer function analysis.

## Project Highlights

| Parameter | Achieved Result |
|---|---:|
| LTspice Center Frequency | 100.19 Hz |
| Peak Gain | 6.03 dB |
| MATLAB Bandwidth | 49.97 Hz |
| Quality Factor | Approximately 2 |
| Center Frequency Error | 0.19% |

## Academic Background

**Course:** Electronic Systems Diploma Project (EE3999)

**Institution:** Indian Institute of Technology Madras

**Project Phase:** Phase 01 — Individual Filter Design

This work represents my individual contribution to
the first development phase of a collaborative
three-band analog audio equalizer project.

## Objectives

- Derive the transfer function using Kirchhoff's Current Law.
- Design a second-order active band-pass filter.
- Calculate the center frequency, bandwidth, gain, and Q factor.
- Determine appropriate resistor and capacitor values.
- Evaluate component realizability and impedance scaling.
- Simulate the designed circuit using LTspice.
- Validate the mathematical model using MATLAB.
- Compare theoretical and simulated frequency responses.

## Design Methodology

```mermaid
flowchart TD
    A[Design Specifications] --> B[Mathematical Modelling]
    B --> C[Transfer Function Derivation]
    C --> D[Component Calculations]
    D --> E[LTspice Circuit Design]
    C --> F[MATLAB Analysis]
    E --> G[Frequency Response Analysis]
    F --> G
    G --> H[Performance Validation]
    H --> I[Phase 2 System Integration]
```

## Design Specifications

| Parameter | Target Value |
|---|---:|
| Filter Topology | Multiple-Feedback Band-Pass |
| Filter Order | Second Order |
| Center Frequency | 100 Hz |
| Angular Center Frequency | 628.32 rad/s |
| Bandwidth | 50 Hz |
| Quality Factor | 2 |
| Peak Gain Magnitude | 2 V/V |
| Peak Gain | 6.02 dB |
| Capacitor Value | 100 nF |

## Circuit Schematic

The circuit uses a multiple-feedback operational
amplifier configuration with three resistors
and two capacitors.

The topology provides a second-order band-pass
response designed for the bass-frequency channel
of the audio equalizer.

[View Circuit Schematic and Simulation](#center-frequency-and-peak-gain)

[Open LTspice Source File](100Hz-Bandpass-Filter.asc)

## Mathematical Modelling

The transfer function was derived using Kirchhoff's
Current Law and ideal operational amplifier assumptions.

$$
H(s)=\frac{-s/(R_aC)}
{s^2+\frac{2}{R_cC}s+
\frac{R_a+R_b}{R_aR_bR_cC^2}}
$$

The standard second-order band-pass transfer function is:

$$
H(s)=\frac{K\frac{\omega_0}{Q}s}
{s^2+\frac{\omega_0}{Q}s+\omega_0^2}
$$

### Center Frequency

$$
\omega_0=\frac{1}{C}
\sqrt{\frac{R_a+R_b}{R_aR_bR_c}}
$$

$$
f_0=\frac{\omega_0}{2\pi}
$$

### Bandwidth

$$
BW_{\omega}=\frac{2}{R_cC}
$$

$$
BW_f=\frac{BW_{\omega}}{2\pi}
$$

### Quality Factor

$$
Q=\frac{\omega_0}{BW_{\omega}}
$$

### Peak Gain

$$
K=-\frac{R_c}{2R_a}
$$

## Component Design

The component values were calculated using the
target center frequency, quality factor, and gain.

$$
R_c=\frac{2Q}{\omega_0C}
$$

$$
R_a=\frac{Q}{|K|\omega_0C}
$$

$$
R_b=\frac{Q}{\omega_0C(2Q^2-|K|)}
$$

The design satisfies the positive-resistance condition:

$$
2Q^2>|K|
$$

## Component Selection

| Component | Calculated Value | Simulation Value |
|---|---:|---:|
| Ra | 15.92 kΩ | 15.9 kΩ |
| Rb | 5.31 kΩ | 5.3 kΩ |
| Rc | 63.66 kΩ | 63.7 kΩ |
| C1 | 100 nF | 100 nF |
| C2 | 100 nF | 100 nF |

The calculated resistance values were rounded
to practical values for circuit simulation.

## Numerical Transfer Function

The approximate transfer function used for
MATLAB validation was:

$$
H(s)=\frac{-628.9s}
{s^2+314.2s+394784}
$$

This mathematical model was used to evaluate
the magnitude response, center frequency,
bandwidth, and peak gain of the designed filter.

## LTspice Simulation

AC frequency response analysis was performed
over the frequency range of 1 Hz to 1 kHz.

The simulation was used to evaluate:

- Center frequency
- Peak magnitude
- Cutoff frequencies
- Bandwidth
- Phase response
- Quality factor

### Center Frequency and Peak Gain

![LTspice Center Frequency](Results/LTspice-Center-Frequency.png)

*Figure 1 — LTspice circuit schematic and simulated
frequency response of the 100 Hz active band-pass filter.*

The simulated center frequency is approximately
100.19 Hz with a peak magnitude of 6.03 dB.

The simulated response closely matches the
theoretical design target of 100 Hz.

### Lower Cutoff Frequency

![LTspice Lower Cutoff Frequency](Results/LTspice-Lower-Cutoff-Frequency.png)

*Figure 2 — Lower cutoff frequency obtained from
the LTspice AC frequency response.*

The lower cutoff frequency is approximately
78.13 Hz at a magnitude of 3.03 dB.

This corresponds approximately to the -3 dB
point relative to the peak magnitude.

### Simulation Files

- [LTspice Circuit Schematic](100Hz-Bandpass-Filter.asc)
- [LTspice Plot Settings](100Hz-Bandpass-Filter.plt)

## MATLAB Validation

The derived transfer function was implemented
in MATLAB using the Control System Toolbox.

Bode magnitude analysis was performed to compare
the analytical model with the LTspice circuit response.

### Magnitude Response

![MATLAB Magnitude Response](Results/MATLAB-Magnitude-Response.png)

*Figure 3 — Magnitude response obtained from the
derived mathematical transfer function.*

The MATLAB response achieves a peak magnitude
of approximately 6.03 dB near the target
center frequency.

### Bandwidth Analysis

![MATLAB Bandwidth Analysis](Results/MATLAB-Bandwidth-Analysis.png)

*Figure 4 — MATLAB magnitude response showing
the center frequency and cutoff frequencies.*

The approximate lower and upper cutoff angular
frequencies obtained from the MATLAB response are:

| Parameter | Angular Frequency | Frequency |
|---|---:|---:|
| Lower Cutoff | 490 rad/s | 77.99 Hz |
| Center Frequency | 627 rad/s | 99.79 Hz |
| Upper Cutoff | 804 rad/s | 127.96 Hz |

The bandwidth is calculated as:

$$
BW_f=\frac{\omega_H-\omega_L}{2\pi}
$$

$$
BW_f=\frac{804-490}{2\pi}
$$

$$
BW_f\approx49.97\text{ Hz}
$$

The calculated bandwidth closely matches
the design target of 50 Hz.

### Transfer Function Implementation

![MATLAB Transfer Function Analysis](Results/MATLAB-Transfer-Function-Analysis.png)

*Figure 5 — MATLAB implementation of the derived
transfer function and its magnitude response.*

The mathematical model was implemented using
MATLAB transfer function and Bode magnitude
analysis commands.

[View Complete MATLAB Source Code](MATLAB/Bandpass-Filter-Analysis.m)

## Results and Validation

| Parameter | Theoretical | LTspice | MATLAB |
|---|---:|---:|---:|
| Center Frequency | 100 Hz | 100.19 Hz | ~100 Hz |
| Peak Gain | 6.02 dB | 6.03 dB | 6.03 dB |
| Lower Cutoff Frequency | 78.08 Hz | 78.13 Hz | 77.99 Hz |
| Upper Cutoff Frequency | 128.08 Hz | — | 127.96 Hz |
| Bandwidth | 50 Hz | — | 49.97 Hz |
| Quality Factor | 2 | — | ~2 |

The analytical model and LTspice simulation
demonstrated close agreement with the target
filter specifications.

### Center Frequency Error

$$
\text{Error}=
\frac{|100.19-100|}{100}\times100
$$

$$
\text{Error}=0.19\%
$$

### MATLAB Bandwidth Error

$$
\text{Error}=
\frac{|49.97-50|}{50}\times100
$$

$$
\text{Error}\approx0.06\%
$$

The results demonstrate close agreement between
the mathematical model, circuit simulation,
and theoretical design specifications.

These results represent analytical and simulation
validation rather than physical hardware measurements.

## Key Engineering Outcomes

- Derived a second-order active filter transfer function.
- Designed a 100 Hz bass-frequency filter.
- Calculated resistor and capacitor values analytically.
- Achieved a simulated peak gain of approximately 6 dB.
- Verified a MATLAB bandwidth of approximately 50 Hz.
- Evaluated a quality factor of approximately 2.
- Achieved a simulated center frequency error of 0.19%.
- Cross-validated the circuit response using LTspice and MATLAB.
- Prepared the individual filter for multichannel system integration.

## Tools and Technologies

| Category | Tools and Concepts |
|---|---|
| Circuit Simulation | LTspice |
| Mathematical Analysis | MATLAB |
| Software Toolbox | Control System Toolbox |
| Circuit Design | Analog Electronics |
| Filter Topology | Multiple-Feedback Active Filter |
| Mathematical Modelling | Transfer Function Analysis |
| Frequency Analysis | Bode Plot Analysis |
| Circuit Theory | Kirchhoff's Current Law |
| Active Components | Operational Amplifiers |

## Applications

- Analog audio equalizers
- Audio signal processing
- Active frequency-selective circuits
- Communication systems
- Analog signal conditioning
- Audio amplification systems

## How to Reproduce the Results

### LTspice

1. Download the LTspice circuit schematic (.asc).
2. Download the corresponding plot settings (.plt).
3. Keep both files in the same directory.
4. Open the schematic using LTspice.
5. Run the AC frequency response simulation.
6. Select the output voltage node to observe the response.

### MATLAB

1. Download the MATLAB source file.
2. Open the script in MATLAB.
3. Ensure the Control System Toolbox is installed.
4. Run the script.
5. Observe the magnitude response and evaluate
   the filter characteristics.

## Repository Structure

```text
Phase-01-Active-Filter-Design/
│
├── MATLAB/
│   └── Bandpass-Filter-Analysis.m
│
├── Results/
│   ├── LTspice-Center-Frequency.png
│   ├── LTspice-Lower-Cutoff-Frequency.png
│   ├── MATLAB-Magnitude-Response.png
│   ├── MATLAB-Bandwidth-Analysis.png
│   └── MATLAB-Transfer-Function-Analysis.png
│
├── 100Hz-Bandpass-Filter.asc
├── 100Hz-Bandpass-Filter.plt
├── Active Bandpass Filter Design Report.pdf
└── README.md
```

## Project Development

| Development Stage | Status |
|---|---|
| Mathematical Modelling | Completed |
| Component Calculations | Completed |
| Individual Filter Design | Completed |
| LTspice Simulation | Completed |
| MATLAB Validation | Completed |
| Three-Band System Integration | Completed in Phase 2 |
| Hardware Implementation | Completed in Phase 2 |
| PCB Implementation | Future Development |

## Future Improvements

- Evaluate component tolerance effects.
- Investigate operational amplifier non-idealities.
- Improve circuit noise performance.
- Perform detailed experimental characterization.
- Develop a PCB-based implementation.

## Project Documentation

The complete technical report contains the
mathematical derivations, component calculations,
circuit design, simulation results, and analysis.

[![Read Complete Report](https://img.shields.io/badge/Read_Complete_Report-PDF-red?style=for-the-badge)](Active%20Bandpass%20Filter%20Design%20Report.pdf)

## Next Development Phase

The 100 Hz active band-pass filter was subsequently
integrated with the 1 kHz and 10 kHz filter channels
to develop a three-band analog audio equalizer.

The integrated system was physically implemented
in the electronics laboratory during Phase 2.

[![Phase 2](https://img.shields.io/badge/Phase_02-Hardware_Implementation-blue?style=for-the-badge)](../Phase-02-Hardware-Implementation/)

## Reference

[Five-Band Graphic Equaliser — Electronics For You](https://www.electronicsforu.com/electronics-projects/hardware-diy/5-band-graphic-equaliser)

## Author

**Sahil Raj**

Electronics Systems

Indian Institute of Technology Madras, India

Electronic Systems Diploma Project (EE3999)

[![GitHub](https://img.shields.io/badge/GitHub-sahilrajkhurana-181717?style=for-the-badge&logo=github)](https://github.com/sahilrajkhurana)

## Acknowledgement

Developed as part of the Electronic Systems
Diploma Project (EE3999) at IIT Madras.

This phase documents my individual contribution
to the design and simulation of the bass-frequency
channel of a collaborative three-band analog
audio equalizer project.

---

[Return to Main Repository](../README.md) |
[Continue to Phase 2](../Phase-02-Hardware-Implementation/) |
[Back to Top](#multiple-feedback-active-band-pass-filter-design)
