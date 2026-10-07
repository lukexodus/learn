## Safety Standards for Collaborative Robots


### Overview

Safety standards for collaborative robots govern how robots designed or configured to operate in close physical proximity to, or in direct contact with, human workers must be designed, risk-assessed, and deployed to prevent injury. The governing framework has recently undergone a significant consolidation: the 2025 revision of ISO 10218 integrates safety requirements for collaborative robot applications that were previously covered by the separate ISO/TS 15066 technical specification. This topic covers the current standards landscape, the four recognized collaborative operating methods, and the risk-assessment process that determines whether a given human-robot collaborative application is actually safe — since, as emphasized throughout current guidance, safety is a property of the specific application rather than of the robot hardware alone. [therobotreport](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)

### The Current Standards Landscape

**Key Points**

- ISO 10218 is the flagship international standard for industrial robot safety, recently revised for the first time since 2011 to address modern safety concerns spanning functional safety, cybersecurity, and collaborative robot guidelines. [manufacturing-today](https://manufacturing-today.com/news/industrial-robot-safety-gets-a-major-upgrade-with-iso-10218-changes/)

| Standard | Scope | Status |
| --- | --- | --- |
| ISO 10218-1 | Safety requirements for industrial robots (manufacturers) | 2025 revision, current |
| ISO 10218-2 | Safety requirements for industrial robot applications and robot cells (system integrators) | 2025 revision, current |
| ISO/TS 15066 | Formerly the separate collaborative-robot supplement to ISO 10218 | Content now incorporated into ISO 10218-2 rather than remaining a standalone document |
| ISO 13849 | Validates safety-rated functions and features | Referenced alongside ISO 10218 |
| ANSI/RIA R15.06 | U.S. national adoption of ISO 10218 | Update underway to align with the revised ISO 10218, following the prior adoption pattern |
| CSA Z434 | Canadian national adoption of ISO 10218 | Similarly being updated to align with the revised ISO 10218 |
| ISO 13482 | Personal care and service robot safety | Distinct scope from industrial/collaborative applications |

[Unverified] Regional standard revision timelines (specifically for ANSI/RIA R15.06 and CSA Z434) were described in available sources as in-progress rather than completed as of the most recent reporting located; readers should confirm current publication status directly against ANSI, RIA, or CSA sources before relying on a specific claimed alignment date.

### From "Cobot" to "Collaborative Application"

**Key Points**

- The revised standards have replaced the term "cobot" with "collaborative applications," reflecting that safety depends on how the robot is used rather than on the robot itself. [standardbots](https://standardbots.com/blog/collaborative-robot-safety-standards)
- Under this framing, a collaborative robot is not automatically safe: a sharp gripper, a heavy part, or a high operating speed can still cause injury even on a robot marketed as collaborative, since safety is a property of the whole application — the robot, end-effector, workpiece, speed, and layout together — rather than the robot hardware alone. [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)
- This directly parallels a recurring theme in end effector and gripper design and hardware/software co-design covered earlier in this curriculum: a component's safety or performance characteristics cannot be assessed in isolation from the full system context in which it is deployed.

### Cell-Level Risk Assessment

**Key Points**

- A collaborative cell is assessed as a single machine under ISO 10218-2, with the risk assessment process identifying hazards across the whole swept volume — including the tooling and the workpiece — estimating the resulting risk, and applying the appropriate collaborative method plus any additional measures needed to bring risk to an acceptable level. [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

```mermaid
flowchart TD
    A[Define Collaborative Application: Robot + End-Effector + Workpiece + Layout] --> B[Identify Hazards Across Full Swept Volume]
    B --> C[Estimate Risk for Each Identified Hazard]
    C --> D[Select Collaborative Method: HGC, SSM, PFL, or Safety-Rated Monitored Stop]
    D --> E{Risk Reduced to Acceptable Level?}
    E -->|No| F[Apply Additional Safeguards or Reconfigure Application]
    F --> C
    E -->|Yes| G[Validate Speed/Force Settings Against Biomechanical Limits]
    G --> H[Document Risk Assessment for This Specific Application]
    H --> I{Tooling, Part, or Layout Changes?}
    I -->|Yes| B
    I -->|No| J[Continue Operation Under Validated Assessment]
```

**Key Items to Confirm on a Collaborative Cell**

A documented risk assessment specific to the application (not merely the robot in isolation); the collaborative method chosen and the rationale for why it fits the specific interaction; end-effector and part hazards assessed, including edges, pinch points, and load energy; speed and force settings validated against biomechanical limits where power and force limiting is used; and re-assessment whenever the tooling, part, or layout changes. [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### The Four Collaborative Operating Methods

**Key Points**

- Both the current and prior standards recognize a set of distinct collaborative operating methods, each representing a different strategy for making human-robot proximity or contact safe: hand-guided control (HGC), speed and separation monitoring (SSM), power and force limiting (PFL), and safety-rated monitored stop. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)[evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

| Method | Mechanism |
| --- | --- |
| Safety-rated monitored stop | The robot stops when a person enters the collaborative workspace |
| Hand-guided control (HGC) | The operator moves the robot directly under safety-rated control |
| Speed and separation monitoring (SSM) | Dynamic monitoring of the distance between robot and human, with speed reduced or motion halted as separation decreases |
| Power and force limiting (PFL) | Sensors in the robot's joints detect resistance or unexpected impact, prompting an immediate stop or power reduction, keeping physical contact forces below harmful thresholds |

[Inference] These four methods are not mutually exclusive design choices at the standard level but rather a toolkit from which an integrator selects (and can combine) the method or methods appropriate to a specific task's interaction pattern — a task involving frequent, sustained physical contact (e.g., collaborative assembly) is more naturally suited to power and force limiting, while a task where the robot and human share a workspace but rarely make intentional contact is more naturally suited to speed and separation monitoring.

### Power and Force Limiting: Biomechanical Basis

**Key Points**

- The technical basis for power and force limiting thresholds derives from a research study on pain thresholds versus robot speed, pressure, and impact for specific body parts, conducted as part of the original ISO/TS 15066 development. [universal-robots](https://www.universal-robots.com/news-and-media/news-center/universal-robots-welcomes-the-new-technical-specification-on-collaborative-robot-design/)
- Speed and force settings under a PFL implementation must be validated against these biomechanical limits, since PFL's safety claim rests specifically on keeping contact forces below thresholds established for each relevant body region — meaning the appropriate force/speed limit is body-region-specific rather than a single uniform value applicable everywhere on the robot's reachable workspace. [evsint](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### Standard Content Beyond Collaborative Applications

**Key Points**

- The 2025 ISO 10218 revision extends beyond consolidating collaborative-application requirements, also adding clearer functional safety guidelines for compliance and risk management, safety guidance for manual load/unload procedures and end-effectors, new robot classifications with associated safety requirements and test methods, and cybersecurity requirements for industrial robot safety. [controleng](https://www.controleng.com/revised-industrial-robot-safety-standards-now-available/)
- The revision additionally responds to the EC Machinery Directive's requirement for control devices covering not only emergency stop but also normal stop, introducing a corresponding safety function for planned stopping (for example, at the end of a work shift) rather than only for emergency conditions. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)
- Further changes and additions span mechanical strength requirements, lifting operations, start interlock, restart interlock and reset behavior, cybersecurity, and risk assessment methodology generally. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

### Emerging Formal-Methods Approaches to Compliance

**Key Points**

- Beyond the standards themselves, current research explores formal control-theoretic techniques for provably embedding safety-standard compliance directly into a robot's motion controller, rather than relying solely on external monitoring/stopping mechanisms layered atop an otherwise unconstrained controller.
- One such approach investigated embedding ISO 10218 safety compliance directly into robot motion control using control barrier functions, a formal control-theoretic technique for constraining a system's trajectory to remain within a mathematically defined safe set — connecting to the broader whole-body control and constrained-optimization concepts (quadratic programming formulations with hard inequality constraints) introduced under whole-body motion generation, here applied specifically to human-proximity safety constraints. [arxiv](https://arxiv.org/pdf/2606.13203)
- [Speculation] The practical maturity and standards-recognized status of such formal-methods-based compliance approaches, relative to the more established sensor-based monitoring approaches (SSM via depth/vision sensing, PFL via joint torque sensing) that dominate current commercial collaborative robot deployments, remains an open and actively developing research question rather than settled industry practice.

### Practical Implications for System Design

- **Interdependence with end effector design:** As emphasized by the cell-level (not robot-level) risk assessment scope, end effector and gripper design decisions — sharp edges, pinch points, achievable grip force — directly and materially affect a collaborative application's safety classification, meaning safety considerations must be integrated into tooling design from the outset rather than addressed only at the robot-selection stage.
- **Sensing requirements for SSM and PFL:** Speed and separation monitoring requires reliable human-presence and distance sensing (commonly vision- or LIDAR-based), while power and force limiting requires joint-level force/torque sensing capable of detecting contact and unexpected impact — both directly connecting to the sensing and compute considerations discussed in hardware and software co-design and on-device deployment pipelines earlier in this curriculum, since these safety-critical sensing and response functions must meet real-time latency requirements within the robot's onboard compute and control architecture.
- **Ongoing re-assessment obligation:** Because risk assessment is tied to the specific application configuration, any change to tooling, workpiece, or layout formally requires re-assessment rather than an assumption that a previously validated configuration remains safe under modification — a practical operational discipline requirement distinct from, but complementary to, the technical safety mechanisms themselves.
- **Regional standard alignment lag:** Given the reported in-progress status of regional standard updates (ANSI/RIA R15.06, CSA Z434) relative to the 2025 ISO 10218 revision, organizations operating across multiple jurisdictions should verify which specific standard version and regional adoption status currently applies to their deployment location rather than assuming immediate, uniform global alignment.

### Related Topics

- End effector and gripper design (tooling hazards as a direct input to collaborative cell risk assessment)
- Whole-body motion generation (constrained optimization and control barrier function parallels for embedding safety constraints)
- Hardware and software co-design (real-time sensing/compute requirements for SSM and PFL implementation)
- On-device deployment pipelines (latency requirements for safety-critical sensor processing)
- Human-robot physical interaction and shared workspace design
- Functional safety and machinery directive compliance for industrial automation