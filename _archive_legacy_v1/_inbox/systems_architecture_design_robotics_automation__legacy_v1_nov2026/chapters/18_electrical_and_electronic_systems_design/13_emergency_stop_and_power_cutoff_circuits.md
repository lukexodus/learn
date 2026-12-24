## Emergency Stop and Power Cutoff Circuits


### Overview

An emergency stop (E-stop) function exists to remove or contain an imminent or developing hazard by bringing hazardous motion and energy to a safe state as quickly as the machine and process allow. A power cutoff circuit is the electrical implementation: the chain of operator devices, safety logic, contactors or semiconductor switches, drive inputs, and stored-energy management that converts a human action (or an automatic fault detection) into a safe machine condition.

In robotics and automation the function is difficult for several reasons:

- Robots store energy in many forms: rotating inertia, gravity-loaded axes, DC-bus capacitors, batteries, pneumatic and hydraulic accumulators, and spring-loaded mechanisms.
- Removing power is not always the safest response. A vertical axis that loses power may fall, so brakes, counterbalances, or controlled stops are part of the design.
- The function must work when other parts of the system have failed, including the PLC, the network, and the drive firmware. It is therefore implemented in dedicated, independently evaluated hardware or safety-rated logic.
- The circuit is a safety function and must be validated against a required performance level (PL) or safety integrity level (SIL), not merely tested for "it stops when I press it."

**Key Points**

- The E-stop is a **complementary protective measure**, not a substitute for guarding, safe design, or other protective devices.
- Stop categories (0, 1, 2) define how energy is removed; the category is chosen by risk assessment, not by convenience.
- The safety function must be realized by **positive-mode (fail-safe) principles**: a de-energized or open circuit means "stop."
- Architecture (single channel, dual channel, diagnostics) and component reliability determine the achievable PL/SIL.
- The emergency stop must remain available and effective in all operating modes, and resetting it must never restart the machine by itself.
- Validation covers both the intended function and the failure modes: wiring faults, welded contacts, lost power, and network loss.

### Terminology and Relationship Between Functions

| Term | Meaning |
| --- | --- |
| Emergency stop (E-stop) | Function intended to avert or reduce hazards to persons, damage to machinery, or work in progress, initiated by a single human action |
| Protective stop | Stop triggered by a safeguard (light curtain, door interlock), generally not requiring a latched manual device |
| Safe Torque Off (STO) | Drive safety function that removes torque-producing energy to the motor; corresponds to an uncontrolled stop (category 0) |
| Safe Stop 1 (SS1) | Controlled deceleration followed by STO (category 1 behavior) |
| Safe Stop 2 (SS2) | Controlled deceleration followed by a monitored standstill with power maintained (category 2 behavior) |
| Emergency switching off | Removal of electrical supply to an installation to avert electrical hazards such as shock or fire, distinct from stopping motion |
| Power cutoff / isolation | Disconnecting the energy source, potentially with lockout for maintenance (a separate function from E-stop) |
| Reset | Deliberate action that re-arms the safety circuit after the cause is cleared; must not itself cause a restart |

**Important distinction**: Emergency *stop* addresses mechanical hazards (motion). Emergency *switching off* addresses electrical hazards. A single mushroom button may serve either role, but the required stop category and the response differ, and the machine risk assessment determines which function applies.

### Regulatory and Standards Framework

| Standard | Relevance |
| --- | --- |
| ISO 13850 | Emergency stop function: design principles, latching, resetting, and colors |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines: stop categories 0, 1, 2; emergency stop and emergency switching off requirements; color and marking |
| ISO 13849-1 / -2 | Safety-related parts of control systems: categories (B, 1, 2, 3, 4), performance levels (a to e), diagnostic coverage, MTTFd, CCF |
| IEC 62061 | Functional safety of safety-related control systems for machinery (SIL-based) |
| IEC 61508 | Generic functional safety of electrical/electronic/programmable electronic systems |
| IEC 60947-5-1 and 60947-5-5 | Control circuit devices; direct opening action contacts; electrical emergency stop devices with mechanical latching |
| IEC 61800-5-2 | Functional safety of adjustable speed drives (STO, SS1, SS2, SLS, etc.) |
| ISO 10218-1 / -2 | Industrial robot safety: emergency stop, protective stop, enabling device requirements |
| ISO/TS 15066 | Collaborative robot safety (context for power and force limiting with emergency stop) |
| ANSI/RIA R15.06 | North American adoption of industrial robot safety requirements |
| ISO 3691-4 / ANSI/UL 3100 | Driverless industrial trucks and automated mobile robot safety, including emergency stop and bumper requirements |
| IEC 60364 / NEC (NFPA 70) | Installation requirements including emergency switching and disconnect devices |
| IEC 60947-4-1 | Contactors (mirror contacts, mechanically linked contacts) |
| IEC 61131-6 / IEC 61784-3 | Functional safety PLCs and safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE) |

Edition and regional adoption vary. [Inference: verify the currently applicable editions and any national deviations for the target market before committing to a design basis.]

### Stop Categories

IEC 60204-1 defines three stop categories. Each is chosen per machine function based on the risk assessment.

| Category | Behavior | Typical implementation | Typical use |
| --- | --- | --- | --- |
| 0 | Immediate removal of power to actuators (uncontrolled stop) | Contactors open, STO activates, brakes apply | Small or low-inertia axes, electrical hazards, where coasting is acceptable |
| 1 | Controlled stop with power available to achieve the stop, then power removal | Drive ramps or brakes electrically, then STO or contactor drop after a time delay or at zero speed (SS1) | High-inertia axes, where braking electrically reduces stopping distance |
| 2 | Controlled stop with power remaining available to the actuators | Drive holds position at standstill (SS2) | Functions requiring hold after stop; not sufficient for an emergency stop by itself in most cases |

**Requirements highlights**

- An emergency stop must be category 0 or category 1. [Inference: category 2 is generally not acceptable as the emergency stop function under IEC 60204-1 because power is left available at the end of the stop.]
- For category 1 stops, the final power removal must still be ensured by hardware, and an independent time-delay or standstill monitor should guarantee power removal even if the controlled deceleration fails.
- The stop must override all other functions and operating modes, and its response must not depend on software alone unless the software is part of a safety-rated system.

```mermaid
flowchart TD
    A[E-stop actuated] --> B{Stop category from risk assessment}
    B -->|Category 0| C[Immediate removal of power: STO / contactors open]
    C --> D[Brakes apply, motion coasts or is held by brake]
    B -->|Category 1| E[Controlled deceleration: drive ramp or dynamic braking]
    E --> F{Standstill reached or timer expired?}
    F -->|Yes| G[Power removed: STO / contactors open]
    F -->|Timer expired first| G
    G --> D
    D --> H[Safe state latched until reset]
    H --> I[Cause cleared + deliberate reset]
    I --> J[Separate start command required]
```

### Emergency Stop Device Requirements

#### The Physical Device

- **Mushroom-head pushbutton**, red, on a yellow background, for machine E-stops.
- **Direct opening action (positive break) contacts**: the contacts are forced open by the actuator through rigid mechanical means, even if the contacts are welded, per IEC 60947-5-1 Annex K. The symbol on the device indicates this.
- **Latching**: the device must remain in the actuated position after operation, and be released only by a deliberate manual action (twist, pull, or key reset), as described in ISO 13850 and IEC 60947-5-5.
- **Normally closed (NC) contacts** in the safety circuit, so that contact opening, wire break, or loss of supply produces the stop.
- **Dual-channel contacts** (two independent NC contacts) for higher performance levels, allowing cross-monitoring of the two channels.
- **Accessibility and visibility**: stations placed at each operator position and other locations determined by the risk assessment, reachable at all times, unobstructed, and not needing to be unlocked or opened to use.
- **Wireless and pendant E-stops**: handheld teach pendants and wireless controllers need an E-stop with the same function; wireless devices require a safety-rated communication link with heartbeat supervision and defined behavior on signal loss.

#### Why Positive Opening Matters

A normal switch contact can weld shut under high inrush, leaving the circuit closed after the button is pressed. Direct opening action ensures the mechanical force of the button can break the weld.

### Circuit Architectures

Safety architecture is described by ISO 13849-1 categories. The fundamental trade-off is between simplicity, diagnostic coverage, and fault tolerance.

| Category | Structure | Fault behavior | Typical use |
| --- | --- | --- | --- |
| B | Single channel, basic components | A fault can cause loss of the safety function | Low risk, not generally for E-stop |
| 1 | Single channel, well-tried components and principles | Fault may cause loss of function, but probability is reduced by proven components | Low to moderate risk |
| 2 | Single channel with periodic test by a test channel | Detects faults between tests; loss possible between tests | Moderate risk |
| 3 | Dual channel; single fault does not cause loss of the safety function | Most single faults detected | Moderate to high risk; common in E-stop circuits (PL d) |
| 4 | Dual channel with high diagnostic coverage; accumulation of faults does not cause loss | Faults detected, high DC | High risk (PL e) |

#### Single-Channel Hardwired Circuit

The simplest circuit places an NC E-stop contact in series with a contactor coil.

```mermaid
flowchart LR
    P[+24 V] --> F[Fuse]
    F --> ES[E-stop NC contact]
    ES --> ST[Start button NO + seal-in contact]
    ST --> K[Contactor coil K1]
    K --> N[0 V]
    K -.main contacts.-> M[Motor / power to load]
```

Weaknesses: a welded contactor, a shorted E-stop wiring run, or a single failure can leave the machine energized. This arrangement is generally limited to low-risk machinery.

#### Dual-Channel Safety Relay Circuit

The most widely used industrial solution is a **safety relay** (or safety module) that monitors two channels from the E-stop device and drives two forced-guided output contacts.

```mermaid
flowchart LR
    subgraph IN[Input: dual channel]
        E1[E-stop NC contact 1]
        E2[E-stop NC contact 2]
    end
    subgraph SR[Safety relay / module]
        CM[Cross-monitoring + discrepancy detection]
        RST[Reset input: monitored manual or auto]
        FB[Feedback loop input: EDM]
        O1[Output contact 1 - forced guided]
        O2[Output contact 2 - forced guided]
    end
    subgraph OUT[Output]
        KA[Contactor K1A]
        KB[Contactor K1B]
    end
    E1 --> CM
    E2 --> CM
    RST --> CM
    CM --> O1
    CM --> O2
    O1 --> KA
    O2 --> KB
    KA -.NC mirror contact.-> FB
    KB -.NC mirror contact.-> FB
```

Key functions of the safety relay:

- **Redundancy**: two independent input channels and two independent output channels.
- **Cross-monitoring**: detection of a short between the channels, or of one channel that fails to follow the other.
- **Discrepancy time**: limits how long the two channels may disagree (for example 100 ms to several seconds, depending on device); beyond the limit, the relay locks out until both channels return to the safe state.
- **External device monitoring (EDM) / feedback loop**: the NC mirror (mechanically linked) contacts of the downstream contactors are wired into the relay's feedback input. If a contactor welds, the relay cannot reset, so the next start is refused.
- **Start and reset logic**: manual monitored reset (triggered on the release edge of the reset button) is typical for E-stops; automatic reset is generally inappropriate for an E-stop.
- **Test pulses**: some safety relays and modules pulse the input channels to detect cross-shorts and short-to-supply faults.

#### Safety PLC and Safety I/O

A safety PLC or safety controller (for example with dual-processor, cross-checked architecture) offers:

- Configurable safety logic in a certified runtime, with functional blocks for E-stop (for example a certified "E-stop" function block with discrepancy time and reset).
- Safety I/O modules with self-diagnostics, test-pulse outputs, and dual-channel evaluation.
- Safety fieldbus (PROFIsafe, CIP Safety, FSoE) so that the E-stop state travels over the standard industrial network using the "black channel" principle, with CRC, sequence numbers, timeouts, and unique addressing in the safety protocol.
- Integration with drive safety functions (STO, SS1), so the stop can be controlled and monitored rather than just cutting power.

| Approach | Strengths | Limitations |
| --- | --- | --- |
| Hardwired safety relay | Simple, transparent, fast, easy to validate | Inflexible, wiring-intensive for large systems |
| Configurable safety module | Moderate flexibility, compact | Limited I/O count |
| Safety PLC with safety I/O | Scales to many E-stops and zones; diagnostics; integration | Needs safety software lifecycle and validation effort |
| Distributed safety I/O over safety fieldbus | Less wiring, flexible zoning | Depends on safety protocol and network configuration management |

### Power Cutoff Stage

#### Contactors

- Use **forced-guided (mechanically linked) contacts** so that NO and NC contacts cannot be closed at the same time (IEC 60947-4-1 Annex F / IEC 60947-5-1 Annex L). The NC auxiliary contact is used for feedback monitoring.
- Use **two contactors in series** (redundant) for category 3/4 architectures, each independently monitored through the feedback loop.
- Size main contacts for the load's utilization category (for example AC-3 for motors; AC-1 for resistive loads; DC-1/DC-3/DC-5 for DC loads) and for the required breaking capacity.
- **DC switching** is significantly harder than AC because there is no natural current zero to extinguish the arc. DC-rated contactors (with magnetic blowouts and polarity requirements) or solid-state alternatives must be used for battery and DC-bus disconnection, and the datasheet's DC voltage and current rating at the intended time constant must be respected.

#### Solid-State and Semiconductor Cutoff

- MOSFET and IGBT-based switches can disconnect a DC source rapidly and without arcing. On their own they generally do not provide **galvanic isolation** and their failure mode is commonly short-circuit, so a semiconductor-only cutoff may not satisfy "switching off" requirements where physical isolation is necessary. [Inference: whether a semiconductor cutoff is acceptable depends on the function (stop versus isolation), the standard applied, and the safety category; confirm in the risk assessment.]
- Safety-rated semiconductor outputs (OSSD outputs on safety controllers, rated for PL d/e) are commonly used to drive contactors or STO inputs directly.

#### Drive-Based Safe Torque Off (STO)

STO removes the ability of the drive to generate torque by blocking the gate drive signals to the power stage through two independent channels, each of which can disable the output.

| Aspect | Notes |
| --- | --- |
| Function | Prevents the drive from supplying power that can generate torque or force |
| Architecture | Two redundant STO inputs (STO1/STO2, or STO+/STO-) wired from the safety controller's dual-channel outputs |
| Performance | Commonly certified to PL e (ISO 13849) and SIL 3 (IEC 61800-5-2), per the drive datasheet |
| Advantages | No main contactor operation, fast response, no contactor wear, allows the DC bus to stay charged for quick restart |
| Limits | It does not remove the supply voltage; therefore it does **not** by itself provide electrical isolation for maintenance and does not brake the load |
| Coasting | A category 0 stop: the motor coasts unless a brake applies |

Wiring considerations:

- Use **short-circuit-protected** wiring or test-pulse-tolerant STO inputs, and route STO wiring separately or in shielded cable to avoid cross-shorting and EMC-induced nuisance trips.
- If the drive can be damaged by test pulses, use inputs specified as pulse-tolerant.
- Monitor the drive's **STO feedback (EDM) signal** and include it in the safety logic, so a failed STO channel is detected.

#### Stored Energy and Residual Hazards

```mermaid
flowchart TD
    A[E-stop event: power stage disabled] --> B{Residual energy sources}
    B --> C[Rotating inertia of motor / load]
    B --> D[Gravity-loaded axes]
    B --> E[DC-bus capacitors]
    B --> F[Pneumatic / hydraulic accumulators]
    B --> G[Batteries and backup supplies]
    C --> H[Dynamic braking / regenerative braking / mechanical brake]
    D --> I[Holding brake / counterbalance / mechanical lock]
    E --> J[Bleeder resistor / discharge circuit + monitored discharge time]
    F --> K[Exhaust / dump valve to safe state]
    G --> L[Battery disconnect / contactor / fuse + labeled]
```

**Capacitor discharge**: a DC bus capacitor $C$ discharging through a bleeder resistor $R$ follows an exponential decay:

$$V(t) = V_0\,e^{-t/(RC)}$$

**Example**

A drive has a DC bus of $C = 2000\,\mu\text{F}$ charged to $V_0 = 650\,\text{V}$, with a bleeder of $R = 100\,\text{k}\Omega$. To fall below 60 V (a commonly used touch-safe threshold for DC):

$$t = RC\,\ln\!\left(\frac{V_0}{V}\right) = (100{,}000)(0.002)\,\ln\!\left(\frac{650}{60}\right) \approx 200 \times 2.38 \approx 476\ \text{s}$$

That is about 8 minutes. Drive documentation usually states a wait time before enclosure access; warnings must be posted, and an active discharge circuit shortens the time where required. [Inference: the threshold and allowed discharge time depend on the applicable standard, such as IEC 60204-1 and IEC 61800-5-1; verify the requirement for the product.]

**Conclusion**: Emergency stop does not make the machine instantly safe to open. The residual energy analysis determines warnings, interlocked access, and discharge requirements.

### Braking and Controlled Stopping

#### Stopping Time and Distance

For an axis with inertia $J$ at angular velocity $\omega$ braked by a constant torque $T_b$ (opposing any load torque), the stopping time and angle are:

$$t_s = \frac{J\,\omega}{T_b}, \qquad \theta_s = \frac{J\,\omega^2}{2\,T_b}$$

**Example**

A robot axis with reflected inertia $J = 0.8\ \text{kg·m}^2$ rotates at $\omega = 6\ \text{rad/s}$, with a brake torque $T_b = 40\ \text{N·m}$:

$$t_s = \frac{0.8 \times 6}{40} = 0.12\ \text{s}, \qquad \theta_s = \frac{0.8 \times 36}{2 \times 40} = 0.36\ \text{rad} \approx 20.6^\circ$$

Converted to a tool-tip distance using the link length, that angle defines the worst-case stopping distance, which the safety distance calculation (ISO 13855, ISO 10218) uses together with the reaction time of the sensing and control chain.

**Conclusion**: Stopping performance must be measured on the real system at maximum speed and payload, and at the worst-case brake wear. Published brake torque values degrade with wear and temperature.

#### Brake Types and Circuits

| Brake | Description | Safety notes |
| --- | --- | --- |
| Spring-applied, electrically released (fail-safe) | Brake holds when de-energized; coil power releases it | Standard for safety; engages on power loss |
| Permanent-magnet brake | Holding brake, fail-safe | Similar to above, compact |
| Electrically applied brake | Requires power to brake | Not fail-safe; avoid as the only safety brake |
| Dynamic (resistive) braking | Motor terminals shorted or loaded through resistors, dissipating energy | Works without control power for some motor types; useful as a supplement |
| Regenerative braking | Energy returned to the DC bus or grid | Requires a working drive; not available if the drive is unpowered |

- Holding brakes are typically **not intended for repeated dynamic braking**; using them for routine stops causes wear. A safety analysis should state whether the brake is dynamic-rated or holding only.
- Brake release circuits should be **dual-channel** with safe brake control (SBC) where the risk requires, and the brake voltage should be interrupted in a way that respects the coil's inductive energy (a flyback diode slows release; a varistor or diode-Zener combination speeds it up, as covered in surge and transient protection design).
- **Brake testing**: periodic brake test routines (applying the brake with torque against the holding load) detect degradation, and can be part of the diagnostic coverage.

#### Gravity Axes

- Combine a fail-safe brake with mechanical counterbalance or a mechanical lock for maintenance.
- Consider the consequence of the brake being released manually (for trapped personnel) and provide a safe procedure and equipment for it.
- Consider the **drop distance** if the brake slips and define the clearance and guarding.

### Reset, Restart, and Latching Behavior

- The E-stop device is **latched mechanically**, and the control system latches the stopped state until the operator performs a manual reset.
- Resetting the E-stop device **must not** restart the machine. A separate, deliberate start command is required after the reset (ISO 13850, IEC 60204-1).
- Use a **monitored manual reset** that triggers on the falling edge (release) of the reset pushbutton, which prevents a stuck or bridged reset button from re-arming the circuit.
- Place the reset button where the operator has a **clear view of the danger zone**, ideally outside the hazard area.
- For multi-zone systems, define which E-stops affect which zones and whether reset is local or central.
- After power restoration, the machine must remain in a safe state until a deliberate reset and start.

```mermaid
stateDiagram-v2
    [*] --> Running
    Running --> Stopping: E-stop pressed
    Stopping --> SafeState: Stop category sequence complete
    SafeState --> SafeState: E-stop still latched
    SafeState --> ReadyToReset: Cause cleared, E-stop released
    ReadyToReset --> Armed: Monitored reset (release edge)
    Armed --> Running: Separate start command
    SafeState --> Fault: Feedback loop error / discrepancy timeout
    Fault --> ReadyToReset: Fault cleared and verified
```

### Integration Across a Robotic Cell

#### Zoning and Scope

A typical cell has several E-stop sources that must be combined:

- Robot controller E-stop (cabinet front).
- Teach pendant E-stop (and enabling device).
- Cell perimeter E-stop stations.
- End-effector, conveyor, and peripheral equipment E-stops.
- Wireless or remote stations.

The design must define which machine functions each E-stop stops. The risk assessment decides whether an operator-side E-stop stops the whole cell or only a local zone, but a person must always be able to reach an E-stop that stops the hazard they face.

```mermaid
flowchart TD
    subgraph SRC[E-stop sources]
        A1[Pendant E-stop]
        A2[Cabinet E-stop]
        A3[Perimeter E-stop stations]
        A4[Peripheral E-stops]
    end
    subgraph SAFE[Safety controller / safety relay chain]
        B1[Dual-channel input evaluation]
        B2[Zone logic + reset logic]
        B3[Safe outputs OSSD]
    end
    subgraph ACT[Actuation]
        C1[Robot drive STO / contactors]
        C2[Brake control]
        C3[Peripheral drives and valves]
        C4[Tool power / end-effector energy]
    end
    A1 --> B1
    A2 --> B1
    A3 --> B1
    A4 --> B1
    B1 --> B2 --> B3
    B3 --> C1
    B3 --> C2
    B3 --> C3
    B3 --> C4
```

#### Series Chains and Daisy Chaining

- Connecting many E-stop devices in series on a single dual-channel loop is common, but it affects fault detection: a fault in one device can be masked if the faults in the chain are not detectable individually. ISO 13849-1 and relevant application notes limit the claimed diagnostic coverage for series connection of many contact-based devices. [Inference: the exact DC and PL reduction depends on the device count and the standard's guidance, so evaluate it in the PL calculation.]
- Switching devices that include **OSSD outputs with test pulses** and safety fieldbus nodes can maintain better diagnostic visibility across many stations.

#### Cross-System Interfaces

- **Robot controller and safety PLC**: the robot's dual-channel E-stop input and E-stop output (chain output) are connected so each system can stop the other.
- **Collaborative applications**: the E-stop remains required, and power-and-force-limiting cobots still carry E-stop devices, with additional safety functions (speed and separation monitoring, safety-rated monitored stop).
- **AGV/AMR**: E-stops are typically on the vehicle body (red, mushroom, latching), with optional wireless E-stop from fleet management and bumper contact switches that act as protective stops; the stop must act on the traction and lifting drives independently of the navigation software.
- **Battery systems**: a manual battery disconnect or contactor cuts the main battery connection, with pre-charge circuits for re-connection and defined behavior for a high-current arc.
- **Network loss**: where the E-stop travels over a safety fieldbus, loss of communication or a timeout must drive the safe state.

### Diagnostics, Reliability and Performance Level

#### Performance Level Determination

ISO 13849-1 assigns a PL (a to e) based on architecture category, **mean time to dangerous failure (MTTFd)** of channel components, **diagnostic coverage (DC)**, and **common cause failure (CCF)** measures. The resulting PL corresponds to a range of average probability of dangerous failure per hour (PFHd):

| PL | PFHd range (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

For electromechanical parts, the reliability is frequently based on the switching cycles $B_{10d}$ (the number of cycles until 10% of samples fail dangerously):

$$\text{MTTF}_d = \frac{B_{10d}}{0.1\,n_{op}}$$

where $n_{op}$ is the number of operating cycles per year.

**Example**

A contactor with $B_{10d} = 2\times10^{6}$ cycles operated $n_{op} = 50{,}000$ times per year:

$$\text{MTTF}_d = \frac{2\times10^{6}}{0.1 \times 50{,}000} = 400\ \text{years}$$

A channel MTTFd in the "high" class (30 to 100 years per channel in ISO 13849-1, with a cap at 100 years per channel) is usually achievable with robust components, so diagnostic coverage and common cause measures become the practical limiting factors for reaching PL e.

**Conclusion**: Use manufacturer-certified safety devices with published PL, PFHd, and $B_{10d}$ data, and verify the complete loop calculation with a recognized method or tool (for example the standard's simplified tables or a dedicated calculation tool).

#### Diagnostic Measures

| Measure | Fault detected |
| --- | --- |
| Cross-monitoring of the two input channels | Shorts between channels, discrepancy |
| Test pulses on safety inputs | Short to supply or ground, cross-faults |
| Mirror-contact feedback (EDM) | Welded contactor contacts |
| Drive STO feedback | Failure of an STO channel |
| Brake test | Degraded brake torque |
| Watchdog and timing monitoring | Logic stalls, runaway |
| Periodic proof test (forced operation) | Undetected latent failures (for example a contact that has never opened) |

**Proof testing**: an E-stop that is never pressed can hide a latent fault. Operators or maintenance should actuate each E-stop at defined intervals (commonly at each shift start or at defined maintenance intervals) and the safety function should be verified end-to-end.

#### Common Cause Failure Mitigation

- Physical separation of channels and routing in different cables where practical.
- Diversity (different technologies or manufacturers for the two channels).
- Overvoltage, overcurrent, and environmental protection of safety components (see the surge and transient protection design for protective component selection).
- Avoiding shared single points, such as a single connector carrying both channels without additional measures, or a shared supply without monitoring.
- Training and procedures, plus an assessment against the CCF scoring table in the standard.

### Wiring and Installation Practices

- Use **NC contacts** and **de-energize-to-trip** logic everywhere in the chain.
- Supply safety circuits from a **dedicated protected 24 V DC supply** (PELV/SELV, with overvoltage protection per relevant standards), ideally separate or monitored relative to non-safety loads, with short-circuit protection to avoid a fault that collapses the supply of the entire system.
- **Ground one side of the control circuit** (or use insulation monitoring) per IEC 60204-1 so that a short to ground cannot defeat the stop. [Inference: the exact grounding scheme (grounded control circuit versus IT/insulation-monitored) depends on the standard edition and the machine; apply the standard's requirements for protection against unintentional operation due to ground faults.]
- Separate safety wiring from power wiring, and use **distinct colors or labeling** for safety circuits; keep E-stop wiring in separate cables or protected conduits from noisy drive cables.
- Choose cables with enough flex rating for pendant cables and moving parts, and provide strain relief so conductor breaks open the circuit (fail-safe) rather than shorting channels together.
- Use **separate cables per channel** or well-insulated dual-channel cable with short-circuit exclusion justified by installation (fault exclusions must be documented and justified by the standard).
- Use ferrules and tighten terminals to specified torque, and verify with a pull or gentle tug test. Loose terminals in a safety circuit degrade the safety function.
- Label every E-stop device with its function and zone, and keep wiring diagrams that show each channel clearly.

### Design Workflow

```mermaid
flowchart TD
    A[Risk assessment: hazards, tasks, zones, foreseeable misuse] --> B[Define safety functions: E-stop scope, stop category, reaction time]
    B --> C[Define required PL / SIL per function]
    C --> D[Select architecture: category, devices, safety logic, STO / contactors / brakes]
    D --> E[Detailed design: wiring, feedback loops, reset logic, stored energy handling]
    E --> F[Calculate PL: MTTFd, DC, CCF, PFHd]
    F -->|Required PL not met| D
    F --> G[Verification: review, simulation, fault injection]
    G --> H[Validation: functional tests on the machine, measure stopping time and distance]
    H -->|fail| E
    H --> I[Documentation: safety manual, test procedures, maintenance intervals]
    I --> J[Commissioning, periodic proof tests, change management]
```

**Step details**

1. **Risk assessment**: identify hazards for each mode (automatic, manual, teach, maintenance) and decide where E-stop stations are needed and what each stops.
2. **Safety requirements specification (SRS)**: for each safety function, define the trigger, the response, the stop category, the response time budget, the safe state, and the reset behavior.
3. **Architecture selection**: choose the category that supports the required PL. A dual-channel category 3 with a good diagnostic coverage and certified components typically supports PL d, and category 4 or additional diagnostics supports PL e.
4. **Response-time budgeting**: add the E-stop device, input filter, logic scan, output switching, drive reaction, and mechanical stopping time to obtain the total stopping time.
5. **Verification and validation**: check against the SRS with documented tests, including fault insertion and failure-mode checks, and keep evidence.
6. **Lifecycle management**: maintain documentation, training, periodic proof tests, and a change-control process so later modifications do not erode the safety function.

### Response Time Budget

The total time from actuation to the safe state is the sum of the chain:

$$t_{total} = t_{device} + t_{filter} + t_{logic} + t_{output} + t_{drive} + t_{mech}$$

**Example**

| Element | Time |
| --- | --- |
| E-stop contact opening and debounce | 10 ms |
| Safety input filter | 3 ms |
| Safety controller cycle (worst case) | 10 ms |
| Safe output switching / STO input | 2 ms |
| Drive reaction to STO | 10 ms |
| Mechanical stopping (brake engagement and decel) | 120 ms |
| **Total** | **155 ms** |

Only the final mechanical contribution is hardware-dependent and must be measured; the electrical contributions come from datasheets and must be verified on the actual assembly. [Inference: values above are illustrative and must be replaced by datasheet figures and measurements.]

**Conclusion**: Document the worst-case total stopping time, including after brake wear and at the highest speed and payload, so it can be used in safety distance calculations and periodic verification.

### Validation and Test Procedures

| Test | Purpose | Expected result |
| --- | --- | --- |
| Functional test of each E-stop station | Verify that each device triggers the intended stop | All hazardous motion stops per category; state latched |
| Reset behavior test | Verify that releasing the E-stop does not restart | Machine stays stopped until a reset and separate start |
| Channel fault injection: open one channel | Verify detection and safe reaction | Safety relay or controller drops out and inhibits restart |
| Channel short test (cross-fault between channels) | Verify cross-monitoring | Fault detected, lockout |
| Short to 24 V and to 0 V on each channel | Verify detection and safe reaction | Fault detected or safe stop, as designed |
| Contactor weld simulation (open feedback loop) | Verify EDM | Reset refused |
| Loss of supply voltage | Verify fail-safe behavior | Stop, with no unexpected restart on restoration |
| Safety fieldbus disconnect / timeout | Verify network loss handling | Safe state within the defined watchdog time |
| Stopping time and distance measurement | Verify against the safety distance calculation | Within the specified limits at maximum speed and load |
| Brake test | Verify holding torque | Meets required torque, with margin |
| Capacitor discharge measurement | Verify residual voltage decay | Meets required time and threshold |
| Wireless E-stop range and link-loss test | Verify stop on signal loss | Stop within specified time |
| Environmental and EMC tests | Verify immunity of the safety function | No loss of safety function during the tests |

**Caution**: Fault-injection tests on live safety circuits carry risk. Perform them under a documented procedure, with hazards controlled (for example with the load unloaded or mechanically secured), by competent personnel.

### Maintenance and Lifecycle

- Schedule **periodic proof tests** of each E-stop device and the complete chain, and record the results.
- Replace components at the end of their rated life (for example contactors based on switching cycles, E-stop buttons after a defined number of actuations or years, brakes according to wear).
- Protect the design from **unauthorized changes** through access control on safety configuration, checksum or signature verification of safety logic, and a management-of-change process.
- Never **bypass or jumper** E-stop circuits for convenience, since bypasses are a leading contributor to accidents during maintenance and commissioning. Provide safe alternatives (for example a controlled maintenance mode with enabling devices) and lockout/tagout procedures.
- Provide **lockout/tagout (LOTO)** points for energy isolation, separate from the emergency stop function, because E-stop is not an isolation measure.
- Keep spare parts, including safety-rated relays and devices, with correct part numbers and version records.

### Worked Example: E-Stop Circuit for a 6-Axis Robot Cell

**Requirements**: A robot cell with a 6-axis robot, a conveyor with a servo drive, a pneumatic gripper, and an operator station. Risk assessment determines PL d for the emergency stop function, with stop category 1 for the robot (high inertia) and category 0 for the conveyor and gripper valves. Devices: pendant E-stop, robot cabinet E-stop, two perimeter E-stops, and a wireless-free design.

**Architecture decisions**

1. **Devices**: four dual-channel, direct-opening-action E-stop pushbuttons (red mushroom, yellow background, twist-to-release), each with two NC contacts.
2. **Chain**: pendant and cabinet E-stops connect to the robot controller's dual-channel E-stop inputs; the controller's dual-channel E-stop output chain connects to a safety PLC input alongside the two perimeter E-stops. The safety PLC evaluates the inputs with discrepancy monitoring and test pulses.
3. **Safety logic**: a certified E-stop function block per input, combined by zone logic. Any E-stop triggers the robot's category 1 stop and the conveyor and valve category 0 stop; the perimeter E-stops are assigned to the whole cell.
4. **Robot stop (category 1)**: the safety PLC commands SS1 through the robot controller's safety interface; the drives decelerate along a monitored ramp and assert STO after the ramp completes or after an independent time limit (for example 500 ms), whichever comes first. Brakes apply when STO asserts.
5. **Conveyor stop (category 0)**: dual-channel STO on the servo drive, with STO feedback wired to the safety PLC for diagnostics.
6. **Pneumatic energy**: a dual-channel safety-rated dump valve exhausts the air supply to the gripper when an E-stop is triggered, configured so the gripper holds or releases as dictated by the risk assessment (for example a spring-return gripper that holds the part).
7. **Power cutoff**: redundant, forced-guided contactors K1A/K1B in the robot cabinet's three-phase input, with NC mirror contacts in the feedback loop to the safety PLC. The contactors open after the category 1 sequence to provide a second means of power removal, in addition to STO.
8. **Reset**: a monitored manual reset at the operator station outside the robot envelope with a view of the cell; the reset arms the circuit but does not start the robot, which requires a separate start command from the control system.
9. **Stored energy**: DC bus discharge monitored with the drive's reported bus voltage, interlocked door or panel labeling with the wait time, and a manual brake release procedure for trapped personnel, including a documented safe-access method.
10. **Supply and wiring**: a dedicated, protected 24 V DC safety supply with overvoltage monitoring; E-stop cables in separate conduit from drive power cables; unique labels per device; channel separation maintained through terminal blocks.
11. **Verification**: PL calculation using manufacturer PFHd values for the E-stop devices, safety PLC, contactors, and drive STO; stopping time and distance measured at maximum speed with maximum payload; fault-injection tests on each channel; periodic proof test every shift (E-stop pressed and function confirmed) plus a scheduled full test at defined intervals.

**Output**: A dual-channel E-stop function with monitored reset, category-appropriate stopping for each machine element, diagnostics that detect welded contactors and channel faults, and documented validation. Final PL, stopping distances, and compliance must be confirmed by calculation and measurement on the actual installation, because behavior varies with components, wiring, payload, brake wear, and configuration.

### Common Pitfalls

- Treating a software or PLC-standard E-stop input as a safety function without safety-rated hardware and logic.
- Using normally open contacts or energize-to-trip logic, so a wire break or power loss does not stop the machine.
- Using E-stop buttons without direct opening action or latching.
- Automatic reset of the E-stop, or a reset that also restarts the machine.
- Omitting the feedback (EDM) loop, so a welded contactor goes undetected.
- Claiming a high PL with many E-stops chained in series without accounting for the reduced diagnostic coverage.
- Ignoring stored energy: DC bus capacitors, gravity axes, pneumatic accumulators.
- Relying on STO alone for electrical isolation during maintenance.
- Using a holding brake as a routine dynamic brake, or never testing brake torque.
- Using the wrong contactor utilization category or AC-rated contacts to break DC loads.
- Sending the E-stop over a standard (non-safety) fieldbus channel without a certified safety protocol.
- Running both channels in one unprotected cable where a single crush can short them together.
- Bypassing or jumpering the E-stop during commissioning and leaving it in place.
- Never proof-testing the E-stop, allowing a latent fault to accumulate.
- Forgetting the stopping distance in the safety distance calculation, or measuring it only with a new brake.
- Using a cat 2 stop as the emergency stop function, or a wireless E-stop without link-loss behavior.
- Placing E-stops where they are unreachable or blocked, or where pressing them would expose the operator to another hazard.

### Tools and Standards

- **Design and calculation tools**: manufacturer safety calculators for ISO 13849-1 PL (for example SISTEMA, which is widely used and freely available, as far as I know), safety PLC engineering environments, circuit diagram software (EPLAN, SEE Electrical, and similar), and fault-tree or FMEA tools.
- **Measurement equipment**: stopping-distance and stopping-time measurement equipment (accelerometers, encoders, high-speed oscilloscopes or data loggers), insulation and ground-fault testers, brake torque testers, and multimeters for residual voltage checks.
- **Standards and references** (verify the current edition and regional adoption): ISO 13850; IEC 60204-1 and NFPA 79; ISO 13849-1/-2; IEC 62061; IEC 61508; IEC 60947-5-1 and -5-5; IEC 60947-4-1; IEC 61800-5-2; ISO 10218-1/-2; ISO/TS 15066; ANSI/RIA R15.06; ISO 13855 (positioning of safeguards); ISO 14119 (interlocking devices); ISO 12100 (risk assessment); ISO 3691-4 and ANSI/UL 3100 (mobile robots and driverless vehicles).

### Related Topics

- Safety Functions in Drives: STO, SS1, SLS and SBC
- Functional Safety Architecture and PL/SIL Calculation
- Safety PLCs, Safety Fieldbus and Black Channel Communication
- Lockout/Tagout and Energy Isolation
- Brake Design, Testing and Gravity Axis Protection
- Risk Assessment for Robotic Cells
- Safety Distance Calculation and Stopping Performance Measurement
- DC Bus Energy Management and Regenerative Braking
- Battery Disconnect and High-Voltage Interlock Design
- Enabling Devices and Teach Pendant Safety