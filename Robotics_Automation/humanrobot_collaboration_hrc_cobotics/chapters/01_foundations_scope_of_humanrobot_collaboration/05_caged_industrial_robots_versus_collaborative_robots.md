## Caged Industrial Robots versus Collaborative Robots

### Overview

Caged (traditional) industrial robots and collaborative robots represent two distinct design philosophies for managing the fundamental hazard of robot-human contact: exclusion versus mitigation. Caged robots achieve safety by physically preventing human presence in the hazard zone; collaborative robots achieve safety by reducing the hazard itself (force, speed, energy) to a level tolerable if contact occurs. Understanding this distinction is essential for selecting the correct robot class and safety architecture for a given application.

### Design Philosophy Comparison

| Attribute | Caged Industrial Robot | Collaborative Robot |
| --- | --- | --- |
| Primary safety strategy | Physical exclusion (fencing, light curtains) | Hazard mitigation (force/speed limiting, monitoring) |
| Typical payload | High (10 kg to 1000+ kg) | Low to moderate (typically 3–35 kg, though this ceiling is rising) |
| Typical speed | High (up to several m/s at TCP) | Limited when in collaborative mode; may run at full speed when isolated |
| Actuator design | Rigid, high-power, position-controlled | Often torque/force-sensing, compliant, or power-limited |
| Human proximity during operation | Excluded during automatic operation | Permitted, potentially with direct contact |
| Applicable safety standard focus | ISO 10218-1/-2 (general), ISO 13849, ISO 12100 | ISO 10218-1/-2 collaborative clauses, prior ISO/TS 15066 |
| Cell footprint | Larger (guarding, exclusion zones) | Smaller (no full perimeter guarding required) |
| Reconfiguration flexibility | Lower (fixed guarding, fixed layout) | Higher (mobile, reconfigurable cells common) |

### Caged Industrial Robots: Technical Characteristics

- **Physical guarding** is the primary and often sole protective measure: perimeter fencing, interlocked gates, light curtains, and safety mats define an exclusion zone that must be verified empty (or made safe via stop) before any human entry.
- **High-speed, high-payload operation** is uninhibited by human-safety force limits, since no human contact is anticipated during automatic operation — this enables cycle times and payloads far beyond what force-limited collaborative operation permits.
- **Risk assessment (ISO 12100)** still applies, but hazard mitigation relies on **inherently safe design plus guarding** rather than on limiting the hazard magnitude itself; the robot's motion is not force- or speed-limited during production.
- **Access control** for maintenance or changeover typically uses lockout/tagout and safety-rated reduced-speed modes during setup, distinct from ongoing collaborative operation.

### Collaborative Robots: Technical Characteristics

- **Hazard mitigation through design and control**: power/force limiting (through torque sensing, compliant actuation, or lightweight structure), speed and separation monitoring (via vision or LiDAR), hand-guiding modes with reduced force, and safety-rated monitored stops.
- **Biomechanical validation**: collaborative operation, particularly power and force limiting, requires validating that contact forces and pressures remain within limits established by biomechanical research (historically detailed in ISO/TS 15066, now integrated into ISO 10218:2025), for the specific body regions the application could contact.
- **Reduced or eliminated perimeter guarding**: the collaborative operation method itself substitutes for physical exclusion, though risk assessment may still call for partial guarding depending on residual risks (e.g., end-effector hazards, pinch points) not addressed by the collaborative method alone.
- **Application-specific validation is mandatory**: a robot being "collaborative-capable" hardware does not certify any given deployment — the integrator must perform risk assessment and validate the collaborative operation method against the actual task, tooling, speed, and payload.

### Illustrative Architecture Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" font-family="Helvetica, Arial, sans-serif">
<text x="400" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Caged vs. Collaborative Cell Architecture (svg_diagram)</text>


<text x="190" y="55" text-anchor="middle" font-size="14" font-weight="bold" fill="`#c0392b`">Caged Industrial Cell</text>

<rect x="60" y="70" width="260" height="220" fill="none" stroke="`#c0392b`" stroke-width="4" stroke-dasharray="10,4" />

<circle cx="190" cy="180" r="45" fill="`#c0392b`" opacity="0.2" stroke="`#c0392b`" stroke-width="2" />

<text x="190" y="185" text-anchor="middle" font-size="12" fill="#333">High-speed</text>

<text x="190" y="200" text-anchor="middle" font-size="12" fill="#333">robot arm</text>

<rect x="130" y="300" width="120" height="30" fill="#eee" stroke="#999" />

<text x="190" y="320" text-anchor="middle" font-size="11" fill="#333">Interlocked gate</text>

<text x="130" y="345" text-anchor="middle" font-size="11" fill="#666">Human excluded</text>

<text x="130" y="358" text-anchor="middle" font-size="11" fill="#666">during operation</text>



<text x="610" y="55" text-anchor="middle" font-size="14" font-weight="bold" fill="`#27ae60`">Collaborative Cell</text>

<rect x="480" y="70" width="260" height="220" fill="`#27ae60`" opacity="0.06" stroke="`#27ae60`" stroke-width="2" />

<circle cx="580" cy="180" r="35" fill="`#27ae60`" opacity="0.2" stroke="`#27ae60`" stroke-width="2" />

<text x="580" y="184" text-anchor="middle" font-size="11" fill="#333">Force-limited</text>

<text x="580" y="197" text-anchor="middle" font-size="11" fill="#333">cobot</text>

<circle cx="680" cy="190" r="22" fill="`#3498db`" opacity="0.3" stroke="`#3498db`" stroke-width="2" />

<text x="680" y="194" text-anchor="middle" font-size="10" fill="#333">Human</text>

<text x="610" y="345" text-anchor="middle" font-size="11" fill="#666">Shared workspace, no perimeter fence</text>

<line x1="360" y1="180" x2="460" y2="180" stroke="#333" stroke-width="1" marker-end="url(#arr2)" />
</svg>

### Hybrid and Convertible Configurations

Many modern robots blur this dichotomy through **mode switching**:

- A single robot arm may operate at full speed and payload in an isolated mode when no human presence is detected (via SSM sensing), then automatically reduce speed and force when a human enters the shared workspace — dynamically transitioning between "caged-equivalent" and "collaborative" behavior without physical reconfiguration.
- **Safety-rated reduced speed** modes, common in traditional industrial robots for maintenance access, share conceptual overlap with collaborative speed limiting but are typically not validated against the same biomechanical contact-force criteria.
- [Inference] This convergence trend suggests the caged/collaborative distinction is increasingly a spectrum of *operating modes* available within a single robot platform, rather than a fixed hardware category — though payload- and speed-class differences between purpose-built high-power industrial arms and lighter collaborative arms remain a practical constraint on how far any single robot can span both use cases.

### When to Choose Which

- **Choose caged/traditional industrial robots** when: payload or speed requirements exceed collaborative limits, cycle time is the dominant economic driver, the task involves inherently hazardous processes (welding arcs, high-pressure die casting) unsuitable for human proximity regardless of robot force, or facility layout permits dedicated fenced zones without throughput penalty.
- **Choose collaborative robots** when: the task requires frequent human interaction (assembly handoffs, inspection, hand-guiding for variable products), floor space for fencing is unavailable, production volume doesn't justify full-cell capital investment, or workflow flexibility (frequent reconfiguration, mixed-model production) is a priority.

### Key Points

- The caged/collaborative distinction is fundamentally about **hazard exclusion versus hazard mitigation** as safety strategies, not merely about robot size or marketing category.
- Collaborative capability does not eliminate the need for risk assessment — it shifts the required safety measures from physical guarding toward validated force/speed/monitoring controls specific to the task.
- Payload and speed trade-offs remain real: collaborative operation inherently constrains force and/or speed, so high-throughput, high-payload applications typically remain better served by traditional caged automation.
- Mode-switching robots (full speed when isolated, reduced force/speed when a human is detected) represent a growing hybrid category that captures benefits of both paradigms within a single platform.

### Related Topics

- Defining Human-Robot Collaboration versus Coexistence and Cooperation
- ISO 10218-1:2025 and ISO 10218-2:2025 Overview
- Power and Force Limiting (PFL) Techniques
- Speed and Separation Monitoring (SSM)
- Robot Classification by Payload, Reach, and Configuration
- Series Elastic Actuators and Variable Stiffness Actuation