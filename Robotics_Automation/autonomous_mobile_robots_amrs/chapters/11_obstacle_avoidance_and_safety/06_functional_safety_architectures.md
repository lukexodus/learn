## Functional Safety Architectures


A **functional safety architecture** is the structured arrangement of sensors, logic solvers, actuators, communication links, power supplies, and software that together implement the **safety functions** of an Autonomous Mobile Robot (AMR), and that demonstrably achieves a required level of risk reduction even when random hardware faults or systematic faults occur. *Functional safety* itself is the part of overall safety that depends on a system or equipment operating correctly in response to its inputs, including safe handling of foreseeable faults (IEC 61508 definition, paraphrased). For AMRs, the architecture determines how detection (scanners, bumpers, e-stops), decision (safety controller), and reaction (safe torque off, brakes) are partitioned, diversified, monitored, and separated from the non-safety navigation and fleet software.

### 1. Foundations: From Hazard to Safety Function

**Key Points**

- **Hazard:** A potential source of harm, such as collision with a person, crushing between vehicle and rack, tip-over, or unintended motion during maintenance.
- **Risk:** Combination of the severity of harm and the probability of its occurrence (frequency and duration of exposure, probability of a hazardous event, possibility of avoidance).
- **Risk reduction hierarchy** (ISO 12100): inherently safe design first, then safeguarding and complementary protective measures, then information for use (training, signage). Functional safety architectures implement the *safeguarding* layer and part of the complementary layer.
- **Safety function:** A specific function whose failure could increase risk, defined as *sensing + logic + reaction* with a required integrity. Example: "When a person is detected within the protective field, remove drive torque and apply brakes within 250 ms."
- **Required integrity:** Expressed as a Performance Level ($PL_r$, ISO 13849-1), a Safety Integrity Level ($SIL$, IEC 62061 / IEC 61508), or an Automotive Safety Integrity Level ($ASIL$, ISO 26262) for vehicles in that regulatory domain.
- The architecture must be designed **top-down from the safety functions**, not by adding certified components to an existing design after the fact.

```mermaid
flowchart TD
    A[Hazard Identification<br/>and Risk Assessment] --> B[Define Safety Functions<br/>and Required Integrity]
    B --> C[Allocate Functions to<br/>Architecture Elements]
    C --> D[Select Architecture<br/>Category / HFT / Structure]
    D --> E[Select Components<br/>with Reliability Data]
    E --> F[Calculate PFH_D<br/>and Verify PL / SIL]
    F --> G{Target Met?}
    G -->|No| D
    G -->|Yes| H[Software Design<br/>and Verification]
    H --> I[Validation and<br/>Functional Testing]
    I --> J[Documentation and<br/>Change Control]
```

### 2. Governing Standards Landscape

The applicable standards depend on the AMR's application domain, jurisdiction, and whether it is treated as a machine, an industrial truck, a robot, or a road/off-road vehicle. Editions and harmonization status change; verify current versions.

| Standard | Role in AMR Functional Safety Architecture |
| --- | --- |
| **IEC 61508** (Parts 1–7) | Generic basis: safety lifecycle, SIL 1–4, hardware fault tolerance, systematic capability, software requirements |
| **ISO 13849-1 / -2** | Machinery: PL a–e, Categories B/1/2/3/4, MTTF$_d$, DC, CCF; validation |
| **IEC 62061** | Machinery: SIL-based approach, subsystem architecture, SILCL |
| **ISO 3691-4** | Driverless industrial trucks: required safety functions, personnel detection, stopping, verification |
| **ANSI/RIA R15.08 (parts 1–2)** | US industrial mobile robots: safety requirements and performance criteria |
| **ANSI/ITSDF B56.5** | US driverless automatic guided industrial vehicles |
| **ISO 12100** | Risk assessment and risk reduction methodology |
| **IEC 61800-5-2** | Safe drive functions: STO, SS1, SS2, SLS, SBC, SOS, SDI |
| **IEC 61496 (-1, -3)** | ESPE and AOPDDR (safety laser scanners) |
| **IEC 61784-3 / IEC 61158** | Functional safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE) and black-channel principle |
| **ISO 26262** | Road-vehicle functional safety (ASIL A–D); sometimes referenced for outdoor or on-road autonomous platforms |
| **ISO 13482** | Personal care robots |
| **ISO 10218 / ISO/TS 15066** | Industrial robot arms and collaborative operation (mobile manipulators) |
| **IEC 62443** | Industrial cybersecurity, relevant because security compromise can defeat safety |
| **ISO 21448 (SOTIF)** | Safety of the intended functionality: performance limitations of perception/ML, complementary to functional safety |
| **UL 3100 / UL 1740** | North American standards for automated mobile platforms and robots (scope varies) |
| **ISO/IEC/IEEE 12207, IEC 61508-3** | Software lifecycle and safety software requirements |

**Key Points**

- The **same physical AMR** may need to satisfy several standards (for example, ISO 3691-4 for the vehicle, ISO 13849-1 for control subsystems, IEC 61800-5-2 for drives), and their metrics must be reconciled consistently.
- Compliance strategy is jurisdiction-dependent: EU machinery legislation (Machinery Directive 2006/42/EC, succeeded by Regulation (EU) 2023/1230 with a transition ending in January 2027) uses harmonized standards for presumption of conformity [Inference: verify current harmonization status and transition dates].

### 3. Integrity Levels and Metrics

#### 3.1 Required Integrity Levels

For **continuous or high-demand** safety functions (typical in AMRs, since demands can be frequent), integrity is quantified by the **average frequency of a dangerous failure per hour**, $PFH_D$.

| PL (ISO 13849-1) | $PFH_D$ range (1/h) | SIL (IEC 62061 / 61508, high demand) | $PFH_D$ range (1/h) |
| --- | --- | --- | --- |
| a | $\geq 10^{-5}$ to $<10^{-4}$ | – | – |
| b | $\geq 3\times10^{-6}$ to $<10^{-5}$ | 1 | $\geq 10^{-6}$ to $<10^{-5}$ |
| c | $\geq 10^{-6}$ to $<3\times10^{-6}$ | 1 | $\geq 10^{-6}$ to $<10^{-5}$ |
| d | $\geq 10^{-7}$ to $<10^{-6}$ | 2 | $\geq 10^{-7}$ to $<10^{-6}$ |
| e | $\geq 10^{-8}$ to $<10^{-7}$ | 3 | $\geq 10^{-8}$ to $<10^{-7}$ |
| – | – | 4 | $\geq 10^{-9}$ to $<10^{-8}$ |

The PL/SIL correspondence is approximate; the methodologies differ and the standards provide informative mapping guidance only.

For **low-demand** functions (demand rate $\leq 1$ per year, less typical for AMR motion safety), integrity is quantified by $PFD_{avg}$ (average probability of dangerous failure on demand).

#### 3.2 Reliability Parameters (ISO 13849-1 Vocabulary)

- **$MTTF_d$:** Mean time to dangerous failure per channel. Classes: low (3 to <10 years), medium (10 to <30 years), high (30 to 100 years; capped at 100 years).
- **$DC$ (Diagnostic Coverage):** Fraction of dangerous failures detected by online diagnostics. Classes: none (<60%), low (60% to <90%), medium (90% to <99%), high (≥99%).
- **$CCF$ (Common Cause Failure):** A scoring process (minimum 65 of 100 points) for measures such as separation, diversity, overvoltage protection, and environmental testing.
- **Component lifetime $T_{10d}$:** For wear-out components (relays, contactors, pushbuttons), $T_{10d} = B_{10d}/n_{op}$, where $B_{10d}$ is the number of cycles until 10% of components fail dangerously and $n_{op}$ is the annual number of operations. Then

$$MTTF_d = \frac{B_{10d}}{0.1\, n_{op}}$$

with $n_{op} = \dfrac{d_{op}\, h_{op}\, 3600}{t_{cycle}}$ for $d_{op}$ operating days per year, $h_{op}$ hours per day, and $t_{cycle}$ seconds per cycle.

- **IEC 61508 parameters:** Safe Failure Fraction ($SFF$), Hardware Fault Tolerance ($HFT$), failure rates $\lambda_{DU}$ (dangerous undetected), $\lambda_{DD}$ (dangerous detected), $\lambda_S$ (safe), and Beta factor $\beta$ for common cause.

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}, \qquad DC = \frac{\lambda_{DD}}{\lambda_D}$$

#### 3.3 Systematic vs. Random Faults

- **Random hardware faults:** Characterized statistically (failure rates); mitigated by redundancy, diagnostics, and reliability.
- **Systematic faults:** Deterministic from a design, specification, software, or process error; **not** reduced by adding identical redundancy. Addressed by lifecycle rigor, reviews, testing, diversity, and process (systematic capability, SC 1–4, in IEC 61508).

### 4. Fundamental Architectural Patterns

#### 4.1 ISO 13849-1 Designated Architectures (Categories)

| Category | Structure | Fault Behavior | Typical Use |
| --- | --- | --- | --- |
| **B** | Single channel, basic components | Fault can cause loss of safety function | Low risk only |
| **1** | Single channel, well-tried components and principles | Reliability via proven components; no diagnostics | Simple, low-risk |
| **2** | Single channel + periodic test channel | Loss between tests possible; test detects fault | Moderate risk; test-interval dependent |
| **3** | Dual channel with cross-monitoring | Single fault does not lead to loss of safety function; detection where practicable | Common for AMR safety scanners, E-stop, STO |
| **4** | Dual channel with high diagnostic coverage | Fault accumulation does not lead to loss of safety function | Higher risk; high DC |

#### 4.2 Redundancy Configurations (IEC 61508 Notation: $MooN$)

A **$MooN$** ("$M$ out of $N$") architecture requires $M$ of $N$ channels to function correctly (or to agree) for the safety function to be available (or to trip).

| Architecture | Meaning | Hardware Fault Tolerance | Characteristic |
| --- | --- | --- | --- |
| **1oo1** | Single channel | 0 | Simplest; any dangerous fault defeats function |
| **1oo2** | Either of two channels can trigger the safe state | 1 | High safety, lower availability (spurious trips more likely) |
| **2oo2** | Both channels must agree to allow operation/trip | 0 (for safety) | Higher availability; not fault tolerant for the safety demand |
| **1oo2D** | 1oo2 with diagnostics that reconfigure on detected fault | 1 | Common in safety PLCs and scanners; good safety and availability |
| **2oo3** | Majority voting of three channels | 1 | High safety and high availability; higher cost/complexity |

Typical safety-rated AMR components (safety scanners, safety controllers, STO drive inputs) use **1oo2D-style** dual-channel architectures internally and present a single certified subsystem to the integrator.

#### 4.3 The Sensor–Logic–Actuator (Input–Logic–Output) Chain

Every safety function is a series chain of subsystems; the **overall** integrity is limited by the weakest and by the sum of their failure contributions:

$$PFH_{D,\text{function}} \approx \sum_{k} PFH_{D,k}$$

**Example**

A protective-stop function has: safety scanner ($PFH_D = 8\times10^{-9}\,\text{h}^{-1}$), safety controller ($PFH_D = 3\times10^{-9}\,\text{h}^{-1}$), and two drives' STO inputs each treated as a subsystem ($PFH_D = 5\times10^{-9}\,\text{h}^{-1}$ each) plus a brake output stage ($PFH_D = 2\times10^{-8}\,\text{h}^{-1}$).

$$PFH_{D,\text{total}} \approx 8\times10^{-9} + 3\times10^{-9} + 5\times10^{-9} + 5\times10^{-9} + 2\times10^{-8} = 4.1\times10^{-8}\ \text{h}^{-1}$$

**Output**

$4.1\times10^{-8}\ \text{h}^{-1}$ falls in the PL e / SIL 3 band ($10^{-8}$ to $<10^{-7}$) numerically. However, the *claimable* level is additionally capped by architectural constraints (category, HFT, SFF, systematic capability of each element) and by each component's own rating; the numerical PFH alone does not decide the level. All figures are illustrative; real values come from manufacturer safety manuals.

### 5. Reference Architecture for an AMR

```mermaid
flowchart TD
    subgraph Non_Safety_Domain[Non-Safety Domain: performance and autonomy]
        NAV[Navigation / Planning / Localization]
        FLEET[Fleet Management / Task Executor]
        PERC[Perception: ML / SLAM / Cameras]
        MC[Motion Controller<br/>velocity commands]
    end
    subgraph Safety_Domain[Safety Domain: certified, independent]
        SCAN[Safety Scanners<br/>Type 3 / PL d or higher]
        BUMP[Bumpers / Tactile Edges]
        ES[E-Stop Devices<br/>wired + wireless]
        ENC[Safe Speed Sensing<br/>dual encoders]
        SC[Safety Controller / Safety PLC<br/>1oo2D, dual channel]
        subgraph Reaction[Safe Reaction Elements]
            STO[Drive STO / SS1 / SLS]
            BRK[Fail-safe Brakes<br/>SBC]
            CON[Contactors<br/>feedback monitored]
        end
    end
    NAV --> MC
    PERC --> NAV
    FLEET --> NAV
    MC -->|velocity references| STO
    SCAN --> SC
    BUMP --> SC
    ES --> SC
    ENC --> SC
    SC -->|field-set select| SCAN
    SC --> STO
    SC --> BRK
    SC --> CON
    SC -.->|status, diagnostics only| NAV
```

**Key Points**

- The **safety domain is independent**: it can stop the vehicle without cooperation from the non-safety domain. The reverse channel (status to navigation) is informational and must not become a path through which non-safety software can influence safety outputs.
- **Freedom from interference** between domains must be shown (partitioning of memory, CPU time, communication, and power) whenever non-safety and safety software share hardware.
- The **motion controller** commands velocity through the drive; the safety layer sits *between* it and torque generation by way of STO/SLS, so an unsafe command from software can be overridden.
- Safety-rated sensing (scanners, encoders) feeds only the safety controller; separate copies of navigation data may be shared read-only.

### 6. Architectural Approaches to Combining Safety and Autonomy

#### 6.1 Independent Safety Layer ("Monitor/Actuator" or "Safety Envelope")

The autonomy stack (complex, ML-enabled, non-certified) computes desired motion; an independent, simple, certified safety layer enforces a **safety envelope** (maximum speed as function of clearance, stop conditions). The safety layer does not attempt to plan; it only permits or forbids.

- Advantages: certification effort is concentrated on a small, analyzable component; perception/planning can evolve rapidly.
- Trade-off: conservative envelopes can reduce throughput; nuisance stops if the autonomy is not tuned to stay within the envelope.

#### 6.2 Dual-Channel Diverse Redundancy

Two channels with **diverse** implementations (different hardware, different software teams, different sensing modalities) each evaluate the safety condition. Diversity reduces systematic and common-cause faults.

- Example: one channel uses a safety laser scanner's OSSD output; the other uses a safety-rated 3D camera or radar evaluated by a separate controller.

#### 6.3 Safety Supervisor / Watchdog Pattern

A simple, independent supervisor periodically challenges the main compute (heartbeat, question-answer watchdog, timing checks). Failure to respond within the window triggers the safe state via a path that does not depend on the main computer.

- **Window watchdog:** Requires the heartbeat within a minimum and maximum time to detect both too-fast and stalled loops.
- **Q&A watchdog:** The supervisor sends a challenge; the main compute must reply with the correct computed answer, detecting instruction-stream faults.

#### 6.4 Safe State Definition

Every safety function must define a **safe state** reachable from any fault or demand. For AMRs the standard safe state is **motion stopped, torque removed, brakes applied**, but some situations require exceptions (for example, holding a load on a lift, or stopping on a slope; an immediate power removal may worsen hazard, so a controlled stop and hold can be preferred, provided the design still guarantees eventual safe torque removal).

#### 6.5 Degraded Modes and Fault Reactions

Define graded reactions per fault severity:

| Detected Condition | Typical Reaction |
| --- | --- |
| Single fault in one channel, function still available | Log, warn, limit speed or complete task then require service (per standard and risk assessment) |
| Loss of redundancy in a channel | Reduced speed / restricted operation until repaired |
| Dangerous fault, cannot guarantee function | Safe stop, latch fault, require reset |
| Loss of safe communication | Safe stop after monitored timeout |
| Power supply out of range | Safe stop; verify brake and STO remain effective in brownout |

### 7. Hardware Architecture Elements

#### 7.1 Safety Controllers

- **Dual-processor lockstep or dual-channel diverse cores** with cross-comparison of outputs.
- **Monitored safe outputs** (OSSD, relay, safe digital outputs) with internal test pulses.
- **Safe inputs** with two-channel evaluation, discrepancy time monitoring (allowed skew between channels), and short-circuit detection.
- **Configuration integrity:** CRC/signature over the safety program and parameters; download and verification procedures under access control.

#### 7.2 Drives and Actuation

- **STO:** Two independent hardware paths removing gate-drive enable; certified per IEC 61800-5-2 (drive datasheet gives $PFH_D$ and PL/SIL).
- **SS1/SS2/SLS/SDI/SOS:** Safe drive-integrated functions using safe encoders; reduce external logic requirements when the drive provides them certified.
- **Brakes:** Spring-applied, electrically released; consider brake monitoring, brake-test procedures (periodic verification of holding torque), and redundancy (two independent brakes or brake plus STO for the safe-state).
- **Contactors:** Mechanically linked (force-guided) auxiliary contacts for feedback monitoring; fault detection of welded contacts.

#### 7.3 Sensing

- **Safety scanners:** Certified detection with OSSD or safe network outputs.
- **Safe speed and position sensing:** Dual encoders (diverse principles where possible), or a safety-rated encoder, with plausibility checking; used for safely limited speed and field-set switching.
- **Bumpers and tactile edges:** Safety-rated contact sensors with monitored circuits (for example, 8k2 resistor termination for open/short detection).
- **Inertial sensors:** Where used for tilt or tip-over detection, safety-rated variants or cross-checked redundancy are needed.

#### 7.4 Power Architecture

- **Independent, monitored supplies** for the safety domain with undervoltage/overvoltage detection.
- **Energy for safe reaction:** Ensure brake release/apply circuits and safety logic remain functional for the required time after main power loss (for example, capacitors or dedicated backup).
- **Separation and protection:** Fusing, reverse-polarity protection, surge/transient protection; segregation of safety wiring from high-power and high-dv/dt wiring.
- **Regenerative energy:** Braking energy must not overvoltage the DC bus or damage safety electronics; use braking resistors or bus management.

#### 7.5 Safe Communication

The **black-channel principle** treats the transport (Ethernet, wireless, CAN) as untrusted and adds safety protocol layers that detect the communication error classes: corruption, repetition, deletion, insertion, resequencing, delay, masquerade. Mechanisms include sequence numbers, timeouts, unique connection IDs, and CRCs.

- **PROFIsafe, CIP Safety, FSoE (Fail Safe over EtherCAT), openSAFETY, CC-Link IE Safety:** Certified safe protocols on standard industrial networks.
- **Safe wireless:** Certified radio links for wireless E-stop and safe zone signaling, with fail-safe timeout behavior.
- **Response time contribution:** Add the safe communication cycle and watchdog time to the overall response time in stopping-distance calculations.

### 8. Software Architecture and Development

#### 8.1 Software Safety Requirements (IEC 61508-3, ISO 13849-1 §4.6, IEC 62061)

- **Safety-related application software** (SRASW) written in limited-variability languages (for example, IEC 61131-3 function block diagram or ladder logic, using certified function blocks) is preferred for machinery safety controllers.
- Use **certified, pre-verified function blocks** for E-stop, muting, two-hand, enabling functions.
- **Embedded safety software** (firmware, RTOS) developed under IEC 61508-3 techniques appropriate to the SIL: defensive programming, coding standards (for example, MISRA C), static analysis, code coverage (statement, branch, MC/DC for higher levels), independent verification, and traceability from requirements to tests.

#### 8.2 Partitioning and Freedom From Interference

When safety and non-safety functions share a processor:

- **Spatial isolation:** Hardware memory protection (MPU/MMU), separate address spaces, hypervisors.
- **Temporal isolation:** Fixed-priority or time-triggered scheduling with worst-case execution time analysis; budget enforcement.
- **Communication isolation:** One-way data flow, message validation, no shared writable buffers across domains.
- **Fault containment:** A fault in non-safety software must not propagate (for example, memory corruption, CPU starvation, bus flooding).

The strictest approach is **physical separation** into separate processors, which is the common industrial AMR design.

#### 8.3 Machine Learning and Perception in the Safety Loop

- ML-based perception (person detection from cameras, 3D point-cloud classifiers) is currently difficult to certify to high PL/SIL because of statistical performance, insufficient specification of "correct", and sensitivity to distribution shift [Inference: state of practice evolving; standards work such as ISO/PAS 8800 for automotive AI and ISO/IEC TR 5469 on functional safety and AI is ongoing].
- Common architecture: ML perception operates in the **non-safety domain** to improve efficiency and reduce nuisance trips; **conventional certified sensing** remains the safety-rated detector.
- Where ML supports a safety-related claim, use **runtime monitors**, uncertainty estimation, redundancy with a diverse conventional sensor, and a safety case addressing SOTIF (ISO 21448) triggering conditions and performance limitations.

#### 8.4 Software Diagnostics Techniques

| Technique | Purpose |
| --- | --- |
| CPU self-tests (instruction set, registers, ALU) | Detect processor faults |
| RAM march tests, ECC | Detect memory faults |
| Flash CRC / signature checks | Detect program corruption |
| Stack overflow and range checks | Detect systematic runtime errors |
| Program flow monitoring (logical/temporal) | Detect execution faults |
| Plausibility checks (dual encoder comparison) | Detect sensor faults |
| Input discrepancy monitoring | Detect stuck or mismatched redundant inputs |
| Output feedback monitoring (readback) | Detect failed outputs |
| Clock monitoring | Detect oscillator drift or failure |

### 9. Safety Functions Typically Allocated on an AMR

| Safety Function | Inputs | Logic | Reaction |
| --- | --- | --- | --- |
| Emergency stop | E-stop devices (wired/wireless) | Safety controller | STO + brakes (Stop 0/1) |
| Personnel protective stop | Safety scanner(s) | Safety controller / scanner internal | SS1/STO + brakes |
| Speed-dependent field switching | Safe speed sensing | Safety controller | Selection of scanner field sets |
| Safely limited speed (SLS) | Safe speed sensing | Drive/safety controller | Speed limit, stop on violation |
| Bumper contact stop | Tactile edges | Safety controller | Immediate stop |
| Safe direction (SDI) | Safe encoder | Drive/safety controller | Inhibit motion in disallowed direction |
| Load handling interlock | Fork/lift position sensors | Safety controller | Inhibit travel with raised load beyond limits |
| Tip-over / slope protection | Tilt sensors | Safety controller | Speed limit or stop |
| Safe brake test | Brake feedback + torque test | Safety controller | Prevent operation if brake fails test |
| Zone/area access (fleet) | Safe wireless or wired zone signals | Safety controller | Stop or restrict in shared zones |
| Manual mode enabling | Enabling switch (3-position) | Safety controller | Enable slow manual motion only while held mid-position |

### 10. Verification: Calculating Architecture Metrics

#### 10.1 Simplified PL Estimation (ISO 13849-1, Category 3 Example)

For a Category 3 channel, each channel with $MTTF_d$ and symmetrized channel value:

$$MTTF_{d,\text{sym}} = \frac{2}{3}\left(MTTF_{d,C1} + MTTF_{d,C2} - \frac{1}{\frac{1}{MTTF_{d,C1}} + \frac{1}{MTTF_{d,C2}}}\right)$$

For identical channels this reduces to $MTTF_{d,\text{sym}} = MTTF_d$ of one channel.

**Example**

Two identical channels each with $MTTF_d = 60$ years (high), $DC = 95\%$ (medium), CCF score ≥ 65, Category 3. Per the ISO 13849-1 simplified table, the combination of Category 3, medium DC, and high MTTF$_d$ yields **PL d** (and, for Category 3 with medium DC, high MTTF$_d$ is the typical route to PL d; PL e requires Category 4 with high DC and high MTTF$_d$ in the standard's table).

**Output**

Estimated **PL d**, $PFH_D$ in the range $10^{-7}$ to $<10^{-6}\,\text{h}^{-1}$ (the standard's table gives a specific value, for example on the order of $10^{-7}$; consult the exact table entry). This is a design-time estimate; final PL is confirmed with the complete calculation and the validation activities of ISO 13849-2.

#### 10.2 IEC 61508 Architectural Constraints

For Route 1H, the maximum achievable SIL of a subsystem depends on the Safe Failure Fraction and Hardware Fault Tolerance (Type A/B element classification):

| SFF | Type B element, HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| <60% | not allowed | SIL 1 | SIL 2 |
| 60%–<90% | SIL 1 | SIL 2 | SIL 3 |
| 90%–<99% | SIL 2 | SIL 3 | SIL 4 |
| ≥99% | SIL 3 | SIL 4 | SIL 4 |

(For Type A elements, the allowed SIL is generally one level higher for the same SFF/HFT combination. Route 2H, based on field-proven reliability data, provides an alternative. Verify against the current standard text.)

#### 10.3 Simplified Probabilistic Model (Illustrative)

For a $1oo2$ architecture with identical channels, dangerous undetected failure rate $\lambda_{DU}$, dangerous detected rate $\lambda_{DD}$, common cause fraction $\beta$ (undetected) and $\beta_D$ (detected), test interval $T_1$, mean time to restoration $MTTR$, a widely used simplified high-demand approximation is:

$$PFH_{1oo2} \approx 2\,(1-\beta)\,\lambda_{DU}\,\big[(1-\beta)\lambda_{DU}\,t_{CE} \big] \;+\; \beta\,\lambda_{DU}$$

with an effective channel-equivalent downtime $t_{CE}$ that combines $T_1/2$ (undetected faults revealed at proof test) and $MTTR$ (detected faults), weighted by their respective fractions. This is a simplification; full treatment (IEC 61508-6 Annex B) uses detailed formulas or Markov models.

**Key Points**

- The **common cause term $\beta\lambda_{DU}$ usually dominates** in redundant architectures, so improvement from adding redundancy saturates; reducing $\beta$ (separation, diversity, environmental robustness) is often more effective than adding channels.
- Undetected faults are the main threat: high diagnostic coverage and appropriate proof-test intervals directly reduce $PFH_D$.

### 11. Stopping Distance and Safety Response Time as Architecture Constraints

The architecture determines the **total response time** $T_{resp}$, which feeds into speed limits and protective field dimensions:

$$T_{resp} = T_{sensor} + T_{comm} + T_{logic} + T_{drive} + T_{brake}$$



$$S_{stop} = v\,T_{resp} + \frac{v^2}{2\,a_{brake}}$$

Design decisions with direct impact:

- Direct hardwired OSSD-to-STO paths minimize $T_{comm}$ and $T_{logic}$; networked safe communication adds cycle and watchdog times.
- SS1 with a monitored ramp adds deceleration time but can shorten distance versus a coasting Stop 0.
- Brake apply time depends on the electromagnetic and mechanical design; brake torque variation and wear must be included.

Reduce speed or increase clearance when $S_{stop}$ exceeds the available distance; speed limitation via SLS is an architectural lever for keeping the vehicle within a protective field's capability.

### 12. Lifecycle, Validation, and Documentation

#### 12.1 Safety Lifecycle (Simplified V-Model)

```mermaid
flowchart LR
    A[Hazard and Risk Analysis] --> B[Safety Requirements Spec]
    B --> C[Architecture Design]
    C --> D[Module / Software Design]
    D --> E[Implementation]
    E --> F[Module Testing]
    F --> G[Integration Testing]
    G --> H[System Validation]
    H --> I[Operation and Maintenance]
    I --> J[Modification and Re-validation]
    B -.validates.-> H
    C -.verifies.-> G
    D -.verifies.-> F
    J -.impact analysis.-> A
```

#### 12.2 Verification and Validation Activities

- **Static analysis:** Reviews, FMEA, FMEDA (Failure Modes, Effects, and Diagnostic Analysis to derive $\lambda_{DD}$, $\lambda_{DU}$, SFF), FTA, and reliability block diagrams.
- **Dynamic testing:** Functional testing of each safety function, boundary and timing tests, and fault-injection tests (wire breaks, cross-shorts, stuck outputs, power dips, communication loss, encoder faults, memory corruption where feasible).
- **Response time measurement:** Physical measurement with instrumentation (for example, oscilloscope on scanner OSSD to drive STO, plus measured stopping distance).
- **Environmental and EMC tests:** Per relevant standards and deployment conditions.
- **Independent assessment:** Level of independence increases with required integrity (IEC 61508 defines independence requirements by SIL); third-party certification is common for components and sometimes for the complete vehicle.
- **Safety case:** A structured argument (for example, Goal Structuring Notation, GSN) linking claims, evidence, and assumptions, showing that the architecture achieves the required integrity in its operating context.

#### 12.3 Configuration and Change Management

- Baseline every safety-relevant hardware revision, firmware version, parameter set, and safety program checksum.
- Perform impact analysis before any change (payload geometry, speed, brake wear part change, software update, floor conditions) and repeat the affected validation activities.
- Maintain traceability from hazards to requirements to design elements to tests.

#### 12.4 Operation and Maintenance

- Periodic proof tests (brake tests, E-stop function tests, scanner verification, STO tests), scheduled to the intervals assumed in $PFH_D$ calculations.
- Monitor diagnostic logs and trip statistics; investigate nuisance trips rather than permitting bypass.
- Control of access to safety configuration tools and physical protection against tampering.

### 13. Interaction With Cybersecurity

- A compromised safety controller, configuration tool, or safe-communication endpoint can defeat safety; **security is a prerequisite for safety** in networked AMRs (IEC 62443, IEC TR 63069 on the framework connecting safety and security).
- Measures: authenticated configuration download, signed firmware, role-based access, network segmentation between safety and business networks, disabling unused ports, secure wireless pairing, logging and integrity monitoring.
- The safety function must remain valid in the presence of foreseeable malicious and accidental network anomalies (safe protocols provide integrity but not confidentiality or availability, which are handled by security controls).

### 14. Common Design Patterns and Trade-offs

| Pattern | Benefit | Cost or Limitation |
| --- | --- | --- |
| Single safety controller, dual-channel, direct wiring | Simple, fast response, easy validation | Limited flexibility for many field sets and complex logic |
| Networked safe I/O over safe fieldbus | Flexible, reduced wiring, richer diagnostics | Additional latency and configuration complexity |
| Safety functions integrated in drive (STO/SLS/SS1) | Fewer components, shorter response | Ties safety function to the drive vendor; verify certification scope |
| Safety PLC + separate navigation computer | Clear domain separation, best practice | Requires careful interface design and state synchronization |
| Mixed-criticality single SoC with hypervisor | Compact, lower cost | Heavy freedom-from-interference and certification effort |
| Diverse redundant sensing (scanner + 3D camera) | Reduces systematic and common-cause risk, improves coverage | Cost, integration complexity, fusion of safety signals must remain simple |
| Safety supervisor watchdog on main compute | Detects autonomy stack failures | Must be truly independent; watchdog timing must be validated |

### 15. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating certified components as guaranteeing certified system | Overall PL/SIL not achieved | Calculate and validate the full chain (input, logic, output) |
| Adding identical redundancy to address systematic faults | Systematic fault remains common to both channels | Use diversity, rigorous process, and independent verification |
| Safety function depending on non-safety software | Software fault defeats safety | Independent safety domain and hardware-enforced reaction |
| Ignoring common cause failure | Overstated integrity | Apply CCF measures and beta-factor modeling |
| Overlooking diagnostic test intervals | Undetected faults accumulate | Schedule and enforce periodic tests consistent with assumptions |
| Bypassing safety functions to reduce nuisance trips | Removal of protection | Root-cause analysis, tuning, and layout changes; controlled, risk-assessed bypass only where standards allow |
| Inadequate power-loss and brownout behavior | Brakes/logic not effective during power dips | Analyze and test all power fault scenarios |
| Ignoring stored and regenerative energy | Continued motion or damaged electronics | Define energy dissipation and brake sizing |
| Configuration drift after validation | Unvalidated changes | Checksums, access control, change management |
| Relying on ML perception as the sole safety detector | Unbounded failure modes and insufficient assurance | Keep certified conventional sensing as the safety layer; use ML for performance |
| Neglecting cybersecurity | Safety defeated by intrusion | Integrate IEC 62443 measures and secure configuration workflows |

### 16. Design Checklist

1. Conduct risk assessment (ISO 12100); derive safety functions and required $PL_r$/SIL for each.
2. Determine applicable standards for machine type, market, and application domain.
3. Partition the system into safety and non-safety domains; define interfaces and freedom from interference.
4. Select architecture per function (category, $MooN$, HFT) and choose certified components with documented $PFH_D$, $MTTF_d$, DC, SFF, and systematic capability.
5. Define safe states, fault reactions, degraded modes, and reset/restart behavior.
6. Design power, communication, and diagnostics (test pulses, watchdogs, plausibility checks, brake tests).
7. Calculate $T_{resp}$, stopping distance, and integrate with protective fields and speed limits.
8. Calculate $PFH_D$ of the complete chain; verify category, DC, CCF, and architectural constraints.
9. Develop safety software per applicable lifecycle rules; apply static analysis, coverage, and independent review.
10. Perform FMEA/FMEDA and fault-injection testing; validate against the specification.
11. Address cybersecurity of safety-relevant assets.
12. Compile the safety case, configuration baseline, and maintenance/proof-test plan; establish change control.

**Conclusion**

Functional safety architectures give AMRs their engineering basis for demonstrably bounded risk: hazards are converted into defined safety functions with required integrity, implemented through certified sensing, redundant and diagnosed logic, and fail-safe reaction elements that operate independently of the autonomy stack. Integrity is not a property of any single component but of the complete chain, its structure (categories, hardware fault tolerance, diversity), its diagnostics, its response time, its software process, and its lifecycle discipline, all of which must be evidenced in a safety case and maintained under change control. Emerging capabilities such as ML perception and cloud-connected fleets are best incorporated by keeping a simple, certifiable safety layer beneath them and using complementary approaches such as SOTIF analysis and cybersecurity engineering. Achievable ratings, required activities, and regulatory expectations vary by standard edition, product, and jurisdiction, so consult current standards, manufacturer safety manuals, and a qualified functional-safety assessor for any specific implementation.

**Next Steps**

- Work through a complete ISO 13849-1 calculation (SISTEMA-style) for a scanner, safety controller, drive STO, and brake chain
- Perform a FMEDA on a representative dual-channel input stage to derive $\lambda_{DD}$, $\lambda_{DU}$, and SFF
- Draft a safety requirements specification and traceability matrix for a small set of AMR safety functions
- Design a freedom-from-interference argument for a mixed-criticality compute platform
- Build a GSN safety case skeleton for a personnel-protection function
- Study SOTIF (ISO 21448) triggering-condition analysis for perception-related hazards
- Define a proof-test and brake-test schedule consistent with $PFH_D$ assumptions
- Review IEC 62443 zones-and-conduits modeling for a fleet with safe wireless links

**Related Topics**

- Safety-rated scanners and standards
- Emergency stop systems
- Safe drive functions (STO, SS1, SS2, SLS, SBC)
- Safety controllers and safe fieldbus protocols
- Hazard analysis techniques (HAZOP, FMEA, FTA, STPA)
- Safety of the intended functionality (SOTIF) and machine learning assurance
- Speed and separation monitoring and human-aware safety envelopes
- Cybersecurity for industrial robots and safety systems
- Fleet-level safety and traffic management
- Mobile manipulator safety architecture