# Three-Band Analog Audio Equalizer — Hardware Implementation

### Phase 02 | Electronic Systems Diploma Project | IIT Madras

![LTspice](https://img.shields.io/badge/Simulation-LTspice-red)
![Hardware](https://img.shields.io/badge/Hardware-Implemented-success)
![Domain](https://img.shields.io/badge/Domain-Analog_Electronics-blue)
![Project](https://img.shields.io/badge/Project-System_Integration-orange)

## Quick Navigation

[Overview](#project-overview) |
[Architecture](#system-architecture) |
[Simulation](#ltspice-simulation) |
[Hardware](#hardware-implementation) |
[Contributions](#individual-contribution) |
[Documentation](#project-documentation)

## Project Resources

[![Project Report](https://img.shields.io/badge/Project_Report-PDF-red?style=for-the-badge)](Three-Band-Equalizer-Design-Report.pdf)

[![LTspice Circuit](https://img.shields.io/badge/LTspice-Circuit-orange?style=for-the-badge)](Three-Band-Equalizer-Circuit.asc)


---

[Phase 1 — Active Filter Design](../Phase-01-Active-Filter-Design/) |
[Main Project](../README.md)

---

## Project Overview

This phase focuses on the system integration, circuit
simulation, and physical hardware implementation of a
three-band analog audio equalizer.

Building upon the individual active filter designs
developed during Phase 1, the frequency-selective
circuits were integrated into a complete audio
equalizer system.

The project was implemented in the electronics
laboratory at IIT Madras as part of the Electronic
Systems Diploma Project (EE3999).

## Objectives

- Integrate individual active filter circuits.
- Develop a complete three-band audio equalizer.
- Simulate the integrated circuit using LTspice.
- Implement the circuit using physical electronic components.
- Investigate frequency-selective audio amplification.
- Evaluate practical circuit behaviour.
- Understand hardware implementation challenges.

## System Architecture

```mermaid
flowchart TD
    A[Audio Input] --> B[Bass Channel]
    A --> C[Midrange Channel]
    A --> D[Treble Channel]
    B --> E[Signal Combination]
    C --> E
    D --> E
    E --> F[Audio Output]
```

*Conceptual architecture of the three-band equalizer.*

## Working Principle

The audio input signal is processed through three
frequency-selective channels corresponding to bass,
midrange, and treble frequencies.

Active filter circuits provide frequency-dependent
amplification and attenuation.

The processed signals are combined to obtain the
equalized audio output.

This architecture enables frequency-selective
modification of the audio signal.

## Phase 1 to Phase 2 Development

| Phase 1 | Phase 2 |
|---|---|
| Mathematical modelling | System integration |
| Transfer function derivation | Complete circuit design |
| Individual active filter design | Multichannel integration |
| Component calculations | Physical component implementation |
| LTspice and MATLAB analysis | Integrated circuit simulation |
| Theoretical validation | Hardware prototyping |

[View Phase 1 — Active Filter Design](../Phase-01-Active-Filter-Design/)

## LTspice Simulation

The integrated equalizer circuit was developed
and simulated using LTspice.

The simulation provides a platform for analysing
the combined frequency response and interactions
between individual filter channels.

### Integrated Circuit Schematic

![Three-Band Equalizer Schematic](Results/Three-Band-Equalizer-Schematic.png)

*LTspice schematic of the three-band active filter system.*

| Channel | Center Frequency |
|---|---:|
| Bass | 100 Hz |
| Midrange | 1 kHz |
| Treble | 10 kHz |

[View LTspice Source File](Three-Band-Equalizer-Circuit.asc)


### Simulation File

[View Complete LTspice Circuit](Three-Band-Equalizer-Circuit.asc)

## Hardware Implementation

The three-band analog audio equalizer was physically
implemented in the electronics laboratory.

The hardware implementation involved integrating
the individual filter circuits using physical
electronic components.

This development stage provided practical experience
in translating theoretical circuit designs and
simulation models into a functional hardware prototype.

### Hardware Prototype

![Hardware Prototype](Hardware/Breadboard-Prototype.jpg)

*Physical implementation of the three-band analog audio equalizer.*

### Experimental Setup

![Experimental Setup](Hardware/Complete-Equalizer.jpg)

*Setup for hardware testing.*


## Engineering Considerations

The practical implementation involved consideration
of several non-ideal circuit characteristics:

- Resistor and capacitor tolerances
- Operational amplifier limitations
- Electrical noise
- Power supply stability
- Circuit interconnections
- Frequency response variations
- Differences between theoretical and practical behaviour

## Individual Contribution

My individual contribution during Phase 1 focused
on the design and simulation of the 100 Hz
multiple-feedback active band-pass filter.

The filter was subsequently incorporated into
the group equalizer project during Phase 2.

I also participated in the laboratory hardware
implementation of the integrated equalizer system.

## Engineering Outcomes

- Integrated individual frequency-selective filter designs.
- Developed a complete three-band equalizer circuit.
- Simulated the integrated system using LTspice.
- Implemented a physical hardware prototype.
- Gained practical experience in analog system integration.
- Connected theoretical circuit design with hardware development.

## Tools and Technologies

- LTspice
- MATLAB — Phase 1 analysis
- Analog Electronics
- Operational Amplifiers
- Active Filters
- Audio Signal Processing
- Frequency Domain Analysis
- Hardware Prototyping
- System Integration
- Circuit Simulation

## Applications

- Audio equalization systems
- Analog audio processing
- Sound engineering
- Audio amplification systems
- Frequency-selective signal conditioning
- Consumer audio electronics

## Future Improvements

- PCB-based circuit implementation
- Component tolerance analysis
- Noise reduction and improved circuit layout
- Quantitative frequency response characterization
- Total harmonic distortion analysis
- Improved gain control
- Enclosure design

## Project Documentation

[View Complete Phase 2 Design Report](Three-Band-Equalizer-Design-Report.pdf)

## Conclusion

This project demonstrates the transition from
mathematical modelling and active filter design
to integrated analog circuit simulation and
physical hardware implementation.

The project provided practical engineering
experience in analog electronics, audio signal
processing, system integration, and hardware
prototyping.

## Author

**Sahil Raj**

Electronics Systems

Indian Institute of Technology Madras, India

## Acknowledgement

Developed as part of the Electronic Systems
Diploma Project (EE3999) at IIT Madras.

Phase 2 was completed as a collaborative group
project by Group 13.

This repository documents my individual
contributions and the collaborative system
development process.
