## Functional Safety Standards Relevant to Robotics


### Overview

Functional safety standards provide the codified, externally-auditable framework against which the safety case development discipline covered earlier in this curriculum is ultimately validated: rather than each organization inventing its own definition of "acceptably safe," these standards establish shared vocabulary, required processes, and quantitative risk-reduction targets that a competent certification body can independently assess. IEC 61508 is commonly treated as the foundational, industry-agnostic functional safety standard, titled "Functional Safety of Electrical/Electronic/Programmable Electronic Safety-related Systems," built around an engineering process called the safety life cycle intended to discover and eliminate design errors, combined with a probabilistic failure approach to account for the safety impact of device failures. The core conceptual commitment underlying this entire family of standards is that a safety-related system must work correctly or fail in a predictable, safe way — a principle that connects directly to the fault isolation and degraded-mode contract disciplines covered earlier in this chapter. [Wikipedia](https://en.wikipedia.org/wiki/IEC_61508)[Wikipedia](https://en.wikipedia.org/wiki/IEC_61508)

### The Standards Landscape and Their Relationships

```mermaid
flowchart TD
    A[IEC 61508 - Meta-Standard, All Industries] --> B[IEC 62061 - Machinery-Specific Electrical Safety]
    A --> C[IEC 61800-5-2 - Variable Speed Drives]
    D[ISO 13849 - Machinery Safety, Technology-Agnostic] --> E[Industrial Robots and Cobots]
    B --> E
    C --> E
    F[ISO 10218-1/-2 - Robot and Robot System Safety] --> E
    G[ISO/TS 15066 - Collaborative Operation Force/Pressure Limits] --> E
    H[ISO 3691-4 - Driverless Industrial Trucks / AMRs] --> E
```

ISO 10218 and IEC 61800-5-2 are commonly described as practical extensions of IEC 61508, translating its high-level safety principles into practical requirements for specific technologies — IEC 61508 provides a structured approach to ensuring safety-related systems operate reliably, covering the entire safety lifecycle from concept and design through operation and maintenance, while the derived standards apply that same risk-based approach to specific application domains. ISO 13849 occupies a distinct position in this landscape: unlike the other industrial sector standards, it is not derived from IEC 61508, and has a broader technology-agnostic remit covering non-electrically implemented safety functions such as mechanical, hydraulic, and pneumatic systems alongside electrical/electronic ones. [IEC 61508: The Standard for Functional Safety from Concept to Operation +2](https://promwad.com/news/iec-61508-standard)

### ISO 10218: The Core Robot Safety Standard

ISO 10218 covers industrial automation robots' and cobots' safety requirements, and is structured in two parts addressing different scopes of the robot system. ISO 10218-1/-2 has been revised as of 2025, and together with ISO/TS 15066, defines the collaborative operation modes: safety-rated monitored stop, hand-guiding, speed and separation monitoring (SSM), and power and force limiting (PFL). ISO/TS 15066 specifically defines body-region specific force and pressure limits for human-robot collisions, with safety measures required to either ensure collisions are avoided entirely or that collision force and pressure remain below these defined limits, and its Annex A provides a calculation model with body-region-specific parameters for estimating collision forces. [Functional safety requirements for industrial machinery | Industrial Automation +4](https://www.rs-online.com/designspark/functional-safety-requirements-for-industrial-machinery)

```mermaid
flowchart TD
    A[ISO/TS 15066 Collaborative Modes] --> B[Safety-Rated Monitored Stop]
    A --> C[Hand-Guiding]
    A --> D[Speed and Separation Monitoring - SSM]
    A --> E[Power and Force Limiting - PFL]
    D --> F[Requires Safety-Rated Vision/Depth Sensing for Proximity Modulation]
    E --> G[Biomechanical Force/Pressure Thresholds]
```

This is directly relevant to modular robotic systems with vision-based perception modules: SSM implementations use safety-rated vision and depth sensing to modulate robot speed based on human proximity and dynamic separation-distance computation — meaning a perception module contributing to an SSM safety function inherits a functional safety obligation that a purely task-performance-oriented perception module would not. [arxiv](https://arxiv.org/pdf/2608.02809)

### Performance Levels, Safety Integrity Levels, and Categories

The IEC 61508-derived standards and ISO 13849 express required risk reduction using related but distinct quantitative frameworks:

Within the IEC 61508-derived standards, four safety integrity levels define the degree of risk reduction required to reduce risks to an acceptable level; for the industrial domain, where risk context is usually limited to a single person such as a machinery operator, typically the first three SIL levels apply — SIL1, SIL2, and SIL3. ISO 13849 instead references safety performance levels (PL) A through E, with each level having a loose correlation to the corresponding SIL level. [RS Components](https://www.rs-online.com/designspark/functional-safety-requirements-for-industrial-machinery)[RS Components](https://www.rs-online.com/designspark/functional-safety-requirements-for-industrial-machinery)

ISO 13849-1 provides the performance-level framework built around several component metrics: Category (B, 1 through 4) describing the safety-function architecture and redundancy class; MTTF-D, the mean time to a dangerous channel failure; DC, diagnostic coverage, the fraction of dangerous failures detected; CCF, resistance to common-cause failures; and PFHD, the probability of a dangerous failure per hour — together yielding the discrete Performance Level from a (lowest) to e (highest). [arxiv](https://arxiv.org/pdf/2608.02809)

$$PL = f(\text{Category}, MTTF_D, DC, CCF, PFH_D)$$

The **DC (diagnostic coverage)** term in this framework is the formal, standards-referenced version of the built-in self-test coverage concept introduced earlier in this curriculum: a module's BIST design directly determines what diagnostic coverage value it can claim within a PL calculation, making BIST design decisions traceable forward into a concrete certification metric rather than a purely internal engineering choice.

### Complementary and Adjacent Standards

Several additional standards address specific aspects of robot safety that interact with, but are distinct from, the core functional safety frameworks above:

| Standard | Scope |
| --- | --- |
| ISO 13849-2 | Defines validation procedures for safety-related parts of control systems designed per ISO 13849-1 |
| EN 60204-1 | Defines stop categories (0, 1, 2) for machinery |
| EN ISO 13850 | Specifies the emergency-stop function, explicitly as a complementary measure rather than a primary risk reduction technique |
| ISO 13855 | Regulates the use of contactless safeguards such as laser scanners and light curtains for detecting human workers, relating protective-equipment placement to approach speed and stopping performance |
| ISO 13857 | Addresses safety distances to prevent hazard zone access by upper and lower limbs [Inference: this scope summary reflects the standard's general subject area; consult the standard directly for exact clause-level requirements] |
| ISO 3691-4 | Addresses driverless industrial trucks and autonomous mobile robots (AMRs) |
| IEC 61800-5-2 | Applies functional safety requirements specifically to motor drives and similar components, such as safety functions required of a robot's drive system |

The EN ISO 13850 entry is particularly relevant to the fault isolation architecture covered earlier in this chapter: treating emergency stop as *complementary rather than primary* risk reduction formally validates the earlier point that fault containment and degraded-mode contracts must do the primary safety work, with e-stop functioning as a backstop rather than the main mitigation strategy.

### Which Standard Applies: A Decision Structure

```mermaid
flowchart TD
    A[System Being Certified] --> B{Primarily Electrical/Electronic Safety Function?}
    B -- Yes --> C{Industrial Machinery Context?}
    C -- Yes --> D[IEC 62061 or ISO 13849 - Per ISO 10218-1 5.4.1, Either May Apply]
    C -- No, General Industry --> E[IEC 61508 Directly, or Sector-Specific Derivative]
    B -- No, Includes Mechanical/Hydraulic/Pneumatic --> F[ISO 13849 - Technology-Agnostic]
    A --> G{Robot Involves Human Collaboration?}
    G -- Yes --> H[ISO/TS 15066 Collaborative Operation Modes Required]
    A --> I{Driverless/Mobile Platform?}
    I -- Yes --> J[ISO 3691-4]
```

Paragraph 5.4.1 of the current version of ISO 10218-1 allows for IEC 62061, derived from IEC 61508, as an alternative to ISO 13849, which is itself based on the principles of IEC 61508 — meaning a given robot safety function may legitimately be certified against either framework depending on organizational preference and existing certification infrastructure, rather than there being a single mandatory path. [Inference: this flexibility reflects the specific 2011-era wording referenced in the source; a given project should verify the exact clause and cross-reference structure in the current published edition of ISO 10218-1 applicable to its jurisdiction, since standards undergo periodic revision.] [Automation World](https://www.automationworld.com/home/article/13298056/functional-safety-takes-center-stage-as-robotics-technologies-evolve)

### Certification and Ongoing Compliance

Functional safety certification is not a one-time product evaluation but an ongoing organizational relationship: functional safety certification programs for IEC 61508-derived standards are offered globally by several recognized certification bodies including Intertek, SGS, TÜV Rheinland, TÜV SÜD, and UL, and an important element of certification is on-going surveillance by the certification agency, with most such organizations including surveillance audits in their scheme to ensure the product, sub-system, or system continues being manufactured in accordance with what was originally certified. [Wikipedia](https://en.wikipedia.org/wiki/Functional_safety)

This ongoing-surveillance model is structurally significant for modular, continuously-updated robotic systems: a certification is not simply granted once against a frozen design, but must remain valid as the system evolves through the CI/CD and fleet deployment processes covered earlier in this curriculum — reinforcing why the "living safety case" concept from safety case development is not merely good practice but frequently a certification-body expectation.

### Applying These Standards to Modular Software-Defined Robots

A SIL or PL rating applies to an end-to-end safety function of the safety-related system, not merely to a single component or part of the system — this is the standards-based formalization of the compositional safety case architecture described earlier in this chapter: a safety function's rated integrity level is a property of the complete chain (sensor, logic, actuator) crossing multiple modules, which is precisely why interface safety contracts between modules matter for certification, not just for internal engineering discipline. A recent research direction specifically examines this tension for newer robot categories: the mature and widely-applied machinery safety framework — covering guards, light curtains, safety PLCs, and drive-based safe stopping — shares a structural assumption that the platform's safe state is fail-passive, reached by stopping or de-energizing, with well-characterized stopping dynamics, a premise that becomes harder to satisfy for more dynamically complex platforms (e.g., legged or highly dynamic robots) where a simple stop may not constitute a safe state. [Inference: this observation reflects an active area of standards development and research rather than settled, universally resolved practice.] [Wikipedia](https://en.wikipedia.org/wiki/Functional_safety)[arxiv](https://arxiv.org/pdf/2608.02809)

### Common Pitfalls

- **Treating IEC 61508 compliance as automatically sufficient for robot certification**: since IEC 61508 serves as a comprehensive functional safety standard while more specialized standards like ISO 10218 apply its risk-based approach to specific applications, robotics-specific requirements (collaborative operation limits, mobile-platform-specific hazards) are not fully captured by generic IEC 61508 compliance alone. [Promwad](https://promwad.com/news/iec-61508-standard)
- **Assuming a single certification path exists**: as the ISO 10218-1 5.4.1 flexibility illustrates, more than one standard pathway (ISO 13849 vs. IEC 62061) may be simultaneously valid, and assuming only one applies can lead to unnecessary rework or a missed simpler certification route.
- **Rating a component in isolation rather than the end-to-end safety function**: since a SIL or PL rating applies to an end-to-end safety function, not just a component, certifying an individual module's diagnostic coverage or architecture without considering the complete sensor-to-actuator chain it participates in misrepresents what has actually been demonstrated. [Wikipedia](https://en.wikipedia.org/wiki/Functional_safety)
- **Treating certification as a one-time event rather than an ongoing obligation**: given the standard practice of on-going surveillance audits, a modular system that continues receiving software/firmware updates after initial certification must maintain a process for demonstrating continued compliance, not merely treat the original certification as permanently valid. [Wikipedia](https://en.wikipedia.org/wiki/Functional_safety)

**Related Topics:**

- ISO 13849 Performance Level calculation and diagnostic coverage traceability to BIST design
- ISO/TS 15066 collaborative operation modes and speed/separation monitoring implementation
- Compositional certification strategies for modular, continuously-updated robotic systems
- Fail-passive safe-state assumptions and their limits for dynamically complex platforms
- Certification body surveillance processes and living safety case maintenance
- Sector-specific standard selection (ISO 13849 vs. IEC 62061) under ISO 10218-1