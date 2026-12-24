## PROFIBUS Installation Guidelines and Commissioning


### Scope and Terminology

This reference covers the physical installation, verification, and commissioning of PROFIBUS networks.

- **PROFIBUS DP (Decentral Periphery)** is a master/slave fieldbus using an RS-485 (TIA/EIA-485) physical layer. It runs from 9.6 kbit/s to 12 Mbit/s and is standardized in IEC 61158 and IEC 61784-1 (CPF 3).
- **PROFIBUS PA (Process Automation)** uses the Manchester Bus Powered (MBP) physical layer of IEC 61158-2 at 31.25 kbit/s. It can power field devices over the bus and supports intrinsically safe (Ex i) installations.
- **Segment:** a section of cable between two terminators. A segment holds at most 32 stations, repeaters included.
- **Class 1 master (DPM1):** the cyclic controller, typically a PLC.
- **Class 2 master (DPM2):** an engineering or diagnostic tool.
- **GSD file:** the electronic device description (General Station Description) imported into the engineering tool.

Relevant guidance documents:

- IEC 61918 for installation of communication networks in industrial premises.
- IEC 61158 and IEC 61784-1 for the physical layer and communication profiles.
- The PI (PROFIBUS & PROFINET International) guidelines: *PROFIBUS Installation Guideline for Cabling and Assembly*, *PROFIBUS Installation Guideline for Commissioning*, and *PROFIBUS PA User and Installation Guideline*. [Unverified: exact titles and order numbers vary by revision, so check the current PI catalogue.]

Numeric limits below are the commonly published values. Actual limits depend on cable, device, and vendor, so always confirm against the manufacturer data sheets. Behavior may vary between devices and firmware versions.

---

### Network Planning

#### Baud Rate Selection

The baud rate fixes the maximum segment length and the available cycle time. Choose the lowest baud rate that meets the cycle-time requirement, because lower speeds are more tolerant of imperfect cabling, stubs, and noise.

| Baud rate | Max segment length (cable type A) |
| --- | --- |
| 9.6 / 19.2 / 45.45 / 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 / 6 / 12 Mbit/s | 100 m |

#### Topology Rules

- **Line (bus) topology** is the standard. Devices connect in series through bus connectors with an incoming and an outgoing cable.
- **Spurs (drop lines)** distort the line impedance and cause reflections. The design goal is no spurs at 1.5 Mbit/s and above.
- Typical guideline values for the total spur length per segment are in the table below.
- **Tree and star structures** are built with repeaters or fiber-optic components.
- **Ring structures** require fiber-optic link modules with redundancy support.

| Baud rate | Typical max total spur length per segment |
| --- | --- |
| 9.6 – 93.75 kbit/s | 96 m |
| 187.5 kbit/s | 75 m |
| 500 kbit/s | 30 m |
| 1.5 Mbit/s | 10 m (some vendors specify 6.6 m) |
| 3 – 12 Mbit/s | Not permitted |

[Unverified: spur values differ between guideline revisions and vendors. Treat zero spurs at 1.5 Mbit/s and above as the design target.]

#### Station Count and Repeaters

- A segment holds at most **32 stations**, and repeaters count as stations in each segment they connect.
- A network holds at most **126 addresses** (0–125).
- A repeater regenerates the signal and (in most designs) galvanically isolates the segments. Each repeater adds delay, which must be covered by the bus timing parameters.
- The standard permits up to 9 repeaters in series. [Unverified: vendor limits are often lower, so confirm with the repeater data sheet.]
- With *n* repeaters in series, the maximum reach is roughly $(n+1)$ times the per-segment length.

#### Address Plan

| Address | Use |
| --- | --- |
| 0–125 | Valid station addresses |
| 126 | Default address of devices awaiting address assignment (via `Set_Slave_Add`) |
| 127 | Broadcast, never assigned to a station |

Recommended practice:

- Reserve the lowest addresses for masters and engineering tools.
- Assign slave addresses to match physical or logical position.
- Never duplicate an address. Duplicate addresses cause simultaneous replies that corrupt telegrams, and the fault shows up as intermittent errors.
- Set the **Highest Station Address (HSA)** to the highest address actually used, so the master does not waste time polling empty addresses in its address-gap checks.

#### Bus Parameters

The engineering tool normally calculates these from the GSD files and the baud rate. They are all expressed in bit times.

| Parameter | Meaning |
| --- | --- |
| $T_{SL}$ (slot time) | Maximum time a master waits for a response before retrying |
| $T_{SDR}$ min / max | Slave response delay bounds |
| $T_{QUI}$ | Quiet time for transmitter switch-over |
| $T_{SET}$ | Setup time after an event |
| $T_{TR}$ | Target token rotation time |
| $G$ | Gap update factor (how often the master checks for new stations) |
| HSA | Highest station address |
| Max_Retry_Limit | Number of telegram repeats before a station is flagged as failed |

#### Cycle Time Estimation

A UART character is 11 bits (1 start, 8 data, 1 even parity, 1 stop), so:

$$T_{bit} = \frac{1}{f_{baud}}$$

The SD2 telegram used for `Data_Exchange` carries 9 overhead bytes. The bit count per slave per cycle is approximately:

$$B_i = 11\,(O_i + 9) + 11\,(I_i + 9) + T_{SDR} + T_{ID1}$$

Here $O_i$ and $I_i$ are the output and input bytes of slave $i$, and $T_{SDR}$ and $T_{ID1}$ are the response and idle times in bit times. The cycle time is then approximately:

$$T_{cycle} \approx \frac{\sum_i B_i}{f_{baud}}$$

**Example**

Assume 20 slaves, each with 8 output bytes and 8 input bytes, at 1.5 Mbit/s. Take $T_{SDR} = 11$ and $T_{ID1} = 37$ bit times.

- $B_i = 11 \times 17 + 11 \times 17 + 11 + 37 = 422$ bits
- $T_{bit} \approx 0.667\ \mu s$
- $T_{cycle} \approx 20 \times 422 \times 0.667\ \mu s \approx 5.6$ ms

**Output**

An estimated minimum cycle time of about 5.6 ms. [Inference: real cycles are longer because of master processing, acyclic services, token passing, and slave-specific $T_{SDR}$. Use the engineering tool or a bus analyzer for the actual value.]

---

### Cable and Connector Selection

#### DP Cable (RS-485, Type A)

| Parameter | Value |
| --- | --- |
| Characteristic impedance | 135–165 Ω (3–20 MHz) |
| Capacitance per length | ≤ 30 pF/m |
| Loop resistance | ≤ 110 Ω/km |
| Conductor cross-section | ≥ 0.34 mm² (about 22 AWG) |
| Construction | Shielded twisted pair, foil plus braid |
| Typical jacket color | Violet |

Cable construction varies by environment:

- **Fixed installation:** standard PVC jacket.
- **Flexible or trailing use:** a stranded, drag-chain-rated variant.
- **Direct burial or outdoor:** a PE jacket.
- **Halogen-free:** for areas where smoke and toxicity restrictions apply.
- **Chemically aggressive environments:** a jacket material specified for them.

Older cable types with lower specifications are not recommended for new installations, because they reduce permitted lengths and baud rates.

#### Connector Wiring (9-pin D-sub)

| Pin | Signal | Wire color |
| --- | --- | --- |
| 3 | RxD/TxD-P (B line) | Red |
| 8 | RxD/TxD-N (A line) | Green |
| 5 | DGND | Terminator supply reference |
| 6 | VP (+5 V) | Terminator supply |
| 4 | RTS (optional) | Direction control for some repeaters |
| Housing | Cable shield | 360° contact |

For IP65/IP67 field devices, the M12 B-coded 5-pin connector is common. Swapping A and B is the most frequent wiring error: continuity still passes, but the segment will not communicate.

#### Termination

Each segment end needs an active terminator formed by three resistors:

- $R_{up}$ = 390 Ω to +5 V (VP)
- $R_{term}$ = 220 Ω between A and B
- $R_{down}$ = 390 Ω to DGND

The terminator is powered through pins 5 and 6 of the connector. With the bus idle, the differential voltage is:

$$V_{AB} = V_P \cdot \frac{R_{term}}{R_{up} + R_{term} + R_{down}} = 5\ \text{V} \cdot \frac{220}{1000} = 1.1\ \text{V}$$

**Key Points**

- Exactly **two** terminators per segment, one at each physical end.
- The device that supplies a terminator must stay powered. If the end device is switched off, the termination is lost and the segment can fail.
- For segments where end devices are powered down regularly, use a terminator with an independent supply or a repeater with built-in termination.
- Terminators in the middle of a segment are a wiring error.

---

### Installation Practice

#### Illustration of a Correctly Built Segment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-label="PROFIBUS DP line topology with terminators">
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">PROFIBUS DP Segment Topology (svg_diagram)</text>
<rect x="40" y="50" width="150" height="60" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="115" y="75" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">DP Master</text>
<text x="115" y="95" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Terminator ON</text>
<rect x="230" y="50" width="150" height="60" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="305" y="75" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Slave 1</text>
<text x="305" y="95" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Terminator OFF</text>
<rect x="420" y="50" width="150" height="60" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="495" y="75" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Slave 2</text>
<text x="495" y="95" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Terminator OFF</text>
<rect x="610" y="50" width="150" height="60" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="685" y="75" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Slave N</text>
<text x="685" y="95" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Terminator ON</text>
<line x1="115" y1="160" x2="685" y2="160" stroke="#dc2626" stroke-width="3" />
<line x1="115" y1="175" x2="685" y2="175" stroke="#16a34a" stroke-width="3" />
<line x1="115" y1="190" x2="685" y2="190" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<line x1="115" y1="110" x2="115" y2="190" stroke="#374151" stroke-width="2" />
<line x1="305" y1="110" x2="305" y2="190" stroke="#374151" stroke-width="2" />
<line x1="495" y1="110" x2="495" y2="190" stroke="#374151" stroke-width="2" />
<line x1="685" y1="110" x2="685" y2="190" stroke="#374151" stroke-width="2" />
<line x1="115" y1="225" x2="685" y2="225" stroke="#111111" stroke-width="1.5" />
<line x1="115" y1="217" x2="115" y2="233" stroke="#111111" stroke-width="1.5" />
<line x1="685" y1="217" x2="685" y2="233" stroke="#111111" stroke-width="1.5" />
<text x="400" y="217" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Segment length limited by baud rate, max 32 stations, no spurs at 1.5 Mbit/s and above</text>
<line x1="60" y1="270" x2="90" y2="270" stroke="#dc2626" stroke-width="3" />
<text x="97" y="274" font-family="Arial, sans-serif" font-size="12" fill="#111111">B line (pin 3)</text>
<line x1="230" y1="270" x2="260" y2="270" stroke="#16a34a" stroke-width="3" />
<text x="267" y="274" font-family="Arial, sans-serif" font-size="12" fill="#111111">A line (pin 8)</text>
<line x1="400" y1="270" x2="430" y2="270" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<text x="437" y="274" font-family="Arial, sans-serif" font-size="12" fill="#111111">Shield (connector housing)</text>
</svg>

#### Cable Routing and EMC Separation

- Run PROFIBUS cable in metal cable trays that are continuously bonded to the equipotential system.
- Separate bus cable from power cables, especially those feeding variable-frequency drives, welders, and contactors.
- Cross power cables at 90° and keep the crossing short.
- Motor cables from drives must be shielded and routed apart from the bus cable.
- Commonly cited minimum separation to unshielded power cables in the same tray without a metallic divider is roughly 10 cm for low-voltage signal cables, 20 cm for 60–400 V, and 50 cm above 400 V. [Inference: these values are rules of thumb. A grounded metal partition permits smaller distances, and IEC 61918 and local rules govern.]
- Keep bus cable away from fluorescent lighting ballasts, transformers, and large contactors.

#### Mechanical Handling

- Respect the manufacturer's minimum bend radius and maximum tensile force. A commonly seen rule of thumb is about 8 times the cable diameter for fixed installation and about 12–15 times for flexed installation. [Inference: always use the data sheet value.]
- Do not crush the cable with cable ties or clamps, because deformation changes the impedance.
- Avoid kinks and damaged jackets.
- Use cable glands with strain relief at enclosures.
- Leave a service loop at connectors.
- Label both ends of each cable and each segment.

#### Shielding and Grounding

- Connect the shield at **both ends** and at **every device** through the connector housing, with 360° low-impedance contact over a large area.
- In cabinets, clamp the shield to the shield or PE rail directly at the cable entry. Do not use "pigtail" shield connections, which perform poorly at high frequency.
- The shield must be continuous through every connector and repeater.
- Provide a parallel **equipotential bonding conductor**, commonly at least 16 mm² Cu, alongside the bus cable wherever potential differences between locations are possible.
- Prefer TN-S supply systems. In TN-C systems, neutral current can flow through the shields and cause interference.
- Where large potential differences cannot be corrected, for example between buildings or across long runs, use fiber optics to isolate the segments.
- Install surge protection at building entries.

#### Connector Assembly

- Strip the jacket and shield to the length the connector manufacturer specifies, and avoid nicking the conductors.
- Fold the braid back over the jacket so the connector's shield contact grips it.
- Use the correct color-to-terminal assignment (red to B, green to A).
- Set the connector's termination switch **ON** only at segment ends.
- Use connectors with a programming port where on-line diagnostics are needed, so a tool can attach without opening the bus.
- Avoid unplugging bus connectors on a running network. Opening the line interrupts the segment and can disrupt communication downstream.

#### Repeaters and Fiber Optics

- Repeaters regenerate the electrical signal, extend segment count, and can isolate segments galvanically.
- Fiber-optic link modules (OLMs) provide galvanic isolation, EMC immunity, and long distances, and they allow redundant ring topologies.
- Typical fiber ranges are tens of meters for plastic fiber, up to a few kilometers for glass multimode, and well beyond 10 km for single-mode. Confirm actual ranges and the link budget in the OLM data sheet.
- Each repeater or OLM adds signal delay, so confirm that the engineering tool includes it in the calculated timing parameters.

---

### PROFIBUS PA Installation

#### Physical Layer Basics

| Parameter | Value |
| --- | --- |
| Transmission | Manchester coding, 31.25 kbit/s, voltage mode |
| Power | Supplied over the signal pair (typically 9–32 V at the device) |
| Cable type A | Shielded twisted pair, 0.8 mm² (18 AWG), about 100 Ω characteristic impedance, about 44 Ω/km loop resistance |
| Max trunk length (non-Ex) | 1900 m including spurs |
| Transmit amplitude | About 0.75–1.0 V peak-to-peak |
| Cable color | Black (non-Ex), blue (intrinsically safe) |
| Terminator | 100 Ω in series with 1 µF at each end of the trunk |

PA segments connect to a DP master through a **segment coupler** (fixed 45.45 kbit/s on the DP side) or a **DP/PA link** (any DP baud rate up to 12 Mbit/s).

#### PA Topology and Spur Lengths

- The PA trunk is a line from the coupler to the last field barrier or junction box, with a terminator at each end.
- Field devices attach through spurs, usually via junction boxes or field barriers.
- Typical maximum spur length depends on the number of spurs:

| Devices on the segment | Max spur length |
| --- | --- |
| 1–12 | 120 m |
| 13–14 | 90 m |
| 15–18 | 60 m |
| 19–24 | 30 m |
| 25–32 | 1 m |

- In Ex installations the spur limit is shorter, commonly 30 m. FISCO rules limit the number of devices and the total length, so follow the Ex certification documents.
- The total length (trunk plus spurs) must stay within the limit.

```mermaid
flowchart LR
    M["DP Master (RS-485)"] --> L["DP/PA Link or Segment Coupler"]
    L --> TR["PA trunk, 31.25 kbit/s MBP"]
    TR --> T1["Terminator 100 ohm + 1 uF"]
    TR --> J1["Junction box or field barrier"]
    J1 --> D1["PA device 1"]
    J1 --> D2["PA device 2"]
    TR --> J2["Junction box or field barrier"]
    J2 --> D3["PA device 3"]
    J2 --> D4["PA device 4"]
    TR --> T2["Terminator 100 ohm + 1 uF"]
```

#### Power Budget

The segment current must not exceed what the coupler can supply, and every device must receive its minimum voltage.

$$I_{total} = \sum_i I_{dev,i} + I_{FDE}$$



$$V_{drop} = I_{total} \cdot R'_{loop} \cdot L$$

Here $R'_{loop}$ is the loop resistance per kilometer, $L$ is the length in kilometers, and $I_{FDE}$ is the extra current allowance for fault disconnection electronics where used.

**Example**

Assume 12 devices at 15 mA each and an 800 m worst-case run with cable type A (44 Ω/km loop).

- $I_{total} = 12 \times 15\ \text{mA} = 180\ \text{mA}$
- $R_{loop} = 44 \times 0.8 = 35.2\ \Omega$
- $V_{drop} = 0.18 \times 35.2 \approx 6.3\ \text{V}$

**Output**

With a coupler output of about 24 V, the last device sees roughly 17.7 V, which is above the typical 9 V minimum. In Ex segments the coupler output is much lower, so the same calculation can fail and must be rechecked against the FISCO and device entity parameters.

---

### Commissioning

#### Commissioning Workflow

```mermaid
flowchart TD
    A["1. Documentation review"] --> B["2. Visual and mechanical inspection"]
    B --> C["3. Passive electrical tests, unpowered"]
    C --> D{"Passive tests pass?"}
    D -- No --> C1["Correct wiring, termination, shielding"]
    C1 --> C
    D -- Yes --> E["4. Power-up and device addressing"]
    E --> F["5. Live bus measurements"]
    F --> G{"Signal quality acceptable?"}
    G -- No --> F1["Fix reflections, noise, grounding"]
    F1 --> F
    G -- Yes --> H["6. Master configuration and parameterization"]
    H --> I["7. Data exchange and diagnostics review"]
    I --> J["8. Functional I/O loop tests"]
    J --> K["9. Baseline recording and acceptance"]
```

#### Step 1: Documentation Review

Collect and verify:

- The network topology drawing, with segment lengths and station counts per segment.
- The address list, baud rate, and GSD files with versions.
- The cable and connector types used.
- The termination points and shield grounding points.
- For PA: the Ex documentation, entity or FISCO calculations, and the power budget.

#### Step 2: Visual and Mechanical Inspection

- Cable type, color, and labeling match the design.
- Routing and separation meet the EMC plan.
- No damaged jackets, kinked cable, or over-tightened ties.
- Connectors are correctly assembled, with shield contact over the full circumference.
- Terminators are ON only at the two segment ends.
- Shield grounding at cabinet entries and the equipotential bonding conductor are in place.
- Spur lengths comply with the baud rate.

#### Step 3: Passive Electrical Tests

Perform these with all devices unpowered or disconnected and the segment isolated. Where noted, remove the terminators first.

| Test | Setup | Expected result |
| --- | --- | --- |
| Conductor continuity (A and B) | Terminators OFF, far-end ends opened as needed | Low resistance, consistent with cable data (single conductor about 55 Ω/km nominal) |
| Shield continuity | End to end through all connectors | Very low resistance |
| A–B short check | Far end open | Open circuit (no short) |
| A/B to shield insulation | Far end open | Very high resistance, with no short to the shield |
| Termination resistance, both terminators ON, devices disconnected | Measure A to B | About 110 Ω ($220 \parallel 220$), terminator-design dependent |
| Single terminator only | Measure A to B | About 220 Ω |
| Three or more terminators | Measure A to B | Below about 110 Ω, so the extra termination must be removed |
| A/B polarity | Trace red and green wires through connectors | Red is always pin 3 (B), green always pin 8 (A) |
| Length | Cable tester with TDR | Matches the design length, and reflections show no unexpected discontinuities |

[Inference: exact termination resistance values depend on the terminator design and on the test unit.] A cable tester with TDR capability can also locate shorts, opens, and impedance discontinuities from stubs or damaged sections.

#### Step 4: Power-Up and Device Addressing

- Power the devices and confirm the terminator supply voltage (VP) of about +5 V at each segment end.
- Set each station address through its rotary or DIP switches or its configuration software. If the device uses the default address 126, assign the address with `Set_Slave_Add` from a Class 2 master, and note that the device must permit address changes.
- Confirm the **live list** from a Class 2 master or bus analyzer. Every expected address appears, and no unexpected or duplicate addresses appear.

#### Step 5: Live Bus Measurements

**Idle differential voltage:** with both terminators powered and no traffic, the A–B differential should be near the divider value of about 1.1 V, slightly lower under device loading. A much lower value suggests missing or extra termination, a missing VP supply, or a short.

**Signal quality:** use an oscilloscope with an isolated or differential probe, or a dedicated PROFIBUS tester. Check the following:

- The differential waveform has clean edges with no excessive ringing or overshoot, which would indicate reflections from spurs, bad terminations, or impedance discontinuities.
- Signal amplitude at the receiving ends remains comfortably above the RS-485 receiver threshold of about ±200 mV, and amplitude is similar at each station. Vendor testers define their own pass/fail bands, so use the thresholds in the tester documentation. [Inference]
- Noise on the idle line is low, with no bursts correlating with drives or contactors switching.
- Waveforms from stations near and far from the master look similar.

**Data link statistics** (from a bus analyzer or master diagnostics):

- **Retries and repeated telegrams:** a healthy segment shows essentially none in steady state. Persistent retries point to physical-layer problems. [Inference: acceptance thresholds are project-defined.]
- **Token rotation time:** measured against the configured $T_{TR}$.
- **Lost token or syntax errors:** each one points to a noise or timing problem.

#### Step 6: Master Configuration and Parameterization

- Import the GSD file for each slave. A mismatched **Ident number** causes parameterization to be rejected.
- Assign modules and I/O addresses in the configuration, and set the device parameters.
- Set the baud rate and bus profile (DP, with the right DPV0, DPV1, or DPV2 options), HSA, and the other bus parameters. Let the engineering tool calculate them, or set them manually only where a specific reason exists.
- Set the slave watchdog time:

$$T_{WD} = 10\ \text{ms} \times \text{WD\_Fact1} \times \text{WD\_Fact2}$$

For example, $\text{WD\_Fact1} = 10$ and $\text{WD\_Fact2} = 1$ gives 100 ms. Choose the value as a multiple of the longest expected cycle, with margin for master stops and acyclic traffic. [Inference: typical practice is several multiples of the cycle time.]

- Configure the failsafe (fail-safe or substitute) values for outputs.

**Master startup sequence** for each slave:

```mermaid
sequenceDiagram
    participant M as DP Master Class 1
    participant S as DP Slave
    M->>S: Slave_Diag request
    S-->>M: Diag response (Prm_Req, Not_Ready)
    M->>S: Set_Prm (Ident number, watchdog, lock/unlock)
    S-->>M: Short acknowledge
    M->>S: Chk_Cfg (configuration data)
    S-->>M: Short acknowledge
    M->>S: Slave_Diag request
    S-->>M: Diag response (ready, no Prm_Fault, no Cfg_Fault)
    loop Cyclic data exchange
        M->>S: Data_Exchange (output data)
        S-->>M: Data_Exchange response (input data)
    end
```

If the slave reports a parameterization fault or configuration fault, the master does not move it to `Data_Exchange`. This is usually a GSD, module, or Ident number mismatch.

#### Step 7: Data Exchange and Diagnostics Review

- All slaves in `Data_Exchange` with no extended diagnostic alarms.
- No station failures logged by the master during a soak period, ideally with the plant running its worst-case EMC conditions (drives running, welders active).
- Review each slave's diagnostics for process-related faults, such as a sensor open circuit.
- Confirm that the cycle time is within the application requirement.

#### Step 8: Functional I/O Loop Tests

- Force or simulate inputs and check the controller image.
- Force outputs and verify the field response.
- Check substitute and failsafe behavior by deliberately pulling a connector or stopping the master (in a safe test condition).
- Check scaling and engineering units for analog and PA process values.

#### Step 9: PA-Specific Checks

- Measure the DC voltage at the farthest device and confirm it exceeds the device minimum.
- Confirm the segment current against the coupler capacity.
- Check that signal amplitude is within the PA specification of about 0.75–1.0 V peak-to-peak transmit level, with the receive level inside the receiver's window. [Inference: acceptance bands come from the tester or device documentation.]
- Check supply noise and shield integrity.
- Confirm that exactly two terminators (100 Ω with 1 µF) are fitted on the trunk.
- For Ex installations, verify FISCO or entity compliance and that Ex-rated couplers, barriers, and cables are used throughout.

#### Step 10: Baseline Recording and Acceptance

Record a **baseline** at handover so future diagnostics have a reference:

- The live list and address list.
- The measured idle voltage, signal amplitudes, and oscilloscope screenshots at representative stations.
- Retry and error statistics over a defined soak period.
- Token rotation and cycle time.
- Cable tester results for each segment.
- As-built topology drawings and the final GSD versions.
- The master configuration and parameter backups.

Example acceptance criteria (project-defined): all stations active, zero lost stations over a 24-hour soak, no sustained retries, signal levels within the tester's "good" band, and documentation complete.

---

### Common Faults and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No station answers | A and B swapped, no terminator supply, broken cable | Check polarity, VP at terminators, continuity |
| One station never appears | Duplicate or wrong address, bad connector, Ident mismatch | Check address switches, connector, GSD |
| Random dropouts across several stations | Missing or extra termination, noise, grounding fault | Verify exactly two powered terminators, check shield bonding |
| Works at 187.5 kbit/s, fails at 1.5 Mbit/s | Spurs, long segment, poor termination | Remove spurs, shorten the segment, add a repeater |
| Dropouts when a drive starts | EMC coupling from the motor cable | Improve separation, use shielded motor cable, check shield bonding |
| End device powered off and the segment fails | Terminator supplied by that device | Use an independently supplied terminator |
| High retry count | Reflections, noise, or marginal signal level | Use a scope or analyzer to find the cause |
| Parameterization or configuration fault | Wrong GSD, modules, or Ident number | Re-import the GSD, correct the configuration |
| Shield current or hum interference | Ground loop, TN-C system | Add an equipotential conductor, review earthing, or use fiber |
| PA devices under-voltage | Excess current or voltage drop | Recalculate the budget, shorten the trunk, add a segment |

---

### Best-Practice Checklist

**Key Points**

- Use cable type A only, and keep to the length limits for the chosen baud rate.
- Prefer the lowest baud rate that meets the performance need.
- No spurs at 1.5 Mbit/s and above.
- Exactly two powered terminators per segment, and none elsewhere.
- Shield connected 360° at every connector, bonded at both ends, with an equipotential conductor alongside.
- Maintain EMC separation from power cables and drives, and cross them at 90°.
- Assign unique addresses and set the HSA to the highest used address.
- Test passive first (continuity, termination, polarity), then live (voltage, waveform, statistics), then functional.
- Record a baseline at handover and keep a copy of all configuration and test data.
- Use fiber optics where potential differences or long distances make copper unreliable.

**Conclusion**

Most PROFIBUS faults come from the physical layer: termination, polarity, shielding, spurs, and cable routing. A disciplined sequence of design checks, passive tests, live measurements, and baseline recording removes the large majority of problems before the plant is operating, and it gives maintenance staff a reference for later troubleshooting.

**Related Topics**

- PROFIBUS DP protocol telegram structure and services (DPV0, DPV1, DPV2)
- PROFIBUS PA, FISCO, and intrinsically safe design
- GSD file structure and parameterization
- PROFIBUS diagnostics: channel, device, and extended diagnostics
- Bus analyzers and protocol traces
- Fiber-optic PROFIBUS and redundancy
- EMC design and grounding for industrial networks (IEC 61918)
- PROFIBUS-to-PROFINET migration and proxy devices