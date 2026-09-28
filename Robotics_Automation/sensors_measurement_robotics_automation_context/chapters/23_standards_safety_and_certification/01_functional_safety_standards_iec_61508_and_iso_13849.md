## Functional Safety Standards: IEC 61508 and ISO 13849


### Overview

Functional safety is the discipline of ensuring that safety-related electrical, electronic, and programmable electronic (E/E/PE) systems perform their required safety functions correctly, including under fault conditions. IEC 61508 and ISO 13849 are the two most widely referenced functional safety standards applicable to sensor-driven robotic and automation systems, each defining structured frameworks for specifying, designing, verifying, and certifying safety-related control systems — including the sensors, logic solvers, and actuators that comprise them. Where earlier items in this curriculum addressed fault detection, redundancy, and graceful degradation as engineering techniques, this item addresses the formal standards frameworks that define how much fault tolerance and diagnostic rigor is actually required for a given application's risk level.

### IEC 61508: Functional Safety of E/E/PE Systems

IEC 61508 is the foundational, sector-generic international standard for functional safety of electrical, electronic, and programmable electronic safety-related systems, published by the International Electrotechnical Commission. Many sector-specific standards (including, in derived form, ISO 13849 for machinery and IEC 62061 for machinery safety-related control systems) draw on or align with concepts first formalized in IEC 61508.

#### Safety Integrity Levels (SIL)

IEC 61508 defines four discrete Safety Integrity Levels (SIL 1 through SIL 4), each corresponding to a required order-of-magnitude reduction in the probability of dangerous failure, with SIL 4 representing the highest rigor and SIL 1 the lowest among the four defined levels.

| SIL | Probability of Failure on Demand (Low-Demand Mode, per demand) | Typical Application Context |
| --- | --- | --- |
| SIL 1 | $10^{-2}$ to $10^{-1}$ | Lower-risk industrial safety functions |
| SIL 2 | $10^{-3}$ to $10^{-2}$ | Common industrial machinery safety functions |
| SIL 3 | $10^{-4}$ to $10^{-3}$ | High-risk process industry, higher-consequence robotics applications |
| SIL 4 | $10^{-5}$ to $10^{-4}$ | Very high-risk applications (rare outside specific process/rail/nuclear contexts) |

[Unverified] SIL 4 is rarely targeted in general robotics and automation contexts and is more commonly associated with rail signaling, nuclear, and certain process-industry applications; the exact probability ranges and demand-mode categorization (low-demand vs. high-demand/continuous) involve additional technical nuance that should be verified against the current published standard text rather than treated as a simplified universal table.

#### Safety Lifecycle

IEC 61508 defines a structured safety lifecycle spanning concept, hazard and risk analysis, overall safety requirements specification, allocation of safety requirements to systems, realization (design and implementation), installation, operation and maintenance, and eventual decommissioning. A key implication for sensor system design is that safety integrity requirements are meant to be derived systematically from a documented hazard and risk analysis, rather than selected based on convention or intuition, and that verification and validation activities are expected at each lifecycle stage rather than only at final system test.

```mermaid
flowchart TD
    A[Hazard and risk analysis] --> B[Overall safety requirements specification]
    B --> C[Allocation of safety requirements to systems]
    C --> D[Realization: design, sensor/logic/actuator selection]
    D --> E[Installation and commissioning]
    E --> F[Operation, maintenance, and periodic verification]
    F --> G[Modification/decommissioning]
    G -.feedback.-> A
```

#### Contributing Factors to SIL Achievement

Achieving a target SIL involves several interacting design factors, all of which bear directly on sensor system architecture:

- **Hardware fault tolerance (HFT)**: The number of faults a subsystem can tolerate before losing its safety function — directly connecting to the redundancy architectures.
- **Safe failure fraction (SFF)**: The proportion of a component's failures that are either safe or detected (diagnosed), as opposed to dangerous and undetected — directly connecting to the self-diagnostics and health monitoring capabilities.
- **Diagnostic coverage**: The proportion of dangerous failures actually detected by automatic diagnostic tests, directly connecting to the fault detection and isolation methods.
- **Systematic capability**: Confidence that systematic (design/specification) faults, as opposed to random hardware faults, have been adequately controlled through rigorous development process discipline (requirements traceability, structured testing, configuration management).

### ISO 13849: Safety of Machinery — Safety-Related Parts of Control Systems

ISO 13849-1 is a machinery-sector-specific safety standard, widely applied in industrial robotics and automation, that defines safety requirements and design guidance for safety-related parts of control systems (SRP/CS) using a different but related metric structure than IEC 61508's SIL framework.

#### Performance Level (PL)

ISO 13849-1 uses **Performance Level (PL)**, ranging from PL a (lowest) through PL e (highest), as its primary safety metric, defined in terms of the average probability of a dangerous failure per hour (PFH$_D$).

| Performance Level | PFH$_D$ (per hour, approximate range) | Rough SIL Correspondence |
| --- | --- | --- |
| PL a | $\geq 10^{-5}$ to $< 10^{-4}$ | Below SIL 1 |
| PL b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ | SIL 1 |
| PL c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ | SIL 1 |
| PL d | $\geq 10^{-7}$ to $< 10^{-6}$ | SIL 2 |
| PL e | $\geq 10^{-8}$ to $< 10^{-7}$ | SIL 3 |

[Unverified] The SIL correspondence shown is a commonly cited approximate mapping intended to aid cross-standard communication, not a formally exact equivalence; the two standards use different underlying methodologies (PL is machinery-sector-specific and incorporates category/architecture requirements directly, while SIL is derived through a broader, more generic quantitative framework), and practitioners should consult ISO 13849-1's informative correspondence tables and the current standard text directly for authoritative mapping in a specific certification context.

#### Category (B, 1, 2, 3, 4)

ISO 13849-1 also defines **Category**, a structural/architectural classification describing the fault tolerance and diagnostic structure of the safety-related control system, used in combination with component reliability (MTTF$_d$), diagnostic coverage (DC), and common-cause failure considerations to determine achieved PL.

| Category | Structural Description | Fault Tolerance |
| --- | --- | --- |
| B | Basic safety-related structure, no specific fault tolerance requirement beyond standard component selection | None assumed |
| 1 | Category B plus use of well-tried components/principles | None assumed, but higher component reliability expected |
| 2 | Single-channel with periodic automatic self-check | Fault detected at check interval, single fault can lead to loss of safety function until next check |
| 3 | Dual-channel (redundant) architecture; single fault does not lead to loss of safety function | Tolerates a single fault |
| 4 | Dual-channel with comprehensive fault detection; accumulation of undetected faults does not lead to loss of safety function | Tolerates a single fault and detects accumulated faults before a second fault causes loss of function |

Category 3 and Category 4 directly correspond to the dual- and higher-redundancy sensor architectures; a Category 3 or 4 safety function typically requires genuinely independent redundant sensing channels (see Redundancy and Fault-Tolerant Sensor Architectures) with defined diagnostic coverage (see Fault Detection and Isolation Methods and Sensor Health Monitoring and Self-Diagnostics) to achieve its claimed architecture classification.

### PL Determination Factors (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 300" font-family="sans-serif">
<text x="370" y="26" font-size="17" font-weight="bold" text-anchor="middle" fill="#1a1a1a">ISO 13849-1 Performance Level Determinants (svg_diagram)</text>
<rect x="40" y="70" width="150" height="60" rx="6" fill="#d4edda" stroke="#2e7d32" stroke-width="1.5" />
<text x="115" y="95" font-size="12" text-anchor="middle">Category</text>
<text x="115" y="112" font-size="10.5" text-anchor="middle">(B, 1, 2, 3, 4)</text>
<rect x="220" y="70" width="150" height="60" rx="6" fill="#d6eaf8" stroke="#2980b9" stroke-width="1.5" />
<text x="295" y="95" font-size="12" text-anchor="middle">MTTF_d</text>
<text x="295" y="112" font-size="10.5" text-anchor="middle">per channel</text>
<rect x="400" y="70" width="150" height="60" rx="6" fill="#fff3cd" stroke="#c9a227" stroke-width="1.5" />
<text x="475" y="95" font-size="12" text-anchor="middle">DC</text>
<text x="475" y="112" font-size="10.5" text-anchor="middle">Diagnostic coverage</text>
<rect x="580" y="70" width="140" height="60" rx="6" fill="#f4e8fb" stroke="#8e44ad" stroke-width="1.5" />
<text x="650" y="95" font-size="12" text-anchor="middle">CCF</text>
<text x="650" y="112" font-size="10.5" text-anchor="middle">Common-cause measures</text>
<line x1="115" y1="130" x2="330" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="295" y1="130" x2="330" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="475" y1="130" x2="380" y2="200" stroke="#333" stroke-width="1.5" />
<line x1="650" y1="130" x2="420" y2="200" stroke="#333" stroke-width="1.5" />
<rect x="270" y="200" width="200" height="50" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="370" y="230" font-size="13" text-anchor="middle" font-weight="bold">Performance Level (PL)</text>
</svg>

### Application to Sensor System Design

- **Sensor selection against target PL/SIL**: A safety function's required PL or SIL directly constrains acceptable sensor architecture — for example, a Category 3 safety-rated presence-sensing function generally requires two independent sensing channels with defined diagnostic coverage, ruling out a single-sensor solution regardless of that sensor's intrinsic accuracy.
- **Certified vs. non-certified components**: Achieving a formally certified PL or SIL for a safety function generally requires using components (sensors, logic solvers) that carry their own certified reliability data (MTTF$_d$, diagnostic coverage figures) from the manufacturer, since self-derived reliability estimates for uncertified components are not normally accepted as sufficient evidence in a formal safety case. [Inference] Specific certification acceptance criteria vary by certifying body and jurisdiction and should be confirmed with the relevant notified body or certification authority for a given project.
- **Common-cause failure (CCF) scoring**: ISO 13849-1 includes a structured CCF scoring method (addressing factors such as physical separation, diversity, protection against overvoltage, and environmental protection) that must achieve a minimum score for a Category 2, 3, or 4 architecture to be credited with its full claimed fault tolerance — directly connecting to the common-cause failure vulnerability. and environmental robustness/IP rating topics covered earlier in this curriculum.
- **Interaction with graceful degradation**: A formally safety-rated function generally has strictly defined behavior on fault detection (typically a safe-state transition within a bounded response time) rather than open-ended graceful degradation; where graceful degradation is used within a certified safety function, each degraded mode itself may need to be separately justified against the applicable standard's requirements.

### Choosing Between IEC 61508 and ISO 13849

| Consideration | IEC 61508 | ISO 13849-1 |
| --- | --- | --- |
| Scope | Generic, cross-sector E/E/PE systems | Machinery-sector-specific |
| Primary metric | SIL | Performance Level (PL) |
| Architecture guidance | More abstract, broadly applicable | More prescriptive, machinery-oriented (Category-based) |
| Typical robotics/automation use | Complex programmable safety logic, process-adjacent robotics | Discrete machinery safety functions (e-stops, guarding, presence sensing) common in industrial robotics |

[Inference] In practice, many industrial robotics and automation projects reference ISO 13849-1 for discrete machine-safety functions (such as light curtains, safety-rated speed monitoring, or e-stop circuits) while referencing IEC 61508 or its process-sector derivatives for more complex programmable safety logic; the appropriate standard (or combination) depends on the specific application, target market, and applicable regional regulatory requirements, and should be confirmed with a qualified functional safety engineer or certification body rather than inferred generically.

### Key Points

- IEC 61508 is the sector-generic foundational functional safety standard using Safety Integrity Level (SIL 1–4) as its primary metric; ISO 13849-1 is a machinery-specific standard using Performance Level (PL a–e) combined with a structural Category classification.
- Both standards require safety integrity targets to be derived from documented hazard and risk analysis rather than assumed, and both link directly to sensor redundancy, diagnostic coverage, and common-cause failure mitigation as core technical requirements.
- ISO 13849-1's Category framework (B, 1, 2, 3, 4) directly maps to sensor redundancy architecture choices — Category 3 and 4 generally require genuinely independent redundant sensing channels with defined diagnostic coverage.
- Achieving a certified PL or SIL generally requires certified-reliability components and a structured common-cause failure mitigation analysis, not merely intuitively "redundant-seeming" sensor architecture.
- Approximate PL-to-SIL correspondence tables exist for cross-standard communication but are not formally exact equivalences; authoritative mapping requires consulting the current standard text directly.

**Next Steps**

- Machinery Safety Function Design (E-Stops, Light Curtains, Safety-Rated Speed Monitoring)
- MTTF_d Calculation and Component Reliability Data Sourcing
- Common-Cause Failure Scoring Methodology (ISO 13849-1 Annex F)
- Safety Case Development and Certification Body Engagement
- Diagnostic Coverage Estimation Techniques for Safety-Rated Sensors
- IEC 62061 and Its Relationship to IEC 61508 in Machinery Contexts