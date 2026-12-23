# Multiple-Feedback Active Band-Pass Filter Design
### Phase 01 | Electronic Systems Diploma Project | IIT Madras

![LTspice](https://img.shields.io/badge/Simulation-LTspice-red)
![MATLAB](https://img.shields.io/badge/Analysis-MATLAB-orange)
![Frequency](https://img.shields.io/badge/Center_Frequency-100_Hz-blue)
![Filter](https://img.shields.io/badge/Filter-Active_Bandpass-purple)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Quick Navigation

[Project Overview](#project-overview) |
[Academic Background](#academic-background) |
[Phase 2 — Hardware Implementation](../Phase-02-Hardware-Implementation/) |
[Main Project](../README.md)

---

## Project Resources

[![Project Report](https://img.shields.io/badge/Project_Report-PDF-red?style=for-the-badge)](Active%20Bandpass%20Filter%20Design%20Report.pdf)

[![LTspice Circuit](https://img.shields.io/badge/LTspice-Circuit-orange?style=for-the-badge)](100Hz-Bandpass-Filter.asc)

[![MATLAB Code](https://img.shields.io/badge/MATLAB-Source_Code-blue?style=for-the-badge)](MATLAB/)

---


## Project Overview

This project focuses on the mathematical modelling,
design, and simulation of a second-order multiple-feedback
(MFB) active band-pass filter for a three-band analog
audio graphic equalizer.

The designed filter operates at a center frequency of
100 Hz and serves as the bass-frequency channel of
the equalizer.

The theoretical design was evaluated using LTspice
circuit simulation and MATLAB transfer function analysis.

## Academic Background

Electronic Systems Diploma Project (EE3999)
Indian Institute of Technology Madras

This work represents my individual contribution to
the first development phase of a group audio
equalizer project.

## Objectives

- Derive the transfer function using Kirchhoff's Current Law.
- Design a second-order active band-pass filter.
- Calculate the center frequency, bandwidth, gain, and Q factor.
- Determine appropriate resistor and capacitor values.
- Evaluate component realizability and impedance scaling.
- Simulate the designed circuit using LTspice.
- Validate the mathematical model using MATLAB.
- Compare theoretical and simulated frequency responses.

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

![MFB Band-Pass Filter](Results/LTspice-Circuit-Schematic.png)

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

## Numerical Transfer Function

The approximate transfer function used for
MATLAB validation was:

$$
H(s)=\frac{-628.9s}
{s^2+314.2s+394784}
$$

## LTspice Simulation

AC frequency response analysis was performed
over the frequency range of 1 Hz to 1 kHz.

The simulation was used to evaluate:

- Center frequency
- Peak magnitude
- Lower and upper cutoff frequencies
- Bandwidth
- Phase response
- Quality factor

![LTspice Frequency Response](Results/LTspice-Frequency-Response.png)

### Simulation Files

[LTspice Circuit Schematic](LTspice/100Hz-Bandpass-Filter.asc)

[LTspice Plot Settings](LTspice/100Hz-Bandpass-Filter.plt)

## MATLAB Validation

The derived transfer function was implemented
in MATLAB using the Control System Toolbox.

Bode magnitude analysis was performed to compare
the analytical model with the LTspice circuit response.

![MATLAB Magnitude Response](Results/MATLAB-Magnitude-Response.png)

[View MATLAB Source Code](MATLAB/Bandpass-Filter-Analysis.m)

## Results and Validation

| Parameter | Theoretical | LTspice | MATLAB |
|---|---:|---:|---:|
| Center Frequency | 100 Hz | ~100 Hz | ~99.8 Hz |
| Peak Gain | 6.02 dB | ~6 dB | 6.03 dB |
| Bandwidth | 50 Hz | ~50 Hz | ~50 Hz |
| Quality Factor | 2 | ~2 | ~2 |

The analytical model and circuit simulation
demonstrated close agreement with the target
filter specifications.

## Key Engineering Outcomes

- Derived a second-order active filter transfer function.
- Designed a 100 Hz bass-frequency filter.
- Achieved a simulated peak gain of approximately 6 dB.
- Verified a bandwidth of approximately 50 Hz.
- Evaluated a quality factor of approximately 2.
- Cross-validated the circuit response using
  LTspice and MATLAB.

## Tools and Technologies

- LTspice
- MATLAB
- Control System Toolbox
- Analog Circuit Design
- Operational Amplifiers
- Active Filter Design
- Network Analysis
- Transfer Function Modelling
- Frequency Domain Analysis
- Bode Plot Analysis

## Applications

- Analog audio equalizers
- Audio signal processing
- Active frequency-selective circuits
- Communication systems
- Analog signal conditioning
- Audio amplification systems

## Future Development

- Design and integrate mid-frequency and treble channels.
- Implement adjustable gain control.
- Integrate the three frequency bands.
- Evaluate component tolerance effects.
- Perform hardware prototyping.
- Validate the complete equalizer experimentally.
- Develop a PCB-based implementation.

## Project Documentation

[View Complete Design Report](Documentation/Active-Bandpass-Filter-Design-Report.pdf)

## Reference

[Five-Band Graphic Equaliser - Electronics For You](https://www.electronicsforu.com/electronics-projects/hardware-diy/5-band-graphic-equaliser)

## Author

**Sahil Raj**

Electronics Systems | IIT Madras

Electronic Systems Diploma Project (EE3999)
