## Safety PLC Programming


### Overview

A **safety PLC** (also called a safety controller or F-CPU) is a programmable controller certified to execute **safety functions** that reduce risk to people and equipment, such as emergency stop, guard monitoring, light-curtain muting, two-hand control and safe motion limits. **Safety PLC programming** is the discipline of designing, coding, verifying, validating and maintaining that logic in line with functional safety standards.

It differs from standard PLC programming in four main ways:

- **Certified hardware and firmware:** The controller is built on redundant, self-testing architectures (typically 1oo2 dual-channel with cross-comparison) and is certified by a notified body (e.g., TÜV, UL, exida) to a given SIL/PL.
- **Restricted programming model:** Only a limited-variability subset of IEC 61131-3 is allowed, built mostly from certified function blocks.
- **Process rigor:** Programming happens inside a safety lifecycle with a requirements specification, review, validation, change control and signed or checksummed program versions.
- **Fail-safe behavior:** Any detected fault drives outputs to a defined safe state (normally de-energized), a behavior called passivation.

> Educational note: Actual machine safety design must be performed by competent persons using the manufacturer's safety manual, a documented risk assessment and applicable local regulations. Behavior, parameter names and certification limits vary by vendor, product and firmware version.

### Standards and Regulatory Framework

| Standard | Scope | Relevance to Safety PLC Programming |
| --- | --- | --- |
| ISO 12100 | General principles of risk assessment and risk reduction for machinery | Defines the hazard identification and risk reduction process that produces the safety functions |
| ISO 13849-1 / -2 | Safety-related parts of control systems; Performance Level (PL a–e), Categories B/1/2/3/4; validation | Primary machinery standard; contains software requirements for safety-related application software (SRASW) |
| IEC 62061 | Functional safety of machinery control systems; SIL-based | Alternative to ISO 13849-1, expressed in SIL and PFHd |
| IEC 61508 | Generic functional safety of E/E/PE systems (SIL 1–4) | Basis for certification of safety PLC hardware and firmware |
| IEC 61131-6 | Functional safety requirements for PLCs | Defines requirements for safety PLCs and their programming tools |
| IEC 61131-3 | PLC programming languages | Source of LD, FBD, ST, SFC; safety programming uses a limited subset |
| IEC 60204-1 | Electrical equipment of machines | Stop categories 0/1/2, emergency stop requirements |
| ISO 13850 | Emergency stop function | Latching, reset behavior, no restart on reset |
| ISO 13851 | Two-hand control devices | Types I, II, III |
| ISO 13855 | Positioning of protective equipment relative to approach speed | Safety distance calculation |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) | Type 2/4 ESPE, OSSD outputs |
| IEC 61784-3 | Functional safety fieldbus profiles | Basis for PROFIsafe, CIP Safety, FSoE and others |
| IEC 61800-5-2 | Safety functions of adjustable speed drives | STO, SS1, SS2, SLS, SDI and others |
| IEC 62443 | Industrial cybersecurity | Protects safety programs and the controller from unauthorized change |
| PLCopen Safety | Vendor-independent safety function block library | Standardized blocks such as SF_EmergencyStop |

Edition numbers and national adoptions (EN, ANSI, etc.) change over time, so confirm the current edition applicable to your project and region.

### Core Safety Concepts

#### Risk Assessment and Required Performance

A safety function's required integrity is derived from a risk assessment. In ISO 13849-1, the risk graph produces a **Required Performance Level (PLr)** from three parameters:

- **S:** Severity of injury (S1 slight and reversible, S2 serious and irreversible)
- **F:** Frequency or duration of exposure (F1 seldom/short, F2 frequent/long)
- **P:** Possibility of avoiding or limiting harm (P1 possible under conditions, P2 scarcely possible)

| S | F | P | PLr |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

#### PL, SIL and PFHd

For high-demand or continuous mode, integrity is expressed as the average probability of dangerous failure per hour (PFHd):

| PL | SIL (approx.) | PFHd range (1/h) |
| --- | --- | --- |
| a | none | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | SIL 1 | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | SIL 1 | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | SIL 2 | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | SIL 3 | $\geq 10^{-8}$ to $< 10^{-7}$ |

PL and SIL are not interchangeable. PL also depends on architecture (category), diagnostic coverage and common-cause failure measures, not only the PFHd value.

For a safety function made of subsystems in series (sensor, logic, actuator), PFHd values add:

$$PFH_{d,total} = PFH_{d,sensor} + PFH_{d,logic} + PFH_{d,actuator}$$

#### Categories, MTTFd, DC and CCF

| Category | Structure | Key behavior | Max PL |
| --- | --- | --- | --- |
| B | Single channel | Basic principles; fault can cause loss of the safety function | a/b |
| 1 | Single channel | Well-tried components and principles | c |
| 2 | Single channel plus test channel | Periodic testing of the safety function | d |
| 3 | Dual channel | Single fault does not cause loss of the safety function; some faults may accumulate undetected | e |
| 4 | Dual channel | Single fault detected in time and fault accumulation considered; high DC | e |

- **MTTFd bands:** Low is 3 to less than 10 years, medium is 10 to less than 30 years, and high is 30 to 100 years (capped at 100).
- **DC bands:** None is below 60%, low is 60% to less than 90%, medium is 90% to less than 99%, and high is 99% or more.
- **CCF:** Common-cause failure measures need a minimum score of 65 points in ISO 13849-1 Annex F for Categories 2, 3 and 4.
- **Mission time:** ISO 13849-1 assumes 20 years.

For electromechanical components (e.g., safety contactors, relays) with a $B_{10d}$ value:

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}$$



$$n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

Here $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between the start of two consecutive cycles in seconds.

**Key Points**

- The safety PLC itself usually contributes a very small share of the total PFHd. Sensors and actuators (contactors) often dominate.
- Vendor safety manuals provide the PFHd/PL/SIL values for the controller and I/O to use in the calculation, and tools such as SISTEMA are commonly used for the calculation.
- A high-PL safety PLC does not make a poorly designed safety function safe. Architecture, wiring and program logic must all comply.

### Safety PLC Architecture

A typical safety PLC uses two independent processing channels that run the same (or diverse) code and continuously cross-compare results, memory and timing. A mismatch triggers a safe stop. Safety I/O modules apply similar redundancy and test mechanisms (test pulses, readback, internal diagnostics).

```mermaid
flowchart LR
    SENS["Safety Sensors<br/>E-Stop, Gate Switch, Light Curtain"] -->|"dual-channel, test pulses"| FIN["Safety Input Module<br/>(F-DI)"]
    FIN -->|"black channel + safety layer"| SCPU
    subgraph SCPU["Safety Controller (1oo2)"]
        CHA["Channel A<br/>Processor + Memory"] <-->|"cross-compare"| CHB["Channel B<br/>Processor + Memory"]
    end
    SCPU -->|"black channel + safety layer"| FOUT["Safety Output Module<br/>(F-DO)"]
    FOUT --> ACT["Contactors K1/K2 or Drive STO"]
    ACT -.->|"EDM feedback"| FIN
    SCPU <-->|"non-safety data only"| STD["Standard PLC / HMI<br/>(diagnostics, commands)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="100%" role="img" aria-labelledby="svgT svgD">
<title id="svgT">Safety Function Response Chain (svg_diagram)</title>
<desc id="svgD">Five blocks from sensor to hazardous motion with time bands t1 for the protective system and t2 for the machine stopping time.</desc>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety Function Response Chain (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="80" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sensor /</text>
<text x="80" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Guard Device</text>
<rect x="170" y="50" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="230" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety Input</text>
<text x="230" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Module</text>
<rect x="320" y="50" width="120" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="380" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety CPU</text>
<text x="380" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Logic</text>
<rect x="470" y="50" width="120" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="530" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Safety Output /</text>
<text x="530" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Contactor</text>
<rect x="620" y="50" width="120" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="680" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Hazardous</text>
<text x="680" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Motion Stops</text>
<line x1="140" y1="80" x2="168" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="80" x2="318" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="80" x2="468" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="80" x2="618" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="20" y1="140" x2="590" y2="140" stroke="#1e3a8a" stroke-width="3" />
<line x1="20" y1="132" x2="20" y2="148" stroke="#1e3a8a" stroke-width="3" />
<line x1="590" y1="132" x2="590" y2="148" stroke="#1e3a8a" stroke-width="3" />
<text x="305" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">t1: response time of the protective system (device + I/O + bus + logic + output)</text>
<line x1="620" y1="140" x2="740" y2="140" stroke="#991b1b" stroke-width="3" />
<line x1="620" y1="132" x2="620" y2="148" stroke="#991b1b" stroke-width="3" />
<line x1="740" y1="132" x2="740" y2="148" stroke="#991b1b" stroke-width="3" />
<text x="680" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">t2: machine stop</text>
<text x="380" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Total stopping time T = t1 + t2 (used in the minimum safety distance calculation)</text>
<text x="380" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Values are determined from datasheets, safety manuals and measurement on the real machine.</text>
</svg>

#### Comparison of Safety Solutions

| Aspect | Safety Relay | Standard PLC | Safety PLC |
| --- | --- | --- | --- |
| Logic | Hardwired, fixed | Freely programmable, not certified | Programmable, certified, restricted |
| Flexibility | Low | High | Medium to high |
| Diagnostics | Limited LED indication | Application-defined | Extensive, with diagnostic codes |
| Scalability | Poor for large systems | Good | Good (distributed safe I/O over a safety fieldbus) |
| Safety integrity | Up to PL e/SIL 3 per device | Not suitable for safety functions | Up to PL e/SIL 3 |
| Typical use | A few safety functions | Non-safety control | Many safety functions, zoning, safe motion |

### Safety Lifecycle

Safety programming follows a documented lifecycle, often modeled as a V-model. The program is derived from requirements, and each design step has a matching verification or validation step.

```mermaid
flowchart TD
    A["Risk assessment (ISO 12100)"] --> B["Define safety functions + required PLr/SIL"]
    B --> C["Safety Requirements Specification (SRS)"]
    C --> D["Architecture design: sensors, logic, actuators, categories"]
    D --> E["Verify PL/SIL: PFHd, DC, CCF, MTTFd"]
    E --> F["Safety program design + coding (LVL: LD/FBD)"]
    F --> G["Code review + static checks + offline test"]
    G --> H["Commissioning + validation on machine"]
    H --> I{"All safety functions<br/>validated?"}
    I -- "No" --> F
    I -- "Yes" --> J["Document + record safety signature/CRC + release"]
    J --> K["Operation, proof tests, maintenance"]
    K --> L{"Modification<br/>required?"}
    L -- "Yes" --> A
    L -- "No" --> K
```

Typical deliverables:

- **Safety Requirements Specification (SRS):** Each safety function with trigger, reaction, safe state, response time, reset type, required PL/SIL and stop category.
- **Cause-and-effect matrix:** Maps safety inputs to safety outputs and zones.
- **Safety program documentation:** Printouts or exports, version, signature or CRC, parameter lists.
- **Validation report:** Test cases, expected results, actual results, sign-off.

### Programming Languages and Language Restrictions

ISO 13849-1 and IEC 61131-6 require **limited variability languages (LVL)** for safety-related application software. LVL means a restricted, predictable set of instructions with a limited range of configurable functions. In practice this means:

- **Ladder Diagram (LD)** and **Function Block Diagram (FBD)** are the dominant safety languages. Some platforms add vendor-specific graphical editors (e.g., TwinSAFE's safety editor).
- **Structured Text** is generally not available for safety logic in most safety programming environments (varies by vendor and certification scope).
- **Typical restrictions** (vendor dependent):
  - No pointers or indirect addressing
  - No dynamic memory allocation
  - No recursion
  - No unbounded loops
  - Limited or no floating-point data types
  - Restricted data types (BOOL/SAFEBOOL, INT, TIME, some WORD/DWORD)
  - Mostly certified function blocks, with limited custom logic
- **Safety function blocks** are pre-certified, so the programmer configures and connects them instead of implementing the underlying logic.

### Safety Data Types and Execution Model

#### Safety Data Types

Platforms typically keep **safety-typed data** (e.g., SAFEBOOL in PLCopen, safety tags in Rockwell, F-DBs in Siemens) separate from standard data. The compiler or runtime prevents unintended mixing, and data copied from standard to safe variables needs explicit handling.

#### Execution Model

- **Cyclic execution:** The safety program runs in a dedicated safety task or F-runtime group with a fixed period.
- **Watchdog:** If the safety task overruns its watchdog or monitoring time, the controller enters a safe state.
- **Deterministic timing:** Event-driven or interrupt-based logic is avoided or heavily restricted.
- **Safety task priority:** Safety tasks are scheduled so they cannot be starved by standard tasks. Details vary by platform.
- **Two-cycle worst case:** In worst-case response time calculations, input changes may be detected after up to one cycle and acted on within another, so many vendors specify formulas that include two safety cycle times.

### PLCopen Safety Function Blocks

The PLCopen Safety specification standardizes function block names and interfaces. Many vendors implement equivalents with different names or parameters. Verify exact semantics in your platform's library documentation.

| Function Block | Purpose |
| --- | --- |
| SF_EmergencyStop | Evaluates an emergency stop input with manual or automatic reset |
| SF_EDM | External device monitoring of contactors or valves via feedback contacts |
| SF_Equivalent | Evaluates two equivalent (same-polarity) channels with discrepancy time |
| SF_Antivalent | Evaluates two antivalent (opposite-polarity) channels with discrepancy time |
| SF_GuardMonitoring | Monitors a guard door with two switches |
| SF_GuardLocking | Monitors and controls a guard with a locking mechanism |
| SF_ESPE | Evaluates ESPE (light curtain) OSSD outputs |
| SF_TwoHandControlTypeII / III | Two-hand control with synchronism monitoring |
| SF_ModeSelector | Operating mode selection with safe interlock |
| SF_EnableSwitch | Three-position enabling device evaluation |
| SF_MutingSeq / SF_MutingPar / SF_MutingPar_2Sensor | Temporary suspension of an ESPE during material transport |
| SF_TestableSafetySensor | Sensor with test input and test monitoring |
| SF_OutControl | Output control with restart interlock and process request |
| SF_SafetyRequest | Safe request signal handling |

Common interface conventions:

| Signal | Meaning |
| --- | --- |
| Activate | Enables the function block |
| S_ prefix | Safety-related input or output (SAFEBOOL) |
| S_StartReset / S_AutoReset | Reset and restart behavior selection |
| Reset | Non-safety reset for acknowledging errors |
| Ready | Block is active and initialized |
| Error / DiagCode | Fault indication and diagnostic code for the standard program or HMI |

PLCopen Safety Part 2 extends the library to safe motion functions (e.g., SF_SafeStop1, SF_SafelyLimitSpeed, SF_SafeDirection). Vendor support varies.

### Core Programming Patterns

#### Dual-Channel Evaluation and Discrepancy Time

Two redundant contacts must change state within a defined **discrepancy time**. If they do not, a fault (stuck contact, wiring fault, tampering) is assumed.

- **Equivalent channels:** Both contacts are expected to have the same state (e.g., two NC contacts of an e-stop).
- **Antivalent channels:** One NC and one NO contact are expected to have opposite states.
- **Discrepancy time:** It must be long enough to avoid nuisance trips from mechanical differences, but short enough to detect faults promptly. Typical values are tens to hundreds of milliseconds and depend on the device and the risk assessment.
- **Fault latching:** After a discrepancy fault, both channels typically have to return to the safe state before the fault is cleared and acknowledged.

#### Manual Reset and Restart Interlock

After an emergency stop or guard opening, the safety function must not restart the machine automatically. A **monitored manual reset** acts on the **falling edge** (release) of the reset button, so a button stuck in the pressed state or a taped-down button cannot cause a reset.

```pascal
(* Monitored manual reset - ILLUSTRATIVE ONLY.
   Normally implemented by certified function blocks, not custom code. *)
FT(CLK := RST_PB);                        // F_TRIG: detects button release

IF NOT InputsHealthy THEN                 // any stop demand or fault
    ResetArmed := FALSE;
    SafeOut    := FALSE;
ELSE
    IF RST_PB THEN
        ResetArmed := TRUE;               // button pressed while inputs healthy
    END_IF;
    IF ResetArmed AND FT.Q THEN           // act on release
        SafeOut    := TRUE;
        ResetArmed := FALSE;
    END_IF;
END_IF;
```

```mermaid
stateDiagram-v2
    [*] --> SafeState : Power-up / Init
    SafeState --> WaitReset : Inputs healthy, discrepancy OK
    WaitReset --> Run : Reset pressed and released (falling edge)
    Run --> SafeState : E-Stop pressed / Guard opened
    Run --> Fault : Discrepancy exceeded / EDM fault / Comms loss
    Fault --> SafeState : Fault removed and acknowledged
    SafeState --> SafeState : Stop demand still present
```

Practical rules:

- Reset devices should be located outside the hazardous zone, with a view of the entire hazard area (ISO 13850 and machine-specific standards).
- Reset must never itself start hazardous motion. Restart of the machine is a separate, normal start command.
- Some platforms enforce a valid press-duration window for the reset signal. Parameters vary by vendor.

#### External Device Monitoring (EDM)

EDM verifies that contactors or valves actually de-energized, using feedback (mirror or NC) contacts.

- Before enabling the output, the feedback contacts must report "released."
- After commanding the output off, the feedback must return to the released state within the **monitoring time**.
- If a contactor welds, the EDM function detects it and prevents re-energizing, which helps preserve Category 3/4 behavior.
- The monitoring time must be longer than the slowest legitimate contactor drop-out and pick-up, but not so long that a welded contact remains undetected too long.

#### Guard Locking, Muting, Two-Hand Control, Modes and Enabling

| Pattern | Key Programming Considerations |
| --- | --- |
| Guard with interlock | Dual-channel switches, discrepancy monitoring, restart interlock |
| Guard locking | Lock released only after safe standstill or timer, unlock request logic, locked-and-closed feedback |
| Light curtain (ESPE) | OSSD pair evaluation, restart interlock or automatic reset by risk assessment |
| Muting | Sensor sequence and timing validation, maximum muting time, muting lamp, override rules |
| Two-hand control | Simultaneous actuation window (ISO 13851 sets the maximum, typically 0.5 s), release of both before restart |
| Mode selector | Safe interlock between automatic, setup and maintenance modes, no mode change while hazardous motion is active |
| Enabling switch | Three-position device: only the middle position enables, panic position and release both stop |

#### Safe Motion and Stop Functions

Drive-based safety functions defined in IEC 61800-5-2 are commonly requested by the safety PLC through safe signals or safety fieldbus telegrams:

| Function | Description |
| --- | --- |
| STO | Safe Torque Off: removes torque-producing energy, equivalent to stop Category 0 |
| SS1 | Safe Stop 1: controlled deceleration then STO, equivalent to stop Category 1 |
| SS2 | Safe Stop 2: controlled deceleration then safe operating stop, equivalent to stop Category 2 |
| SOS | Safe Operating Stop: holds position with monitored standstill |
| SLS | Safely Limited Speed |
| SSM | Safe Speed Monitor |
| SDI | Safe Direction |
| SLP | Safely Limited Position |
| SBC | Safe Brake Control |

IEC 60204-1 stop categories: **Category 0** is an uncontrolled stop by immediate power removal, **Category 1** is a controlled stop followed by power removal, and **Category 2** is a controlled stop with power remaining available to the actuators.

#### Passivation and Reintegration

- **Passivation:** When a safety I/O module, communication link or channel fails, the safety program receives **fail-safe values** (typically 0 or FALSE) instead of the real process value, and affected outputs are driven to their safe state.
- **Reintegration:** Once the fault is cleared, the module typically does not return to normal operation automatically. A user acknowledgement (often via a dedicated acknowledgement function block or an HMI button routed through a safety-compliant path) is required.
- **Design implication:** The safe state must be reachable without relying on any actively powered signal. De-energize-to-trip is the standard principle.

#### Data Exchange Between Safety and Standard Programs

| Direction | Common Practice |
| --- | --- |
| Safety to standard | Allowed for diagnostics, status and HMI. Standard data is treated as non-safe and must not be used to make safety decisions. |
| Standard to safety | Restricted. Examples: non-safe request or acknowledgement signals that can only make the system safer, or values subject to a separate safety validation (e.g., two-step confirmation) |
| Safety to safety (between controllers) | Uses certified safety communication (e.g., produced/consumed safety tags, F-communication blocks, FSoE connections) |

Standard signals that can **enable hazardous operation** (e.g., a start command) must never bypass the safety logic. The standard program may request, but only the safety program grants release.

### Safety I/O and Wiring Considerations

- **Dual-channel inputs:** Each safety device is wired to two input channels, ideally from separate sources or with test pulses, so short circuits between channels can be detected.
- **Test pulses:** Short pulses on the supply of a safety input detect short circuits to 24 V and cross-circuits. Capacitive loads or long cables may interfere. Some platforms allow test pulse configuration, but disabling them changes the fault exclusion assumptions and must be justified.
- **OSSD outputs:** Light curtains and scanners usually have two OSSD outputs with internal tests. Connect and configure inputs per the device manual.
- **Output switching:** P-switching (high side), PP-switching (both lines switched) and relay outputs have different fault characteristics. PP-switching is common for higher categories.
- **Input filter times:** They add to response time and affect discrepancy and bounce handling.
- **Cable and wiring practices:** Separate safety cable routing from power cables, apply fault exclusions only as permitted by ISO 13849-2, and protect against cross-circuits through proper cabling.
- **Safety device addressing:** Safety modules usually have unique addresses (DIP switches or configured safety IDs) to guard against misrouted telegrams.

### Safety Communication Protocols

Safety fieldbus protocols use the **black channel** principle: the underlying network (Ethernet, PROFINET, EtherCAT, etc.) is not assumed to be safe. A safety layer added at both ends detects transmission errors.

| Protocol | Underlying Network | Typical Maximum Rating |
| --- | --- | --- |
| PROFIsafe | PROFIBUS, PROFINET | SIL 3 / PL e |
| CIP Safety | EtherNet/IP, DeviceNet | SIL 3 / PL e |
| FSoE (Fail Safe over EtherCAT) | EtherCAT | SIL 3 / PL e |
| openSAFETY | POWERLINK, SERCOS III, and others | SIL 3 / PL e |
| CC-Link IE Safety | CC-Link IE | SIL 3 / PL e |
| ASi Safety at Work | AS-Interface | SIL 3 / PL e |
| IO-Link Safety | IO-Link | SIL 3 / PL e |

Typical error-detection mechanisms:

| Transmission Error | Typical Countermeasure |
| --- | --- |
| Corruption | CRC check |
| Repetition, deletion, resequencing | Sequence or consecutive numbering |
| Insertion, masquerade | Unique connection ID / safety address / authenticity check |
| Delay | Watchdog or timeout monitoring |
| Memory failure in network components | Data integrity checks and redundancy |

Guidance in IEC 61784-3 commonly budgets only a small fraction (often around 1%) of the SIL limit to each safety communication channel. Check the specific protocol's certification report for the actual allocation.

**Key Points**

- Safety communication timeouts (e.g., F-watchdog time) must be tuned to the network's real worst-case latency and jitter. Values that are too short cause nuisance trips, and values that are too long increase response time.
- Safety addresses must be unique per safety network and consistent between configuration and device.

### Response Time and Safety Distance

The total response time of a safety function is the sum of the contributions along the chain:

$$T_{resp} = T_{sensor} + T_{in} + T_{bus,in} + T_{PLC} + T_{bus,out} + T_{out} + T_{actuator}$$

For a presence-sensing device mounted at a distance from a hazard, ISO 13855 gives the minimum safety distance:

$$S = K \cdot T + C$$

where $S$ is the minimum distance in mm, $K$ is the approach speed (2000 mm/s, or 1600 mm/s when the result exceeds 500 mm), $T$ is the total stopping time in seconds (protective system response plus machine stopping time), and $C$ is an additional distance depending on detection capacity (for light curtains with detection capacity $d \leq 40$ mm, $C = 8(d - 14)$ mm).

**Example**

| Contribution | Illustrative Value |
| --- | --- |
| Light curtain OSSD response | 15 ms |
| Input module filter and processing | 6 ms |
| Safety bus, input to CPU | 8 ms |
| Safety CPU worst case (2 × 10 ms cycle) | 20 ms |
| Safety bus, CPU to output | 8 ms |
| Output module | 5 ms |
| Contactor release | 30 ms |
| **t1 (protective system)** | **92 ms** |
| **t2 (machine stopping time, measured)** | **208 ms** |
| **T = t1 + t2** | **300 ms** |

With $d = 30$ mm, $C = 8 \times (30 - 14) = 128$ mm.

First attempt with $K = 2000$ mm/s: $S = 2000 \times 0.3 + 128 = 728$ mm, which exceeds 500 mm. Recalculating with $K = 1600$ mm/s:

$$S = 1600 \times 0.3 + 128 = 608 \text{ mm}$$

All values above are illustrative. Use datasheet, safety manual and measured values, and confirm the calculation method against the current edition of ISO 13855 and any machine-specific standard.

Any change to the safety cycle time, filter times, network configuration or machine braking performance requires recalculating the response time and safety distance.

### Platform-Specific Notes

| Platform | Typical Hardware | Engineering Software | Safety Languages | Safety Communication |
| --- | --- | --- | --- | --- |
| Siemens | S7-1200F / S7-1500F, ET 200 F-modules | TIA Portal with STEP 7 Safety | F-LAD, F-FBD | PROFIsafe |
| Rockwell Automation | GuardLogix 5580 / Compact GuardLogix 5380 | Studio 5000 Logix Designer | Safety task with LD / FBD | CIP Safety |
| Beckhoff | TwinSAFE logic terminals and I/O | TwinCAT 3 with Safety Editor | Graphical safety editor | FSoE |
| Omron | NX safety CPU and I/O | Sysmac Studio | Safety FBD | FSoE |
| Pilz | PSS 4000 | PAS4000 | Safety function blocks | SafetyNET p |
| Schneider Electric | Modicon M580 Safety | EcoStruxure Control Expert | LD / FBD | Ethernet-based safety I/O |
| Mitsubishi Electric | MELSEC iQ-R safety CPU | GX Works3 | Ladder-based safety programs | CC-Link IE Safety |

Product families and software change over time. Confirm current models and capabilities in vendor documentation.

#### Siemens Notes

- **F-blocks:** The Safety library includes F-blocks such as ESTOP1 (emergency stop), FDBACK (feedback monitoring), SFDOOR (safety door), TWO_H_EN (two-hand control), MUTING and acknowledgement blocks (ACK_GL, ACK_OP).
- **F-runtime groups and F-monitoring times:** F-runtime groups run in a dedicated cycle, and F-monitoring times and F_WD_TIME values for PROFIsafe must be configured with realistic worst-case values.
- **Safety program signature:** The collective signature identifies the validated safety program. Any change alters it, so the signature is recorded at acceptance.
- **Safety administration:** Access to safety program changes is protected by a password, and a mode that allows changes to the safety program should only be enabled during authorized work.
- **Passivation and reintegration:** Reintegration after faults requires acknowledgement through ACK_REI-style inputs on F-I/O handling blocks.

#### Rockwell Notes

- **Safety task:** A periodic safety task runs separately from standard tasks, with its own watchdog.
- **Safety tags and mapping:** Safety tags are only writable by the safety task. Standard tags can be mapped into the safety task but are not intended to control safety functions.
- **Safety instructions:** Instructions such as DCS (dual-channel stop), DCST (dual-channel stop with test), ESTOP, CROUT (configurable redundant output) and RIN (redundant input) are certified building blocks. Instruction names vary by software version.
- **Safety signature and lock:** The safety signature uniquely identifies the safety program, and a safety lock (password) limits modification.
- **Safety network number (SNN):** It identifies each CIP Safety network segment and must be unique to prevent misrouted safety telegrams.

#### Beckhoff Notes

- **TwinSAFE logic:** Safety logic runs on certified logic terminals (and compatible I/O) with a graphical safety editor and function blocks such as emergency stop, EDM, restart, muting and two-hand control.
- **FSoE connections:** Each safety I/O device is linked through a configured connection with unique FSoE addresses.
- **Verification:** The safety project uses a project CRC that is recorded for validation.

### Worked Example: Robot Cell Safeguarding

**Example**

A robotic cell has a dual-channel emergency stop, a dual-channel interlocked access gate, a reset button and two series-connected safety contactors (K1, K2) that disconnect power to the robot. Each contactor has a mirror NC contact wired as feedback.

| Signal | Type | Description |
| --- | --- | --- |
| ES1_A, ES1_B | Safety input | E-stop NC contacts, channels A and B |
| GATE_A, GATE_B | Safety input | Interlock switch NC contacts |
| RST_PB | Safety input | Reset pushbutton (NO) |
| K1_FB, K2_FB | Safety input | Contactor feedback (mirror contacts) |
| K1_CMD, K2_CMD | Safety output | Contactor coil commands |
| ERR_ACK | Standard input | Non-safe error acknowledgement |
| Diag_* | Standard output | Diagnostic codes for HMI |

```pascal
(* ILLUSTRATIVE ONLY - PLCopen Safety style, shown in textual form.
   Real safety logic is created in the vendor's certified safety editor (LD/FBD)
   using certified instructions. Parameter names and semantics vary by vendor. *)

PROGRAM Safety_Cell1
VAR
    // Safety inputs
    ES1_A, ES1_B     : SAFEBOOL;
    GATE_A, GATE_B   : SAFEBOOL;
    RST_PB           : SAFEBOOL;
    K1_FB, K2_FB     : SAFEBOOL;
    // Safety outputs
    K1_CMD, K2_CMD   : SAFEBOOL;
    SafeEnable       : SAFEBOOL;
    // Standard (non-safe) variables
    ERR_ACK          : BOOL;
    Diag_EStop, Diag_Gate, Diag_Edm : WORD;
    // Function block instances
    EStopEqv : SF_Equivalent;
    EStop    : SF_EmergencyStop;
    Guard    : SF_GuardMonitoring;
    Edm      : SF_EDM;
END_VAR

// 1. Evaluate E-Stop channels with discrepancy monitoring
EStopEqv(Activate := TRUE,
         S_ChannelA := ES1_A, S_ChannelB := ES1_B,
         DiscrepancyTime := T#100ms);

// 2. E-Stop with manual reset
EStop(Activate := TRUE,
      S_EStopIn := EStopEqv.S_EquivalentOut,
      S_StartReset := RST_PB, S_AutoReset := FALSE,
      Reset := ERR_ACK);

// 3. Gate monitoring with manual reset
Guard(Activate := TRUE,
      S_GuardSwitch1 := GATE_A, S_GuardSwitch2 := GATE_B,
      DiscrepancyTime := T#200ms,
      S_StartReset := RST_PB, S_AutoReset := FALSE,
      Reset := ERR_ACK);

// 4. Combine safety conditions (AND = both must be satisfied)
SafeEnable := EStop.S_EStopOut AND Guard.S_GuardMonitoring;

// 5. Contactor control with feedback monitoring
Edm(Activate := TRUE,
    S_OutControl := SafeEnable,
    S_EDM1 := K1_FB, S_EDM2 := K2_FB,
    MonitoringTime := T#300ms,
    Reset := ERR_ACK);

K1_CMD := Edm.S_EDM_Out;
K2_CMD := Edm.S_EDM_Out;

// 6. Diagnostics to the standard program (one-way, non-safety use)
Diag_EStop := EStop.DiagCode;
Diag_Gate  := Guard.DiagCode;
Diag_Edm   := Edm.DiagCode;
END_PROGRAM
```

**Output**

| Condition | Expected Behavior |
| --- | --- |
| Power-up, all inputs healthy, no reset yet | K1/K2 remain de-energized (waiting for reset) |
| Reset pressed and released | EStop and Guard outputs go TRUE, `SafeEnable` goes TRUE, EDM enables K1/K2 if feedback shows released |
| E-stop pressed | `SafeEnable` goes FALSE, K1/K2 de-energize, the machine stops, and a manual reset is required after the button is released |
| Gate opened | Same as above, with reset required after the gate is closed |
| E-stop channels disagree longer than 100 ms | Discrepancy fault, safe state, and the fault must be cleared and acknowledged |
| K1 welded (feedback stuck) | EDM monitoring time expires, fault reported, restart is blocked until the fault is repaired |
| Network or module failure | Affected inputs passivated to FALSE, outputs de-energized, and reintegration requires acknowledgement |

Design notes:

- The reset button is shared between the e-stop and guard functions in this illustration. Whether it covers one zone or several, and where it is installed, must follow the risk assessment.
- Diagnostics flow only from safety to standard. The standard program cannot write into `SafeEnable`.

### Verification, Validation and Change Management

#### Verification (Is the program built right?)

- Compare the program against the SRS and the cause-and-effect matrix.
- Perform peer code review and, where supported, tool-based consistency checks.
- Run the PL/SIL calculation (for example with SISTEMA) using manufacturer data.
- Check that safety function blocks are used within their certified conditions.

#### Validation (Is it the right program on the real machine?)

- **Functional tests:** Every safety function is triggered and the reaction, response time, reset behavior and diagnostics are recorded.
- **Fault injection tests:** Wire breaks, short circuits, cross-circuits, channel discrepancies, contactor feedback faults, network disconnection and power loss are simulated where practical.
- **Response time measurement:** Measured worst-case values are compared with the calculated T used for the safety distance.
- **Stop performance:** Stopping time and distance are measured under worst-case conditions (maximum load and speed, and worn brakes where applicable).

#### Change Management

- Use a **safety signature or checksum** (names vary by vendor) to prove that the running program equals the validated program.
- Every change to the safety program triggers impact analysis and re-validation of affected safety functions.
- Maintain version control, change logs and backups of the validated project.
- Protect access with passwords, role-based access and controller mode or key switch locking, consistent with IEC 62443 guidance.
- Treat replacement of safety modules as a configuration change that needs address and parameter verification and a functional test.

### Diagnostics and Troubleshooting

| Symptom | Probable Causes | Typical Remedy |
| --- | --- | --- |
| Discrepancy error on a dual-channel input | Mismatched contacts, wiring fault, discrepancy time too short, switch misalignment | Check wiring and device alignment, then adjust discrepancy time only within risk assessment limits, clear and acknowledge |
| Safety module passivated after network event | Communication loss, watchdog (F_WD_TIME) too short, network jitter, power dip | Check network health, verify watchdog configuration, acknowledge reintegration |
| Safety controller stops on watchdog or cycle overrun | Program too large, safety task period too short, high CPU load | Optimize the safety program, adjust the task period or monitoring time, then recalculate response time |
| Signature or CRC mismatch after download | Program changed since validation | Compare versions, re-validate affected functions, record the new signature |
| EDM fault | Welded contactor, feedback wiring fault, monitoring time too short | Inspect and replace contactor, check feedback wiring, review monitoring time |
| Spurious input faults | Test pulse interference from capacitive loads or long cables | Review cabling and device specifications, change the wiring or device, adjust test pulse settings only as permitted |
| Safety address or ID mismatch | Duplicate address, incorrect DIP setting, wrong module replacement | Correct the address, verify the configuration and the SNN or F-address |
| Reset does not enable outputs | Stop demand still active, reset not performed on falling edge, reset window violated | Check input states and diagnostic codes, verify reset wiring and timing |

Behavior and diagnostic code meanings differ by vendor. Use the platform's diagnostic documentation.

### Common Mistakes and Best Practices

**Common mistakes**

- Using the standard program to bypass, force or override safety logic
- Copying standard values into safety logic without validation
- Using automatic reset where the risk assessment requires manual reset
- Choosing discrepancy or monitoring times arbitrarily, without considering real device behavior
- Forgetting to recalculate response time and safety distance after changing network, cycle or machine parameters
- Skipping fault injection tests and testing only the "happy path"
- Allowing uncontrolled access to safety program modification
- Replacing safety modules without verifying address, parameters and the safety signature

**Best practices**

- Organize the safety program by safety zone and function, with consistent naming and an up-to-date cause-and-effect matrix
- Prefer certified function blocks over custom logic
- Keep logic simple, readable and modular
- Use de-energize-to-trip principles and defined safe states
- Provide clear diagnostics for operators and maintenance, with safety-to-standard data flow only
- Document assumptions, fault exclusions and test results
- Define proof test and maintenance intervals with the manufacturer's data and the risk assessment

**Key Points**

- Safety PLC programming is a lifecycle activity: risk assessment, specification, design, verification, validation and controlled change.
- Programs are built from certified blocks in limited variability languages, with strict separation from standard logic.
- Achieved integrity depends on the whole safety function (sensor, logic and actuator), architecture, diagnostics and wiring, not only on the safety PLC's rating.
- Fail-safe behavior (passivation, reintegration acknowledgement, monitored reset and EDM) is central to correct safety logic design.
- Response time and safety distance calculations must be repeated whenever timing-relevant parameters change.

**Conclusion**

Safety PLC programming combines certified hardware, restricted languages and rigorous engineering process to implement safety functions that protect people. A correct implementation follows the safety lifecycle: it derives requirements from risk assessment, uses certified function blocks with sound dual-channel evaluation, monitored reset and EDM, applies fail-safe reactions, calculates and measures response times, and validates the result with functional and fault-injection testing. Strict change control ensures the validated program stays the running program throughout the machine's life.

**Related Topics**

- Risk assessment methods (ISO 12100, hazard identification, risk graphs)
- Performance Level calculation with SISTEMA
- Safety relays and safety input devices (E-stops, interlocks, light curtains, safety mats)
- Safe drive functions (STO, SS1, SLS, SDI) and drive-based safety integration
- Safety fieldbus configuration (PROFIsafe, CIP Safety, FSoE)
- Muting and presence-sensing device design
- Lockout and tagout integration with machine safety
- Functional safety in process industries (IEC 61511, SIS design)
- Cybersecurity for safety systems (IEC 62443)
- Safety validation test planning and documentation templates