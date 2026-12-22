## Safety Interlocks and Emergency Stop Circuits


### Overview

A **safety interlock** is a protective arrangement that prevents a hazardous machine or process function from starting or continuing unless defined safe conditions exist. A typical example is a guard door that must be closed before a robot cell can move. An **emergency stop (E-stop)** is a complementary protective measure that lets a person bring a hazardous situation to a stop as quickly as possible, with a single action. Both are implemented as **safety functions**: a sensing element, a logic element, and a final element (contactor, safe drive input, shutdown valve) that together achieve a defined risk reduction.

In Cyber-Physical Systems (CPS) and Industry 4.0, safety functions are the part of the control architecture that must keep working when software, networks, and analytics fail. Modern cells combine hard-wired devices, safety PLCs, safety fieldbuses, safe drive functions, and non-safety data paths to MES, cloud, and digital twin systems. The design task is to give those systems visibility of the safety state without letting them interfere with it.

**Key Points**

- Safety functions are specified from a **risk assessment**, not from device catalogs. The result is a required **Performance Level (PL)** under ISO 13849-1 or a **Safety Integrity Level (SIL)** under IEC 62061 and IEC 61508.
- An E-stop is a **complementary** measure. It does not replace guarding, interlocks, or safe isolation (lockout/tagout) for maintenance.
- Safety circuits are **fail-safe by design**: they use normally closed (NC) contacts, redundancy, diagnostics, and de-energize-to-stop principles so that wire breaks and component faults lead to a safe state.
- A reset after an E-stop or guard opening must **not** restart the machine. Restart needs a separate, deliberate command.
- Functional safety and cybersecurity interact. Safety configuration, firmware, and networks need integrity protection, and non-safety systems must never be able to override safety logic.

### Terminology

| Term | Meaning |
| --- | --- |
| Safety function | A function whose failure can increase risk, such as "stop motor on guard opening" |
| Safety-related part of a control system (SRP/CS) | All hardware and software that implements a safety function, from sensor to final element |
| Guard | A physical barrier (fixed, movable, or interlocked) that prevents access to a hazard zone |
| Interlocking device | A device that links the position of a guard to the state of the hazardous function |
| Guard locking | A mechanism that holds a guard closed until the hazard has ended |
| Safe state | A condition where the hazard cannot cause harm, for example torque removed and the brake applied |
| Protective stop | A stop triggered by a safeguard (door, light curtain) during normal operation, as opposed to an emergency stop |
| Performance Level (PL a to e) | Discrete level of reliability of a safety function under ISO 13849-1, tied to the probability of dangerous failure per hour |
| Safety Integrity Level (SIL 1 to 3 for machinery) | Discrete level of safety function integrity under IEC 62061 and IEC 61508 |
| PFHd | Probability of dangerous failure per hour, used for continuous or high-demand safety functions |
| Diagnostic coverage (DC) | Fraction of dangerous failures detected by automatic diagnostics |
| MTTFd | Mean time to dangerous failure of a channel, capped at 100 years in ISO 13849-1 calculations |
| Common cause failure (CCF) | A single cause that defeats redundant channels, such as overvoltage or contamination |
| Muting | Temporary, automatic suspension of a safety function under controlled conditions, for example while a pallet passes a light curtain |
| Bypass | A deliberate, controlled suspension of a protective function, for example during maintenance |

### Standards Landscape

Which standards apply depends on the region, product type, and industry. Always confirm the edition in force for the project.

| Standard | Scope |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles for machinery |
| ISO 13849-1 and ISO 13849-2 | Design (categories, PL, MTTFd, DC, CCF) and validation of safety-related control systems |
| IEC 62061 | Functional safety of electrical, electronic, and programmable machine control systems (SIL-based) |
| IEC 61508 | Generic functional safety framework for electrical, electronic, and programmable electronic systems |
| IEC 61511 | Functional safety for safety instrumented systems in the process industry |
| ISO 13850 | Emergency stop function: principles for design |
| IEC 60204-1 | Electrical equipment of machines: stop categories, E-stop requirements, wiring, control circuit rules |
| NFPA 79 | US electrical standard for industrial machinery |
| ISO 14119 | Interlocking devices associated with guards: types, coding, defeat prevention |
| IEC 60947-5-1, 60947-5-5, 60947-5-8 | Control circuit devices, including positive (direct) opening contacts, E-stop devices with latching, and three-position enabling switches |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, laser scanners) |
| ISO 13851 | Two-hand control devices |
| IEC 61800-5-2 | Safety functions of adjustable speed electrical power drive systems (STO, SS1, SLS, and others) |
| IEC 61784-3 | Functional safety fieldbus profiles, including the black channel principle |
| ISO 10218-1 and -2 | Safety requirements for industrial robots and robot systems |
| IEC 62443 and IEC TR 63074 | Industrial cybersecurity, and security aspects related to functional safety of control systems |
| ISO/IEC TR 5469 | Functional safety and AI systems [verify current status] |

### Risk Assessment and Required Performance

The risk reduction process follows an iterative structure: identify hazards, estimate risk, apply protective measures in a fixed priority order, and verify.

```mermaid
flowchart TD
    A["Define machine limits and tasks"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate and evaluate risk"]
    C --> D{"Risk acceptable?"}
    D -->|"No"| E["Step 1: Inherently safe design"]
    E --> F["Step 2: Safeguarding and complementary measures: guards, interlocks, E-stop"]
    F --> G["Step 3: Information for use: signs, manuals, training"]
    G --> H["Determine required PL or SIL for each safety function"]
    H --> I["Design and verify each safety function"]
    I --> J["Validate on the real machine"]
    J --> C
    D -->|"Yes"| K["Document and release"]
```

**Risk graph for the required Performance Level (PLr, ISO 13849-1 Annex A)**

| Parameter | Option | Meaning |
| --- | --- | --- |
| S (severity) | S1 | Slight, normally reversible injury |
|  | S2 | Serious, normally irreversible injury, including death |
| F (frequency/exposure) | F1 | Seldom to less often, and/or short exposure time |
|  | F2 | Frequent to continuous, and/or long exposure time |
| P (possibility of avoiding the hazard) | P1 | Possible under specific conditions |
|  | P2 | Scarcely possible |

| S | F | P | Required PL |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

**Performance Levels, PFHd, and approximate SIL correspondence**

| PL | PFHd (per hour) | Approximate SIL equivalent |
| --- | --- | --- |
| a | $\geq 10^{-5}$ to $<10^{-4}$ | None |
| b | $\geq 3\times10^{-6}$ to $<10^{-5}$ | SIL 1 |
| c | $\geq 10^{-6}$ to $<3\times10^{-6}$ | SIL 1 |
| d | $\geq 10^{-7}$ to $<10^{-6}$ | SIL 2 |
| e | $\geq 10^{-8}$ to $<10^{-7}$ | SIL 3 |

The correspondence is approximate. IEC 62061 and ISO 13849-1 use different methods for demonstrating the level, so the project's chosen standard governs.

### Safety Architectures: Categories

ISO 13849-1 describes five designated architectures. The achievable PL depends on the category, the MTTFd of each channel, the average diagnostic coverage, and protection against common cause failures.

| Category | Structure | Fault behavior | Key requirement |
| --- | --- | --- | --- |
| B | Single channel | A fault can cause loss of the safety function | Basic safety principles, withstand expected influences |
| 1 | Single channel | A fault can cause loss of the safety function | Well-tried components and well-tried safety principles |
| 2 | Single channel plus a test channel | Loss of function can occur between tests, and the test detects it | Test rate commonly required to be at least 100 times the demand rate |
| 3 | Dual channel (redundant) | A single fault does not lose the safety function, and accumulated undetected faults can | Fault detection where reasonably practicable, DC at least low |
| 4 | Dual channel with high diagnostics | A single fault does not lose the function, and accumulated faults are also handled | DCavg high (at least 99%), MTTFd high |

**Parameters**

| Parameter | Classes |
| --- | --- |
| MTTFd per channel | Low: 3 to under 10 years. Medium: 10 to under 30 years. High: 30 to 100 years (capped) |
| DCavg | None: under 60%. Low: 60% to under 90%. Medium: 90% to under 99%. High: 99% or more |
| CCF score | At least 65 points out of 100 from the checklist in ISO 13849-1 Annex F (separation, diversity, design and experience, assessment, competence, environment) |

**Component reliability calculations**

For components that wear by cycling (contactors, relays, switches), the standard converts the manufacturer's $B_{10d}$ (number of cycles until 10% of components fail dangerously) into an MTTFd. The operations per year and the MTTFd are:

$$n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$



$$MTTF_d=\frac{B_{10d}}{0.1\,n_{op}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between two cycles in seconds. The useful life of the component is limited by:

$$T_{10d}=\frac{B_{10d}}{n_{op}}$$

The channel MTTFd is the series combination of its parts:

$$\frac{1}{MTTF_d}=\sum_{i}\frac{1}{MTTF_{d,i}}$$

For a redundant structure with unequal channels, the symmetrized value is:

$$MTTF_d=\frac{2}{3}\left[MTTF_{d,C1}+MTTF_{d,C2}-\frac{1}{\frac{1}{MTTF_{d,C1}}+\frac{1}{MTTF_{d,C2}}}\right]$$

The average diagnostic coverage over all parts is:

$$DC_{avg}=\frac{\sum_i DC_i/MTTF_{d,i}}{\sum_i 1/MTTF_{d,i}}$$

### Stop Functions and Stop Categories

IEC 60204-1 defines three stop categories. An emergency stop must use category 0 or category 1.

| Category | Behavior | Typical implementation |
| --- | --- | --- |
| 0 | Uncontrolled stop: power to the machine actuators is removed immediately | Contactors open the motor supply, or Safe Torque Off on a drive |
| 1 | Controlled stop: power is kept available to reach standstill, then removed | Drive ramps down (Safe Stop 1), then power is removed after a time or when speed is low |
| 2 | Controlled stop: power remains available at standstill | Drive holds position under monitoring (Safe Stop 2 with Safe Operating Stop) |

Choose the category from the risk assessment. Category 0 is simple and robust. It can be hazardous if the load coasts, for example a heavy rotating mass or a vertical axis that needs a brake. Category 1 reduces mechanical shock and gives a defined stopping behavior, but the "power until stopped" phase must itself be protected, usually by a time-limited relay or a monitored drive function.

**Safety functions of power drives (IEC 61800-5-2)**

| Function | Description | Approximate stop category equivalent |
| --- | --- | --- |
| STO (Safe Torque Off) | Removes torque-producing energy from the motor | 0 |
| SS1 (Safe Stop 1) | Decelerates and then triggers STO after a time or speed threshold | 1 |
| SS2 (Safe Stop 2) | Decelerates and then triggers Safe Operating Stop | 2 |
| SOS (Safe Operating Stop) | Holds standstill under monitoring with power available | 2 |
| SLS (Safely Limited Speed) | Keeps speed under a limit, for example in setup mode | n/a |
| SDI (Safe Direction) | Allows motion only in one direction | n/a |
| SBC (Safe Brake Control) | Safely controls the holding brake | n/a |

STO does not provide electrical isolation. Mains voltage is still present in the drive, so STO does not replace the disconnect and lockout procedure for electrical work.

**Stopping time**

The stopping time of a machine is not constant. It changes with load, speed, brake wear, temperature, and mechanical condition. Measure it at the worst-case condition and include a margin for wear, because safety distances are calculated from it.

### Emergency Stop Device and Function Requirements

The requirements below come from ISO 13850 and IEC 60204-1. Check the editions in force.

- The E-stop is a **complementary** measure. It is not the means of normal stopping and does not replace guarding.
- It must be **available and operational at all times** in all operating modes, and it overrides all other functions.
- It is initiated by a **single human action**. The actuator is a push-to-stop device, typically a mushroom head, **red on a yellow background** where a background is provided.
- The device has a **latching** action. It stays in the actuated position until deliberately reset at the place where it was actuated. Resetting is by twist, pull, or key.
- Contacts have **direct (positive) opening action** per IEC 60947-5-1 Annex K (marked with the ⊖ symbol). A welded contact cannot prevent the opening of the NC contact by the actuator.
- Resetting the E-stop **must not restart** the machine. It only enables a restart command.
- The machine must stop as quickly as possible **without creating additional hazards**, such as dropping a vertical load.
- Place an E-stop at each operator station and at other locations where a person may need it. A person must be able to reach it without entering the hazard zone.
- It does not provide **safe isolation**. Maintenance work needs a lockable disconnect and lockout/tagout.
- **Wireless or portable** E-stop devices (handheld pendants, cableless systems) need dedicated safe communication, loss-of-link behavior that stops the machine, and a defined indication of which E-stop is active (IEC 62745 and IEC 60204-1 cover cableless control [verify the current requirements]).
- **Programmable implementation:** older rules and NFPA 79 have historically emphasized hard-wired electromechanical means for category 0. Safety-rated programmable systems are accepted in IEC 60204-1 when they meet the required PL or SIL. Confirm what the project specification and the local authority accept.

### Interlocking Devices for Guards

A movable guard is interlocked so that the hazardous function can run only while the guard is closed. Opening the guard stops the function, and closing the guard does not restart it by itself where a person could be exposed.

**Device types (ISO 14119)**

| Type | Actuation | Coding of actuator | Examples |
| --- | --- | --- | --- |
| 1 | Mechanical | Uncoded | Hinge-operated switch, cam-operated position switch |
| 2 | Mechanical | Coded | Tongue-operated interlock switch |
| 3 | Non-mechanical (contactless) | Uncoded | Inductive or magnetic proximity sensor without coding |
| 4 | Non-mechanical (contactless) | Coded | Coded magnetic switch, RFID safety sensor |

Coding level (low, medium, high) expresses how many distinct actuator variants exist, and so how easily the device can be defeated with a simple substitute actuator. Uncoded devices need extra measures against defeat (hidden mounting, fixed positions, shielding) per ISO 14119.

**Guard locking**

| Principle | Behavior | Typical use |
| --- | --- | --- |
| Spring-locked (power to unlock) | Guard stays locked when power is lost, and a solenoid releases it | Hazards with a long run-down time, where an unexpected opening is the dangerous case |
| Power-locked (power to lock) | Guard stays unlocked when power is lost, and a solenoid locks it | Cases where trapping a person is the greater hazard, or where the hazard stops quickly |

Guard locking is needed when the hazard takes longer to stop than a person needs to reach it. Locked guards should include an **escape release** from the inside so that a person cannot be trapped. Lock release must be tied to a verified standstill signal, such as a monitored standstill relay, a zero-speed sensor, or the safe drive state.

**Other safeguards that act as interlocks**

| Device | Function | Notes |
| --- | --- | --- |
| Light curtain (type 4 ESPE, IEC 61496) | Detects intrusion into the hazard zone and issues a stop | Position by safety distance. Needs a reset or restart interlock when a person can stand behind the curtain |
| Laser scanner | Detects presence in an area, often with warning and protective fields | Used for mobile equipment and open cell perimeters |
| Two-hand control (ISO 13851) | Requires both hands on the controls to run a hazardous motion | Protects only the operator |
| Three-position enabling switch (IEC 60947-5-8) | Allows motion only in the middle position and stops when released or squeezed | Used on teach pendants for robots and setup modes |
| Mode selector with key | Selects automatic, setup, or maintenance mode | Each mode needs its own protective measures |
| Pressure-sensitive mat or edge | Detects a person's presence by contact | Used where a physical contact surface is suitable |

**Muting and bypass**

Muting allows material to pass through a protected opening, such as a pallet through a light curtain. It must be limited by sensor sequence and time, use diverse muting sensors, and have a clear indicator. Bypass for maintenance should be a controlled, time-limited, alarmed function with administrative control. A permanent jumper wire is never an acceptable bypass.

**Safety distance for a light curtain (ISO 13855)**

For a vertical light curtain approached perpendicular to the detection plane:

$$S=K\,T+C$$



$$T=t_1+t_2,\qquad C=8\,(d-14)\ \text{mm for } 14<d\leq 40\ \text{mm}$$

Here $S$ is the minimum distance from the detection zone to the hazard in mm, $K$ is the approach speed (2000 mm/s, or 1600 mm/s when $S>500$ mm, with $S$ never below 500 mm), $t_1$ is the response time of the safeguard and its interface, $t_2$ is the stopping time of the machine, and $d$ is the detection capability of the light curtain in mm. For $t_1=0.020$ s, $t_2=0.250$ s, and $d=30$ mm: $C=128$ mm, and with $K=2000$ mm/s, $S=668$ mm. Because $S>500$ mm, the calculation is repeated with $K=1600$ mm/s, giving $S=560$ mm. The other approach cases (parallel approach, access by arm) use different rules in the standard.

### Hard-Wired Safety Circuit

The diagram shows a typical hard-wired category 3 architecture. A two-channel E-stop feeds a safety relay. The relay drives two redundant, force-guided contactors in series in the motor supply. A reset and external device monitoring (EDM) chain proves that both contactors have released before the relay accepts a reset.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>Dual-Channel Monitored E-Stop (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#111">Dual-Channel Monitored E-Stop (svg_diagram)</text>
<g stroke="#1a4fa0" stroke-width="2" fill="none">
<line x1="40" y1="60" x2="480" y2="60" />
<line x1="40" y1="60" x2="40" y2="270" />
<line x1="40" y1="130" x2="120" y2="130" />
<line x1="40" y1="190" x2="120" y2="190" />
<line x1="40" y1="270" x2="70" y2="270" />
<line x1="220" y1="130" x2="380" y2="130" />
<line x1="220" y1="190" x2="380" y2="190" />
<line x1="140" y1="270" x2="160" y2="270" />
<line x1="230" y1="270" x2="250" y2="270" />
<line x1="320" y1="270" x2="380" y2="270" />
<line x1="480" y1="60" x2="480" y2="100" />
<line x1="580" y1="170" x2="680" y2="170" />
<line x1="760" y1="170" x2="850" y2="170" />
<line x1="580" y1="250" x2="680" y2="250" />
<line x1="760" y1="250" x2="850" y2="250" />
</g>
<g stroke="#555555" stroke-width="2" fill="none">
<line x1="850" y1="170" x2="850" y2="480" />
<line x1="540" y1="480" x2="850" y2="480" />
<line x1="540" y1="330" x2="540" y2="480" />
</g>
<g stroke="#111111" stroke-width="3" fill="none">
<line x1="40" y1="400" x2="140" y2="400" />
<line x1="240" y1="400" x2="270" y2="400" />
<line x1="370" y1="400" x2="412" y2="400" />
</g>
<g fill="#1a4fa0">
<circle cx="40" cy="130" r="3" />
<circle cx="40" cy="190" r="3" />
</g>
<g fill="#555555">
<circle cx="850" cy="250" r="3" />
<circle cx="540" cy="480" r="3" />
</g>
<g stroke="#111111" stroke-width="1.5" fill="#f4f6fa">
<rect x="120" y="110" width="100" height="40" rx="4" />
<rect x="120" y="170" width="100" height="40" rx="4" />
<rect x="70" y="250" width="70" height="40" rx="4" />
<rect x="160" y="250" width="70" height="40" rx="4" />
<rect x="250" y="250" width="70" height="40" rx="4" />
<rect x="380" y="100" width="200" height="230" rx="6" fill="#fff8e6" />
<rect x="680" y="150" width="80" height="40" rx="4" />
<rect x="680" y="230" width="80" height="40" rx="4" />
<rect x="140" y="380" width="100" height="40" rx="4" />
<rect x="270" y="380" width="100" height="40" rx="4" />
<circle cx="440" cy="400" r="28" />
</g>
<g fill="#111111" text-anchor="middle">
<text x="170" y="128" font-weight="bold">S1.1 NC</text>
<text x="170" y="142" font-size="9">channel 1</text>
<text x="170" y="188" font-weight="bold">S1.2 NC</text>
<text x="170" y="202" font-size="9">channel 2</text>
<text x="105" y="268" font-weight="bold">S2 NO</text>
<text x="105" y="281" font-size="9">reset</text>
<text x="195" y="268" font-weight="bold">K1 NC</text>
<text x="195" y="281" font-size="9">31-32</text>
<text x="285" y="268" font-weight="bold">K2 NC</text>
<text x="285" y="281" font-size="9">31-32</text>
<text x="480" y="118" font-size="12" font-weight="bold">KA1 safety relay</text>
<text x="480" y="300" font-size="10">cross-fault and discrepancy</text>
<text x="480" y="314" font-size="10">monitoring, start-up test</text>
<text x="720" y="168" font-weight="bold">K1 coil</text>
<text x="720" y="182" font-size="9">A1-A2</text>
<text x="720" y="248" font-weight="bold">K2 coil</text>
<text x="720" y="262" font-size="9">A1-A2</text>
<text x="190" y="398" font-weight="bold">K1 main</text>
<text x="190" y="412" font-size="9">contacts</text>
<text x="320" y="398" font-weight="bold">K2 main</text>
<text x="320" y="412" font-size="9">contacts</text>
<text x="440" y="405" font-size="13" font-weight="bold">M1</text>
<text x="700" y="498" font-size="10">0 V</text>
</g>
<g fill="#111111">
<text x="40" y="50" font-weight="bold" fill="#1a4fa0">+24 V DC</text>
<text x="120" y="98" font-size="10">S1 E-stop: 2 NC direct-opening contacts</text>
<text x="70" y="312" font-size="10">Reset and EDM chain</text>
<text x="70" y="326" font-size="10">NC contacts prove both contactors released</text>
<text x="392" y="134" font-size="10">IN 1</text>
<text x="392" y="194" font-size="10">IN 2</text>
<text x="392" y="274" font-size="10">RESET / EDM</text>
<text x="568" y="174" font-size="10" text-anchor="end">OUT 1 (13-14)</text>
<text x="568" y="254" font-size="10" text-anchor="end">OUT 2 (23-24)</text>
<text x="492" y="84" font-size="10">A1 (+24 V)</text>
<text x="548" y="350" font-size="10">A2 (0 V)</text>
<text x="40" y="390" font-size="10">3-phase supply</text>
<text x="570" y="392" font-size="10">Both contactors open the motor supply:</text>
<text x="570" y="408" font-size="10">stop category 0, redundant, monitored.</text>
<text x="570" y="448" font-size="10">Blue: 24 V DC control, black: power, gray: 0 V</text>
<text x="40" y="452" font-size="10">Contact supply (+24 V to terminals 13 and 23) is omitted for clarity.</text>
<text x="40" y="468" font-size="10">K1 and K2 are force-guided contactors with mechanically linked NC contacts.</text>
</g>
</svg>

**Reading the diagram**

- Pressing `S1` opens both NC contacts. `KA1` sees both channels open, drops its two safety outputs, and de-energizes `K1` and `K2`. The motor supply is removed (stop category 0).
- `KA1` monitors that the two channels change state within a **discrepancy time**. A stuck contact or a short between channels is detected, and the relay refuses to enable.
- On reset, the series chain of `S2`, `K1` NC (31-32), and `K2` NC (31-32) must be closed first. A welded main contact keeps its mechanically linked NC contact open, so the relay cannot be reset. This is **external device monitoring (EDM)**.
- Two contactors in series give redundancy. If one welds, the other still opens the circuit.

**Design principles for hard-wired safety circuits**

- Use **NC contacts with direct opening action** for stop and guard functions. A wire break or a lost contact then results in a stop.
- Use two channels with different wiring routes where practicable, and protect each channel with its own overcurrent protection if the supply is shared.
- Use **force-guided (mechanically linked) contacts** for feedback, and wire them into the reset circuit.
- Protect the safety circuit's 24 V supply from overvoltage, and use a power supply that meets the safety relay's requirements (a PELV/SELV supply is common).
- Keep safety wiring physically separate from power and VFD cables, and use cable types that limit short circuits between channels.
- Suppress inductive loads, because switching transients can disturb safety inputs.

**Faults a safety relay or safety PLC typically detects**

| Fault | Detection method |
| --- | --- |
| Cross-circuit between channels | Test pulses on outputs, or separate pulse patterns per input |
| Short to +24 V or 0 V | Pulse monitoring or dynamic input testing |
| Contact stuck or welded | Discrepancy time between channels, EDM feedback |
| Contactor welded | EDM chain (force-guided NC contact stays open) |
| Open circuit | Reads as the safe (stopped) state due to NC wiring |
| Internal relay or electronics fault | Redundant internal circuits with cyclic self tests |
| Supply over/undervoltage | Supervision circuits |

### Safety Relays, Safety PLCs, and Safety Networks

| Technology | Strengths | Limits |
| --- | --- | --- |
| Safety relay | Simple, certified, fast, easy to validate, no software | Fixed function, limited I/O, wiring grows with complexity |
| Configurable safety controller | Moderate I/O, graphical configuration, diagnostics | Vendor tool, limited networking |
| Safety PLC | Large I/O, complex logic, safety fieldbus, event diagnostics | Needs safety programming rules, password and change control |
| Safe drives and safe I/O | Local safe functions (STO, SS1, SLS), less wiring | Requires a safe network and parameter validation |

**Safety fieldbuses**

Safety protocols such as PROFIsafe, CIP Safety, FSoE (Fail Safe over EtherCAT), and openSAFETY follow the **black channel** principle (IEC 61784-3). The safety layer runs on top of a standard network, treats the network as untrusted, and detects errors with its own mechanisms: sequence numbers, time expectation (watchdog), connection authentication, and a CRC. A message that is corrupt, late, repeated, inserted, or lost produces a safe state at the receiver. The safety integrity then depends on the safety layer and the end devices, not on the standard switches in between.

**Safety function response time**

$$T_{response}=t_{sensor}+t_{input}+t_{logic}+t_{bus}+t_{output}+t_{actuator}$$

Safety bus configurations include a watchdog time per connection, and the worst-case network delay must be added with a safety margin. The response time is combined with the machine stopping time to obtain $T$ in the safety distance formula.

### Reset, Restart, and Fault Handling

| Reset mode | Behavior | Typical use |
| --- | --- | --- |
| Manual (non-monitored) | Reset takes effect on pressing the reset input | Simple relays, lower risk |
| Monitored manual | Reset takes effect on release after press (falling edge), which detects a stuck button | Preferred for most E-stop and light curtain circuits |
| Automatic | Safety function re-enables when the inputs close | Only where the risk assessment shows nobody can be in the hazard zone undetected, and where restarting needs a separate start command |

Re-enabling the safety function is different from restarting the machine. Even after a safety reset, the standard control must wait for a deliberate start command.

Where a person can be inside the guarded area after the guard closes, a reset button inside or outside must be placed so the operator can see the whole zone, and the machine must give a warning before restarting. Locations and rules are defined in the risk assessment.

```mermaid
stateDiagram-v2
    [*] --> PowerUp
    PowerUp --> SelfTest
    SelfTest --> SafeStopped: self test passed
    SelfTest --> Fault: self test failed
    SafeStopped --> WaitReset: both channels closed within discrepancy time and EDM closed
    SafeStopped --> Fault: discrepancy timeout
    WaitReset --> Enabled: reset pressed then released
    Enabled --> SafeStopped: E-stop or guard opened
    Enabled --> Fault: EDM error or discrepancy error
    Fault --> SafeStopped: cause removed and diagnostic reset or power cycle
```

### Interlocks Beyond Machine Safety

The term "interlock" is also used for control logic that protects equipment, product, or process conditions. Distinguish the two.

| Interlock type | Protects | Example | Required integrity |
| --- | --- | --- | --- |
| Safety interlock | People | Guard door stops robot | PL or SIL from risk assessment |
| Process or equipment interlock | Equipment, product | Pump trips on low suction pressure | Set by asset risk, often standard PLC |
| Permissive | Start conditions | Valve open and lube pressure OK before motor start | Standard control |
| Sequence interlock | Order of operation | Door opens only after depressurizing | Standard control, or safety if people are involved |

In process plants, an **Emergency Shutdown (ESD)** system is a Safety Instrumented System (IEC 61511) that takes the process to a safe state. Cause-and-effect matrices document which initiator trips which final elements.

| Cause | Trip pump P-101 | Close XV-102 | Open BDV-103 | Alarm |
| --- | --- | --- | --- | --- |
| ES-01 (E-stop pushbutton) | X | X |  | X |
| LSLL-102 (low-low level) | X | X |  | X |
| PAHH-105 (high-high pressure) | X | X | X | X |
| GAHH-110 (high-high gas) | X | X | X | X |

Process safety functions normally use de-energize-to-trip logic, and fire and gas functions are sometimes energize-to-trip because loss of power must not cause nuisance releases. Both choices need an explicit decision. For a low-demand function, the average probability of failure on demand for common architectures is approximately:

$$PFD_{avg,1oo1}\approx\frac{\lambda_{DU}\,T_I}{2}$$



$$PFD_{avg,1oo2}\approx\frac{(\lambda_{DU}\,T_I)^2}{3},\qquad PFD_{avg,2oo3}\approx(\lambda_{DU}\,T_I)^2$$

With common cause failure fraction $\beta$ on a 1oo2 architecture:

$$PFD_{avg,1oo2}\approx\frac{\left[(1-\beta)\lambda_{DU}\,T_I\right]^2}{3}+\frac{\beta\,\lambda_{DU}\,T_I}{2}$$

For $\lambda_{DU}=2\times10^{-6}$ per hour and $T_I=8760$ h, $\lambda_{DU}T_I=0.01752$. The 1oo1 value is about $8.8\times10^{-3}$ (SIL 2 band), the 1oo2 value without common cause is about $1.0\times10^{-4}$, and with $\beta=10\%$ it is about $9.6\times10^{-4}$. The last result shows how common cause failures dominate redundant systems. These are simplified formulas, and a SIL claim also needs architectural constraints, systematic capability, and a complete loop calculation.

### Worked Example: Reliability and Distance Calculation

The script below follows the ISO 13849-1 simplified method for the dual-channel circuit in the diagram. All device values are illustrative. Use manufacturer data, the standard's default values, or a dedicated tool such as SISTEMA for real work.

```python
CAP_YEARS = 100.0


def n_op(d_op, h_op, t_cycle_s):
    """Mean number of operations per year."""
    return d_op * h_op * 3600.0 / t_cycle_s


def mttfd_from_b10d(b10d, n):
    return b10d / (0.1 * n)


def series(values):
    return 1.0 / sum(1.0 / v for v in values)


def symmetrize(m1, m2):
    return (2.0 / 3.0) * (m1 + m2 - 1.0 / (1.0 / m1 + 1.0 / m2))


def mttfd_class(m):
    if m < 3:
        return "not acceptable"
    if m < 10:
        return "Low"
    if m < 30:
        return "Medium"
    return "High"


def dc_class(dc):
    if dc < 0.60:
        return "None"
    if dc < 0.90:
        return "Low"
    if dc < 0.99:
        return "Medium"
    return "High"


def dc_avg(parts):
    """parts: list of (mttfd_years, dc) for every part of the SRP/CS."""
    num = sum(dc / m for m, dc in parts)
    den = sum(1.0 / m for m, dc in parts)
    return num / den


def safety_distance(t_total_s, d_mm):
    c = 8.0 * (d_mm - 14.0)          # valid for 14 < d <= 40 mm
    s_fast = 2000.0 * t_total_s + c
    s = s_fast
    if s_fast > 500.0:
        s = max(1600.0 * t_total_s + c, 500.0)
    return s_fast, s, c


RISK_GRAPH = {
    ("S1", "F1", "P1"): "a", ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b", ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c", ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d", ("S2", "F2", "P2"): "e",
}


def required_pl(s, f, p):
    return RISK_GRAPH[(s, f, p)]


# Illustrative data
ops_year = n_op(220, 16, 120)            # contactor cycles per year
m_s1 = mttfd_from_b10d(100_000, 12)      # E-stop actuated about 12 times a year
m_k1 = mttfd_from_b10d(1_000_000, ops_year)
m_k2 = mttfd_from_b10d(2_000_000, ops_year)
m_sr = 150.0                             # safety relay MTTFd from its datasheet

ch1 = min(series([m_s1, m_sr, m_k1]), CAP_YEARS)
ch2 = min(series([m_s1, m_sr, m_k2]), CAP_YEARS)
m_sym = symmetrize(ch1, ch2)

dc = dc_avg([(m_s1, 0.90), (m_s1, 0.90), (m_sr, 0.99),
             (m_k1, 0.99), (m_k2, 0.99)])

ccf_points = {"separation": 15, "diversity": 20, "design/experience": 20,
              "assessment": 5, "competence": 5, "environment": 25}
ccf = sum(ccf_points.values())

print(f"Operations per year (contactor): {ops_year:,.0f}")
print(f"MTTFd S1 contact : {m_s1:,.0f} years")
print(f"MTTFd K1         : {m_k1:.1f} years")
print(f"MTTFd K2         : {m_k2:.1f} years")
print(f"T10d K1 / K2     : {1_000_000 / ops_year:.1f} / {2_000_000 / ops_year:.1f} years")
print(f"Channel 1 MTTFd  : {ch1:.1f} years")
print(f"Channel 2 MTTFd  : {ch2:.1f} years")
print(f"Symmetrised MTTFd: {m_sym:.1f} years -> {mttfd_class(m_sym)}")
print(f"DCavg            : {100 * dc:.2f} % -> {dc_class(dc)}")
print(f"CCF score        : {ccf} (minimum 65) -> {'OK' if ccf >= 65 else 'insufficient'}")
print(f"PLr, press feed (S2/F2/P1)   : {required_pl('S2', 'F2', 'P1')}")
print(f"PLr, guarded cell (S1/F1/P2) : {required_pl('S1', 'F1', 'P2')}")

s_fast, s, c = safety_distance(0.020 + 0.250, 30)
print(f"C = {c:.0f} mm | S with K=2000: {s_fast:.0f} mm | S with K=1600: {s:.0f} mm")
```

**Output**



```
Operations per year (contactor): 105,600
MTTFd S1 contact : 83,333 years
MTTFd K1         : 94.7 years
MTTFd K2         : 189.4 years
T10d K1 / K2     : 9.5 / 18.9 years
Channel 1 MTTFd  : 58.0 years
Channel 2 MTTFd  : 83.6 years
Symmetrised MTTFd: 71.6 years -> High
DCavg            : 98.99 % -> Medium
CCF score        : 90 (minimum 65) -> OK
PLr, press feed (S2/F2/P1)   : d
PLr, guarded cell (S1/F1/P2) : b
C = 128 mm | S with K=2000: 668 mm | S with K=1600: 560 mm
```

**Interpretation**

- The circuit is a category 3 structure with high MTTFd, medium DCavg, and an adequate CCF score. The resulting PL is read from the ISO 13849-1 tables (Figure 5 and Annex K) or computed in SISTEMA, together with the software and systematic-fault requirements. This example shows the inputs, not a certification result.
- The contactor `K1` has a $T_{10d}$ of 9.5 years at this duty cycle. ISO 13849-1 uses a mission time of at most 20 years or $T_{10d}$, whichever is shorter. Plan to replace `K1` after roughly nine years, or use a contactor with a higher $B_{10d}$.
- The DCavg of 98.99% falls just below the 99% boundary, so a small change in the assumed DC values would move it to a different class. Verify the DC values against the standard's tables.
- The measured stopping time is part of the safety distance, and any change to the machine's brake or inertia requires recalculation.

### Safety PLC Program Example

The following IEC 61131-3 Structured Text fragment sketches a safety program using PLCopen Safety function blocks. Block names, parameters, and data types (such as `SAFEBOOL`) differ between vendor libraries, so treat it as illustrative and check the vendor's certified library. Safety logic must run in the safety task of a certified safety controller, never in a standard task.

```iecst
PROGRAM SafetyMain
VAR
    // Safe inputs (SAFEBOOL in many vendor environments)
    ESTOP_CH1_OK : BOOL;   // S1.1 NC, TRUE = circuit closed (not pressed)
    ESTOP_CH2_OK : BOOL;   // S1.2 NC
    DOOR_SW1_OK  : BOOL;   // guard interlock channel 1
    DOOR_SW2_OK  : BOOL;   // guard interlock channel 2
    RESET_BTN    : BOOL;   // reset pushbutton
    K1_FB        : BOOL;   // TRUE = K1 released (feedback from NC contact)
    K2_FB        : BOOL;   // TRUE = K2 released

    // Safe outputs
    K1_CMD       : BOOL;
    K2_CMD       : BOOL;

    // PLCopen Part 1 style function blocks
    fbEquiv      : SF_Equivalent;
    fbEStop      : SF_EmergencyStop;
    fbGuard      : SF_GuardMonitoring;
    fbEDM        : SF_EDM;
    SafeToRun    : BOOL;
END_VAR

// Two-channel E-stop with discrepancy time monitoring
fbEquiv(Activate := TRUE,
        S_ChannelA := ESTOP_CH1_OK,
        S_ChannelB := ESTOP_CH2_OK,
        DiscrepancyTime := T#30ms);

// Manual reset required after power-up and after every actuation
fbEStop(Activate := TRUE,
        S_EStopIn := fbEquiv.S_EquivalentOut,
        S_StartReset := TRUE,
        S_AutoReset := FALSE,
        Reset := RESET_BTN);

// Guard door: enabling the function is not an automatic restart of motion.
// A separate start command in the standard program is still required,
// and the risk assessment must allow automatic re-enabling of this function.
fbGuard(Activate := TRUE,
        S_GuardSwitch1 := DOOR_SW1_OK,
        S_GuardSwitch2 := DOOR_SW2_OK,
        DiscrepancyTime := T#100ms,
        S_StartReset := FALSE,
        S_AutoReset := TRUE,
        Reset := RESET_BTN);

SafeToRun := fbEStop.S_EStopOut AND fbGuard.S_GuardMonitoring;

// Contactor control with external device monitoring
fbEDM(Activate := TRUE,
      S_OutControl := SafeToRun,
      S_EDM1 := K1_FB,
      S_EDM2 := K2_FB,
      MonitoringTime := T#300ms,
      S_StartReset := FALSE,
      Reset := RESET_BTN);

K1_CMD := fbEDM.S_EDM_Out;
K2_CMD := fbEDM.S_EDM_Out;
END_PROGRAM
```

The standard (non-safety) program can read safety status for display and diagnostics. It should only read, and never write into the safety logic. A diagnostic block might look like this:

```iecst
FUNCTION_BLOCK FB_SafetyDiag
VAR_INPUT
    SafetyOK         : BOOL;   // read-only status from the safety program
    EStopPressed     : BOOL;
    DoorOpen         : BOOL;
    EDMError         : BOOL;
    DiscrepancyError : BOOL;
END_VAR
VAR_OUTPUT
    EStopCount  : UDINT;           // actuations, useful for proof-test and wear tracking
    ActiveAlarm : STRING[40];
END_VAR
VAR
    rtEStop : R_TRIG;
END_VAR

rtEStop(CLK := EStopPressed);
IF rtEStop.Q THEN
    EStopCount := EStopCount + 1;
END_IF;

IF EDMError THEN
    ActiveAlarm := 'EDM error: check K1/K2 contacts';
ELSIF DiscrepancyError THEN
    ActiveAlarm := 'Discrepancy: check wiring and device';
ELSIF EStopPressed THEN
    ActiveAlarm := 'Emergency stop pressed';
ELSIF DoorOpen THEN
    ActiveAlarm := 'Guard door open';
ELSIF NOT SafetyOK THEN
    ActiveAlarm := 'Safety circuit not enabled: reset required';
ELSE
    ActiveAlarm := '';
END_IF;
END_FUNCTION_BLOCK
```

### Validation, Testing, and Maintenance

**Verification and validation (ISO 13849-2 and IEC 62061)**

1. Confirm the specification of each safety function: trigger, safe state, response time, reset behavior, required PL or SIL.
2. Check the design: category, MTTFd, DC, CCF, software rules, and use of well-tried components and principles.
3. Test each function on the real machine, including fault injection where safe: open one channel, short channels, weld simulation through the EDM chain, loss of supply, and communication loss for networked safety.
4. Measure the **stopping time** and **response time** under worst-case conditions, and compare them to the values used in the safety distance calculation.
5. Check every E-stop, guard interlock, and reset device, including the location, reachability, and labeling.
6. Place the safety program under **configuration control**: version, signature or checksum, password protection, and a documented change process.
7. Record the results in the safety validation report, and update the risk assessment when the machine changes.

**Periodic tests**

- Test E-stops and interlocks on a defined schedule from the risk assessment and the device manufacturer's instructions. Rarely actuated devices need deliberate testing, because an undetected fault can accumulate [Inference: common intervals range from every shift to monthly, depending on category and demand rate].
- Replace wearing components when they reach their $T_{10d}$ or the manufacturer's lifetime.
- Inspect contactors and relays for welding, check torque on terminals, and verify indicator lamps and diagnostic LEDs.
- After any repair, replacement, or parameter change, repeat the affected function tests.

### Integration with Industry 4.0 and CPS

```mermaid
flowchart LR
    ES["E-stop devices and guard interlocks"] --> SL["Safety logic: relay or safety PLC"]
    LC["Light curtains, scanners, enabling switches"] --> SL
    SL --> SO["Safe outputs: contactors, STO inputs, safety valves"]
    SO --> ACT["Drives, motors, brakes, valves"]
    SL <-->|"PROFIsafe, CIP Safety, FSoE: black channel"| RIO["Distributed safe I/O and safe drives"]
    SL -->|"Non-safe status only"| STD["Standard PLC and HMI"]
    STD --> OPC["OPC UA server: read-only safety status"]
    OPC --> FW["IEC 62443 zone boundary"]
    FW --> CLOUD["Historian, analytics, digital twin"]
```

| Concept | Role |
| --- | --- |
| Safety fieldbus profiles | PROFIsafe, CIP Safety, FSoE, and openSAFETY let safe I/O, safe drives, and safe sensors share a network with standard traffic |
| IO-Link Safety and safe sensors | Parameterization and diagnostics for safety devices at the field level [verify device support] |
| Safe drive functions | STO, SS1, and SLS reduce wiring and allow software-defined stop behavior, with certified drive hardware |
| OPC UA and MQTT (non-safe) | Publish safety status, diagnostic counters, and alarms to MES and analytics, read-only |
| Predictive maintenance | Uses E-stop counts, contactor cycle counters, and discrepancy events to schedule replacement before $T_{10d}$ |
| Digital twin | Supports virtual commissioning and stopping distance studies, but it does not replace measurements on the real machine |
| Collaborative robots and AMRs | Use speed and separation monitoring, power and force limiting, and safety-rated monitored stop (ISO 10218, ISO/TS 15066, ISO 3691-4 for driverless vehicles [verify editions]) |
| Dynamic safety zones | Laser scanners and area monitoring change protective fields with the machine state, and each field set must be validated |
| Security for safety systems | Protect engineering access, program integrity, and safe networks (IEC 62443, IEC TR 63074). A manipulated parameter can defeat a safety function |
| AI and machine learning | Are not recognized as a sole means of implementing a safety function. Use them in the non-safe layer, or follow ISO/IEC TR 5469 guidance with a strong justification [verify] |

**Design rules for CPS safety integration**

- Keep the **safety path independent** of the data path. Analytics, cloud services, and remote access must not have a route that can enable a hazardous function.
- Treat data from a device in test, bypass, or fault state as **low quality**, and carry the safety state with a quality indicator downstream.
- Log every safety event (E-stop, guard open, reset, bypass activation, fault) with timestamp and user for audit and root cause analysis.
- Control remote access to safety configuration with authentication, authorization, and change approval.

### Common Pitfalls

- Using an E-stop as a normal stop or as a substitute for guarding.
- Using NO contacts for stop or guard detection, so a broken wire defeats the function.
- Allowing the E-stop reset to restart the machine.
- Bridging a defeated interlock with a jumper, or using a spare actuator taped to the switch.
- Ignoring stopping time changes caused by brake wear or load changes, so the safety distance becomes inadequate.
- Placing the light curtain too close, or leaving a gap that a person can reach around or stand behind.
- Using a single-channel circuit where the risk requires category 3 or 4.
- Omitting EDM, so a welded contactor goes undetected.
- Treating STO as electrical isolation for maintenance.
- Performing safety validation only on paper, without fault injection tests.
- Making changes to safety programs without version control and revalidation.
- Letting standard PLC code or an HMI write to safety-related outputs.
- Forgetting to test rarely used E-stops, so latent faults accumulate.

**Design Checklist**

- Has a documented risk assessment defined every safety function and its required PL or SIL?
- Is each safety function specified with its trigger, safe state, response time, and reset behavior?
- Does the architecture (category, MTTFd, DC, CCF) support the required level?
- Are E-stop devices red on yellow, latching, direct-opening, and reachable at every operator station?
- Do guard interlocks use appropriate types and coding, and is defeat prevention considered?
- Is guard locking used where the hazard takes longer to stop than access time, and is there an escape release?
- Are light curtain and scanner positions based on the measured stopping time and the ISO 13855 formula?
- Does a reset require a deliberate action, and does a reset never restart the machine?
- Is EDM wired and tested for every contactor or safe output?
- Are mode selection, muting, and bypass controlled, limited, and alarmed?
- Is the safety program protected, versioned, and revalidated after every change?
- Are test intervals, component lifetimes, and responsibilities defined?
- Is there a clear boundary between safety logic and non-safety systems, with cybersecurity controls on both?

**Conclusion**

Safety interlocks and emergency stop circuits are the part of an automation system that protects people when everything else fails. A sound design starts with a risk assessment, assigns a required performance level to each safety function, and implements it with fail-safe devices, redundancy, diagnostics, and a deliberate reset strategy. The architecture is verified by calculation and validated by testing on the real machine, including fault injection and stopping time measurement. In Industry 4.0 and CPS environments, safety systems also become sources of diagnostic data and targets for cyber threats, so they need a clear separation between the safety path and the data path, along with disciplined change control.

**Related Topics**

- Risk Assessment Methods and ISO 12100
- ISO 13849-1 Performance Level Calculation and SISTEMA
- IEC 62061 and IEC 61508 Functional Safety Lifecycle
- Safety Instrumented Systems and IEC 61511
- Safety Relays, Safety PLCs, and PLCopen Safety Function Blocks
- Safety Fieldbuses: PROFIsafe, CIP Safety, and FSoE
- Safe Drive Functions: STO, SS1, SLS, and SBC
- Light Curtains, Laser Scanners, and Safety Distance Calculation
- Robot Cell Safety, Collaborative Operation, and ISO 10218
- Lockout/Tagout and Safe Isolation Procedures
- Alarm Management and Operator Response to Safety Events
- Functional Safety and Cybersecurity: IEC TR 63074 and IEC 62443