## Eliciting Requirements from Physical and Operational Constraints

### Overview

Requirements elicitation for robotic and automated systems differs fundamentally from typical software requirements gathering because the system's success criteria are bound by physics, environment, and operational context—not just user intent. A robot's requirements cannot be fully derived from stakeholder interviews alone; they must be grounded in measurable physical constraints (payload, reach, power budget, duty cycle) and operational realities (environmental conditions, human proximity, maintenance access) that, if missed during elicitation, surface as costly late-stage redesigns or field failures. This topic covers systematic techniques for surfacing these constraints early and translating them into verifiable requirements.

### Why Physical/Operational Constraints Are Distinct from Functional Requirements

**Key Points**

- Functional requirements describe *what* the system should do (e.g., "pick and place parts from bin A to conveyor B").
- Physical/operational constraints describe *the envelope within which* that function must occur (e.g., "at ambient temperatures from -10°C to 45°C," "with a maximum arm reach of 900mm," "without exceeding 80 dB(A) noise at 1m").
- Missing a physical constraint doesn't just produce a "bug"—it can produce a system that is fundamentally incapable of deployment (wrong actuator torque class, wrong IP rating for the environment) discovered only after significant engineering investment.

### Categories of Physical and Operational Constraints

**1. Mechanical/Kinematic Constraints**

- Payload capacity and its effect on required actuator torque and structural rigidity.
- Workspace envelope/reach requirements, including reachability of edge-case positions (bin corners, occluded shelf depths).
- Degrees of freedom needed for the task versus what standard hardware provides.

**2. Environmental Constraints**

- Ambient temperature range, humidity, dust/particulate exposure (often expressed as target IP rating, e.g., IP54 vs IP67).
- Vibration and shock exposure (relevant for mobile robots, vehicle-mounted systems).
- Lighting conditions affecting vision-based perception (variable outdoor lighting, low-light warehouse zones, direct sunlight glare on cameras).
- EMI/RF environment (relevant near welding equipment, motor drives, or dense wireless deployments).

**3. Power and Energy Constraints**

- Available power source (battery vs. tethered), and resulting duty-cycle/runtime requirements.
- Peak vs. sustained power draw during high-load operations (e.g., simultaneous multi-axis acceleration).
- Charging infrastructure constraints (charging dock availability, charge time versus operational time ratio).

**4. Timing and Throughput Constraints**

- Cycle time requirements driven by upstream/downstream process rates (e.g., "must match conveyor takt time of 4.2 seconds").
- Real-time determinism requirements (hard real-time control loop deadlines vs. soft real-time acceptable jitter).
- Startup/recovery time constraints (how quickly must the system resume after an e-stop or power interruption).

**5. Human-Proximity and Safety Constraints**

- Required safety-rated stopping distances and speeds when humans share the workspace (informing ISO 10218 / ISO/TS 15066 collaborative robot parameters).
- Ergonomic constraints for any human-operated interfaces (reach, visibility, control placement).
- Noise and vibration limits from occupational health regulations.

**6. Maintenance and Lifecycle Constraints**

- Accessibility for scheduled maintenance (can a technician reach and replace a component without full disassembly).
- Expected service life and duty cycle (hours/day, days/year) driving component selection (bearing life, cable flex life).
- Spare parts availability and standardization constraints (preference for off-the-shelf components vs. custom).

### Elicitation Techniques

**1. Site Surveys and Environmental Audits**

Direct physical measurement at the deployment site (or representative site) rather than relying solely on stakeholder description. Captures constraints stakeholders may not think to mention because they're "just how it is" to them (ambient dust levels, unmarked floor unevenness, existing equipment clearances).

**2. Task Analysis with Physical Instrumentation**

Observing and measuring the current (manual or legacy-automated) process: cycle times, force/torque applied by human operators, reach envelopes actually used, failure modes of the existing process. This produces quantitative baselines rather than qualitative stakeholder impressions ("it needs to be fast" versus a measured 4.2-second takt time).

**3. Constraint Interviews Targeting Operations, Not Just Requesters**

Requirements interviews should explicitly include maintenance technicians, safety officers, and floor operators—not only the process engineer or project sponsor who requested the automation—since these roles surface constraints (access panels needed, noise complaints from adjacent workstations, existing lockout/tagout procedures) that a requester focused on throughput may omit.

**4. Constraint Traceability Matrices**

Each elicited physical/operational constraint should be captured with its source, rationale, and verification method—mirroring functional requirement traceability but for non-functional/physical constraints.

| Constraint ID | Description | Source | Verification Method |
| --- | --- | --- | --- |
| PC-014 | Ambient temp -10°C to 45°C | Site survey, unheated warehouse | Environmental chamber test |
| PC-015 | Max reach 900mm from base | Task analysis, bin corner measurement | CAD reachability simulation + physical measurement |
| PC-016 | Cycle time ≤ 4.2s | Conveyor takt time spec | Timed production trial |
| PC-017 | IP54 minimum enclosure rating | Site survey, dust exposure observed | Ingress testing per IEC 60529 |

**5. Scenario-Based Elicitation for Edge Cases**

Physical constraints often hide in edge-case scenarios rather than the nominal operating case: worst-case payload (heaviest possible part, not average), worst-case reach (bin corner, not bin center), worst-case environmental extreme (coldest recorded morning temperature, not annual average). Eliciting "what's the worst case, not the typical case" for each physical parameter is a recurring technique to avoid undersized designs.

```mermaid
flowchart TD
    A[Stakeholder describes nominal task] --> B[Elicit worst-case variants]
    B --> C{Worst-case payload?}
    B --> D{Worst-case reach/position?}
    B --> E{Worst-case environmental extreme?}
    B --> F{Worst-case timing/throughput demand?}
    C --> G[Constraint Traceability Matrix]
    D --> G
    E --> G
    F --> G
    G --> H[Design/HW selection informed by worst case, not average]
```

**6. Physical Prototyping and Mock-Up Validation**

For constraints that are difficult to fully capture through interviews or measurement alone (reachability into visually complex spaces, human comfort with proximity), low-fidelity physical mock-ups (cardboard reach models, foam-core workspace boundaries) validated on-site can surface constraints that purely digital/CAD review misses.

### Translating Constraints into Verifiable Requirements

A physical/operational constraint is only useful as a requirement if it is stated in a form that can be objectively verified, not as a vague qualitative goal.

**Poor vs. well-formed constraint statements**

| Poor (Unverifiable) | Well-Formed (Verifiable) |
| --- | --- |
| "The robot should work in harsh environments" | "The system shall maintain rated performance across an ambient temperature range of -10°C to 45°C and humidity up to 90% non-condensing, verified via environmental chamber test per [test procedure ID]" |
| "It needs to be fast enough" | "The system shall complete a full pick-place cycle in ≤4.2 seconds at 95th-percentile part variation, verified via timed production trial of ≥500 cycles" |
| "Should be safe around people" | "The system shall limit contact force to ≤140N per ISO/TS 15066 Table 2 biomechanical limits for the relevant body region, verified via force/pressure measurement per the standard's test method" |

**Key Points**

- Verifiable requirements specify a measurable threshold, a test/measurement method, and (where relevant) a statistical basis (percentile, sample size) rather than an absolute qualitative claim.
- Constraints derived from safety standards should cite the specific clause/table, not just the standard's name, since standards often contain multiple applicable limits depending on body region, contact type, or use case.

### Common Anti-Patterns

- **Eliciting only the nominal/average case**, leading to designs that fail at the edges of the actual operating envelope (heaviest part, coldest morning, tightest reach corner).
- **Treating physical constraints as fixed inputs gathered once at project start**, rather than revisiting them when the deployment environment changes (new facility, seasonal variation, process changes upstream/downstream).
- **Conflating a vendor's datasheet nominal rating with the actual required constraint**—e.g., assuming a motor's datasheet torque rating already includes the safety margin needed for worst-case payload, without independently deriving the required margin from the elicited constraint.
- **Excluding maintenance/operations personnel from elicitation**, resulting in a system that meets functional and throughput requirements but is operationally unsustainable (inaccessible components, no clear fault-diagnosis path).
- **Stating constraints qualitatively without a verification method**, making it impossible to later confirm the delivered system actually satisfies the original constraint.

**Conclusion**

Eliciting requirements from physical and operational constraints requires moving beyond conversational stakeholder interviews toward direct measurement (site surveys, task analysis, physical mock-ups), systematically probing for worst-case rather than nominal conditions, and including maintenance/operations perspectives alongside the primary requester. Each elicited constraint should be captured in a traceability matrix with an explicit, measurable verification method, since an unverifiable constraint statement provides little practical value during system validation. [Inference] The specific elicitation techniques emphasized (site survey depth, prototyping investment) generally scale with project risk and deployment environment novelty rather than being applied uniformly regardless of context.

**Related Topics**

- Constraint traceability matrices and requirements management tooling
- ISO/TS 15066 collaborative robot force/pressure limits
- Environmental qualification testing (IEC 60529 IP ratings, temperature/humidity chamber testing)
- Worst-case design margin analysis
- Task analysis methods for automation feasibility studies
- Code Review Practices for Safety-Relevant Code