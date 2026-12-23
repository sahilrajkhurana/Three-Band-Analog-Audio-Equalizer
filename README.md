# Three-Band Analog Audio Equalizer

### Analog Circuit Design | Mathematical Modelling | Hardware Implementation

**Electronic Systems Diploma Project (EE3999)**  
**Indian Institute of Technology Madras, India**

![LTspice](https://img.shields.io/badge/Simulation-LTspice-red)
![MATLAB](https://img.shields.io/badge/Analysis-MATLAB-orange)
![Domain](https://img.shields.io/badge/Domain-Analog_Electronics-blue)
![Hardware](https://img.shields.io/badge/Hardware-Implemented-success)
![Status](https://img.shields.io/badge/Project-Completed-brightgreen)

---

## Quick Navigation

[Overview](#project-overview) |
[Architecture](#system-architecture) |
[Development Phases](#development-phases) |
[Results](#engineering-results) |
[Skills](#technical-skills) |
[Documentation](#project-documentation)

## Hardware Prototype

<p align="center">
  <img src="Phase-02-Hardware-Implementation/Hardware/Breadboard-Prototype.jpg" width="800" alt="Three-Band Analog Audio Equalizer">
</p>

<p align="center">
  <em>Physical implementation of the three-band analog audio equalizer at IIT Madras.</em>
</p>

[Explore Hardware Implementation](Phase-02-Hardware-Implementation/)


## Project Overview

Design and development of a three-band analog audio
equalizer using multiple-feedback active band-pass
filters, mathematical modelling, circuit simulation,
and physical hardware implementation.

The system separates an audio input into three
frequency-selective channels corresponding to bass,
midrange, and treble frequencies.

The project follows an engineering development
workflow, progressing from mathematical derivation
and component selection to simulation, system
integration, and laboratory hardware implementation.

## Project Highlights

| Parameter | Specification |
|---|---|
| System Type | Three-Band Analog Audio Equalizer |
| Filter Topology | Multiple-Feedback Active Band-Pass |
| Filter Order | Second Order |
| Bass Frequency | 100 Hz |
| Midrange Frequency | 1 kHz |
| Treble Frequency | 10 kHz |
| Simulation Platform | LTspice |
| Mathematical Analysis | MATLAB |
| Hardware Implementation | Completed |
| Institution | IIT Madras |

## System Architecture

```mermaid
flowchart LR
    A[Audio Input] --> B[100 Hz Bass Filter]
    A --> C[1 kHz Midrange Filter]
    A --> D[10 kHz Treble Filter]
    B --> E[Bass Channel Output]
    C --> F[Midrange Channel Output]
    D --> G[Treble Channel Output]
```

## Frequency Bands

| Channel | Center Frequency | Function |
|---|---:|---|
| Bass | 100 Hz | Low-frequency selection |
| Midrange | 1 kHz | Mid-frequency selection |
| Treble | 10 kHz | High-frequency selection |

## Development Phases

### Phase 01 — Active Filter Design

Individual design and analysis of a second-order
100 Hz multiple-feedback active band-pass filter.

- Transfer function derivation using KCL
- Mathematical modelling
- Resistor and capacitor calculations
- LTspice circuit simulation
- MATLAB frequency response analysis
- Comparison of analytical and simulated results

[![Explore Phase 1](https://img.shields.io/badge/Explore-Phase_01-blue?style=for-the-badge)](Phase-01-Active-Filter-Design/)

### Phase 02 — Hardware Implementation

Collaborative development and physical implementation
of the three-band analog audio equalizer.

- Integration of three frequency-selective channels
- Complete circuit simulation
- Physical hardware implementation
- Laboratory testing
- Practical circuit evaluation

[![Explore Phase 2](https://img.shields.io/badge/Explore-Phase_02-success?style=for-the-badge)](Phase-02-Hardware-Implementation/)

## Simulation Results

### LTspice Frequency Response

![LTspice Frequency Response](Phase-01-Active-Filter-Design/Results/LTspice-Center-Frequency.png)

*Simulated frequency response of the 100 Hz
multiple-feedback active band-pass filter.*

### MATLAB Validation

![MATLAB Frequency Response](Phase-01-Active-Filter-Design/Results/MATLAB-Bandwidth-Analysis.png)

*Analytical magnitude response and bandwidth
evaluation using MATLAB.*

## Engineering Results

The following results correspond to the individual
100 Hz active filter developed during Phase 1.

| Performance Parameter | Target | Achieved |
|---|---:|---:|
| Center Frequency | 100 Hz | 100.19 Hz |
| Peak Gain | 6.02 dB | 6.03 dB |
| Bandwidth | 50 Hz | ~49.97 Hz |
| Quality Factor | 2 | ~2 |
| LTspice Center Frequency Error | — | 0.19% |

The mathematical model and circuit simulation
demonstrated close agreement with the design
specifications.

The values above represent analytical and simulation
results, rather than physical hardware measurements.

## Engineering Development Workflow

```mermaid
flowchart TD
    A[Design Specifications] --> B[Mathematical Modelling]
    B --> C[Component Selection]
    C --> D[LTspice Simulation]
    B --> E[MATLAB Validation]
    D --> F[Performance Evaluation]
    E --> F
    F --> G[Three-Band System Integration]
    G --> H[Hardware Implementation]
    H --> I[Laboratory Testing]
```

## Tools and Technologies

| Category | Technology |
|---|---|
| Circuit Simulation | LTspice |
| Mathematical Computing | MATLAB |
| Software Toolbox | Control System Toolbox |
| Circuit Design | Analog Electronics |
| Active Components | Operational Amplifiers |
| Circuit Analysis | Kirchhoff's Current Law |
| Frequency Analysis | Bode Plot Analysis |
| Hardware | Physical Circuit Prototyping |

## Technical Skills

- Analog Circuit Design
- Active Filter Design
- Operational Amplifier Circuits
- Mathematical Modelling
- Transfer Function Derivation
- Frequency Domain Analysis
- Circuit Simulation
- Component Selection
- System Integration
- Hardware Prototyping
- Laboratory Testing
- Technical Documentation

## Repository Structure

```text
Three-Band-Analog-Audio-Equalizer/
│
├── Phase-01-Active-Filter-Design/
│   ├── MATLAB/
│   ├── Results/
│   ├── LTspice Simulation Files
│   ├── Technical Report
│   └── README.md
│
├── Phase-02-Hardware-Implementation/
│   ├── Integrated Circuit Schematic
│   ├── Technical Report
│   └── README.md
│
└── README.md
```

## Project Documentation

### Phase 1 — Design and Simulation

[![Design Report](https://img.shields.io/badge/Phase_01-Design_Report-red?style=for-the-badge)](Phase-01-Active-Filter-Design/Active%20Bandpass%20Filter%20Design%20Report.pdf)

[![MATLAB Code](https://img.shields.io/badge/MATLAB-Source_Code-orange?style=for-the-badge)](Phase-01-Active-Filter-Design/MATLAB/Bandpass-Filter-Analysis.m)

[![LTspice Circuit](https://img.shields.io/badge/LTspice-Circuit_Schematic-blue?style=for-the-badge)](Phase-01-Active-Filter-Design/100Hz-Bandpass-Filter.asc)

### Phase 2 — System Integration and Hardware

[![Hardware Report](https://img.shields.io/badge/Phase_02-Hardware_Report-red?style=for-the-badge)](Phase-02-Hardware-Implementation/Three-Band-Equalizer-Design-Report.pdf)

[![Integrated Circuit](https://img.shields.io/badge/LTspice-Integrated_Circuit-blue?style=for-the-badge)](Phase-02-Hardware-Implementation/Three-Band-Equalizer-Circuit.asc)

## Applications

- Analog audio equalization
- Audio signal processing
- Frequency-selective amplification
- Analog signal conditioning
- Audio engineering systems
- Active filter development

## Future Improvements

- PCB-based circuit implementation
- Adjustable frequency-band gain control
- Component tolerance analysis
- Noise and distortion characterization
- Detailed experimental performance evaluation
- Compact hardware integration

## Author

**Sahil Raj**

Electronic Systems  
Indian Institute of Technology Madras, India

[![GitHub](https://img.shields.io/badge/GitHub-sahilrajkhurana-181717?style=for-the-badge&logo=github)](https://github.com/sahilrajkhurana)

## Academic Acknowledgement

Developed as part of the Electronic Systems
Diploma Project (EE3999) at the Indian Institute
of Technology Madras.

Phase 1 represents my individual contribution
to the active filter design, while Phase 2
represents collaborative system integration
and hardware implementation.

---

[Back to Top](#three-band-analog-audio-equalizer)

