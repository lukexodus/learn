## Robot and Automation Safety Standards


### Overview

Robot and automation safety standards comprise the specialized technical standards governing the safe design, integration, and operation of industrial robots, collaborative robots (cobots), and automated machinery systems. This domain represents a more specific and prescriptive standards category than the general work-system and usability standards discussed previously (ISO 6385, ISO 9241), addressing the distinct hazard profile that robotic and automated systems introduce — particularly the risk of unexpected motion, energy release, and human-robot physical interaction that general ergonomics or usability standards do not directly cover.

This standards family has evolved significantly alongside the shift from traditional caged/fenced industrial robots (physically separated from human workers) toward collaborative robots designed to share workspace with humans, requiring standards bodies to develop entirely new risk-assessment frameworks and safety-function categories specific to intentional human-robot proximity and contact — directly connecting this topic to earlier syllabus material on exoskeletons, cobots, and human-automation collaboration.

### Key Points

- **ISO 10218 (Parts 1 and 2) as the foundational industrial robot safety standard**: This standard addresses safety requirements for industrial robots themselves (Part 1, robot manufacturer requirements) and robot systems and integration (Part 2, requirements for the complete robot cell/system as installed and integrated), forming the base safety framework upon which more specialized collaborative robot guidance builds.
- **ISO/TS 15066 and collaborative robot-specific guidance**: Developed specifically to address the emergence of collaborative robot applications, this technical specification provides detailed guidance on collaborative operation modes and, notably, biomechanical limits for human-robot contact force and pressure — representing a direct translation of biomechanical injury-threshold research into an applied engineering safety specification.
- **Four collaborative operation categories**: Collaborative robot safety standards commonly define distinct categories of human-robot collaborative operation, generally including safety-rated monitored stop (robot stops when a human enters the collaborative workspace), hand-guiding (human directly guides robot motion), speed and separation monitoring (robot dynamically adjusts speed based on human proximity), and power and force limiting (inherent robot design limits contact force/energy to biomechanically safe thresholds) — different applications may use one or a combination of these categories depending on the task and risk assessment. [Inference — the general existence and substance of these four collaborative operation categories is well-established in industrial robot safety standards literature, though exact terminology and categorization details should be verified against the current specific standard text for precise application.]
- **Risk assessment as a mandatory, not optional, process**: Robot safety standards consistently require formal, documented risk assessment specific to each robot application/installation (not merely generic reliance on the robot manufacturer's inherent safety design), since actual risk depends heavily on the specific task, environment, and human interaction pattern of each individual deployment.
- **Performance level and safety integrity concepts**: Related functional safety standards (such as those addressing safety-related control system performance) introduce quantified reliability categories for safety functions (e.g., emergency stop circuits, speed monitoring systems), requiring that safety-critical control functions meet defined reliability/failure-rate thresholds appropriate to the assessed risk level of the application.
- **Biomechanical force/pressure limits as an evidence-based safety mechanism**: Power and force limiting collaborative operation relies on published biomechanical threshold data (maximum permissible contact force and pressure by body region) derived from injury and pain-threshold research, allowing robot control systems to be engineered to inherently stay below thresholds associated with transient pain rather than tissue injury — representing one of the more explicit points where laboratory biomechanical research directly informs binding engineering safety specification.
- **Standards interact with, but are distinct from, general OSH regulation**: Robot-specific technical standards typically function as voluntary consensus documents (as with the ISO 6385/9241 family), but are frequently referenced within general-duty regulatory determinations or incorporated by reference into binding regulation in specific jurisdictions, following the same standards-regulation relationship pattern discussed in prior chapter material.

### Robot Safety Standards Landscape

| Standard/Specification | Primary Scope | Key Contribution |
| --- | --- | --- |
| **ISO 10218-1** | Industrial robot manufacturer requirements | Baseline robot design safety requirements |
| **ISO 10218-2** | Robot system integration requirements | Safety of the complete installed robot cell/system |
| **ISO/TS 15066** | Collaborative robot operation | Collaborative operation categories; biomechanical contact force/pressure limits |
| **Functional safety standards (e.g., safety-related control systems)** | Safety-critical control system reliability | Performance level/reliability categories for safety functions (e-stops, monitoring systems) |
| **General machinery safety standards** | Broader automated machinery beyond robots specifically | Risk assessment methodology, guarding principles applicable across automation types |

### Collaborative Operation Categories

```mermaid
flowchart TD
    A[Task and Risk Assessment for Robot Application] --> B{Human-Robot Interaction Required?}
    B -->|No - Full Separation Feasible| C[Traditional Guarded/Caged Robot Operation]
    B -->|Yes - Collaborative Operation Needed| D[Select Collaborative Operation Category]

    D --> E[Safety-Rated Monitored Stop]
    D --> F[Hand-Guiding]
    D --> G[Speed and Separation Monitoring]
    D --> H[Power and Force Limiting]

    E --> E1[Robot Stops When Human Enters Collaborative Zone]
    F --> F1[Human Directly Guides Robot Motion at Safe Speed]
    G --> G1[Dynamic Speed Adjustment Based on Proximity Sensing]
    H --> H1[Inherent Design Limits Contact Force/Pressure to Biomechanical Thresholds]

    E1 --> I[Validate Against ISO/TS 15066 and Applicable Standards]
    F1 --> I
    G1 --> I
    H1 --> I

    I --> J{Safety-Critical Control Functions Meet Required Performance Level?}
    J -->|No| K[Redesign Control System / Add Redundancy]
    K --> I
    J -->|Yes| L[Document Risk Assessment and Validation]
    L --> M[Deploy with Ongoing Verification]
    M --> N[Periodic Re-Assessment - Task/Layout Changes Trigger Review]
    N --> A
```

### Power and Force Limiting: Biomechanical Threshold Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360">
<text x="350" y="30" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Power and Force Limiting Safety Concept (svg_diagram)</text>

<line x1="80" y1="280" x2="620" y2="280" stroke="#333" stroke-width="2" />
<text x="350" y="315" text-anchor="middle" font-size="11" fill="#333">Contact Force / Pressure Applied to Human Body Region</text>

<rect x="80" y="240" width="200" height="40" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="180" y="265" text-anchor="middle" font-size="10" fill="#2e7d32">Safe / No Injury Risk</text>
<rect x="280" y="240" width="150" height="40" fill="#fff9c4" stroke="#f57f17" stroke-width="1.5" />
<text x="355" y="265" text-anchor="middle" font-size="10" fill="#f57f17">Transient Pain Threshold</text>
<rect x="430" y="240" width="190" height="40" fill="#ffcdd2" stroke="#c62828" stroke-width="1.5" />
<text x="525" y="265" text-anchor="middle" font-size="10" fill="#c62828">Injury Risk Zone</text>

<line x1="280" y1="220" x2="280" y2="280" stroke="#333" stroke-width="2" stroke-dasharray="4,3" />
<text x="280" y="205" text-anchor="middle" font-size="10" fill="#333" font-weight="bold">ISO/TS 15066</text>
<text x="280" y="190" text-anchor="middle" font-size="10" fill="#333" font-weight="bold">Engineered Limit</text>

<circle cx="200" cy="150" r="10" fill="#1565c0" />
<text x="200" y="130" text-anchor="middle" font-size="10" fill="#1565c0">Cobot inherently</text>
<text x="200" y="145" text-anchor="middle" font-size="10" fill="#1565c0">limited below threshold</text>
<line x1="200" y1="160" x2="200" y2="240" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="3,2" />

<text x="350" y="70" text-anchor="middle" font-size="10" fill="#555">Robot control system engineered so maximum possible contact force/pressure stays below the biomechanical threshold</text>

</svg>

### Example: Risk Assessment for a New Collaborative Robot Installation

**Scenario**: A manufacturer plans to install a collaborative robot for a parts-assembly task where human operators will work in close proximity, and must determine which collaborative operation category (or combination) applies before deployment.

**Task and risk analysis**: The integration team documents the specific task (component placement requiring occasional close human proximity but not continuous direct contact), consistent with the standards' emphasis on application-specific risk assessment rather than relying solely on the robot's generic manufacturer safety rating.

**Category selection reasoning**: Given that the task involves variable proximity rather than constant contact, the team selects a combination approach — speed and separation monitoring as the primary operating mode (robot slows as a human approaches, stops if proximity becomes unsafe), supplemented by power and force limiting as an inherent design safeguard in case of unexpected contact despite the primary monitoring system, rather than relying on a single safety mechanism alone.

**Biomechanical threshold application**: The robot's maximum contact force and pressure, even under an unexpected contact scenario, are engineered and validated against the published ISO/TS 15066 biomechanical limits for the relevant body regions (e.g., hand/finger contact during the assembly task), documented as part of the validation process rather than assumed from generic cobot marketing claims.

**Control system validation**: The safety-rated speed and separation monitoring system's control circuitry is validated against the applicable functional safety performance level requirements for the assessed risk level, including testing of sensor reliability and stop-response timing under simulated failure conditions.

**Documentation and periodic review**: The completed risk assessment, category selection rationale, and validation results are formally documented, with an explicit trigger defined for re-assessment (task changes, layout changes, or robot software updates), reflecting the standards' expectation that risk assessment is an ongoing process rather than a one-time deployment gate.

**Worker training integration**: Task-specific training for operators working alongside the collaborative robot explicitly covers the selected operation category's behavior (what proximity triggers slowdown, what constitutes the collaborative workspace boundary), directly connecting this standards-compliance work back to the onboarding and training principles covered earlier in the curriculum.

### Common Pitfalls

- **Assuming "collaborative robot" marketing designation alone satisfies safety requirements**: Treating a robot's manufacturer designation as "collaborative-capable" as sufficient without conducting the application-specific risk assessment that standards require for the actual deployed task and environment.
- **Relying on a single collaborative operation category without justification**: Defaulting to power and force limiting alone (often perceived as the most "modern" collaborative approach) without assessing whether the actual task and risk profile warrant a different category or combination of categories.
- **Treating ISO/TS 15066 biomechanical limits as static, universally applicable numbers without body-region specificity**: The published thresholds vary by body region and contact type (transient vs. quasi-static contact); applying a single uniform force limit across all contact scenarios rather than the body-region-specific values misapplies the standard's actual structure. [Inference — that region- and contact-type-specific thresholds exist and must be applied accordingly is well-established in the standard's general structure, though the exact current numeric values for specific body regions should be verified against the current published standard text rather than assumed from memory.]
- **No periodic re-assessment trigger defined**: Treating the initial risk assessment as permanently valid without defined triggers (layout change, task change, software update) for re-assessment, when changed conditions can invalidate the original risk analysis.
- **Standards compliance without corresponding worker training**: Achieving technical standards compliance in robot design and control systems while neglecting to translate the selected safety approach into task-specific operator training, leaving a gap between engineered safety and actual operational understanding.

### Related Topics

- Ergonomics and usability standards including ISO 6385 and ISO 9241
- Occupational safety and health regulations
- Exoskeletons and wearable assistive technology
- Onboarding for human-automation collaboration
- Human-in-the-loop vs. human-on-the-loop supervisory configurations
- Cyber-physical systems and the Internet of Things
- Human reliability analysis and incident investigation methods