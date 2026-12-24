## Safety Relays and Safety Controllers


### Overview

A **safety relay** or **safety controller** is the *logic subsystem* of a machine safety function. It receives signals from safety input devices (emergency stops, interlock switches, light curtains, two-hand controls), evaluates them with fault-tolerant, self-monitoring hardware, and drives safe outputs (contactors, drive Safe Torque Off inputs, safety valves) into a safe state when a hazard condition occurs.

A **safety function** is a complete chain, formally called a Safety-Related Part of a Control System (SRP/CS):

1. **Input subsystem (sensing):** detects a demand such as a door opening or an e-stop press.
2. **Logic subsystem (evaluation):** a safety relay, configurable safety controller, or safety PLC.
3. **Output subsystem (reaction):** removes energy from the hazard.

A standard PLC must not implement these functions unless it is a certified safety PLC. Standard PLC hardware lacks the redundancy, diagnostic coverage, and certified runtime required for functional safety.

```mermaid
flowchart LR
    subgraph IN["Input Subsystem - Sensing"]
        ES["E-Stop Pushbutton"]
        IL["Interlock Switch"]
        LC["Light Curtain OSSD"]
        TH["Two-Hand Control"]
    end
    subgraph LG["Logic Subsystem - Evaluation"]
        SR["Safety Relay"]
        SC["Configurable Safety Controller"]
        SP["Safety PLC"]
    end
    subgraph OUT["Output Subsystem - Reaction"]
        KM["Contactors with Mirror Contacts"]
        STO["Drive STO"]
        SV["Safety Valves"]
    end
    ES --> SR
    IL --> SC
    LC --> SC
    TH --> SP
    SR --> KM
    SC --> STO
    SP --> SV
    SP -.->|"Diagnostics"| STD["Standard PLC and HMI"]
    SC -.->|"Diagnostics"| STD
```

**Key Points**

- A safety function is evaluated as a whole chain (input, logic, output), not as a single device.
- Safety relays are hardwired and fixed-function. Safety controllers are configurable. Safety PLCs are fully programmable and networked.
- Diagnostic signals from safety devices may go to a standard PLC, but the safety reaction itself must never depend on the standard PLC.

### Governing Standards and Regulations

| Standard | Scope |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles for machinery |
| ISO 13849-1 / ISO 13849-2 | Design (Performance Level, PL) and validation of safety-related control system parts |
| IEC 62061 | Functional safety of safety-related control systems, using Safety Integrity Level (SIL) |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable systems; basis for certified components |
| IEC 60204-1 | Electrical equipment of machines (stop categories, e-stop requirements) |
| ISO 13850 | Emergency stop function principles |
| IEC 60947-5-1 / 5-5 | Control circuit devices; electrical e-stop devices |
| IEC 60947-4-1 (Annex F) | Mirror contacts on contactors |
| EN 50205 | Relays with forcibly guided (mechanically linked) contacts |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| ISO 14119 / ISO 14120 | Interlocking devices and guards |
| ISO 13851 | Two-hand control devices |
| ISO 13855 | Positioning of safeguards with respect to approach speeds (safety distance) |
| IEC 61131-6 | Functional safety requirements for PLCs |
| IEC 61784-3 | Functional safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE) |
| IEC 61800-5-2 | Safe functions of adjustable speed drives (STO, SS1, SLS, etc.) |
| ISO/TR 24119 | Fault masking in series connections of interlock devices with potential-free contacts |
| NFPA 79, ANSI B11.19, ANSI/RIA R15.06, CSA Z432 | North American machine safety requirements |
| Directive 2006/42/EC, Regulation (EU) 2023/1230 | EU machinery legislation; the Regulation is scheduled to apply from 20 January 2027 |

Standard editions, regional adoption, and transition dates change over time. Verify the editions applicable to your project and jurisdiction.

### Safety Relays

#### Operating Principle

A safety relay is a dedicated, fixed-function module whose internal architecture makes single faults detectable or non-dangerous. It typically contains:

- **Redundant, cross-monitored channels:** two internal relays (or two semiconductor channels) evaluate the inputs independently.
- **Forcibly guided (positive-guided) contacts:** per EN 50205, normally-open (NO) and normally-closed (NC) contacts are mechanically linked. If a NO contact welds closed, the NC contact stays open by at least 0.5 mm, so the fault is detectable.
- **Input monitoring:** cross-circuit detection between input channels, discrepancy-time evaluation, and in electronic types, test pulses.
- **Feedback loop (External Device Monitoring, EDM):** monitors the NC mirror contacts of downstream contactors to detect welded power contacts before re-enabling outputs.
- **Start/reset logic:** automatic start, manual start, or monitored manual start.
- **Fault lockout:** after a detected internal fault, outputs stay off until the fault is cleared (often by a power cycle).

#### Terminal Conventions (Generic)

Terminal labels differ by manufacturer. The following are common conventions:

| Terminal | Typical function |
| --- | --- |
| A1 / A2 | Supply voltage (for example 24 V DC +/0 V) |
| S11, S12 / S21, S22 | Input channel 1 and channel 2 (dual-channel e-stop or interlock) |
| S33, S34 (or X1, X2, Y1, Y2) | Reset button and feedback loop (EDM) |
| 13-14, 23-24, 33-34 | Safety NO output contacts |
| 41-42 | Auxiliary NC contact (signalling only, not a safety output) |
| Solid-state outputs (Y32, Y35...) | Semiconductor safety or signalling outputs, depending on model |

#### Wiring Diagram

Generic dual-channel e-stop circuit with monitored manual reset and contactor feedback loop:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="sans-serif" font-size="11" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Dual-Channel E-Stop Relay Wiring (svg_diagram)</title>
<text x="410" y="16" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" stroke="none">Dual-Channel E-Stop Relay Wiring (svg_diagram)</text>
<rect x="330" y="60" width="230" height="340" rx="6" />
<text x="445" y="270" text-anchor="middle" fill="currentColor" stroke="none" font-weight="bold">SAFETY RELAY (generic)</text>
<text x="445" y="288" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">Dual channel, monitored manual reset</text>
<line x1="400" y1="60" x2="400" y2="44" />
<text x="400" y="38" text-anchor="middle" fill="currentColor" stroke="none">+24 V</text>
<text x="408" y="78" fill="currentColor" stroke="none">A1</text>
<line x1="400" y1="400" x2="400" y2="416" />
<text x="400" y="430" text-anchor="middle" fill="currentColor" stroke="none">0 V</text>
<text x="408" y="392" fill="currentColor" stroke="none">A2</text>
<circle cx="330" cy="100" r="4" fill="currentColor" />
<circle cx="330" cy="130" r="4" fill="currentColor" />
<circle cx="330" cy="170" r="4" fill="currentColor" />
<circle cx="330" cy="200" r="4" fill="currentColor" />
<circle cx="330" cy="250" r="4" fill="currentColor" />
<circle cx="330" cy="340" r="4" fill="currentColor" />
<text x="338" y="104" fill="currentColor" stroke="none">S11</text>
<text x="338" y="134" fill="currentColor" stroke="none">S12</text>
<text x="338" y="174" fill="currentColor" stroke="none">S21</text>
<text x="338" y="204" fill="currentColor" stroke="none">S22</text>
<text x="338" y="254" fill="currentColor" stroke="none">S33</text>
<text x="338" y="344" fill="currentColor" stroke="none">S34</text>
<rect x="105" y="85" width="100" height="130" stroke-dasharray="5 4" />
<text x="155" y="78" text-anchor="middle" fill="currentColor" stroke="none">E-STOP (field device)</text>
<path d="M330 100 H150 V105" />
<rect x="125" y="105" width="50" height="20" />
<text x="150" y="119" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">NC1</text>
<path d="M150 125 V130 H330" />
<path d="M330 170 H150 V175" />
<rect x="125" y="175" width="50" height="20" />
<text x="150" y="189" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">NC2</text>
<path d="M150 195 V200 H330" />
<rect x="105" y="240" width="100" height="110" stroke-dasharray="5 4" />
<text x="155" y="234" text-anchor="middle" fill="currentColor" stroke="none">RESET + EDM LOOP</text>
<path d="M330 250 H150 V255" />
<rect x="125" y="255" width="50" height="20" />
<text x="150" y="269" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">RESET</text>
<path d="M150 275 V285" />
<rect x="125" y="285" width="50" height="20" />
<text x="150" y="299" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">K1 NC</text>
<path d="M150 305 V315" />
<rect x="125" y="315" width="50" height="20" />
<text x="150" y="329" text-anchor="middle" fill="currentColor" stroke="none" font-size="10">K2 NC</text>
<path d="M150 335 V340 H330" />
<circle cx="560" cy="110" r="4" fill="currentColor" />
<circle cx="560" cy="140" r="4" fill="currentColor" />
<circle cx="560" cy="190" r="4" fill="currentColor" />
<circle cx="560" cy="220" r="4" fill="currentColor" />
<text x="552" y="114" text-anchor="end" fill="currentColor" stroke="none">13</text>
<text x="552" y="144" text-anchor="end" fill="currentColor" stroke="none">14</text>
<text x="552" y="194" text-anchor="end" fill="currentColor" stroke="none">23</text>
<text x="552" y="224" text-anchor="end" fill="currentColor" stroke="none">24</text>
<path d="M560 110 H600" />
<text x="606" y="114" fill="currentColor" stroke="none">+24 V</text>
<path d="M560 140 H640" />
<rect x="640" y="126" width="60" height="28" />
<text x="670" y="144" text-anchor="middle" fill="currentColor" stroke="none">K1 coil</text>
<path d="M700 140 H730" />
<text x="736" y="144" fill="currentColor" stroke="none">0 V</text>
<path d="M560 190 H600" />
<text x="606" y="194" fill="currentColor" stroke="none">+24 V</text>
<path d="M560 220 H640" />
<rect x="640" y="206" width="60" height="28" />
<text x="670" y="224" text-anchor="middle" fill="currentColor" stroke="none">K2 coil</text>
<path d="M700 220 H730" />
<text x="736" y="224" fill="currentColor" stroke="none">0 V</text>
<text x="585" y="290" fill="currentColor" stroke="none" font-weight="bold" font-size="10">Notes (generic wiring):</text>
<text x="585" y="306" fill="currentColor" stroke="none" font-size="10">1. Two NC channels, cross-fault monitored</text>
<text x="585" y="322" fill="currentColor" stroke="none" font-size="10">2. Feedback loop: RESET + K1 NC + K2 NC</text>
<text x="585" y="338" fill="currentColor" stroke="none" font-size="10">3. K1/K2: mirror-contact contactors</text>
</svg>

#### Operating Sequence (Monitored Manual Start)

```mermaid
stateDiagram-v2
    [*] --> Off
    Off --> SelfTest : Supply applied at A1 and A2
    SelfTest --> SafeState : Self-test passed
    SelfTest --> Fault : Internal fault detected
    SafeState --> Armed : Both channels closed and feedback loop closed
    Armed --> Run : Reset pressed and released
    Run --> SafeState : E-stop actuated or channel opens
    Run --> Fault : Discrepancy, cross-fault or welded contact
    Fault --> SafeState : Fault cleared and supply cycled
```

A **monitored** manual reset evaluates the full press-and-release sequence (typically a falling edge). This prevents a stuck, taped-down, or shorted reset button from restoring the machine.

#### Start Modes

| Mode | Behavior | Typical use |
| --- | --- | --- |
| Manual start | Reset closes the safety outputs when inputs are valid | Emergency stop circuits |
| Monitored manual start | Requires an edge transition and a valid feedback loop | Preferred for e-stops and gates with person-behind-guard risk |
| Automatic start | Outputs energize as soon as inputs are valid | Only where a risk assessment permits it, for example certain interlocked guards where no person can be inside the guarded area |

Automatic restart after an e-stop is not permitted. Resetting the e-stop must not itself restart the machine (IEC 60204-1 restart-prevention principle).

#### Safety Relay Types

| Type | Function |
| --- | --- |
| E-stop / gate monitoring relay | Basic dual-channel evaluation with reset |
| Light curtain / OSSD relay | Accepts Output Signal Switching Device (OSSD) pulsed 24 V outputs |
| Two-hand control relay | Enforces simultaneity (ISO 13851) |
| Time-delay relay | Provides stop category 1 (delayed contact path after an immediate signal) |
| Contact expansion module | Multiplies output contacts of a master relay |
| Muting module | Temporarily bridges a protective device for material passage |
| Standstill / speed monitor | Detects zero motion or overspeed through encoder or back-EMF evaluation |
| Safety mat relay | Evaluates 4-wire safety mats and edges |

#### Stop Categories (IEC 60204-1)

| Category | Behavior |
| --- | --- |
| 0 | Uncontrolled stop: power to actuators removed immediately |
| 1 | Controlled stop with power available to achieve the stop, then power removed at standstill |
| 2 | Controlled stop with power remaining at standstill |

For drives, IEC 61800-5-2 defines equivalent safe functions: STO (Safe Torque Off, stop category 0), SS1 (Safe Stop 1), SS2, SOS, SLS (Safely Limited Speed), SDI (Safe Direction), and others.

**Key Points**

- Forcibly guided contacts and feedback loops make welded contacts detectable.
- Use monitored manual reset for e-stop and gate functions.
- Use only the safety-rated contacts for the safety function. Auxiliary signalling contacts are not safety outputs.
- Respect the contact rating (AC-15 / DC-13 utilization categories) and the datasheet's required external fuse.

### Safety Controllers

#### Definition and Classes

| Class | Description |
| --- | --- |
| Configurable safety controller | Modular, certified hardware configured with a graphical tool using a library of certified function blocks. It has limited, safety-only programming and typically no standard control capability. |
| Safety PLC | A programmable controller running safety and standard programs in one CPU or architecture. It is programmed in IEC 61131-3 languages using certified safety function blocks and a safety runtime. |
| Distributed safety I/O | Safe input/output modules connected over a safety protocol to a safety CPU |

Representative product lines (verify against current vendor catalogs):

| Vendor | Safety relays | Configurable controllers | Safety PLC platforms |
| --- | --- | --- | --- |
| Pilz | PNOZ s, PNOZsigma | PNOZmulti 2 | PSS 4000 |
| SICK | UE10, UE44 | Flexi Soft, Flexi Classic | Safety-capable platform integrations |
| Rockwell Automation | Guardmaster 440R / MSR | Guardmaster GuardShield integrations | GuardLogix, Compact GuardLogix |
| Siemens | SIRIUS 3SK1 / 3SK2 | SIRIUS 3SK2 | S7-1200 F, S7-1500 F, ET 200SP F |
| Omron | G9SA, G9SX | G9SP | NX-S series, NJ/NX safety |
| Banner | Safety relays | SC26, XS26 | Safety controller family |
| Schneider Electric | Preventa XPS | Preventa XPSMCM | Modicon safety platforms |
| Beckhoff | Safety terminals | TwinSAFE logic terminals | TwinSAFE controllers |

#### Internal Architecture

Safety controllers rely on architectures such as:

- **1oo2:** two independent processing channels whose results are compared (cross-compared). Any disagreement triggers the safe state.
- **1oo2D:** 1oo2 with additional diagnostic evaluation.
- **2oo3:** triple redundancy with voting (used in higher-integrity or availability-oriented designs).

Typical internal measures include cross-compared dual processors, memory and instruction-set checks (CRC, RAM tests), program-flow watchdogs, supply voltage monitoring, and diverse hardware paths. Safe outputs are usually dual-channel semiconductor outputs with test pulses, or relay outputs.

#### Dual-Channel Structure (Category 3 Concept)

```mermaid
flowchart LR
    I1["Input channel 1"] --> L1["Logic channel 1"] --> O1["Output channel 1"]
    I2["Input channel 2"] --> L2["Logic channel 2"] --> O2["Output channel 2"]
    L1 <-->|"Cross monitoring"| L2
    O1 -.->|"Feedback monitoring"| L1
    O2 -.->|"Feedback monitoring"| L2
```

#### Safety Input Types

| Input source | Interface | Notes |
| --- | --- | --- |
| E-stop, mechanical interlock | Dual NC contacts | Monitored for discrepancy time and cross-faults |
| Light curtain, laser scanner | OSSD (24 V pulsed outputs) | Safety input must tolerate or evaluate test pulses |
| Coded RFID / magnetic switch | OSSD or dual channel | Coded actuators reduce defeat potential (ISO 14119) |
| Safety mat / edge | 4-wire resistance or short-circuit evaluation | Needs dedicated input type |
| Enabling switch (3-position) | Dual channel | Middle position enables, release or panic position disables |
| Two-hand control | Dual NO/NC pairs | Simultaneity within 0.5 s |

**Discrepancy time** is the maximum permitted time difference between channel switching events (commonly 100 ms to several seconds, configurable). Exceeding it indicates a likely fault.

#### Safety Communication

Safety controllers exchange safe signals with remote I/O, drives, and other controllers over standard industrial networks using the **black channel principle**. The standard network is treated as untrusted, and the safety layer at each endpoint detects any communication error.

| Communication error | Typical countermeasure |
| --- | --- |
| Corruption | CRC over safety data |
| Repetition | Sequence/consecutive number |
| Deletion | Sequence number |
| Insertion | Connection authentication, sequence number |
| Resequencing | Sequence number |
| Delay | Watchdog time (time expectation) |
| Masquerade (wrong source) | Unique address or connection ID, authentication |

| Protocol | Network | Notes |
| --- | --- | --- |
| PROFIsafe | PROFINET, PROFIBUS | Uses F-addresses and an F-watchdog time (F_WD_Time) |
| CIP Safety | EtherNet/IP, DeviceNet | Uses a Safety Network Number (SNN) and time coordination |
| FSoE (Safety over EtherCAT) | EtherCAT | Specified in ETG.5100; uses connection ID and watchdog |
| openSAFETY | POWERLINK, others | Open protocol |

#### Programming Model

Safety controllers use certified function blocks. PLCopen Safety defines vendor-neutral names such as:

| Function block | Purpose |
| --- | --- |
| SF_EmergencyStop | E-stop evaluation with reset handling |
| SF_GuardMonitoring | Dual-channel gate or guard monitoring with discrepancy time |
| SF_ESPE | Light curtain / ESPE evaluation |
| SF_TwoHandControlTypeII / III | Two-hand control logic |
| SF_EDM | External device monitoring (contactor feedback) |
| SF_OutControl | Output enabling with start/reset control |
| SF_MutingSeq | Sequential muting logic |
| SF_Equivalent, SF_Antivalent | Evaluation of equivalent or antivalent input pairs |

Exact names, parameters, and reset semantics vary by vendor and library version. Always consult the manufacturer's certified library documentation.

**Example**

Vendor-neutral Structured Text showing a safety program for a robot cell with an e-stop, gate, and light curtain. Safe data types (`SAFEBOOL`) and function block names follow PLCopen-style conventions and differ by platform.

```pascal
(* SAFETY PROGRAM - runs in the certified safety task *)
PROGRAM SafeRobotCell
VAR
    fbEStop   : SF_EmergencyStop;
    fbGate    : SF_GuardMonitoring;
    fbLC      : SF_ESPE;
    fbEDM     : SF_EDM;

    (* Safe inputs from certified safe I/O *)
    SafeIn_EStop     : SAFEBOOL;
    SafeIn_Gate_Ch1  : SAFEBOOL;
    SafeIn_Gate_Ch2  : SAFEBOOL;
    SafeIn_LC_OSSD   : SAFEBOOL;
    SafeIn_FB_K1K2   : SAFEBOOL;  (* feedback loop from K1/K2 NC contacts *)
    ResetPB          : BOOL;      (* reset input, edge handling per library *)

    SafeCmd          : SAFEBOOL;
    SafeOut_K1K2     : SAFEBOOL;
END_VAR

fbEStop(Activate := TRUE,
        S_EStopIn := SafeIn_EStop,
        S_StartReset := FALSE,  (* start-up behavior: check library documentation *)
        S_AutoReset := FALSE,   (* no automatic reset *)
        Reset := ResetPB);

fbGate(Activate := TRUE,
       S_GuardSwitch1 := SafeIn_Gate_Ch1,
       S_GuardSwitch2 := SafeIn_Gate_Ch2,
       DiscrepancyTime := T#500ms,
       S_StartReset := FALSE,
       S_AutoReset := FALSE,
       Reset := ResetPB);

fbLC(Activate := TRUE,
     S_ESPE_In := SafeIn_LC_OSSD,
     S_StartReset := FALSE,
     S_AutoReset := FALSE,
     Reset := ResetPB);

(* Combine safe conditions using safety-typed logic only *)
SafeCmd := fbEStop.S_EStopOut AND fbGate.S_GuardMonitoring AND fbLC.S_ESPE_Out;

fbEDM(Activate := TRUE,
      S_OutControl := SafeCmd,
      S_EDM1 := SafeIn_FB_K1K2,
      S_EDM2 := SafeIn_FB_K1K2,
      MonitoringTime := T#300ms,
      S_StartReset := FALSE,
      Reset := ResetPB);

SafeOut_K1K2 := fbEDM.S_EDM_Out;  (* mapped to safe outputs driving K1 and K2 *)
END_PROGRAM
```

In the standard (non-safety) program, diagnostic data can be read for HMI display:

```pascal
(* STANDARD PROGRAM - diagnostics only, NOT part of the safety function *)
IF NOT Diag_EStop_Healthy THEN
    HMI_Message := 'E-STOP ACTIVE OR FAULTED';
END_IF;
```

**Key Points**

- Safety logic uses certified function blocks and safety-typed data. Standard and safety tasks are kept separate, and data exchange between them is controlled.
- Safety programs carry a signature or checksum, are access-protected, and must be re-validated after any change.
- Safety communication must never rely on the integrity of the standard network.

### Comparison: Safety Relay, Configurable Safety Controller, Safety PLC

| Criterion | Safety relay | Configurable safety controller | Safety PLC |
| --- | --- | --- | --- |
| Functions supported | One or a few fixed functions | Many functions, configurable | Many functions, fully programmable |
| Flexibility | Fixed (wiring changes only) | High (graphical configuration) | Very high (full language support) |
| Safe I/O capacity | Small | Medium (tens of points) | Large (distributed, hundreds) |
| Safe networking | Rare | Common (safety bus options) | Standard (PROFIsafe, CIP Safety, FSoE) |
| Diagnostics | LEDs, limited signalling | Rich (gateway, software) | Rich (full controller integration) |
| Motion and speed monitoring | External modules | Often built in or optional | Via safe drives and integrated safe motion |
| Typical cost profile | Lowest per simple function | Middle | Highest, but best at scale |
| Changes after commissioning | Rewire | Reconfigure and re-validate | Reprogram and re-validate |

**Selection flow**

```mermaid
flowchart TD
    A["Define safety functions and required PLr or SIL"] --> B{"Need speed, position or safe motion monitoring?"}
    B -->|"Yes"| E["Safety controller or safety PLC with safe drives"]
    B -->|"No"| C{"How many safety functions and safe I/O points?"}
    C -->|"One to three simple functions"| R["Safety relays"]
    C -->|"Several functions with shared logic"| SC["Configurable safety controller"]
    C -->|"Many functions, distributed I/O, safe networking"| SP["Safety PLC"]
    R --> V["Verify PL or SIL, response time and diagnostics"]
    SC --> V
    SP --> V
    E --> V
    V --> D["Validate per ISO 13849-2 and document"]
```

The function-count boundaries are practical rules of thumb [Inference]. Cost, maintenance, and future expansion usually decide the choice.

### Performance Metrics and Quantification

#### Performance Level (PL) and Safety Integrity Level (SIL)

**Performance Level (PL)** (ISO 13849-1) rates the ability of an SRP/CS to perform a safety function, from PL a (lowest) to PL e (highest). **Safety Integrity Level (SIL)** (IEC 62061, IEC 61508) uses SIL 1 to SIL 3 for machinery. Both are based on the average **Probability of dangerous Failure per Hour (PFH)**.

| PL | PFH (1/h) | Comparable SIL |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $<10^{-4}$ | none |
| b | $\geq 3 \times 10^{-6}$ to $<10^{-5}$ | SIL 1 (partial overlap) |
| c | $\geq 10^{-6}$ to $<3 \times 10^{-6}$ | SIL 1 |
| d | $\geq 10^{-7}$ to $<10^{-6}$ | SIL 2 |
| e | $\geq 10^{-8}$ to $<10^{-7}$ | SIL 3 |

The required PL (PLr) comes from the risk assessment (severity, exposure frequency, possibility of avoidance, per ISO 13849-1 Annex A).

#### Categories

| Category | Structure | Fault behavior | Simplified max PL |
| --- | --- | --- | --- |
| B | Single channel, basic principles | A fault can cause loss of the safety function | PL b |
| 1 | Single channel, well-tried components and principles | A fault can cause loss of the safety function, with lower probability | PL c |
| 2 | Single channel plus periodic test channel | A fault between tests can cause loss of the function | PL d (typically c to d) |
| 3 | Dual channel | A single fault does not cause loss of the function; some faults detected | PL d, up to PL e with medium DC and high MTTFd |
| 4 | Dual channel with high diagnostics | A single fault is detected at or before the next demand; fault accumulation does not cause loss | PL e |

The mapping between category, MTTFd, DCavg, and PL is given by the simplified method in ISO 13849-1. Use it or a tool such as SISTEMA (free, from the German IFA) for the actual determination.

#### Quantitative Inputs

**Mean Time To Dangerous Failure (MTTFd)** per channel:

| MTTFd class | Range |
| --- | --- |
| Low | 3 years to less than 10 years |
| Medium | 10 years to less than 30 years |
| High | 30 years to 100 years (capped at 100) |

**Diagnostic Coverage (DC):**

| DC class | Range |
| --- | --- |
| None | less than 60 % |
| Low | 60 % to less than 90 % |
| Medium | 90 % to less than 99 % |
| High | 99 % or more |

**Common Cause Failure (CCF)** measures (separation, diversity, protection against overvoltage, environment) must score at least 65 points for Category 2, 3, and 4 architectures under ISO 13849-1 Annex F.

For electromechanical components, MTTFd is derived from the manufacturer's $B_{10d}$ value, the number of cycles at which 10 % of components fail dangerously:

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}$$



$$n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between actuations in seconds.

Total PFH of a series chain is the sum of its subsystems:

$$PFH_{total} = PFH_{input} + PFH_{logic} + PFH_{output}$$

**Example**

All numbers are illustrative placeholders, not datasheet values.

- E-stop pushbutton, $B_{10d} = 100000$, actuated once per hour: $n_{op} = \frac{365 \cdot 16 \cdot 3600}{3600} = 5840$ cycles/year. $MTTF_d = \frac{100000}{0.1 \cdot 5840} \approx 171$ years, capped at 100 years (High).
- Output contactor, $B_{10d} = 2000000$, switched every 30 s: $n_{op} = \frac{365 \cdot 16 \cdot 3600}{30} = 700800$ cycles/year. $MTTF_d = \frac{2000000}{0.1 \cdot 700800} \approx 28.5$ years (Medium).
- Subsystem PFH values: input $2 \times 10^{-8}$, safety controller $1 \times 10^{-8}$, output $4 \times 10^{-8}$.

**Output**

$$PFH_{total} = 2 \times 10^{-8} + 1 \times 10^{-8} + 4 \times 10^{-8} = 7 \times 10^{-8}\ \text{1/h}$$

This falls in the PL e band ($\geq 10^{-8}$ to $<10^{-7}$), provided the category, DC, CCF, and systematic-fault requirements are also met.

#### Response Time and Safety Distance

Total stop time and positioning of a light curtain follow ISO 13855:

$$S = (K \cdot T) + C$$



$$T = t_1 + t_2$$

- $S$: minimum distance from the hazard to the detection zone (mm)
- $K$: approach speed, 2000 mm/s generally, or 1600 mm/s where the resulting $S$ exceeds 500 mm (with $S$ not below 500 mm)
- $t_1$: response time of the protective device (ESPE)
- $t_2$: response time of the machine, including the safety relay or controller, output devices, and mechanical stopping
- $C$: intrusion allowance; for detection capability $d$ up to 40 mm, $C = 8(d - 14)$ mm

**Example**

A light curtain with $d = 30$ mm and $t_1 = 12$ ms. The machine response is $t_2 = 25 + 40 + 180 = 245$ ms (safety controller, contactor, mechanical stop). Total $T = 257$ ms.

**Output**

- $C = 8(30-14) = 128$ mm
- With $K = 2000$: $S = 2000 \times 0.257 + 128 = 642$ mm, which exceeds 500 mm
- Recalculate with $K = 1600$: $S = 1600 \times 0.257 + 128 = 539.2$ mm, which is above 500 mm and valid
- Minimum safety distance: about 540 mm

The values above are illustrative. Use measured, worst-case response times and the applicable edition of ISO 13855 for design.

### Design and Wiring Practices

| Practice | Rationale |
| --- | --- |
| Wire both channels in separate conductors, ideally separate cables | Reduces common-cause and cross-short faults |
| Use a feedback loop (EDM) with NC mirror contacts of every output contactor | Detects welded contacts before restart |
| Use a PELV 24 V DC supply with overvoltage protection | Prevents supply-related common-cause failures |
| Fuse safety contacts as specified by the datasheet | Prevents contact welding from overload or short circuit |
| Use RC snubbers or varistors for contactor coils; avoid free-wheeling diodes alone on DC coils | Diodes can delay contactor drop-out and lengthen stopping time |
| Do not share safety wiring with standard I/O in the same multi-core cable without a justified fault analysis | Avoids unintended coupling |
| Place the reset device outside the danger zone with full view of it | Prevents reset by a person inside the hazard area |
| Avoid long series chains of potential-free interlock contacts | Fault masking reduces diagnostic coverage (ISO/TR 24119) |
| Use OSSD or dedicated safety inputs for light curtains | Provides pulse-based cross-fault detection |
| Derate contacts for inductive loads (AC-15 / DC-13) | Extends electrical life and avoids welding |

**Integrating with a standard PLC**

- Wire the safety relay's auxiliary or signalling outputs into standard PLC inputs for status display only.
- Never use a standard PLC output to energize the safety circuit or bypass any safety input.
- If the standard PLC must request a reset, route the reset through a safety-rated path or a deliberate operator action. Doing so should be justified in the risk assessment.

### Validation, Commissioning, and Maintenance

#### Safety Function Specification

Each safety function should be specified before design (ISO 13849-2 and IEC 62061 require this):

| Field | Example (gate interlock) |
| --- | --- |
| Trigger | Gate opens during automatic cycle |
| Safe state | Robot drive STO active, contactors K1/K2 open |
| Stop category | 1 (controlled stop, then power removal) |
| Required PL | PL d |
| Maximum response time | 300 ms |
| Reset | Monitored manual reset outside the cell |
| Muting or bypass | None |
| Fault reaction | Lockout until power cycle and reset |

#### Validation Tests

| Test | Expected result |
| --- | --- |
| Actuate each input device | Outputs de-energize in the specified time |
| Open one channel only | Fault or safe state, no restart |
| Simulate cross-short between channels | Fault detected, lockout |
| Open the feedback loop (simulate welded contactor) | Restart blocked |
| Power loss and restoration | No unexpected restart; reset required where specified |
| Reset button held or taped | No restart (monitored reset) |
| Measure response time with a stopping-time instrument | Meets the specified time and safety distance |
| Network loss to safe remote I/O | Safe state, communication fault diagnostic |
| Parameter or program change | Safety signature changes; re-validation triggered |

#### Maintenance

- Function-test safety devices periodically; intervals come from the manufacturer's manual and the risk assessment.
- For Category 2 architectures, the test rate must be at least 100 times the demand rate (ISO 13849-1).
- Where demands are rare, cycle e-stops and interlocks manually as part of scheduled proof testing.
- Track contactor and relay cycle counts against the $B_{10d}$-based lifetime. Safety components have a mission time, 20 years by default in ISO 13849-1.
- Use change management: any hardware, firmware, or program modification requires impact analysis and re-validation.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Implementing a safety function in a standard PLC | No guaranteed fault detection or certified behavior |
| Omitting the feedback loop | Welded contacts go undetected |
| Using auto-reset on an e-stop | Unexpected restart, a non-compliance |
| Bridging inputs "temporarily" and forgetting to remove the jumper | Silent loss of protection |
| Ignoring response time in safety distance calculations | Unsafe light curtain placement |
| Exceeding contact ratings or skipping the fuse | Contact welding and loss of safety function |
| Placing the reset where the operator cannot see the hazard zone | Restart with a person in the danger zone |
| Daisy-chaining many interlock switches | Fault masking, reduced diagnostic coverage |
| Treating relay auxiliary contacts as safety outputs | Not evaluated for safety integrity |
| Not re-validating after a controller program edit | Unverified safety behavior |

Behavior, ratings, and certified limits vary by manufacturer and product revision. Always apply the manufacturer's safety manual, certificate scope, and datasheet over general guidance.

**Conclusion**

Safety relays and safety controllers form the logic core of machine safety functions. Relays suit small, fixed functions with minimal cost. Configurable safety controllers and safety PLCs scale to many functions, safe networking, and integrated safe motion. Correct implementation requires the full chain (inputs, logic, outputs), monitored resets, feedback loops, quantified PL or SIL, a verified safety distance based on response time, and documented validation.

**Related Topics**

- Risk assessment and Required Performance Level (PLr) determination
- SISTEMA and Performance Level calculation
- Emergency stop circuits and stop categories
- Safety interlock devices and guard locking (ISO 14119)
- Light curtains, laser scanners, and muting
- Safe drive functions (STO, SS1, SLS, SDI) per IEC 61800-5-2
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE)
- PLCopen Safety function blocks and safety program change management
- Safety validation and functional testing (ISO 13849-2)
- Collaborative robot safety and speed-and-separation monitoring