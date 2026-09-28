## Incremental and Absolute Encoders

### Overview

Encoders are electromechanical feedback devices that convert mechanical motion — rotary or linear — into an electrical signal representing position, direction, and/or speed. They are the primary feedback element for closed-loop motion control, servo positioning, and precise speed regulation in PLC-based automation systems.

### Fundamental Sensing Technologies

**Optical encoders:** A rotating disk with alternating transparent/opaque segments (or reflective/non-reflective bands) interrupts a light beam between an LED emitter and a photodetector, producing pulses as the disk rotates.

**Magnetic encoders:** A rotating element with alternating magnetic poles (or a magnetized track) passes a Hall-effect or magnetoresistive sensor, generating a signal as poles pass. More tolerant of dust, moisture, and vibration than optical designs, though [Inference] typically offering somewhat lower resolution than high-end optical encoders for a comparable cost point.

**Capacitive and inductive encoders:** Use variations in capacitance or inductance between a rotor and stator pattern to derive position; increasingly used where high robustness with reasonable resolution is required.

---

## Incremental Encoders

### Operating Principle

An incremental encoder outputs a series of pulses as its shaft rotates, with the pulse count representing relative displacement rather than absolute position. The device has no inherent knowledge of its position at power-up — only a PLC or drive tracking pulse counts (relative to some established reference) can determine position.

### Quadrature Output (A/B Channels)

The standard incremental encoder output uses two square-wave channels (A and B) offset by 90 electrical degrees, enabling both position counting and direction detection:

```mermaid
flowchart LR
    A[Encoder Disk Rotation] --> B[Channel A Pulse Train]
    A --> C[Channel B Pulse Train - 90 deg phase shift]
    B --> D{Phase Relationship}
    C --> D
    D -->|A leads B| E[Clockwise Direction]
    D -->|B leads A| F[Counter-Clockwise Direction]
```

- If Channel A's rising edge occurs before Channel B's, the shaft is rotating in one direction; if B leads A, it is rotating in the reverse direction. The PLC's high-speed counter (HSC) module or drive's encoder input decodes this phase relationship automatically.

**Quadrature decoding (x1, x2, x4 multiplication):**

| Mode | Edges Counted | Effective Resolution Multiplier |
| --- | --- | --- |
| x1 | Rising edges of A only | 1× base pulses-per-revolution (PPR) |
| x2 | Rising and falling edges of A | 2× base PPR |
| x4 | Rising and falling edges of both A and B | 4× base PPR |

An encoder rated at 1000 PPR (pulses per revolution) therefore yields an effective resolution of 4000 counts per revolution when decoded in x4 mode.

### Index/Marker Pulse (Z Channel)

Many incremental encoders include a third channel (Z, or "index") that produces a single pulse once per revolution. This is used to establish a repeatable reference position during a homing sequence, since the A/B channels alone cannot indicate an absolute reference point.

### PLC Interfacing

Incremental encoders are typically wired to a **high-speed counter (HSC) input module** or a dedicated motion controller/servo drive encoder input, since standard discrete inputs cannot reliably sample pulse trains at the frequencies encoders commonly produce (tens of kHz to several MHz). Output signal types include:

- **Single-ended (open collector or push-pull):** Simple wiring, more susceptible to noise over longer cable runs.
- **Differential line driver (RS-422/RS-485 style, e.g., "5V TTL differential"):** Each channel is transmitted as a complementary pair (A/A̅, B/B̅, Z/Z̅), allowing the receiver to reject common-mode noise — the standard for industrial and longer cable-run applications.

**Example (structured text — velocity calculation from HSC count):**



```
DeltaCount := CurrentCount - PreviousCount;
Velocity_RPM := (DeltaCount / CountsPerRev) / (ScanTime_s / 60.0);
PreviousCount := CurrentCount;
```

### Position Loss and the Homing Requirement

Because incremental encoders report relative motion only, position tracked in the PLC is lost on a power cycle, an E-stop event with drive power removal, or a controller reset. A **homing routine** — driving to a known reference (often using a home switch or limit switch in combination with the encoder's Z pulse for repeatability) — must be executed before absolute position can be trusted.

---

## Absolute Encoders

### Operating Principle

An absolute encoder outputs a unique digital code corresponding to each distinct shaft position within one revolution (single-turn) or across multiple revolutions (multi-turn), so position is known immediately at power-up without requiring a homing sequence.

### Single-Turn vs. Multi-Turn

- **Single-turn absolute:** Provides a unique code for each position within a single 360° rotation; position information is lost once the shaft completes a full revolution and wraps around.
- **Multi-turn absolute:** Adds a secondary mechanism — historically a geared arrangement of additional code disks, more commonly today an internal battery-backed or self-powered (Wiegand-effect) revolution counter — to track the number of complete revolutions in addition to the within-revolution position, preserving true absolute position across many turns (common in hoists, gantries, and multi-turn valve actuators).

### Encoding Schemes

**Binary code:** Straightforward binary representation, but suffers from a critical flaw for mechanical encoders — multiple bits can change simultaneously at certain transitions (e.g., 0111 → 1000), and if the sensor reads bits at slightly different instants due to mechanical/optical tolerance, a severe transient reading error can occur.

**Gray code:** A binary-reflected encoding scheme in which only a single bit changes between any two consecutive values. This eliminates the multi-bit transition error inherent to natural binary and is the standard internal encoding scheme for absolute encoder disks.

```mermaid
flowchart TD
    A[Absolute Position on Disk] --> B[Multiple Concentric Tracks - one per bit]
    B --> C[Sensor Array Reads All Tracks Simultaneously]
    C --> D[Gray Code Output]
    D --> E[Internal or PLC-side Gray-to-Binary Conversion]
    E --> F[Direct Position Value - No Homing Required]
```

### Communication Interfaces

Because absolute position requires transmitting a full multi-bit word rather than simple pulses, absolute encoders commonly use one of the following interfaces:

| Interface | Type | Notes |
| --- | --- | --- |
| Parallel (Gray or binary) | Multi-wire parallel | One wire per bit; simple but cable-intensive, largely legacy |
| SSI (Synchronous Serial Interface) | Serial, clock + data | Widely used industrial standard; PLC/drive provides clock, encoder shifts out data synchronously |
| BiSS-C | Serial, digital | Open-standard, SSI-compatible superset supporting bidirectional communication and additional diagnostics |
| EnDat | Serial, digital (Heidenhain) | Bidirectional; supports parameter/diagnostic data alongside position |
| Fieldbus-integrated (Profibus, EtherCAT, CANopen) | Networked digital | Encoder appears as a node on the automation network; common in modern servo systems |

### SSI Timing Characteristics

SSI transmits data as a serial bit stream synchronized to a clock signal generated by the receiving PLC or drive: the master issues a clock pulse train, and the encoder shifts out one data bit per clock edge, with the data line held stable during a defined monoflop/idle period between transmissions to signal frame boundaries. [Inference] Exact monoflop timing and clock frequency limits are manufacturer- and cable-length-dependent, so datasheet values should be consulted for a specific installation rather than assumed universal.

---

## Comparison: Incremental vs. Absolute

| Aspect | Incremental | Absolute |
| --- | --- | --- |
| Position at power-up | Unknown — requires homing | Known immediately |
| Signal type | Pulse train (A/B/Z) | Digital code word (parallel or serial) |
| Position loss on power cycle | Yes | No |
| Wiring/interface complexity | Lower | Higher (especially parallel absolute) |
| Typical PLC interface | High-speed counter input | SSI/serial input module, or fieldbus node |
| Common applications | General speed/position feedback, conveyor tracking | Cranes, hoists, valve actuators, safety-critical positioning |
| Relative cost | Generally lower | Generally higher, especially multi-turn |

### Selecting Between Encoder Types

Applications where a homing sequence is undesirable or unsafe — such as a crane whose load position must be known before any motion is commanded after a power interruption — favor absolute encoders, particularly multi-turn variants. Applications tolerant of a homing sequence at startup, or requiring only relative displacement/speed feedback (such as conveyor length tracking or basic velocity control), commonly use incremental encoders due to their lower cost and simpler interfacing.

**Related Topics:**

- High-Speed Counter (HSC) Module Configuration
- Servo Drive Feedback Loops and Motion Control Architectures
- Homing Routines and Reference Point Establishment
- SSI and Fieldbus Encoder Integration (EtherCAT, Profibus)
- Gray Code and Digital Encoding Theory
- Differential Signaling and Noise Immunity in Field Wiring