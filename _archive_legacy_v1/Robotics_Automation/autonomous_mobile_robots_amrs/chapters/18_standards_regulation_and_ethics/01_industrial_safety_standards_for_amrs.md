## Industrial Safety Standards for AMRs


### Overview

An Autonomous Mobile Robot (AMR) that moves loads through spaces shared with people is a machine with mass, momentum, stored electrical energy, and software-driven behavior. Industrial safety standards turn "the robot must not hurt anyone" into verifiable engineering requirements: how hazards are identified, which protective functions must exist, how reliable those functions must be, how they are tested, and what documentation and marking prove conformity.

No single document covers everything. A compliant AMR sits under a layered set of standards, and the layers differ by region and by robot configuration (a plain transport base, a base with a conveyor or lift top, or a mobile manipulator).

> Standard numbers and edition years below are given to the best of general knowledge. Editions, harmonization status, and national adoptions change, so confirm the current edition with the standards body or a notified body before citing it in a certification or contract. Legal obligations vary by jurisdiction and this reference is not legal advice.

**Key Points**

- Safety compliance is built on **risk assessment** (ISO 12100), then on **safety functions** with a required reliability (ISO 13849-1 Performance Level or IEC 62061 / IEC 61508 Safety Integrity Level), then on **verification and validation** with evidence.
- The AMR-specific product standards are **ISO 3691-4** (international and EU), **ANSI/A3 R15.08** (North America), and **ANSI/UL 3100** (North American product safety listing).
- The navigation and autonomy stack is normally **outside** the safety function. A separate, certified safety layer (safety scanners, safety controller, safe drive functions, brakes) can always override it.
- Reliability of a safety function is a **safety** metric (dangerous failures per hour), not a general uptime metric.
- Compliance covers the robot as designed by the manufacturer, and also the **installation, site risk assessment, training, and change management** done by the integrator and the user.

### Legal Framework vs. Voluntary Standards

Standards are usually voluntary documents. They become the practical route to legal compliance because regulators recognize them.

| Concept | Role | Example |
| --- | --- | --- |
| Law / regulation | Mandatory essential requirements | EU Machinery Directive 2006/42/EC, EU Machinery Regulation (EU) 2023/1230, US OSHA general duty clause |
| Harmonized standard (EU) | Presumption of conformity with the essential requirements when applied | EN ISO 3691-4, EN ISO 13849-1 (listing status varies by edition) |
| Consensus standard (US) | Evidence of recognized industry practice; referenced by employers, insurers, and inspectors | ANSI/A3 R15.08, ANSI/UL 3100 |
| Certification / listing | Third-party evidence of conformity | TÜV, DEKRA, UL (NRTL listing in the US) |

**Standards hierarchy (ISO machinery model).**

| Type | Scope | Examples |
| --- | --- | --- |
| Type A | Basic concepts and principles for all machinery | ISO 12100 (risk assessment and risk reduction) |
| Type B1 | Particular safety aspects | ISO 13849-1 (control system reliability), IEC 62061, ISO 13855 (positioning of protective equipment), ISO 13850 (emergency stop) |
| Type B2 | Safeguards | IEC 61496 (electro-sensitive protective equipment), ISO 13856 (pressure-sensitive devices) |
| Type C | Requirements for a specific machine type; take precedence over A and B where they deviate | ISO 3691-4 (driverless industrial trucks) |

```mermaid
flowchart TD
    A["Type A: ISO 12100 risk assessment and risk reduction"] --> B1["Type B1: ISO 13849-1, IEC 62061, ISO 13855, ISO 13850"]
    A --> B2["Type B2: IEC 61496 scanners, ISO 13856 bumpers and edges"]
    B1 --> C["Type C: ISO 3691-4 driverless industrial trucks and systems"]
    B2 --> C
    C --> P["AMR product design and safety functions"]
    R["Regional regulation: EU Machinery Regulation, OSHA, national law"] --> C
    P --> I["Integrator and user: site risk assessment, R15.08 Parts 2 and 3, training"]
```

### Standards Map

#### Global and European Core

| Standard | Subject | Relevance to AMRs |
| --- | --- | --- |
| ISO 12100 | General principles for design: risk assessment and risk reduction | Mandatory method for identifying AMR hazards and choosing protective measures |
| ISO 3691-4 | Driverless industrial trucks and their systems: safety requirements and verification | Primary Type C standard for AMRs and AGVs that carry loads; covers personnel detection, stopping, speed, load handling, batteries, warnings, verification tests |
| ISO 13849-1 / -2 | Safety-related parts of control systems: design principles / validation | Performance Level (PL), category, MTTFd, diagnostic coverage, common cause failures |
| IEC 62061 | Functional safety of electrical, electronic, and programmable control systems for machinery | SIL-based alternative to ISO 13849-1 |
| IEC 61508 (parts 1 to 7) | Functional safety of E/E/PE systems | Basis for safety controllers, drives, and sensors; software lifecycle |
| IEC 61496-1 / -3 | Electro-sensitive protective equipment; active opto-electronic protective devices responsive to diffuse reflection (safety laser scanners) | Certification basis for personnel-detection scanners |
| IEC 61800-5-2 | Adjustable speed electrical power drive systems: safety requirements, functional | Safe Torque Off (STO), Safe Stop 1 (SS1), Safely-Limited Speed (SLS), Safe Brake Control (SBC) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts | Structure of protective-distance calculations |
| ISO 13850 | Emergency stop function | Design of emergency stop devices and function |
| ISO 13856 (parts 1 to 3) | Pressure-sensitive protective devices (mats, edges, bumpers) | Contact bumpers and safety edges |
| IEC 60204-1 | Electrical equipment of machines | Stop categories 0, 1, 2; wiring, protective bonding, control circuit requirements |
| IEC 61000-6-2 / -6-4 | EMC immunity / emission for industrial environments | EMC robustness of safety functions and emissions |
| IEC 62619, IEC 62133-2, UL 1973, UN 38.3 | Lithium-ion battery safety and transport | Battery pack safety (scope and applicability depend on pack type and market) |
| ISA/IEC 62443 series, IEC TR 63074 | Industrial cybersecurity; security aspects related to functional safety | Protecting safety functions from security compromise |

#### North America

| Standard / Rule | Subject | Notes |
| --- | --- | --- |
| ANSI/A3 R15.08-1-2020 | Industrial mobile robots (IMR): requirements for the robot | Manufacturer-facing; conceptually aligned with ISO 3691-4 but not identical |
| ANSI/A3 R15.08-2 and -3 | Requirements aimed at integration and at the industrial user | Split of scope between parts and publication dates should be verified for the edition in force |
| ANSI/UL 3100 | Automated mobile platforms | Product safety evaluation commonly used for NRTL listing |
| ANSI/ITSDF B56.5 | Guided industrial vehicles (driverless, automatic) | Legacy and still cited for some vehicle types; check current status |
| OSHA (general duty clause, 29 CFR 1910.178 for powered industrial trucks, 1910.147 lockout/tagout, 1910.212 machine guarding) | Workplace obligations | OSHA has no AMR-specific standard; consensus standards are used as evidence of recognized practice |
| NFPA 79 | Electrical standard for industrial machinery | Applied to industrial machinery electrical systems in the US |

#### Europe: Regulatory Timeline

- **Machinery Directive 2006/42/EC** currently governs placing machinery on the EU market, with ISO 3691-4 and related standards as harmonized routes.
- **Machinery Regulation (EU) 2023/1230** replaces the Directive and applies from **20 January 2027**. It adds requirements on cybersecurity (protection against corruption of safety-related behavior), on safety functions that use self-evolving behavior or machine learning, and on conformity assessment routes for such safety components.
- Other applicable EU acts commonly include the EMC Directive 2014/30/EU, the Low Voltage Directive 2014/35/EU, the Radio Equipment Directive 2014/53/EU, and the Batteries Regulation (EU) 2023/1542. Their scope depends on the product.
- The UK has a separate regime (Supply of Machinery (Safety) Regulations 2008, UKCA marking). Other regions typically adopt or adapt ISO and IEC standards through national bodies.

#### Adjacent Standards for Related Configurations

| Configuration | Additional standard | Reason |
| --- | --- | --- |
| Mobile manipulator (arm on an AMR) | ISO 10218-1 / -2 (2025 editions), collaborative operation requirements formerly in ISO/TS 15066, ANSI/A3 R15.06 | The arm portion is an industrial robot; the combination needs a combined risk assessment |
| Service or personal-care robots (non-industrial) | ISO 13482 | Different intended use and user population |
| Performance and navigation benchmarks | ISO 18646 series, ASTM F45 test methods | Repeatable performance characterization; these are not safety certification standards |

### Risk Assessment Process

ISO 12100 prescribes an iterative process. It is the starting point for every AMR safety requirement.

```mermaid
flowchart TD
    A["Determine machine limits: use, space, time, environment, foreseeable misuse"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate risk: severity, exposure, probability, avoidability"]
    C --> D{"Risk acceptable?"}
    D -- "No" --> E["Step 1: Inherently safe design"]
    E --> F["Step 2: Safeguarding and complementary protective measures"]
    F --> G["Step 3: Information for use: signs, manuals, training"]
    G --> H["Re-assess residual risk and check for new hazards"]
    H --> D
    D -- "Yes" --> I["Document and validate"]
```

**Three-step method for reducing risk (in priority order):**

1. **Inherently safe design:** limit vehicle speed, mass, and kinetic energy; round edges; avoid pinch points; use lower-power actuation.
2. **Safeguarding and complementary measures:** safety scanners, bumpers, emergency stops, safe drive functions, warning lights and sounds, physical barriers at fixed hazards.
3. **Information for use:** floor markings, signage, manuals, operator training, procedures for restricted zones.

Information for use never substitutes for a feasible design or safeguarding measure.

**Example: Risk estimation with a simple risk graph.** A risk graph (as used in ISO 13849-1 Annex A) rates Severity of injury (S1 slight, S2 serious), Frequency and duration of exposure (F1 rare, F2 frequent), and Possibility of avoiding the hazard (P1 possible, P2 scarcely possible). A pedestrian being struck by a loaded AMR in a shared aisle is commonly rated S2, F2, P2, which leads to a required Performance Level of **d** for the stopping function [Inference: the rating depends on speed, mass, and site conditions, and must come from the actual assessment].

### AMR Hazard Catalogue

| Hazard | Typical cause | Typical protective measure |
| --- | --- | --- |
| Collision with a person (impact, crushing) | Person enters the path, blind corner, lost detection | Personnel-detection scanners, speed limiting, warning signals, protective stop |
| Crushing against fixed structure | Narrow aisle, dock, door, or racking | Speed limits near structures, bumper, safe clearances, contact detection |
| Load falls or shifts | Acceleration, braking, slope, unstable load | Acceleration limits, load restraint, load presence checks |
| Tip-over | Ramp, high center of gravity, load height | Slope limits, tilt monitoring, speed restrictions on ramps |
| Unexpected motion | Fault, restart after stop, software command | Safe Torque Off, holding brake, restart logic, isolation for maintenance |
| Loss of braking capability | Worn brakes, wet floor, downhill slope | Brake monitoring, conservative stopping distance, periodic brake tests |
| Pinch or shear at attachments | Conveyor top, lift, fork, manipulator | Guarding, two-stage enabling, safe zones |
| Battery hazards | Short circuit, thermal runaway, gas, charging faults | Certified battery and BMS, fusing, thermal protection, ventilated charging |
| Electrical shock | Damaged wiring, charging contacts | Protective bonding, insulation, touch-safe charging |
| Loss of localization | Repetitive environment, sensor failure | Not a safety function itself; safety scanners must remain effective without a map |
| Loss of communication | Wi-Fi dropout, fleet server outage | Autonomous safe behavior; emergency stop not dependent on Wi-Fi |
| Cybersecurity compromise | Unauthorized access to safety parameters or commands | Segregated safety network, authenticated configuration, signed firmware |
| Interaction with other traffic | Manual forklifts, other AMRs, doors, elevators | Traffic rules, intersection management, interlocks |

### Core Safety Functions

| Safety function | Purpose | Typical implementation | Related standards |
| --- | --- | --- | --- |
| Emergency stop | Bring the machine to a stop on human command | Hard-wired mushroom buttons, safety relay or safety controller, drive STO or SS1 | ISO 13850, IEC 60204-1 |
| Wireless emergency stop | Remote stop from a handheld or fleet system | Safety-rated wireless protocol; not general-purpose Wi-Fi | ISO 13850, IEC 62061 |
| Personnel detection and protective stop | Stop before contact with a person | Safety laser scanners with protective fields | ISO 3691-4, IEC 61496-3 |
| Speed limiting | Limit kinetic energy and stopping distance | Safe speed monitoring in the drive or controller | IEC 61800-5-2 (SLS) |
| Field-set switching | Select protective field size by speed and situation | Safety controller changes scanner field set from safe speed input | ISO 3691-4 |
| Stopping and braking | Bring the vehicle to rest and hold it | Regenerative or dynamic braking plus service and holding brakes | ISO 3691-4 |
| Torque removal | Prevent unintended drive torque | Safe Torque Off on each drive | IEC 61800-5-2 |
| Contact detection | Stop on physical contact | Bumper or safety edge | ISO 13856 |
| Tilt and stability monitoring | Prevent tip-over | Safety-rated inclination sensing | ISO 3691-4 |
| Warning signals | Alert nearby people | Lights, audible signals, projected floor indications | ISO 3691-4 |
| Manual mode / enabling control | Controlled maintenance and recovery motion | Enabling device, reduced speed | ISO 3691-4, IEC 60204-1 |
| Restart logic | Prevent unintended restart after a stop | Conditional automatic restart or manual reset | ISO 3691-4, ISO 13849-1 |

**Stop categories (IEC 60204-1).**

- **Category 0:** immediate removal of power to the actuators (uncontrolled stop).
- **Category 1:** controlled stop, then removal of power.
- **Category 2:** controlled stop with power maintained.

Emergency stops are category 0 or 1. Many AMR designs use SS1 (a controlled deceleration followed by STO) to avoid load-shifting from an abrupt torque cut, provided the standard's stopping requirements are still met.

**Key Points**

- A safety function is defined end-to-end: **sensor → logic → actuator**, and reliability is assessed for the whole chain.
- Safety functions must not depend on the general-purpose navigation computer, Wi-Fi, or the fleet manager.
- Safe speed monitoring needs a safety-rated speed source (for example, a safety-rated encoder or drive feedback), because field-set switching depends on it.

### Safety Architecture

The following diagram shows a common architecture: a certified safety layer with its own sensing and actuation paths, and a separate non-safety domain that can only make requests.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" font-family="sans-serif" font-size="12">
<title>AMR Safety Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">AMR Safety Architecture (svg_diagram)</text>
<text x="125" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Sensing</text>
<text x="390" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Safety logic</text>
<text x="655" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Actuation and signals</text>
<rect x="20" y="62" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="89" text-anchor="middle" fill="currentColor">Safety laser scanner (front)</text>
<rect x="20" y="114" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="141" text-anchor="middle" fill="currentColor">Safety laser scanner (rear)</text>
<rect x="20" y="166" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="193" text-anchor="middle" fill="currentColor">Contact bumper / safety edge</text>
<rect x="20" y="218" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="245" text-anchor="middle" fill="currentColor">E-stop buttons (on vehicle)</text>
<rect x="20" y="270" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="297" text-anchor="middle" fill="currentColor">Wireless E-stop receiver</text>
<rect x="20" y="322" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="349" text-anchor="middle" fill="currentColor">Safe speed / tilt monitoring</text>
<rect x="300" y="62" width="180" height="304" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="96" text-anchor="middle" font-weight="bold" fill="currentColor">Safety controller</text>
<text x="390" y="128" text-anchor="middle" fill="currentColor">Dual channel, PL d Cat 3</text>
<text x="390" y="160" text-anchor="middle" fill="currentColor">Field-set switching</text>
<text x="390" y="192" text-anchor="middle" fill="currentColor">Safe speed limit (SLS)</text>
<text x="390" y="224" text-anchor="middle" fill="currentColor">Stop logic (SS1 / STO)</text>
<text x="390" y="256" text-anchor="middle" fill="currentColor">Brake control (SBC)</text>
<text x="390" y="288" text-anchor="middle" fill="currentColor">Restart and reset logic</text>
<text x="390" y="320" text-anchor="middle" fill="currentColor">Diagnostics and monitoring</text>
<rect x="550" y="62" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="655" y="89" text-anchor="middle" fill="currentColor">Left drive: STO + safe feedback</text>
<rect x="550" y="114" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="655" y="141" text-anchor="middle" fill="currentColor">Right drive: STO + safe feedback</text>
<rect x="550" y="166" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="655" y="193" text-anchor="middle" fill="currentColor">Holding / service brake</text>
<rect x="550" y="218" width="210" height="44" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="655" y="245" text-anchor="middle" fill="currentColor">Warning lights and audible signal</text>
<line x1="230" y1="84" x2="300" y2="84" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="136" x2="300" y2="136" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="188" x2="300" y2="188" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="240" x2="300" y2="240" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="292" x2="300" y2="292" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="230" y1="344" x2="300" y2="344" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="84" x2="550" y2="84" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="136" x2="550" y2="136" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="188" x2="550" y2="188" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="240" x2="550" y2="240" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="404" width="460" height="48" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="250" y="425" text-anchor="middle" fill="currentColor">Non-safety domain: navigation, localization, fleet manager</text>
<text x="250" y="442" text-anchor="middle" fill="currentColor">(Wi-Fi, mission logic)</text>
<line x1="390" y1="404" x2="390" y2="366" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="500" y="392" fill="currentColor">Requests only; the safety layer can always override</text>
</svg>

**Vehicle safety states.**

```mermaid
stateDiagram-v2
    [*] --> Auto
    Auto --> ReducedSpeed: warning field entered
    ReducedSpeed --> Auto: warning field clear
    Auto --> ProtectiveStop: protective field violated
    ReducedSpeed --> ProtectiveStop: protective field violated
    ProtectiveStop --> Auto: field clear and restart conditions met
    Auto --> EmergencyStop: E-stop actuated
    ProtectiveStop --> EmergencyStop: E-stop actuated
    EmergencyStop --> Manual: manual reset and recovery
    Manual --> Auto: reset and operator validation
    Auto --> SafeFault: safety fault detected
    SafeFault --> Manual: maintenance
```

**Safe localization caveat.** Typical designs keep navigation and localization outside the safety function and rely on local sensing (scanner fields) plus safe speed monitoring. If a safety function depends on position (for example, speed zones tied to map location, or muting a scanner at a dock), then position estimation becomes safety-related. It then needs a validated safe-localization concept, such as redundant absolute references [Inference: acceptance criteria depend on the certifying body and the standard edition].

### Functional Safety: Performance Level and SIL

Functional safety standards quantify how reliably a safety function must work. Two parallel frameworks exist.

#### ISO 13849-1 Performance Level (PL)

The Performance Level ranges from **a** (lowest) to **e** (highest), defined by the average probability of dangerous failure per hour, $PFH_D$.

| PL | $PFH_D$ range (1/h) | Approx. SIL equivalent (IEC 61508 / 62061) |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $<10^{-4}$ | none |
| b | $\ge 3\times10^{-6}$ to $<10^{-5}$ | SIL 1 (approx.) |
| c | $\ge 10^{-6}$ to $<3\times10^{-6}$ | SIL 1 |
| d | $\ge 10^{-7}$ to $<10^{-6}$ | SIL 2 |
| e | $\ge 10^{-8}$ to $<10^{-7}$ | SIL 3 |

The PL depends on more than the $PFH_D$ number. It also depends on:

- **Category** (B, 1, 2, 3, 4), which describes the architecture and fault behavior. Category 3 requires single-fault tolerance with detection where practicable. Category 4 requires that accumulation of faults does not lose the function.
- **MTTFd**, the mean time to dangerous failure of each channel, classified as low (3 to <10 years), medium (10 to <30 years), high (30 to 100 years).
- **Diagnostic coverage (DC)**, classified as none (<60%), low (60% to <90%), medium (90% to <99%), high (≥99%).
- **Common cause failure (CCF)** measures, which require a score of at least 65 points.
- **Systematic failure avoidance and software measures**, including requirements for safety-related embedded software.

**Series combination of subsystems.** For a safety function built from subsystems in series, the dangerous failure rates add:

$$PFH_{D,total}=\sum_{i}PFH_{D,i}$$

**MTTFd of a channel** from series components:

$$\frac{1}{MTTF_d}=\sum_{i}\frac{1}{MTTF_{d,i}}$$

**Symmetrisation of two redundant channels** with different MTTFd values:

$$MTTF_d=\frac{2}{3}\left(MTTF_{d,C1}+MTTF_{d,C2}-\frac{1}{\dfrac{1}{MTTF_{d,C1}}+\dfrac{1}{MTTF_{d,C2}}}\right)$$

**Average diagnostic coverage** across blocks:

$$DC_{avg}=\frac{\sum_i DC_i/MTTF_{d,i}}{\sum_i 1/MTTF_{d,i}}$$

**Electromechanical wear parts** (contactors, relays, brakes, emergency stop switches) are characterized by $B_{10d}$, the number of cycles by which 10% of units fail dangerously:

$$MTTF_d=\frac{B_{10d}}{0.1\,n_{op}},\qquad n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$

where $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between cycles in seconds. ISO 13849-1 assumes a mission time of 20 years.

#### IEC 61508 / IEC 62061 Safety Integrity Level (SIL)

| SIL | $PFH$ range (1/h), high demand or continuous mode |
| --- | --- |
| 1 | $\ge 10^{-6}$ to $<10^{-5}$ |
| 2 | $\ge 10^{-7}$ to $<10^{-6}$ |
| 3 | $\ge 10^{-8}$ to $<10^{-7}$ |
| 4 | $\ge 10^{-9}$ to $<10^{-8}$ |

SIL claims also depend on hardware fault tolerance (HFT) and safe failure fraction (SFF) requirements, plus a lifecycle with systematic capability. Component makers such as scanner and drive vendors supply certified $PFH$ values so integrators can sum them.

**Example**

An AMR personnel-detection function is built from a safety scanner, a safety controller, two Safe Torque Off drive channels (both drives must remove torque, so both are in series for this function), and a holding brake. The values below are illustrative, not manufacturer data:

| Subsystem | $PFH_D$ (1/h) |
| --- | --- |
| Safety laser scanner | $5.0\times10^{-8}$ |
| Safety controller | $2.0\times10^{-8}$ |
| STO left drive | $1.2\times10^{-8}$ |
| STO right drive | $1.2\times10^{-8}$ |
| Holding brake channel | $3.0\times10^{-8}$ |
| **Total** | $1.24\times10^{-7}$ |

The total is $1.24\times10^{-7}$ 1/h, which lies in the PL d band. It cannot reach PL e, which needs a total below $10^{-7}$. The PL d claim still needs the Category 3 architecture, adequate DC, and CCF measures. The free IFA SISTEMA tool, or the simplified tables in ISO 13849-1, can be used to evaluate the full set of parameters.

### Personnel Detection and Stopping Distance

The core hazard is a moving vehicle meeting a person. The protective field length is built up from the distance travelled during the response time, the braking distance, and margins for measurement uncertainty. This mirrors the structure of ISO 13855:

$$S=v\,t_{resp}+d_{brake}+Z$$

where $v$ is vehicle speed (m/s), $t_{resp}$ is the total response time (sensor, safety logic, drive or brake reaction), $d_{brake}$ is the stopping distance after braking begins, and $Z$ sums the additional margins (scanner measurement tolerance, mounting, reflection, and similar terms).

**Braking distance** with constant deceleration $a$:

$$d_{brake}=\frac{v^2}{2a}$$

**Effective deceleration on a slope** with brake-limited deceleration $a_b$, friction coefficient $\mu$, and slope angle $\theta$. The friction-limited deceleration is

$$a_f=\min\left(a_b,\ \mu\,g\cos\theta\right)$$

and then, along the slope,

$$a=a_f-g\sin\theta\ \ (\text{downhill}),\qquad a=a_f+g\sin\theta\ \ (\text{uphill})$$

If $a\le 0$ downhill, the vehicle cannot be stopped by braking alone, and speed or slope limits must be revised.

Whether to add a term for a person's approach speed depends on the risk assessment and the requirements of the applicable standard, so check the standard's text for the intended zone type (for example, restricted versus non-restricted zones).

**Practical rules.**

- The protective field must cover the vehicle's swept width plus lateral margins during turns, so fields are often shaped and switched by steering angle and speed.
- The stopping distance must be verified at the worst case of load, floor friction, brake wear, slope, and speed. Measured values should replace calculated ones in the validation.
- Speed-dependent field switching must itself be safety-rated, since an incorrectly selected small field at high speed defeats the safeguard.
- Scanner detection capability is verified with the standard's test pieces, which represent legs or a body. Confirm the dimensions and required detection heights in the current text of ISO 3691-4.
- Blind corners, doorways, and reversing need extra measures (additional sensors, speed limits, warning signals, or traffic rules).

**Example**

The following script sums subsystem $PFH_D$ values, evaluates PL band membership, computes symmetrised MTTFd and average DC, and calculates protective field lengths for several braking scenarios. Values are illustrative only, and real designs use certified component data and measured stopping distances.

```python
"""amr_safety_calc.py - illustrative safety arithmetic for AMR design studies."""
import math

G = 9.81

PL_BANDS = [
    ("e", 1e-8, 1e-7),
    ("d", 1e-7, 1e-6),
    ("c", 1e-6, 3e-6),
    ("b", 3e-6, 1e-5),
    ("a", 1e-5, 1e-4),
]


def performance_level(pfh: float) -> str:
    """Map a PFHd value (1/h) to a PL band. PFHd alone does not prove a PL."""
    if pfh < 1e-8:
        return "e"
    for pl, lo, hi in PL_BANDS:
        if lo <= pfh < hi:
            return pl
    return "none"


def mttfd_symmetrised(c1: float, c2: float) -> float:
    """MTTFd (years) of two redundant channels with different MTTFd."""
    return (2.0 / 3.0) * (c1 + c2 - 1.0 / (1.0 / c1 + 1.0 / c2))


def mttfd_class(m: float) -> str:
    if m < 3:
        return "not acceptable"
    if m < 10:
        return "low"
    if m < 30:
        return "medium"
    return "high"  # ISO 13849-1 caps credited MTTFd at 100 years


def dc_avg(items):
    """items: list of (mttfd_years, dc_fraction)."""
    num = sum(dc / m for m, dc in items)
    den = sum(1.0 / m for m, _ in items)
    return num / den


def dc_class(dc: float) -> str:
    if dc < 0.60:
        return "none"
    if dc < 0.90:
        return "low"
    if dc < 0.99:
        return "medium"
    return "high"


def effective_decel(a_brake, mu, theta_deg, direction):
    """Net deceleration (m/s^2) along the travel direction."""
    th = math.radians(theta_deg)
    a_fric = min(a_brake, mu * G * math.cos(th))
    grav = G * math.sin(th)
    if direction == "downhill":
        a = a_fric - grav
    elif direction == "uphill":
        a = a_fric + grav
    else:
        a = a_fric
    if a <= 0:
        raise ValueError("Vehicle cannot be stopped by braking on this slope.")
    return a


def protective_field(v, t_resp, a, z_total):
    """Protective field length S = v*t_resp + v^2/(2a) + Z (meters)."""
    return v * t_resp + v ** 2 / (2.0 * a) + z_total


if __name__ == "__main__":
    pfh = {
        "safety_scanner": 5.0e-8,
        "safety_controller": 2.0e-8,
        "sto_left": 1.2e-8,
        "sto_right": 1.2e-8,
        "holding_brake": 3.0e-8,
    }
    total = sum(pfh.values())
    print(f"PFHd total          : {total:.3e} 1/h -> PL {performance_level(total)}")

    c1, c2 = 45.0, 30.0
    m = mttfd_symmetrised(c1, c2)
    dc = dc_avg([(c1, 0.99), (c2, 0.90)])
    print(f"MTTFd (symmetrised) : {m:.1f} y ({mttfd_class(m)})")
    print(f"DCavg               : {dc:.3f} ({dc_class(dc)})")

    T_RESP, Z, A_BRAKE = 0.25, 0.15, 1.5
    scenarios = [
        ("level, dry", 0.50, 0.0, "level"),
        ("downhill 3 deg, dry", 0.50, 3.0, "downhill"),
        ("level, wet", 0.14, 0.0, "level"),
        ("downhill 3 deg, wet", 0.14, 3.0, "downhill"),
    ]
    print()
    print(f"Protective field at v = 1.5 m/s (t_resp = {T_RESP} s, Z = {Z} m)")
    for name, mu, th, d in scenarios:
        a = effective_decel(A_BRAKE, mu, th, d)
        s = protective_field(1.5, T_RESP, a, Z)
        print(f"{name:<22} a={a:.3f} m/s^2  S={s:.3f} m")

    a_worst = effective_decel(A_BRAKE, 0.14, 3.0, "downhill")
    print()
    print(f"Worst-case sweep (downhill 3 deg, wet, a={a_worst:.3f} m/s^2)")
    for v in (0.5, 1.0, 1.5, 2.0):
        print(f"v={v:.1f} m/s  S={protective_field(v, T_RESP, a_worst, Z):.3f} m")
```

**Output**

Values are rounded and can vary slightly across platforms:



```
PFHd total          : 1.240e-07 1/h -> PL d
MTTFd (symmetrised) : 38.0 y (high)
DCavg               : 0.936 (medium)

Protective field at v = 1.5 m/s (t_resp = 0.25 s, Z = 0.15 m)
level, dry             a=1.500 m/s^2  S=1.275 m
downhill 3 deg, dry    a=0.987 m/s^2  S=1.665 m
level, wet             a=1.373 m/s^2  S=1.344 m
downhill 3 deg, wet    a=0.858 m/s^2  S=1.836 m

Worst-case sweep (downhill 3 deg, wet, a=0.858 m/s^2)
v=0.5 m/s  S=0.421 m
v=1.0 m/s  S=0.983 m
v=1.5 m/s  S=1.836 m
v=2.0 m/s  S=2.981 m
```

The worst-case field at 1.5 m/s is about 44% longer than the level, dry case, and field length grows faster than linearly with speed because of the $v^2$ term. This is why safe speed limiting and speed-dependent field sets are central to AMR safety design.

### Safety Requirements Specification

A written Safety Requirements Specification (SRS) is the bridge between the risk assessment and the design. A structured record for one function might look like this:

```yaml
safety_function: SF-01
name: Personnel detection and protective stop
source_hazard: H-001 collision with pedestrian in shared aisle
required_pl: d
required_category: 3
trigger: person or standard test piece inside the active protective field
safe_state: torque removed from both drives (STO) and brakes applied
max_response_time_ms: 250
inputs:
  - front safety scanner (field sets selected by safe speed)
  - rear safety scanner
logic: dual-channel safety controller
outputs:
  - STO left drive
  - STO right drive
  - brake release control
speed_dependent_fields: true
field_switching_source: safety-rated speed monitoring
fault_reaction: transition to safe state and require manual reset
restart_conditions: defined by risk assessment and applicable standard
independent_of:
  - navigation stack
  - fleet manager
  - general-purpose Wi-Fi
verification:
  - test piece detection at defined heights and angles
  - stopping distance at max load, worst-case floor, max speed, max slope
  - single-fault injection on channels
  - PFHd calculation with component data
validation_reference: VAL-PLAN-01
```

### Electrical, Battery, EMC, and Environmental Requirements

| Area | Typical requirement basis | AMR considerations |
| --- | --- | --- |
| Electrical equipment | IEC 60204-1, NFPA 79 (US) | Protective bonding, disconnect means, overcurrent protection, control circuit design, emergency stop wiring |
| Battery system | IEC 62619, IEC 62133-2, UL 1973, UN 38.3, ISO 3691-4 battery clauses | Cell and pack certification, BMS protection, fusing, thermal protection, ventilation and charging safety |
| Charging | Applicable product and installation rules | Contact charging touch-safety, arc protection, charger fault handling |
| EMC | IEC 61000-6-2, IEC 61000-6-4, immunity requirements for safety functions | Motor drive noise, wireless radios, and scanner immunity; safety functions must tolerate specified disturbances |
| Ingress protection | IEC 60529 | Dust, water, and washdown environments; scanner window contamination |
| Radio | RED (EU), FCC Part 15 (US) | Wi-Fi, wireless E-stop, and other radios |
| Environmental range | Product specification and test standards | Temperature, humidity, floor conditions; safety function performance must hold across the declared range |

### Software and AI in Safety

- **Safety-related embedded software** in the safety controller follows ISO 13849-1 software requirements (limited variability languages, structured development, module testing) or IEC 61508-3 / IEC 62061 for SIL claims.
- **Separation of concerns:** keep the safety software minimal, deterministic, and independently tested. Keep complex perception, learning-based planning, and mapping code in the non-safety domain.
- **Machine learning for safety functions** (for example, camera-based human detection acting as the safeguard) is difficult to certify against current functional safety standards, because behavior is data-dependent and hard to verify exhaustively. Guidance is emerging (for example, ISO/IEC TR 5469 on functional safety and AI, and the EU Machinery Regulation's provisions for self-evolving safety behavior). Most certified AMRs still rely on classical certified scanners for personnel protection, with ML used only for non-safety functions or for additional non-credited layers [Inference: this reflects current practice and may change as standards mature].
- **Configuration management:** safety parameters (field sets, speed limits) are safety-relevant data, so they need version control, checksums, authenticated modification, and re-validation after any change.
- **Change control:** a software update to the non-safety stack should not alter safety behavior, but this must be demonstrated (regression testing of safety functions, and impact analysis for any interface between domains).

### Cybersecurity and Safety Interaction

A security breach can defeat a safety function even if the hardware is compliant. Recommended measures include:

- Segregate safety-related networks and hard-wire or use dedicated safe protocols for emergency stops.
- Authenticate and log any change of safety parameters; use signed firmware for the safety controller and drives.
- Apply the ISA/IEC 62443 series (secure development lifecycle and component requirements) and the guidance in IEC TR 63074 on security aspects related to functional safety.
- Treat the fleet manager and Wi-Fi as untrusted for safety purposes: loss or compromise of these must lead to a safe behavior, and must not disable any safeguard.
- Track applicable EU cybersecurity obligations (the Machinery Regulation's corruption-protection requirements, and other product cybersecurity legislation) for the target markets, as their application dates and scope vary.

### Verification, Validation, and Certification

Verification checks that the design meets the specified requirements. Validation checks that the specified requirements actually achieve the needed risk reduction in the intended use.

| Activity | Evidence produced |
| --- | --- |
| Design review and FMEA / FMEDA | Failure mode analysis, diagnostic coverage, safe failure fraction |
| $PFH_D$ / PL / SIL calculation | Calculation report with component data and assumptions |
| Hardware fault injection | Proof that single faults lead to a safe state (Category 3 behavior) |
| Software verification | Code review, static analysis, unit and integration test records, coverage |
| Scanner detection tests | Detection of specified test pieces across the defined field, heights, and angles |
| Stopping distance tests | Measured stopping distance at worst-case load, speed, floor condition, slope, and brake wear |
| Emergency stop tests | Function, response time, and reset behavior, including wireless E-stop where fitted |
| Electrical and battery tests | Insulation, protective bonding, overcurrent, thermal, and charging tests |
| EMC tests | Emission and immunity, including functional safety performance under disturbance |
| Environmental and durability tests | Temperature, vibration, shock, ingress protection, and endurance |
| Field commissioning tests | Site-specific validation of routes, zones, and interactions |
| Documentation | Technical file, user manual, marking, declaration of conformity (EU) or listing report (US) |

**Certification routes.**

- **EU:** manufacturer conformity assessment and CE (later, under the Machinery Regulation, possible notified body involvement for certain machinery and safety components), with a technical file and declaration of conformity.
- **US:** no premarket approval, but NRTL listing (for example, to UL 3100) and conformance to R15.08 are widely required by customers and insurers.
- **Voluntary third-party certificates** (TÜV, DEKRA, and others) commonly document PL and SIL claims for the safety system.

```mermaid
flowchart TD
    A["Determine applicable laws and standards for target markets"] --> B["Risk assessment per ISO 12100"]
    B --> C["Safety requirements specification"]
    C --> D["Design safety functions and architecture"]
    D --> E["Verify PL or SIL: PFHd, category, DC, CCF, software"]
    E --> F["Test: detection, stopping, E-stop, faults, EMC, battery"]
    F --> G{"All requirements met?"}
    G -- "No" --> D
    G -- "Yes" --> H["Third-party assessment and technical file"]
    H --> I["Declaration of conformity or listing, marking, user information"]
    I --> J["Site risk assessment, commissioning, and training"]
    J --> K["Monitor incidents, manage changes, periodic re-validation"]
```

### Manufacturer, Integrator, and User Responsibilities

| Role | Main responsibilities |
| --- | --- |
| Manufacturer | Design to standards, provide safety functions, documentation, information for use, declaration or listing |
| System integrator | Site-specific risk assessment, layout and route design, integration with doors, elevators, conveyors, and manual traffic, system-level validation |
| Employer / user | Training, procedures, restricted-zone control, maintenance program, incident reporting, change management, periodic safety checks |

**Site deployment checklist.**

- Perform a site risk assessment that covers pedestrian density, blind corners, ramps, floor conditions, and mixed traffic with manual vehicles.
- Define zones (for example, restricted areas where only trained personnel work near AMRs, and shared areas with lower speed limits).
- Mark routes and hazards on the floor and with signage, and confirm warning lights and sounds are perceptible in the ambient noise.
- Validate stopping distance on the actual floors and slopes, including wet or contaminated conditions.
- Define emergency procedures (who can stop robots, how to recover a stopped robot, how to release brakes safely for manual moves).
- Apply lockout/tagout procedures for maintenance, and control access to charging areas.
- Re-run the risk assessment when layout, payload, speeds, traffic, or software versions change.
- Record incidents and near misses, and feed them back into the risk assessment.

### Common Pitfalls

- **Treating navigation reliability as safety reliability.** A robot that rarely gets lost is not thereby safe. Only the certified safety chain counts toward the PL or SIL claim.
- **Relying on Wi-Fi or the fleet manager for stopping.** Emergency stops and protective stops need independent, safety-rated paths.
- **Fixed protective fields sized only for nominal conditions.** Load, slope, wet floors, and brake wear lengthen stopping distance.
- **Summing PFH values but ignoring architecture.** A total in the PL d band does not prove PL d without Category, DC, CCF, and systematic measures.
- **Ignoring muting and bypass scenarios.** Docking, elevator entry, and narrow passages often tempt designers to disable scanner fields, which must be handled as a safety function with its own analysis.
- **Skipping re-validation after changes.** New speeds, payloads, attachments, or safety parameter edits invalidate earlier test evidence.
- **Assuming a product certificate covers the installation.** Site risk assessment and integration validation remain the integrator's and user's responsibility.
- **Ignoring the mobile manipulator combination.** An arm on a mobile base needs a combined risk assessment, including reach, motion while driving, and collaborative operation limits.
- **Confusing reliability metrics.** A high mean time between failures for the fleet does not show that the rate of dangerous failures is low enough for a given PL.

**Conclusion**

Industrial safety for AMRs rests on a clear chain of reasoning: identify hazards with ISO 12100, specify safety functions, allocate required reliability with ISO 13849-1 or IEC 62061, design a certified safety layer that is independent of the navigation stack, verify it with measured stopping distances and fault-injection evidence, and document conformity under the applicable regional regime (ISO 3691-4 with EU rules, ANSI/A3 R15.08 and UL 3100 in North America). The obligation continues after delivery through site risk assessment, training, and change management, and it is due to change as the EU Machinery Regulation applies and as standards for AI-enabled safety functions mature.

**Related Topics**

- Risk assessment methods for mobile robots (risk graphs, HAZOP, FMEA, STPA)
- Safety laser scanner configuration, field sets, and validation testing
- Safe drive functions (STO, SS1, SLS, SBC) and safe encoder concepts
- Functional safety software development (IEC 61508-3, MISRA, static analysis)
- Safety-rated wireless communication and wireless emergency stop design
- Mobile manipulator safety (ISO 10218, collaborative operation, speed and separation monitoring)
- Battery safety, BMS design, and thermal runaway mitigation
- Cybersecurity for robotic fleets (ISA/IEC 62443, secure update and access control)
- Safety cases and assurance arguments for autonomous systems
- EU Machinery Regulation transition planning and conformity assessment
- Safety of AI and machine-learning perception in industrial settings
- Incident investigation and safety performance monitoring for AMR fleets