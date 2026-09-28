## Absolute Rotary Encoders

### Definition and Conceptual Basis

An absolute rotary encoder is a position sensor that outputs a unique digital code corresponding to each distinct shaft angle, such that the sensor's output at any instant directly represents the true absolute angular position, with no dependence on counting history or a prior reference point. This directly addresses the central limitation of the incremental rotary encoder covered previously: where an incremental encoder loses its position reference on power interruption and requires re-homing, an absolute encoder reports correct position immediately upon power-up, since each shaft angle maps to one specific, unambiguous output code rather than requiring accumulation of relative pulse counts over time.

### Single-Turn Absolute Encoding Principle

**Key Points**

- A single-turn absolute encoder's disk is divided into $2^n$ angular sectors (for an $n$-bit encoder), with each sector's code pattern read simultaneously by a bank of $n$ sensing elements (photodetectors for optical encoders, or magnetoresistive/Hall elements for magnetic encoders) arranged radially across concentric code tracks.
- Because the code is read directly and simultaneously (all $n$ bits at once) rather than accumulated over time, the absolute encoder's output at any given instant is a complete, self-contained position measurement — power can be removed and reapplied at any time, and the very next reading correctly reports the shaft's current absolute position.
- Angular resolution for an $n$-bit single-turn absolute encoder:

$$\Delta\theta = \frac{360°}{2^n}$$

For example, a 12-bit absolute encoder provides $2^{12} = 4096$ distinct position codes, giving a resolution of $360°/4096 \approx 0.088°$ per code.

### Binary vs. Gray Code

**Key Points**

- A naive binary-coded disk suffers from a critical practical flaw: at certain sector transitions, multiple bits change simultaneously (e.g., transitioning from binary 011 to 100 changes all three bits), and because the physical sensing elements cannot be perfectly aligned to switch at exactly the same instant, a brief, incorrect intermediate code (e.g., momentarily reading 111 or 000 during the 011→100 transition) can be output during the transition — a significant, well-documented error source in naive binary-coded absolute encoders.
- **Gray code** solves this problem by using a code sequence in which only a single bit changes between any two adjacent sector codes, guaranteeing that even with imperfect sensor alignment/timing, any transient misread during a transition can differ from the correct code by at most one bit (rather than an arbitrary, potentially large error), and Gray code is therefore the standard code pattern used on nearly all absolute encoder disks in practice.
- Converting a Gray-coded reading to standard binary for use in calculations is a straightforward bitwise operation (each binary bit, other than the most significant, is the XOR of the corresponding Gray bit and the previously-computed next-more-significant binary bit), typically implemented in encoder interface firmware/hardware rather than exposed to the end application.

**Binary vs. Gray Code Transition Comparison**

| Decimal | Standard Binary | Bits Changed (Binary) | Gray Code | Bits Changed (Gray) |
| --- | --- | --- | --- | --- |
| 2 | 010 | — | 011 | — |
| 3 | 011 | 1 bit | 010 | 1 bit |
| 4 | 100 | 3 bits (011→100) | 110 | 1 bit (010→110) |
| 5 | 101 | 1 bit | 111 | 1 bit |

### Gray Code Disk Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Absolute Encoder Gray-Coded Disk (Simplified, 3-bit) (svg_diagram)</text>
<circle cx="350" cy="220" r="160" fill="none" stroke="#333" stroke-width="2" />
<circle cx="350" cy="220" r="120" fill="none" stroke="#888" stroke-width="1" />
<circle cx="350" cy="220" r="80" fill="none" stroke="#888" stroke-width="1" />
<circle cx="350" cy="220" r="40" fill="none" stroke="#888" stroke-width="1" />
<line x1="350" y1="60" x2="350" y2="380" stroke="#555" stroke-width="1" />
<line x1="190" y1="220" x2="510" y2="220" stroke="#555" stroke-width="1" />
<line x1="237" y1="107" x2="463" y2="333" stroke="#555" stroke-width="1" />
<line x1="237" y1="333" x2="463" y2="107" stroke="#555" stroke-width="1" />

<text x="350" y="90" font-size="11" text-anchor="middle" fill="#333">000</text>

<text x="440" y="115" font-size="11" text-anchor="middle" fill="#333">001</text>

<text x="480" y="220" font-size="11" text-anchor="middle" fill="#333">011</text>

<text x="440" y="325" font-size="11" text-anchor="middle" fill="#333">010</text>

<text x="350" y="350" font-size="11" text-anchor="middle" fill="#333">110</text>

<text x="260" y="325" font-size="11" text-anchor="middle" fill="#333">111</text>

<text x="220" y="220" font-size="11" text-anchor="middle" fill="#333">101</text>

<text x="260" y="115" font-size="11" text-anchor="middle" fill="#333">100</text>

<text x="350" y="400" font-size="12" text-anchor="middle" fill="#555">Adjacent sectors differ by exactly one bit at every boundary</text>

</svg>

### Multi-Turn Absolute Encoders

**Key Points**

- A single-turn absolute encoder reports position uniquely only within one mechanical revolution — it cannot distinguish, for example, the first full turn from the second full turn of a continuously-rotating shaft, since the code pattern repeats identically each revolution.
- **Multi-turn absolute encoders** add a turn-counting mechanism to extend absolute position reporting across multiple revolutions, historically implemented via a mechanical gear train driving a secondary, slower-turning single-turn absolute disk (analogous to an odometer's mechanical digit-wheel gearing), and increasingly implemented in modern devices using a low-power electronic/magnetic turn-counting mechanism that continues counting revolutions even when the main system power is removed (often using a small dedicated battery, an energy-harvesting mechanism, or, in the case of some modern designs, a Wiegand-effect or gear-driven mechanical counter requiring no standby power at all).
- The reported absolute position is then the combination of the fine single-turn angle and the coarse turn count, communicated as a single, wider digital word (e.g., a 12-bit single-turn value combined with a 12-bit turn count, yielding a 24-bit overall absolute position word covering thousands of revolutions).

### Output Interface Types

**Key Points**

- **Parallel output:** each bit of the absolute position code is presented on a dedicated output line, read simultaneously by the receiving system; offers the fastest possible read latency (all bits available at once, no serial clocking delay) but requires a large number of interconnect wires (one per bit plus power/ground), making it impractical for higher-resolution (many-bit) encoders in typical robotic wiring.
- **Serial synchronous interfaces (e.g., SSI — Synchronous Serial Interface):** the encoder shifts out its position code serially in response to a clock signal provided by the receiving system, reducing wiring to a small handful of conductors (typically clock, data, and their differential complements) regardless of resolution, at the cost of a small but generally acceptable additional read latency compared to parallel output.
- **Digital communication bus interfaces (e.g., BiSS, EnDat, or fieldbus-based encoders using CAN, EtherCAT, or similar industrial protocols):** modern absolute encoders increasingly present their position (and often additional diagnostic data, such as temperature or error flags) over a standard digital communication protocol, simplifying integration into complex multi-sensor robotic systems at the cost of requiring compatible bus interface hardware/software on the receiving system.

**Interface Comparison Table**

| Interface Type | Wiring Complexity | Read Latency | Typical Use |
| --- | --- | --- | --- |
| Parallel | High (1 wire/bit) | Lowest | Lower-resolution, simple legacy systems |
| SSI | Low (few wires) | Low-moderate | Industrial servo/motion control |
| Bus-based (BiSS, EnDat, CAN) | Low (shared bus) | Moderate | Modern multi-axis robotic/industrial systems |

### Absolute Encoder Data Flow

```mermaid
flowchart LR
    A[Gray-Coded Disk<br/>Optical/Magnetic Sensing Array] --> B[Gray-to-Binary<br/>Conversion Logic]
    C[Multi-Turn Counter<br/>mechanical/electronic] --> D[Combine Turn Count<br/>+ Single-Turn Angle]
    B --> D
    D --> E{Output Interface}
    E -->|Parallel| F[Direct digital lines]
    E -->|SSI| G[Clocked serial readout]
    E -->|Bus| H[BiSS/EnDat/CAN protocol]
```

### Comparison with Incremental Encoders

**Key Points**

- **Position retention through power loss:** the defining advantage of absolute encoders — no homing routine is required after a power interruption, which is particularly valuable in applications where an uncontrolled or unexpected homing motion would be unsafe or impractical (e.g., a robotic joint that must not move unexpectedly during a power-cycle event).
- **Cost and complexity:** absolute encoders are generally more complex (requiring either a wider sensing array for single-turn resolution or additional turn-counting mechanism/hardware for multi-turn capability) and correspondingly more costly than incremental encoders of comparable mechanical construction and resolution.
- **Wiring and interface complexity:** while modern serial/bus interfaces have substantially reduced this gap, absolute encoders historically required more interconnect complexity than the simple two- or three-channel (A/B/Z) output of an incremental encoder.
- [Inference] The choice between incremental and absolute encoding for a given robotic joint or axis is typically driven by whether the application can tolerate a homing sequence after power-up and whether unexpected motion during a homing routine poses a safety concern — this reflects general motion-control system design practice rather than a fixed universal rule, since cost and specific application requirements also factor into the decision in practice.

**Related Topics**

- Incremental rotary encoders and quadrature decoding (relative-position counterpart)
- Serial synchronous interface (SSI) protocol implementation details
- BiSS and EnDat digital encoder communication protocols
- Wiegand-effect and other battery-free multi-turn counting mechanisms
- Safety-rated absolute position feedback for functional safety compliance (IEC 61508, ISO 13849)
- Encoder resolution vs. mechanical backlash and coupling considerations in servo systems