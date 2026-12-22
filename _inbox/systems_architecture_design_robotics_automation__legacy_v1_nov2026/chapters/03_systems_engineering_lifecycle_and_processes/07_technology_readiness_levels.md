## Technology Readiness Levels


Technology Readiness Levels (TRLs) are a nine-point ordinal scale used to assess the maturity of a technology, from observed basic principles (TRL 1) to a system proven in successful operations (TRL 9). The scale originated at NASA in the 1970s–1980s (Stan Sadin's early formulation, later formalized by John Mankins in the 1990s), was adopted by the U.S. Department of Defense (DoD), and was standardized internationally as **ISO 16290:2013** (space systems) and adapted by the European Commission for Horizon programs. In robotics and automation, TRLs are used to gate investment, structure risk reduction, and communicate maturity between researchers, integrators, and customers.

### Purpose and Role in the Systems Engineering Lifecycle

TRLs answer one question: *how much evidence exists that this technology works in the environment where it will be used?* They are not a measure of quality, performance, or fitness for a specific mission; they measure the **degree of demonstrated maturity**.

**Key Points**

- TRLs assess **technologies** (components, subsystems, algorithms), not whole programs. A system integrates many technologies, each with its own TRL.
- System-level readiness is governed by the **least mature critical technology element** (CTE), often summarized as "weakest link" logic.
- TRLs support stage-gate decisions: concept review, preliminary design review (PDR), critical design review (CDR), production readiness review, and operational deployment.
- TRL is one axis of readiness. Manufacturing (MRL), integration (IRL), system (SRL), and other readiness scales complement it.
- Advancement between levels requires **evidence** (test data, demonstrations in defined environments), not schedule progress or intent.

### The Nine Levels

| TRL | Definition (generic) | Typical Evidence | Robotics/Automation Example |
| --- | --- | --- | --- |
| 1 | Basic principles observed and reported | Literature review, physics/math foundations | Observation that a soft pneumatic actuator geometry yields bending under pressure |
| 2 | Technology concept and/or application formulated | Analytical studies, concept papers | Proposed use of soft actuators in a gripper for delicate produce |
| 3 | Analytical and experimental critical function proof of concept | Bench experiments, simulation of key function | Single finger prototype grasps a test object on a lab bench |
| 4 | Component/subsystem validation in laboratory environment | Integrated breadboard, lab test data | Multi-finger gripper with controller tested in lab on a defined object set |
| 5 | Component/subsystem validation in relevant environment | High-fidelity prototype tested with realistic interfaces and disturbances | Gripper mounted on a robot arm, tested on a mock packing line with dust, vibration, variable lighting |
| 6 | System/subsystem model or prototype demonstration in relevant environment | Representative prototype of the full system in a simulated or real relevant environment | Complete pick-and-place cell demonstrated in a pilot facility under realistic throughput |
| 7 | System prototype demonstration in operational environment | Prototype operating in the real deployment setting | Cell running in an actual warehouse during live shifts, supervised |
| 8 | Actual system completed and qualified through test and demonstration | Qualification/acceptance testing, certification | Production-configured cell passes safety certification and site acceptance tests |
| 9 | Actual system proven through successful mission operations | Sustained operational history | Fleet of cells operating commercially over extended periods with tracked reliability |

### Environment Definitions

The level boundaries hinge on the meaning of "environment," so projects should define these explicitly during planning.

- **Laboratory environment**: Controlled conditions, expert operators, simplified interfaces, synthetic or curated inputs.
- **Relevant environment**: Reproduces the *key* aspects of the operational environment that drive risk (e.g., payload variation, sensor noise, network latency, temperature, human proximity), though not necessarily all of them.
- **Operational environment**: The actual deployment setting with real users, real data, and real consequences.

### Illustration

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="12">
<title>Technology Readiness Levels Ladder (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">TRL Ladder (svg_diagram)</text>
<rect x="20" y="300" width="80" height="30" fill="#dbeafe" stroke="#1e3a8a" /><text x="60" y="320" text-anchor="middle">TRL 1</text>
<rect x="100" y="270" width="80" height="60" fill="#dbeafe" stroke="#1e3a8a" /><text x="140" y="305" text-anchor="middle">TRL 2</text>
<rect x="180" y="240" width="80" height="90" fill="#dbeafe" stroke="#1e3a8a" /><text x="220" y="290" text-anchor="middle">TRL 3</text>
<rect x="260" y="210" width="80" height="120" fill="#bfdbfe" stroke="#1e3a8a" /><text x="300" y="275" text-anchor="middle">TRL 4</text>
<rect x="340" y="180" width="80" height="150" fill="#bfdbfe" stroke="#1e3a8a" /><text x="380" y="260" text-anchor="middle">TRL 5</text>
<rect x="420" y="150" width="80" height="180" fill="#93c5fd" stroke="#1e3a8a" /><text x="460" y="245" text-anchor="middle">TRL 6</text>
<rect x="500" y="120" width="80" height="210" fill="#93c5fd" stroke="#1e3a8a" /><text x="540" y="230" text-anchor="middle">TRL 7</text>
<rect x="580" y="90" width="80" height="240" fill="#60a5fa" stroke="#1e3a8a" /><text x="620" y="215" text-anchor="middle">TRL 8</text>
<rect x="660" y="60" width="80" height="270" fill="#3b82f6" stroke="#1e3a8a" /><text x="700" y="200" text-anchor="middle" fill="#ffffff">TRL 9</text>
<text x="140" y="350" text-anchor="middle">Research</text>
<text x="380" y="350" text-anchor="middle">Development / Demonstration</text>
<text x="620" y="350" text-anchor="middle">Deployment</text>
</svg>

### Phase Grouping and Lifecycle Mapping

Common groupings align TRLs with lifecycle phases:

- **TRL 1–3: Research / Concept Exploration.** Feasibility and proof of concept. Corresponds roughly to pre-Phase A or Phase A (concept studies) in NASA nomenclature.
- **TRL 4–6: Technology Development and Demonstration.** Risk reduction, integration, and prototype validation. Corresponds to Phase A–B (preliminary design) and into detailed design.
- **TRL 7–9: System Development, Qualification, and Operations.** Flight/field prototypes, qualification, production, and sustained operations. Corresponds to Phases C–E.

```mermaid
flowchart LR
    A[TRL 1-3<br/>Research and Concept] --> B[TRL 4-6<br/>Technology Development]
    B --> C[TRL 7-9<br/>Deployment and Operations]
    A -.->|Gate: Proof of concept| B
    B -.->|Gate: Prototype in relevant env| C
```

### Assessment Process

A rigorous TRL assessment follows a repeatable procedure, commonly aligned with the U.S. Government Accountability Office (GAO) TRL guide and DoD Technology Readiness Assessment (TRA) practice.

1. **Decompose the system** into a work breakdown structure (WBS) or product breakdown structure.
2. **Identify Critical Technology Elements (CTEs).** A technology is critical if the system depends on it to meet operational requirements and it is new or being applied in a novel way or environment.
3. **Define the intended operational environment and the relevant environment** for each CTE.
4. **Collect evidence**: test reports, data, configuration baselines, demonstration records.
5. **Compare evidence to TRL definitions**, assigning the highest level fully supported by evidence.
6. **Review independently** (e.g., a panel of subject-matter experts not directly invested in the outcome).
7. **Document rationale**, assumptions, and open risks; establish a **Technology Maturation Plan (TMP)** for elements below the target level.

**Key Points**

- A level is achieved only when **all** its criteria are satisfied. Partial completion of TRL 6 activities is still TRL 5.
- The tested article must be **representative** of the final form, fit, and function at the claimed level. A different configuration invalidates the evidence for higher levels.
- Software, hardware, and integration each require evidence at the claimed level; passing hardware tests does not raise the TRL of untested software.

### Example: TRL Assessment of a Mobile Manipulation System

**Example**

Consider an autonomous mobile manipulator for warehouse order picking, decomposed into candidate technologies.

| Technology Element | Critical? | Current Evidence | Assessed TRL |
| --- | --- | --- | --- |
| Differential-drive base with LiDAR safety scanner | No (commercial off-the-shelf, used as intended) | Vendor qualification, widespread use | 9 |
| Learned grasp-planning model for unstructured SKUs | Yes | Lab tests on 200 SKUs, controlled lighting | 4 |
| Vacuum gripper with adaptive cups | Yes | Tested on mock shelves with vibration and dust | 5 |
| Fleet task-allocation software | Yes | Pilot in simulated warehouse at 3× load | 6 |
| Human-robot collaborative safety behavior | Yes | Risk assessment done; validation in operational site pending | 5 |

The system-level TRL is bounded by the lowest critical element: **TRL 4**, driven by the grasp-planning model. The TMP would prioritize expanding grasp testing to relevant-environment conditions (variable lighting, occlusion, damaged packaging) to reach TRL 5–6.

A simple representation of the weakest-link rule:

$$TRL_{system} = \min_{i \in CTE} TRL_i$$

The following Python sketch computes this and flags maturation gaps against a target level:

```python
from dataclasses import dataclass

@dataclass
class Technology:
    name: str
    critical: bool
    trl: int

def assess(technologies, target_trl):
    critical = [t for t in technologies if t.critical]
    system_trl = min(t.trl for t in critical) if critical else None
    gaps = [(t.name, t.trl, target_trl - t.trl)
            for t in critical if t.trl < target_trl]
    return system_trl, sorted(gaps, key=lambda g: -g[2])

techs = [
    Technology("Mobile base", False, 9),
    Technology("Grasp planner", True, 4),
    Technology("Vacuum gripper", True, 5),
    Technology("Fleet allocator", True, 6),
    Technology("HRC safety behavior", True, 5),
]

system_trl, gaps = assess(techs, target_trl=7)
print(f"System TRL: {system_trl}")
for name, trl, delta in gaps:
    print(f"  {name}: TRL {trl}, needs +{delta} levels")
```

**Output**



```
System TRL: 4
  Grasp planner: TRL 4, needs +3 levels
  Vacuum gripper: TRL 5, needs +2 levels
  HRC safety behavior: TRL 5, needs +2 levels
  Fleet allocator: TRL 6, needs +1 levels
```

### TRL in Robotics and Automation: Domain-Specific Considerations

Generic TRL definitions were written for hardware-centric aerospace systems. Robotics adds several complications.

- **Software and AI/ML components.** Learned models depend on training data distribution. A model demonstrated at high accuracy on a curated dataset is often TRL 3–4; relevant-environment validation requires data that reflects deployment variation (lighting, clutter, wear, novel objects). Software-specific adaptations (e.g., software TRL guidance published by NASA and DoD) emphasize verification, integration, and operational testing evidence.
- **Simulation-to-real gap.** Simulation results support early levels but generally do not substitute for physical testing at TRL 5 and above. [Inference] The threshold at which simulation evidence is accepted for a "relevant environment" claim varies by organization and should be defined in the assessment plan.
- **Human-robot interaction and safety.** Operating near people introduces safety standards (e.g., ISO 10218 for industrial robots, ISO/TS 15066 for collaborative operation, ISO 13849 for safety-related control functions) whose validation typically gates progression to TRL 7–8.
- **Long-tail edge cases.** Reliability in rare conditions is rarely visible until extended operation. TRL 9 in robotics implies evidence over a meaningful operating history, not a single successful deployment.
- **Use-case specificity.** A technology may be TRL 9 in one application and TRL 4 in another (e.g., a gripper proven on rigid boxes but untested on deformable bags). TRLs must be stated **with the target application and environment**.
- **Modularity and reuse.** Reusing a mature component in a new configuration or environment can lower its effective TRL until re-validated.

### Common Pitfalls

- **TRL inflation**: Claiming a level based on a demonstration with hand-tuned parameters, staged conditions, or non-representative hardware.
- **Ignoring integration**: Individually mature components can yield a low-maturity system when interfaces, timing, or emergent behaviors are unproven.
- **Confusing TRL with product readiness**: TRL 9 does not imply the technology is manufacturable at cost, supportable, or compliant in every market.
- **Treating TRL as linear in effort**: Effort and cost typically increase sharply between TRL 6 and TRL 8, often called the "valley of death" between research and deployment funding.
- **Single-number reporting**: A lone system TRL hides critical risks; report per-CTE TRLs alongside the aggregate.
- **Static assessment**: TRLs can regress when requirements, environments, or configurations change.

### Related Readiness and Maturity Scales

| Scale | Focus | Note |
| --- | --- | --- |
| MRL (Manufacturing Readiness Level) | Producibility, supply chain, process maturity | Levels 1–10 in DoD practice |
| IRL (Integration Readiness Level) | Maturity of interfaces between components | Complements TRL for integration risk |
| SRL (System Readiness Level) | Composite of TRL and IRL across the system | Aggregated from component and integration levels |
| AD² (Advancement Degree of Difficulty) | Effort required to mature a technology | Estimates remaining difficulty rather than current state |
| CRL/BRL (Commercial/Business Readiness) | Market and business model maturity | Used in technology transfer and venture contexts |

A commonly cited composite formulation for SRL combines a TRL vector and an IRL matrix; specific formulations vary between publications, so the exact calculation should be taken from the method adopted by the program. [Unverified] Not all organizations use the same aggregation approach.

### Governance and Documentation

**Key Points**

- Record the **assessment date, assessors, evidence references, and environment definitions** in a controlled document under configuration management.
- Link TRL targets to **stage-gate entry/exit criteria** (e.g., no CDR entry with any CTE below TRL 6 in many DoD and NASA practices; thresholds are program-specific).
- Maintain a **Technology Maturation Plan** for every CTE below the target, containing tasks, test articles, facilities, schedule, cost, and fallback options.
- Define **fallback technologies** (lower-risk alternatives) when a CTE cannot reach the target level in time.
- Reassess at each major milestone and whenever the configuration, environment, or requirements change.

**Conclusion**

Technology Readiness Levels give systems engineers a common, evidence-based vocabulary for maturity and a mechanism to tie technical risk to program gates. Used with clear environment definitions, representative test articles, independent review, and complementary scales such as MRL and IRL, TRLs help robotics and automation programs avoid committing to immature technologies too early while making the maturation path explicit.

**Related Topics**

- Critical Technology Element identification and Technology Readiness Assessments (TRAs)
- Technology Maturation Plans and risk reduction planning
- Manufacturing Readiness Levels (MRL) and Integration Readiness Levels (IRL)
- System Readiness Level (SRL) aggregation methods
- Stage-gate and milestone review criteria (SRR, PDR, CDR, TRR)
- Software and AI/ML readiness assessment frameworks
- Verification and validation planning for robotic systems
- Safety standards and certification for collaborative robots (ISO 10218, ISO/TS 15066)
- Technical risk management and fallback strategy design