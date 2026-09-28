## IEC 61508 and Domain-Specific Derivative Standards


### Conceptual Overview

IEC 61508, titled *Functional Safety of Electrical/Electronic/Programmable Electronic Safety-related Systems*, is the foundational, sector-generic international standard from which nearly all domain-specific functional safety standards used in robotics and automation are derived, adapted, or explicitly harmonized. Rather than serving as a standard directly applied to most end products, IEC 61508 functions more as a common technical grammar — its core concepts (Safety Integrity Levels, the safety lifecycle, systematic versus random hardware failure treatment) reappear, renamed and reweighted, across the sector-specific standards that engineers in a given industry actually work against day to day.

**Key Points**

- IEC 61508 is a **generic** standard, meaning it is written to apply across electrical, electronic, and programmable electronic systems in any application domain, and explicitly anticipates that industry sectors will develop their own derivative standards tailored to domain-specific risk profiles and terminology rather than applying the generic standard directly.
- Understanding IEC 61508's core structure is valuable even for engineers who will only ever work against a derivative standard (ISO 26262, ISO 13849, IEC 62061), because the derivative standards' requirements are frequently best understood as domain-specific instantiations of an IEC 61508 concept, and gaps or ambiguities in a derivative standard are sometimes resolved by referring back to the parent standard's more general treatment.

### IEC 61508's Structural Organization

The standard is published in seven parts, of which the first four contain normative (mandatory) requirements and the remaining three are informative:

| Part | Content |
| --- | --- |
| Part 1 | General requirements — the overall safety lifecycle framework |
| Part 2 | Requirements for E/E/PE safety-related systems (hardware) |
| Part 3 | Software requirements |
| Part 4 | Definitions and abbreviations |
| Part 5 | Examples of methods for determining Safety Integrity Levels (informative) |
| Part 6 | Guidelines for applying Parts 2 and 3 (informative) |
| Part 7 | Overview of techniques and measures (informative) |

**Key Points**

- The Part 2 (hardware) / Part 3 (software) split reflects the standard's core distinction between random hardware failures (quantifiable via component failure rate data) and systematic failures (addressed through process rigor rather than statistics) — a distinction that propagates into every derivative standard's own structure.

### Safety Integrity Levels (SIL) Under IEC 61508

IEC 61508 defines four Safety Integrity Levels (SIL 1 through SIL 4, with SIL 4 being the most stringent), quantified via two separate probabilistic targets depending on how frequently the safety function is called upon:

- **Low-demand mode**: Probability of Failure on Demand (PFD) — appropriate for safety functions invoked infrequently (e.g., an emergency shutdown system that activates rarely).
- **High-demand or continuous mode**: Probability of Failure per Hour (PFH) — appropriate for safety functions that are continuously active or invoked frequently, more typical of many robotics safety functions (e.g., a continuously-monitored safety-rated speed limit).

```mermaid
flowchart TD
    A[Safety function] --> B{Demand mode?}
    B -->|Low demand,<br/>infrequent activation| C[Target: PFD<br/>Probability of Failure on Demand]
    B -->|High demand / continuous| D[Target: PFH<br/>Probability of Failure per Hour]
    C --> E[SIL 1-4 threshold table,<br/>low-demand version]
    D --> F[SIL 1-4 threshold table,<br/>high-demand version]
```

**Key Points**

- SIL determination for random hardware failure targets is quantitative (component failure rates, redundancy architecture, diagnostic coverage combine into a calculable PFD/PFH), while the SIL's implications for *systematic* failure avoidance (software process rigor, development discipline) are qualitative, process-based requirements rather than something calculated from a formula — both dimensions must be satisfied to legitimately claim a given SIL.

### Hardware Fault Tolerance and Safe Failure Fraction

Part 2 introduces **Hardware Fault Tolerance (HFT)** — the number of faults a subsystem can sustain while still performing its safety function — and **Safe Failure Fraction (SFF)**, the proportion of a component's total failure modes that are either safe outright or detected by a diagnostic mechanism (as opposed to dangerous and undetected).

**Key Points**

- Achievable SIL is constrained jointly by SFF and HFT via standardized tables in Part 2 — a subsystem with low SFF cannot claim a high SIL regardless of how good its software is, without adding hardware redundancy (increasing HFT) to compensate, meaning hardware architecture decisions (redundant sensors, voting logic, diagnostic circuitry) are frequently the limiting factor for achievable SIL rather than software quality.
- This is a common failure point in robotics safety architecture reviews: teams sometimes assume a well-tested, low-defect-rate software implementation alone can justify a high SIL claim, when in fact the underlying hardware's SFF/HFT profile independently caps the achievable level regardless of software quality.

### Domain-Specific Derivative Standards

```mermaid
flowchart TD
    A[IEC 61508<br/>Generic E/E/PE Functional Safety] --> B[ISO 26262<br/>Road Vehicles]
    A --> C[IEC 62061<br/>Machinery - Safety-Related<br/>Electrical Control Systems]
    A --> D[ISO 13849<br/>Machinery - Safety-Related<br/>Parts of Control Systems]
    A --> E[IEC 61511<br/>Process Industry<br/>Safety Instrumented Systems]
    A --> F[IEC 62304<br/>Medical Device Software]
    A --> G[EN 50128 / EN 50129<br/>Railway Signalling]
    B --> H[ASIL A-D<br/>Automotive Safety Integrity Level]
    C --> I[SIL 1-3<br/>directly IEC 61508-aligned]
    D --> J[PLa-PLe<br/>Performance Level]
```

**ISO 26262** adapts the IEC 61508 framework specifically for road vehicle electrical/electronic systems, replacing SIL with **ASIL (Automotive Safety Integrity Level, A through D)**, determined through the Severity/Exposure/Controllability HARA process rather than IEC 61508's more purely probabilistic SIL determination approach, reflecting the automotive domain's emphasis on human driver interaction and controllability as a risk-reducing factor.

**ISO 13849** (*Safety of machinery — Safety-related parts of control systems*) and **IEC 62061** (*Safety of machinery — Functional safety of safety-related control systems*) both address machinery safety and substantially overlap in scope, historically causing confusion about which to apply:

- ISO 13849 uses **Performance Level (PLa through PLe)** and is more commonly applied to simpler control architectures, including a strong emphasis on component-category-based architectural patterns (Category B, 1, 2, 3, 4) for structural redundancy.
- IEC 62061 uses **SIL** directly (aligned with IEC 61508's own SIL scale) and is generally considered more suited to complex, programmable machinery control systems.

[Inference] In practice, many machinery safety projects reference both standards' correspondence tables (which map roughly between PL and SIL) rather than treating them as fully separable choices, since a given architecture is often evaluated against whichever standard a specific customer, market, or certification body expects, and the two frameworks are designed to be broadly reconcilable for this reason.

**IEC 61511** adapts the framework for the process industry (chemical plants, oil and gas), centered on **Safety Instrumented Systems (SIS)** — relevant to automation contexts involving industrial process control rather than mobile robotics specifically, but sharing the same SIL-based core logic.

### Robotics-Specific Standards Building on This Foundation

Robotics standards do not derive directly from IEC 61508 in the same layered way as ISO 26262 or IEC 62061, but are informed by and expected to be consistent with the same underlying functional safety principles:

- **ISO 10218** (Parts 1 and 2) addresses industrial robot and robot system safety requirements broadly.
- **ISO/TS 15066** specifically addresses collaborative robot operation, defining biomechanical force/pressure limits for human-robot contact scenarios and the safety-rated monitored stop, speed and separation monitoring, and power/force limiting operating modes.
- **ISO 3691-4** addresses driverless industrial trucks (a category including many autonomous mobile robots used in warehouse/logistics automation), and **ISO 13482** addresses personal care robots.

**Key Points**

- A robotics project frequently must satisfy a robotics-specific standard (governing the robot's mechanical/operational safety requirements) *and* a machinery or IEC 61508-derivative standard (governing the electrical/electronic/software control system's integrity level) simultaneously, since these standards address overlapping but distinct aspects of the same physical system — a common source of certification complexity for novel robotic products that don't map cleanly onto a single pre-existing standard's assumed architecture.

### Software Requirements Consistency Across the Standard Family

**Key Points**

- Despite differing terminology (SIL vs. ASIL vs. PL) and differing risk-assessment methodologies for arriving at the required level, the *software process requirements* associated with a given rigor tier are broadly consistent in spirit across the IEC 61508 family — structural coverage requirements, coding standard enforcement, requirements traceability, and verification independence all scale similarly with assigned rigor level regardless of which specific derivative standard is in force, because they all inherit essentially the same conceptual treatment of software as inherently free of a calculable "failure rate" and thus reliant on process assurance.
- This consistency is why static analysis tooling, MISRA-style coding standard enforcement, and structural test coverage practices developed against one domain's standard (e.g., automotive ISO 26262) are frequently directly applicable, with only terminology translation, to a robotics project governed by a different derivative standard.

### Common Pitfalls

- **Applying IEC 61508 directly when a derivative standard exists and is expected**: certification bodies and customers in a given sector typically expect compliance to be demonstrated against the sector-specific derivative standard, not the generic parent — presenting an IEC 61508-only safety case in a context where ISO 13849 or IEC 62061 is the sector norm is likely to be rejected regardless of the underlying technical rigor.
- **Confusing SIL, ASIL, and PL as directly numerically equivalent**: while correspondence tables exist mapping roughly between these scales, they are not simple renamings of an identical concept — the underlying risk assessment methodologies differ (ASIL's controllability factor has no direct SIL equivalent, for instance), so naive treatment of "SIL 2 equals ASIL B equals PLc" without consulting the actual correspondence guidance can misrepresent the actual assurance being claimed.
- **Assuming software quality alone can compensate for hardware architecture limitations**: as covered under SFF/HFT above, a hardware architecture's structural limitations cap achievable SIL independent of software rigor — this remains a recurring point of confusion for teams whose primary engineering strength is software.
- **Treating robotics-specific and control-system standards as substitutes for one another**: satisfying ISO/TS 15066's biomechanical limits does not, by itself, satisfy IEC 62061's or ISO 13849's requirements for the electrical control system's integrity — both are typically required together, addressing different hazard sources within the same product.
- **Underestimating the effort required to trace a project's obligations across multiple overlapping standards**: novel automation products (particularly autonomous mobile robots that combine machinery, vehicle-like, and potentially domain-specific characteristics) can trigger obligations under several standards simultaneously, and identifying the full applicable set early is a non-trivial scoping exercise that is easy to underestimate at project outset.

**Related Topics**

- ASIL decomposition techniques in ISO 26262 for allocating integrity requirements across redundant elements
- Category-based architecture (B, 1, 2, 3, 4) under ISO 13849 and their required diagrams and calculations
- ISO/TS 15066 power and force limiting thresholds for collaborative robot applications
- Safety Instrumented System (SIS) design under IEC 61511 for process automation contexts
- Cross-standard correspondence tables and their appropriate (and inappropriate) uses in multi-standard certification projects