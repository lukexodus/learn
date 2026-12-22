## AS-Interface Architecture and Topology

### Overview

AS-Interface (Actuator-Sensor Interface, AS-i) is a bit-oriented network for the lowest level of the automation hierarchy. It connects binary sensors and actuators (proximity switches, push buttons, valves, contactors) to a controller through a single two-wire cable that carries both data and power. It is standardized as IEC 62026-2 (also EN 50295) and maintained by the AS-International Association. Its goal is to replace parallel point-to-point wiring and large I/O terminal blocks with a simple, low-cost installation.

**Key Points**

- **Single master, multiple slaves**: One master polls every slave cyclically. There is no slave-initiated communication.
- **Slave capacity**: Up to 31 standard slaves, or up to 62 with A/B (extended) addressing.
- **Deterministic cycle**: Typically ≤ 5 ms for 31 slaves and ≤ 10 ms for 62 A/B slaves.
- **Cable**: A two-core, unshielded, profiled (polarity-protected) yellow flat cable, nominally 2 × 1.5 mm², carrying data and roughly 30 V DC power.
- **Contacting**: Insulation-piercing technology. Slaves can be attached anywhere along the cable without cutting it.
- **Free topology**: Line, tree and star layouts are allowed, with no terminating resistors.
- **Length**: ≤ 100 m of total cable per segment, extendable with repeaters (commonly to 300 m).
- **Safety**: Safety-related signals (ASIsafe) share the same cable as standard data.

### Position in the Automation Hierarchy

AS-i sits below fieldbuses and Industrial Ethernet. A fieldbus (for example PROFINET, PROFIBUS DP, EtherNet/IP, Modbus TCP) connects controllers and intelligent devices. AS-i collects simple binary I/O at the machine level. The AS-i master typically appears to the controller as a gateway device whose process image contains the slaves' input and output bits.

```mermaid
flowchart TD
    MES["Enterprise / MES level"] --> CTRL["Controller (PLC / PC)"]
    CTRL -->|"Fieldbus / Industrial Ethernet"| GW["AS-i Master / Gateway"]
    GW --- BUS(("AS-i yellow cable: data + power"))
    PSU["AS-i power supply with data decoupling"] --- BUS
    BUS --- S1["Sensor slave"]
    BUS --- S2["Valve / actuator slave"]
    BUS --- S3["I/O module for conventional devices"]
    BUS --- S4["Safety slave"]
```

### Architecture Components

| Component | Role |
| --- | --- |
| **Master** | Polls slaves, manages configuration, handles parameter and address calls, and exposes data to a controller. It can be a gateway to a fieldbus, a controller-integrated communication processor, or a PC card. |
| **Slave** | Contains an AS-i ASIC (or equivalent) with a transceiver, non-volatile memory for address, ID codes and parameters, and 4 data pins. It is either integrated into a sensor or actuator or provided as a module for conventional devices. |
| **AS-i power supply** | A special supply of roughly 30 V DC (typically specified as 29.5–31.6 V) with integrated data decoupling. A conventional regulated 24 V supply cannot be used, because its low output impedance would short-circuit the data signal. |
| **Cable** | Yellow profiled flat cable for data and power. Related profiled cables carry auxiliary power (black for 24 V DC, red for 120/230 V AC). |
| **Repeater / extender** | Extend the network beyond the length limit of a single segment (device-specific rules apply). |
| **Addressing device** | A handheld unit, or a master function, that assigns slave addresses. |
| **Safety monitor** | Passively observes the safe slaves' data and switches safety outputs (ASIsafe). |

The supply, master and slaves are all electrically floating (PELV). Many masters and power supplies include ground-fault monitoring [typical behavior; varies by product].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif">
<title>AS-Interface Network Architecture (svg_diagram)</title>
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">AS-Interface Network Architecture (svg_diagram)</text>
<rect x="290" y="40" width="220" height="30" rx="6" fill="#e8eef7" stroke="#34495e" />
<text x="400" y="60" text-anchor="middle" font-size="12" fill="#111111">Fieldbus / Industrial Ethernet</text>
<line x1="400" y1="70" x2="400" y2="96" stroke="#34495e" stroke-width="2" stroke-dasharray="5,3" />
<rect x="290" y="96" width="220" height="44" rx="6" fill="#d6eaf8" stroke="#34495e" />
<text x="400" y="116" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">AS-i Master / Gateway</text>
<text x="400" y="132" text-anchor="middle" font-size="11" fill="#111111">single master, cyclic polling</text>
<rect x="40" y="96" width="190" height="44" rx="6" fill="#fdebd0" stroke="#34495e" />
<text x="135" y="116" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">AS-i Power Supply #1</text>
<text x="135" y="132" text-anchor="middle" font-size="11" fill="#111111">~30 V DC + data decoupling</text>
<rect x="590" y="96" width="190" height="44" rx="6" fill="#fdebd0" stroke="#34495e" />
<text x="685" y="116" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">AS-i Power Supply #2</text>
<text x="685" y="132" text-anchor="middle" font-size="11" fill="#111111">powers segment 2</text>
<line x1="400" y1="140" x2="400" y2="190" stroke="#34495e" stroke-width="2" />
<line x1="135" y1="140" x2="135" y2="190" stroke="#34495e" stroke-width="2" />
<line x1="685" y1="140" x2="685" y2="190" stroke="#34495e" stroke-width="2" />
<line x1="40" y1="190" x2="510" y2="190" stroke="#e5b800" stroke-width="7" />
<rect x="510" y="174" width="60" height="32" rx="4" fill="#e8daef" stroke="#34495e" />
<text x="540" y="194" text-anchor="middle" font-size="11" fill="#111111">Repeater</text>
<line x1="570" y1="190" x2="780" y2="190" stroke="#e5b800" stroke-width="7" />
<line x1="95" y1="190" x2="95" y2="240" stroke="#e5b800" stroke-width="3" />
<line x1="215" y1="190" x2="215" y2="240" stroke="#e5b800" stroke-width="3" />
<line x1="335" y1="190" x2="335" y2="240" stroke="#e5b800" stroke-width="3" />
<line x1="455" y1="190" x2="455" y2="240" stroke="#e5b800" stroke-width="3" />
<line x1="630" y1="190" x2="630" y2="240" stroke="#e5b800" stroke-width="3" />
<line x1="730" y1="190" x2="730" y2="240" stroke="#e5b800" stroke-width="3" />
<rect x="45" y="240" width="100" height="50" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="95" y="261" text-anchor="middle" font-size="11" fill="#111111">Sensor slave</text>
<text x="95" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 1</text>
<rect x="165" y="240" width="100" height="50" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="215" y="261" text-anchor="middle" font-size="11" fill="#111111">I/O module</text>
<text x="215" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 2</text>
<rect x="285" y="240" width="100" height="50" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="335" y="261" text-anchor="middle" font-size="11" fill="#111111">Valve terminal</text>
<text x="335" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 3</text>
<rect x="405" y="240" width="100" height="50" rx="6" fill="#fadbd8" stroke="#34495e" />
<text x="455" y="261" text-anchor="middle" font-size="11" fill="#111111">Safe slave</text>
<text x="455" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 4</text>
<rect x="585" y="240" width="90" height="50" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="630" y="261" text-anchor="middle" font-size="11" fill="#111111">Slave</text>
<text x="630" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 5</text>
<rect x="685" y="240" width="90" height="50" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="730" y="261" text-anchor="middle" font-size="11" fill="#111111">A/B slave</text>
<text x="730" y="277" text-anchor="middle" font-size="11" fill="#111111">Addr 6A</text>
<line x1="45" y1="302" x2="505" y2="302" stroke="#34495e" stroke-width="1" />
<line x1="585" y1="302" x2="775" y2="302" stroke="#34495e" stroke-width="1" />
<text x="275" y="318" text-anchor="middle" font-size="11" fill="#111111">Segment 1 (cable incl. branches ≤ 100 m)</text>
<text x="680" y="318" text-anchor="middle" font-size="11" fill="#111111">Segment 2 (≤ 100 m)</text>
<line x1="40" y1="350" x2="80" y2="350" stroke="#e5b800" stroke-width="6" />
<text x="90" y="354" font-size="11" fill="#111111">AS-i yellow cable (data + power)</text>
<line x1="330" y1="350" x2="370" y2="350" stroke="#34495e" stroke-width="2" stroke-dasharray="5,3" />
<text x="380" y="354" font-size="11" fill="#111111">Fieldbus link to controller</text>
<text x="40" y="378" font-size="11" fill="#111111">Repeater joins segments into one address space; each segment has its own power supply.</text>
</svg>

### Communication Principle: Single-Master Cyclic Polling

Under single-master cyclic polling, the master sends a request to one addressed slave, and that slave answers immediately. The master then moves to the next address. A slave never transmits unless asked, so there are no collisions and the timing is deterministic.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant SN as Slave N
    M->>S1: Master call (14 bits): output data
    S1-->>M: Slave response (7 bits): input data
    M->>S2: Master call (14 bits)
    S2-->>M: Slave response (7 bits)
    M->>SN: Master call (14 bits)
    SN-->>M: Slave response (7 bits)
    Note over M: One management call inserted per cycle (parameter, address, new-slave detection)
```

**Telegram structure**

| Frame | Length | Fields |
| --- | --- | --- |
| Master call | 14 bits | Start bit (ST), control bit (CB), 5 address bits (A4–A0), 5 information bits (I4–I0), parity (PB), end bit (EB) |
| Slave response | 7 bits | Start bit, 4 data bits (I3–I0), parity, end bit |

The control bit distinguishes data-type calls from command-type calls such as address deletion, slave reset and ID/status reads. Verify the exact bit encoding against IEC 62026-2.

**Master call types** (names vary slightly between documents):

- Data exchange (cyclic I/O)
- Write parameter
- Address assignment
- Delete address
- Reset slave
- Read I/O configuration, ID code, extended ID codes and status

**Timing**

Bit rate is 166.7 kbit/s, so the bit time is:

$$t_b = \frac{1}{166.7\ \text{kbit/s}} \approx 6\ \mu s$$

One master-call/slave-response exchange, including the pauses between frames, takes about 26 bit times:

$$T_{ex} \approx 26 \cdot t_b \approx 156\ \mu s$$

A full cycle is commonly explained as 31 data exchanges plus one management slot:

$$T_{cycle} \approx (N + 1) \cdot T_{ex} = 32 \cdot 156\ \mu s \approx 5\ \text{ms}$$

With A/B addressing, the A and B slaves sharing an address number are polled in alternating cycles, so each slave is serviced once per double cycle (≈ 10 ms) [the exact pause values are an inference from the nominal cycle times; exact timing varies by implementation].

### Physical Layer

**Cable and connection**

- Profiled, unshielded two-core flat cable, nominally 2 × 1.5 mm². The profile prevents reverse-polarity connection.
- Slaves connect with insulation-piercing contacts. The cable's elastomer insulation typically re-seals after removal, which supports IP67 installations.
- Typical current-carrying capacity of the yellow cable is up to about 8 A [verify against cable data].
- Auxiliary profiled cables:

| Colour | Purpose |
| --- | --- |
| Yellow | AS-i data + power (≈ 30 V DC) |
| Black | Auxiliary 24 V DC for actuators |
| Red | Auxiliary 120/230 V AC |

**Power**

- Supply output is roughly 29.5–31.6 V DC. Slaves typically operate down to about 18.5 V DC. This leaves a theoretical window of about 11 V, but practical designs keep voltage drop much lower.
- The supply's data decoupling (inductive) lets the data signal ride on the DC supply without being shorted.

**Modulation: Alternating Pulse Modulation (APM)**

- Data bits are Manchester-encoded and transmitted as smooth (sin²-shaped) pulses superimposed on the DC supply.
- The master's requests appear as voltage pulses. A slave's response is produced as a current modulation that the supply's decoupling network turns into voltage pulses [verify details against the specification].
- Frame checks include parity, start/end bits and pulse-pattern validation. Corrupted telegrams are repeated by the master and counted in diagnostics.

### Slave Data Model and Profiles

Each standard slave exposes:

- **4 data inputs** (D0–D3 to the master)
- **4 data outputs** (from the master); for A/B slaves only **3**, because one bit selects the A or B slave
- **4 parameter bits** (P0–P3), written by the master and echoed back, used for configuration such as sensitivity or modes
- **Identification codes**: IO code, ID code, ID1 and ID2 codes, which together define the slave profile (notation such as S-x.y.z)

Slave maximums by address scheme:

| Scheme | Slaves | Data per slave | Maximum I/O |
| --- | --- | --- | --- |
| Standard | 31 | 4 in / 4 out | 124 in / 124 out |
| A/B | 62 | 4 in / 3 out | 248 in / 186 out |

### Master Data Model and Operating Modes

Masters maintain internal lists describing the network:

- **LDS** (List of Detected Slaves): slaves currently responding.
- **LPS** (List of Projected Slaves): slaves expected, from the stored configuration.
- **LAS** (List of Active Slaves): slaves currently exchanging data.
- **LPF** (List of Peripheral Faults): slaves reporting a peripheral fault.
- **CDI** (Configuration Data Image): the expected profile (IO/ID/ID1/ID2 codes) and parameters per slave.

**Operating modes**

- **Configuration mode**: Every detected slave is activated, which is useful during commissioning. The current network can be stored as the projected configuration.
- **Protected mode**: Only projected slaves whose codes match the CDI are activated, and a mismatch raises a configuration error flag.

**Automatic address assignment**: In protected mode, if exactly one slave fails and its replacement still has address 0 and a matching profile, the master can assign the missing address to it automatically.

### Addressing

1. New slaves ship with address 0, the reserved "unaddressed" address.
2. The slave is given an address (1–31 or 1A–31A/1B–31B) via a handheld addressing device or a master function. The address is stored in non-volatile memory.
3. Address assignment must be unique. Two slaves with the same address cause telegram collisions, because both answer the same call.
4. Only A/B-capable slaves can share an address number as an A and B pair, and the master must also support A/B addressing.

### Topology

AS-i allows a **free topology**. The cable is a passive, shared pair, and the electrical design needs no terminating resistors, so branches can be created at any point.

| Topology | Description | Notes |
| --- | --- | --- |
| Line (bus) | Slaves along a single cable | Simple, common on conveyors |
| Tree / branched | Cable splits using branch connections | Total length counts, not only the longest path |
| Star | Several branches from one distribution point | Convenient for machine clusters |
| Ring | A closed loop is not an intended design | [Unverified] Behavior and support vary by vendor; avoid unless the manufacturer explicitly supports it |

```mermaid
flowchart LR
    subgraph Line["Line / bus"]
        direction LR
        M1["Master + PSU"] --- A1["Slave"] --- A2["Slave"] --- A3["Slave"]
    end
    subgraph Tree["Tree / branched"]
        direction LR
        M2["Master + PSU"] --- T1["Branch point"]
        T1 --- B1["Slave"]
        T1 --- T2["Branch point"]
        T2 --- B2["Slave"]
        T2 --- B3["Slave"]
    end
    subgraph Star["Star"]
        direction LR
        M3["Master + PSU"] --- D["Distribution point"]
        D --- C1["Slave"]
        D --- C2["Slave"]
        D --- C3["Slave"]
    end
```

**Length rules**

- The sum of all cable lengths in a segment, including all branches, must not exceed about 100 m.
- A repeater regenerates the signal and creates a new segment. Two repeaters in series typically allow up to about 300 m in total. Each downstream segment normally needs its own AS-i power supply [typical; verify against repeater data].
- Extender products can add further length, but with product-specific restrictions on count and placement [Unverified: consult the manufacturer].
- All segments behind repeaters form one logical network with one address space and one master.

**Voltage-drop estimate**

The loop resistance of the two conductors dominates. For copper with $\rho \approx 0.0175\ \Omega\,\text{mm}^2/\text{m}$ and cross-section $A = 1.5\ \text{mm}^2$:

$$R'_{loop} = \frac{2\rho}{A} \approx 23.3\ \text{m}\Omega/\text{m}$$



$$\Delta V = I \cdot R'_{loop} \cdot L$$

This is a worst-case estimate with all current drawn at the far end. Real distributed loads produce less drop. Actual cable resistance should be taken from the manufacturer's data.

### Specification Versions and Extensions

| Version | Main features |
| --- | --- |
| V2.0 | 31 slaves, 4 in / 4 out, ≤ 5 ms cycle |
| V2.1 | A/B addressing (62 slaves, 4 in / 3 out), ≤ 10 ms cycle, combined transactions for analog data |
| V3.0 | Backward-compatible enhancements to V2.1 such as extended diagnostics and parameterization and additional master profiles [Unverified: confirm the exact feature list against the specification] |

**ASIsafe (Safety at Work)**: Safe slaves transmit a coded multi-cycle sequence of 4-bit words over the same cable. A safety monitor that listens to the bus evaluates the sequence and switches its safe outputs. It is designed for applications up to SIL 3 / PL e [verify against current certificates].

**ASi-5**: A newer generation intended for larger per-slave data and shorter cycle times, with mixed operation alongside earlier slaves on the same yellow cable. Specific figures (data volume, cycle time, slave count) should be verified against the current ASi-5 documentation [Unverified].

### Worked Example

**Example**: Design a network for a packaging conveyor with 40 slaves: 22 standard 4I/4O slaves (addresses 1–22) and 18 A/B slaves (addresses 23A–31A and 23B–31B). Total cable length including branches is 85 m. Assume each slave draws about 40 mA from the yellow cable (illustrative assumption).

1. **Addressing**: 22 + 9 pairs fit within addresses 1–31, so the master must support A/B addressing.
2. **I/O count**: Inputs = $22 \times 4 + 18 \times 4 = 160$. Outputs = $22 \times 4 + 18 \times 3 = 142$.
3. **Cycle time**: A/B slaves are present, so the cycle is ≤ 10 ms.
4. **Cable length**: 85 m is under 100 m, so no repeater is needed.
5. **Current**: $40 \times 0.04\ \text{A} = 1.6\ \text{A}$.
6. **Voltage drop**: $\Delta V = 1.6\ \text{A} \times 0.0233\ \Omega/\text{m} \times 85\ \text{m} \approx 3.2\ \text{V}$.

**Output**

| Quantity | Result |
| --- | --- |
| Slaves | 40 (A/B addressing required) |
| Process image | 160 inputs / 142 outputs |
| Cycle time | ≤ 10 ms |
| Worst-case voltage drop | ≈ 3.2 V (≈ 26.3 V remaining from a 29.5 V supply, well above 18.5 V) |
| Power supply | A 4 A AS-i supply leaves ample margin over 1.6 A [design choice] |

### Design Guidelines

- Use only AS-i power supplies with data decoupling on the yellow cable, and only one supply per segment.
- Count all branches toward the 100 m limit, not just the longest route.
- Do not assign the same address twice. Verify A/B compatibility of both slaves and master before reusing an address number.
- Power high-current actuators from the auxiliary (black or red) cable rather than the yellow cable.
- Keep voltage drop and total current well within limits. Behavior near the limits varies by device.
- Use protected mode in production so that unexpected slaves are not activated.
- Check the master's profile and firmware for A/B, analog and safety support before ordering.

**Conclusion**

AS-Interface combines a single-master polled architecture, a shared two-wire power-and-data cable, and a free, unterminated topology. The result is a deterministic, easy-to-install network for binary sensors and actuators at the machine level. Its design constraints are the 62-slave limit, the 100 m segment length, the power budget and the voltage drop, together with correct addressing. When these are respected, installation and replacement are fast and cycle times are predictable.

**Related Topics**

- AS-i telegram encoding and APM signal analysis
- AS-i slave profiles and ID/IO code tables
- AS-i master profiles and gateway integration with PROFINET, EtherNet/IP and Modbus TCP
- ASIsafe safety monitor configuration and safe code sequences
- ASi-5 and IO-Link integration
- AS-i commissioning, diagnostics and troubleshooting (LPF, ground fault, signal quality)
- Comparison of AS-i with IO-Link and other sensor/actuator-level networks