## RS-422 Differential Signaling


RS-422 (formally **TIA/EIA-422-B**, now maintained as **TIA-422-B**, with the international counterpart **ITU-T V.11 / X.27**) specifies the electrical characteristics of a **balanced (differential) voltage digital interface circuit**. It uses a pair of wires per signal, so the receiver responds to the voltage *difference* between the two conductors rather than a voltage referenced to ground. This gives RS-422 much better noise immunity, higher speed, and longer reach than single-ended RS-232. RS-422 permits **one driver and up to ten receivers** on a line (simplex, multi-receiver "multidrop-receive" topology) and is commonly used in full-duplex four-wire serial links, motion controllers, encoders, CNC equipment, legacy PLC and instrument ports, and long point-to-point serial runs. RS-422 defines only the electrical layer. Connectors, protocols, and framing are defined by the application.

### Terminology

- **Differential signaling:** Information is carried as the voltage difference $V_A - V_B$ between two conductors of a balanced pair.
- **A / B (or − / +) lines:** The two conductors of a differential pair. Labeling is inconsistent across vendors, so polarity must be confirmed from the device documentation.
- **Balanced circuit:** A circuit where both conductors have equal impedance to ground and carry equal and opposite signals.
- **Common-mode voltage ($V_{CM}$):** The average voltage of the two conductors relative to ground, $V_{CM} = (V_A + V_B)/2$.
- **Differential voltage ($V_{OD}$, $V_{ID}$):** Driver output and receiver input differential voltage, respectively.
- **CMRR (Common-Mode Rejection Ratio):** The receiver's ability to reject a voltage common to both inputs.
- **Termination:** A resistor matching the cable characteristic impedance, placed at the receiving end to suppress reflections.
- **Fail-safe:** Receiver behavior that forces a defined output when the line is open, shorted, or idle (undriven).
- **Unit load (UL):** Reference receiver input loading (12 kΩ for RS-485), used for driver fan-out calculations.
- **Tri-state driver:** A driver whose output can be disabled to a high-impedance state.

### Standards Landscape

| Standard | Scope |
| --- | --- |
| TIA/EIA-422-B (1994, reaffirmed) | Electrical characteristics of balanced voltage digital interface circuits (one driver, up to 10 receivers) |
| ITU-T V.11 / X.27 | International equivalent of RS-422 electrical characteristics |
| TIA/EIA-485-A | Balanced multipoint electrical standard (multiple drivers and receivers), a superset-style relative of RS-422 |
| TIA/EIA-423-B / ITU-T V.10 | Unbalanced counterpart with a differential receiver |
| TIA/EIA-449, EIA-530 | Mechanical and functional interface specs originally paired with RS-422/423 (DC-37 and DB-25 connectors) |
| TIA/EIA-232-F | Single-ended interface, for comparison |

**Key Points**

- RS-422 and RS-485 share similar differential signaling and levels, and many modern transceivers are compatible with both. RS-485 adds multi-driver (multipoint) operation with wider common-mode range and bus contention protection.
- The standard defines **no connector, pinout, protocol, or cable type**. Those are supplied by application standards or vendors.
- Because the naming of A/B or +/− varies, the **polarity convention must be verified**, since reversed polarity inverts data.

### Differential Signaling Principle

A single-ended signal changes voltage relative to ground, so noise or a ground-potential difference adds directly to the signal. A differential pair carries the signal as equal and opposite voltages on the two conductors. Noise coupled onto the pair affects both conductors approximately equally (common-mode), and the receiver subtracts one from the other, cancelling it.

$$V_{diff} = V_A - V_B$$



$$V_{CM} = \frac{V_A + V_B}{2}$$

With a noise voltage $v_n$ coupled equally to both conductors:

$$V_{diff} = (V_A + v_n) - (V_B + v_n) = V_A - V_B$$

so the noise cancels in the ideal case. In practice, the rejection is limited by receiver CMRR and by pair imbalance. Twisting the pair makes both conductors experience nearly the same external field, and it also cancels magnetic coupling because adjacent twists induce opposite-polarity noise.

```mermaid
flowchart LR
    DRV["Driver: +V on A, -V on B"] -->|Twisted pair A| RCV["Differential receiver: output = sign of (A - B)"]
    DRV -->|Twisted pair B| RCV
    NOISE["Noise coupled equally to A and B"] -.-> RCV
    RCV --> OUT["Logic output, common-mode noise rejected"]
    TERM["Termination resistor across A-B at receiver end"] --- RCV
```

### Electrical Specification

#### Driver Characteristics

| Parameter | RS-422 Requirement (typical from TIA-422-B) |
| --- | --- |
| Differential output voltage, loaded (100 Ω load) | 2 V minimum, up to 6 V max open-circuit |
| Open-circuit differential output | 6 V max |
| Driver output offset (common-mode) voltage | 3 V max |
| Short-circuit output current | 150 mA max per output |
| Output rise and fall time | ≤ 10 percent of the unit interval (for a given data rate) |
| Driver output leakage (power off / disabled) | Small, defined leakage current limit |
| Maximum data rate | 10 Mb/s at 12 m |
| Load | 100 Ω termination plus up to 10 receivers |

The driver output logic states are defined by the polarity of the differential voltage.

| Line State | $V_A - V_B$ | Logic Convention |
| --- | --- | --- |
| Mark / logic 1 / OFF | Negative (A more negative than B), at least −2 V | Idle state |
| Space / logic 0 / ON | Positive (A more positive than B), at least +2 V | Active |

[Inference] Some datasheets label the same conditions with A and B swapped, so the logic-to-polarity mapping must be checked against the specific transceiver.

#### Receiver Characteristics

| Parameter | RS-422 Requirement |
| --- | --- |
| Input sensitivity | ±200 mV differential threshold |
| Input differential voltage range | ±12 V |
| Common-mode voltage range | −7 V to +7 V |
| Input resistance | 4 kΩ minimum per receiver |
| Input current at limits | Bounded by the input-resistance requirement |
| Fail-safe | Not mandated by the base standard, but provided by modern parts |

**Key Points**

- The ±200 mV threshold against a 2 V minimum driver output leaves large margin for cable attenuation and noise.
- The **−7 V to +7 V common-mode range** lets the receiver work despite ground-potential differences between the two ends, as long as that difference plus induced noise stays inside the range. It does not remove the need for a ground reference or isolation when differences are large.
- The 4 kΩ receiver input resistance sets the fan-out limit. With a minimum 100 Ω termination load and 10 receivers at 4 kΩ each, the driver load stays within its drive capability.

**Example**

Checking the driver's ability to drive a terminated line with ten receivers.

Assume one 100 Ω termination and ten receivers at 4 kΩ.

$$R_{rx,parallel} = \frac{4000}{10} = 400\ \Omega$$



$$R_{load} = \frac{100 \times 400}{100 + 400} = 80\ \Omega$$

With a 2 V minimum differential output into an 80 Ω load:

$$I_{load} = \frac{2}{80} = 25\ \text{mA}$$

**Output**

The driver must supply about 25 mA differential current at the minimum voltage, which is well within the 150 mA short-circuit limit. Modern receivers with 12 kΩ or higher input resistance draw far less, and the actual load is dominated by the termination resistor.

### Line Topology and Termination

#### Topology

RS-422 is specified for **one driver and up to 10 receivers**. Two arrangements are common:

- **Simplex point-to-multipoint:** A single transmitter (for example, a controller) feeding several receivers on one pair.
- **Full-duplex point-to-point (four-wire):** Two pairs, one in each direction, between two nodes. Each node has one driver and one receiver. This is the typical serial link use, giving simultaneous transmit and receive without a direction control signal.

```mermaid
flowchart LR
    subgraph NodeA["Node A"]
    A_TX["Driver"]
    A_RX["Receiver"]
    end
    subgraph NodeB["Node B"]
    B_RX["Receiver"]
    B_TX["Driver"]
    end
    A_TX -->|"Pair 1: TX+ / TX-"| B_RX
    B_TX -->|"Pair 2: RX+ / RX-"| A_RX
    B_RX --- T1["120 Ω termination at receive end"]
    A_RX --- T2["120 Ω termination at receive end"]
```

For a **multi-receiver** (one driver, several receivers) line, receivers are attached along the cable with short stubs, and the termination goes only at the **far end** of the line (the last receiver). The driver end typically needs no termination, since a single driver sits at one end.

#### Termination

- A resistor equal to the cable characteristic impedance ($Z_0$, commonly 100 Ω to 120 Ω for twisted-pair) is placed across the pair at the far end to absorb the signal and suppress reflections.
- Termination is needed when the cable delay is significant relative to the signal rise time. A common rule of thumb is to terminate when the round-trip propagation delay approaches or exceeds a fraction of the rise time (roughly one-third to one-half, depending on the source). [Inference] Rules vary by reference.
- Unterminated short links at low baud rates operate acceptably, but termination is recommended for long runs or high data rates.
- **AC termination** (a resistor in series with a capacitor) reduces DC power dissipation and avoids biasing the line, but it is only effective at high frequency.

The reflection coefficient at a load $Z_L$ on a line of impedance $Z_0$ is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

An exact match ($Z_L = Z_0$) gives $\Gamma = 0$ and no reflection. An open end ($Z_L \to \infty$) gives $\Gamma = +1$, and a short gives $\Gamma = -1$.

### Data Rate and Cable Length

RS-422 speed and distance trade off because cable resistance, capacitance, and loss degrade the signal and slow the edges.

| Cable Length | Maximum Data Rate (approximate) |
| --- | --- |
| 12 m (40 ft) | 10 Mb/s |
| 120 m (400 ft) | 1 Mb/s |
| 1200 m (4000 ft) | About 100 kb/s |

The commonly quoted rule of thumb is:

$$R_{bit} \times L \lesssim 10^8\ \text{(b/s·m)}$$

These are guideline figures derived from the standard's discussion and from typical 24 AWG twisted-pair cable. They are not guarantees. The achievable distance also depends on cable attenuation, driver strength, receiver sensitivity, termination, and noise environment, and the end-to-end DC loop resistance must not drop too much of the signal. [Inference]

**Example**

Estimating achievable data rate for a 300 m run using the rule of thumb.

$$R_{bit} \approx \frac{10^8}{300} \approx 333\ \text{kb/s}$$

**Output**

A rate of about 333 kb/s is an upper estimate, and a standard rate at or below it (for example, 115.2 kb/s or 250 kb/s) leaves margin. The design should be validated with the actual cable and transceivers.

### Cabling and Connectors

#### Cable

- **Twisted pair, shielded (STP or overall foil/braid)** is standard practice in industrial environments. The twist provides magnetic noise cancellation, and the shield provides electric-field protection.
- **Characteristic impedance** of typical cable is 100 Ω to 120 Ω, and low-capacitance cable (for example, about 40 pF/m or lower) supports higher speeds and longer distance.
- Wire gauge, commonly **24 AWG** (0.22 mm² or 0.25 mm²), sets DC loop resistance. Larger conductors reduce loss over very long runs.
- Use **one twisted pair per signal** (for example, TX+ and TX− on one pair), never splitting the two conductors of a differential signal across different pairs, because that destroys the noise cancellation.
- Category cabling (Cat 5e or better) is often used as convenient twisted-pair cable, with 100 Ω impedance. [Inference] It works electrically, but industrial durability and shielding must be selected separately.

#### Connectors and Pinouts

RS-422 defines no connector. Common practice by application:

| Application | Typical Connector |
| --- | --- |
| Industrial serial devices, PLC and instrument ports | Screw terminals, pluggable terminal blocks, or DE-9 (vendor-specific pinout) |
| EIA-449 interfaces | DC-37 |
| EIA-530 | DB-25 |
| Encoders and motion products | DE-9, M12, or vendor-specific circular connectors |
| Console and legacy Apple/Macintosh serial | Mini-DIN 8 (RS-422 capable) |
| USB-to-RS-422 adapters | DE-9 or terminal block |

**Key Points**

- Because of the absence of a standardized pinout, always confirm **TX+/TX−/RX+/RX−** labeling and the **direction of each pair** from each device's manual before wiring. A four-wire link crosses transmit to receive: TX+ to RX+ and TX− to RX−.
- Some vendors label signals **A and B** and others **+ and −**, and the mapping between A/B and +/− is not universal. If the link produces garbled or inverted data, swapping the two conductors of one pair is a routine first check.
- Include a **signal ground (reference) conductor** or ensure the ground-potential difference remains inside the −7 V to +7 V common-mode range.

### Comparison of RS-232, RS-422, and RS-485

| Attribute | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Drivers per line | 1 | 1 | Up to 32 unit loads (more with modern low-load parts, up to 256) |
| Receivers per line | 1 | Up to 10 | Up to 32 unit loads (or more with modern parts) |
| Topology | Point-to-point | Point-to-point or one-driver multi-receiver | Multipoint (bus) |
| Wires for full duplex | 3 or more (TxD, RxD, GND) | 4 (2 pairs) plus ground | 4 (full-duplex 4-wire mode) or 2 (half-duplex) |
| Max data rate | 20 kb/s (standard) | 10 Mb/s | 10 Mb/s (typically 35 Mb/s in some devices) |
| Max distance | About 15 m | About 1200 m | About 1200 m |
| Driver output | ±5 V to ±15 V | ±2 V to ±6 V differential | ±1.5 V min differential |
| Receiver sensitivity | ±3 V | ±200 mV | ±200 mV |
| Common-mode range | Not applicable (ground referenced) | −7 V to +7 V | −7 V to +12 V |
| Termination | None | At the receiving end (100 to 120 Ω) | At both ends of the bus |
| Contention protection | Not applicable | Not applicable (single driver) | Required or recommended (thermal shutdown, fault protection) |
| Typical use | Console, legacy device ports | Long point-to-point links, motion, encoders | Multidrop industrial buses (Modbus RTU, PROFIBUS DP, BACnet MS/TP) |

**Key Points**

- Many products marked "RS-422/485" support both. An RS-485 transceiver in full-duplex (four-wire) mode is functionally compatible with an RS-422 link, and RS-485 four-wire networks with one master and several slaves are widely used. [Inference] Compatibility should still be verified against datasheet electrical specifications.
- RS-422 has no requirement for multi-driver bus contention protection because there is only one driver, whereas RS-485 needs it.

### Fail-Safe Biasing

When no driver is active, or the cable is open or shorted, the differential voltage can be near zero, and a receiver may output random data from noise. This is important for:

- A multi-receiver line whose single driver is disabled (tri-stated) between transmissions.
- A cable that becomes disconnected.

Mitigations:

- **Fail-safe receivers** (built into many modern transceivers) that produce a defined output when the differential input is below a threshold, or when the input is open, shorted, or idle.
- **Bias (pull-up / pull-down) resistors** that impose a small differential voltage of the idle-state polarity when the line is undriven. A bias network with the termination resistor typically sets about 200 mV or more of differential bias.

The bias network sets a differential voltage across the termination:

$$V_{bias} = V_{CC} \cdot \frac{R_T \parallel (2 Z_{bias}...)}{...}$$

A more useful form for a simple three-resistor network (pull-up $R_{pu}$ to $V_{CC}$ on line B, pull-down $R_{pd}$ to ground on line A, and termination $R_T$ across the pair, with $R_{pu} = R_{pd} = R_b$):

$$V_{bias} = V_{CC} \cdot \frac{R_T}{2R_b + R_T}$$

**Example**

A 5 V system, termination $R_T = 120\ \Omega$, and bias resistors $R_b = 560\ \Omega$ each.

$$V_{bias} = 5 \times \frac{120}{2(560) + 120} = 5 \times \frac{120}{1240} \approx 0.484\ \text{V}$$

**Output**

The idle line carries about 484 mV of differential bias, above the ±200 mV receiver threshold, so the receiver outputs a stable idle (mark) state when undriven. The bias also draws steady current from the supply through the resistor network, and it slightly reduces the differential swing of the driver, so values must be chosen with the driver's minimum output voltage in mind. Actual thresholds vary by transceiver, and datasheets govern.

### Interface Circuits and Components

- **RS-422 transceivers and line drivers/receivers:** Classic parts include the AM26LS31 (quad driver) and AM26LS32 (quad receiver). Modern parts include RS-485/422 transceivers (such as the MAX-series and SN65HVD-series families) in 3.3 V and 5 V variants. [Inference] Part availability changes, so current catalogs should be consulted.
- **Isolated transceivers:** Include digital isolators and isolated DC-DC power to break ground loops and protect against ground-potential differences, common in industrial deployments.
- **Protection:** TVS diodes, gas discharge tubes, and series resistors or PTC devices protect against ESD, surge, and lightning-induced transients. Industrial-grade parts offer ±15 kV HBM ESD protection on bus pins.
- **Level shifting to the host UART:** The host microcontroller or PC UART uses TTL/CMOS levels. The transceiver converts between UART TX/RX and the differential pair. Because there is no separate direction requirement in four-wire full duplex, the driver-enable pin is often tied active.
- **USB-to-RS-422 adapters and PCI/PCIe serial cards:** Provide RS-422 ports on PCs. Some include a switch to select RS-232/422/485 mode, and termination jumpers.
- **Serial device servers:** Convert RS-422 (and RS-232/485) to Ethernet, with software-selectable interface mode and termination.

```mermaid
flowchart LR
    UART["Host UART: TTL/CMOS TX and RX"] --> XCVR["RS-422 transceiver"]
    XCVR -->|"TX+ / TX-"| PAIR1["Twisted pair 1 (transmit)"]
    PAIR2["Twisted pair 2 (receive)"] -->|"RX+ / RX-"| XCVR
    XCVR --> UART
    ISO["Optional galvanic isolation"] --- XCVR
    PROT["ESD/surge protection (TVS, gas tube)"] --- XCVR
```

### Grounding, Shielding, and Isolation

- **Common-mode range limit:** The −7 V to +7 V range is a hard receiver limit. Ground-potential differences between distant nodes, plus induced noise and transients, can exceed it, causing errors or damage.
- **Signal ground reference:** Providing a signal ground conductor (or connecting through a resistor to limit current) keeps the common-mode voltage within range. A direct ground connection between separately powered systems can create ground-loop currents, so a 100 Ω resistor in series with the reference conductor is a common compromise. [Inference] Practice varies, and isolated transceivers are the more robust solution.
- **Shield termination:** Ground the cable shield at one end (commonly at the source or a single point) to avoid ground-loop current, or at both ends with a capacitor at one end for high-frequency shielding, depending on the installation guideline and equipment. [Inference] The best scheme depends on the site's bonding system, so the equipment and installation standards govern.
- **Isolation:** Galvanically isolated interfaces break ground loops and tolerate large ground-potential differences, and they are recommended between separate buildings, different power systems, or noisy motor and drive areas.
- **Cable routing:** Keep signal cables separated from power cables, motor drives, and other noise sources, and cross power cables at right angles when crossing is unavoidable.

### Serial Framing and Protocols over RS-422

RS-422 is an electrical layer, and the same UART frame formats are used as with RS-232 (start bit, 5 to 8 data bits, optional parity, stop bit(s)). The idle state is the mark condition, and the start bit is a space.

Protocols commonly carried over RS-422 (often in four-wire full-duplex mode):

- **Modbus RTU / ASCII** (more often over RS-485 half-duplex, but four-wire links are used)
- **DF1** (Allen-Bradley), **Mitsubishi MELSEC** serial protocols, **Omron Host Link**, and other PLC vendor protocols
- **Encoder and motion interfaces:** Quadrature encoders with differential (A, /A, B, /B, Z, /Z) line-driver outputs use RS-422-level signaling. **SSI (Synchronous Serial Interface)** for absolute encoders uses RS-422 differential data and clock pairs. [Inference] Encoder signal levels typically comply with RS-422 electrically, but device datasheets specify exact behavior.
- **Broadcast video-control and machine-control links** (for example, Sony 9-pin RS-422 protocol), and **DMX512** (which uses RS-485 signaling)
- **Vendor-specific ASCII or binary instrument protocols**

Because RS-422 provides no built-in error detection beyond UART parity, higher-layer checks such as CRC (for example, Modbus RTU CRC-16) are used for data integrity.

### Design Procedure

1. **Define the link:** Point-to-point full duplex or one-driver multi-receiver, node count (10 receivers max), data rate, and cable length.
2. **Choose the transceiver:** Select for supply voltage (3.3 V or 5 V), data rate, ESD/surge rating, isolation, and fail-safe features.
3. **Select cable:** Shielded twisted pair, 100 to 120 Ω, low capacitance, suitable gauge for length, and one pair per signal.
4. **Terminate:** Place a resistor matching $Z_0$ at the far (receiving) end. Add bias resistors if the line can be undriven and no fail-safe receiver is available.
5. **Address grounding and isolation:** Provide a reference conductor or isolation, and ensure the common-mode voltage remains within range.
6. **Add protection:** ESD, surge, and overvoltage devices appropriate to the environment.
7. **Confirm polarity and wiring:** TX to RX, correct A/B polarity, and shield termination.
8. **Verify:** Measure differential levels and edges with an oscilloscope, run a loopback and long-duration error test, and record a baseline.

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| No communication | TX/RX pairs not crossed, wrong pair used, driver disabled, wrong interface mode | Verify TX+ to RX+ and TX− to RX−, check driver-enable and mode selection |
| Received data inverted or garbled | A/B polarity reversed on one pair, or a baud/format mismatch | Swap the two conductors of the affected pair, and confirm serial parameters |
| Random characters when line is idle | Missing fail-safe or bias, floating receiver inputs | Add bias resistors or a fail-safe receiver, verify termination |
| Works on short runs, fails on long runs | Attenuation, no termination, excessive capacitance, too-high baud rate | Add termination, lower the baud rate, use low-capacitance cable |
| Ringing or reflections on edges | Missing or mismatched termination, long stubs | Terminate at the receiving end and shorten stubs |
| Intermittent errors near motors or drives | Noise coupling, poor shield termination, common-mode voltage out of range | Improve shielding and bonding, separate from power cables, add isolation |
| Transceiver damaged | Overvoltage, ground potential difference, ESD, surge | Add isolation and protection, check common-mode voltage |
| Voltage across the pair near 0 V while idle | Driver not driving, or open line with no bias | Check the driver-enable state, cable continuity, and bias |
| Multi-receiver link partly working | More than the rated receiver count, stubs too long, termination at the wrong place | Reduce loading, keep the termination at the far end, shorten stubs |

**Measurement procedure**

1. With the line idle, measure the differential voltage $V_A - V_B$ at the receiver. It should be the idle polarity and greater than about 200 mV in magnitude.
2. While data is transmitted, use an oscilloscope (two channels with the difference math function, or a differential probe) to check the swing of at least ±2 V, clean edges, and no significant ringing.
3. Measure each conductor to ground to check the common-mode voltage stays within −7 V to +7 V.
4. With power off, measure the resistance across the pair at the receiver, which should approximate the termination value (in parallel with the receiver input resistance).
5. Check shield continuity and the absence of unintended ground connections.

**Recommended practices**

- Use one twisted pair per signal and keep the pair together through connectors and terminals.
- Keep any unterminated stub lengths short, and place termination at the far end only.
- Provide fail-safe biasing or use fail-safe receivers wherever the driver can be disabled.
- Prefer isolated transceivers between separate power systems or in noisy environments.
- Confirm device pinout and polarity labeling before wiring, and document them.
- Fit ESD and surge protection appropriate to the environment.
- Keep to conservative rates for the run length, leaving margin below the rule-of-thumb limit.

**Conclusion**

RS-422 defines a balanced differential voltage interface with driver output of at least ±2 V into a terminated pair, receiver sensitivity of ±200 mV, and a receiver common-mode range of −7 V to +7 V. It supports one driver and up to ten receivers, data rates up to 10 Mb/s at short distance, and about 100 kb/s at 1200 m, with a rule-of-thumb trade-off between rate and length. Its noise immunity comes from the differential receiver, twisted-pair cabling, and shielding, while reliability depends on correct termination at the receiving end, fail-safe biasing, controlled common-mode voltage through grounding or isolation, and proper polarity and pair assignment. RS-422 leaves connectors and protocols undefined, so pinouts, labeling, and serial parameters must be taken from device documentation. In practice it is the four-wire full-duplex choice for long, noise-prone point-to-point serial links, with RS-485 preferred where multiple drivers share a bus. Actual reach, speed, and margins vary with cable, transceiver, and environment, so datasheets and measurement should govern the final design.

**Related Topics**

- RS-485 multipoint signaling, bus biasing, and termination at both ends
- Twisted-pair transmission line theory, characteristic impedance, and reflections
- Common-mode rejection, CMRR, and balanced line theory
- Galvanic isolation for serial interfaces and isolated DC-DC converters
- Encoder interfaces: differential line-driver outputs and SSI
- Modbus RTU and vendor PLC serial protocols over four-wire links
- ESD, surge, and lightning protection for serial ports
- Serial-to-Ethernet device servers with RS-422/485 modes
- RS-232 to RS-422 conversion and level translation
- LVDS, M-LVDS, and other differential signaling standards