## Feedback Devices for Servo Control


### Overview

Feedback devices provide the position, velocity, or current measurements that close the control loops introduced under Field-Oriented Control Basics and applied throughout the servo motor architectures surveyed under Servo Motor Construction and Types. The choice of feedback device directly determines achievable positioning resolution, dynamic bandwidth, absolute versus relative position knowledge at power-up, and robustness to environmental conditions. This document develops the principal feedback device technologies, their signal characteristics, and selection trade-offs in greater depth.

### Incremental Optical Encoders

**Key Points**

- Consist of a rotating disk with alternating transparent/opaque (or reflective/non-reflective) segments, an LED light source, and a photodetector array; rotation produces a quadrature pulse train (two channels, A and B, offset 90° electrically) whose edge count and relative phase indicate incremental position change and direction of rotation.
- **Resolution** is determined by the number of line pairs per revolution on the disk, further multiplied by quadrature edge-counting (4x decoding of the A/B channel edges is standard), yielding effective resolution several times the raw line count.
- Provides only **relative** position information: absolute position is unknown at power-up and must be established via a homing routine (referencing a mechanical limit switch, a dedicated index/marker pulse on the encoder disk, or a known hard-stop position) — directly analogous to the homing requirement discussed for open-loop stepper systems under Open-Loop vs Closed-Loop Stepper Control, though here providing continuous rather than step-count-only position tracking once referenced.
- An additional **index (Z) pulse**, occurring once per revolution, provides a repeatable reference marker useful for homing accuracy and for detecting cumulative pulse-count drift over many revolutions due to electrical noise or missed edges.
- Lower cost and simpler interfacing than absolute encoders, remaining the most common feedback choice where a homing sequence at startup is acceptable.

### Absolute Encoders

**Key Points**

- Provide a unique digital code representing rotor position immediately upon power-up, without requiring any homing motion — achieved via multiple concentric tracks (in optical designs) each representing a bit of a Gray-code or binary position word, or via magnetic/inductive sensing of a uniquely patterned rotor element.
- **Single-turn absolute encoders** report absolute position within one mechanical revolution only; **multi-turn absolute encoders** additionally track and report the cumulative number of revolutions (via a geared or battery/capacitor-backed counting mechanism, or increasingly via multi-layer magnetic sensing schemes avoiding battery backup entirely), providing full absolute position across a multi-revolution range such as a lead-screw-driven linear axis.
- Typically communicate position via a serial digital protocol (e.g., BiSS, EnDat, Hiperface DSL, or manufacturer-specific protocols) rather than simple parallel quadrature pulses, given the larger data payload of a full absolute position word relative to simple incremental pulse counting.
- Higher cost than incremental encoders, but eliminate the need for homing routines and the associated downtime, safety considerations (uncontrolled motion during homing), and cycle-time impact in applications where these matter.

### Resolvers

**Key Points**

- An electromechanical rotary transformer: a rotor-mounted primary winding is excited with an AC reference signal, and two stator-mounted secondary windings (physically offset 90° from each other) pick up induced signals whose relative amplitudes vary as sine and cosine functions of rotor angle, from which absolute angular position within one revolution can be computed (typically via a dedicated resolver-to-digital converter, R/DC, IC).
- Because the position information is encoded in the ratio of two continuously available analog signal amplitudes (rather than a pulse count or accumulated digital state), a resolver provides genuinely **absolute** position within one revolution at every instant, robust to power interruption without any battery backup or multi-turn tracking mechanism required for single-turn applications.
- Valued for exceptional ruggedness relative to optical encoders: no light source or photodetector to degrade with contamination, vibration, or extreme temperature, making resolvers a standard choice in aerospace, military, automotive, and heavy industrial servo applications operating in harsh environments.
- Requires more complex signal-conditioning electronics (excitation signal generation and R/DC conversion) than a digital encoder's direct pulse or serial digital output, and generally offers somewhat lower native resolution than a high-end optical or magnetic absolute encoder, though adequate for the great majority of industrial servo applications.

### Diagram: Feedback Device Signal Comparison

```mermaid
flowchart TD
    A[Feedback Device] --> B[Incremental Encoder]
    A --> C[Absolute Encoder]
    A --> D[Resolver]
    B --> E["Quadrature A/B Pulses<br/>+ Index Z Pulse<br/>Relative Position, Needs Homing"]
    C --> F["Digital Serial Position Word<br/>Absolute at Power-Up<br/>Single or Multi-Turn"]
    D --> G["Analog Sine/Cosine Signals<br/>Absolute Within One Revolution<br/>Rugged, Needs R/DC Conversion"]
```

### Magnetic Encoders

**Key Points**

- Use a magnetized ring or disk (multi-pole magnet pattern) sensed by Hall-effect or magnetoresistive sensor elements, rather than the optical light/photodetector mechanism of conventional encoders — conceptually related to the Hall-effect rotor sensing described under Hall Effect and Sensorless Commutation, but here providing much higher-resolution continuous position output rather than coarse six-sector commutation states.
- Generally more tolerant of dust, oil, and moisture contamination than optical encoders, since magnetic sensing does not depend on an unobstructed light path, making magnetic encoders attractive for harsh industrial or outdoor servo applications where optical encoder reliability would be a concern.
- Modern magnetic encoder ICs can achieve resolution competitive with mid-range optical encoders while offering both incremental and absolute (single-turn, and increasingly multi-turn via integrated magnetic multi-turn sensing) output options in a compact, low-cost package, driving increasing adoption in cost- and size-sensitive servo applications.

### Tachometers (Velocity Feedback)

**Key Points**

- A tachometer (typically a small DC or AC generator mechanically coupled to the motor shaft) produces an output voltage proportional to shaft angular velocity directly, rather than position, historically used as the velocity feedback element in analog servo systems predating widespread digital position-encoder-based velocity derivation.
- In modern digital servo systems, velocity feedback is more commonly derived computationally by differentiating position feedback from an encoder or resolver over successive control cycles, rather than using a dedicated tachometer, reducing feedback device count and cost — dedicated tachometers persist primarily in legacy systems or specific applications valuing a directly measured (rather than differentiated) velocity signal with distinct noise characteristics.

### Interface and Communication Considerations

**Key Points**

- **Analog quadrature (A/B/Z)**: simple, low-latency, widely supported interface for incremental encoders, susceptible to noise on long cable runs without differential (line-driver) signaling.
- **Differential line-driver signaling** (e.g., RS-422-style): commonly used for encoder signal transmission over longer cable runs in industrial environments, improving noise immunity relative to single-ended signaling.
- **Serial absolute protocols** (BiSS, EnDat, Hiperface, SSI, and others): provide the higher-bandwidth digital communication needed for absolute position words, often supporting additional diagnostic data (temperature, error flags, multi-turn count) alongside position, at the cost of protocol-specific interfacing hardware/firmware on the servo drive side.
- Communication latency and update rate directly affect achievable servo control loop bandwidth (per the cascaded loop structure discussed under Field-Oriented Control Basics), making feedback device interface bandwidth a relevant selection criterion for high-dynamic-performance servo applications.

### Comparison Table

| Characteristic | Incremental Optical Encoder | Absolute Encoder | Resolver | Magnetic Encoder |
| --- | --- | --- | --- | --- |
| Absolute position at power-up | No (requires homing) | Yes | Yes (single-turn native) | Yes (increasingly common) |
| Environmental ruggedness | Moderate (light path sensitive) | Moderate to high (design-dependent) | Highest | High |
| Typical resolution | High | High to very high | Moderate | Moderate to high |
| Relative cost | Lowest | Higher | Moderate-high | Low-moderate |
| Interface complexity | Simple (quadrature) | Moderate-high (serial digital) | Moderate (analog + R/DC conversion) | Simple to moderate |
| Multi-turn capability | Via external counting only | Native (multi-turn variants) | Requires external counting (single-turn native) | Increasingly native |

### Selection Guidance

**Key Points**

- Choose **incremental optical encoders** where cost sensitivity favors the simplest interface and a homing routine at startup is operationally acceptable.
- Choose **absolute encoders** where eliminating homing downtime, avoiding uncontrolled homing motion for safety reasons, or requiring immediate valid position knowledge after a power interruption are priorities.
- Choose **resolvers** for harsh-environment applications (extreme temperature, vibration, contamination) where ruggedness outweighs the added signal-conditioning complexity and generally lower native resolution relative to digital encoders.
- Choose **magnetic encoders** where contamination tolerance, compact size, and cost efficiency are priorities, particularly as modern magnetic encoder resolution increasingly approaches optical encoder performance.
- Match feedback device communication interface and update rate to the servo control loop's required bandwidth, particularly for high-dynamic-performance applications where feedback latency directly limits achievable closed-loop response.

**Related Topics**

- Servo Motor Construction and Types
- Field-Oriented Control Basics
- Hall Effect and Sensorless Commutation
- Open-Loop vs Closed-Loop Stepper Control
- Permanent Magnet Synchronous Motors
- Serial Absolute Encoder Communication Protocols