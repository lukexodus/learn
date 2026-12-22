## Guard Interlocks and Safety Switches


### Overview

A **guard interlock** ties the state of a movable guard (door, gate, hatch, lid, or cover) to the hazardous functions of a machine. The hazard cannot operate while the guard is open. Where required, the guard cannot be opened while the hazard still exists.

A **safety switch** is the sensing element that reports guard position, and in some designs the locked state, to a safety-rated control system. It may be mechanical, magnetic, inductive, or RFID-based. The control system is a safety relay, safety PLC, or safe drive.

**Key Points**

- An *interlocking guard* is the combination of a movable guard, an interlocking device, and the safety-related control logic that evaluates it.
- Interlocking devices are classified by ISO 14119 into four types (Type 1 to Type 4) by actuation principle and actuator coding.
- *Guard locking* is needed when the hazard persists after the stop command, for example through run-down time or residual energy.
- Mechanical devices must use positive mode actuation and direct-opening contacts.
- Defeat (bypassing) of interlocks is a foreseeable misuse that must be actively designed against.
- Safety integrity is demonstrated through Performance Level (ISO 13849-1) or SIL (IEC 62061), architecture category, diagnostic coverage, and validation.
- A standard (non-safety) PLC may read diagnostic status from interlock devices but must not carry the safety function.
- Series-connected interlocks can mask faults, and this limits the achievable diagnostic coverage.

### Fundamental Terminology

- **Movable guard:** a guard that can be opened without tools.
- **Interlocking device:** a device (switch plus actuator, optionally with a lock) that prevents hazardous functions while the guard is not in its safe position.
- **Actuator:** the element that triggers the sensing part. It may be a cam, tongue, magnet, or RFID transponder.
- **Guard locking device:** a device that mechanically holds the guard closed until a release condition is met.
- **Safety-related part of a control system (SRP/CS):** the part of the control system that implements a safety function.
- **Performance Level (PL):** a discrete level (a to e) of the ability of an SRP/CS to perform a safety function under foreseeable conditions. PLr is the *required* level from risk assessment.
- **OSSD (Output Signal Switching Device):** a safety output of an electronic sensor, usually a pair of 24 V DC outputs with internal fault detection.
- **Safe state:** the machine state in which the hazard is removed. For interlocks this normally means outputs de-energized.
- **Defeat:** deliberate or accidental bypassing of the interlock, for example with a spare actuator, a tie, or a magnet.

### Governing Standards and Regulations

| Standard / Regulation | Relevance to guard interlocks |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles for machinery |
| ISO 14120 | General requirements for design and construction of fixed and movable guards |
| ISO 14119 | Design and selection of interlocking devices associated with guards (types, coding, locking, defeat prevention) |
| ISO 13849-1 / ISO 13849-2 | Safety-related control system design (PL, categories) and validation (fault lists, fault exclusions); 2023 edition of Part 1 |
| IEC 62061 / IEC 61508 | SIL-based functional safety of machinery control systems and generic functional safety |
| IEC 60204-1 | Electrical equipment of machines, including stop categories 0, 1, 2 |
| IEC 60947-5-1 (Annex K) | Direct opening action of contacts |
| IEC 60947-5-3 | Proximity devices with defined behaviour under fault conditions (PDDB) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 14118 | Prevention of unexpected start-up |
| ISO/TR 24119 | Evaluation of fault masking in series connections of interlocking devices with potential-free contacts |
| IEC 61800-5-2 | Safe drive functions (STO, SS1, SS2, SOS, SLS, SDI, SBC) |
| IEC 61131-6 | Functional safety requirements for PLCs |
| EU Machinery Directive 2006/42/EC | Current EU regime. Regulation (EU) 2023/1230 replaces it from 20 January 2027; check transitional provisions |
| OSHA 29 CFR 1910.212 / 1910.147, ANSI B11.19, NFPA 79, CSA Z432 | Representative US/Canadian requirements for guarding, lockout, and electrical equipment |

Editions and national adoptions vary, so confirm the applicable edition for the jurisdiction and project.

### Interlocking Guard Functions

#### Interlocking (Without Guard Locking)

Opening the guard issues a stop command to the hazardous function. Closing the guard does not by itself restart the machine. A separate start command is required. This is suitable when the hazard ceases before a person can reach it.

#### Interlocking With Guard Locking

The guard stays closed and locked until the hazard has ceased. It is required when the machine stop time is longer than the time needed to reach the hazard, or when a process hazard persists (heat, chemicals, residual energy, falling parts).

#### Interlocking With Start Function (Control Guard)

Closing the guard initiates the machine cycle. ISO 12100 permits this only under restricted conditions, for example when no person can remain in the danger zone behind the guard and the zone is fully visible. It is rarely appropriate for walk-in cells.

### ISO 14119 Interlocking Device Classification

| Type | Actuation | Actuator | Typical devices | Defeat notes |
| --- | --- | --- | --- | --- |
| 1 | Mechanical | Non-separate (cam or hinge part of the guard mechanism) | Roller-plunger limit switch, hinge-operated safety switch | Needs positive opening contacts; easy to defeat if body and cam are reachable |
| 2 | Mechanical | Separate, shape-coded tongue | Tongue interlock switch, with or without guard locking | Coding level is typically low; requires secured actuator fixing |
| 3 | Non-mechanical (magnetic, inductive, capacitive, optical) | Uncoded | Inductive safety proximity switch, uncoded magnetic switch | Easily defeated with simple objects; limited to applications where defeat is prevented by other means |
| 4 | Non-mechanical | Coded separate actuator | RFID safety switch, coded magnetic switch | Coding up to high level; preferred for defeat resistance |

#### Coding Levels

| Coding level | Number of available codes | Examples |
| --- | --- | --- |
| Low | 1 to 9 | Shape-coded tongues, simple magnets |
| Medium | 10 to 1000 | Multi-magnet or electronically coded actuators |
| High | More than 1000 | Individually coded RFID transponders |

ISO 14119 ties the required coding level to how easily a spare or substitute actuator could be obtained and used in a foreseeable defeat scenario. Higher motivation to defeat calls for higher coding.

### Safety Switch Technologies

#### Cam- and Hinge-Operated Position Switches (Type 1)

- A roller plunger, roller lever, rotary lever, or hinge shaft is moved by a cam or by the guard's own motion.
- NC contacts must have direct opening action, marked with the direct-opening symbol (a circled arrow).
- Advantages: simple, robust, no electronics, no supply required.
- Limitations: wear, precise cam alignment, sag-sensitive on heavy doors, simple to defeat if accessible.
- The switch must never serve as a mechanical door stop.

#### Tongue-Operated Interlock Switches (Type 2)

- A shaped actuator is inserted into the switch head. Insertion moves a positive-mode mechanism that closes the contacts.
- Heads often allow several approach directions.
- Common contact sets are two NC safety contacts plus one NO for status. Variants include a guard-locking solenoid.
- Considerations: approach speed and misalignment tolerance, actuator fixing, cable entry, and ingress protection.
- Behavior and limits vary by manufacturer, so consult the datasheet.

#### Magnetic Safety Switches (Type 3 Uncoded, Type 4 Coded)

- Reed or Hall elements sense a magnet. Uncoded designs react to any magnet, so a household magnet defeats them.
- Coded designs use multiple magnet poles or electronics to raise the coding level.
- Reed contacts can weld under overload. Use monitoring with complementary contacts and suitable evaluation.

#### RFID Coded Non-Contact Switches (Type 4)

- A transponder in the actuator is read by the sensor head, which provides two OSSD outputs and a diagnostic output.
- **Coding behavior (vendor terminology varies):** *unicode* (teach-in to one actuator; re-teach counts are often limited) versus *multicode* (any actuator of the series accepted).
- Switching distances are defined by the assured operating distance (Sao) and assured release distance (Sar) in IEC 60947-5-3 terms.
- Advantages: tolerant of misalignment, sealed housings (high IP ratings such as IP67 and IP69K), high coding, series connection with internal diagnostics.
- Some devices support IO-Link Safety or safety fieldbus connectivity.

#### Inductive Safety Proximity Devices (PDDB)

Proximity devices with defined behaviour under fault conditions (IEC 60947-5-3) detect a metal target. They suit harsh or dirty environments, but an uncoded target is easy to substitute, so defeat prevention measures are mandatory.

#### Trapped-Key Systems

- A key is trapped in a lock until a condition is met, then released and transferred to another lock (key exchange).
- A typical sequence is: isolate power, release the power key, insert it in the gate lock, release the access key, enter, and carry the access key during the task.
- Advantages: no electronics, personal control of access, suited to energy isolation and multi-person entry.
- Limitations: procedural dependence, keys can be duplicated or lost, and operation is slower.

#### Technology Comparison

| Technology | Type | Output | Misalignment tolerance | Defeat resistance | Typical environment fit |
| --- | --- | --- | --- | --- | --- |
| Cam / hinge | 1 | Positive-opening NC contacts | Low | Low | Robust, dry or dusty |
| Tongue | 2 | Positive-opening NC contacts | Low to medium | Low (shape-coded) | General industry |
| Magnetic uncoded | 3 | Reed contacts | High | Very low | Low defeat motivation only |
| Magnetic coded | 4 | Reed / Hall electronics | Medium to high | Medium | General industry |
| RFID coded | 4 | OSSD pair | High | High | Washdown, food, robot cells |
| Trapped key | Mechanical | Key exchange | Not applicable | Procedure dependent | Large cells, energy isolation |

### Positive Mode, Direct Opening Action, and Fault Exclusion

- **Positive mode of actuation:** the guard's movement is transmitted to the contacts through rigid parts that do not rely on springs, so the switch cannot remain "closed" while the guard is open.
- **Direct opening action (IEC 60947-5-1 Annex K):** contact separation is forced by non-resilient members, so contacts open even if welded.
- **Force-guided contacts** are a separate concept that applies to relays and contactors. NO and NC contacts are mechanically linked so they cannot be closed simultaneously. This property is what makes feedback contact monitoring (EDM) reliable.
- **Fault exclusion** (ISO 13849-2) can justify excluding certain faults, such as mechanical failure of a well-dimensioned positively actuated mechanism. This is why a single mechanical path driving two electrical channels can still reach Category 3. Exclusions require documented justification and correct installation.

### Guard Locking

#### When Locking Is Required

Locking is needed when a person can reach the hazard before it stops:

$$T = t_1 + t_2$$



$$S = K \times T + C$$

- $t_1$ is the response time of the interlock chain (switch, logic, output devices).
- $t_2$ is the machine run-down (stop) time.
- $K$ is the approach speed. ISO 13855 gives commonly used values of 2000 mm/s for short distances up to 500 mm and 1600 mm/s for longer distances. Verify the current text.
- $C$ is an intrusion allowance based on reach distances. It is taken as 0 in the example below to keep it simple.
- $S$ is the minimum distance between the guard opening and the hazard.

**Example**

Interlock chain response $t_1 = 0.08$ s. Run-down time $t_2 = 1.2$ s. Then $T = 1.28$ s and, with $K = 1.6$ m/s, $S = 1.6 \times 1.28 = 2.05$ m. If the actual distance is less than about 2050 mm, the guard cannot rely on stopping alone, so guard locking or a shorter stop time is needed.

Other triggers for locking are residual energy (flywheels, stored pressure), hot or chemical hazards, radiation, and falling parts. [Inference] A commonly cited rule of thumb is that interlocked guards, rather than fixed guards, are used when access is needed more than about once per shift. Confirm this in the current guard standard and the risk assessment.

#### Locking Principles

| Principle | Behaviour | Characteristics |
| --- | --- | --- |
| Spring-locked, solenoid-released (power-to-release) | Spring holds the lock. Power is required to unlock. | Stays locked on power loss, which is safe against hazard exposure but can trap a person inside. ISO 14119 favours this principle. |
| Solenoid-locked, spring-released (power-to-lock) | Power holds the lock. Loss of power unlocks. | Acceptable only if the risk assessment shows unlocking on power loss cannot expose a person to a hazard, or the locking function is designed to the required PL. |

#### Release Functions

- **Escape release:** operated from inside without tools, so a trapped person can leave.
- **Emergency release:** operated from outside, typically by tool or key, for rescue.
- **Auxiliary release:** a tool-operated release for maintenance or malfunction. It must not be treated as a personnel-protection function.

Where guard locking supports a safety function, the locked state must be monitored. Monitoring covers locking bolt position as well as door position.

#### Holding Force

Manufacturers state a rated holding force. For many devices it is derived from the measured maximum holding force as:

$$F_{Zh} = \frac{F_{1max}}{1.3}$$

The foreseeable force on the guard (people pushing, process loads, moving parts) must not exceed $F_{Zh}$. Verify the factor and method against the current ISO 14119 text and the datasheet.

#### Unlock Conditions

Unlocking should occur only when the hazard is safely absent, using one of these methods:

- Safe standstill monitoring (for example SOS or STO feedback from a safe drive).
- A fault-tolerant timer set to at least the maximum stop time plus margin.
- A process-specific condition (temperature below limit, pressure released).

### Defeat Prevention

Foreseeable motivations include speeding up setup, clearing jams, and avoiding long or awkward cycles. Typical measures are:

- Design the process so access is rarely necessary, and provide alternate safe modes (inching, enabling device, safely limited speed).
- Select coded actuators, with high coding where a spare actuator is easy to obtain.
- Mount devices and actuators out of reach, hidden, or under covers.
- Use non-detachable fixings (welding, rivets, one-way screws, tamper-evident compounds).
- Provide a controlled bypass, such as a key switch with limited duration and reduced hazard (hold-to-run, reduced speed).
- Control spare actuators and keys administratively, and train and audit.
- Enforce measures in the control system, for example limited re-teach counts for RFID devices.

### Safety Integrity

#### Required Performance Level (Risk Graph)

| Severity | Frequency / exposure | Possibility of avoidance | PLr |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

S1 means slight injury and S2 serious injury. F1 means seldom or short exposure and F2 frequent or long. P1 means avoidance possible under conditions and P2 scarcely possible.

#### PL, PFH_D, and SIL

| PL | Probability of dangerous failure per hour |
| --- | --- |
| a | $\ge 10^{-5}$ to $\lt 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $\lt 10^{-5}$ |
| c | $\ge 10^{-6}$ to $\lt 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $\lt 10^{-6}$ |
| e | $\ge 10^{-8}$ to $\lt 10^{-7}$ |

IEC 62061 SIL bands are SIL 1 at $10^{-6}$ to $10^{-5}$, SIL 2 at $10^{-7}$ to $10^{-6}$, and SIL 3 at $10^{-8}$ to $10^{-7}$ per hour. Approximate correspondences are PL c to SIL 1, PL d to SIL 2, and PL e to SIL 3.

#### Categories (ISO 13849-1)

| Category | Principle | Typical interlock implementation | Max PL in simplified method |
| --- | --- | --- | --- |
| B | Basic components | Single channel | b |
| 1 | Well-tried components | Single channel with positive-opening contact | c |
| 2 | Periodic testing by control | Single channel plus test channel | d |
| 3 | Single fault does not cause loss of function | Dual channel with monitoring | d |
| 4 | Faults detected, accumulation tolerated | Dual channel, high diagnostic coverage | e |

Quantitative inputs per ISO 13849-1:

- **MTTF_D** (per channel): low 3 to under 10 years, medium 10 to under 30, high 30 to 100 (capped at 100 years).
- **Diagnostic coverage (DC):** none under 60 percent, low 60 to under 90, medium 90 to under 99, high 99 percent or more.
- **Common cause failure (CCF):** a score of at least 65 points is required for Categories 2, 3, and 4.

#### Quantifying a Mechanical Interlock

$$MTTF_d = \frac{B_{10d}}{0.1 \times n_{op}}$$



$$T_{10d} = \frac{B_{10d}}{n_{op}}$$

where $B_{10d}$ is the number of cycles at which 10 percent of components fail dangerously (from manufacturer data), and $n_{op}$ is the mean number of operations per year.

**Example**

A tongue switch has $B_{10d} = 2{,}000{,}000$ cycles (an illustrative value). The door is opened 120 times per day for 300 days, so $n_{op} = 36{,}000$ per year.

- $MTTF_d = 2{,}000{,}000 / (0.1 \times 36{,}000) = 555$ years, which is capped at 100 years (high).
- $T_{10d} = 2{,}000{,}000 / 36{,}000 = 55.6$ years, which exceeds the default 20-year mission time, so no replacement interval is driven by cycle wear.

The overall PFH_D of a function is the sum of subsystem values:

$$PFH_D = \sum_i PFH_{D,i}$$

The achieved PL cannot exceed the PL of the weakest subsystem, and architectural requirements (category, DC, CCF, systematic capability) must also be met.

#### Series Connection and Fault Masking

When many potential-free interlock contacts are wired in series, an undetected fault in one device (for example a welded contact) can be hidden while another guard cycles. The result is reduced effective DC.

- ISO/TR 24119 provides an evaluation method.
- [Inference] Practical guidance often limits unmonitored contact chains to PL d or below and requires considering how often each device is actuated. Devices with OSSD outputs and internal diagnostics are commonly accepted for series connection at higher PLs within vendor limits.
- Verify against the device manual and applicable standards.

### Circuit Architectures and Wiring

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="100%" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Dual-Channel Guard Interlock Architecture (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Dual-Channel Guard Interlock Architecture (svg_diagram)</text>
<rect x="20" y="60" width="200" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="120" y="84" text-anchor="middle" font-weight="bold" fill="currentColor">Interlocking Device</text>
<text x="120" y="104" text-anchor="middle" fill="currentColor">Type 2 or Type 4, positive mode</text>
<text x="120" y="130" text-anchor="middle" fill="currentColor">CH1: NC contact or OSSD1</text>
<text x="120" y="150" text-anchor="middle" fill="currentColor">CH2: NC contact or OSSD2</text>
<text x="120" y="176" text-anchor="middle" fill="currentColor">Aux: status / diagnostics</text>
<line x1="220" y1="125" x2="298" y2="125" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<line x1="220" y1="145" x2="298" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<text x="259" y="119" text-anchor="middle" font-size="11" fill="currentColor">CH1</text>
<text x="259" y="162" text-anchor="middle" font-size="11" fill="currentColor">CH2</text>
<rect x="300" y="60" width="190" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="395" y="84" text-anchor="middle" font-weight="bold" fill="currentColor">Safety Relay or Safety PLC</text>
<text x="395" y="108" text-anchor="middle" fill="currentColor">Dual-channel evaluation</text>
<text x="395" y="128" text-anchor="middle" fill="currentColor">Discrepancy monitoring</text>
<text x="395" y="148" text-anchor="middle" fill="currentColor">Cross-fault detection</text>
<text x="395" y="168" text-anchor="middle" fill="currentColor">Monitored reset</text>
<text x="395" y="188" text-anchor="middle" fill="currentColor">Redundant outputs</text>
<line x1="490" y1="125" x2="568" y2="125" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<line x1="490" y1="145" x2="568" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<text x="529" y="119" text-anchor="middle" font-size="11" fill="currentColor">OUT1</text>
<text x="529" y="162" text-anchor="middle" font-size="11" fill="currentColor">OUT2</text>
<rect x="570" y="60" width="190" height="150" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="665" y="84" text-anchor="middle" font-weight="bold" fill="currentColor">Output Devices</text>
<text x="665" y="116" text-anchor="middle" fill="currentColor">K1 and K2 force-guided</text>
<text x="665" y="136" text-anchor="middle" fill="currentColor">contactors, or drive STO</text>
<text x="665" y="164" text-anchor="middle" fill="currentColor">Redundant, monitored</text>
<rect x="250" y="280" width="160" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="330" y="301" text-anchor="middle" fill="currentColor">Reset pushbutton</text>
<text x="330" y="319" text-anchor="middle" font-size="11" fill="currentColor">outside hazard zone</text>
<line x1="330" y1="280" x2="330" y2="212" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<rect x="570" y="280" width="130" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="635" y="301" text-anchor="middle" fill="currentColor">EDM feedback</text>
<text x="635" y="319" text-anchor="middle" font-size="11" fill="currentColor">K1/K2 NC aux contacts</text>
<line x1="635" y1="210" x2="635" y2="278" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<path d="M570,305 L440,305 L440,212" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<line x1="730" y1="210" x2="730" y2="368" stroke="currentColor" stroke-width="2" marker-end="url(#gi-arrow)" />
<text x="738" y="290" font-size="11" fill="currentColor">power</text>
<rect x="640" y="370" width="120" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="700" y="400" text-anchor="middle" fill="currentColor">Motor / Hazard</text>
<text x="20" y="398" fill="currentColor">Safe state: any open channel de-energizes OUT1 and OUT2.</text>
<text x="20" y="416" fill="currentColor">Restart needs a closed guard plus a valid reset.</text>
<text x="20" y="434" fill="currentColor">A standard PLC receives diagnostic status only.</text>
</svg>

#### Architecture Options

| Option | Description | Notes |
| --- | --- | --- |
| Contact-based, dual channel to safety relay | Two NC contacts feed a safety relay with discrepancy and EDM | Simple, low cost, limited diagnostics |
| OSSD devices to safety relay or controller | Electronic devices with internal diagnostics | Higher PL potential, series connection within limits |
| Safety I/O on a safety PLC | Local or remote safety input modules read the interlock | Flexible logic, diagnostics, and zoning |
| Safety fieldbus devices | PROFIsafe, CIP Safety, FSoE, openSAFETY, IO-Link Safety | Network-level safe communication; configuration per vendor |

#### Wiring Practices

- Use separate conductors for each channel. Without pulsed cross-fault detection, protect the wiring (separate cables or ducts) so a cross-circuit fault can be excluded per ISO 13849-2.
- Use a protected 24 V DC supply (PELV) with fusing as specified by the device manufacturer.
- Provide external device monitoring (EDM) of the output contactors or drive STO feedback.
- Switch guard-lock solenoid power through safety-rated outputs when the unlock function is safety-relevant.
- Respect the maximum cable length, resistance, and capacitance in the device manual.
- Do not wire inductive loads in shared cables with safety signals without considering noise.

### Safety Logic Sequences

#### Unlock and Re-lock Sequence

```mermaid
stateDiagram-v2
    [*] --> Running_Locked: Guard closed and locked
    Running_Locked --> Stop_Requested: Operator requests access
    Stop_Requested --> Safe_Stop_Active: Hazardous motion removed by STO or SS1
    Safe_Stop_Active --> Standstill_Verified: Standstill monitored or stop time elapsed
    Standstill_Verified --> Unlocked: Unlock output enabled
    Unlocked --> Guard_Open: Door opened
    Guard_Open --> Guard_Closed_Unlocked: Door closed
    Guard_Closed_Unlocked --> Locked_Reset_Required: Lock engaged
    Locked_Reset_Required --> Running_Locked: Monitored reset and start command
    Running_Locked --> Safe_Stop_Active: Any guard or lock fault detected
```

#### Unlock Request Message Flow

```mermaid
sequenceDiagram
    participant Op as Operator
    participant SPLC as Safety PLC
    participant Drv as Safe Drive
    participant GL as Guard Lock

    Op->>SPLC: Press access request
    SPLC->>Drv: Command SS1 (controlled stop then STO)
    Drv-->>SPLC: Standstill or STO active feedback
    SPLC->>SPLC: Verify channels and discrepancy OK
    SPLC->>GL: Energize unlock output
    GL-->>SPLC: Lock status unlocked
    Op->>GL: Open door
    GL-->>SPLC: Door status open on both channels
    SPLC->>Drv: Maintain STO, restart inhibited
```

#### Boolean Conditions

$$\text{RunEnable} = \text{GuardCH1} \wedge \text{GuardCH2} \wedge \text{LockMonitor} \wedge \text{ResetDone} \wedge \neg\text{Fault}$$



$$\text{UnlockEnable} = \text{UnlockRequest} \wedge \left(\text{SafeStandstill} \vee \text{StopTimerElapsed}\right)$$

Discrepancy monitoring declares a fault when the two channels disagree for longer than the configured time:

$$\lvert t_{CH1} - t_{CH2} \rvert > t_{disc} \Rightarrow \text{Fault}$$

[Inference] Typical discrepancy times range from tens of milliseconds to a few seconds, depending on mechanical design. Use the value required by the device and the application.

#### Reset and Restart

- Use a *monitored manual reset*, triggered on the release (falling edge) of the pushbutton after a valid press, so a taped-down button cannot reset the system.
- Place the reset device outside the hazard zone, with a clear view of the area.
- Closing a guard must not restart the machine, except where a control guard is justified.
- In walk-in cells, verify that no person is inside before reset.

#### Stop Responses on Guard Opening

- **Stop category 0:** immediate removal of power (STO).
- **Stop category 1:** controlled stop, then removal of power (SS1 followed by STO).
- **Stop category 2:** controlled stop with power maintained, typically combined with a safe operating stop (SOS) if used as a safety response.

### PLC Integration

#### Standard PLC vs Safety PLC

- A **standard PLC** is not certified for safety functions. It may read status signals from interlock devices or safety relays for diagnostics, HMI messages, and process sequencing.
- A **safety PLC** (or safety-rated controller) runs a separate, certified safety task with safety-rated I/O and function blocks. Its program is typically protected by signatures or passwords, and its behavior is defined by the vendor's safety library.
- A non-safe signal may restrict or delay a safe action (for example "request to unlock") but must never be able to *grant* a hazardous condition.

#### Typical Input Configuration Parameters

| Parameter | Purpose |
| --- | --- |
| Channel mode (equivalent / complementary) | Defines how the two channels must relate |
| Discrepancy time | Maximum allowed time difference between channels |
| Test pulse / sensor supply | Detects cross-circuits and shorts to supply |
| Input filter / debounce | Suppresses bounce without hiding real demands |
| Reset behaviour | Manual, monitored, or automatic (with justification) |

Parameter names and behavior vary by vendor, so consult the manual.

**Example: Safety Program (Illustrative Pseudo-Code)**

```pascal
(* ILLUSTRATIVE vendor-neutral pseudo-code in the style of PLCopen Safety function blocks.
   Block names, parameters, and behavior differ between vendors. Use the certified
   safety library and documentation of the target safety controller. *)
PROGRAM SafetyGate
VAR
    fbDoor      : SF_GuardMonitoring;   (* dual-channel door position evaluation *)
    fbEdm       : SF_EDM;               (* external device monitoring of K1/K2 *)
    S_DoorOK    : SAFEBOOL;
    S_RunEnable : SAFEBOOL;
    S_UnlockCmd : SAFEBOOL;
END_VAR

fbDoor(Activate        := TRUE,
       S_GuardSwitch1  := S_Door_CH1,
       S_GuardSwitch2  := S_Door_CH2,
       DiscrepancyTime := T#500ms,
       AutoReset       := FALSE,
       Reset           := Reset_PB);
S_DoorOK := fbDoor.S_GuardMonitoring;

(* Run enable: door closed and lock bolt confirmed by safe inputs *)
S_RunEnable := S_DoorOK AND S_LockConfirmed AND NOT fbEdm.Error;

(* Unlock only when hazardous motion is safely stopped.
   The non-safe request can only restrict, never grant, the unlock. *)
S_UnlockCmd := UnlockRequest AND S_StandstillOK;
```

**Example: Standard PLC Diagnostics (Non-Safety)**

```pascal
(* STANDARD (non-safety) PLC task: diagnostics and HMI only.
   Signals come from status outputs and must never implement the safety function. *)
PROGRAM GateDiagnostics
VAR_INPUT
    DoorClosedStatus : BOOL;   (* status output of interlock or safety relay *)
    DoorLockedStatus : BOOL;   (* lock bolt extended status *)
    UnlockOutputOn   : BOOL;   (* status of the safety-rated unlock output *)
    SafetyFault      : BOOL;   (* device or safety controller diagnostic *)
    TorqueEnabled    : BOOL;   (* drive torque-enabled status, not speed *)
END_VAR
VAR_OUTPUT
    AlarmCode : INT;
END_VAR
VAR
    tonLockMismatch : TON;
    tonDoorOpenRun  : TON;
END_VAR

tonLockMismatch(IN := (NOT UnlockOutputOn) AND DoorClosedStatus AND NOT DoorLockedStatus,
                PT := T#2s);
tonDoorOpenRun(IN := TorqueEnabled AND NOT DoorClosedStatus, PT := T#200ms);

IF SafetyFault THEN
    AlarmCode := 103;
ELSIF tonDoorOpenRun.Q THEN
    AlarmCode := 102;
ELSIF tonLockMismatch.Q THEN
    AlarmCode := 101;
ELSE
    AlarmCode := 0;
END_IF;
END_PROGRAM
```

**Output**

| AlarmCode | Meaning |
| --- | --- |
| 0 | No diagnostic alarm |
| 101 | Lock commanded but bolt not confirmed after 2 s (mechanical or alignment problem) |
| 102 | Torque enabled while door reported open (safety function demand or wiring fault, investigate immediately) |
| 103 | Safety device or controller fault |

### Selection Guide

```mermaid
flowchart TD
    A["Hazard zone needs periodic access"] --> B{"Access needed more than rarely?"}
    B -->|No| C["Fixed guard with tool-removable fasteners"]
    B -->|Yes| D{"Hazard persists when door can be opened?"}
    D -->|"Yes, stop time exceeds access time or residual hazard"| E["Interlocking guard WITH guard locking"]
    D -->|No| F["Interlocking guard WITHOUT locking"]
    E --> G{"Person could be trapped inside?"}
    G -->|Yes| H["Spring-locked principle plus escape release"]
    G -->|No| I["Spring-locked preferred; power-to-lock only if justified"]
    F --> J{"High defeat motivation?"}
    H --> J
    I --> J
    J -->|Yes| K["Type 4 with high coding, or coded Type 2"]
    J -->|No| L["Type 2 or Type 4 with low or medium coding"]
    K --> M["Determine PLr and design category"]
    L --> M
```

#### Application Mapping

| Application | Typical choice | Rationale |
| --- | --- | --- |
| Small hinged door, short stop time | Type 2 or Type 4 without locking, Category 3 | Low cost, simple |
| Coasting machine (saw, mill, centrifuge) | Spring-locked guard locking plus standstill monitoring | Run-down hazard |
| Washdown food or pharma | Stainless Type 4 RFID, high IP rating | Hygiene, sealed housings |
| Robot cell with personnel entry | Type 4 with locking, escape release, trapped key for entry | Safe entry control |
| Sliding or sagging doors | Type 4 | Alignment tolerance |
| Energy isolation or large perimeter | Trapped-key system | Procedural and mechanical certainty |

### Installation and Mounting

- Fix switches rigidly with positive fixings (dowel pins plus screws) so they cannot shift.
- Never use an interlock as a mechanical stop. Provide separate door stops.
- Check actuator engagement, overtravel, and alignment through the full range of door sag, vibration, and thermal movement.
- Fit actuators with non-detachable fixings and, where possible, mount them out of reach of casual defeat.
- For magnetic and RFID devices, keep clear of ferromagnetic material that changes the switching distance, and observe minimum spacing between devices to avoid mutual interference.
- Select the IP rating, temperature range, and chemical resistance for the environment.
- Route cable with the correct bend radius and strain relief, and protect against mechanical damage.
- For guard locking, ensure the locking bolt does not carry loads it was not rated for, and add door latches or supports if needed.

### Commissioning, Validation, and Proof Testing

| Test | Expected behavior |
| --- | --- |
| Open guard while running | Hazardous motion stops within the verified time; restart inhibited until closed and reset |
| Open only CH1 (or only CH2) | Safety function triggers; fault is annunciated |
| Hold one channel closed (simulate stuck contact) | Discrepancy fault after the configured time |
| Short between channels | Cross-fault detected (with pulsed test) or excluded by wiring protection |
| Short channel to 24 V or 0 V | Safety function triggers |
| Remove actuator while running | Stop |
| Power loss | Spring-locked guard stays locked; power-to-lock guard unlocks (check hazard exposure) |
| Escape release from inside | Guard unlocks, machine stops, restart inhibited |
| Output contactor weld simulation (EDM) | Reset blocked until the fault is cleared |

Also measure the real stop time and compare it with the safety-distance calculation. Document the tests with the risk assessment, circuit diagrams, device data, and PL or SIL calculations.

### Bypassing, Maintenance, and Troubleshooting

#### Controlled Bypass

Where bypass is unavoidable (for example, setup), use a keyed or password-protected selector with defined duration. Provide supplementary protection such as hold-to-run, reduced speed, or an enabling device, and record each use.

#### Maintenance

- Inspect fixings, actuators, hinges, door stops, seals, and cable condition regularly.
- Functionally test each interlock periodically. [Inference] Intervals such as daily operator checks and monthly or quarterly full tests are common in practice, but the interval should come from the risk assessment and manufacturer guidance.
- Replace devices after mechanical impact, damage, or when T10d-based service life is reached.
- Keep spare actuators and keys under control.

#### Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| Nuisance trips | Misalignment, door sag, vibration, worn cam | Realign, add guides, check hysteresis and fixings |
| Discrepancy fault | One channel late, worn mechanism, short setting | Inspect device, review time setting against mechanics |
| Door will not unlock | Standstill not detected, no unlock power, jammed bolt | Check standstill signal, unlock output, mechanical binding |
| Door will not lock | Actuator misaligned, latch or dirt interference | Realign, clean, inspect door closing |
| Reset not accepted | EDM feedback open, welded contactor, stuck reset device | Check contactor feedback and reset wiring |
| Intermittent RFID diagnostics | Distance, metal interference, coding mismatch | Check mounting distance and actuator teaching |
| Status shows closed with door open | Defeat or wiring error | Stop machine, investigate immediately |

### Common Pitfalls

- Using standard PLC inputs or outputs to implement the safety function.
- Using the interlock device as a door stop.
- Relying on uncoded Type 3 devices where defeat is foreseeable.
- Long series chains of contact-based devices without considering fault masking.
- Power-to-lock guard locking on coasting machines without risk justification.
- No escape release in walk-in cells.
- Automatic restart after guard closure where a person could remain inside.
- Spare actuators or keys left available.
- Assuming a PL without validating the stop time, wiring, and fault behavior.

### Worked Example

**Example**

A robot cell has one hinged personnel door, a measured run-down time of 1.2 s, and a risk assessment giving S2, F2, P1, so PLr is d.

1. **Locking decision:** the calculation $S = 1.6 \times 1.28 \approx 2.05$ m exceeds the available distance, so guard locking is required.
2. **Device selection:** a Type 4 RFID interlock with spring-locked, solenoid-released guard locking and escape release, with high coding due to defeat motivation.
3. **Control architecture:** OSSD outputs to a safety PLC with dual-channel evaluation, discrepancy monitoring, and monitored manual reset. The robot drive uses SS1 followed by STO, with safe standstill feedback.
4. **Logic:** unlock is enabled only when a non-safe access request is present and safe standstill is confirmed. Run requires closed and locked confirmation, no EDM error, and valid reset.
5. **Quantification (illustrative values, not from a datasheet):** interlock $PFH_D = 4\times10^{-9}$, logic $3\times10^{-9}$, drive STO $2\times10^{-9}$, giving a sum of $9\times10^{-9}$ per hour. This is consistent with PL d, subject to category, DC, CCF, and systematic capability.
6. **Validation:** perform the fault-injection tests, measure the stop time, verify the escape release, and document everything.

**Output**

| Design element | Result |
| --- | --- |
| Interlock type | Type 4 RFID with spring-locked guard locking |
| Release | Escape release plus safe standstill unlock condition |
| Control | Safety PLC, dual-channel, monitored reset |
| Target | PLr d (Category 3 or higher architecture) |

### Conclusion

Guard interlocks and safety switches convert guard position and locking state into reliable, safety-rated signals that control hazardous machine functions. Effective designs start with the risk assessment, which determines whether locking is needed and what PLr is required. They then select a suitable device type with appropriate coding, wire it in a monitored dual-channel arrangement, and implement the logic in safety-rated hardware. Defeat resistance, fault masking in series chains, escape provisions, stop-time verification, and documented validation determine whether the design works in practice as well as on paper.

**Related Topics**

- Safety relays and safety controller architectures
- Safe Torque Off and drive-based safe functions (SS1, SS2, SOS, SLS)
- Emergency stop circuits and ISO 13850
- Light curtains, ESPE, and muting
- Two-hand control and enabling devices
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE, IO-Link Safety)
- Risk assessment (ISO 12100) and PLr determination
- Lockout/tagout and energy isolation
- Safety validation documentation and proof test planning
- Robot cell safeguarding and collaborative operation