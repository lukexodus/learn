## Safety Certification Standards in Robotics


### Overview

Safety certification standards in robotics provide the formal regulatory and technical framework that robot manufacturers, system integrators, and end users must satisfy to legally deploy and safely operate robotic systems, particularly in industrial and collaborative settings. This section surveys the primary international standards governing industrial and collaborative robot safety, functional safety of control systems, and how these relate to formal verification and control system safety more broadly.

### The Standards Landscape: An Overview

```mermaid
flowchart TD
    A[ISO 12100 - General Machinery Risk Assessment] --> B[ISO 10218-1/-2 - Industrial Robot Safety]
    B --> C[Functional Safety of Control Systems]
    C --> D[ISO 13849-1 - Performance Level PL]
    C --> E[IEC 62061 - Safety Integrity Level SIL]
    B --> F[Regional Adoption]
    F --> G[ANSI/RIA R15.06 - United States]
    F --> H[CSA Z434 - Canada]
```

**Key Points:**

- ISO 12100 provides the general risk assessment and risk reduction methodology underlying machinery safety standards broadly, forming the foundational framework that robot-specific standards build upon
- ISO 10218 is the flagship international standard specifically for industrial robot safety, while functional safety of the electrical/programmable control systems implementing safety functions is governed by a separate, related pair of standards (ISO 13849-1 and IEC 62061)

### ISO 10218: Industrial Robot Safety

ISO 10218 is structured in two parts:

- **ISO 10218-1**: Covers safety requirements for the robot manufacturer — the robot arm and controller itself, including safety-rated control functions such as monitored stop, speed and force limiting, and safety zone functions
- **ISO 10218-2**: Covers safety requirements for robot system integration — how the robot is installed, guarded, and integrated into a production system, including safeguarding selection and safe distance calculations

**Key Points:**

- ISO 10218-1:2025 and ISO 10218-2:2025 came into force on April 1, 2025, marking the first major update to the core robot-safety standard series since 2011 [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)
- This revision was developed with input from robotics and safety experts across more than 20 countries over approximately eight years [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)
- In North America, ANSI/RIA R15.06 adopts ISO 10218-1 and -2, while CSA Z434 serves the equivalent role in Canada [EVS TECH CO., LTD](https://www.evsrobot.com/cobot-safety-standards-iso-10218-vs-iso-ts-15066-buyers-guide.html)

### The Consolidation of ISO/TS 15066 Into ISO 10218 (2025 Revision)

Prior to 2025, collaborative robot ("cobot") safety was governed by a separate technical specification, ISO/TS 15066:2016, which supplemented (but did not replace) ISO 10218. This has changed significantly with the 2025 revision:

```mermaid
flowchart TD
    A["Pre-2025: ISO 10218-1/-2:2011"] --> B["Supplemented separately by ISO/TS 15066:2016"]
    B --> C["Collaborative robot force/pressure limits, collaboration modes defined in TS 15066"]
    D["2025 Revision: ISO 10218-1/-2:2025"] --> E["ISO/TS 15066 content consolidated directly into ISO 10218 series"]
    E --> F["No longer a standalone technical specification"]
```

**Key Points:**

- The 2025 revision folded the collaborative-application safety requirements that ISO/TS 15066:2016 previously specified separately, including power and force limiting, directly into ISO 10218-1:2025 and ISO 10218-2:2025 [EVS Robot](https://www.evsint.com/collaborative-robot-safety-standards-2026-iso-10218-2025-ts-15066/)
- Notably, the terms "collaborative robot" and "collaborative operation" are no longer used as such in the revised ISO 10218, reflecting this structural consolidation rather than a separate collaborative-specific category [A3 Association for Advancing Automation](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)
- ISO/TS 15066 had defined four collaboration modes describing how a human and robot may share a workspace, along with measured limits on contact force and pressure for different parts of the human body (in its Annex A) — this technical content is now part of the consolidated ISO 10218 series rather than a separate document [EVS TECH CO., LTD](https://www.evsrobot.com/cobot-safety-standards-iso-10218-vs-iso-ts-15066-buyers-guide.html)
- Practitioners referencing "ISO/TS 15066" in current documentation should be aware this technical specification's content has been absorbed into the main standard as of the 2025 revision; older ISO 10218:2011-based documentation and ISO/TS 15066:2016 remain historically relevant for understanding pre-2025 compliance approaches and are still referenced in existing literature

### Functional Safety of Control Systems: ISO 13849-1 and IEC 62061

While ISO 10218 addresses robot-specific safety requirements, the underlying electrical/electronic/programmable control systems that implement safety functions (e.g., emergency stops, speed monitoring, safety-rated zones) are governed by dedicated functional safety standards.

ISO 13849-1 addresses "safety-related parts of control systems" (SRP/CS) across any technology — electrical, hydraulic, pneumatic, or mechanical — while IEC 62061 addresses "safety-related control systems" (SCS), historically focused on electrical/programmable systems though its scope has broadened. [dadisick](https://www.dadisick.com/blog/ISO-13849-1-vs-IEC-62061-Choosing-the-Right-Functional-Safety-Standard-for-Your-Machine_b32133)

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Rating scale | Performance Level (PL), scale a through e | Safety Integrity Level (SIL), scale 1 through 3 for machinery (SIL 4 is not used in the machinery sector) |
| Technology scope | Any technology — electrical, hydraulic, pneumatic, mechanical | Any technology since the 2021 edition (previously electrical-only) |
| Basis | Independent methodology for SRP/CS | Derived from IEC 61508, adapted specifically for machinery |
| Demand mode | High demand/continuous mode only | High demand/continuous mode only |

**Key Points:**

- The two standards were deliberately aligned in their most recent editions, now sharing comparable architectures and harmonized software requirements, with cross-use of components designed to one standard explicitly permitted [dadisick](https://m.dadisick.com/blog/ISO-13849-1-vs-IEC-62061-Choosing-the-Right-Functional-Safety-Standard-for-Your-Machine_b32133)
- An informative correspondence exists between the two rating scales: PL b/c roughly corresponds to SIL claim limit 1, PL d to SIL claim limit 2, and PL e to SIL claim limit 3, while PL a has no SIL equivalent [dadisick](https://m.dadisick.com/blog/ISO-13849-1-vs-IEC-62061-Choosing-the-Right-Functional-Safety-Standard-for-Your-Machine_b32133)
- [Unverified] This PL-SIL correspondence is explicitly informative rather than a formal substitution rule between the two rating systems; a specific project's choice of which standard to follow and how to document compliance should be verified against the applicable Type-C (product-specific) standard or contractual/regulatory requirement.

```mermaid
flowchart TD
    A[Safety Function Required] --> B{Risk Assessment}
    B --> C[Determine Required PL or SIL]
    C --> D[Design Safety-Related Control System]
    D --> E[Select Architecture - Category B/1/2/3/4 for PL, or Subsystem Architecture for SIL]
    E --> F[Calculate Achieved PFHd - Probability of Dangerous Failure per Hour]
    F --> G{Achieved Level Meets Required Level?}
    G -->|Yes| H[Compliant Safety Function]
    G -->|No| I[Redesign - Improve Architecture/Diagnostics]
```

### The General Functional Safety Foundation: IEC 61508

**Key Points:**

- IEC 61508 provides requirements for preventing failures by avoiding the introduction of faults and controlling failures by ensuring safety even when faults are present, covering every phase of a product's lifecycle from initial concept to decommissioning [controldesign](https://www.controldesign.com/home/article/11369961/industrial-functional-safety-iec-61508-drives-functional-safety-of-machinery-control-design)
- IEC 61508 specifies four discrete Safety Integrity Levels (SIL 1 through SIL 4), with SIL 4 being the highest level of safety integrity and requiring the most stringent design/verification requirements [controldesign](https://www.controldesign.com/home/article/11369961/industrial-functional-safety-iec-61508-drives-functional-safety-of-machinery-control-design)
- IEC 61508 itself is a general, sector-independent standard and is not, by itself, a harmonized standard for demonstrating compliance with machinery-specific regulatory requirements — this is precisely the role that the machinery-sector-specific ISO 13849-1 and IEC 62061 fill, both being derived from or aligned with the IEC 61508 framework but tailored to machinery applications specifically [controldesign](https://www.controldesign.com/home/article/11369961/industrial-functional-safety-iec-61508-drives-functional-safety-of-machinery-control-design)

### Regional Regulatory Context

**Key Points:**

- In the European Union, CE marking ties compliance to European market access, historically under the Machinery Directive 2006/42/EC, with the Machinery Regulation 2023/1230 set to replace it [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)
- In North America, ANSI/RIA R15.06 adopts ISO 10218-1 and -2, with the historical RIA technical report TR R15.606 having corresponded to the collaborative-specific content that ISO/TS 15066 provided before its 2025 consolidation into ISO 10218 [EVS TECH CO., LTD](https://www.evsrobot.com/cobot-safety-standards-iso-10218-vs-iso-ts-15066-buyers-guide.html)
- [Unverified] Specific regional regulatory timelines, transition periods for adopting the 2025 ISO 10218 revision, and the precise interplay between national adoptions (e.g., ANSI/RIA R15.06's own revision timeline relative to the ISO update) are subject to ongoing regulatory processes; practitioners should verify current regional compliance requirements against official standards bodies for their specific jurisdiction and application.

### Relationship to Formal Verification and Control System Safety

**Key Points:**

- These certification standards are process- and requirements-based (specifying risk assessment methodology, required architectures, diagnostic coverage, and PFHd/failure-rate targets) rather than directly mandating the mathematical formal verification techniques discussed under formal verification of control systems, reachability analysis, or Control Barrier Functions for safety
- However, the underlying engineering practices that satisfy these formal verification techniques — establishing bounded, provable behavior for safety-critical functions — are highly complementary to and can support the risk assessment and validation documentation that certification standards require, particularly for systems incorporating advanced or learning-based control components which fall outside the traditional, well-established certification pathways
- [Inference] The formal integration of learning-based/AI control components into established robot safety certification frameworks is a developing area, since these certification standards were primarily developed around traditional, deterministic control architectures rather than the empirically-trained systems discussed under neural network control approaches and reinforcement learning for control; specific regulatory treatment of such systems should be verified against current, specific guidance for the relevant jurisdiction and application domain.

### Practical Certification Process Overview

```mermaid
flowchart TD
    A[Risk Assessment per ISO 12100] --> B[Identify Required Safety Functions]
    B --> C[Determine Required Performance Level / SIL]
    C --> D[Design Robot per ISO 10218-1 - Manufacturer]
    D --> E[Integrate System per ISO 10218-2 - Integrator]
    E --> F[Validate Safety Functions - Functional Safety Testing]
    F --> G[Documentation and Compliance Declaration]
    G --> H[CE Marking / Regional Certification]
```

**Key Points:**

- Certification is a shared responsibility across the robot manufacturer (primarily ISO 10218-1 compliance for the robot/controller itself) and the system integrator (primarily ISO 10218-2 compliance for the installed application, including task-specific risk assessment and safeguarding selection)
- Validation and testing of safety-rated functions (e.g., verifying that force/speed limiting functions actually perform within specified limits) is a required, documented step rather than a design-time assumption, reflecting the broader emphasis in safety certification on verified, not merely designed, safety performance

### Common Pitfalls

- **Relying on outdated standard references**: Given the significant 2025 consolidation of ISO/TS 15066 into ISO 10218, documentation or engineering practice referencing "ISO/TS 15066" as a standalone current document may reflect outdated understanding of the current standards structure
- **Confusing PL and SIL as directly interchangeable**: While an informative correspondence exists between Performance Levels and Safety Integrity Levels, treating them as a strict substitution rule rather than verifying compliance against the specific standard actually required by the applicable Type-C standard or regulatory requirement can create compliance gaps
- **Treating IEC 61508 alone as sufficient for machinery CE compliance**: Since IEC 61508 is not itself a harmonized machinery standard, relying on it alone without also satisfying the machinery-specific ISO 13849-1 or IEC 62061 requirements can leave a compliance gap for machinery-sector applications
- **Assuming certification standards address learning-based control system risks**: Traditional robot safety certification frameworks were developed around deterministic control architectures; deploying neural network or reinforcement-learning-based controllers in certified systems may require additional risk assessment and justification not fully anticipated by the standard's traditional structure

### Related Topics

- ISO 12100 general machinery risk assessment methodology
- Fault-tolerant control design and its relationship to safety-rated redundant architectures
- Control Barrier Functions and reachability analysis as complementary formal safety techniques
- Safety-aware learning-based control and certification challenges for AI-enabled robots
- Regional regulatory frameworks (EU Machinery Regulation, ANSI/RIA R15.06, CSA Z434)
- Functional safety lifecycle management per IEC 61508