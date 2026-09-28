## Incremental and Absolute Encoders

### Definition and Role in Motion Feedback

Rotary and linear encoders are sensing devices that convert mechanical position or motion into an electrical signal, providing the position, velocity, and/or direction feedback required for closed-loop control of actuators, servo motors, and precision motion systems. Encoders are broadly divided into two fundamental categories — incremental and absolute — distinguished by whether the output signal represents relative motion from an arbitrary starting point or a unique, self-contained position value at every point in the encoder's range.

### Incremental Encoders

**Operating Principle**

An incremental encoder generates a pulse train as it moves, with each pulse (or pulse edge) representing a fixed increment of displacement (angular or linear). Position is determined not by reading the signal directly, but by counting pulses from a known reference (home) position using an external counter circuit or controller.

**Signal Structure**

- **Single-Channel Output**: Provides only a pulse count, sufficient for measuring speed or displacement magnitude but not direction of motion.
- **Quadrature (Two-Channel, A/B) Output**: The most common incremental encoder configuration, providing two pulse trains (Channel A and Channel B) offset by 90 electrical degrees. The phase relationship between A and B (which channel leads the other) indicates direction of rotation, while the pulse count from either or both channels indicates displacement magnitude. Decoding all four edges of both channels (x4 decoding) yields four counts per encoder line, quadrupling the effective resolution beyond the raw line count.
- **Index (Z) Channel**: A third channel providing a single pulse once per revolution (for rotary encoders), used to establish a repeatable reference (home) position for absolute position tracking relative to that index point, and to detect/correct for any accumulated count errors over multiple revolutions.

**Resolution**

Incremental encoder resolution is specified in pulses (or lines) per revolution (PPR/LPR) for rotary types, or lines per unit length for linear types. With x4 quadrature decoding, the effective resolution in counts per revolution is four times the rated PPR (e.g., a 1000 PPR encoder yields 4000 counts per revolution with full quadrature decoding).

**Key Limitation — Loss of Position on Power Loss**

Because position is derived by counting pulses from a reference point, an incremental encoder's position information is lost whenever power is interrupted or the counting electronics are reset; the system must perform a homing (referencing) sequence — typically moving to a mechanical limit switch or the index pulse — to re-establish a known position before resuming normal operation. This is the defining practical limitation that distinguishes incremental encoders from absolute encoders in system-level design.

### Absolute Encoders

**Operating Principle**

An absolute encoder outputs a unique digital code corresponding to each distinct position within its measurement range, such that the actual position can be read directly from the output at any instant — including immediately after power-up — without requiring a homing sequence or reference to prior motion history.

**Single-Turn vs. Multi-Turn Absolute Encoders**

- **Single-Turn Absolute Encoders**: Provide a unique code for each angular position within a single 360° revolution; position beyond one full turn is not distinguished (the code repeats each revolution).
- **Multi-Turn Absolute Encoders**: Extend absolute position sensing across multiple revolutions, typically using a secondary internal gear train (mechanical multi-turn encoders) or a battery-backed/self-powered turn-counting circuit (electronic multi-turn encoders) to track and retain the number of completed revolutions in addition to the single-turn angular position, preserving true absolute position across the full multi-turn range even through power loss, depending on the specific turn-counting technology used.

**Code Patterns**

- **Binary Code**: Represents position as a standard binary number; a significant practical drawback is that multiple bits can change simultaneously at certain transitions (e.g., from 0111 to 1000), and any slight misalignment or timing skew between bit-reading sensors during such a transition can produce a large, momentarily incorrect output value.
- **Gray Code**: A binary-reflected code in which only a single bit changes between any two consecutive position values, eliminating the multi-bit transition ambiguity inherent to standard binary coding and making it the preferred code pattern for absolute encoder disk design; a decoding circuit or software routine subsequently converts the Gray code output to standard binary for use by the controller.

**Physical Sensing Technologies (Applicable to Both Incremental and Absolute Types)**

- **Optical Encoders**: Use a patterned disk (or linear scale) with alternating transparent/opaque (or reflective/non-reflective) segments, read by an LED light source and photodetector array; offer high resolution and accuracy but are sensitive to contamination (dust, oil) obscuring the optical path.
- **Magnetic Encoders**: Use a magnetized disk or scale read by Hall-effect or magnetoresistive sensors; generally offer lower maximum resolution than optical types but significantly better tolerance to dust, moisture, and contamination, along with better shock/vibration resistance.
- **Capacitive Encoders**: Sense position through changing capacitance between a rotor pattern and fixed sensor electrodes; offer good accuracy with lower power consumption than optical designs and reasonable contamination tolerance.
- **Inductive Encoders**: Use electromagnetic induction principles (similar in concept to a resolver) between a patterned rotor and fixed coil windings; robust to contamination and temperature extremes, increasingly used in demanding industrial and automotive applications.

### Communication and Interface Protocols

**Incremental Encoder Interfaces**

- Typically output raw quadrature (A/B/Z) pulse signals directly to a counter/decoder circuit, often via differential line-driver signaling (e.g., RS-422) for noise immunity over longer cable runs.

**Absolute Encoder Interfaces**

- **Parallel Output**: Each position bit is output on a dedicated wire, simple to interface but requiring a large number of conductors for high-resolution encoders — largely superseded by serial protocols in modern designs.
- **Serial Synchronous Communication (SSI)**: A widely used industrial standard for transmitting absolute position data serially using a clock and data line pair, offering good noise immunity and reduced cabling compared to parallel output.
- **Fieldbus and Industrial Network Protocols**: Modern absolute encoders increasingly communicate over industrial network protocols (e.g., PROFIBUS, PROFINET, EtherCAT, CANopen, DeviceNet), integrating position feedback directly into a plant-wide or machine-wide digital control network alongside diagnostic and configuration data.

### Selection Considerations: Incremental vs. Absolute

- **Power-Loss Position Retention**: Applications where losing position reference on power interruption would be costly, unsafe, or operationally disruptive (e.g., robotic arms, elevators, CNC machine axes) favor absolute encoders, particularly multi-turn types, to avoid a homing sequence on every power-up.
- **System Cost and Complexity**: Incremental encoders and their associated counting electronics are generally lower cost than absolute encoders of comparable resolution, making them attractive where a homing sequence at startup is acceptable (e.g., many general-purpose servo motor applications with a defined startup procedure).
- **Cabling and Interface Complexity**: Absolute encoders using serial or fieldbus protocols can reduce cabling complexity in systems with many axes compared to the multiple discrete signal lines (A, B, Z, and their differential complements) typically required per incremental encoder.
- **Resolution and Accuracy Requirements**: Both types can achieve high resolution; the choice is generally driven more by the power-loss and homing requirements described above than by an inherent resolution advantage of one type over the other, though the maximum practical resolution at a given cost point can vary by specific product family and sensing technology.

### Example

A robotic arm joint uses a multi-turn absolute magnetic encoder providing Gray-coded position data over an SSI interface, feeding a joint angle read directly by the motion controller at every power-up without requiring the arm to move through a homing sequence — critical because homing a multi-joint robotic arm at every startup would be both time-consuming and potentially unsafe if the arm's exact starting configuration relative to nearby obstacles is unknown. In contrast, a simple conveyor drive motor on the same production line uses a lower-cost incremental quadrature encoder with an index pulse, since the conveyor's control system performs a brief, safe homing sequence against a fixed reference sensor at every startup, making the incremental encoder's lower cost the more attractive trade-off for that specific application.

### Incremental vs. Absolute Encoder Decision Path

```mermaid
flowchart TD
    A[Position Feedback Required] --> B{Position Must Be Known Immediately at Power-Up?}
    B -->|Yes, without homing| C[Absolute Encoder]
    B -->|No, homing sequence acceptable| D[Incremental Encoder]
    C --> E{Motion Exceeds One Revolution?}
    E -->|Yes| F[Multi-Turn Absolute Encoder]
    E -->|No| G[Single-Turn Absolute Encoder]
    D --> H{Direction Sensing Required?}
    H -->|Yes| I[Quadrature A/B Output]
    H -->|No| J[Single-Channel Pulse Output]
    I --> K[Add Index Z Channel for Reference/Error Correction]
```

### Key Points

- Incremental encoders output relative pulse counts requiring an external counter and a homing sequence to establish absolute position; absolute encoders output a unique position code readable directly at any instant, including after power loss.
- Quadrature (A/B) signaling provides direction sensing for incremental encoders, with x4 decoding quadrupling effective resolution beyond the raw line count; the index (Z) channel provides a once-per-revolution reference.
- Absolute encoders use Gray code rather than standard binary to eliminate multi-bit transition ambiguity at position boundaries.
- Multi-turn absolute encoders extend absolute position tracking beyond a single revolution using mechanical gear trains or battery-backed/self-powered turn counting.
- Selection between incremental and absolute is driven primarily by power-loss position retention requirements, system cost, and cabling/interface complexity rather than inherent resolution differences.

**Related Topics**

- Resolver-based position sensing and comparison to encoder technologies
- SSI, EtherCAT, and other fieldbus encoder communication protocols
- Servo motor closed-loop control architecture and feedback integration
- Optical vs. magnetic encoder sensing technology trade-offs
- Homing and referencing strategies for incremental motion control systems
- Linear encoder scales and precision positioning applications