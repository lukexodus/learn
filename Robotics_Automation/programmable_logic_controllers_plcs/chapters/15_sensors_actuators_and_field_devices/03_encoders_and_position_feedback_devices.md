## Encoders and Position Feedback Devices


### Overview

A position feedback device converts mechanical motion (rotation or linear travel) into an electrical signal that a Programmable Logic Controller (PLC) or motion controller can interpret. Encoders are the most common such devices. They report position, direction, and speed, enabling closed-loop control of servo axes, conveyors, positioning tables, cut-to-length machines, and robotic joints.

Other feedback devices covered here include resolvers, potentiometers, linear variable differential transformers (LVDTs), magnetostrictive transducers, and linear scales.

**Key Points**

- An encoder measures **displacement**; velocity and acceleration are derived by differentiating position over time.
- The choice between incremental and absolute encoding determines whether homing is required after power-up.
- Resolution, accuracy, and repeatability are distinct specifications and must not be confused.
- The interface (pulse, analog, fieldbus, or serial) must match the PLC input hardware and scan-time requirements.

### Classification of Feedback Devices

```mermaid
flowchart TD
    A[Position Feedback Devices] --> B[Rotary]
    A --> C[Linear]
    B --> B1[Incremental Encoder]
    B --> B2[Absolute Encoder]
    B --> B3[Resolver]
    B --> B4[Potentiometer]
    B2 --> B2a[Single-turn]
    B2 --> B2b[Multi-turn]
    C --> C1[Linear Scale / Linear Encoder]
    C --> C2[Magnetostrictive Transducer]
    C --> C3[LVDT]
    C --> C4[Linear Potentiometer]
    B1 --> B1a[Optical]
    B1 --> B1b[Magnetic]
    B1 --> B1c[Capacitive / Inductive]
```

### Encoder Sensing Technologies

#### Optical

A light source (typically an LED) shines through a patterned disk onto a photodetector array. The disk carries alternating transparent and opaque segments. As it rotates, the detector produces pulses. Optical encoders offer high resolution and accuracy but are sensitive to dust, oil, condensation, shock, and vibration.

#### Magnetic

A magnetized wheel or ring rotates near Hall-effect or magnetoresistive sensors. Magnetic encoders tolerate dirt, moisture, and vibration better than optical types, though [Inference] their typical accuracy is lower than that of high-end optical units and they can be affected by strong external magnetic fields.

#### Inductive and Capacitive

These use coil or electrode patterns to detect rotor position. They are robust against contamination and are common in compact servo motors and industrial-grade absolute encoders.

### Incremental Encoders

#### Operating Principle

An incremental encoder generates a fixed number of pulses per revolution (PPR). The controller counts pulses to determine relative position. It has no knowledge of absolute position after power loss, so a **homing** routine is required at start-up.

#### Signal Channels

- **Channel A and Channel B:** Two square-wave signals phase-shifted by 90 electrical degrees (quadrature). The phase relationship reveals direction: if A leads B, rotation is in one direction; if B leads A, it is in the other.
- **Channel Z (index or marker):** One pulse per revolution, used as a reference for homing.
- **Complement signals (/A, /B, /Z):** Present on differential (RS-422 line driver) outputs for noise immunity.

```mermaid
sequenceDiagram
    participant A as Channel A
    participant B as Channel B
    Note over A,B: Forward rotation: A leads B by 90 degrees
    A->>A: Rising edge
    B->>B: Rising edge (90 degrees later)
    A->>A: Falling edge
    B->>B: Falling edge
    Note over A,B: Reverse rotation: B leads A
```

#### Quadrature Decoding and Resolution Multiplication

Counting every edge of both channels multiplies the effective resolution:

| Decoding mode | Counts per encoder cycle | Effective counts per revolution |
| --- | --- | --- |
| 1x | 1 (one edge of A) | PPR |
| 2x | 2 (both edges of A) | 2 × PPR |
| 4x | 4 (both edges of A and B) | 4 × PPR |

$$\text{Counts per revolution} = M \cdot PPR$$

where $M$ is the decoding multiplier (1, 2, or 4).

**Example**

An encoder rated 1024 PPR read in 4x mode produces:

$$4 \cdot 1024 = 4096\ \text{counts per revolution}$$

The angular resolution is:

$$\Delta\theta = \frac{360^\circ}{4096} \approx 0.088^\circ$$

#### Output Circuits

| Output type | Description | Typical use |
| --- | --- | --- |
| Open collector (NPN or PNP) | Simple transistor output | Short cable runs, low frequency |
| Push-pull (HTL) | Voltage swing near supply (for example 10-30 V) | Standard 24 V PLC inputs |
| TTL / RS-422 line driver | 5 V differential pair | Long cables, high speed, noise-prone environments |
| Sine/cosine (1 Vpp) | Analog sinusoidal signals | Interpolation for very high resolution |

#### Speed Calculation

Speed can be obtained by counting pulses over a fixed gate time (frequency method) or by measuring the time between pulses (period method).

$$n\ (\text{RPM}) = \frac{f_{pulse} \cdot 60}{PPR \cdot M}$$

**Example**

A 1000 PPR encoder read in 4x mode delivers a count rate of 40,000 counts/s. The speed is:

$$n = \frac{40000 \cdot 60}{1000 \cdot 4} = 600\ \text{RPM}$$

The frequency method works well at high speed; the period method gives better resolution at low speed. [Inference] Many applications combine both approaches.

#### Maximum Input Frequency

The pulse frequency at maximum speed must not exceed the input capability of the counter. The required frequency is:

$$f_{max} = \frac{n_{max}}{60} \cdot PPR \cdot M$$

Standard PLC digital inputs handle only a few kHz at best, so encoders operating at higher frequencies require a **high-speed counter (HSC)** module or dedicated onboard HSC inputs.

### Absolute Encoders

#### Operating Principle

An absolute encoder outputs a unique digital code for every shaft position. Position is available immediately at power-up with no homing.

#### Single-Turn vs. Multi-Turn

- **Single-turn:** Unique codes within one revolution (0 to 360 degrees). The position repeats every revolution.
- **Multi-turn:** Also tracks the number of revolutions, using gear-stage discs or battery-backed or energy-harvesting (Wiegand) counters. Total range is:

$$N_{positions} = 2^{b_{ST}} \cdot 2^{b_{MT}}$$

where $b_{ST}$ is the single-turn bit count and $b_{MT}$ is the multi-turn bit count.

**Example**

A 13-bit single-turn, 12-bit multi-turn encoder provides $2^{13} = 8192$ positions per revolution over $2^{12} = 4096$ revolutions, for a total of $2^{25} = 33{,}554{,}432$ unique positions.

#### Coding Schemes

- **Binary:** Straightforward, but multiple bits may change simultaneously, which can produce transient errors if read during a transition.
- **Gray code:** Only one bit changes between adjacent positions, which prevents large transient read errors. Conversion to binary is required in the PLC.

Gray-to-binary conversion:

$$b_{n-1} = g_{n-1}, \qquad b_i = b_{i+1} \oplus g_i$$

where $g$ are the Gray bits and $b$ the binary bits (with $b_{n-1}$ the most significant bit).

**Example**

Convert the 4-bit Gray code 1101 to binary:

- $b_3 = 1$
- $b_2 = b_3 \oplus g_2 = 1 \oplus 1 = 0$
- $b_1 = b_2 \oplus g_1 = 0 \oplus 0 = 0$
- $b_0 = b_1 \oplus g_0 = 0 \oplus 1 = 1$

Result: binary 1001 (decimal 9).

#### Communication Interfaces

| Interface | Type | Notes |
| --- | --- | --- |
| Parallel | Bit-per-wire | Simple, but many conductors and short distances |
| SSI (Synchronous Serial Interface) | Clocked serial, RS-422 | Point-to-point, widely used, PLC needs SSI module |
| BiSS-C | Open bidirectional serial | High speed, supports diagnostics |
| EnDat | Proprietary serial (Heidenhain) | High resolution, bidirectional |
| Analog (4-20 mA, 0-10 V) | Proportional to position | Low resolution, simple wiring |
| Fieldbus (PROFIBUS, PROFINET, EtherNet/IP, EtherCAT, CANopen, Modbus, IO-Link) | Networked | Position delivered as a process value; supports parameterization |

Supported profiles, fieldbus versions, and update rates vary by manufacturer and model; consult the datasheet.

### Incremental vs. Absolute Comparison

| Property | Incremental | Absolute |
| --- | --- | --- |
| Position at power-up | Lost, homing required | Retained |
| Output | Pulse trains | Digital code or fieldbus value |
| Complexity and cost | Lower | Higher |
| Typical PLC interface | High-speed counter | SSI, fieldbus, or analog input |
| Response to power loss during motion | Position lost | Position preserved |
| Best suited for | Speed measurement, simple positioning | Position-critical, safety-related, or rarely homed axes |

### Encoder Specifications

- **Resolution:** The smallest position increment the device can report (counts or bits per revolution).
- **Accuracy:** The maximum deviation between reported and true position, often stated in arc-minutes or arc-seconds. High resolution does not guarantee high accuracy.
- **Repeatability:** The ability to report the same value when returning to the same position.
- **Maximum speed and frequency:** Mechanical (RPM) and electrical (kHz) limits.
- **Shaft type:** Solid shaft, hollow (through) shaft, or blind hollow shaft.
- **Mounting:** Flange, servo clamp, or foot mount; couplings compensate for misalignment.
- **Ingress protection:** IP rating (for example IP65 or IP67).
- **Supply voltage:** Commonly 5 V DC or 10-30 V DC.

### Other Position Feedback Devices

#### Resolvers

A resolver is an electromagnetic rotary transformer. An excitation signal is applied to the rotor winding, and two stator windings output sine and cosine signals whose amplitudes depend on the shaft angle $\theta$:

$$V_{sin} = V_0 \sin(\omega t)\sin\theta, \qquad V_{cos} = V_0 \sin(\omega t)\cos\theta$$

A resolver-to-digital converter (RDC) recovers the angle. Resolvers are extremely rugged, tolerate high temperature, shock, and vibration, and are common in harsh environments. They are analog devices with no internal electronics.

#### Potentiometers

A resistive track with a wiper produces a voltage proportional to position (rotary or linear). They are inexpensive but subject to wear, so they are suited to low-cycle or non-critical uses.

#### LVDT (Linear Variable Differential Transformer)

An LVDT has a primary coil, two secondary coils, and a movable ferromagnetic core. Core displacement changes the differential output of the secondaries, giving a voltage proportional to linear position. Advantages include contactless operation, high reliability, and near-infinite resolution, with a limited stroke range.

#### Magnetostrictive Linear Transducers

A current pulse travels along a waveguide and interacts with the magnetic field of a movable magnet, producing a torsional strain pulse. The time of flight between the interrogation pulse and the returning strain pulse gives the magnet position:

$$x = v_{wave} \cdot \Delta t$$

Common in hydraulic cylinders and long-stroke applications, with outputs such as analog, SSI, or fieldbus.

#### Linear Scales

Linear optical or magnetic scales read a graduated strip along an axis, giving direct measurement of linear position with high accuracy, independent of mechanical transmission errors such as backlash or screw pitch error.

### Converting Counts to Engineering Units

For a linear axis driven through a leadscrew or belt:

$$\text{Distance per count} = \frac{\text{Travel per revolution}}{M \cdot PPR}$$

**Example**

A leadscrew with 5 mm pitch is driven directly by a 1000 PPR encoder read at 4x:

$$\frac{5\ \text{mm}}{4000\ \text{counts}} = 0.00125\ \text{mm/count}$$

A count value of 32,000 corresponds to $32000 \cdot 0.00125 = 40\ \text{mm}$ of travel from the reference point.

### PLC Integration

#### Signal Path

```mermaid
flowchart LR
    E[Encoder] --> W[Shielded Cable]
    W --> H{Interface type}
    H -- Incremental A/B/Z --> C[High-Speed Counter Input]
    H -- SSI / BiSS --> S[SSI / Serial Module]
    H -- Fieldbus --> F[Network Interface]
    H -- Analog --> A[Analog Input Module]
    C --> P[PLC CPU]
    S --> P
    F --> P
    A --> P
    P --> L[Scaling, Homing, Control Logic]
```

#### High-Speed Counter Configuration Checklist

- Select the counting mode (quadrature 1x, 2x, or 4x, or pulse/direction, or up/down).
- Assign the physical inputs for A, B, and Z.
- Configure input filters, since excessive filtering will drop pulses at high frequency and insufficient filtering passes noise.
- Set the preset or reset behavior (for example, reset on the Z pulse or on a home switch).
- Configure compare or limit values to trigger hardware outputs independent of the scan cycle.
- Verify the counter's maximum frequency against $f_{max}$.

#### Why Scan Time Matters

Ordinary program logic reads inputs once per scan, so a pulse train at kHz rates is missed. Hardware counters accumulate pulses independently of the scan; the program only reads the accumulated value. For fast position triggering, use hardware compare outputs or interrupt/motion functions rather than scan-based comparisons.

#### Structured Text Example: Position Scaling and Homing

The following example (IEC 61131-3) converts a raw counter value into millimeters and applies a home offset. Function block names and counter access differ between vendors, so treat the counter input as a generic `DINT` value supplied by the vendor's HSC interface.

```iec61131
PROGRAM EncoderPosition
VAR
    // From high-speed counter (vendor-specific mapping)
    HSC_Count        : DINT;

    // Configuration
    PPR              : REAL := 1000.0;
    Multiplier       : REAL := 4.0;
    Pitch_mm         : REAL := 5.0;

    // Homing
    HomeSensor       : BOOL;
    HomeSensor_prev  : BOOL;
    HomeOffsetCount  : DINT := 0;
    IsHomed          : BOOL := FALSE;

    // Results
    Position_mm      : REAL;
    MMperCount       : REAL;
END_VAR

MMperCount := Pitch_mm / (PPR * Multiplier);

// Capture the count at the rising edge of the home sensor
IF HomeSensor AND NOT HomeSensor_prev THEN
    HomeOffsetCount := HSC_Count;
    IsHomed := TRUE;
END_IF;
HomeSensor_prev := HomeSensor;

// Position relative to home
IF IsHomed THEN
    Position_mm := DINT_TO_REAL(HSC_Count - HomeOffsetCount) * MMperCount;
ELSE
    Position_mm := 0.0;
END_IF;
END_PROGRAM
```

Rising-edge capture in program logic is subject to scan-time latency. For high precision homing, capture the count in hardware (for example, latch on the Z pulse) where the platform supports it.

#### Structured Text Example: Gray to Binary Conversion

```iec61131
FUNCTION GrayToBinary : DWORD
VAR_INPUT
    Gray : DWORD;
END_VAR
VAR
    Mask : DWORD;
    Bin  : DWORD;
END_VAR

Bin := Gray;
Mask := SHR(Gray, 1);
WHILE Mask <> 0 DO
    Bin := Bin XOR Mask;
    Mask := SHR(Mask, 1);
END_WHILE;
GrayToBinary := Bin;
END_FUNCTION
```

**Example**

Input `2#1101` yields `2#1001` (decimal 9), matching the manual conversion shown earlier.

### Installation and Wiring Best Practices

- Use **shielded twisted-pair cable** and ground the shield according to the manufacturer's recommendation (commonly at one end or at both ends via a proper termination; follow the datasheet).
- Keep encoder cables separated from motor, VFD output, and power cables.
- Use **differential (RS-422 or HTL differential)** signaling for long distances and noisy environments.
- Use **flexible couplings** on shaft-mounted encoders to absorb misalignment and axial play; rigid mounting can damage bearings.
- Observe cable length limits, which depend on signal type, frequency, and supply voltage drop.
- Confirm supply voltage at the encoder terminals, not only at the source.
- Avoid mechanical shock on the shaft, particularly for optical encoders.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Lost or extra counts | Electrical noise, poor grounding, filter too slow | Shield termination, cable routing, differential signaling |
| Position drifts over time | Missed pulses, coupling slip, exceeding max frequency | Verify $f_{max}$, coupling set screws |
| Counts in wrong direction | A and B channels swapped | Swap A and B, or invert direction in configuration |
| No Z pulse or inconsistent homing | Index wiring or filter | Scope the Z channel, confirm HSC index configuration |
| Erratic absolute value | Wrong Gray/binary handling, bit-order or bit-length mismatch | Verify code format, resolution, and interface settings |
| Multi-turn position lost after power cycle | Battery or energy-harvesting counter fault | Check the multi-turn counter power source |
| Encoder communication fault | Cable damage, termination, or address mismatch | Check the network configuration and cabling |

### Selection Guidelines

```mermaid
flowchart TD
    A[Need position feedback] --> B{Position needed at power-up without homing?}
    B -- Yes --> C{More than one revolution of travel?}
    C -- Yes --> D[Multi-turn absolute encoder]
    C -- No --> E[Single-turn absolute encoder]
    B -- No --> F{Speed or relative position only?}
    F -- Yes --> G[Incremental encoder]
    F -- No --> H{Harsh environment, high temperature or shock?}
    H -- Yes --> I[Resolver or magnetic / inductive encoder]
    H -- No --> G
    D --> J{Long stroke linear?}
    J -- Yes --> K[Magnetostrictive transducer or linear scale]
```

**Key Points**

- Use incremental encoders when cost matters and homing is acceptable.
- Use absolute encoders when re-homing is impractical, or when position integrity after power loss is essential.
- Match output type and interface to the PLC input hardware, and calculate the maximum pulse frequency before choosing the counter input.
- For safety-related position monitoring, use encoders certified for the required safety integrity level, with safety-rated evaluation. Standard encoders are not suitable for safety functions.

### Conclusion

Encoders and related feedback devices close the loop between mechanical motion and PLC control logic. Incremental encoders deliver pulse trains that are counted by high-speed counters and require homing. Absolute encoders report unique positions through serial or fieldbus interfaces and retain position without power. Resolvers, LVDTs, magnetostrictive transducers, and linear scales serve specialized needs such as harsh environments and long linear strokes. Correct results depend on matching resolution, accuracy, signal type, and frequency limits to the application, wiring the device for noise immunity, and scaling counts to engineering units in the PLC.

**Related Topics**

- High-speed counter (HSC) configuration on specific PLC platforms
- Servo drives and closed-loop motion control
- Homing sequences and reference-marking strategies
- Fieldbus protocols for encoders (PROFINET, EtherCAT, EtherNet/IP, IO-Link)
- Functional safety encoders and safe position monitoring
- Signal conditioning, filtering, and noise immunity
- Hall-effect and magnetic sensors
- Motion control instructions (PLCopen motion function blocks)