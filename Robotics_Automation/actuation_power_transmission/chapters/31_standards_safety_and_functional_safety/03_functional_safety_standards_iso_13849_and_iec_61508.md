## Functional Safety Standards: ISO 13849 and IEC 61508


### Overview

Functional safety standards define the systematic engineering methodology and quantitative reliability criteria used to design, verify, and validate safety-related control systems — the electrical, electronic, hydraulic, pneumatic, or mechanical control functions specifically responsible for reducing risk, as introduced under machine safety fundamentals. ISO 13849 and IEC 61508 are the two most foundational standards in this space for machinery and general industrial systems respectively, and understanding their relationship, rating scales, and applicability is essential for specifying safety-rated motion control in actuation systems.

### ISO 13849: Safety of Machinery — Safety-Related Parts of Control Systems

**Key Points**

- ISO 13849 is a functional safety standard for machine construction based on the more general functional safety standard IEC 61508, describing safety requirements and design/integration guidelines for safety-related parts of control systems (SRP/CS), and takes a holistic approach spanning design, validation, and documentation across all development and integration phases.
- ISO 13849 applies to safety-related parts of control systems of electrical, hydraulic, pneumatic, and mechanical machines — making it technology-neutral and broadly applicable across the actuation technologies covered throughout this curriculum (motor/drive-based electrical control, as well as hydraulic and pneumatic actuation).
- ISO 13849 consists of two parts: **ISO 13849-1**, covering general design principles for safety-related control systems (current edition ISO 13849-1:2023, a completely revised edition superseding the 2015 version), and **ISO 13849-2**, specifying validation requirements for SRP/CS (current edition from 2012, itself under revision with a new version expected).
- The current edition, EN ISO 13849-1:2023, was published in the Official Journal of the European Union in May 2024, with the previous EN ISO 13849-1:2015 scheduled for withdrawal after a transition period ending 15 May 2027 — meaning both editions may be encountered in practice during this transition window. [Unverified] Given the ongoing transition, the precise regulatory transition deadlines and any further extensions should be verified directly against current ISO/CEN publication status rather than assumed fixed, since such transition periods are occasionally adjusted.

#### Performance Level (PL)

ISO 13849-1 rates the reliability of a safety function using a **Performance Level (PL)**, a discrete band from PLa (lowest) to PLe (highest), each corresponding to a range of average probability of dangerous failure per hour (PFHd):

| Performance Level | Approximate PFHd Range (per hour) |
| --- | --- |
| PLa | ≥ 10⁻⁵ to < 10⁻⁴ |
| PLb | ≥ 3×10⁻⁶ to < 10⁻⁵ |
| PLc | ≥ 10⁻⁶ to < 3×10⁻⁶ |
| PLd | ≥ 10⁻⁷ to < 10⁻⁶ |
| PLe | ≥ 10⁻⁸ to < 10⁻⁷ |

**Key Points**

- The Performance Level actually achieved by a given safety function is determined by four factors acting together: the architectural category of the controller (Category B, 1, 2, 3, or 4, describing structural fault-tolerance characteristics), the Mean Time To Dangerous Failure (MTTFD) of components in the functional channel(s), the average diagnostic coverage (DCavg) implemented in the system, and the measures taken against Common Cause Failures (CCF) — a single-factor improvement (e.g., higher-MTTFD components alone) cannot substitute for architectural category or diagnostic coverage if either is inadequate.
- Categories B, 1, and 2 are single-channel architectures and therefore offer no fault tolerance — a single fault in these architectures can lead directly to loss of the safety function — while Categories 3 and 4 are redundant (dual-channel) architectures capable of tolerating a single fault without loss of the safety function, with Category 4 additionally requiring that accumulated faults be detected.
- The **required Performance Level (PLr)** for a specific safety function is determined during risk assessment (per machine safety fundamentals) based on injury severity, frequency/duration of exposure to the hazard, and possibility of avoiding the hazard — the achieved PL of the implemented safety-related control system must then meet or exceed this required PLr.

```mermaid
graph TD
    RiskAssess["Risk Assessment (severity, exposure, avoidance)"] --> PLr["Determine Required PL (PLr)"]
    PLr --> Design["Design SRP/CS: Category + MTTFD + DCavg + CCF measures"]
    Design --> Achieved["Calculate Achieved PL"]
    Achieved -->|PL >= PLr| Accept["Safety function accepted"]
    Achieved -->|PL < PLr| Design
```

- The 2023 revision of ISO 13849-1 introduced a range of guidelines refining Performance Level determination and gave greater emphasis to software's role in safety-related control systems, reflecting the increasing prevalence of software-based safety functions in modern motion control systems (relevant to safety-rated drive functions in servo controllers, as referenced under control loop stability and tuning).

### IEC 61508: Functional Safety of Electrical/Electronic/Programmable Electronic Safety-Related Systems

**Key Points**

- IEC 61508 is the more general, foundational functional safety standard that ISO 13849 is based upon, addressing electrical, electronic, and programmable electronic (E/E/PE) safety-related systems across industries generally, rather than being specific to machinery.
- IEC 61508 rates safety functions using **Safety Integrity Level (SIL)**, a discrete scale from SIL 1 (lowest) to SIL 4 (highest, though SIL 4 is not used for machinery applications specifically), each corresponding to a target probability of failure on demand or per hour depending on whether the safety function operates in low-demand or high/continuous-demand mode.
- IEC 61508 explicitly covers both **low-demand** and **high-demand/continuous-mode** operation, whereas ISO 13849-1 (and its electrical-systems-focused counterpart IEC 62061, discussed below) are scoped to high-demand/continuous-mode operation only — for genuinely low-demand safety applications, IEC 61508 itself remains the applicable reference standard rather than ISO 13849 or IEC 62061.

### ISO 13849 vs. IEC 62061 vs. IEC 61508: Relationship and Scope

| Aspect | ISO 13849-1:2023 | IEC 62061:2021 | IEC 61508 (series) |
| --- | --- | --- | --- |
| Scope | Safety-related parts of control systems (SRP/CS), any technology | Safety-related control systems (SCS), any technology (broadened from electrical-only in the 2021 edition) | General E/E/PE safety-related systems across industries, any demand mode |
| Rating scale | Performance Level (PL a–e) | Safety Integrity Level (SIL 1–3 for machinery; SIL 4 not used for machinery) | Safety Integrity Level (SIL 1–4) |
| Operating mode covered | High-demand/continuous mode only | High-demand/continuous mode only | Both low-demand and high-demand/continuous mode |
| Relationship | Companion: ISO 13849-2 (validation) | Based on IEC 61508 | Foundational/general standard underlying both machinery-specific standards |

**Key Points**

- ISO 13849-1 and IEC 62061 serve substantially overlapping purposes for machinery safety-related control systems and, since IEC 62061's 2021 edition broadened its scope beyond electrical-only systems, the choice between the two standards for a given machinery application is less about strict technology-based scope separation than it once was and more a matter of which rating methodology (PL-based architectural categories vs. SIL-based subsystem approach) best fits the organization's existing design and certification practice. [Unverified] The precise current guidance on when to prefer one standard over the other for a specific machinery application should be confirmed against current standards guidance, since this is an area of standards where scope and applicability have evolved over successive revisions.
- A rough correspondence exists between PL and SIL ratings based on their respective PFHd/PFH ranges (e.g., PLd corresponds approximately to SIL 2, PLe to SIL 3), but this correspondence is approximate and intended primarily to aid cross-referencing between the two rating systems, not to imply the two methodologies are interchangeable in their underlying architectural and verification requirements.
- Both ISO 13849 and IEC 62061 are explicitly described as being "based on" or derived from IEC 61508's foundational functional safety concepts, situating IEC 61508 as the underlying general standard from which the machinery-specific standards inherit their core safety-lifecycle philosophy (hazard/risk analysis, safety requirement specification, verification, validation) even though the machinery-specific standards provide more directly applicable methodologies for machine control system designers.

### Application to Actuation and Motion Control Systems

**Key Points**

- Safety-rated motion control functions — such as Safe Torque Off (STO), Safely Limited Speed (SLS), or Safe Stop functions referenced under machine safety fundamentals — are implemented as safety functions within a servo drive or motion controller and are rated to a specific Performance Level or SIL according to these standards, meaning the drive electronics and control architecture discussed under control loop stability and tuning and actuator-transmission co-design must, for safety-critical applications, be designed and documented to meet a specific target PL/SIL rather than treated purely as a performance/efficiency optimization problem.
- The architectural category requirements (single-channel vs. redundant dual-channel) directly interact with the redundancy architecture discussions introduced under precision transmission in robotics and aerospace for flight-critical actuators — achieving a higher Performance Level or SIL for a safety function generally requires the same kind of redundant, fault-tolerant architecture (dual sensors, dual control channels, cross-monitoring) discussed there, extending that redundancy philosophy from aerospace-specific flight control certification into the broader ISO 13849/IEC 61508 framework applicable to industrial and robotic machinery generally.
- Diagnostic coverage (DCavg) — one of the four factors determining achieved PL — is directly supported by the condition monitoring and diagnostic techniques discussed under vibration analysis and condition monitoring, motor current signature analysis, and encoder-based feedback, since these same sensing and fault-detection capabilities can, when specifically qualified and integrated into the safety function's diagnostic architecture, contribute toward meeting a required diagnostic coverage level — though only when this diagnostic capability is *specifically designed, verified, and documented* as part of the safety function per the standard's requirements, not merely present incidentally as a general condition-monitoring feature.

### Practical Guidance and Current Standards Verification

**Key Points**

- Both ISO 13849-1 and IEC 62061 are under active, relatively recent revision (ISO 13849-1:2023 and IEC 62061:2021 both represent significant updates from their predecessors), meaning any specific PL/SIL determination, architectural category requirement, or PFHd/PFH numeric threshold cited for an actual safety-critical design should be verified directly against the current edition of the applicable standard rather than assumed from general functional-safety familiarity, given both the standards' relative recency and the ongoing transition periods between editions.
- The current EN ISO 13849-1:2023/EN ISO 13849-1:2015 transition period, and the broader upcoming transition from the EU Machinery Directive 2006/42/EC to the Machinery Regulation (EU) 2023/1230, represent regulatory context specifically relevant to machinery placed on the European market — organizations designing actuation systems for other jurisdictions should verify the applicable regulatory framework and standards adoption status for their specific target market rather than assuming EU-specific transition timelines apply universally. [Unverified] Regulatory requirements and standards adoption vary by jurisdiction and should be confirmed against the applicable regional/national regulatory framework for the specific target market.

**Related Topics**

- Machine safety fundamentals (the risk assessment and hierarchy-of-controls framework that determines required PL/SIL)
- Safe Torque Off, Safely Limited Speed, and other safety-rated motion control functions in servo drives
- Redundancy architectures for safety-critical actuators (cross-reference to aerospace EMA redundancy under precision transmission in robotics and aerospace)
- Diagnostic coverage and condition monitoring techniques as inputs to safety function diagnostic architecture
- IEC 62061 as the electrical/programmable-systems-focused machinery functional safety standard complementary to ISO 13849