## Circuit Breakers, Fuses, and Disconnects


**Circuit breakers**, **fuses**, and **disconnects** are the protective and isolating devices at the head of every control circuit and motor branch circuit. A **fuse** is a sacrificial overcurrent protective device (OCPD) whose element melts and permanently opens the circuit when current exceeds a defined current-versus-time limit. A **circuit breaker** is a resettable OCPD that detects overcurrent through thermal, magnetic, or electronic means and opens its contacts mechanically. A **disconnect** (disconnecting means) is a manually operated switch that isolates equipment from its supply so it can be serviced safely. In PLC-based systems these devices protect the PLC power supply, I/O circuits, control transformers, and field loads, and they provide the lockable isolation points required for safe maintenance.

---

### 1. Roles of Protective and Isolating Devices

| Function | Device | Description |
| --- | --- | --- |
| **Short-circuit protection** | Fuse, circuit breaker | Clears very large fault currents within milliseconds |
| **Overload protection** | Thermal-magnetic breaker (thermal element), overload relay, time-delay fuse | Handles sustained currents slightly above rated |
| **Ground-fault protection** | GFCI, ground-fault relay, residual-current device (RCD) | Detects leakage current to earth |
| **Isolation (disconnection)** | Disconnect switch, isolator, breaker with isolation capability | Provides a visible or verified open point for safe work |
| **Switching under load** | Load-break switch, breaker, contactor | Opens normal load current safely |

```mermaid
flowchart LR
    SRC[Utility / Source] --> MAIN[Main Disconnect + Main OCPD]
    MAIN --> FEED[Feeder Breaker or Fuses]
    FEED --> DIS[Machine Disconnect]
    DIS --> BR[Branch Protection: Fuses / Breakers]
    BR --> MTR[Motor Starter Branch]
    BR --> CTX[Control Transformer]
    CTX --> SEC[Secondary Fuse]
    SEC --> CTRL[Control Circuit / PLC 24 VDC Supply]
```

**Key Points**

- **Isolation** and **protection** are different duties. A switch isolates but does not protect. A fuse protects but does not provide a reliable isolation point on its own.
- Protection is layered: main, feeder, branch, and equipment level devices must be coordinated so the device closest to a fault clears it first.
- Every device has a voltage rating, a continuous-current rating, and an **interrupting rating** that must each meet or exceed the circuit's conditions.

---

### 2. Fault Current Fundamentals

#### 2.1 Overload vs Short Circuit

| Condition | Typical Magnitude | Duration | Cause |
| --- | --- | --- | --- |
| **Overload** | About 1.1 to 6 times rated current | Seconds to hours | Mechanical overload, locked rotor, undersized equipment |
| **Short circuit** | Tens to thousands of times rated current | Under a few cycles | Conductor-to-conductor fault, insulation failure |
| **Ground fault** | Varies widely | Varies | Conductor-to-ground contact |

#### 2.2 Available Fault Current

The **available fault current** is the maximum current the source could deliver into a bolted fault at a given point. For a transformer-fed system, a simplified (infinite-bus) estimate of the transformer secondary fault current is:

$$I_{sc} = \frac{S}{\sqrt{3} \cdot V_{LL} \cdot Z_{pu}}$$

where $S$ is the transformer kVA rating, $V_{LL}$ is the secondary line-to-line voltage, and $Z_{pu}$ is the transformer per-unit impedance.

**Example:** A 500 kVA, 480 V three-phase transformer with 5 % impedance ($Z_{pu} = 0.05$):

$$I_{sc} = \frac{500{,}000}{1.732 \times 480 \times 0.05} \approx 12{,}030\ \text{A}$$

[Inference] This ignores source impedance and conductor impedance, so the value is conservative (high). Real values at downstream panels are lower. Use a formal short-circuit study for design.

#### 2.3 Interrupting Rating

The **interrupting rating** (AIC, ampere interrupting capacity, or $I_{cu}/I_{cs}$ in IEC terms) is the maximum fault current a device can safely interrupt at a stated voltage.

$$\text{Interrupting rating} \ge I_{sc,\text{available at device}}$$

**Key Points**

- A device applied above its interrupting rating can rupture, explode, or fail to clear the fault. This is a safety-critical selection rule.
- Interrupting rating is a separate parameter from continuous current rating. A 20 A breaker may have a 10 kA or a 65 kA interrupting rating depending on the model.
- Current-limiting fuses typically carry very high interrupting ratings (often 100 kA to 200 kA, class-dependent).

---

### 3. Fuses

#### 3.1 Construction and Operation

A fuse contains a calibrated **fusible element** (a metal link or strip) inside a body, often surrounded by **quartz sand filler** that absorbs arc energy. When current exceeds the design limit, the element heats, melts, and vaporizes. An arc forms across the gap and is quenched by the filler.

The melting behavior depends on the energy delivered to the element, expressed by the **$I^2t$ (let-through energy)**:

$$I^2t = \int_{0}^{t} i^2\, dt$$

Fuse manufacturers publish **melting $I^2t$** and **clearing $I^2t$** values. Clearing $I^2t$ is the total energy let through during the complete interruption, including the arcing phase.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Cartridge Fuse Construction (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Cartridge Fuse Construction (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="120" y="90" width="460" height="110" />
<rect x="80" y="110" width="40" height="70" />
<rect x="580" y="110" width="40" height="70" />
<line x1="120" y1="145" x2="200" y2="145" />
<path d="M200 145 l20 -25 l20 50 l20 -50 l20 50 l20 -50 l20 50 l20 -50 l20 50 l20 -25" />
<line x1="420" y1="145" x2="580" y2="145" />
<line x1="120" y1="100" x2="580" y2="100" stroke-dasharray="3 5" />
<line x1="120" y1="190" x2="580" y2="190" stroke-dasharray="3 5" />
</g>
<g fill="currentColor">
<text x="70" y="205">End cap / terminal</text>
<text x="560" y="225">End cap / terminal</text>
<text x="230" y="112">Fusible element (reduced sections)</text>
<text x="250" y="250">Quartz sand filler (arc quenching, shown dashed)</text>
<text x="230" y="75">Insulating body (ceramic, glass-melamine, or fiber)</text>
</g>
</svg>

#### 3.2 Fuse Characteristics

| Characteristic | Meaning |
| --- | --- |
| **Current rating ($I_n$)** | Continuous current the fuse carries without opening |
| **Voltage rating** | Maximum circuit voltage at which the fuse can safely clear a fault |
| **Interrupting rating** | Maximum fault current the fuse can safely clear |
| **Speed (response class)** | Fast-acting, time-delay, or dual-element |
| **Current limiting** | Whether the fuse restricts peak let-through current below the prospective peak |
| **Time-current curve (TCC)** | Plots time to open versus current multiple, usually on log-log axes |

#### 3.3 Fuse Types by Speed

| Type | Behavior | Typical Use |
| --- | --- | --- |
| **Fast-acting (quick-blow)** | Opens quickly on small overcurrents. Little tolerance for inrush | Semiconductors, electronics, instrument circuits |
| **Time-delay (slow-blow)** | Tolerates brief inrush, opens on sustained overload | Motors, transformers, solenoids |
| **Dual-element** | Combines a time-delay overload element and a fast short-circuit element | Motor branch circuits |
| **Ultra-fast / semiconductor fuses** | Very low $I^2t$ | Protecting drives, soft starters, rectifiers |

#### 3.4 Common Fuse Classes and Standards

| Class / Standard | Notes |
| --- | --- |
| **UL Class RK1, RK5** | Standard North American cartridge fuses. RK1 is more current-limiting than RK5 |
| **UL Class J** | Compact, high interrupting rating (200 kA), current-limiting |
| **UL Class CC** | Small (10 × 38 mm), 600 V, widely used for control circuits and control transformers |
| **UL Class L, T** | Large amperage (L); fast-acting, compact (T) |
| **IEC gG / gL** | General-purpose full-range protection (cables and general loads) |
| **IEC aM** | Partial-range (motor-circuit) fuse, short-circuit protection only, requires a separate overload device |
| **IEC aR / gR** | Semiconductor protection |
| **NH (Europe), BS 88** | Common European and British blade/cartridge families |
| **Glass / ceramic (5 × 20 mm, 6.3 × 32 mm)** | Small fuses for electronic equipment and PLC power supply inputs |
| **Automotive blade fuses** | Low-voltage DC systems |

Verify class dimensions, ratings, and listings in the current UL 248 or IEC 60269 series documentation and the manufacturer's data.

#### 3.5 Fuse Selection Example for Motor Branch Protection

**Example:** A 3-phase motor with FLA of 14 A, protected by dual-element time-delay fuses sized under the NEC (NFPA 70 Article 430, Table 430.52), where the typical maximum is 175 % of FLA for dual-element fuses:

$$I_{fuse,max} = 1.75 \times 14 = 24.5\ \text{A}$$

The next standard size at or below that limit applies (25 A is the next standard size above 24.5 A, and the code allows rounding up to the next standard size in this rule, subject to the exceptions and the current code edition). Confirm with the current code and the manufacturer's coordination tables.

#### 3.6 Fuse Advantages and Disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Very high interrupting ratings | Single-use. Must be replaced after operation |
| Excellent current limiting, reducing arc-flash energy and equipment stress | Replacement with the wrong class or rating creates hazards |
| Consistent, tamper-resistant operation | Single-pole opening can cause single-phasing of three-phase loads |
| Simple and low cost | Needs spare stock and handling care |

**Key Points**

- **Never replace a fuse with a larger rating or a different class** to stop nuisance blowing. Find and fix the cause.
- A single blown fuse in a three-phase circuit can leave a motor running on two phases (single-phasing). Use phase-loss protection.
- Use a **fuse holder or disconnect rated for the fuse class**. Rejection features on Class R, J, and CC holders prevent installing incompatible fuses.

---

### 4. Circuit Breakers

#### 4.1 Operating Principle

A circuit breaker senses overcurrent and releases a spring-loaded mechanism that opens the contacts. Opening under fault produces an arc, which is drawn into an **arc chute** where it is split and extinguished.

| Trip Mechanism | Principle | Response |
| --- | --- | --- |
| **Thermal** | A bimetal strip heats and bends under sustained current | Inverse-time (slower at low overcurrent, faster at high) |
| **Magnetic** | A solenoid coil pulls an armature when current exceeds a pickup | Instantaneous (within a fraction of a cycle) |
| **Thermal-magnetic** | Combines both | Overload by thermal, short circuit by magnetic |
| **Electronic trip unit** | Current transformers feed a microprocessor that applies long-time, short-time, instantaneous, and ground-fault (LSIG) functions | Adjustable, precise, may offer metering and communications |
| **Hydraulic-magnetic** | A piston in a fluid-filled tube moves when current flows | Less temperature sensitive. Used in some control and marine applications |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Thermal-Magnetic Circuit Breaker Mechanism (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Thermal-Magnetic Circuit Breaker Mechanism (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<rect x="100" y="50" width="500" height="250" />
<line x1="100" y1="260" x2="160" y2="260" />
<rect x="160" y="245" width="40" height="30" />
<line x1="200" y1="260" x2="260" y2="260" />
<path d="M260 260 Q300 235 340 255" stroke-width="4" />
<line x1="340" y1="255" x2="400" y2="255" />
<path d="M400 255 l8 -12 l16 24 l16 -24 l16 24 l8 -12" />
<line x1="464" y1="255" x2="520" y2="255" />
<line x1="520" y1="255" x2="520" y2="200" />
<line x1="520" y1="200" x2="440" y2="170" />
<line x1="440" y1="170" x2="360" y2="150" />
<circle cx="360" cy="150" r="6" />
<line x1="360" y1="150" x2="360" y2="100" />
<line x1="345" y1="100" x2="375" y2="100" stroke-width="4" />
<line x1="440" y1="170" x2="440" y2="215" stroke-dasharray="4 4" />
<line x1="520" y1="255" x2="600" y2="255" />
</g>
<g fill="currentColor">
<text x="105" y="285">Line terminal</text>
<text x="255" y="285">Bimetal (thermal trip)</text>
<text x="400" y="285">Magnetic coil (instant trip)</text>
<text x="450" y="195">Latch / trip bar</text>
<text x="380" y="95">Handle (ON / OFF / TRIPPED)</text>
<text x="500" y="320">Load terminal</text>
</g>
</svg>

#### 4.2 Time-Current Curve Regions

A breaker TCC has three characteristic regions:

| Region | Behavior |
| --- | --- |
| **Thermal (overload) region** | Inverse-time curve. Tripping may take seconds to many minutes |
| **Magnetic (instantaneous) pickup** | Vertical boundary. Above this current the breaker trips with no intentional delay |
| **Clearing band** | The tolerance band between minimum and maximum trip times, which must be respected in coordination studies |

#### 4.3 Breaker Trip Curves (IEC 60898 / 60947-2)

| Curve | Instantaneous Trip Range | Typical Application |
| --- | --- | --- |
| **B** | 3 to 5 × $I_n$ | Resistive loads, long cable runs, residential |
| **C** | 5 to 10 × $I_n$ | General commercial and industrial loads, moderate inrush |
| **D** | 10 to 20 × $I_n$ | Transformers, solenoids, loads with high inrush |
| **K** | 8 to 14 × $I_n$ | Inductive loads, motors (IEC 60947-2) |
| **Z** | 2 to 3 × $I_n$ | Sensitive electronic and semiconductor loads |

Ranges are standard-defined nominal values. Always check the manufacturer's published curve.

#### 4.4 Breaker Types

| Type | Typical Current Range | Description |
| --- | --- | --- |
| **Miniature circuit breaker (MCB)** | About 0.5 A to 125 A | DIN-rail breaker for control panels and branch circuits |
| **Supplementary protector (UL 1077)** | Small, low rating | Protects equipment internals only. **Not** suitable as branch-circuit protection |
| **Molded-case circuit breaker (MCCB)** | About 15 A to 2500 A | Fixed or adjustable trip, in a molded housing |
| **Insulated-case circuit breaker (ICCB)** | Higher range | Stored-energy, adjustable |
| **Power / air circuit breaker (ACB)** | Up to 6300 A or more | Draw-out design for main switchgear, electronic trip |
| **Motor circuit protector (MCP)** | Matched to motor FLA | Magnetic-only trip breaker. Requires a separate overload relay |
| **Manual motor starter / motor protection circuit breaker (MPCB)** | About 0.1 A to 100 A | Adjustable thermal and fixed magnetic trip, switches and protects a motor |
| **Ground-fault circuit interrupter (GFCI) / RCD** | Small branch ratings | Trips on leakage current to earth |
| **Arc-fault circuit interrupter (AFCI)** | Small branch ratings | Detects arcing signatures |
| **DC breaker** | Voltage-specific | Rated for DC arc interruption (arcs do not self-extinguish at a zero crossing) |

**Key Points**

- A **supplementary protector** is not a branch-circuit breaker. It may only be used behind upstream branch protection, for example to protect a 24 VDC power supply output or an individual control circuit.
- **DC applications** require breakers specifically rated for DC at the circuit voltage. An AC-only breaker may not safely interrupt DC.
- A **motor circuit protector (MCP)** gives short-circuit protection only and must be paired with an overload relay.

#### 4.5 Breaker Ratings

| Rating | Meaning |
| --- | --- |
| **Rated current ($I_n$)** | Continuous current the breaker carries |
| **Rated voltage ($U_e$)** | Maximum operating voltage |
| **Interrupting rating ($I_{cu}$ / $I_{cs}$ / AIC)** | $I_{cu}$ is ultimate breaking capacity. $I_{cs}$ is service breaking capacity (the breaker remains usable after clearing) |
| **Series rating (UL)** | Tested combination of an upstream and a downstream device allowing a lower-rated downstream breaker |
| **Short-time withstand ($I_{cw}$)** | Current the breaker withstands for a stated time without tripping (for selectivity) |
| **Utilization category (IEC 60947-2)** | **A** (no short-time withstand) or **B** (with intentional delay for selectivity) |
| **Trip unit settings** | Long-time pickup, short-time pickup and delay, instantaneous pickup, ground-fault pickup |

#### 4.6 Breaker Advantages and Disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Resettable. No replacement parts after a trip | Lower current limiting than the best fuses at high fault levels |
| Simultaneously opens all poles (no single-phasing) | Mechanical wear, requires periodic testing and exercising |
| Adjustable and communicating trip units available | Higher cost than fuses at equal ratings |
| Can double as an on/off switch | Interrupting rating limited by model |

---

### 5. Disconnects and Isolating Devices

#### 5.1 Purpose of a Disconnect

A **disconnect** (disconnecting means) de-energizes equipment from its supply so maintenance can be carried out safely. Requirements typically include:

- Being **lockable** in the OFF position (for lockout/tagout).
- Clear **ON/OFF indication** that reflects the true contact position.
- Appropriate **interrupting capability** for the load it must open (some switches are only isolators and must not be opened under load).
- Being **within sight of the equipment** or lockable, as the applicable code requires.

#### 5.2 Types of Disconnecting Devices

| Device | Description | Load-Break? |
| --- | --- | --- |
| **Safety (disconnect) switch (fusible)** | Enclosed knife-blade switch with fuse holders | Yes, within its horsepower and amp rating |
| **Non-fusible disconnect** | Switch only, protection supplied elsewhere | Yes, within rating |
| **Load-break switch (LBS)** | Switch rated to interrupt normal load current | Yes |
| **Isolator / disconnector** | Opens a circuit with no load. Provides a visible gap | **No** (interlocked so it opens only when unloaded, or rated for negligible current) |
| **Switch-disconnector (IEC)** | Load-break switch that also meets isolation requirements | Yes |
| **Fuse-switch disconnector** | Switch-disconnector with integral fuses | Yes |
| **Door-interlocked rotary handle** | Panel-mounted handle on a switch, prevents door opening while ON (defeatable by authorized personnel) | Per the switch behind it |
| **Molded-case switch** | Breaker-type mechanism with no trip unit | Yes, within rating |
| **Circuit breaker used as a disconnect** | Many breakers are listed as disconnecting means | Yes |
| **Plug and receptacle** | Plug-in disconnect for small equipment | Per rating |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" width="700" height="280" font-family="Arial, sans-serif" font-size="12">
<title>Fusible Disconnect Switch Symbol Layout (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Fusible Disconnect Switch Symbol Layout (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="150" y1="50" x2="150" y2="100" />
<line x1="300" y1="50" x2="300" y2="100" />
<line x1="450" y1="50" x2="450" y2="100" />
<line x1="150" y1="100" x2="136" y2="150" />
<line x1="300" y1="100" x2="286" y2="150" />
<line x1="450" y1="100" x2="436" y2="150" />
<line x1="110" y1="125" x2="470" y2="125" stroke-dasharray="6 4" />
<line x1="150" y1="165" x2="150" y2="185" />
<line x1="300" y1="165" x2="300" y2="185" />
<line x1="450" y1="165" x2="450" y2="185" />
<rect x="135" y="185" width="30" height="40" />
<rect x="285" y="185" width="30" height="40" />
<rect x="435" y="185" width="30" height="40" />
<line x1="150" y1="225" x2="150" y2="250" />
<line x1="300" y1="225" x2="300" y2="250" />
<line x1="450" y1="225" x2="450" y2="250" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="150" y="42">L1</text>
<text x="300" y="42">L2</text>
<text x="450" y="42">L3</text>
<text x="150" y="268">T1</text>
<text x="300" y="268">T2</text>
<text x="450" y="268">T3</text>
<text x="570" y="130">Switch blades</text>
<text x="570" y="146">(ganged, dashed link)</text>
<text x="570" y="215">Fuses F1, F2, F3</text>
</g>
</svg>

#### 5.3 Disconnect Sizing for Motor Circuits

Under common North American practice, a motor disconnect must have a horsepower rating at least equal to the motor's rating and an ampere rating of at least 115 % of the motor's full-load current (NEC Article 430). Verify against the current code edition and local amendments.

**Example:** A motor FLA of 22 A:

$$I_{disc,min} = 1.15 \times 22 = 25.3\ \text{A}$$

Select a disconnect rated for at least 25.3 A and the motor's horsepower, in the next standard size (for example 30 A).

#### 5.4 Disconnect Requirements for Machine Panels (IEC 60204-1 / NFPA 79)

| Requirement | Summary |
| --- | --- |
| **Supply disconnecting device** | Each machine supply must have a disconnecting device (switch-disconnector, breaker, or plug) |
| **Lockable in OFF** | Mandatory for maintenance safety |
| **Clear ON/OFF markings** | "I" for on, "O" for off |
| **Handle color** | Red handle on yellow background when the disconnect is also used as an emergency switching-off device |
| **Interlock with enclosure door** | Prevents opening the door while energized (with a defeat means for authorized personnel) |
| **Interrupts all live conductors** | Including neutral where required |
| **Short-circuit rating** | Equipment short-circuit current rating (SCCR) marked on the panel (NFPA 79 / UL 508A) |

[Inference] Exact requirements vary by standard edition and jurisdiction. Verify with the applicable code before design.

**Key Points**

- Opening the main disconnect does **not** always de-energize the whole panel. Externally supplied circuits (for example 120 VAC from a separate source) and stored energy (capacitors, springs, pneumatics) remain hazardous. Verify absence of voltage with a tester before work.
- **Line-side terminals** of a disconnect remain live when the switch is OFF.

---

### 6. Control Circuit Protection

#### 6.1 Control Transformer and Secondary Protection

A **control power transformer (CPT)** steps line voltage (for example 480 V) down to a safe control voltage (for example 120 V or 24 V). Primary and secondary sides each need appropriate OCPD.

| Side | Typical Protection | Note |
| --- | --- | --- |
| **Primary** | Fuses (often Class CC or time-delay) sized for transformer inrush, or an MCCB / MCB with suitable curve | Inrush may reach many times rated current for a few cycles |
| **Secondary** | Single fuse or breaker, often sized at 100 % to 125 % of rated secondary current, according to the applicable rule | The secondary is usually protected in the ungrounded conductor |

Secondary rated current:

$$I_{sec} = \frac{S_{VA}}{V_{sec}}$$

**Example:** A 250 VA control transformer with a 120 V secondary:

$$I_{sec} = \frac{250}{120} \approx 2.08\ \text{A}$$

A 2.5 A time-delay fuse (the next standard size above) is commonly used on the secondary [Inference: the exact permitted maximum depends on the code article applied, such as NEC 450.3 or 725, and the transformer rating, so confirm in the current edition].

#### 6.2 24 VDC Power Supply and I/O Circuit Protection

| Point | Protection Approach |
| --- | --- |
| **AC input to the 24 VDC supply** | Fuse or MCB sized per the supply datasheet. Some supplies are limited to specific breaker curves (C or D) because of inrush |
| **DC output of the supply** | Electronic current limiting, DC-rated MCBs, or **electronic circuit breakers / current-limiting modules** per channel |
| **PLC output groups** | Fuse per output group or per point (many modules include on-board fuses or electronic protection) |
| **Field sensor power** | Individual fuses (for example 1 A to 2 A) or electronic channel protection |
| **Analog loops (4-20 mA)** | Small glass or fast-acting fuses to protect the loop |

**Key Points**

- A switched-mode 24 VDC supply has limited short-circuit current, often only 1.1 to 1.5 times rated. A standard breaker may not trip fast enough on a distant fault. **Electronic circuit breakers** and **selective DC distribution modules** address this [Inference: the multiple varies by supply].
- Use **DC-rated** protective devices on 24 VDC circuits.
- Check the PLC power supply datasheet for inrush and for the recommended upstream OCPD type.

---

### 7. Selectivity (Coordination) and Back-Up Protection

#### 7.1 Selective Coordination

**Selective coordination** means only the OCPD immediately upstream of a fault opens, leaving the rest of the system energized. Selectivity is evaluated by overlaying device TCCs:

```mermaid
flowchart TD
    F[Fault at load] --> D1{Branch breaker trips first?}
    D1 -- Yes --> OK[Selective: only the branch is lost]
    D1 -- No --> D2[Feeder breaker trips too]
    D2 --> BAD[Loss of selectivity: wider outage]
```

| Selectivity Type | Description |
| --- | --- |
| **Current-based (amperage discrimination)** | Upstream device has a much higher instantaneous setting |
| **Time-based** | Upstream device delays tripping slightly (short-time delay) |
| **Energy-based** | Current-limiting fuses or breakers compare let-through $I^2t$ values |
| **Zone-selective interlocking (ZSI)** | Breakers communicate so the device nearest the fault trips quickly and upstream devices wait |

**Rule of thumb for fuse-to-fuse selectivity:** a minimum amp-rating ratio between upstream and downstream fuses of the same family (commonly 2:1 for modern current-limiting fuses). Use the manufacturer's published ratio table [Inference: ratios vary by fuse class and brand].

#### 7.2 Back-Up (Cascade) Protection

An upstream current-limiting device can help a downstream device with a lower interrupting rating to clear a fault safely. The combination must be **tested and listed** together. Back-up protection trades selectivity for lower cost and is generally restricted in critical systems.

---

### 8. Arc Flash and Safety Considerations

- **Arc flash** is a release of thermal and pressure energy from an electrical arc. Incident energy depends on fault current and the **clearing time** of the upstream OCPD.
- Current-limiting fuses and breakers with instantaneous or **maintenance-mode (ERMS)** settings reduce clearing time and incident energy.
- Panels should carry an **arc flash label** with the incident energy, boundary, and required PPE (NFPA 70E, IEEE 1584).
- Never open or work on a disconnect or panel with the supply energized unless an energized-work permit and risk assessment authorize it.

#### 8.1 Lockout/Tagout (LOTO) Sequence

```mermaid
flowchart TD
    A[Notify affected personnel] --> B[Shut down equipment normally]
    B --> C[Open the disconnect to OFF]
    C --> D[Apply personal lock and tag]
    D --> E[Release or block stored energy]
    E --> F[Verify absence of voltage with a rated tester]
    F --> G[Test the tester on a known source before and after]
    G --> H[Begin work]
```

**Key Points**

- Each worker applies **their own lock**. Never remove another person's lock.
- Always **test before touch**. Verify zero voltage on the specific conductors with a properly rated meter.
- Account for backfeed, capacitor discharge, UPS, and external power sources.

---

### 9. PLC Integration and Monitoring

Protective devices are primarily hardwired. The PLC monitors their status for diagnostics and alarms but does not replace their function.

#### 9.1 Typical Monitoring Points

| Signal | Source | Input Type |
| --- | --- | --- |
| Breaker trip/status (aux contact) | Breaker auxiliary or alarm contact | Discrete |
| Disconnect position | Auxiliary contact on the disconnect | Discrete |
| Fuse blown indicator | Fuse holder with micro-switch or LED indicator contact | Discrete |
| 24 VDC supply OK | DC-OK relay contact on the power supply | Discrete |
| Electronic breaker channel status | Signaling output or network data | Discrete or fieldbus |
| Branch current | Electronic breaker or current transformer | Analog or fieldbus |

#### 9.2 Wiring Convention

Wire monitoring contacts so a **healthy condition produces a TRUE input** (closed contact) whenever possible. A broken wire then reads as a fault. This follows the fail-safe principle used for stop and overload circuits.

#### 9.3 Structured Text: Protection Status Supervision

```iecst
(* Protective device supervision with debounced alarms and latched first-out *)
VAR
    Main_Disc_On      : BOOL;   (* TRUE = disconnect closed (aux contact)       *)
    Breaker_OK        : BOOL;   (* TRUE = breaker closed and not tripped         *)
    PSU_DC_OK         : BOOL;   (* TRUE = 24 VDC supply OK relay contact closed  *)
    Fuse_OK           : BOOL;   (* TRUE = fuse intact (indicator contact closed) *)
    Alarm_Reset_PB    : BOOL;

    Breaker_Trip_TON  : TON;
    PSU_Fail_TON      : TON;
    Fuse_Fail_TON     : TON;

    Breaker_Alarm     : BOOL;
    PSU_Alarm         : BOOL;
    Fuse_Alarm        : BOOL;
    Any_Alarm_Latched : BOOL;
    Reset_Trig        : R_TRIG;

    PL_Protection_Fault : BOOL;
END_VAR

Reset_Trig(CLK := Alarm_Reset_PB);

(* Debounce each status to avoid nuisance alarms from contact chatter *)
Breaker_Trip_TON(IN := Main_Disc_On AND NOT Breaker_OK, PT := T#500ms);
PSU_Fail_TON(IN := NOT PSU_DC_OK, PT := T#200ms);
Fuse_Fail_TON(IN := NOT Fuse_OK, PT := T#500ms);

Breaker_Alarm := Breaker_Trip_TON.Q;
PSU_Alarm     := PSU_Fail_TON.Q;
Fuse_Alarm    := Fuse_Fail_TON.Q;

(* Latch until the operator resets and all conditions are healthy *)
IF Breaker_Alarm OR PSU_Alarm OR Fuse_Alarm THEN
    Any_Alarm_Latched := TRUE;
ELSIF Reset_Trig.Q AND Breaker_OK AND PSU_DC_OK AND Fuse_OK THEN
    Any_Alarm_Latched := FALSE;
END_IF;

PL_Protection_Fault := Any_Alarm_Latched;
```

[Inference] If the 24 VDC supply fails, the PLC itself may lose power before it can act on `PSU_DC_OK`. Supervision of the supply is most useful when the PLC is backed by a UPS or battery-backed supply, or when the signal is wired to a separate monitor. Exact scan and timer behavior varies between IEC 61131-3 runtimes.

#### 9.4 Ladder Logic: Breaker Trip Alarm

```text
| Main_Disc_On   Breaker_OK                        Breaker_Trip_TON |
|------] [---------]/[-----------------------------[TON  500 ms]---|
|                                                                   |
| Breaker_Trip_TON.DN                                Breaker_Alarm  |
|------] [---------------------------------------------( )---------|
|                                                                   |
| Breaker_Alarm                                      PL_Fault       |
|------] [---------------------------------------------( )---------|
```

#### 9.5 Programming Guidelines

- Do not use PLC logic as the sole means of fault clearing or isolation. Protective and isolating functions belong in hardware.
- Provide diagnostic alarms with clear text, such as "Breaker Q3 tripped", so maintenance can locate faults quickly.
- Latch first-out alarms so the original cause is visible after downstream trips cascade.
- Include a **lamp test** for protective-fault indicators.

---

### 10. Selection Procedure

| Step | Action |
| --- | --- |
| 1 | Determine the load: type (motor, transformer, resistive, electronic), full-load current, and inrush |
| 2 | Determine the circuit voltage and whether it is AC or DC |
| 3 | Calculate or obtain the **available fault current** at the device location |
| 4 | Choose the device type (fuse, MCB, MCCB, MCP, supplementary protector) and class or curve |
| 5 | Size the continuous rating per the applicable code, including continuous-load factors and conductor ampacity |
| 6 | Verify the **interrupting rating** meets or exceeds the available fault current |
| 7 | Check selectivity or coordination with upstream and downstream devices (TCC overlay or manufacturer tables) |
| 8 | Verify the **conductor** is protected, so the OCPD rating does not exceed the conductor's ampacity limit |
| 9 | Check environmental conditions: temperature derating, altitude, enclosure type |
| 10 | Confirm listings and approvals (UL, CSA, IEC, CE) for the application |
| 11 | Specify auxiliary contacts, shunt trips, or indicators required for PLC monitoring |
| 12 | Document the rating, setting, and labeling in the panel schematic |

#### 10.1 Conductor Protection Rule

The OCPD protects the **conductor**, so its rating must not exceed the conductor's allowable ampacity (with the permitted rounding rules in the applicable code). In IEC terms, the coordination condition is commonly written:

$$I_B \le I_n \le I_Z$$

where $I_B$ is the design (load) current, $I_n$ is the protective device rated current, and $I_Z$ is the conductor's continuous current-carrying capacity.

**Example:** A load draws 16 A ($I_B$) through a cable with $I_Z = 20$ A. A 16 A or 20 A device satisfies $I_B \le I_n \le I_Z$, and a 25 A device does not.

---

### 11. Fuse and Breaker Comparison

| Attribute | Fuse | Circuit Breaker |
| --- | --- | --- |
| Reusability | Replace after operation | Reset after a trip |
| Current limiting | Excellent (especially Class J, RK1, T) | Moderate (depends on model) |
| Interrupting rating | Very high (up to 200 kA) | Model-dependent (10 kA to over 100 kA) |
| Adjustability | None | Many trip units adjustable |
| Multi-pole opening | Single pole each | All poles open together |
| Remote operation and signaling | Limited | Shunt trip, auxiliary contacts, communications |
| Maintenance | None (replace if opened) | Periodic exercise and testing recommended |
| Aging | Element can fatigue under repeated inrush | Mechanism and trip unit can drift |
| Cost | Low initial | Higher initial, lower lifecycle replacement cost |
| Arc-flash reduction | Strong at high fault levels | Good with instantaneous or ERMS settings |

---

### 12. Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Breaker trips immediately on closing | Short circuit, ground fault, wiring error | Isolate loads and check insulation resistance before re-energizing |
| Breaker trips after running | Overload, loose connection, hot enclosure, undersized device | Measure current, inspect terminals with a thermal camera |
| Breaker trips during motor or transformer start | Inrush exceeds the instantaneous pickup | Verify curve type (C, D, K) and setting, and check the starter sizing |
| Fuse blows repeatedly | Overload, short, loose clip, wrong fuse type for inrush | Find the root cause. Use the correct class and time-delay type |
| Fuse holder warm or discolored | High resistance connection or overloaded fuse | De-energize, inspect, and replace the holder or retorque |
| Motor runs on two phases | One fuse blown | Lock out, replace all fuses, check the load for damage |
| Disconnect handle will not close | Door interlock engaged, tripped breaker, mechanical fault | Verify the door and trip status, and follow the manufacturer's reset steps |
| 24 VDC supply keeps shutting down | Short on the DC bus, overload, supply protection tripping | Disconnect branches and reintroduce them one at a time |
| Breaker will not reset | Trip unit still sensing a fault, internal damage, thermal element not cooled | Wait for cooling, check for the fault, and replace the breaker if it stays tripped |
| Unexplained nuisance trips of GFCI/RCD | Leakage from VFD filters, cable capacitance, moisture | Review the leakage sources and consider RCDs rated for the load type |

**Key Points**

- After a **high-level fault trip**, inspect and consider replacing the breaker. Manufacturers' guidance applies, and a breaker that cleared a major fault may have degraded contacts.
- After a fault, replace **all three fuses** of a three-phase set, not only the one that blew.
- Never bypass a protective device or install a "jumper" to restore operation.

---

### 13. Installation and Maintenance Best Practices

- Torque all terminals to the manufacturer's specification, and recheck after the first thermal cycles.
- Use the correct **conductor size and temperature rating** for the terminal, and respect the device's terminal listing.
- Maintain the required working clearances and cooling space around enclosures.
- Label every OCPD and disconnect with its circuit name and the equipment it controls.
- **Exercise** molded-case breakers and disconnects periodically as recommended by the manufacturer, to prevent mechanical sticking.
- Perform infrared thermography on energized panels (using proper PPE and procedures) to find hot connections.
- Keep spare fuses of the correct class and rating, stored clean and dry.
- Perform **trip testing** (primary or secondary injection) on adjustable and electronic trip units at the interval specified by standards such as NETA MTS or the manufacturer.
- Keep short-circuit, coordination, and arc-flash studies **current** and update them when the system changes.
- Never defeat door interlocks except under an authorized procedure.

---

### 14. Standards Overview

| Standard | Scope |
| --- | --- |
| **UL 248 series** | Low-voltage fuses (North America) |
| **IEC 60269** | Low-voltage fuses |
| **UL 489** | Molded-case circuit breakers and enclosures |
| **UL 1077** | Supplementary protectors |
| **UL 98 / UL 98B** | Enclosed and dead-front switches |
| **IEC 60947-2** | Low-voltage circuit breakers |
| **IEC 60947-3** | Switches, disconnectors, switch-disconnectors, and fuse-combination units |
| **IEC 60898-1** | Miniature circuit breakers for household and similar installations |
| **NEC / NFPA 70 (Articles 240, 430, 450, 670, 725)** | Overcurrent protection, motor circuits, transformers, industrial machinery, control circuits |
| **NFPA 79** | Electrical standard for industrial machinery |
| **IEC 60204-1** | Electrical equipment of machines |
| **UL 508A** | Industrial control panels, including SCCR marking |
| **NFPA 70E** | Electrical safety in the workplace, including arc flash |
| **IEEE 1584** | Arc-flash hazard calculation |
| **OSHA 29 CFR 1910.147** | Control of hazardous energy (lockout/tagout) |

Confirm current editions and local adoption before applying a standard to a design.

---

**Conclusion**

Fuses, circuit breakers, and disconnects together provide protection against faults, a way to limit damage and arc-flash energy, and safe isolation for maintenance. Correct application depends on matching voltage, continuous current, and **interrupting rating** to the circuit; choosing the right fuse class or breaker curve for the load's inrush; and coordinating devices so only the nearest upstream device clears a fault. Control circuits and 24 VDC supplies require their own appropriately sized, DC-rated protection. The PLC adds supervision and diagnostics through monitored auxiliary contacts, while the protective and isolating functions themselves remain hardwired. Documented ratings, lockable disconnects, and disciplined lockout/tagout practice complete a safe and maintainable installation.

---

**Related Topics**

- Short-circuit current calculation and fault studies
- Selective coordination and time-current curve analysis
- Arc flash analysis and incident energy labeling
- Lockout/tagout (LOTO) procedures
- Motor starters and overload relays
- Control power transformers and 24 VDC power supplies
- Surge protection devices and grounding
- Electronic circuit breakers and DC power distribution
- Ground-fault and residual-current protection
- Control panel design, SCCR, and UL 508A requirements