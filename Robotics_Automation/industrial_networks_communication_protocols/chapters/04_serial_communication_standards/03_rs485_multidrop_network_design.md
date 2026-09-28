## RS-485 Multidrop Network Design

### Overview

RS-485 (formally TIA/EIA-485) is a differential serial communication standard that extends the balanced electrical signaling introduced by RS-422 (covered as a distinct differential signaling fundamentals topic) to support true **multi-drop bus** topologies — multiple transmitting and receiving devices sharing a single twisted-pair conductor. This capability makes RS-485 the dominant physical layer beneath a large share of industrial fieldbus protocols, including Modbus RTU, PROFIBUS DP, and many proprietary building-automation and process-control buses. RS-485's defining innovation over RS-422 is the mandatory tri-state (high-impedance) driver output, which allows many devices to share one bus safely by ensuring only one device drives the line at any given moment.

### Electrical Characteristics

**Key Points**

- **Signaling**: Balanced differential, identical underlying principle to RS-422 — $V_{diff} = V_A - V_B$, with noise coupling onto both conductors largely cancelling at the receiver.
- **Driver output**: Minimum ±1.5 V differential across a 54 Ω load (accounting for up to 32 unit loads in parallel), compared to RS-422's ±2 V into 100 Ω — the lower minimum reflects the heavier loading expected on a shared multi-drop bus.
- **Receiver sensitivity**: Minimum ±200 mV differential detection threshold, same as RS-422.
- **Common-mode voltage range**: Wider than RS-422, typically −7 V to +12 V, to tolerate larger ground potential differences across a bus spanning multiple devices and possibly multiple buildings or cabinets.
- **Maximum devices**: Standard specification supports up to 32 unit loads on one bus segment; many modern transceivers use fractional unit loads (e.g., 1/8 unit load) allowing 128 or more devices on a single segment with compliant transceiver ICs.
- **Maximum cable length**: Commonly cited as up to 1200 m (4000 ft), subject to the same length/data-rate tradeoff described for RS-422.
- **Maximum data rate**: Up to approximately 10 Mbit/s at short distances, dropping with cable length per the standard's length/rate curve.

### Two-Wire vs. Four-Wire Configurations

**Key Points**

- **Two-wire (half-duplex)**: A single differential pair shared by all devices for both transmission and reception; only one device may transmit at a time, and the governing application protocol (e.g., Modbus RTU's master/slave polling) must enforce this turn-taking to avoid bus contention.
- **Four-wire (full-duplex)**: Separate differential pairs for "master transmit / slave receive" and "slave transmit / master receive," allowing the designated master to transmit at any time while slaves take turns responding on the separate return pair. This topology still requires only one slave to transmit at a time on the shared return pair, so it does not provide multi-master full-duplex capability, but it does allow the master to interrupt or issue new commands without waiting for a half-duplex bus turnaround.

### Tri-State Driver and Bus Arbitration

**Key Points**

Every RS-485 transceiver includes a driver enable control (often labeled DE, Driver Enable) alongside a receiver enable control (often /RE, active-low Receiver Enable). A device's driver output must be placed into a high-impedance state whenever it is not actively transmitting, so that other devices' driver outputs can control the bus voltage without contention. Failure to properly disable a driver after transmission — a common firmware defect — results in **bus contention**, where two or more devices attempt to drive the line simultaneously, corrupting all traffic on the segment.

Because RS-485 has no inherent collision detection or arbitration mechanism (unlike, for example, Ethernet's historical CSMA/CD), bus access is entirely managed at the application/protocol layer, typically via:

- **Master/slave polling**: A single master addresses each slave in turn; slaves transmit only when directly polled (used by Modbus RTU).
- **Token passing**: Devices pass a logical "token" granting transmit permission (used by PROFIBUS DP's hybrid master/slave-with-token scheme among masters).

### Illustration: RS-485 Two-Wire Multidrop Bus (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.term { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.wire { stroke: #333; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">RS-485 Two-Wire Multidrop Bus (svg_diagram)</text>
<line x1="60" y1="130" x2="640" y2="130" class="wire" />
<line x1="60" y1="150" x2="640" y2="150" class="wire" />
<text x="60" y="115" class="lbl">A (+)</text>
<text x="60" y="180" class="lbl">B (-)</text>
<rect x="20" y="110" width="35" height="50" class="term" />
<text x="10" y="170" class="lbl">120Ω</text>
<rect x="640" y="110" width="35" height="50" class="term" />
<text x="635" y="170" class="lbl">120Ω</text>
<rect x="120" y="60" width="110" height="45" class="box" />
<text x="132" y="85" class="lbl">Master</text>
<line x1="175" y1="105" x2="175" y2="130" class="wire" stroke-dasharray="3,2" />
<rect x="290" y="180" width="110" height="45" class="box" />
<text x="298" y="205" class="lbl">Slave (Addr 1)</text>
<line x1="345" y1="180" x2="345" y2="150" class="wire" stroke-dasharray="3,2" />
<rect x="450" y="60" width="110" height="45" class="box" />
<text x="460" y="85" class="lbl">Slave (Addr 2)</text>
<line x1="505" y1="105" x2="505" y2="130" class="wire" stroke-dasharray="3,2" />

<text x="60" y="245" class="lbl">Stub length must remain short relative to signal wavelength at operating baud rate</text>

</svg>

### Termination and Biasing

**Key Points**

- **End termination**: 120 Ω resistors (matching typical twisted-pair characteristic impedance) placed at each physical end of the bus — never at intermediate devices — to absorb signal energy and prevent reflections. Unlike RS-422's single fixed driver, RS-485's multiple potential transmit points make correct end-only termination placement essential regardless of which device is currently transmitting.
- **Failsafe biasing resistors**: A pull-up resistor on the A line and a pull-down resistor on the B line (typically installed at one point on the bus, often within a master device or a dedicated bias module) ensure the bus rests in a defined idle ("mark"/logic 1) state when no device is actively driving it. Without biasing, a floating bus can be interpreted by receivers as random noise, generating spurious framing errors between valid transmissions.
- **Stub length limits**: Connections from the main trunk cable to individual devices ("stubs") must remain short relative to the signal wavelength at the operating baud rate; excessive stub length reintroduces reflections similar to those an improperly terminated bus end would produce.

### Addressing and Topology Constraints

**Key Points**

- **Daisy-chain (linear bus) topology**: The standard, recommended topology — each device connects to the main trunk with minimal stub length, and the trunk runs from one terminated end to the other.
- **Star topology (unsupported)**: Connecting multiple stubs to a central point (rather than a linear trunk) creates multiple impedance discontinuities and is explicitly discouraged, since it produces reflections that a simple two-point termination scheme cannot resolve.
- **Repeaters**: Where a bus must exceed the standard's 32-unit-load limit or extend beyond practical cable length/attenuation limits, an RS-485 repeater regenerates the signal onto a new bus segment, electrically isolating segments while preserving logical addressing continuity for the application-layer protocol.
- **Device addressing**: RS-485 itself defines only the electrical layer; device addressing (e.g., Modbus slave IDs 1–247) is entirely a function of the application-layer protocol running atop the physical bus, not a native RS-485 feature.

### Common Design and Troubleshooting Issues

**Example**

- **Missing or misplaced termination**: Termination installed at an intermediate device rather than the true bus end, or omitted entirely, produces intermittent communication errors that worsen with cable length and baud rate — a frequent field troubleshooting scenario.
- **Reversed A/B polarity**: Connecting A-to-B and B-to-A at a single device on an otherwise correctly wired bus inverts that device's received signal, typically producing consistent framing errors isolated to communication with that one node.
- **Driver enable timing defects**: A device's firmware disabling its driver too late after the last bit of a transmission can produce line contention with the next device attempting to transmit, particularly likely at higher baud rates where turnaround timing margins shrink.
- **Excessive unit load accumulation**: Adding devices beyond the transceiver's rated unit-load capacity (32 standard unit loads, or the higher count feasible with fractional-unit-load transceivers) degrades signal levels below reliable receiver thresholds, especially toward the far end of a long bus.
- **Ground potential differences without a common reference conductor**: Even though RS-485 is differential, a shared signal-reference conductor (or adequately bonded equipment grounds) is still recommended so the receiver's common-mode voltage range is not exceeded across long runs spanning separate grounding points.

### Mermaid Diagram: RS-485 Bus Access Arbitration (Master/Slave Polling)

```mermaid
flowchart TD
    A[Master Enables Driver] --> B[Master Transmits Poll to Slave N]
    B --> C[Master Disables Driver, Enables Receiver]
    C --> D{Slave N Recognizes Its Address?}
    D -->|No| E[Slave Remains Silent, High-Z]
    D -->|Yes| F[Slave Enables Driver]
    F --> G[Slave Transmits Response]
    G --> H[Slave Disables Driver, High-Z]
    H --> I[Master Enables Receiver, Reads Response]
    I --> J[Master Proceeds to Next Slave in Poll Cycle]
```

**Related Topics**

- RS-422 Differential Signaling Fundamentals
- Modbus RTU Protocol Framing and Addressing
- PROFIBUS DP Token-Passing Bus Access
- Transmission Line Termination and Reflection Theory
- Failsafe Biasing Design for Idle Bus States
- Electromagnetic Interference and Noise Immunity