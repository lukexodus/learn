## Control Transformers and Control Power


A **control power transformer (CPT)**, also called a **control transformer**, is a single-phase step-down transformer that converts the higher line voltage of a machine or motor circuit (for example 480 V, 400 V, or 600 V) to a lower, safer control voltage (commonly 120 V AC, 230 V AC, or 24 V AC). **Control power** is the energy that supplies the control circuit: relay and contactor coils, pushbuttons and pilot lights, sensors, and the PLC and its I/O. A control power system usually consists of a CPT, primary and secondary overcurrent protection, a grounding scheme, and often a **24 VDC power supply** that provides regulated DC for PLCs, sensors, and electronic devices. Good control power design keeps coils pulling in reliably during motor starting, limits shock hazard, and isolates the control circuit from the power circuit.

---

### 1. Purpose and Role of Control Power

| Function | Description |
| --- | --- |
| **Voltage reduction** | Steps line voltage down to a safe, practical control level |
| **Galvanic isolation** | Separates the control circuit from the power circuit with no direct electrical connection |
| **Limited fault energy** | Limits available fault current on the secondary side (set by kVA and impedance) |
| **Standardization** | Allows the same control devices to be used on machines connected to different supply voltages |
| **Noise and transient reduction** | Reduces coupling of power-circuit disturbances into control wiring [Inference: effectiveness depends on transformer construction and shielding] |

```mermaid
flowchart LR
    SUP[Supply: 480 V 3-phase] --> DISC[Main Disconnect + OCPD]
    DISC --> PWR[Power Circuit: Motor Starters]
    DISC --> PRI[CPT Primary Fuses]
    PRI --> CPT[Control Power Transformer]
    CPT --> SEC[Secondary Fuse / Breaker]
    SEC --> CTRL[120 VAC Control Circuit: Coils, Pilot Lights, Relays]
    SEC --> PSU[24 VDC Power Supply]
    PSU --> PLC[PLC CPU + I/O + Sensors]
```

**Key Points**

- The CPT is usually fed from the line side of the motor starters, downstream of the main disconnect, so opening the disconnect removes control power.
- Control voltage is lower than line voltage, which reduces shock hazard and permits smaller wire and compact devices.
- The PLC itself may be powered from 120/230 VAC directly or from a 24 VDC supply, depending on the model.

---

### 2. Control Voltage Selection

| Control Voltage | Advantages | Disadvantages / Considerations |
| --- | --- | --- |
| **120 V AC** | Widely available devices, low cost, moderate wire size | Higher shock hazard than low voltage; capacitive coupling on long runs can hold coils in |
| **230 V AC (IEC regions)** | Standard in IEC systems | Higher voltage, similar leakage concerns |
| **24 V AC** | Lower shock hazard, common in HVAC and building controls | Higher current for the same power, more voltage drop on long runs |
| **24 V DC** | Safe, noise immune, compatible with electronics, sensors, and PLC I/O | Needs a rectifier/power supply, DC-rated protection, and DC-rated switching contacts |
| **48 V DC / 110 V DC** | Used in utility and process plants with battery backup | Less common in machine panels |

Standards such as NFPA 79 and IEC 60204-1 limit the control circuit voltage on machines. NFPA 79 generally limits control circuit voltage to a maximum of 120 V AC for circuits with a control transformer (verify the current edition for exceptions). IEC 60204-1 recommends a nominal control voltage not exceeding 277 V AC at 50/60 Hz, and encourages lower voltages where practical. Always verify against the applicable edition and local requirements.

---

### 3. Transformer Fundamentals

#### 3.1 Operating Principle

A transformer transfers energy between windings through a shared magnetic core. The ideal voltage ratio equals the turns ratio:

$$\frac{V_p}{V_s} = \frac{N_p}{N_s}$$

and the ideal current ratio is the inverse:

$$\frac{I_p}{I_s} = \frac{N_s}{N_p}$$

Power is conserved in the ideal case:

$$S = V_p I_p = V_s I_s \quad (\text{VA})$$

**Example:** A 480 V to 120 V CPT has a turns ratio of 4:1. A 250 VA rating gives:

$$I_s = \frac{250}{120} \approx 2.08\ \text{A}, \qquad I_p = \frac{250}{480} \approx 0.52\ \text{A}$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Control Power Transformer Schematic (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Control Power Transformer Schematic (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="60" y1="80" x2="140" y2="80" />
<rect x="140" y="70" width="30" height="20" />
<line x1="170" y1="80" x2="230" y2="80" />
<path d="M230 80 q18 0 18 15 q0 15 -18 15 q18 0 18 15 q0 15 -18 15 q18 0 18 15 q0 15 -18 15 q18 0 18 15 q0 15 -18 15" />
<line x1="270" y1="70" x2="270" y2="230" />
<line x1="278" y1="70" x2="278" y2="230" />
<path d="M318 80 q-18 0 -18 15 q0 15 18 15 q-18 0 -18 15 q0 15 18 15 q-18 0 -18 15 q0 15 18 15 q-18 0 -18 15 q0 15 18 15" />
<line x1="318" y1="80" x2="380" y2="80" />
<rect x="380" y="70" width="30" height="20" />
<line x1="410" y1="80" x2="520" y2="80" />
<line x1="60" y1="230" x2="230" y2="230" />
<line x1="318" y1="230" x2="520" y2="230" />
<line x1="450" y1="230" x2="450" y2="260" />
<line x1="435" y1="260" x2="465" y2="260" />
<line x1="441" y1="266" x2="459" y2="266" />
<line x1="447" y1="272" x2="453" y2="272" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="60" y="68">H1</text>
<text x="60" y="248">H4</text>
<text x="155" y="64">FU1</text>
<text x="395" y="64">FU2</text>
<text x="525" y="76">X1 (hot)</text>
<text x="525" y="226">X2 (neutral)</text>
<text x="250" y="260">Primary</text>
<text x="300" y="260">Secondary</text>
<text x="450" y="296">Grounded (bonded) neutral</text>
</g>
</svg>

#### 3.2 Terminal Markings

| Marking | Meaning |
| --- | --- |
| **H1, H2, H3, H4** | Primary (high-voltage) terminals. Jumpers between them select the input voltage (for example 240/480 V) |
| **X1, X2** | Secondary (low-voltage) terminals. X2 is commonly the grounded conductor |
| **Fuse blocks** | Often pre-mounted on the primary and secondary sides of the CPT |

Dual-voltage primaries (for example 240 × 480) are reconnected with jumpers between H terminals. Verify the jumper scheme on the nameplate before energizing, because incorrect jumpering can overheat or destroy the transformer.

---

### 4. Key Ratings and Characteristics

| Rating | Description |
| --- | --- |
| **kVA / VA rating** | Continuous apparent power the transformer can deliver without exceeding its temperature rise |
| **Primary voltage(s)** | Rated input (for example 208/240/480/600 V) and frequency |
| **Secondary voltage** | Rated output (for example 120 V, 24 V) |
| **Frequency** | 50 Hz, 60 Hz, or 50/60 Hz dual rated |
| **Impedance (%Z)** | Determines secondary short-circuit current and voltage regulation |
| **Regulation** | Change in secondary voltage from no load to full load, as a percentage |
| **Inrush (sealed VA)** | Transformer's ability to supply momentary high VA when coils pull in |
| **Insulation class / temperature rise** | For example Class 130, 150, 180 with specified temperature rise |
| **Efficiency** | Ratio of output to input power, typically high for small CPTs |
| **Enclosure / mounting** | Open, drip-proof, or encapsulated |
| **Approvals** | UL 5085, UL 506 (specialty transformers), CSA, CE |

#### 4.1 Voltage Regulation

$$\%\,\text{Regulation} = \frac{V_{NL} - V_{FL}}{V_{FL}} \times 100$$

where $V_{NL}$ is the no-load secondary voltage and $V_{FL}$ is the full-load secondary voltage.

**Example:** A CPT delivers 124 V with no load and 118 V at full load:

$$\%\,\text{Regulation} = \frac{124 - 118}{118} \times 100 \approx 5.1\ \%$$

#### 4.2 Secondary Short-Circuit Current

An estimate of the available secondary fault current (using the transformer's own impedance only) is:

$$I_{sc} = \frac{I_{rated}}{Z_{pu}}$$

**Example:** A 250 VA, 120 V CPT has $I_{rated} = 2.08$ A. With an impedance of 5 % ($Z_{pu} = 0.05$):

$$I_{sc} \approx \frac{2.08}{0.05} = 41.7\ \text{A}$$

[Inference] Small CPTs commonly have higher impedance than 5 %, which lowers the real fault current. Use the manufacturer's data. This estimate ignores source impedance, so it is conservative (high).

---

### 5. Sizing a Control Power Transformer

#### 5.1 Why Inrush Matters

AC contactor and relay coils draw a high **inrush (pull-in) VA** while the armature is open, then drop to a lower **sealed (holding) VA** once the armature closes. A CPT must supply both the continuous sealed load and the momentary inrush without letting secondary voltage fall so far that coils fail to pull in or drop out.

Sizing therefore uses two checks:

1. **Continuous (sealed) loading:** total steady VA must be within the transformer's continuous rating.
2. **Inrush loading:** voltage regulation during the largest inrush event must keep coil voltage above the manufacturer's minimum pull-in voltage (commonly about 85 % of rated coil voltage).

#### 5.2 Step-by-Step Sizing Procedure

| Step | Action |
| --- | --- |
| 1 | List every control load: coils (sealed and inrush VA), pilot lights, timers, PLC power supply, solenoids, fans, heaters, outlets, and other devices |
| 2 | Sum the **continuous (sealed) VA** of all loads that can be on at the same time |
| 3 | Identify the **worst-case inrush event**: the combination of coils that can pull in simultaneously, including any already-sealed loads |
| 4 | Compute the worst-case total inrush VA |
| 5 | Add the continuous VA of loads that are already on at that moment |
| 6 | Choose a CPT from the manufacturer's table that carries the continuous load and meets the inrush-regulation requirement |
| 7 | Add a **growth margin** (commonly 20 % or more) for future expansion |
| 8 | Select primary and secondary protection |

#### 5.3 Worked Example

**Scenario:** A 480 V machine panel with 120 V AC control. The loads are:

| Load | Quantity | Sealed VA (each) | Inrush VA (each) |
| --- | --- | --- | --- |
| Motor contactor coils | 3 | 8 VA | 60 VA |
| Control relay coils | 6 | 3 VA | 15 VA |
| Pilot lights (LED) | 8 | 2 VA | 2 VA |
| PLC 120 VAC power supply input | 1 | 40 VA | 40 VA |
| 24 VDC supply (powering sensors, I/O) | 1 | 60 VA | 60 VA |

**Continuous (sealed) load with everything on:**

$$S_{sealed} = (3 \times 8) + (6 \times 3) + (8 \times 2) + 40 + 60 = 24 + 18 + 16 + 40 + 60 = 158\ \text{VA}$$

**Worst-case inrush event:** assume the largest contactor (60 VA inrush) pulls in while all other loads are already running. The inrush adds its inrush VA and removes its own sealed VA from the "already on" count:

$$S_{inrush} = (158 - 8) + 60 = 210\ \text{VA}$$

**Simultaneous energization case:** if all three contactors can pull in together while everything else is on:

$$S_{inrush,all} = (158 - 24) + (3 \times 60) = 134 + 180 = 314\ \text{VA}$$

**Selection:** A 250 VA CPT carries the 158 VA continuous load with about 37 % margin, but the 314 VA simultaneous inrush case may cause excessive voltage sag. Check the manufacturer's inrush VA table for the candidate CPT. A 350 VA or 500 VA unit gives more headroom. In many designs, the sequencing is changed (staggered starts) so the simultaneous case never occurs.

[Inference] The sealed and inrush VA values above are typical order-of-magnitude figures. Use the actual coil data sheets and the transformer manufacturer's inrush table for real designs.

#### 5.4 Manufacturer Inrush Method

Many manufacturers publish a table of **maximum inrush VA at 85 % secondary voltage and a given power factor** for each CPT size. Selection becomes a comparison:

$$S_{inrush,load} \le S_{inrush,CPT\ table\ rating}$$

with the sealed load already present. This approach replaces manual regulation calculations and is the most common practice.

**Key Points**

- A CPT too small for inrush causes **chattering coils, failed pull-in, and dropouts** even though the continuous loading looks fine.
- LED pilot lights and PLC power supplies have a small VA but should still be included.
- Include **receptacles** and **cabinet lights or fans** if they are powered from the CPT. Some codes require a separate source for service receptacles.

---

### 6. Overcurrent Protection of Control Transformers

#### 6.1 Primary and Secondary Protection

A CPT needs overcurrent protection on the primary and, typically, on the secondary. The exact required ratings are set by electrical codes (for example NEC Article 430 Part VI for motor control circuits, NEC 450.3 for transformers, and NEC 725 for Class 1 and Class 2 circuits) and by NFPA 79. Always check the current edition for the exact percentage limits.

| Side | Common Protection | Notes |
| --- | --- | --- |
| **Primary** | Time-delay fuses (often Class CC or similar) sized to ride through magnetizing inrush. Alternatively, a breaker with an appropriate curve | The CPT's data sheet lists recommended fuse sizes |
| **Secondary** | A fuse or breaker in the ungrounded (hot) conductor | Protects secondary wiring and loads. Frequently sized at or near 100 % to 125 % of the secondary rated current, depending on the rule applied |

#### 6.2 Magnetizing Inrush

When a transformer is energized, its core can saturate and draw a brief high-current inrush far above the rated primary current. For small CPTs this inrush may be several times (and sometimes more than ten times) the rated current for a few cycles [Inference: magnitude depends on the point of the voltage wave at switch-on and on core design]. Primary protection must tolerate this inrush, so **time-delay fuses** are commonly chosen over fast-acting fuses.

#### 6.3 Sizing Example

**Example:** A 250 VA, 480 V to 120 V CPT.

$$I_{p} = \frac{250}{480} \approx 0.52\ \text{A}, \qquad I_{s} = \frac{250}{120} \approx 2.08\ \text{A}$$

- **Primary:** manufacturers commonly recommend a time-delay fuse in the range of about 1 A to 1.5 A for this size [Inference: confirm in the CPT catalog or per the applicable code rule].
- **Secondary:** a 2.5 A fuse (the next standard size above 2.08 A, for example 125 % rounded to a standard size) is typical. Confirm using the current code edition.

#### 6.4 Short-Circuit Protection Considerations

- Fuses should have an interrupting rating at least equal to the available fault current at their location.
- The secondary OCPD must coordinate with the **loads** (coil and relay fuses) so a downstream fault clears at the nearest device.
- Use a **DC-rated** protective device on the DC side of any power supply.

---

### 7. Grounding of the Control Circuit

Control circuits are grounded or ungrounded depending on the standard and design philosophy.

| Scheme | Description | Where Used |
| --- | --- | --- |
| **Grounded secondary (X2 bonded to ground)** | One secondary conductor is bonded to the panel ground. A fault from the hot conductor to ground then operates the secondary OCPD | Common in North America (NFPA 79, NEC) |
| **Ungrounded (isolated) secondary** | Neither secondary conductor is grounded. Needs a ground-fault monitor (GFM) | Used where continuity of operation matters; some IEC practice |
| **Grounded DC (0 V bonded)** | 0 V rail connected to earth | Common in many PLC installations; allowed by some standards |
| **Ungrounded DC with ground monitoring** | Neither rail is grounded. An insulation or ground-fault monitor detects the first fault | Used in safety and process applications |

#### 7.1 Why Grounding Matters for Control Circuits

On a **grounded** secondary, an accidental short from the hot conductor to the enclosure results in a high fault current that opens the fuse, which prevents an unintended energized state. On an **ungrounded** secondary, a single ground fault is harmless in itself, but a second ground fault at a different point may bypass a switch or contact and start a machine unintentionally, so a ground-fault detection device is recommended.

**Key Points**

- A stop contact must be located so that a single ground fault cannot bypass it. A common rule is to place all switching devices on the **ungrounded (hot)** side and tie the coils to the **grounded (neutral)** side. A ground fault on the hot side then blows a fuse rather than energizing a coil.
- Bond the X2 terminal at **one point only**. Multiple bonds create ground loops and circulating currents.
- Confirm the grounding method required by the applicable standard, such as NFPA 79 and IEC 60204-1.

```mermaid
flowchart LR
    X1["X1 (hot) after secondary fuse"] --> STOP["STOP (NC)"]
    STOP --> START["START (NO) + K1 seal-in"]
    START --> OL["Overload (NC)"]
    OL --> COIL["K1 coil"]
    COIL --> X2["X2 (grounded neutral)"]
    X2 --> GND["Panel ground bond (single point)"]
```

---

### 8. 24 VDC Control Power Supplies

Modern PLC panels rely heavily on **24 VDC**. A DC power supply converts AC (from the CPT or directly from line voltage) into regulated 24 VDC.

#### 8.1 Power Supply Types

| Type | Description | Typical Use |
| --- | --- | --- |
| **Linear supply** | Transformer, rectifier, and linear regulator | Low noise, low power, inefficient |
| **Switched-mode power supply (SMPS)** | High-frequency switching converter | Standard for DIN-rail supplies. Small, efficient, wide input range |
| **Single-phase input SMPS** | 100–240 V AC (or 120/230 V) input | General PLC and sensor power |
| **Three-phase input SMPS** | 3 × 400–500 V AC input | Larger loads, smoother DC, better phase-loss tolerance |
| **DC/DC converter** | Converts one DC level to another | Battery systems, isolating rails |
| **Redundant (N+1) supply with diode/redundancy module** | Two supplies share the load through a redundancy module | High availability |
| **UPS / buffer module** | Battery or capacitor backup | Ride-through of brief outages, orderly shutdown |

#### 8.2 Key Specifications

| Specification | Meaning |
| --- | --- |
| **Output voltage** | Nominal 24 V DC, often adjustable (for example 22.5–28.5 V) |
| **Rated output current** | Continuous current (for example 5 A, 10 A, 20 A, 40 A) |
| **Input range** | Accepted AC (or DC) input voltage and frequency |
| **Efficiency** | Typically about 88 % to 96 % for modern DIN-rail units |
| **Power factor correction (PFC)** | Reduces harmonics and input current |
| **Inrush current** | Brief current surge at switch-on. Affects upstream breaker choice |
| **Hold-up time** | Time output remains in regulation after input loss |
| **Ripple and noise** | Residual AC on the DC output (mV peak-to-peak) |
| **Overload behavior** | Constant current, hiccup, fold-back, or shutdown |
| **Power boost / peak current** | Extra current for a short time (to trip downstream breakers) |
| **DC-OK signal** | Relay contact or transistor output reporting a healthy output |
| **Temperature derating** | Output current reduces above a stated ambient temperature |

#### 8.3 Sizing a 24 VDC Supply

$$I_{total} = \sum I_{loads}$$



$$I_{supply} \ge I_{total} \times (1 + \text{margin})$$

A margin of about 20 % to 25 % is common for growth, aging, and temperature derating.

**Example:**

| Load | Current |
| --- | --- |
| PLC CPU and backplane | 0.8 A |
| Digital input module (32 points, ~5 mA each, all on) | 0.16 A |
| Digital output module with sensors and valve coils | 3.0 A |
| Analog input module and loop power | 0.4 A |
| HMI panel | 0.7 A |
| Industrial switch | 0.3 A |
| Interposing relay coils | 0.6 A |

$$I_{total} = 0.8 + 0.16 + 3.0 + 0.4 + 0.7 + 0.3 + 0.6 = 5.96\ \text{A}$$



$$I_{supply} \ge 5.96 \times 1.25 \approx 7.45\ \text{A}$$

A 10 A supply is a typical choice. Check temperature derating at the expected cabinet temperature.

#### 8.4 Input-Side Wiring and Protection

- Feed the supply from the CPT secondary, or from line voltage if the supply has a suitable input range.
- Follow the datasheet for the recommended **upstream breaker or fuse**. Many SMPS units specify a breaker curve (for example C or D) because of inrush [Inference: recommendations vary by manufacturer].
- Use **DC-rated** devices on the output side.
- Provide a separate disconnecting means or fuse so the supply can be isolated for service.

#### 8.5 Output Distribution and Protection

A single SMPS may power many branches. A short on one branch can pull the whole bus down unless branch protection responds quickly. SMPS short-circuit current is often limited to about 1.1 to 1.5 times rated, which may not trip a standard breaker [Inference: varies by supply].

| Protection Method | Notes |
| --- | --- |
| **DC-rated miniature circuit breakers** | Simple, but may need a supply with a power-boost feature to trip fast |
| **Electronic circuit breakers / current-limiting modules** | Per-channel limits (for example 2 A, 4 A) and status signaling |
| **Fuse blocks with indicators** | Visual and electrical indication of a blown fuse |
| **Diode/redundancy modules** | Isolate two redundant supplies |
| **Power distribution blocks with branch protection** | Compact distribution |

```mermaid
flowchart TD
    CPT[CPT Secondary 120 VAC] --> F1[Secondary Fuse]
    F1 --> PSU[24 VDC SMPS]
    PSU --> DIST[DC Distribution: Electronic Breaker Module]
    DIST --> CH1[Channel 1: PLC + Racks]
    DIST --> CH2[Channel 2: Field Sensors]
    DIST --> CH3[Channel 3: Output Loads / Valves]
    DIST --> CH4[Channel 4: HMI + Network]
    PSU -. DC-OK contact .-> PLCIN[PLC Input: Supply Healthy]
```

#### 8.6 Voltage Drop on 24 VDC Wiring

At low voltage, wire resistance is a larger fraction of the supply. For a two-conductor run:

$$\Delta V = I \times R_{loop} = I \times \frac{2\rho L}{A}$$

where $\rho \approx 0.0172\ \Omega\cdot\text{mm}^2/\text{m}$ for copper, $L$ is the one-way length, and $A$ is the conductor cross-section.

**Example:** A 2 A load at a distance of 40 m using 1.0 mm² wire:

$$R_{loop} = \frac{2 \times 0.0172 \times 40}{1.0} = 1.376\ \Omega$$



$$\Delta V = 2 \times 1.376 \approx 2.75\ \text{V}$$

This is about 11.5 % of 24 V, which could cause problems for devices with tight tolerance (many accept about ±10 %, so check each datasheet). Use heavier wire (for example 2.5 mm²) or shorten the run.

---

### 9. Transformer Selection Considerations

| Consideration | Guidance |
| --- | --- |
| **Primary voltage** | Match the supply, with taps or dual-voltage jumpers as needed (for example 208/240/480/600 V) |
| **Secondary voltage** | 120 V AC is the usual choice for North American panels. 24 V AC where low voltage is required |
| **VA rating** | Based on sealed load plus inrush, with growth margin |
| **Inrush performance** | Use the manufacturer's inrush VA rating at 85 % secondary voltage |
| **Isolation and shielding** | Optional electrostatic shield between windings improves noise rejection |
| **Frequency** | Verify 50/60 Hz suitability for international machines |
| **Temperature** | Check ambient ratings in enclosed panels, and derate if needed |
| **Approvals** | UL 5085 or UL 506 for CPTs, CE and CSA as required |
| **Mounting and size** | Weight, footprint, and terminal access |
| **Fuse blocks** | Choose models with factory-mounted primary and secondary fuse blocks to save wiring time |

**Key Points**

- Isolating transformers, autotransformers, and CPTs are different products. An **autotransformer** has no galvanic isolation and is not a substitute for a CPT where isolation is required.
- A **three-phase** transformer is used when three-phase control power is needed. Single-phase CPTs are standard for control circuits.
- Do not parallel CPTs unless the manufacturer permits it. Mismatched impedance and polarity cause circulating current.

---

### 10. Alternatives to a Control Transformer

| Alternative | Description | Considerations |
| --- | --- | --- |
| **Direct line-voltage control** | Coils rated for line voltage, such as 480 V coils | Higher shock hazard. May be restricted by standards for machines |
| **Separately derived control supply** | Control voltage fed from a separate source (for example a building panel) | Must be disconnected and labeled. Hazards if the main disconnect doesn't remove all sources |
| **Capacitive or electronic dropper supplies** | Small power supplies for tiny loads | Limited power; not for coils |
| **Direct 24 VDC supply from 3-phase** | Three-phase SMPS fed from the power circuit | No separate CPT, galvanic isolation inside the supply |
| **Battery and DC systems** | Batteries and chargers | Used in switchgear, utility, and emergency systems |

Many modern machines with PLCs skip the CPT and feed a 24 VDC SMPS directly from line voltage, because the SMPS provides isolation and a wide input range. Where relays and contactors with AC coils are used, a CPT remains common [Inference: practice varies by region and industry].

---

### 11. Control Power and PLC Systems

#### 11.1 Power Domains in a PLC Panel

A PLC panel often contains several separately protected power domains.

| Domain | Typical Source | Typical Loads |
| --- | --- | --- |
| **Power circuit** | 480 V / 400 V supply | Motors, heaters, drives |
| **AC control circuit** | CPT secondary (120 V AC) | AC coils, pilot lights, solenoids, service receptacle |
| **24 VDC logic and I/O** | SMPS | PLC CPU, I/O, sensors, HMI, switches |
| **24 VDC safety circuit** | Dedicated SMPS (optional) | Safety relays and safety PLC |
| **Isolated outputs** | Separate fused supply | Output groups with mixed voltages |

#### 11.2 Supply Monitoring

Monitor critical supplies with the PLC.

| Signal | Source |
| --- | --- |
| Control transformer secondary healthy | Voltage monitoring relay or secondary-side relay contact |
| Secondary fuse blown | Fuse holder indicator contact |
| 24 VDC OK | DC-OK relay or transistor output from the SMPS |
| Branch breaker status | Electronic breaker signaling contact or fieldbus |
| Phase-loss / undervoltage (primary) | Phase monitoring relay |

#### 11.3 Structured Text: Control Power Supervision

```iecst
(* Control power supervision with debounced alarms, first-out latch, and permissive *)
VAR
    CPT_Sec_OK       : BOOL;   (* TRUE = 120 VAC secondary present (monitor relay contact)  *)
    PSU_DC_OK        : BOOL;   (* TRUE = 24 VDC supply healthy (DC-OK contact)              *)
    Branch_OK_1      : BOOL;   (* TRUE = electronic breaker channel 1 healthy               *)
    Branch_OK_2      : BOOL;   (* TRUE = electronic breaker channel 2 healthy               *)
    Alarm_Reset_PB   : BOOL;

    CPT_Fail_TON     : TON;
    PSU_Fail_TON     : TON;
    Br1_Fail_TON     : TON;
    Br2_Fail_TON     : TON;
    Reset_Trig       : R_TRIG;

    CPT_Alarm        : BOOL;
    PSU_Alarm        : BOOL;
    Br1_Alarm        : BOOL;
    Br2_Alarm        : BOOL;
    Power_Fault      : BOOL;   (* Latched summary *)
    Power_Healthy    : BOOL;   (* Permissive for machine start *)
    PL_Power_Fault   : BOOL;
END_VAR

Reset_Trig(CLK := Alarm_Reset_PB);

(* Debounce each status signal *)
CPT_Fail_TON(IN := NOT CPT_Sec_OK,  PT := T#300ms);
PSU_Fail_TON(IN := NOT PSU_DC_OK,   PT := T#200ms);
Br1_Fail_TON(IN := NOT Branch_OK_1, PT := T#300ms);
Br2_Fail_TON(IN := NOT Branch_OK_2, PT := T#300ms);

CPT_Alarm := CPT_Fail_TON.Q;
PSU_Alarm := PSU_Fail_TON.Q;
Br1_Alarm := Br1_Fail_TON.Q;
Br2_Alarm := Br2_Fail_TON.Q;

(* Latch until the operator resets AND all supplies are healthy *)
IF CPT_Alarm OR PSU_Alarm OR Br1_Alarm OR Br2_Alarm THEN
    Power_Fault := TRUE;
ELSIF Reset_Trig.Q AND CPT_Sec_OK AND PSU_DC_OK AND Branch_OK_1 AND Branch_OK_2 THEN
    Power_Fault := FALSE;
END_IF;

(* Permissive for machine start-up *)
Power_Healthy := NOT Power_Fault;

PL_Power_Fault := Power_Fault;
```

[Inference] If the 24 VDC supply or the CPT fails completely, the PLC may lose power before it can evaluate these signals. Supervision of the supply is most valuable when the PLC is backed by a UPS or buffer module, or when the loss of a branch (not the whole supply) is the event being detected. Timer and evaluation behavior may vary between IEC 61131-3 runtimes.

#### 11.4 Ladder Logic: Control Power Permissive

```text
| CPT_Sec_OK   PSU_DC_OK   Branch_OK_1   Branch_OK_2        Power_Healthy |
|----] [-------] [----------] [-----------] [------------------( )-------|
|                                                                         |
| Power_Healthy   Stop_PB   Start_PB                         Machine_Run  |
|----] [-----------] [-------] [--------------------------------( )------|
```

#### 11.5 Ride-Through and Power-Loss Behavior

- **Brownout and dips:** coils may drop out when secondary voltage falls below the drop-out threshold. The seal-in (three-wire) circuit then prevents an automatic restart.
- **Hold-up time:** SMPS hold-up time (often about 20 ms or more) lets the PLC ride through very short outages [Inference: varies by supply and load].
- **UPS or buffer modules:** give seconds to minutes for orderly shutdown and data saving.
- **Retentive memory:** the PLC retains data across power loss through battery or non-volatile memory. Program restart behavior must be designed deliberately (do not auto-restart hazardous motion without a safe start sequence).

---

### 12. Installation Practices

- Mount the CPT with adequate **ventilation clearance** and away from heat-sensitive components. Transformers produce heat and may hum.
- Keep **primary** (high-voltage) and **secondary** (low-voltage) wiring physically separated, with finger-safe barriers where required.
- Install fuses and fuse blocks per the nameplate, and keep **spare fuses** of the same class and rating.
- Tighten terminals to the manufacturer's torque specification, because loose connections on CPT terminals cause heating and voltage drop.
- Label primary voltage, secondary voltage, VA rating, and fuse ratings clearly on or near the transformer.
- Bond the grounded secondary conductor (X2) to the panel ground at **a single point**.
- Mount SMPS units with the clearances in the datasheet. Respect orientation and derating at high ambient temperature.
- Separate **24 VDC** wiring from AC power wiring in ducts where possible, and use twisted or shielded pairs for sensitive signals.
- Use **color coding** consistently: for example red for AC control, blue for DC control, and white or white-blue for grounded conductors per NFPA 79 and IEC 60204-1 (verify the current edition).

---

### 13. Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| No control voltage at all | Primary fuse blown, disconnect open, open winding, wrong primary jumpering | Check supply and primary fuses, verify H-terminal jumpers with a meter |
| Secondary voltage low at no load | Wrong primary connection (for example set for 240 V on a 480 V supply is high, reverse is low), loose primary terminal | Verify the tap or jumper arrangement and the input voltage |
| Secondary voltage drops sharply when a contactor pulls in | CPT undersized for inrush, long or thin secondary wiring, loose connection | Check inrush against the manufacturer's table, measure voltage during pull-in, retorque terminals |
| Contactors chatter | Voltage sag during inrush, low supply voltage, defective coil | Measure voltage under load and compare to the coil's pull-in limit |
| Secondary fuse blows | Short circuit, ground fault, overloaded secondary, wrong fuse size | Isolate branches and test insulation, recompute the load |
| Primary fuses blow at energization | Magnetizing inrush too high for the fuse type, shorted winding | Use time-delay fuses, check winding resistance and insulation |
| Transformer overheats | Overload, high ambient, blocked ventilation, overvoltage | Measure load, verify clearances and input voltage |
| Excessive hum or buzzing | Loose laminations or mounting, overvoltage, DC component | Check mounting hardware and the applied voltage |
| 24 VDC supply output low | Overload, derating from heat, input undervoltage, current-limit mode | Measure load current, check ambient temperature and input voltage |
| 24 VDC supply keeps shutting down (hiccup) | Short or overload on the DC bus | Disconnect branches and reconnect one at a time |
| Ground-fault indication on ungrounded DC | Insulation damage or moisture on a field device or cable | Use the monitor's location function or isolate branches |
| Pilot lights glow dimly with the circuit off | Leakage or capacitive coupling on 120 V AC control | Add a bleed resistor or use a relay output |

**Key Points**

- Always **lock out and verify zero energy** before working inside the panel. The secondary side can still back-feed the primary if another source is connected.
- Measure secondary voltage **under load** (during a contactor pull-in) to detect inrush sag. A reading at no load can look fine.
- Never replace a blown fuse with a larger size to stop recurring blows. Find the cause.

---

### 14. Standards Overview

| Standard | Scope |
| --- | --- |
| **UL 5085-1 / -2 / -3** | Low-voltage transformers, including control transformers |
| **UL 506** | Specialty transformers |
| **IEC 61558** | Safety of transformers, reactors, and power supply units |
| **IEC 60204-1** | Electrical equipment of machines, including control circuit voltages and protection |
| **NFPA 79** | Electrical standard for industrial machinery (North America) |
| **NEC / NFPA 70 (Articles 430, 450, 725)** | Motor control circuits, transformers, Class 1/2/3 remote-control circuits |
| **UL 508A** | Industrial control panels |
| **UL 1310 / UL 1585 / UL 61010** | Class 2 power units and related low-voltage power supplies (applicability depends on the product) |
| **IEC 61131-2** | PLC equipment requirements, including power supply tolerances |
| **EN 61000 series** | Electromagnetic compatibility (EMC) |

Confirm current editions and local adoption before applying a standard to a design.

---

**Conclusion**

Control power is the foundation on which relay logic, PLC logic, and operator devices run. A control power transformer isolates and reduces line voltage to a safe control level, while a 24 VDC SMPS provides regulated power for electronics. Correct design depends on sizing for both sealed and inrush loads, protecting primary and secondary circuits with properly rated fuses or breakers, grounding the circuit in a way that prevents unintended operation, and distributing DC power with branch-level protection. Supervising the transformer secondary and the DC supply from the PLC gives early warning of faults, while the protective and isolating functions remain hardwired. Disciplined installation, labeling, and testing keep the control power system reliable and safe to maintain.

---

**Related Topics**

- Circuit breakers, fuses, and disconnects
- 24 VDC power supply redundancy and UPS buffer modules
- Electronic circuit breakers and DC power distribution
- Grounding, bonding, and ground-fault monitoring
- Electromagnetic compatibility (EMC) and surge protection
- Motor starters and overload relays
- Phase monitoring and voltage monitoring relays
- Short-circuit current calculation and SCCR for control panels
- Control panel design, wiring color codes, and labeling (NFPA 79, IEC 60204-1)
- Safety circuits, safety relays, and safety power supplies