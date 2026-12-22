## DeviceNet Architecture, Power, and Media


### Overview

DeviceNet is a digital, multidrop network for connecting low-level industrial devices (sensors, actuators, drives, push-button stations, valve manifolds, I/O blocks) to higher-level controllers such as PLCs and PCs. It is an adaptation of the **Common Industrial Protocol (CIP)**, an object-oriented protocol maintained by ODVA, running on top of the **Controller Area Network (CAN)** data link, which provides 11-bit-identifier frames with carrier-sense multiple access with bitwise arbitration. Unlike most CAN-based networks, DeviceNet defines its own complete physical layer, including a **five-wire cable that carries both signal and 24 V DC power** to the nodes.

**Key Points**

- Trunk-line/drop-line topology with a maximum of 64 nodes (MAC IDs 0–63).
- Selectable data rates of 125, 250, and 500 kbit/s; maximum trunk length depends on data rate and cable type.
- One cable carries CAN_H, CAN_L, V+, V−, and a shield/drain, so devices can be bus-powered.
- Nominal 24 V DC network power, with devices operating over roughly 11–25 V at their connectors.
- Four media types: thick round, thin round, flat (insulation-displacement), and drop cable.
- Terminated at both trunk ends with 121 Ω resistors.
- Standardized in IEC 61158 / IEC 61784-1 (CPF 2, CIP) and IEC 62026-3 (device-level controller interface); the authoritative technical source is the ODVA CIP specification volume for the DeviceNet adaptation. Behavior and exact limits should be verified against the current ODVA edition and vendor documentation.

### Layered Architecture

DeviceNet maps onto the OSI model as follows. The application layer is CIP (object model, services, device profiles). The transport and connection management behavior is defined by the DeviceNet adaptation of CIP. The data link is CAN (ISO 11898-1, CAN 2.0A, 11-bit identifiers only). The physical layer is DeviceNet-specific and extends ISO 11898 signaling with power distribution, connectors, cables, and topology rules.

```mermaid
flowchart TD
    A["Application Layer: CIP objects, services, device profiles, EDS"]
    B["DeviceNet Adaptation: connection set, explicit and I/O messaging, fragmentation"]
    C["Data Link: CAN 2.0A, 11-bit identifier, arbitration, CRC, ACK"]
    D["Physical Signaling: CAN_H / CAN_L differential, 125/250/500 kbit/s"]
    E["Media: thick, thin, flat cable with V+/V-, connectors, taps, terminators"]
    A --> B --> C --> D --> E
```

### Topology

The network is a **trunk line** with **drop lines**. The trunk is the main backbone cable, terminated at both ends. Drops are short branches connecting individual nodes to the trunk through taps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">DeviceNet Trunk-Drop Topology (svg_diagram)</text>
<line x1="60" y1="140" x2="700" y2="140" stroke="currentColor" stroke-width="4" />
<rect x="40" y="128" width="20" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="700" y="128" width="20" height="24" fill="none" stroke="currentColor" stroke-width="2" />
<text x="50" y="172" text-anchor="middle" fill="currentColor">121 Ω</text>
<text x="710" y="172" text-anchor="middle" fill="currentColor">121 Ω</text>
<text x="380" y="124" text-anchor="middle" fill="currentColor">Trunk line (thick / thin / flat), V+ V- CAN_H CAN_L drain</text>
<line x1="220" y1="140" x2="220" y2="92" stroke="currentColor" stroke-width="2" />
<rect x="175" y="52" width="90" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="70" text-anchor="middle" fill="currentColor">Drive</text>
<text x="220" y="85" text-anchor="middle" fill="currentColor">MAC 5</text>
<line x1="470" y1="140" x2="470" y2="92" stroke="currentColor" stroke-width="2" />
<rect x="425" y="52" width="90" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="470" y="70" text-anchor="middle" fill="currentColor">I/O Block</text>
<text x="470" y="85" text-anchor="middle" fill="currentColor">MAC 12</text>
<line x1="600" y1="140" x2="600" y2="92" stroke="currentColor" stroke-width="2" />
<rect x="555" y="52" width="90" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="600" y="70" text-anchor="middle" fill="currentColor">Sensor</text>
<text x="600" y="85" text-anchor="middle" fill="currentColor">MAC 20</text>
<text x="238" y="118" fill="currentColor" font-size="11">drop ≤ 6 m</text>
<line x1="140" y1="140" x2="140" y2="200" stroke="currentColor" stroke-width="2" />
<rect x="95" y="200" width="90" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="219" text-anchor="middle" fill="currentColor">Scanner</text>
<text x="140" y="235" text-anchor="middle" fill="currentColor">MAC 0</text>
<line x1="380" y1="140" x2="380" y2="200" stroke="currentColor" stroke-width="2" />
<circle cx="380" cy="140" r="6" fill="currentColor" />
<rect x="330" y="200" width="100" height="44" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="219" text-anchor="middle" fill="currentColor">24 V DC</text>
<text x="380" y="235" text-anchor="middle" fill="currentColor">Supply</text>
<text x="380" y="264" text-anchor="middle" fill="currentColor" font-size="11">Power tap with Schottky diode(s) and fuse</text>
<text x="380" y="300" text-anchor="middle" fill="currentColor" font-size="11">Single ground point (V- and shield) near the supply</text>
</svg>

### Node Addressing and Capacity

- Each node has a 6-bit **MAC ID** from 0 to 63, which gives the 64-node maximum. MAC IDs must be unique on a network; a duplicate-MAC-ID check runs at power-up, and a node that detects a conflict does not go online.
- MAC IDs are commonly set with rotary or DIP switches, or via software configuration tools. The ODVA spec lists 63 as the commonly used factory default for unconfigured devices, so a new device can be reached for commissioning (vendor-dependent).
- All nodes on a network must run at the same data rate. Some devices support optional **autobaud** detection, where the node listens for valid traffic and adopts the observed rate; support varies by vendor.
- The practical node count is often smaller than 64 because of the **power budget**, cable length, and the cumulative drop-length allowance.

### CAN Data Link Essentials Used by DeviceNet

DeviceNet uses only **CAN 2.0A (11-bit) identifiers**. The identifier encodes both message priority and the logical meaning of the frame, and is divided into four **message groups**:

| Message Group | Identifier Bits (10 → 0) | Typical Use |
| --- | --- | --- |
| Group 1 | `0` + 4-bit message ID + 6-bit source MAC ID | High-priority I/O responses (poll response, bit-strobe response, change-of-state/cyclic messages) |
| Group 2 | `10` + 6-bit MAC ID + 3-bit message ID | Master-to-slave I/O commands, explicit request/response, duplicate-MAC-ID check, unconnected explicit requests |
| Group 3 | `11` + 3-bit message ID + 6-bit source MAC ID | Explicit messaging for nodes that use the dynamic connection set (via UCMM) |
| Group 4 | `11111` + 6-bit message ID | Reserved; offline connection set |

A lower numeric identifier wins arbitration, so Group 1 traffic has priority over Group 2, and so on.

**Message types.** *Explicit messages* carry a CIP service request/response (for example, Get_Attribute_Single) for configuration and diagnostics. *I/O messages* carry only process data, with meaning implied by the connection and its associated Assembly object. A CAN frame carries at most 8 data bytes; larger payloads use DeviceNet fragmentation.

**I/O connection types.**

| Type | Behavior |
| --- | --- |
| Polled | The scanner sends a command to each slave and the slave replies with its input data. |
| Bit-strobed | The scanner broadcasts one 8-byte frame; each node uses its own bit (one bit per MAC ID) to decide whether to respond, and the response carries up to 8 bytes of input. |
| Change-of-state (COS) | A node transmits when its data changes, usually with a background heartbeat. |
| Cyclic | A node transmits at a configured time interval. |

**Frame timing.** A standard CAN frame with $n$ data bytes occupies about $47 + 8n$ bits on the wire including interframe space, before stuffing. For $n = 8$, that is 111 bits, up to about 135 bits in the worst case with bit stuffing.

$$t_{frame} = \frac{N_{bits}}{f_{bit}}$$

| Data Rate | Bit Time | 8-Byte Frame, No Stuffing (111 bits) | Worst Case (135 bits) |
| --- | --- | --- | --- |
| 125 kbit/s | 8 µs | ≈ 0.89 ms | ≈ 1.08 ms |
| 250 kbit/s | 4 µs | ≈ 0.44 ms | ≈ 0.54 ms |
| 500 kbit/s | 2 µs | ≈ 0.22 ms | ≈ 0.27 ms |

An idealized poll cycle for $N$ slaves needs about $2N$ frames, ignoring device processing time. [Inference] Real scan times are typically longer because of device response latency, scanner processing, and explicit traffic.

### Physical Signaling

- **Differential signaling.** The bus uses two signal wires, CAN_H and CAN_L. A *dominant* bit drives CAN_H high and CAN_L low; a *recessive* bit lets both float to about the same level via the network.
- **Transceivers.** Nodes use CAN transceivers powered from the network V+ and V−. The DeviceNet physical layer is intended to tolerate the common-mode shifts caused by voltage drop along the V− conductor, so transceiver selection and isolation matter. Check the device vendor's data and the ODVA electrical specification for common-mode limits.
- **Optical isolation** between the transceiver side (bus powered) and the device's internal circuitry is commonly used to reduce ground-loop and noise problems, though it is not required for every device.
- **Reverse-polarity protection** is expected on bus-powered devices, so that accidental swapping of V+ and V− does not damage the node.
- **Data rate vs. distance.** Higher bit rates leave less time for signal propagation within each bit, so the maximum trunk length falls as the rate rises.

### Media: Cable Types

DeviceNet specifies several cables that share the same five signal/power functions (flat cable omits the drain).

| Wire | Color (Round Cable) | Function |
| --- | --- | --- |
| V+ | Red | +24 V DC network power |
| CAN_H | White | CAN high signal |
| Drain / shield | Bare | Shield drain wire |
| CAN_L | Blue | CAN low signal |
| V− | Black | Network power return |

| Property | Thick Round Cable | Thin Round Cable | Flat Cable |
| --- | --- | --- | --- |
| Conductors | 5 (shielded; signal pair and power pair, plus drain) | 5 (shielded; signal pair and power pair, plus drain) | 4 (V+, V−, CAN_H, CAN_L; no drain) |
| Signal pair | Approximately 18 AWG, twisted | Approximately 24 AWG, twisted | Flat, keyed profile |
| Power pair | Approximately 15 AWG | Approximately 22 AWG | Flat-cable power conductors |
| Current rating (typical) | 8 A | 3 A | Up to 8 A |
| Characteristic impedance | Nominally 120 Ω | Nominally 120 Ω | Nominally 120 Ω |
| Typical role | Long trunk | Short trunk or drop | Trunk with insulation-displacement taps |
| Connection method | Open-style or sealed connectors | Open-style or sealed connectors | Insulation-displacement taps (IDC) |

Approximate gauge values and current ratings vary slightly by cable standard and manufacturer; use the manufacturer datasheet for design.

**Maximum trunk length by data rate and cable.**

| Data Rate | Thick Trunk | Thin Trunk | Flat Trunk |
| --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 420 m |
| 250 kbit/s | 250 m | 100 m | 200 m |
| 500 kbit/s | 100 m | 100 m | 75 m |

**Mixed trunk (thick and thin).** When thin cable is used on the trunk together with thick cable, the combined limits follow:

$$L_{thick} + 5 L_{thin} \le 500\ \text{m} \quad (125\ \text{kbit/s})$$



$$L_{thick} + 2.5 L_{thin} \le 250\ \text{m} \quad (250\ \text{kbit/s})$$



$$L_{thick} + L_{thin} \le 100\ \text{m} \quad (500\ \text{kbit/s})$$

**Drop lines.**

- Each drop is at most **6 m (20 ft)** from the trunk to the node.
- The **cumulative drop length** (sum of all drop lengths on the network) is limited by data rate:

| Data Rate | Maximum Cumulative Drop Length |
| --- | --- |
| 125 kbit/s | 156 m |
| 250 kbit/s | 78 m |
| 500 kbit/s | 39 m |

- Drops are typically thin cable. A drop may feed more than one node through a multiport tap, and the total length of all branches counts toward the cumulative limit.
- Drop cable carries power too, and its voltage drop adds to the trunk's drop.

### Media: Connectors and Pinouts

**Open-style (screw-terminal, pluggable) connector, 5 pins:**

| Pin | Color | Signal |
| --- | --- | --- |
| 1 | Black | V− |
| 2 | Blue | CAN_L |
| 3 | Bare | Drain / shield |
| 4 | White | CAN_H |
| 5 | Red | V+ |

**Sealed connectors (Mini-style 7/8"-16UN, commonly used on trunks; Micro-style M12, commonly used on thin cable and drops), 5 pins:**

| Pin | Color | Signal |
| --- | --- | --- |
| 1 | Bare | Drain / shield |
| 2 | Red | V+ |
| 3 | Black | V− |
| 4 | White | CAN_H |
| 5 | Blue | CAN_L |

Always confirm pin numbering against the specific connector standard or product drawing, since male and female views are mirrored and vendors use different keying.

**Taps and accessories.**

- **T-tap / multiport tap**: joins a drop to the trunk (open-style or sealed).
- **Power tap**: connects a network power supply to the trunk. It typically includes Schottky diodes to prevent supplies from back-feeding one another, and may include fuses or circuit breakers.
- **Flat-cable taps**: IDC-based taps that pierce the cable insulation, with sealed (IP67) variants.
- **Terminating resistors**: plug-in or screw-in types for open and sealed connectors.

### Termination

- Place one **121 Ω, 1%, ¼ W (metal film)** resistor between CAN_H and CAN_L at **each end of the trunk**, and nowhere else. Carbon-composition resistors are not appropriate.
- Drops are never terminated.
- Nodes themselves do not provide termination.
- With power removed, the measured resistance between CAN_H and CAN_L should be about **60 Ω** (two 121 Ω resistors in parallel, ≈ 60.5 Ω). A reading near 121 Ω suggests one terminator is missing; a reading well below 60 Ω suggests an extra terminator or a short.

### Network Power

#### Power Distribution Concept

The V+/V− pair delivers **24 V DC** from one or more network power supplies to bus-powered devices. Devices must function over a range at their own connector of approximately **11 V to 25 V**. The two key limits for network power design are the **current limit of the cable** and the **voltage drop** along the conductors.

| Parameter | Typical Specification Value |
| --- | --- |
| Nominal supply voltage | 24 V DC |
| Minimum device voltage at connector | ≈ 11 V |
| Maximum device voltage | ≈ 25 V |
| Maximum voltage drop per power conductor (V+ and V− each) | 5 V |
| Maximum trunk current, thick cable | 8 A |
| Maximum trunk current, thin cable | 3 A |

The supply is expected to have a tight output tolerance and low ripple, and many installations use a supply dedicated to the network and separate from the supplies for outputs and field power. Check the supply datasheet and ODVA guidance for exact regulation, ripple, and Class 2 requirements for your installation.

#### Voltage Drop Calculation

The drop on each power conductor is Ohm's law over the conductor length and carried current:

$$V_{drop} = I \times R_{m} \times L$$

where $R_m$ is the conductor resistance in Ω/m for **one** power conductor, $I$ is the current through that segment, and $L$ is its length. The same drop occurs on V−, so the voltage available at a device is approximately:

$$V_{node} = V_{supply} - 2 \times V_{drop}$$

The design must satisfy both:

$$V_{drop} \le 5\ \text{V per conductor} \qquad \text{and} \qquad V_{node} \ge 11\ \text{V}$$

**Simplified worst case: all load lumped at the far end of a thick trunk.** The maximum current is limited by the 5 V budget:

$$I_{max} = \min\left(8\ \text{A},\ \frac{5\ \text{V}}{R_m L}\right)$$

Using an illustrative thick-cable power conductor resistance of about $R_m \approx 0.0109\ \Omega/\text{m}$ (verify against the cable datasheet), the derived values are approximately:

| Distance from Supply | Maximum Lumped Current (Approx.) |
| --- | --- |
| 25 m | 8.0 A (cable-limited) |
| 50 m | 8.0 A (cable-limited) |
| 75 m | 6.1 A |
| 100 m | 4.6 A |
| 150 m | 3.1 A |
| 200 m | 2.3 A |
| 250 m | 1.8 A |
| 300 m | 1.5 A |
| 350 m | 1.3 A |
| 400 m | 1.1 A |
| 450 m | 1.0 A |
| 500 m | 0.9 A |

ODVA and cable manufacturers publish authoritative current-versus-distance tables; the numbers above are derived and may differ slightly. Thin cable has a much higher power-conductor resistance (about 22 AWG), so its permissible current falls off far faster with distance, and its 3 A cap is reached only over very short runs.

**Example: distributed loads on one thick trunk, supply at one end.**

Assume four nodes at 50 m, 120 m, 200 m, and 280 m drawing 0.15 A, 0.30 A, 0.25 A, and 0.20 A (0.90 A total), a 24 V supply, and $R_m = 0.0109\ \Omega/\text{m}$. Each segment carries the sum of all loads beyond it:

```python
R_PER_M = 0.0109          # ohm/m per power conductor (illustrative thick-cable value)
SUPPLY_V = 24.0
MIN_NODE_V = 11.0
MAX_CONDUCTOR_DROP = 5.0

# (position_m, load_A) along one trunk, supply at 0 m
nodes = [(50, 0.15), (120, 0.30), (200, 0.25), (280, 0.20)]

remaining = sum(i for _, i in nodes)
prev_x = 0.0
cum_drop = 0.0

for x, i_node in nodes:
    cum_drop += remaining * (x - prev_x) * R_PER_M
    v_node = SUPPLY_V - 2 * cum_drop
    ok = cum_drop <= MAX_CONDUCTOR_DROP and v_node >= MIN_NODE_V
    status = "OK" if ok else "FAIL"
    print(f"{x:>4} m  drop/conductor={cum_drop:.2f} V  node voltage={v_node:.2f} V  {status}")
    remaining -= i_node
    prev_x = x
```

**Output**

```text
  50 m  drop/conductor=0.49 V  node voltage=23.02 V  OK
 120 m  drop/conductor=1.06 V  node voltage=21.87 V  OK
 200 m  drop/conductor=1.46 V  node voltage=21.09 V  OK
 280 m  drop/conductor=1.63 V  node voltage=20.74 V  OK
```

This model ignores drop-cable resistance, connector contact resistance, and supply tolerance. Add margin for each.

**Example: relocating the supply.** A 300 m thick trunk carrying a 4 A load at the far end drops about $4 \times 300 \times 0.0109 \approx 13.1\ \text{V}$ per conductor, which fails the 5 V limit. Placing the supply at the center creates two 150 m legs carrying about 2 A each, giving a drop of about $2 \times 150 \times 0.0109 \approx 3.3\ \text{V}$ per conductor and about 17.5 V at the far nodes, which passes.

#### Supply Placement and Redundancy

- **Center-feeding** the network with a supply (or placing supplies at the heaviest loads) reduces current and drop on each cable leg.
- Multiple supplies may be used on one network, but each must connect through its own **power tap** with an isolating Schottky diode, so that supplies do not conflict or back-feed. The V+ conductor then feeds both directions from the tap, subject to the cable current limit.
- To avoid exceeding the cable's rated current (8 A thick, 3 A thin), use current-limited supplies, fuses or breakers at the tap, or split the network into power segments. Many installations also use supplies that meet Class 2 power limits, which restricts the available current regardless of cable rating.
- Plan for **hot insertion**: because devices can be connected while the network is powered, devices are designed with limited inrush current, and supplies should tolerate the aggregate transient.

### Grounding and Shielding

- Connect the **shield/drain and V−** to earth ground at **only one point**, close to the power supply, preferably near the physical middle of the network. Multiple ground points create ground loops and can inject noise.
- Do not ground V− or the shield at individual nodes unless the device vendor explicitly requires it; many devices intentionally isolate the shield from the chassis.
- Keep network cable separated from high-voltage power wiring, drives, and motor cables, and cross them at right angles where unavoidable.
- Use shielded cable end to end, and maintain shield continuity through taps and connectors.
- Flat cable has no drain wire, so it depends on correct installation, enclosure bonding, and separation from noise sources for EMC performance.

### Installation Design Rules

1. Choose the data rate first, then confirm trunk length, cable type, and cumulative drop budget are within the limits for that rate.
2. Keep every drop at or under 6 m, and track the total of all drops.
3. Calculate the power budget for every segment (current per leg, voltage drop per conductor, minimum node voltage).
4. Select supply location(s) and power taps; add fusing where the cable rating could be exceeded.
5. Place exactly two 121 Ω terminators at the trunk ends.
6. Ground the shield and V− at one point only.
7. Assign unique MAC IDs and consistent data rates, and document them.
8. Route the cable away from noise sources, and use sealed connectors where washdown or vibration is a concern.

### Commissioning and Verification

**Check with power off:**

- Resistance between CAN_H and CAN_L ≈ 60 Ω.
- No short between V+ and V−, or from any signal conductor to the shield.
- Shield and V− connected to ground at one point only.

**Check with power on:**

- Voltage between V+ and V− at the supply is about 24 V.
- Voltage at each node (measure at the device connector) is at least 11 V, ideally with margin.
- Check network status indicators (module and network LEDs) on each device, and confirm that all MAC IDs appear in the scanner's scan list.
- Where available, use a network analyzer or a DeviceNet traffic monitor to check bus loading, error counters, and bus-off events.

### Troubleshooting

| Symptom | Possible Cause | Check |
| --- | --- | --- |
| No nodes appear | No power, wrong data rate, terminators missing, CAN_H/CAN_L swapped | Supply voltage, scanner rate, 60 Ω reading, wiring |
| One node offline | Duplicate MAC ID, wrong baud rate, node below minimum voltage, damaged drop | MAC ID, baud setting, voltage at node, drop continuity |
| Intermittent dropouts | Low voltage at far nodes, noise, loose connectors, extra ground points | Voltage drop, shield grounding, connector seating, cable routing |
| High error counts | Marginal terminations, excessive length for data rate, EMI | Resistance, trunk and drop length vs. data rate, noise sources |
| Supply overload or fuse trips | Total current exceeds supply or cable rating, short on drop | Current budget, isolate branches one at a time |
| Nodes drop out when others are connected | Insufficient power budget, inrush | Supply sizing, power tap and cable current |

Exact diagnostic behavior (LED patterns, fault codes, bus-off recovery) is vendor- and firmware-dependent.

### Common Pitfalls

- Exceeding the cumulative drop length or a single 6 m drop.
- Terminating at nodes, or using more than two terminators.
- Using thin cable for long trunks with high-current loads.
- Feeding the network from the end rather than the center, so the far nodes sit near 11 V.
- Powering outputs from the network supply instead of using separate supplies.
- Grounding V− or the shield at multiple points.
- Mixing data rates, or leaving duplicate MAC IDs after copying device configurations.
- Ignoring voltage drop in drop cables and connectors.

**Conclusion**

DeviceNet's value comes from combining CAN's robust arbitration and error handling with a physical layer designed for plant-floor installation: a single five-wire cable that carries both data and device power, a simple trunk-drop topology, standardized connectors, and clear distance rules. Reliable operation depends on respecting the data-rate/length limits, calculating the power budget (current and voltage drop on each conductor), terminating exactly at both ends, and grounding at a single point.

**Related Topics**

- CIP object model: Identity, DeviceNet, Connection, Assembly, and Parameter objects
- DeviceNet predefined master/slave connection set and UCMM
- Electronic Data Sheets (EDS) and device configuration
- DeviceNet scanner and adapter configuration, scan list, and I/O mapping
- DeviceNet safety (CIP Safety on DeviceNet)
- CAN physical layer (ISO 11898-2) and transceiver characteristics
- EMC, shielding, and grounding practices for industrial networks
- Network diagnostics: analyzers, error counters, and bus-off behavior
- Comparison with other CAN-based protocols (CANopen, J1939) and with EtherNet/IP