## Safety-Rated Monitored Stop and Speed Limiting


### Position Within the Collaborative Safety Framework

Safety-rated monitored stop and speed limiting are two of the four collaborative operation modes introduced under collaborative robotics (cobots) — respectively the simplest and among the more architecturally demanding of those four modes. This item examines both in the depth their underlying control-system and functional-safety architecture warrants: what distinguishes a "safety-rated" function from an ordinary software-implemented stop or speed limit, the functional-safety standards framework (ISO 13849, IEC 62061) that governs how such functions are designed and certified, and the specific architectural requirements each mode imposes on sensing, control, and validation.

### What Makes a Function "Safety-Rated"

A conventional software stop command — a control loop simply setting commanded velocity to zero — is not, by itself, a safety-rated function. The distinguishing architectural requirement of a safety-rated function is that its probability of dangerous failure is bounded, quantified, and certified against a recognized functional-safety framework, rather than merely "working correctly under normal conditions." This distinction matters because a safety-rated stop must remain effective even in the presence of a single fault in the control system — a stuck sensor, a corrupted variable, a processor lockup — whereas an ordinary software stop command offers no such guarantee, since the same fault that caused a hazardous condition could equally well prevent the stop command from executing.

### The Governing Functional-Safety Standards

#### ISO 13849 and Performance Level (PL)

ISO 13849 provides safety requirements and guidance for the design of safety-related parts of control systems, using a Performance Level (PL) framework that measures the average probability of a dangerous failure per hour, ranging from PLa (lowest) to PLe (highest). ISO 13849-1:2023 remains the current fourth edition of Part 1, with a subtle but important detail: PL e is defined simply as PFH < 10⁻⁷ per hour, with earlier PLa through PLd bands progressively less stringent (PLa covering the highest permitted failure rate, below roughly 10⁻⁴ per hour).

The achieved Performance Level of a safety function is determined jointly by four factors: the architectural **Category** (B, 1, 2, 3, or 4 — describing the safety circuit's structure and redundancy), the **MTTFd** (mean time to dangerous failure of components in the functional channel), the average **diagnostic coverage (DC)** implemented in the system (the fraction of dangerous failures the system can actually detect), and measures against **common cause failure (CCF)** — the risk that a single event (power surge, temperature extreme) causes multiple redundant channels to fail simultaneously, defeating the redundancy's protective value. Category B, 1, and 2 architectures are single-channel and therefore offer no fault tolerance, while Categories 3 and 4 use redundant (dual-channel) structures — and as a practical design rule, from PLd onward Categories 3 or 4 are typically required (two-channel with diagnostics), with PLe effectively mandating Category 4 with high diagnostic coverage above 99%.

```mermaid
graph TD
    Inputs["Category (svg_diagram)"] --> PL["Performance Level - PLa to PLe (svg_diagram)"]
    Inputs2["MTTFd (svg_diagram)"] --> PL
    Inputs3["Diagnostic Coverage - DCavg (svg_diagram)"] --> PL
    Inputs4["Common Cause Failure measures (svg_diagram)"] --> PL
    PL --> PFHd["Probability of Dangerous Failure per Hour - PFHd (svg_diagram)"]
```

#### IEC 62061 and Safety Integrity Level (SIL)

IEC 62061 is the machinery-specific counterpart to the broader IEC 61508 functional-safety family, using a parallel Safety Integrity Level (SIL) framework rather than ISO 13849's Category/PL approach, bringing a more rigorous probabilistic methodology derived from the general electrical/electronic/programmable-safety tradition rather than ISO 13849's original structural, category-based lineage. The two frameworks were formally harmonized in 2010, meaning compliance with either is accepted as equivalent under the European Machinery Directive and its successor, and their safety levels can be directly mapped: PLe corresponds to SIL 3, PLd to SIL 2, and PLc to SIL 1. The choice between the two frameworks in practice depends primarily on the technology type involved, the complexity of the safety function, and the regulatory environment in which the machine will operate — ISO 13849-1 applies regardless of underlying technology (electrical, hydraulic, pneumatic, electronic), while IEC 62061 is scoped specifically to electrical, electronic, and programmable electronic control systems.

#### Determining the Required Performance Level

The required PL (denoted PLr) for a given safety function is not a fixed value but is derived from a risk assessment specific to that function and application, using a risk graph that weighs severity of possible injury, frequency and duration of exposure to the hazard, and the possibility of avoiding the hazard or limiting its extent — the same risk-assessment obligation discussed under collaborative robotics (cobots), here made concrete at the level of an individual safety function rather than the cell as a whole. Where a machine is covered by a Type-C standard (a standard specific to that machine category), that standard's PL or Category requirement takes precedence over general guidance, since Type-C standards encode domain-specific risk judgments already validated for that class of machine.

### Safety-Rated Monitored Stop: Architecture

Safety-rated monitored stop is architecturally the simplest of the collaborative modes: rather than physically removing power from the robot's actuators (a Category 0 stop per the stop-category framework defined in EN 60204-1, which specifies stop categories 0, 1, and 2), the robot's controller continuously and redundantly monitors that the robot remains stationary once commanded to stop, using safety-rated position/velocity feedback independent of the normal control loop's own position feedback, so that a fault in the primary control loop cannot mask an undetected, hazardous drift from the stopped position. This is distinct from simply commanding zero velocity: the monitoring function itself must meet the safety function's required PL/SIL, meaning the position feedback path, the comparison logic, and the resulting safe-state output all require the redundancy, diagnostic coverage, and common-cause-failure protection appropriate to that PL, not merely a single unverified sensor feeding an ordinary control loop.

```mermaid
graph TB
    Trigger["Human Detected in Collaborative Zone (svg_diagram)"] --> StopCmd["Stop Command Issued (svg_diagram)"]
    StopCmd --> Monitor["Safety-Rated Position Monitoring - independent, redundant feedback (svg_diagram)"]
    Monitor -->|Position within tolerance| Hold["Robot Held Stationary (svg_diagram)"]
    Monitor -->|Deviation detected| SafeState["Safe State Triggered - e.g. Category 0/1 stop (svg_diagram)"]
    Hold --> Resume["Resume on Zone Clear (svg_diagram)"]
```

EN ISO 13850 specifies the emergency-stop function as complementary rather than primary risk reduction — an important architectural point: the emergency stop (a manually-actuated, last-resort intervention) is not the same safety function as safety-rated monitored stop (an automatically-triggered, sensor-driven collaborative mode), and a well-architected system implements both as distinct, independently validated functions rather than conflating one for the other.

### Speed and Separation Monitoring: Architecture

Speed and Separation Monitoring (SSM), introduced under collaborative robotics (cobots), requires a materially more complex real-time architecture than monitored stop, since it must continuously compute a safe speed as a function of continuously changing measured separation distance, rather than making a single binary stop/resume decision. The safety function chain comprises: safety-rated sensing (vision-based protective devices, LiDAR, or radar systems meeting the electro-sensitive protective equipment requirements defined in the IEC 61496 series) providing continuously updated human position/presence data; a safety-rated computation stage translating measured separation into an allowable maximum speed, typically incorporating the combined stopping distance of both the robot (its own braking/deceleration capability) and a conservative estimate of human approach speed; and a safety-rated interface into the robot's motion controller enforcing that speed limit as a hard constraint on commanded motion, independent of whatever the nominal task-level control layer (behavior tree or state machine, per the state machines and behavior trees item) is otherwise commanding.

```mermaid
graph LR
    Sensing["Safety-Rated Sensing - vision/LiDAR/radar (svg_diagram)"] --> DistCalc["Separation Distance Calculation (svg_diagram)"]
    DistCalc --> SpeedCalc["Allowable Speed Calculation - robot + human stopping distance (svg_diagram)"]
    SpeedCalc --> Enforce["Safety-Rated Speed Limit Enforcement (svg_diagram)"]
    Enforce --> MotionCtrl["Robot Motion Controller (svg_diagram)"]
    TaskLayer["Task-Level Commanded Motion (svg_diagram)"] --> Enforce
```

This architecture connects directly to the nested control-loop structure discussed under motor drive electronics: SSM's speed-limiting function must be enforced at a control layer positioned to override or bound whatever velocity the higher-level task logic commands, analogous to how a current-limiting protection function is positioned closer to the hardware than the outer task-level control loop, precisely because the safety consequence of a missed deadline or an unenforced limit is severe and time-critical in a way that ordinary task-level control is not. Recent technical work in this space explores dynamic speed and separation monitoring concepts and approaches that embed the safety compliance constraint directly into the robot's real-time trajectory generation (for example, via control barrier functions), integrating the safety limit as a continuous constraint on the motion controller's own optimization rather than as a separate supervisory check layered on top of an otherwise-unconstrained planner.

### Validation and Documentation

#### Achieving and Verifying the Target PL/SIL

Achieving a target PL requires not just architectural design but quantitative verification: standard practice uses dedicated calculation tools (SISTEMA, a free tool from the German IFA, is the standard tool for ISO 13849-1 PFHd calculation from component MTTFd, diagnostic coverage, and common-cause-failure share; IEC-Calc or vendor-specific SIL calculators serve the equivalent role for IEC 62061) to confirm that the as-designed safety function's calculated failure probability falls below the PFHd threshold required for its target PL. ISO 13849-2 addresses validation by analysis and testing of specified safety functions, achieved Category, and achieved Performance Level, and this validation documentation is treated as mandatory, auditable engineering record — commonly versioned alongside the electrical design documentation itself, and required as part of demonstrating compliance for CE marking or equivalent regulatory conformity.

#### Programmable Safety Controller Software Validation

Where a safety function is implemented via a programmable safety controller rather than purely hardwired logic, an additional software validation obligation applies — code review, documented function-block testing, and test records — reflecting the recognition that software-implemented safety logic introduces its own distinct failure modes (a logic error, an unhandled edge case) beyond the hardware-component failure modes that MTTFd and diagnostic coverage calculations primarily address.

#### Ongoing Testing

Consistent with the periodic re-verification obligation discussed under collaborative robotics (cobots), safety-rated monitored stop and SSM functions require periodic functional testing after initial commissioning, with annual testing of emergency stops, interlocks, and safety-rated speed monitors standard practice even where the broader risk assessment permits a different interval for other elements of the safety system.

**Key Points**

- A "safety-rated" function is distinguished from an ordinary control function by having a quantified, certified probability of dangerous failure (PL or SIL), maintained even under a single fault, rather than merely functioning correctly under normal conditions.
- ISO 13849's Performance Level (PLa–PLe) and IEC 62061's Safety Integrity Level (SIL 1–3) are harmonized, mappable frameworks (PLe↔SIL3, PLd↔SIL2, PLc↔SIL1), with the choice between them driven by underlying technology and application complexity rather than one being categorically superior.
- Achieved PL depends jointly on architectural Category (redundancy structure), MTTFd, diagnostic coverage, and common-cause-failure protection — from PLd upward, redundant (Category 3/4) architectures are effectively required.
- Safety-rated monitored stop requires independent, redundant position monitoring distinct from the normal control loop's feedback, and is architecturally distinct from (and complementary to) the manually-actuated emergency stop function.
- Speed and Separation Monitoring requires a continuous, safety-rated sensing-to-speed-limit control chain, positioned to override task-level commanded motion similarly to how inner control loops bound outer-loop commands elsewhere in real-time robotic architecture.
- Achieving a target PL/SIL requires quantitative verification (via tools such as SISTEMA or IEC-Calc) against the calculated PFHd, with this validation documentation treated as mandatory, auditable engineering record.
- Both modes require periodic re-testing after initial commissioning, with annual testing of safety-rated stops and speed monitors standard practice.

**Related Topics**

- ISO 13849 Category architectures (B, 1–4) and their block-diagram redundancy structures in depth
- IEC 61496 electro-sensitive protective equipment (vision-based and other safety sensing) requirements
- SISTEMA-based PFHd calculation methodology and worked examples
- Power and Force Limiting biomechanical contact-force validation testing (RIA TR R15.806 methodology)
- EN 60204-1 stop categories (0, 1, 2) and their relationship to safety-rated stop functions
- Control barrier functions and real-time constraint embedding for safety-compliant motion planning