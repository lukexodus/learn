## Physical Human Robot Interaction Safety


### Overview

Physical human-robot interaction (pHRI) safety addresses the engineering and standards framework governing robots that share workspace or make physical contact with humans, spanning intentional contact (collaborative manipulation, physical assistance, handovers) and unintentional contact (collision avoidance failures). Unlike traditional industrial robotics, which achieves safety primarily through physical separation (fencing, light curtains, interlocks), collaborative robotics must achieve safety while permitting proximity or direct contact, which shifts the safety burden onto mechanical design, real-time sensing, and certified control strategies rather than exclusion alone.

---

### Regulatory and Standards Framework

The dominant standards governing collaborative robot safety, particularly in industrial contexts:

- **ISO 10218-1/-2**: Base safety requirements for industrial robots and robot systems/integration.
- **ISO/TS 15066**: Technical specification specifically extending ISO 10218 for **collaborative robots**, defining the four collaborative operation modes and the quantitative biomechanical limits central to modern cobot safety engineering.

ISO/TS 15066 defines four collaborative operation modes:

1. **Safety-rated monitored stop**: The robot stops completely whenever a human enters the collaborative workspace; resumes only after the human leaves. No motion occurs during human presence.
2. **Hand-guiding**: The human directly guides the robot's motion via a hand-operated device, typically with the robot providing only gravity compensation or admittance-controlled compliance.
3. **Speed and Separation Monitoring (SSM)**: The robot dynamically modulates speed (including to zero) based on the real-time measured or predicted separation distance to the nearest human, allowing continuous but risk-scaled operation as separation decreases.
4. **Power and Force Limiting (PFL)**: The robot is designed (mechanically and/or through control) such that any contact force/pressure remains below biomechanically defined injury thresholds, permitting intentional or incidental contact without requiring pre-contact stopping.

**Key Points**

- These four modes are not mutually exclusive; many collaborative deployments combine SSM (during approach) with PFL (as a residual safety layer in case contact occurs despite SSM).
- [Inference] The specific mode selected for a given deployment depends on task requirements, robot payload/speed, and risk assessment outcomes, and safety engineering literature does not treat any single mode as universally superior — mode selection is a deployment-specific risk-assessment decision, not a fixed default.

---

### Speed and Separation Monitoring (SSM)

SSM dynamically computes a minimum protective separation distance and modulates robot speed to maintain it, based on a formal model combining robot stopping performance, human approach speed, and sensor/system latencies.

The ISO/TS 15066 protective separation distance formula (simplified conceptual form):

$$S(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where (conceptually):

- $S_h$ — distance the human can travel during the reaction/response time
- $S_r$ — distance the robot travels during its own reaction time before braking begins
- $S_s$ — additional robot travel distance during the braking process itself
- $C$ — intrusion/reach distance (accounting for a human's arm reach into the monitored zone)
- $Z_d, Z_r$ — position uncertainty terms for the human detection system and robot position measurement, respectively

[Inference] This is a simplified conceptual restatement of the standard's separation-distance formulation for illustrative purposes; the precise formal definition, symbol set, and required parameter values are specified in the ISO/TS 15066 document itself, and any actual safety-certified implementation must be validated directly against the current published standard rather than derived from a paraphrased summary.

```mermaid
flowchart TD
    A[Human Detection Sensors: LIDAR, Depth Camera, Capacitive Skin] --> B[Real-time Human Position/Velocity Estimate]
    B --> C[Compute Current Separation Distance]
    D[Robot Kinematic State + Stopping Performance Model] --> E[Compute Required Protective Separation]
    C --> F{Current Separation >= Required Separation?}
    E --> F
    F -- Yes --> G[Operate at Nominal/Task Speed]
    F -- No, closing --> H[Reduce Speed Proportionally]
    F -- Critically Close --> I[Safety-Rated Monitored Stop]
    I --> J[Resume when separation restored]
```

**Key Points**

- SSM requires continuously updated, low-latency human tracking; sensor gaps or occlusion (a human momentarily leaving camera view) must default to a conservative (slow/stop) state rather than assuming continued safe separation, since an undetected human is not a verified-absent human.
- The robot's own stopping-distance-versus-speed characteristic must be empirically validated for the specific robot, payload, and configuration — stopping distance is not a fixed robot-model constant but depends on joint configuration, payload mass, and commanded speed at the moment braking begins.

---

### Power and Force Limiting (PFL)

PFL relies on biomechanical injury-threshold data to bound permissible contact force and pressure, differentiated by body region and contact type.

- **Transient contact** (brief, unconstrained impact, e.g., a moving robot briefly striking a limb that can recoil) has higher permissible force/pressure limits than **quasi-static contact** (sustained contact where a body part is clamped or pinned against a rigid surface, unable to recoil), since clamped contact carries substantially higher injury risk at equivalent force.
- ISO/TS 15066 provides body-region-specific pain-onset thresholds (e.g., differentiated for the skull/forehead, face, hands/fingers, torso, and other regions) derived from biomechanical research, which system integrators use to bound robot force/pressure output for each body region a given application could contact.

Achieving PFL compliance typically involves a combination of:

- **Mechanical design**: Lightweight links, rounded/padded surfaces, back-drivable joints, series elastic actuators, or intrinsically compliant mechanisms that limit peak contact force by design rather than relying solely on control response speed.
- **Force/torque sensing and control**: Joint-torque sensors or external force/torque sensors enabling active compliance (impedance/admittance control) that limits force output and can trigger rapid stop on unexpected contact.
- **Software-limited dynamics**: Velocity and acceleration limits enforced at the control level to bound the kinetic energy (and hence potential impact force) available in any given motion.

$$F_{contact} \leq F_{threshold}(\text{body region}, \text{contact type})$$

**Key Points**

- PFL compliance must be validated empirically (e.g., using calibrated force/pressure measurement devices such as spring-loaded impactors specified for this purpose) at the specific application's operating speed, payload, and end-effector geometry — end-effector geometry substantially affects contact pressure (a sharp/small-area end-effector concentrates force into higher pressure at equivalent force, elevating injury risk) even when raw contact force is compliant with threshold guidance.
- [Inference] "Collaborative robot" as a marketing category does not automatically imply PFL compliance for all payloads, speeds, and end-effector configurations; risk assessment specific to the actual deployed configuration (not the robot's generic rated collaborative status) is required.

---

### Risk Assessment Process

Collaborative robot deployment safety engineering generally follows a structured risk assessment methodology (per ISO 12100 general machinery risk assessment principles, applied to the specific collaborative context):

```mermaid
flowchart LR
    A[Identify Task and Collaborative Mode] --> B[Identify Hazards: crushing, impact, entanglement, etc.]
    B --> C[Estimate Risk: severity x probability x exposure]
    C --> D{Risk Acceptable?}
    D -- No --> E[Apply Risk Reduction: mechanical, control, procedural]
    E --> C
    D -- Yes --> F[Document Residual Risk]
    F --> G[Validate via Testing / Measurement]
    G --> H[Deploy with Documented Safety Case]
```

Hazard categories specific to pHRI, beyond generic industrial robot hazards:

- **Crushing/trapping**: A human body part pinned between the robot and a fixed surface, workpiece, or fixture.
- **Impact**: Unconstrained collision during robot motion.
- **Entanglement**: Loose clothing, hair, or accessories caught by end-effectors or moving joints.
- **Puncture/laceration**: From sharp end-effector geometry or tooling (e.g., grippers, welding tools) even under otherwise-compliant force limits.
- **Ergonomic/cumulative hazards**: Repetitive proximity or handover tasks introducing cumulative strain risk to the human operator, a distinct concern from acute-injury force limiting.

---

### Sensing Technologies for pHRI Safety

| Sensor Type | Role |
| --- | --- |
| Safety-rated LIDAR / laser scanners | Zone monitoring for SSM, often with certified safety-rated output for direct integration into safety-rated stop logic |
| Depth cameras / RGB-D | Human pose and position estimation for finer-grained separation distance computation than simple zone-breach detection |
| Capacitive/tactile robot skin | Direct contact or near-contact sensing over the robot's own body surface, enabling reflexive response even to unanticipated contact points |
| Joint torque sensors | Detecting unexpected external force at the joint level, enabling compliant reaction and safe-stop triggering on unplanned contact |
| Force/torque wrist sensors | End-effector-level force sensing for both safety monitoring and task-level compliant control |

**Key Points**

- Safety-critical sensing paths (those directly triggering a safety-rated stop) typically require certified safety-rated hardware and redundant/diverse sensing architectures per the relevant functional safety standards (e.g., ISO 13849 performance level requirements), distinct from non-safety-rated sensors used purely for task perception.
- Sensor fusion combining zone-based monitoring (coarse, highly reliable) with pose-based fine-grained tracking (higher resolution, potentially less certifiably robust) is a common architectural pattern, with the coarse system providing a safety-rated fallback.

---

### Illustrative Example: Simplified Speed Scaling Logic

```python
def compute_safe_speed(current_separation_m, required_stop_distance_m,
                        nominal_speed, min_speed=0.0):
    """
    Illustrative simplified SSM speed-scaling logic.
    Not a certified safety implementation - illustrates the
    proportional scaling concept only.
    """
    if current_separation_m <= 0:
        return min_speed  # Contact zone - safety-rated stop

    if current_separation_m >= required_stop_distance_m:
        return nominal_speed

    # Linear scaling between stop distance and full nominal speed
    scale = current_separation_m / required_stop_distance_m
    return max(min_speed, nominal_speed * scale)


# Example trace as a human approaches the robot's workspace
required_stop_distance = 1.2  # meters, from ISO/TS 15066-style calculation
for separation in [2.0, 1.2, 0.9, 0.5, 0.1, 0.0]:
    speed = compute_safe_speed(separation, required_stop_distance, nominal_speed=0.5)
    print(f"separation={separation}m -> commanded speed={speed:.3f} m/s")
```

**Output**



```
separation=2.0m -> commanded speed=0.500 m/s
separation=1.2m -> commanded speed=0.500 m/s
separation=0.9m -> commanded speed=0.375 m/s
separation=0.5m -> commanded speed=0.208 m/s
separation=0.1m -> commanded speed=0.042 m/s
separation=0.0m -> commanded speed=0.000 m/s
```

[Inference] This example illustrates the proportional-scaling *concept* underlying SSM; a certified safety implementation requires a rigorously validated stopping-distance model, certified sensing inputs, and compliance verification against the applicable standard rather than a simplified linear scaling function.

---

### Common Failure Modes and Design Pitfalls

- **Treating "cobot" as inherently safe**: A robot marketed as collaborative is only as safe as its specific application-level risk assessment, speed/payload configuration, and end-effector — the base robot's collaborative rating does not transfer automatically to every tool or task mounted on it.
- **Sensor occlusion blind spots**: Fixed-position monitoring sensors can have blind spots where a human can approach undetected; layout and sensor placement must specifically account for realistic approach trajectories and occlusion by fixtures or the robot itself.
- **End-effector force concentration**: A gripper or tool with a small or sharp contact area can exceed pressure thresholds even when the robot's overall force output is within PFL limits — force and pressure limits must both be validated for the specific tooling.
- **Latency underestimation**: SSM calculations that underestimate total system latency (sensor processing, communication, robot control-loop response) produce an inadequate protective separation margin.
- **Neglecting quasi-static/pinning scenarios**: Fixtures, workpieces, or the robot's own structure can create pinning points where a body part cannot recoil from contact; these locations require separate, more conservative risk treatment than open-space contact.

---

### Related Topics

- Shared autonomy and teleoperation
- Human intent recognition and prediction (as an input to predictive separation monitoring)
- Compliant and series-elastic actuator design
- Functional safety standards for industrial control systems (ISO 13849, IEC 61508 lineage)
- Robot skin and tactile sensing technologies
- Risk assessment methodologies for industrial automation (ISO 12100)
- Handover and physical collaboration task design