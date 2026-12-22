## CAN Cabling, Termination, and Topology

The physical layer of a high-speed CAN network (ISO 11898-2) is a differential, two-wire, multi-drop bus. Its reliability depends on three coupled design choices: **cabling** (the transmission medium), **topology** (how nodes are connected), and **termination** (how the line is matched to suppress reflections). This reference covers the electrical principles, standard values, calculations, installation practice, and diagnostics for all three.

> Numeric limits below are typical values drawn from ISO 11898-2 and common application profiles (CANopen, SAE J1939, DeviceNet). Behavior varies with transceiver, cable, and profile, so always check the applicable standard and the transceiver datasheet.

---

### Physical Layer Refresher

CAN uses two signal wires, **CAN_H** and **CAN_L**, driven differentially. The bus has two logical states:

- **Dominant (logic 0):** a transceiver actively drives CAN_H high and CAN_L low. Any node driving dominant overrides all nodes driving recessive (wired-AND behavior).
- **Recessive (logic 1):** transceivers release the bus. It is biased to about mid-supply by the transceivers' internal biasing, and the termination resistors keep the differential voltage near 0 V.

| State | CAN_H (nominal) | CAN_L (nominal) | Differential voltage $V_{diff}=V_{CANH}-V_{CANL}$ |
| --- | --- | --- | --- |
| Recessive | ≈ 2.5 V | ≈ 2.5 V | ≈ 0 V (receivers read recessive below ≈ 0.5 V) |
| Dominant | ≈ 3.5 V | ≈ 1.5 V | ≈ 2 V (receivers read dominant above ≈ 0.9 V) |

Because the receiver reads the difference between the two wires, noise coupled equally onto both (common-mode noise) is rejected. This is why a **twisted pair** is the preferred medium: it keeps the two conductors electrically close so that interference couples almost equally into both.

---

### Cabling

#### Cable Construction and Electrical Parameters

A CAN bus line behaves as a transmission line at typical bit rates, so its **characteristic impedance** $Z_0$ and **propagation delay** matter.

| Parameter | Typical value | Notes |
| --- | --- | --- |
| Characteristic impedance $Z_0$ | 120 Ω nominal | Sets the termination resistor value |
| Specific line delay | ≈ 5 ns/m (max) | Corresponds to a velocity factor of about 0.66 |
| Conductor cross-section | 0.25–0.34 mm² (AWG 23–22) for short buses | Larger for longer buses (see table below) |
| Specific resistance | ≈ 70 mΩ/m for 0.25–0.34 mm² | Lower for larger conductors |
| Wire-to-wire capacitance | ≈ 40–50 pF/m (typical) | Higher capacitance slows edges |
| Construction | Twisted pair, shielded (STP) or unshielded (UTP) | Automotive harnesses are commonly UTP |

The propagation delay follows from the dielectric:

$$t_{pd}=\frac{\sqrt{\varepsilon_{r}}}{c}\approx\frac{1}{0.66\,c}\approx 5\ \text{ns/m}$$

Here $c \approx 3\times10^{8}$ m/s and $\varepsilon_r \approx 2.3$ for a polyethylene-type insulator.

#### Cable Selection by Bus Length

Longer buses need lower conductor resistance to limit DC voltage drop and preserve differential amplitude. The following figures follow the widely used CANopen cabling recommendations; other profiles may differ.

| Bus length | Max cable resistance | Cross-section | Termination resistor | Bit rate achievable at that length |
| --- | --- | --- | --- | --- |
| 0–40 m | 70 mΩ/m | 0.25–0.34 mm² (AWG 23–22) | ≈ 124 Ω | 1000 kbit/s at 40 m |
| 40–300 m | < 60 mΩ/m | 0.34–0.60 mm² (AWG 22–20) | ≈ 127 Ω | 500 kbit/s at 100 m |
| 300–600 m | < 40 mΩ/m | 0.50–0.60 mm² (AWG 20) | 150–300 Ω | 100 kbit/s at 500 m |
| 600–1000 m | < 26 mΩ/m | 0.75–0.80 mm² (AWG 18) | 150–300 Ω | 50 kbit/s at 1000 m |

#### Cable Types by Application

- **Automotive (ISO 11898-2 in vehicles):** a UTP pair, usually with a defined twist rate (commonly tens of twists per metre; exact figures vary by OEM specification).
- **SAE J1939-11 (heavy vehicles):** shielded twisted pair, 250 kbit/s, 120 Ω terminators.
- **DeviceNet:** a five-wire round cable with a signal pair, a 24 V power pair, and a drain wire. Thick cable (about 18 AWG signal, 15 AWG power) is used for the trunk, and thin cable (about 24 AWG signal, 22 AWG power) for drops.
- **CANopen / general industrial:** shielded twisted pair with a 120 Ω nominal impedance, with or without a power pair.

Avoid flat ribbon cable, untwisted pairs, and star-quad cable used as two independent pairs, because these degrade impedance control and noise immunity.

#### Shielding and Grounding

The shield reduces radiated emissions and susceptibility to external fields. How it is connected to earth is a trade-off:

| Shield connection | Advantage | Drawback |
| --- | --- | --- |
| Single point to protective earth | Avoids low-frequency ground loop currents | Poorer high-frequency shielding on long runs |
| Direct at every node | Best high-frequency shielding | Creates ground loops if ground potentials differ |
| Hybrid: one point direct, other nodes via a small capacitor | Balances both concerns | Needs careful component selection |

Follow the specific application profile's rule, because the profiles disagree on the preferred method.

The shield is **not** a signal return. If a **CAN_GND** reference conductor is provided, it keeps the transceivers' common-mode voltage within range. Many ISO 11898-2:2003 transceivers specify a common-mode input range of roughly −2 V to +7 V, while newer parts tolerate wider ranges (for example ±12 V). Large ground potential differences between distant nodes can exceed this range, so use galvanic isolation or a ground reference wire in such cases.

#### Connectors and Pinouts

| Interface | Pin assignment |
| --- | --- |
| DB9 (CANopen-style) | Pin 2 = CAN_L, pin 7 = CAN_H, pin 3 = CAN_GND, pin 5 = optional shield, pin 9 = optional V+ |
| M12 5-pin, A-coded (CANopen/DeviceNet style) | Pin 1 = shield/drain, pin 2 = V+, pin 3 = V−/CAN_GND, pin 4 = CAN_H, pin 5 = CAN_L |
| OBD-II (SAE J1962) | Pin 6 = CAN_H, pin 14 = CAN_L, pin 4 = chassis ground, pin 5 = signal ground, pin 16 = battery + |
| 9-pin Deutsch (SAE J1939-13) | Pin A = ground, pin B = battery +, pin C = CAN_H, pin D = CAN_L, pin E = shield |

Connectors introduce impedance discontinuities. Minimize the unshielded and untwisted length near each connector, and keep the twist as close to the contacts as possible.

---

### Topology

#### Linear Bus (Line) Topology

ISO 11898-2 specifies a **linear bus**: one continuous trunk, a termination resistor at each physical end, and nodes attached along it through very short stubs or directly through in/out connectors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img">
<title>Linear CAN Bus Topology (svg_diagram)</title>
<rect x="0" y="0" width="900" height="330" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Linear CAN Bus Topology (svg_diagram)</text>
<text x="98" y="114" font-family="Arial, sans-serif" font-size="12" fill="#111111">CAN_H</text>
<text x="98" y="170" font-family="Arial, sans-serif" font-size="12" fill="#111111">CAN_L</text>
<line x1="70" y1="120" x2="830" y2="120" stroke="#c0392b" stroke-width="3" />
<line x1="70" y1="150" x2="830" y2="150" stroke="#2471a3" stroke-width="3" />
<line x1="70" y1="120" x2="70" y2="150" stroke="#333333" stroke-width="2" />
<rect x="60" y="127" width="20" height="16" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="70" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">120 Ω</text>
<text x="70" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">terminator</text>
<line x1="830" y1="120" x2="830" y2="150" stroke="#333333" stroke-width="2" />
<rect x="820" y="127" width="20" height="16" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="830" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">120 Ω</text>
<text x="830" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">terminator</text>
<circle cx="240" cy="120" r="4" fill="#c0392b" />
<circle cx="260" cy="150" r="4" fill="#2471a3" />
<line x1="240" y1="120" x2="240" y2="225" stroke="#c0392b" stroke-width="2" />
<line x1="260" y1="150" x2="260" y2="225" stroke="#2471a3" stroke-width="2" />
<rect x="190" y="225" width="120" height="46" fill="#eaf2f8" stroke="#333333" stroke-width="2" />
<text x="250" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Node A</text>
<circle cx="440" cy="120" r="4" fill="#c0392b" />
<circle cx="460" cy="150" r="4" fill="#2471a3" />
<line x1="440" y1="120" x2="440" y2="225" stroke="#c0392b" stroke-width="2" />
<line x1="460" y1="150" x2="460" y2="225" stroke="#2471a3" stroke-width="2" />
<rect x="390" y="225" width="120" height="46" fill="#eaf2f8" stroke="#333333" stroke-width="2" />
<text x="450" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Node B</text>
<circle cx="640" cy="120" r="4" fill="#c0392b" />
<circle cx="660" cy="150" r="4" fill="#2471a3" />
<line x1="640" y1="120" x2="640" y2="225" stroke="#c0392b" stroke-width="2" />
<line x1="660" y1="150" x2="660" y2="225" stroke="#2471a3" stroke-width="2" />
<rect x="590" y="225" width="120" height="46" fill="#eaf2f8" stroke="#333333" stroke-width="2" />
<text x="650" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Node C</text>
<text x="330" y="215" font-family="Arial, sans-serif" font-size="11" fill="#111111">stub (keep short)</text>
<line x1="70" y1="304" x2="830" y2="304" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="298" x2="70" y2="310" stroke="#333333" stroke-width="1.5" />
<line x1="830" y1="298" x2="830" y2="310" stroke="#333333" stroke-width="1.5" />
<text x="450" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Trunk length L (limited by bit rate)</text>
</svg>

Key properties of the linear bus:

- Exactly **two** terminators, one at each end of the trunk, regardless of the number of nodes.
- Nodes in the middle must **not** carry terminators.
- Stubs must be as short as possible. A node connected via an in/out (daisy-chain) connector effectively has a zero-length stub.

#### Stub (Drop Line) Length

A stub is an unterminated branch from the trunk to a node. Stubs cause reflections at the tap point, and these must settle before the receiver samples the bit.

| Profile / source | Typical stub guidance |
| --- | --- |
| ISO 11898-2 at 1 Mbit/s | About 0.3 m maximum |
| SAE J1939-11 (250 kbit/s) | 40 m trunk, stubs up to 1 m, up to 30 nodes |
| DeviceNet | Drop up to 6 m; cumulative drop length 156 m at 125 kbit/s, 78 m at 250 kbit/s, 39 m at 500 kbit/s; thick-cable trunk 500 m, 250 m, and 100 m at those rates |
| CANopen | A table of permitted drop lengths by bus length is given in the CANopen cabling recommendation |

A rule of thumb is that the stub's one-way delay should be a small fraction of the signal rise time, so that the stub behaves as a lumped load rather than a resonant line. [Inference] This is why permitted stub lengths shrink as the bit rate rises.

#### Alternative Topologies

| Topology | Suitability | Comments |
| --- | --- | --- |
| Daisy chain (in/out connectors) | Excellent | Equivalent to a linear bus with zero-length stubs; common in M12 industrial wiring |
| Passive star | Discouraged | Every leg is a stub; reflections multiply and the termination is hard to place |
| Active star (hub/repeater) | Acceptable | Each segment is itself a terminated bus; the hub adds delay |
| Tree | Discouraged | Equivalent to nested stubs; use gateways or repeaters instead |
| Ring | Not natively supported | A closed loop has no termination point and creates reflections; redundancy is normally achieved with dual buses or special devices |

If a passive star cannot be avoided, keep all legs short and of similar length, and distribute termination so that the DC resistance between CAN_H and CAN_L measures about 60 Ω. One common approach is to terminate each of $N$ leaf legs with $R_{branch}=60N$ Ω so that their parallel combination is about 60 Ω. [Inference] This is design-specific, so verify it by simulation and measurement.

#### Repeaters, Bridges, and Gateways

- A **repeater** regenerates the physical signal between two segments of the same bus. All segments form one arbitration domain, so the repeater's propagation delay (in both directions) consumes bit-time budget. Each segment needs its own two terminators.
- A **bridge** or **gateway** forwards frames between independent buses. Each side has its own arbitration and bit timing, so the timing and length limits apply to each side separately.
- **Galvanic isolation** (isolated transceivers or digital isolators) breaks ground loops and is useful between buildings or across large ground potential differences.
- **Optical links** can extend or isolate a bus, and their delay must be included in the timing budget.

#### Fault-Tolerant and Other CAN Physical Layers

**ISO 11898-3 (low-speed, fault-tolerant CAN)** supports up to 125 kbit/s and continues to operate if one of the two wires is open or shorted. It uses **distributed termination**, where each node has its own termination resistors, which allows star and mixed topologies. Because the termination scheme differs fundamentally from ISO 11898-2, never mix the two on the same bus. **Single-wire CAN** (SAE J2411, 33.3 kbit/s) is another variant used in some automotive body networks.

---

### Termination

#### Why Termination Is Required

A signal edge travelling down a line reflects at any impedance discontinuity. The reflection coefficient at a load $Z_L$ on a line of impedance $Z_0$ is:

$$\Gamma=\frac{Z_L-Z_0}{Z_L+Z_0}$$

- Matched load ($Z_L=Z_0$): $\Gamma=0$, with no reflection.
- Open end ($Z_L\to\infty$): $\Gamma=+1$, full reflection.
- Short ($Z_L=0$): $\Gamma=-1$, inverted full reflection.
- A 60 Ω load on a 120 Ω line gives $\Gamma=\frac{60-120}{60+120}=-0.333$.

Reflections superimpose on the data edges as ringing. If the ringing has not settled by the **sample point**, bits can be misread, which causes error frames and retransmissions.

#### Standard (Parallel) Termination

Place one **120 Ω** resistor between CAN_H and CAN_L at **each physical end** of the trunk. The two resistors are in parallel across the bus:

$$R_{bus}=\frac{120\ \Omega}{2}=60\ \Omega$$

- Resistor tolerance is typically ±1% to ±5%. A power rating of 0.25 W or more is common.
- During a dominant bit, about 2 V appears across the termination pair, so each 120 Ω resistor dissipates roughly $\frac{V^{2}}{R}=\frac{4}{120}\approx 33$ mW.
- For long, high-resistance buses, profiles may call for a higher termination value (see the cable table above).

A terminator may be built into a node (for example, a DIP switch or jumper), a connector plug, or a dedicated terminator accessory. Whichever form you use, ensure **exactly two** end terminators exist in the whole network.

#### Verifying Termination by Resistance Measurement

With the bus **powered off**, measure the resistance between CAN_H and CAN_L at any point on the bus:

| Reading | Likely condition |
| --- | --- |
| ≈ 60 Ω (typically 55–65 Ω) | Correct: two 120 Ω terminators |
| ≈ 120 Ω | One terminator missing, or a wire broken between a terminator and the bus |
| ≈ 40 Ω | Three terminators present (extra termination, often an enabled on-board resistor) |
| ≈ 30 Ω | Four terminators present |
| Open or very high | No terminators, or the trunk is broken |
| ≈ 0 Ω | Short between CAN_H and CAN_L |

For $n$ equal terminators of $120\ \Omega$ in parallel, the expected reading is $R=\frac{120}{n}$ Ω.

```mermaid
flowchart TD
    A[Power off the bus and disconnect supplies] --> B[Measure resistance between CAN_H and CAN_L]
    B --> C{Reading}
    C -->|about 60 ohm| D[Termination correct - check wiring and signal quality]
    C -->|about 120 ohm| E[One terminator missing or open path to an end]
    C -->|about 40 ohm or lower| F[Extra terminators - disable on-board 120 ohm links]
    C -->|open circuit or very high| G[No terminators or broken conductor]
    C -->|near 0 ohm| H[Short between CAN_H and CAN_L]
    D --> I[Power on and inspect waveforms with an oscilloscope]
    E --> I
    F --> I
```

#### Split Termination

**Split termination** replaces each 120 Ω resistor with two 60 Ω resistors in series. The centre tap is connected to ground through a capacitor (commonly in the 4.7–10 nF range). The differential load is still 120 Ω per end, but common-mode noise (and the common-mode component of the transceiver's own emissions) is shunted to ground.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img">
<title>Split Termination Circuit (svg_diagram)</title>
<rect x="0" y="0" width="700" height="300" fill="#ffffff" stroke="#999999" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Split Termination Circuit (svg_diagram)</text>
<text x="100" y="64" font-family="Arial, sans-serif" font-size="12" fill="#111111">CAN_H</text>
<text x="100" y="244" font-family="Arial, sans-serif" font-size="12" fill="#111111">CAN_L</text>
<line x1="100" y1="70" x2="500" y2="70" stroke="#c0392b" stroke-width="3" />
<line x1="100" y1="250" x2="500" y2="250" stroke="#2471a3" stroke-width="3" />
<circle cx="300" cy="70" r="4" fill="#c0392b" />
<line x1="300" y1="70" x2="300" y2="95" stroke="#333333" stroke-width="2" />
<rect x="285" y="95" width="30" height="40" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="330" y="120" font-family="Arial, sans-serif" font-size="12" fill="#111111">60 Ω</text>
<line x1="300" y1="135" x2="300" y2="185" stroke="#333333" stroke-width="2" />
<circle cx="300" cy="160" r="4" fill="#333333" />
<rect x="285" y="185" width="30" height="40" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="330" y="210" font-family="Arial, sans-serif" font-size="12" fill="#111111">60 Ω</text>
<line x1="300" y1="225" x2="300" y2="250" stroke="#333333" stroke-width="2" />
<circle cx="300" cy="250" r="4" fill="#2471a3" />
<line x1="300" y1="160" x2="400" y2="160" stroke="#333333" stroke-width="2" />
<line x1="410" y1="142" x2="410" y2="178" stroke="#333333" stroke-width="2" />
<line x1="422" y1="142" x2="422" y2="178" stroke="#333333" stroke-width="2" />
<line x1="400" y1="160" x2="410" y2="160" stroke="#333333" stroke-width="2" />
<line x1="422" y1="160" x2="480" y2="160" stroke="#333333" stroke-width="2" />
<text x="416" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">C = 4.7 nF</text>
<line x1="480" y1="160" x2="480" y2="180" stroke="#333333" stroke-width="2" />
<line x1="466" y1="180" x2="494" y2="180" stroke="#333333" stroke-width="2" />
<line x1="471" y1="186" x2="489" y2="186" stroke="#333333" stroke-width="2" />
<line x1="476" y1="192" x2="484" y2="192" stroke="#333333" stroke-width="2" />
<text x="480" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">GND</text>
<text x="220" y="165" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#111111">centre tap</text>
</svg>

For common-mode signals, CAN_H and CAN_L move together, so the two 60 Ω resistors appear in parallel (30 Ω) to the centre tap. The corner frequency of the resulting low-pass filter is:

$$f_c=\frac{1}{2\pi R_{cm}C}=\frac{1}{2\pi\cdot 30\ \Omega\cdot 4.7\ \text{nF}}\approx 1.13\ \text{MHz}$$

Use split termination only at the two bus ends, like standard termination. The capacitor should be a stable, low-leakage type (for example C0G/NP0 or X7R).

#### Common Termination Mistakes

- **Terminating every node.** Evaluation boards and some devices ship with 120 Ω enabled by default. With $n$ nodes each terminated, the bus reads $\frac{120}{n}$ Ω and overloads transmitters.
- **Terminating at a stub end** instead of at the trunk end.
- **No terminators** on a "short" lab bench setup. This often appears to work at low bit rates and then fails at higher rates.
- **Using the wrong value** (for example 60 Ω, or 1 kΩ) on a 120 Ω cable.
- **Moving a terminator** when extending the bus without removing the old one. The old end resistor now sits mid-bus.

---

### Bit Rate, Length, and Propagation Delay

#### Typical Bit Rate versus Maximum Length

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mbit/s | 25–40 m (depends on source document) |
| 800 kbit/s | 50 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50–62.5 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

These are rules of thumb, not guarantees. The real limit depends on transceiver and controller delays, sample point, oscillator tolerance, and cable quality.

#### Why Length Is Limited

CAN's bitwise arbitration and its in-bit acknowledgement require that a transmitter sees the effect of the farthest node's response **within the same bit**. The signal must travel to the far node, be processed, and return before the transmitter samples. A simplified timing budget is:

$$2\,L\,t_{pd}+t_{loop,TX}+t_{loop,RX}+t_{margin}\le SP\cdot t_{bit}$$

Solving for length:

$$L_{max}\le\frac{SP\cdot t_{bit}-t_{loop,TX}-t_{loop,RX}-t_{margin}}{2\,t_{pd}}$$

Here $SP$ is the sample point (fraction of the bit time), $t_{loop}$ is the transceiver-plus-controller loop delay of each end node, and $t_{margin}$ covers oscillator tolerance, edge uncertainty, and phase buffering. Because the product $L\cdot t_{bit}^{-1}$ is bounded, max length scales inversely with bit rate.

**Example (500 kbit/s):** $t_{bit}=2000$ ns and $SP=0.875$ give a budget of 1750 ns. With $t_{loop,TX}=t_{loop,RX}=150$ ns, $t_{margin}=250$ ns, and $t_{pd}=5$ ns/m:

$$L_{max}\le\frac{1750-150-150-250}{2\cdot5}=120\ \text{m}$$

This is consistent with the usual 100 m guideline once additional margin is applied. [Inference] The delay and margin figures above are illustrative, so use datasheet values for a real design.

---

### Node Loading

Each transceiver presents a differential input resistance $R_{in}$ (often tens of kΩ) across the bus. The transmitter sees the termination pair in parallel with all receiver inputs:

$$R_{load}=\left(\frac{R_{term}}{2}\right)\parallel\left(\frac{R_{in}}{N}\right)$$

ISO 11898-2 transmitters are required to drive a minimum load of roughly 45 Ω, so the bus resistance must not fall below that. Older transceivers were specified for about 30 nodes, while many modern parts support 100 or more. Check the datasheet, because the real limit depends on $R_{in}$, supply tolerance, and the cable.

**Example:** with $R_{term}=120$ Ω and $R_{in}=40$ kΩ, 30 nodes give about 57.4 Ω and 110 nodes give about 51.5 Ω (see the calculator below).

---

### CAN FD and Higher Data Rates

CAN FD uses the same ISO 11898-2 physical layer but switches to a faster bit rate in the data phase, where the sample point is earlier relative to the bit period and edge quality matters much more.

- **Termination** is still 120 Ω at each end, but ringing tolerance is far smaller.
- **Stubs** must be shorter, and topologies should stay as close to a pure line as possible. Star topologies need simulation or measurement at the data-phase rate.
- **Transceivers** for CAN FD are specified for data-phase rates up to 5 Mbit/s (ISO 11898-2:2016) with tighter loop-delay and symmetry limits.
- **CAN SIC** (Signal Improvement Capability, defined by CiA 601-4) transceivers actively suppress ringing after the dominant-to-recessive transition, allowing more tolerant topologies and higher data rates.
- **CAN XL** targets rates around 10 Mbit/s and beyond and defines its own physical-layer extensions. [Unverified] Exact specification numbers and topology rules vary by edition, so consult the current CiA and ISO documents.

---

### EMC and Protection

- **Common-mode choke:** a two-winding choke in series with CAN_H and CAN_L (typical inductance values are tens of µH) suppresses common-mode noise. Choose parts rated for CAN so they do not distort the differential signal.
- **ESD/TVS protection:** place a bidirectional TVS or dedicated CAN ESD array close to the connector. Pick a working voltage above the maximum bus voltage and below the transceiver's absolute maximum.
- **Layout:** keep CAN_H and CAN_L tightly coupled and equal in length on the PCB, and avoid routing them over split planes. Place protection first (nearest the connector), then the choke, then the transceiver.
- **Galvanic isolation:** use isolated transceivers or isolators where ground potentials differ or where safety requires isolation. Remember that the isolated side needs its own supply and ground.
- **Separation:** route CAN cables away from power cables, motor drives, and switching supplies. Cross them at right angles where unavoidable.

---

### Installation Best Practices

1. Use 120 Ω twisted-pair cable rated for CAN, with the conductor size matched to the bus length.
2. Build a **linear bus** (or daisy chain) and keep stubs below the limit for the chosen bit rate.
3. Install **exactly two** terminators at the physical ends, and disable any on-board terminators in middle nodes.
4. Keep the twist right up to the connector and strip as little cable jacket as practical.
5. Connect the shield according to the application profile, and provide a CAN_GND reference or isolation where ground offsets are possible.
6. Maintain a consistent CAN_H/CAN_L wiring convention throughout, and use polarity-keyed connectors where possible.
7. Label terminators and record the topology (lengths, node positions, stub lengths) in documentation.
8. Re-verify termination resistance after every modification, repair, or node addition.

---

### Troubleshooting and Verification

#### Common Symptoms

| Symptom | Probable cause | Check |
| --- | --- | --- |
| Intermittent error frames, bus-off events | Missing, extra, or wrong-value terminators; stubs too long | Resistance between CAN_H and CAN_L (power off) |
| Works at low bit rate, fails at high rate | Reflections or ringing; bit-timing budget exceeded | Oscilloscope at the farthest nodes; lower the bit rate to confirm |
| Nothing communicates | Swapped CAN_H/CAN_L, open conductor, wrong bit rate | Continuity, pin mapping, and configured bit rate on all nodes |
| Errors that appear when a motor or drive starts | Common-mode noise, poor shielding or grounding | Shield connection, cable routing, and common-mode filtering |
| One node disturbs the whole bus | Transceiver fault, node holding bus dominant | Disconnect nodes one at a time and watch for recovery |
| Bus voltage offset or distortion | Ground potential difference | Measure ground difference between nodes; add isolation or a ground reference |

#### Oscilloscope Checks (Powered)

- **Recessive:** CAN_H and CAN_L both near 2.5 V.
- **Dominant:** CAN_H near 3.5 V and CAN_L near 1.5 V, giving roughly 2 V differential.
- Use a differential probe (or two probes with math subtraction) to view $V_{diff}$. Look for overshoot, ringing that persists to the sample point, slow edges, or asymmetry between the rising and falling edges.
- Measure at the **ends** of the bus and at the node farthest from the transmitter, since reflections are worst there.

#### Verification with SocketCAN (Linux)

**Example**

```bash
# Configure the interface
sudo ip link set can0 down
sudo ip link set can0 type can bitrate 500000 sample-point 0.875 restart-ms 100
sudo ip link set can0 up

# Show state, error counters, and bus-error statistics
ip -details -statistics link show can0

# Generate steady traffic (2 ms gap, ID 0x123, 8 random data bytes)
cangen can0 -g 2 -I 123 -L 8 -D r

# Monitor all frames, including error frames
candump -e can0,0:0,#FFFFFFFF
```

A healthy, correctly terminated bus under load should show negligible growth in bus-error and error-warning counters. Rising counters point to reflections, noise, or timing problems. Exact counter behavior and field names depend on the kernel and driver version.

---

### Practical Calculations

**Example**

```python
import math

C = 299_792_458.0  # speed of light, m/s


def delay_ns_per_m(velocity_factor: float) -> float:
    """Propagation delay per metre for a given cable velocity factor."""
    return 1e9 / (velocity_factor * C)


def max_bus_length_m(bitrate_bps: float,
                     sample_point: float = 0.875,
                     t_loop_tx_ns: float = 150.0,
                     t_loop_rx_ns: float = 150.0,
                     margin_ns: float = 250.0,
                     delay_ns_per_metre: float = 5.0) -> float:
    """Simplified loop-delay length estimate (illustrative only)."""
    t_bit_ns = 1e9 / bitrate_bps
    budget_ns = sample_point * t_bit_ns - t_loop_tx_ns - t_loop_rx_ns - margin_ns
    return max(0.0, budget_ns / (2.0 * delay_ns_per_metre))


def reflection_coefficient(z_load: float, z0: float = 120.0) -> float:
    return (z_load - z0) / (z_load + z0)


def parallel(*resistances: float) -> float:
    return 1.0 / sum(1.0 / r for r in resistances)


def transmitter_load(n_nodes: int,
                     r_in_diff: float = 40e3,
                     r_term: float = 120.0,
                     n_terms: int = 2) -> float:
    """Differential load seen by a transmitter."""
    return parallel(r_term / n_terms, r_in_diff / n_nodes)


def split_termination_fc_hz(r_leg: float = 60.0, c_farad: float = 4.7e-9) -> float:
    """Common-mode corner frequency of split termination."""
    r_cm = r_leg / 2.0  # two legs in parallel for common-mode signals
    return 1.0 / (2.0 * math.pi * r_cm * c_farad)


print(f"500 kbit/s max length : {max_bus_length_m(500_000):.1f} m")
print(f"1 Mbit/s  max length  : {max_bus_length_m(1_000_000, sample_point=0.80):.1f} m")
print(f"250 kbit/s max length : {max_bus_length_m(250_000):.1f} m")
print(f"Gamma, 100 ohm load   : {reflection_coefficient(100):.4f}")
print(f"Gamma, 60 ohm load    : {reflection_coefficient(60):.4f}")
print(f"Load, 30 nodes        : {transmitter_load(30):.2f} ohm")
print(f"Load, 110 nodes       : {transmitter_load(110):.2f} ohm")
print(f"Split-term f_c        : {split_termination_fc_hz()/1e6:.2f} MHz")
```

**Output**

```text
500 kbit/s max length : 120.0 m
1 Mbit/s  max length  : 25.0 m
250 kbit/s max length : 295.0 m
Gamma, 100 ohm load   : -0.0909
Gamma, 60 ohm load    : -0.3333
Load, 30 nodes        : 57.42 ohm
Load, 110 nodes       : 51.50 ohm
Split-term f_c        : 1.13 MHz
```

---

### Worked Design Example

**Scenario:** a packaging machine with 22 nodes (drives, I/O, sensors) on a 60 m trunk at 500 kbit/s.

1. **Cable:** shielded twisted pair, 120 Ω nominal, 0.34 mm². This is within the 40–300 m class, and 60 m is well below the 100 m guideline for 500 kbit/s.
2. **Topology:** linear bus using M12 in/out daisy-chain connectors, so no node has a stub longer than the internal PCB trace. Any T-taps are kept at or below about 0.3 m.
3. **Termination:** a 120 Ω terminator plug at the controller end and another in the last drive's free M12 port. All on-board terminators in the other 20 nodes are disabled. Expected reading with power off: about 60 Ω.
4. **Loading:** with $R_{in}=40$ kΩ, $R_{load}\approx 60\parallel(40000/22)\approx 58.1$ Ω, well above the 45 Ω minimum.
5. **Bit timing:** sample point 87.5%, consistent on all nodes.
6. **Shield:** connect to protective earth at the controller cabinet, and use capacitive coupling at the other nodes if the machine profile requires hybrid grounding.
7. **Commissioning:** measure ≈ 60 Ω, power up, check the waveform at the farthest drive, run `cangen` traffic for several minutes, and confirm that error counters stay flat.

---

**Key Points**

- A CAN bus is a **terminated linear transmission line**. Exactly two 120 Ω resistors belong at the two physical ends, and measuring about 60 Ω across CAN_H and CAN_L (unpowered) confirms it.
- Use 120 Ω twisted-pair cable sized for the bus length, and keep **stubs short** (about 0.3 m at 1 Mbit/s, up to about 1 m at 250 kbit/s in J1939).
- **Maximum bus length falls as bit rate rises** because the round-trip signal delay must fit before the sample point.
- **Split termination** adds common-mode filtering and reduces emissions without changing the differential load.
- Stars, trees, and rings are poor fits for a bus designed around reflections and arbitration timing. Use repeaters, gateways, or fault-tolerant physical layers when they are required.
- **CAN FD** and faster variants demand tighter topology control, and SIC transceivers relax some constraints.
- Ground offsets, shield handling, and EMC protection are as important to reliability as the termination itself.

**Conclusion**

Correct cabling, termination, and topology are the foundation of a reliable CAN network. Most field failures trace back to a wrong number of terminators, overlong stubs, unsuitable cable, or ground and shield problems rather than to the protocol itself. A disciplined linear layout, verified resistance, and a measured waveform at the farthest node prevent the majority of these issues.

**Related Topics**

- CAN bit timing, sample point, and synchronization (SJW, propagation segment)
- CAN FD data-phase timing and transceiver delay compensation (TDC)
- CAN SIC and CAN XL physical layers
- ISO 11898-3 fault-tolerant and single-wire CAN
- CANopen, DeviceNet, SAE J1939, and NMEA 2000 cabling specifications
- Galvanic isolation and surge protection design for CAN nodes
- EMC testing (conducted and radiated emissions, immunity) for CAN networks
- Oscilloscope and protocol-analyzer techniques for CAN physical-layer diagnostics
- Bus load calculation and network design with gateways and repeaters