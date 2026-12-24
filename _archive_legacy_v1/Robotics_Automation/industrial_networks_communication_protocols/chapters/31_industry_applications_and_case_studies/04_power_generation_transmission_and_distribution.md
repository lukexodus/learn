## Power Generation, Transmission, and Distribution


### Overview and Scope

An electric power system moves energy from generating plants through high-voltage transmission networks and medium/low-voltage distribution feeders to end customers. Industrial communication networks form its monitoring, protection, and control layer. Unlike general IT networks, power system networks are built around four constraints:

- **Determinism**: protection signals must arrive within single-digit milliseconds.
- **Availability**: targets of 99.99% to 99.999% for critical functions.
- **Longevity**: field devices stay in service for 20 to 40 years, so legacy serial protocols coexist with modern Ethernet.
- **Safety and consequence**: failures can cause equipment damage, blackouts, or personnel hazards.

**Key Points**

- Generation, transmission, and distribution each use a different mix of protocols because their timing, topology, and ownership differ.
- Substations are the convergence point where process-level, bay-level, station-level, and control-center networks meet.
- Protection traffic (GOOSE, Sampled Values, teleprotection) is time-critical. Supervisory traffic (SCADA polling, metering) is latency-tolerant.
- Time synchronization (GNSS, PTP) is a foundational service for synchrophasors, sampled values, and sequence-of-events recording.
- Cybersecurity is a design input, not an add-on, as the Ukrainian grid attacks showed.

### System Architecture

#### Voltage Levels and Roles

The following ranges are typical. Exact levels vary by country and utility.

| Segment | Typical voltage | Primary function | Typical automation owner |
| --- | --- | --- | --- |
| Generation | 6.6 to 25 kV (generator terminals) | Convert primary energy to electricity | Plant DCS, turbine controller, plant controller |
| Step-up substation | Stepped up to 110 to 765 kV | Connect plant to grid via GSU transformer | Substation automation, plant interface |
| Transmission | 110 to 765 kV (HV/EHV/UHV) | Bulk transfer, interconnection | Control center SCADA/EMS, WAMS |
| Sub-transmission | 33 to 132 kV | Regional supply to distribution substations | SCADA, substation automation |
| Distribution (primary) | 4 to 35 kV | Feeders to neighborhoods and industry | Distribution SCADA/ADMS, feeder automation |
| Distribution (secondary) | 120/240 V, 230/400 V | Delivery to customers | AMI, DER controllers |

#### Value Chain and Communication Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="100%" role="img" aria-labelledby="pgtd-title pgtd-desc" font-family="sans-serif" font-size="12">
<title id="pgtd-title">Power System Value Chain and Communication Layers (svg_diagram)</title>
<desc id="pgtd-desc">Five stages from generation to distribution with the communication protocols used at each stage, a control center bar, a time synchronization bar, and a security overlay bar.</desc>
<text x="460" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Power System Value Chain and Communication Layers (svg_diagram)</text>
<rect x="20" y="50" width="160" height="90" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="100" y="75" text-anchor="middle" font-weight="bold" fill="currentColor">Generation</text>
<text x="100" y="98" text-anchor="middle" fill="currentColor">6.6 to 25 kV</text>
<text x="100" y="118" text-anchor="middle" fill="currentColor">Thermal, hydro, wind, PV</text>
<rect x="200" y="50" width="160" height="90" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="280" y="75" text-anchor="middle" font-weight="bold" fill="currentColor">Step-up Substation</text>
<text x="280" y="98" text-anchor="middle" fill="currentColor">GSU transformer</text>
<text x="280" y="118" text-anchor="middle" fill="currentColor">to HV / EHV</text>
<rect x="380" y="50" width="160" height="90" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="460" y="75" text-anchor="middle" font-weight="bold" fill="currentColor">Transmission</text>
<text x="460" y="98" text-anchor="middle" fill="currentColor">110 to 765 kV</text>
<text x="460" y="118" text-anchor="middle" fill="currentColor">Bulk power transfer</text>
<rect x="560" y="50" width="160" height="90" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="640" y="75" text-anchor="middle" font-weight="bold" fill="currentColor">Step-down Substation</text>
<text x="640" y="98" text-anchor="middle" fill="currentColor">HV to MV</text>
<text x="640" y="118" text-anchor="middle" fill="currentColor">Feeder breakers</text>
<rect x="740" y="50" width="160" height="90" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" />
<text x="820" y="75" text-anchor="middle" font-weight="bold" fill="currentColor">Distribution</text>
<text x="820" y="98" text-anchor="middle" fill="currentColor">MV feeders, LV</text>
<text x="820" y="118" text-anchor="middle" fill="currentColor">Customers, DER</text>
<line x1="180" y1="95" x2="198" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#pgtd-arr)" />
<line x1="360" y1="95" x2="378" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#pgtd-arr)" />
<line x1="540" y1="95" x2="558" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#pgtd-arr)" />
<line x1="720" y1="95" x2="738" y2="95" stroke="currentColor" stroke-width="2" marker-end="url(#pgtd-arr)" />
<line x1="100" y1="140" x2="100" y2="165" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="280" y1="140" x2="280" y2="165" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="460" y1="140" x2="460" y2="165" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="640" y1="140" x2="640" y2="165" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="820" y1="140" x2="820" y2="165" stroke="currentColor" stroke-dasharray="3 3" />
<rect x="20" y="165" width="160" height="120" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="100" y="185" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Plant automation</text>
<text x="100" y="206" text-anchor="middle" font-size="11" fill="currentColor">DCS / TCS / PPC</text>
<text x="100" y="226" text-anchor="middle" font-size="11" fill="currentColor">Modbus TCP, PROFINET</text>
<text x="100" y="246" text-anchor="middle" font-size="11" fill="currentColor">OPC UA, HART</text>
<text x="100" y="266" text-anchor="middle" font-size="11" fill="currentColor">IEC 61400-25 (wind)</text>
<rect x="200" y="165" width="160" height="120" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="280" y="185" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Substation automation</text>
<text x="280" y="206" text-anchor="middle" font-size="11" fill="currentColor">IEC 61850 GOOSE / SV</text>
<text x="280" y="226" text-anchor="middle" font-size="11" fill="currentColor">MMS to gateway</text>
<text x="280" y="246" text-anchor="middle" font-size="11" fill="currentColor">PRP / HSR rings</text>
<text x="280" y="266" text-anchor="middle" font-size="11" fill="currentColor">PTP time sync</text>
<rect x="380" y="165" width="160" height="120" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="460" y="185" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Wide-area systems</text>
<text x="460" y="206" text-anchor="middle" font-size="11" fill="currentColor">PMU: IEEE C37.118.2</text>
<text x="460" y="226" text-anchor="middle" font-size="11" fill="currentColor">Line differential, DTT</text>
<text x="460" y="246" text-anchor="middle" font-size="11" fill="currentColor">OPGW fiber, MPLS-TP</text>
<text x="460" y="266" text-anchor="middle" font-size="11" fill="currentColor">SDH, PLC, microwave</text>
<rect x="560" y="165" width="160" height="120" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="640" y="185" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Substation automation</text>
<text x="640" y="206" text-anchor="middle" font-size="11" fill="currentColor">IEC 61850 GOOSE / SV</text>
<text x="640" y="226" text-anchor="middle" font-size="11" fill="currentColor">IEC 60870-5-104 / DNP3</text>
<text x="640" y="246" text-anchor="middle" font-size="11" fill="currentColor">Protocol gateways</text>
<text x="640" y="266" text-anchor="middle" font-size="11" fill="currentColor">Firewalls, IEC 62351</text>
<rect x="740" y="165" width="160" height="120" rx="6" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="820" y="185" text-anchor="middle" font-weight="bold" font-size="11" fill="currentColor">Feeder and customer edge</text>
<text x="820" y="206" text-anchor="middle" font-size="11" fill="currentColor">DNP3, IEC 60870-5-104</text>
<text x="820" y="226" text-anchor="middle" font-size="11" fill="currentColor">AMI: DLMS/COSEM</text>
<text x="820" y="246" text-anchor="middle" font-size="11" fill="currentColor">RF mesh, G3-PLC, LTE</text>
<text x="820" y="266" text-anchor="middle" font-size="11" fill="currentColor">DER: IEEE 2030.5</text>
<line x1="100" y1="285" x2="100" y2="315" stroke="currentColor" marker-start="url(#pgtd-arr)" marker-end="url(#pgtd-arr)" />
<line x1="280" y1="285" x2="280" y2="315" stroke="currentColor" marker-start="url(#pgtd-arr)" marker-end="url(#pgtd-arr)" />
<line x1="460" y1="285" x2="460" y2="315" stroke="currentColor" marker-start="url(#pgtd-arr)" marker-end="url(#pgtd-arr)" />
<line x1="640" y1="285" x2="640" y2="315" stroke="currentColor" marker-start="url(#pgtd-arr)" marker-end="url(#pgtd-arr)" />
<line x1="820" y1="285" x2="820" y2="315" stroke="currentColor" marker-start="url(#pgtd-arr)" marker-end="url(#pgtd-arr)" />
<rect x="20" y="315" width="880" height="45" rx="6" fill="currentColor" fill-opacity="0.14" stroke="currentColor" />
<text x="460" y="342" text-anchor="middle" font-weight="bold" fill="currentColor">Control Center: SCADA / EMS / ADMS (ICCP, IEC 60870-6, to neighboring control centers)</text>
<rect x="20" y="372" width="880" height="36" rx="6" fill="none" stroke="currentColor" />
<text x="460" y="395" text-anchor="middle" fill="currentColor">Time synchronization: GNSS grandmaster, PTP power profile (IEEE C37.238), IRIG-B</text>
<rect x="20" y="418" width="880" height="36" rx="6" fill="none" stroke="currentColor" stroke-dasharray="2 3" />
<text x="460" y="441" text-anchor="middle" fill="currentColor">Security overlay: IEC 62443 zones and conduits, IEC 62351, NERC CIP</text>
</svg>

#### Functional Communication Hierarchy

| Level | Function | Typical protocols and media | Typical timing |
| --- | --- | --- | --- |
| Process | CT/VT sampling, breaker I/O, merging units | IEC 61850-9-2 Sampled Values, GOOSE, hardwired I/O | Microseconds to milliseconds |
| Bay | Protection relays, bay controllers (IEDs) | IEC 61850 GOOSE, MMS | 1 to 10 ms (protection) |
| Station | Gateway, HMI, event recorder, RTU | IEC 61850 MMS, DNP3, IEC 60870-5-104 | 100 ms to seconds |
| Control center | SCADA, EMS, ADMS | IEC 60870-5-104, DNP3, ICCP (IEC 60870-6) | 1 to 10 s scan, event-driven |
| Wide-area | Synchrophasor monitoring and control | IEEE C37.118.2, IEC 61850-90-5 | 20 to 100 ms application latency |
| Enterprise | Planning, asset, market, outage management | IEC 61970/61968 CIM, web services | Seconds to hours |

**Key Points**

- Typical latency budgets (utility- and vendor-specific, so validate against relay and application documentation):
  - GOOSE-based protection trips: at most 3 to 4 ms transfer time for the most demanding class.
  - Line differential teleprotection: generally under 10 ms one-way, with tightly bounded asymmetry.
  - SCADA polling: 2 to 10 s.
  - AMI interval data: minutes to hours.
- Regional ecosystems differ. North American utilities commonly use DNP3 and IEEE C37 standards. Many European and Asian utilities use IEC 60870-5-104 and IEC 61850 extensively. Mixed environments are common, and protocol gateways bridge them.

### Generation

#### Plant Control Hierarchy

A power plant is an industrial process plant with a grid interface. Its control stack follows a standard automation pyramid:

1. **Field level**: transmitters, valves, drives, and vibration probes on 4 to 20 mA/HART, Foundation Fieldbus H1, PROFIBUS PA/DP, or discrete I/O.
2. **Control level**: the Distributed Control System (DCS) for boiler and balance-of-plant, and the Turbine Control System (TCS), often triple-modular-redundant (TMR), for speed, load, and protection. Safety instrumented systems (SIS) handle emergency shutdown.
3. **Electrical level**: generator protection, excitation (AVR), synchronizing, and switchyard control, increasingly integrated into the DCS through IEC 61850 instead of hardwiring.
4. **Plant supervisory**: historians, performance monitoring, and the plant-to-grid gateway (RTU or gateway) that reports to the control center.

Common plant-side protocols include Modbus TCP/RTU, PROFINET, PROFIBUS, EtherNet/IP, OPC UA, and IEC 61850. Plant-to-grid protocols are IEC 60870-5-104 or DNP3 for telemetry and AGC setpoints, and ICCP between control centers.

#### Grid Interaction: Frequency Control

A synchronous generator participates in frequency regulation through its governor. Primary frequency response uses a droop characteristic:

$$R = -\frac{\Delta f / f_{nom}}{\Delta P / P_{rated}}$$

Typical droop settings are 4 to 5%. A 5% droop means a 5% frequency deviation moves output by 100% of rating. Secondary control (Automatic Generation Control, AGC) sends MW setpoints from the control center, usually on a 2 to 4 second cycle, over IEC 60870-5-104 or DNP3 (for example, IEC 104 type 50 `C_SE_NC_1`, a floating-point setpoint command).

System inertia determines how fast frequency moves after a disturbance. The aggregate swing equation in per-unit is:

$$2H\frac{d\Delta\omega}{dt} = P_m - P_e - D\Delta\omega$$

The initial rate of change of frequency (RoCoF) after a power imbalance $\Delta P$ on a system of base $S_{sys}$ with inertia constant $H$ is:

$$\left.\frac{df}{dt}\right|_{t=0} = \frac{f_{nom}\,\Delta P}{2H S_{sys}}$$

Inverter-based resources (wind, solar, batteries) reduce $H$, so the communication and control loops that provide synthetic inertia and fast frequency response must be faster and more reliable.

#### Generation Technologies and Their Protocols

| Technology | Local automation | Standardized information model / protocol | Grid interface notes |
| --- | --- | --- | --- |
| Thermal (coal, gas, nuclear) | DCS, TCS (TMR), SIS | OPC UA, Modbus, IEC 61850 for electrical systems | AGC, ICCP/IEC 104 telemetry |
| Hydro | Governor, unit controller | IEC 61850-7-410 (hydro power plant modeling) | Black-start capability, AGC |
| Wind | Turbine controller, fiber Ethernet ring | IEC 61400-25 (maps to MMS, OPC, DNP3, IEC 104) | Power plant controller (PPC) for P/Q setpoints |
| Solar PV | String/central inverters, plant controller | SunSpec Modbus, IEEE 1547-2018 interfaces, IEC 61850-7-420 | Ramp-rate limits, volt/VAR, curtailment |
| Battery storage (BESS) | BMS (often CAN, Modbus), PCS | Modbus TCP, IEC 61850-7-420, DNP3 | Fast frequency response, grid-forming capability |

**Example**

**SunSpec Modbus register map**:

- A SunSpec-compliant inverter exposes a "SunS" identifier (ASCII `0x53756E53`) at the base Modbus holding-register address, typically 40001 (offset 0) or 50001 on some devices.
- Model blocks follow, each beginning with a model ID and length. Model 103 is the three-phase integer inverter model, with a length of 50 registers.
- Values are stored as integers with separate scale-factor registers: $\text{value}_{engineering} = \text{raw} \times 10^{SF}$.
- Consult the SunSpec information model specification for exact point offsets, because they are model- and version-specific.

**Example**

**Wind farm collection network (reference design)**:

- Each turbine controller connects to a managed Ethernet switch in the tower base.
- Switches form a fiber ring (RSTP or a vendor ring protocol) back to the farm substation.
- The farm SCADA aggregates turbine data (OPC UA or IEC 61400-25 over MMS/Modbus).
- A Power Plant Controller (PPC) divides plant-level P/Q/voltage setpoints from the grid operator among turbines.
- The PPC closes a fast control loop, typically on a sub-second cycle. Cycle time is vendor- and grid-code-dependent.
- The substation gateway exposes aggregated telemetry and accepts operator setpoints through IEC 60870-5-104 or DNP3.

### Transmission

#### SCADA and Energy Management

Transmission control centers run SCADA (data acquisition and supervisory control) and EMS applications:

- State estimation (weighted least squares on telemetered measurements).
- Contingency analysis.
- Security-constrained economic dispatch.
- AGC.

Acquisition is typically **report-by-exception with periodic integrity scans**. RTUs and substation gateways send changes (breaker status, analog values beyond a deadband) and are polled with a general interrogation every few minutes to resynchronize.

#### IEC 60870-5-104 Essentials

IEC 60870-5-104 carries IEC 60870-5-101 application data over TCP/IP (default port 2404).

| ASDU type ID | Mnemonic | Meaning |
| --- | --- | --- |
| 1 | `M_SP_NA_1` | Single-point information (no time tag) |
| 13 | `M_ME_NC_1` | Measured value, short floating point |
| 30 | `M_SP_TB_1` | Single-point with CP56Time2a time tag (sequence of events) |
| 45 | `C_SC_NA_1` | Single command |
| 46 | `C_DC_NA_1` | Double command (breaker open/close) |
| 50 | `C_SE_NC_1` | Setpoint command, short float |
| 100 | `C_IC_NA_1` | Interrogation command |

Cause of Transmission (COT) examples: 3 = spontaneous, 6 = activation, 7 = activation confirmation, 20 = interrogated by station.

APDU formats use start byte `0x68`:

- **I-format** carries ASDUs with send/receive sequence numbers.
- **S-format** carries supervisory acknowledgements.
- **U-format** carries link control: STARTDT, STOPDT, and TESTFR, each with activate and confirm.

**Example**

**Raw IEC 104 frames** (hex):

```text
STARTDT act : 68 04 07 00 00 00
STARTDT con : 68 04 0B 00 00 00
Interrogation (I-format, N(S)=0, N(R)=0):
68 0E 00 00 00 00 64 01 06 00 01 00 00 00 00 14
```

Decoding the interrogation frame:

| Bytes | Field | Value |
| --- | --- | --- |
| `68` | Start | APDU start |
| `0E` | Length | 14 octets follow |
| `00 00 00 00` | Control fields | N(S)=0, N(R)=0 |
| `64` | Type ID | 100, `C_IC_NA_1` |
| `01` | VSQ | 1 information object |
| `06 00` | COT | Activation, originator 0 |
| `01 00` | Common address | Station 1 |
| `00 00 00` | IOA | 0 |
| `14` | QOI | 20, station interrogation |

#### DNP3 Essentials

DNP3 (IEEE 1815) is an event-oriented, layered SCADA protocol (default TCP/UDP port 20000) used heavily in North America and in water and gas utilities.

- **Data classes**: Class 0 (static current values), Class 1/2/3 (prioritized events). An integrity poll reads Class 0, then event polls read Classes 1 to 3.
- **Object groups** (selected): Group 1 binary input, 2 binary input event, 12 CROB (control relay output block), 20 counters, 30 analog input, 32 analog input event, 50 time and date.
- **Function codes** (selected): 1 read, 3 select, 4 operate, 5 direct operate, 20/21 enable/disable unsolicited, 129 response, 130 unsolicited response.
- **Unsolicited responses** let outstations push events without polling, reducing latency and bandwidth.
- **Time-stamped events** support sequence-of-events analysis.
- **Secure Authentication (SA v5)** adds challenge-response authentication of critical functions using HMAC-SHA-256 with a pre-shared or updatable session key.

A typical master polling sequence:

```text
READ g60v1 (Class 0 static)  - on startup and every N minutes
READ g60v2, g60v3, g60v4     - Class 1/2/3 event polls, seconds-scale
ENABLE_UNSOLICITED (FC 20)   - for Class 1/2/3 events
```

| Aspect | IEC 60870-5-104 | DNP3 (IEEE 1815) |
| --- | --- | --- |
| Standardization | IEC | IEEE (maintained by DNP Users Group) |
| Default port | 2404/TCP | 20000/TCP or UDP |
| Event model | Spontaneous with COT, time-tagged ASDUs | Event classes 1/2/3 with unsolicited responses |
| Addressing | Common address + IOA | Master/outstation address + group/variation/index |
| Security extension | IEC 62351-3 (TLS), -5 | SA v5, TLS via IEEE 1815-2012 |
| Typical region | Europe, Asia, global | North America, also global |

#### ICCP (TASE.2) Between Control Centers

The Inter-Control Center Communications Protocol (IEC 60870-6, TASE.2) exchanges real-time data, schedules, and control messages between utilities, balancing authorities, and operators. It runs over MMS (ISO 9506) and TCP/IP, and uses bilateral tables that define which data objects each partner may read.

#### Wide-Area Monitoring with Synchrophasors

A Phasor Measurement Unit (PMU) measures voltage and current phasors from GNSS-disciplined sampling and reports them at a fixed rate (commonly 30 or 60 frames per second on 60 Hz systems, and 25 or 50 on 50 Hz systems). For a sinusoid $x(t) = X_m\cos(\omega t + \phi)$, the phasor is:

$$\underline{X} = \frac{X_m}{\sqrt{2}}e^{j\phi}$$

Measurement accuracy is expressed as Total Vector Error (TVE):

$$TVE = \sqrt{\frac{(\hat{X}_r - X_r)^2 + (\hat{X}_i - X_i)^2}{X_r^2 + X_i^2}}$$

The steady-state compliance limit in IEEE C37.118.1 is 1% TVE. A pure time-synchronization error $\Delta t$ produces a phase error $\Delta\phi = 2\pi f\Delta t$. Allocating the whole 1% budget to timing (0.01 rad):

$$\Delta t = \frac{0.01}{2\pi \cdot 60} \approx 26.5\,\mu\text{s}$$

This gives about 26.5 µs at 60 Hz (about 31.8 µs at 50 Hz). Practical PMU time sources are therefore specified to 1 µs or better.

Data architecture:

- PMUs stream IEEE C37.118.2 frames (or IEC 61850-90-5) to a local Phasor Data Concentrator (PDC).
- The PDC time-aligns and forwards data to a regional or super PDC.
- Applications consume the aligned data: oscillation detection, islanding detection, voltage stability monitoring, linear state estimation, and event analysis.

#### Teleprotection and Line Protection

Transmission lines are protected by distance relays (21) and line differential relays (87L), supported by communication channels:

- **Permissive overreach transfer trip (POTT)** and **permissive underreach transfer trip (PUTT)**: a relay sends a permissive signal to its remote end when it detects a fault in its zone.
- **Directional comparison blocking (DCB)**: a relay sends a block signal when it sees a reverse fault.
- **Direct transfer trip (DTT)**: an unconditional remote trip command.
- **Line differential (87L)**: both ends exchange current phasor or sample data continuously.

For differential protection with $K$ terminals, the operating and restraint quantities are:

$$I_{op} = \left|\sum_{k=1}^{K}\underline{I}_k\right|, \qquad I_{rst} = \sum_{k=1}^{K}|\underline{I}_k|$$

The relay trips when $I_{op} > \max(I_{min},\, s \cdot I_{rst})$, where $s$ is the restraint slope.

**Channel asymmetry** is a key design hazard. Many relays assume equal forward and reverse delays (the "ping-pong" method). An asymmetry $t_{fwd} - t_{rev}$ introduces a time-alignment error $\varepsilon_t = (t_{fwd} - t_{rev})/2$, which becomes a phase error:

$$\Delta\phi = 360^\circ \cdot f \cdot \varepsilon_t$$

At 60 Hz, 1 ms of path asymmetry produces $\varepsilon_t = 0.5$ ms and about 10.8° of apparent phase difference, which can desensitize or misoperate the scheme. Mitigations include GNSS-based time alignment, fixed dedicated paths (no automatic path switching in the packet network), and relay-specific asymmetry compensation.

#### Backbone Telecommunications

| Medium | Characteristics | Typical use |
| --- | --- | --- |
| OPGW / ADSS fiber | Fiber integrated in the shield wire or all-dielectric self-supporting; immune to electromagnetic interference | Backbone, teleprotection, SCADA |
| SDH/SONET | Deterministic TDM, protected rings (50 ms switching) | Legacy and current protection channels |
| MPLS-TP / packet transport | Packet-based with engineered, deterministic paths | TDM migration, SCADA, protection with traffic engineering |
| DWDM | High capacity, multiple wavelengths | Utility core backbone |
| Microwave | Point-to-point radio | Remote sites without fiber |
| Power Line Carrier (PLC) | Signals coupled onto HV conductors | Legacy teleprotection |
| Leased telecom circuits | Carrier-provided | Remote or low-priority sites (declining; carrier TDM sunset is driving migration) |

**Note**: when migrating protection channels from TDM to packet networks, circuit emulation (for example SAToP/CESoPSN) and deterministic path engineering are used to preserve delay and asymmetry characteristics. Validate behavior against the relay vendor's channel requirements.

### Substation Automation (IEC 61850)

IEC 61850 is the dominant standard for substation communication. It defines an object-oriented data model, standardized services, and an XML configuration language, all independent of the underlying physical network.

#### Architecture

- **Station bus**: connects IEDs, HMI, and gateway. Uses MMS (client/server, reporting) and GOOSE (peer-to-peer events).
- **Process bus**: connects merging units (MUs) and breaker IEDs to protection IEDs. Uses Sampled Values (SV) and GOOSE.
- **Merging Unit (MU)**: digitizes CT/VT analog signals and publishes them as SV streams, replacing copper cabling to relays.

```mermaid
flowchart TD
    CT["CT / VT sensors"] --> MU["Merging Unit"]
    MU -->|"Sampled Values"| PIED["Protection IED"]
    PIED -->|"GOOSE trip"| BIED["Breaker IED / Smart Terminal"]
    BIED --> CB["Circuit breaker"]
    PIED -->|"MMS reports"| GW["Station Gateway"]
    GW -->|"IEC 60870-5-104 / DNP3"| SCADA["Control Center SCADA"]
    GPS["GNSS Grandmaster Clock"] -->|"PTP power profile"| MU
    GPS -->|"PTP power profile"| PIED
```

#### Data Model

The hierarchy is: **Server → Logical Device (LD) → Logical Node (LN) → Data Object (DO) → Data Attribute (DA)**.

Object reference format: `LDName/LNName.DOName.DAName`. For example, `BAY1_CTRL/XCBR1.Pos.stVal` is the status value of breaker position. Mapped to MMS, the item ID becomes `BAY1_CTRL/XCBR1$ST$Pos$stVal`, with `ST` being the functional constraint.

Common logical nodes:

| LN class | Function |
| --- | --- |
| `LLN0` / `LPHD` | Logical device and physical device information |
| `XCBR` / `XSWI` | Circuit breaker / switch |
| `CSWI` / `CILO` | Switch controller / interlocking |
| `PTOC` / `PDIS` / `PDIF` | Time overcurrent / distance / differential protection |
| `PTRC` | Protection trip conditioning |
| `RREC` / `RBRF` | Autoreclosing / breaker failure |
| `MMXU` | Measurements (V, I, P, Q, f) |
| `TCTR` / `TVTR` | Current / voltage transformer |

#### Communication Services

| Service | Purpose | Transport | Typical latency |
| --- | --- | --- | --- |
| MMS | Client/server read/write, control, reporting (buffered/unbuffered), file transfer | TCP/IP, port 102 | 10 to 1000 ms |
| GOOSE | Fast event multicast (trip, interlock, blocking) | Layer 2 Ethernet multicast, EtherType `0x88B8` | At most 3 to 4 ms |
| Sampled Values (SV) | Digitized analog samples | Layer 2 multicast, EtherType `0x88BA` | Constant stream |
| R-GOOSE / R-SV (IEC 61850-90-5) | Routable GOOSE/SV over UDP multicast for WAN use | UDP/IP | Network-dependent |
| Time sync | SNTP (station), PTP (process) | UDP | Microsecond class with PTP |

Multicast addressing conventions: GOOSE uses `01-0C-CD-01-00-00` to `01-0C-CD-01-01-FF`, and SV uses `01-0C-CD-04-00-00` to `01-0C-CD-04-01-FF`. Frames are VLAN-tagged (IEEE 802.1Q) with priority 4 recommended by default.

#### GOOSE Mechanism

GOOSE (Generic Object Oriented Substation Event) is a publisher/subscriber service with no handshake. Reliability comes from repeated transmission:

- In steady state, the publisher sends a heartbeat every $T_0$ (seconds).
- On a data change, `stNum` increments, `sqNum` resets to 0, and the message is retransmitted at short, growing intervals until it returns to $T_0$:

$$T_{n+1} = \min(k \cdot T_n,\, T_0)$$

Here $k$ is commonly 2, but the exact retransmission profile is vendor-dependent, so verify it in device documentation.

- The `timeAllowedToLive` field (commonly about $2T_0$) tells subscribers how long to wait before declaring communication lost.
- Subscribers detect loss of message by `sqNum` gaps and loss of link by TAL expiry, and then typically set quality flags or block the dependent logic.

Key GOOSE PDU fields: `gocbRef`, `timeAllowedtoLive`, `datSet`, `goID`, `t`, `stNum`, `sqNum`, `test`, `confRev`, `ndsCom`, `numDatSetEntries`, `allData`.

```mermaid
sequenceDiagram
    participant MU as Merging Unit
    participant P as Protection IED
    participant CB as Breaker IED
    participant GW as Station Gateway
    MU->>P: Sampled Values stream (4800 frames per second at 60 Hz)
    P->>P: Detect fault and compute trip decision
    P-->>CB: GOOSE trip (stNum n, sqNum 0)
    P-->>CB: GOOSE retransmit (sqNum 1, 2, 3 at growing intervals)
    CB->>CB: Operate trip coil
    CB-->>P: GOOSE breaker position change
    CB->>GW: MMS report Pos.stVal open
    GW->>GW: Update HMI and forward event via IEC 60870-5-104
```

#### Sampled Values

The IEC 61850-9-2 SV service transmits samples per cycle. The **9-2LE** implementation guideline fixes common profiles:

| Profile | Samples per cycle | Rate at 50 Hz | Rate at 60 Hz | Use |
| --- | --- | --- | --- | --- |
| Protection | 80 | 4000 frames/s | 4800 frames/s | Relays, bay controllers |
| Power quality / metering | 256 | 12800 frames/s | 15360 frames/s | PQ analysis, revenue-class applications |

$$f_{SV} = N_{spc} \cdot f_{nom} \quad\Rightarrow\quad 80 \times 60 = 4800\ \text{frames/s}$$

Approximate bandwidth per merging unit:

$$B \approx f_{SV} \cdot L_{wire} \cdot 8$$

With roughly 126 bytes of frame plus 20 bytes of preamble and inter-frame gap ($L_{wire} \approx 146$ bytes), at 4800 frames/s this is about 5.6 Mbit/s per stream. **[Inference]**: this is an approximation. The actual frame length depends on the dataset size and VLAN tagging, so recompute it from your device's configured dataset.

#### Redundancy

| Property | PRP (Parallel Redundancy Protocol) | HSR (High-availability Seamless Redundancy) |
| --- | --- | --- |
| Standard | IEC 62439-3 | IEC 62439-3 |
| Topology | Two independent parallel LANs | Ring with frames sent both directions |
| Recovery time | Zero | Zero |
| Hardware | Dual-attached nodes, no special switches | Dual-attached nodes (ring switching built in) |
| Typical use | Station bus, large installations | Process bus, cost-efficient bay rings |

RSTP (IEEE 802.1D-2004) gives lower-cost redundancy, but its convergence time (typically hundreds of milliseconds up to seconds) is too slow for process-bus protection traffic. Use RSTP only for non-critical station-level traffic unless proven otherwise.

#### Engineering with SCL

IEC 61850 engineering uses the System Configuration Language (SCL, XML-based) with these file types:

| File | Purpose |
| --- | --- |
| ICD | IED Capability Description, a device's data model template |
| SSD | System Specification Description, the single-line diagram and functions |
| SCD | Substation Configuration Description, the complete system including communication and data flows |
| CID / IID | Configured IED Description / Instantiated IED Description for a single device |

A typical workflow: import ICDs, build the SCD in a system configuration tool, define datasets and GOOSE/SV control blocks, bind subscriber inputs (`ExtRef`), then export CIDs to each IED.

**Example**

**Abbreviated SCL for a GOOSE publisher and subscriber**:

```xml
<IED name="PROT_F1" manufacturer="Vendor" type="RelayX">
  <AccessPoint name="S1">
    <Server>
      <LDevice inst="LD0">
        <LN0 lnClass="LLN0" inst="" lnType="LLN0_T">
          <DataSet name="GooseTrip">
            <FCDA ldInst="LD0" lnClass="PTRC" lnInst="1" doName="Tr" daName="general" fc="ST"/>
            <FCDA ldInst="LD0" lnClass="PTOC" lnInst="1" doName="Str" daName="general" fc="ST"/>
          </DataSet>
          <GSEControl name="gcbTrip" datSet="GooseTrip" confRev="1"
                      type="GOOSE" appID="PROT_F1/LD0/gcbTrip"/>
        </LN0>
      </LDevice>
    </Server>
  </AccessPoint>
</IED>

<Communication>
  <SubNetwork name="StationBus" type="8-MMS">
    <ConnectedAP iedName="PROT_F1" apName="S1">
      <GSE ldInst="LD0" cbName="gcbTrip">
        <Address>
          <P type="MAC-Address">01-0C-CD-01-00-01</P>
          <P type="APPID">0001</P>
          <P type="VLAN-ID">010</P>
          <P type="VLAN-PRIORITY">4</P>
        </Address>
        <MinTime>4</MinTime>
        <MaxTime>1000</MaxTime>
      </GSE>
    </ConnectedAP>
  </SubNetwork>
</Communication>
```

Subscriber side, in the receiving IED's logical node:

```xml
<Inputs>
  <ExtRef iedName="PROT_F1" ldInst="LD0" lnClass="PTRC" lnInst="1"
          doName="Tr" daName="general" serviceType="GOOSE"
          srcLDInst="LD0" srcCBName="gcbTrip"/>
</Inputs>
```

`MinTime` and `MaxTime` are the first retransmission interval and the steady-state heartbeat interval, in milliseconds.

**Example**

**GOOSE-based reverse-blocking bus protection** (illustrative timings):

- Each outgoing feeder relay publishes a GOOSE "overcurrent pickup" signal (`PTOC.Str.general`).
- The incomer relay's time-overcurrent element has a short delay (for example 100 ms) but is blocked whenever any feeder GOOSE indicates a pickup.
- Feeder faults are cleared by the feeder relay with its normal grading time. Busbar faults produce no feeder pickup, so the incomer trips quickly.
- This can reduce busbar fault clearing time from several hundred milliseconds (conventional time grading) to roughly the incomer's short delay, with no extra wiring beyond the Ethernet network.
- Fail-safe design: on loss of GOOSE (TAL expiry), the logic should revert to a safe default, typically the conventional time-graded setting.

#### Time Synchronization

| Method | Accuracy class | Use |
| --- | --- | --- |
| SNTP | Millisecond | Event timestamps at station level |
| IRIG-B (modulated/unmodulated) | Microsecond (hardwired) | Legacy relay and PMU sync |
| PTP, IEEE C37.238 / IEC/IEEE 61850-9-3 power profile | About 1 µs across a defined chain of boundary and transparent clocks | Process bus, PMUs |
| 1PPS | Sub-microsecond (hardwired) | Merging units, test sets |

Architecture: GNSS-disciplined grandmaster clocks with holdover oscillators (OCXO or rubidium), distributed over PTP-aware switches (transparent or boundary clocks). A second grandmaster and fallback to a terrestrial reference mitigate GNSS jamming and spoofing.

### Distribution

#### Network Topologies and Devices

Distribution feeders are usually radial, operated with normally open tie points to adjacent feeders for restoration. Key controllable devices:

- Feeder breakers and reclosers.
- Remote-controlled sectionalizing switches.
- Voltage regulators and on-load tap changers (OLTC).
- Switched capacitor banks.
- Fault indicators.
- DER inverters and smart meters.

#### Communications Options

| Technology | Typical use | Notes |
| --- | --- | --- |
| Fiber | Substations, critical feeders | Highest reliability and bandwidth |
| Licensed/unlicensed RF (mesh, point-to-multipoint) | Feeder devices, AMI backhaul | Cost-effective, shared spectrum |
| Cellular (LTE, LTE-M, NB-IoT) | Reclosers, capacitor controls, DER, meters | Operator-dependent latency and availability |
| Power line communication (G3-PLC, PRIME) | AMI meters in dense or underground areas | Uses the same medium as the load |
| Wi-SUN FAN (IEEE 802.15.4g with IPv6/RPL) | Neighborhood-area network | Large-scale mesh |

#### ADMS and FLISR

The Advanced Distribution Management System (ADMS) integrates SCADA, a network model (usually based on IEC 61968/61970 CIM), power flow, outage management, and applications like Volt/VAR optimization (VVO) and Fault Location, Isolation, and Service Restoration (FLISR).

```mermaid
flowchart TD
    A["Fault on feeder: breaker or recloser operates and locks out"] --> B["Unsolicited fault indications reach SCADA"]
    B --> C["ADMS locates faulted section using fault indicators and network model"]
    C --> D["Isolate: open switches on both sides of faulted section"]
    D --> E["Restore upstream: re-close feeder breaker"]
    D --> F["Restore downstream: select alternate source via tie switch"]
    F --> G{"Alternate feeder has capacity and voltage margin?"}
    G -->|"Yes"| H["Close tie switch"]
    G -->|"No"| I["Transfer load in stages or shed load"]
    E --> J["Dispatch crew to repair faulted section"]
    H --> J
    I --> J
```

FLISR can be **centralized** (ADMS computes and commands), **distributed** (intelligent field devices coordinate peer-to-peer, for instance with GOOSE or proprietary mesh messaging), or **local** (self-healing logic in switches). Centralized FLISR typically restores service in about one to a few minutes, while distributed schemes can act in seconds. These figures are indicative and depend on communications and design.

#### Voltage Regulation and VVO

The approximate voltage drop along a feeder section is:

$$\Delta V \approx \frac{RP + XQ}{V}$$

where $R$ and $X$ are the section resistance and reactance, $P$ and $Q$ are the load, and $V$ is the nominal voltage. Reverse power flow from DER can raise voltage, so VVO coordinates tap changers, regulators, capacitors, and DER inverter volt/VAR curves using SCADA telemetry and AMI voltage data.

#### Advanced Metering Infrastructure (AMI)

AMI chain: meters → Neighborhood Area Network (RF mesh, PLC, cellular) → head-end system → Meter Data Management (MDM) → billing, outage management, and analytics.

- **DLMS/COSEM (IEC 62056)**: object-oriented meter data model with OBIS codes. Example: OBIS `1-0:1.8.0*255` is total active energy import. The TCP/UDP wrapper uses port 4059.
- **ANSI C12.18 / C12.19 / C12.22**: common in North American meters.
- **Use cases**: interval reads (for example 15 minutes), on-demand reads, remote connect/disconnect, last-gasp outage notifications, voltage monitoring, tamper alarms, and firmware updates.
- **Home Area Network (HAN) and demand response**: Zigbee Smart Energy, IEEE 2030.5, and OpenADR.

#### Distributed Energy Resources (DER)

DER integration relies on standardized interfaces so that utilities can monitor and control inverter-based assets from many vendors.

| Standard | Role |
| --- | --- |
| IEEE 1547-2018 | Interconnection and interoperability requirements for DER. Requires a standardized communication interface supporting at least one of IEEE 2030.5, IEEE 1815 (DNP3), or SunSpec Modbus |
| IEEE 1547.1 | Conformance test procedures |
| IEEE 2030.5 (SEP 2.0) | RESTful, XML-based, TLS-secured protocol for utility-to-DER and aggregator communication. Mandates ECC-based TLS 1.2 cipher suites |
| IEC 61850-7-420 / 90-7 | DER and power-converter information models |
| OpenADR 2.0b (IEC 62746-10-1) | Demand response signaling |
| SunSpec Modbus | Inverter register model |
| UL 1741 SB | Grid-support inverter certification |

Jurisdictions such as California have required IEEE 2030.5 through the Common Smart Inverter Profile (CSIP) under Rule 21, which illustrates how regulation can drive protocol adoption.

A Distributed Energy Resource Management System (DERMS) aggregates DER and exposes them to the ADMS as controllable resources. Microcontrollers use hierarchical control:

1. **Primary**: local droop and grid-forming or grid-following inverter control, with no communication needed.
2. **Secondary**: restores voltage and frequency, with relatively low communication needs.
3. **Tertiary**: economic dispatch and grid-interaction setpoints.

#### Enterprise Integration: Common Information Model (CIM)

The Common Information Model standardizes the semantic model of a utility's network and assets:

- **IEC 61970** (EMS-API): transmission network model and exchange (CIM/XML profiles such as CGMES in Europe).
- **IEC 61968**: distribution management and enterprise message exchange (asset, work, outage, metering).
- **IEC 62325**: energy market communication.

CIM is typically implemented over an enterprise service bus or message broker. It reduces point-to-point integration between SCADA, GIS, OMS, asset management, and market systems.

#### Reliability Indices (IEEE 1366)

Let $N_i$ be customers interrupted in event $i$, $r_i$ its restoration time, and $N_T$ the total customers served:

$$SAIFI = \frac{\sum N_i}{N_T}, \qquad SAIDI = \frac{\sum r_i N_i}{N_T}, \qquad CAIDI = \frac{SAIDI}{SAIFI}$$

Automation (FLISR, remote switching, fast fault detection) targets SAIDI and CAIDI by shortening $r_i$, and SAIFI by reducing the number of customers affected.

### Network Design and Engineering

#### Security Zones and Segmentation

The Purdue Model is a reference hierarchy that divides industrial networks into levels (0 field devices through 4/5 enterprise) separated by firewalls. IEC 62443 formalizes this with **zones** (groups of assets with shared security requirements) and **conduits** (controlled communication paths between zones).

```mermaid
flowchart LR
    ENT["Enterprise IT zone"] --> DMZ["Industrial DMZ: historian mirror, patch server, jump host"]
    DMZ --> CC["Control center zone: SCADA, EMS, ADMS"]
    CC --> SS["Substation zone: gateway, HMI, IEDs"]
    CC --> PLANT["Generation plant zone: DCS, TCS, PPC"]
    SS --> PROC["Process bus zone: merging units, breaker controllers"]
```

#### Design Rules of Thumb

- **Separate traffic classes** with VLANs and 802.1Q priority (GOOSE/SV highest, MMS and management lower). Use strict-priority queuing for protection traffic.
- **Constrain multicast**: GOOSE and SV are Layer 2 multicast. Use VLAN segmentation and static multicast filters, since IGMP snooping does not apply to Layer 2-only multicast.
- **Use zero-recovery redundancy** (PRP/HSR) for protection-critical paths.
- **Engineer determinism**: size links for worst-case SV bandwidth, limit hop counts, and prefer cut-through or low-latency switches on the process bus.
- **Plan time distribution** as a first-class network. Verify end-to-end PTP error budgets and holdover performance.
- **Availability**: for components in series or parallel, use $A = \frac{MTBF}{MTBF + MTTR}$. Five nines of availability is about 5.26 minutes of downtime per year.
- **Test** with network emulators and protocol testers (GOOSE/SV publishers and subscribers) before commissioning, using the SCD as the single source of truth.

#### Protocol Selection Guide

| Need | Preferred approach |
| --- | --- |
| Intra-substation protection signaling | IEC 61850 GOOSE, with PRP/HSR |
| Digitized CT/VT signals | IEC 61850-9-2LE Sampled Values with PTP |
| Substation to control center | IEC 60870-5-104 or DNP3 via gateway, over TLS-protected channels where supported |
| Control center to control center | ICCP (IEC 60870-6) |
| Wide-area dynamics | IEEE C37.118.2 or IEC 61850-90-5 PMU streams |
| DER and aggregators | IEEE 2030.5, DNP3, or SunSpec Modbus per IEEE 1547-2018 |
| Meter reading | DLMS/COSEM or ANSI C12.22 over the AMI network |
| Enterprise integration | CIM (IEC 61968/61970) |

### Cybersecurity

Power systems are critical infrastructure, and legacy protocols (Modbus, DNP3, IEC 101/104, unsecured MMS) were designed without authentication or encryption.

| Control family | Representative measures |
| --- | --- |
| Standards | IEC 62443 (zones and conduits, security levels), NERC CIP in North America (electronic security perimeters, system security management, change and vulnerability management, control-center communication protection, and internal network security monitoring; versions and effective dates evolve, so check current NERC publications) |
| Protocol security | IEC 62351: Part 3 (TLS for TCP profiles), Part 4 (MMS security), Part 6 (GOOSE/SV authentication), Part 7 (network and system management objects), Part 8 (role-based access control), Part 9 (key management); DNP3 Secure Authentication v5 |
| Network | Protocol-aware firewalls and deep packet inspection, unidirectional gateways for historian replication, industrial DMZ |
| Access | Multi-factor authentication for remote access, jump hosts, role-based accounts, session recording |
| Monitoring | Passive ICS network monitoring and anomaly detection, with protocol dissectors for IEC 104, DNP3, MMS, and GOOSE |
| Resilience | Offline backups of configurations (SCD/CID, relay settings), tested recovery, manual operating procedures |

**Note**: GOOSE and SV authentication under IEC 62351-6 adds computation (HMAC) to latency-critical paths. Whether it is enabled in a given design depends on device support, performance budgets, and the utility's risk assessment.

### Case Studies

#### Case Study 1: 2003 Northeast Blackout

On 14 August 2003, a cascading outage affected roughly 50 million people in the United States and Canada. The investigation identified several contributing factors:

- Loss of alarm and situational-awareness functions in an Ohio control center.
- Inadequate real-time visibility of neighboring systems.
- Vegetation contact on heavily loaded lines.

**Communication and automation lessons**:

- Wide-area visibility needs time-synchronized measurements (driving synchrophasor deployment).
- Alarm and EMS software health must itself be monitored.
- Inter-control-center data exchange (ICCP) needs to be robust and complete.

#### Case Study 2: Ukrainian Grid Cyber Incidents

**December 2015**: attackers gained access to the corporate networks of three regional distribution companies. They harvested credentials, took over operator workstations and HMIs remotely, and opened breakers at many substations, causing outages for roughly 225,000 customers for several hours. They also corrupted the firmware of serial-to-Ethernet converters, hampering remote recovery, and wiped workstations.

**December 2016**: malware known as Industroyer (CrashOverride) implemented native payloads for IEC 60870-5-101, IEC 60870-5-104, IEC 61850, and OPC DA. It was used to operate breakers at a transmission substation near Kyiv, causing a roughly hour-long outage.

**Lessons**:

- IT-OT segmentation and tightly controlled remote access are critical.
- Native industrial protocols are an attack surface (a protocol-aware attacker can speak the grid's language).
- Manual operating capability preserved restoration speed.
- Authentication on control commands (IEC 62351, DNP3 SA) and monitoring for abnormal commands add layers of defense.

#### Case Study 3: Digital Substation Using a Process Bus (Reference Scenario)

This is a generic reference design, not a specific project.

- **Scope**: 132/33 kV substation with double-busbar arrangement, about 12 bays.
- **Architecture**: merging units near the switchgear digitize CT/VT signals and publish 80-samples-per-cycle SV. Protection IEDs subscribe over an HSR ring per bay group. Breaker IEDs (smart terminals) receive GOOSE trips. A PRP-redundant station bus carries MMS and GOOSE interlocking to the gateway.
- **Time**: two GNSS grandmaster clocks, PTP power profile with transparent-clock switches.
- **Benefits**: less copper, faster commissioning through SCL-based engineering, flexible interlocking changes by reconfiguration, and richer disturbance data.
- **Challenges**: engineer-heavy configuration management, dependence on time synchronization, SV bandwidth sizing, interoperability testing between vendors, and testing without physical injection.

#### Case Study 4: Distribution Feeder with FLISR, AMI, and DER (Reference Scenario)

- **Context**: urban 13.8 kV feeders with reclosers, tie switches, and rooftop PV.
- **Telemetry**: reclosers and switches report over DNP3 on cellular or RF mesh with unsolicited events. Fault indicators report to SCADA.
- **Control**: ADMS performs FLISR using a CIM-based network model. AMI "last gasp" and voltage data refine outage scope and VVO.
- **DER**: smart inverters follow IEEE 1547-2018 volt/VAR and volt-watt settings, and the DERMS sends IEEE 2030.5 setpoints to aggregators.
- **Observed design issues**:
  - Cellular latency and availability variation during storms.
  - Stale network models leading to incorrect FLISR switching plans.
  - Reverse power flow affecting protection coordination.
  - Cybersecurity of thousands of field endpoints.

### Implementation Examples

#### Parsing an IEEE C37.118.2 Frame Header

A C37.118.2 frame begins with a 2-byte SYNC (first byte `0xAA`; second byte holds the frame type in bits 6 to 4 and the version in bits 3 to 0), a 2-byte frame size, a 2-byte ID code, a 4-byte second-of-century (SOC), and a 4-byte FRACSEC (an 8-bit time-quality field plus a 24-bit fraction). The frame ends with a 2-byte CRC-CCITT (polynomial `0x1021`, initial value `0xFFFF`).

```python
import struct

FRAME_TYPES = {0: "DATA", 1: "HEADER", 2: "CFG-1", 3: "CFG-2", 4: "COMMAND", 5: "CFG-3"}

def crc_ccitt(data: bytes, init: int = 0xFFFF) -> int:
    crc = init
    for byte in data:
        crc ^= byte << 8
        for _ in range(8):
            if crc & 0x8000:
                crc = ((crc << 1) ^ 0x1021) & 0xFFFF
            else:
                crc = (crc << 1) & 0xFFFF
    return crc

def parse_c37118_header(frame: bytes, time_base: int = 1_000_000) -> dict:
    if len(frame) < 16:
        raise ValueError("Frame too short")
    sync, framesize, idcode, soc, fracsec = struct.unpack(">HHHII", frame[:14])
    if (sync >> 8) != 0xAA:
        raise ValueError("Invalid SYNC leading byte")
    if framesize != len(frame):
        raise ValueError("Frame size mismatch")

    frame_type = (sync >> 4) & 0x07
    version = sync & 0x0F
    time_quality = fracsec >> 24
    fraction = fracsec & 0x00FFFFFF
    timestamp = soc + fraction / time_base  # TIME_BASE comes from the configuration frame

    received_crc = struct.unpack(">H", frame[-2:])[0]
    crc_ok = crc_ccitt(frame[:-2]) == received_crc

    return {
        "frame_type": FRAME_TYPES.get(frame_type, f"UNKNOWN({frame_type})"),
        "version": version,
        "idcode": idcode,
        "soc": soc,
        "timestamp": timestamp,
        "time_quality_flags": time_quality,
        "crc_ok": crc_ok,
    }
```

**Output**

Illustrative result for a data frame (values are examples only):

```text
{'frame_type': 'DATA', 'version': 2, 'idcode': 7, 'soc': 1790000000,
 'timestamp': 1790000000.016667, 'time_quality_flags': 0, 'crc_ok': True}
```

**Note**: `TIME_BASE` is defined in the PMU configuration frame (CFG-2/3), so a complete parser must receive and decode configuration first. The CRC procedure and field layout should be validated against the standard and the specific device, since implementations vary.

#### Decoding DNP3 Object Groups

| Group/Variation | Meaning | Typical content |
| --- | --- | --- |
| g1v2 | Binary input with flags | Breaker open/closed with quality |
| g2v2 | Binary input event with absolute time | Sequence-of-events record |
| g30v1 / g30v5 | 32-bit analog input / single-precision float | Current, voltage, MW |
| g32v3 / g32v7 | Analog input event with time | Threshold-crossing events |
| g12v1 | CROB | Trip/close, latch on/off |
| g50v1 | Time and date | Time synchronization |

### Common Pitfalls

- **Time-sync single point of failure**: GNSS loss, antenna issues, or a failed grandmaster silently degrades PMUs and sampled values. Monitor clock quality and plan holdover.
- **Asymmetric teleprotection paths**: automatic path switching in packet networks can change delay and asymmetry.
- **GOOSE configuration drift**: mismatched `confRev`, APPID, or VLAN settings between publisher and subscriber cause silent failures. Treat the SCD as the single source of truth and compare it against devices.
- **Unbounded multicast**: GOOSE or SV flooding onto links not designed for it.
- **Protocol gateway data loss**: point-mapping errors, deadband mismatches, and quality-flag translation errors between IEC 61850 and DNP3 or IEC 104.
- **Legacy serial assumptions**: terminal servers and serial-to-Ethernet converters often have weak security and become attack pivots.
- **Overtrusting stale models**: ADMS applications such as FLISR depend on accurate network connectivity.
- **Patching constraints**: long approval cycles for protection devices require compensating controls such as segmentation and monitoring.

### Emerging Trends

- **Virtualized protection, automation, and control (vPAC)**: running protection logic as software on standard servers with process-bus inputs, often discussed with deterministic networking and PTP. **[Inference]**: adoption maturity and certification practices are still evolving.
- **IEC 61850 beyond the substation**: WAN engineering guidelines, routable GOOSE/SV (IEC 61850-90-5), and DER information models.
- **IEC 61850 Edition 2.1** consolidates amendments and clarifications to the second edition.
- **Time-Sensitive Networking (TSN)**: IEEE 802.1 deterministic Ethernet features under evaluation for converged utility networks.
- **5G and private LTE**: for distribution automation, DER, and mission-critical control. **[Speculation]**: their suitability for protection-class latency depends on slicing and network engineering that most utilities are still validating.
- **Grid-forming inverters and DER-heavy grids**: faster control and more telemetry, with greater reliance on standardized DER interfaces.
- **Edge analytics and digital twins**: using synchrophasor and AMI data for state estimation and fault location.
- **Post-quantum and lifecycle-aware cryptography** for devices that live 20+ years in the field. **[Speculation]**: migration timelines are not settled.

**Conclusion**

Power generation, transmission, and distribution rely on a layered set of industrial networks that match each domain's physics and timing. Plant automation uses process-industry fieldbus and Ethernet protocols. Transmission combines SCADA, ICCP, synchrophasors, and deterministic telecom for protection. Substations use IEC 61850's GOOSE and Sampled Values with redundancy and PTP time sync. Distribution depends on DNP3/IEC 104, AMI, and standardized DER interfaces, tied together by CIM. Across all domains, determinism, time synchronization, redundancy, and defense-in-depth security are the recurring design drivers, and the lessons of past blackouts and cyber incidents show the cost of neglecting any of them.

**Related Topics**

- IEC 61850 engineering and conformance testing (SCL tooling, GOOSE/SV test sets)
- Precision Time Protocol power profile design and holdover engineering
- IEEE C37.118 synchrophasor applications (oscillation detection, linear state estimation)
- IEC 62351 and NERC CIP compliance engineering
- DNP3 Secure Authentication and TLS deployment
- IEC 61968/61970 CIM modeling and integration patterns
- Teleprotection over packet networks (MPLS-TP, circuit emulation)
- DER integration with IEEE 1547-2018, IEEE 2030.5, and DERMS architecture
- AMI network design (Wi-SUN, G3-PLC, DLMS/COSEM)
- Virtualized protection and control, and time-sensitive networking for utilities
- Passive ICS network monitoring and anomaly detection for substations