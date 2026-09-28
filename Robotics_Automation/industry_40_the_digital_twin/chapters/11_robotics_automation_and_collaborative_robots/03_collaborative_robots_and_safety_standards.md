## Collaborative Robots and Safety Standards


### Overview

Collaborative robots (cobots) are industrial robots specifically designed to operate in direct physical proximity to, or in physical contact with, human workers without the traditional protective barriers (fencing, light curtains) required for conventional industrial robots. Their safe operation is governed by a specific set of international standards defining collaborative operation modes, force/pressure limits, and risk assessment methodology distinct from standard industrial robot safety frameworks.

**Key Points**

- Collaborative operation is defined by four distinct modes under ISO/TS 15066, not a single "cobot" category
- Cobots are not inherently safe by virtue of being marketed as cobots — safety is established through mandatory application-specific risk assessment
- ISO 10218 (Parts 1 and 2) governs industrial robot safety generally; ISO/TS 15066 provides the collaborative-specific technical specification that supplements it
- Force and pressure limits for Power and Force Limiting mode are body-region-specific, not uniform across the human body

### Regulatory Framework Hierarchy

```mermaid
flowchart TD
    A[ISO 10218-1: Robot Manufacturer Requirements] --> C[Collaborative Robot Safety Framework]
    B[ISO 10218-2: Robot System Integrator Requirements] --> C
    C --> D[ISO/TS 15066: Collaborative Robot Technical Specification]
    D --> E[Application-Specific Risk Assessment]
    E --> F[ISO 12100: General Machinery Risk Assessment Methodology]
    E --> G[Selected Collaborative Operation Mode]
```

[Confirmed] ISO 10218 is published in two parts: Part 1 addresses requirements for robot manufacturers, while Part 2 addresses requirements for robot system integrators, and together these standards establish the general safety requirements for industrial robots, with ISO/TS 15066 providing supplementary technical specification specifically for collaborative robot applications.

### The Four Collaborative Operation Modes

ISO/TS 15066 defines four distinct methods by which a robot system can achieve collaborative operation. These are not mutually exclusive design philosophies but specific technical mechanisms, and a single robot cell may combine multiple modes across different phases of operation.

| Mode | Mechanism | Typical Use Case |
| --- | --- | --- |
| Safety-Rated Monitored Stop | Robot stops completely when a human enters the collaborative workspace; resumes only after the human exits and re-initiation is triggered | Tasks with periodic human intervention (e.g., part loading) where continuous simultaneous motion is not required |
| Hand Guiding | Operator directly manipulates the robot's end-effector via a hand-operated device to control motion, typically at reduced speed | Teaching/programming by demonstration; low-volume, high-mix assembly |
| Speed and Separation Monitoring (SSM) | Robot dynamically adjusts speed based on real-time measured distance to the nearest human, per a protective separation distance calculation | Applications requiring the robot to remain in motion while humans move through or near the workspace |
| Power and Force Limiting (PFL) | Robot's inherent design (compliant joints, rounded surfaces, limited motor torque) or active control limits contact force/pressure below injury thresholds, permitting direct contact | Direct human-robot physical collaboration on a shared task |

```mermaid
flowchart LR
    A[Human Enters Workspace] --> B{Which Collaborative Mode?}
    B -->|Safety-Rated Monitored Stop| C[Robot Halts Completely]
    B -->|Hand Guiding| D[Robot Moves Only via Direct Operator Manipulation]
    B -->|Speed and Separation Monitoring| E[Robot Speed Scales Inversely with Measured Human Distance]
    B -->|Power and Force Limiting| F[Robot Continues; Contact Force Constrained Below Injury Threshold]
```

[Inference] Because Power and Force Limiting is the only mode among the four that permits sustained, intentional physical contact between robot and human during normal operation, it is generally the mode most closely associated with the popular conception of "cobots," even though the other three modes are equally valid collaborative configurations under the standard and are often used for robots that are mechanically identical to conventional industrial robots operating with modified control strategies.

### Speed and Separation Monitoring: Protective Separation Distance

SSM requires continuous calculation of a minimum protective separation distance between the robot and the nearest human, based on the relative speeds of both parties and system response characteristics.

$$S = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the human contribution to separation distance (based on human approach speed), $S_r$ is the robot's stopping distance contribution, $S_s$ is the distance covered during system reaction time, $C$ is an intrusion distance allowance, and $Z_d$/$Z_r$ are position uncertainty allowances for the detection system and robot respectively.

[Confirmed] ISO/TS 15066 provides a formula for calculating the protective separation distance in Speed and Separation Monitoring applications, accounting for the combined effects of human and robot movement, system reaction time, and measurement uncertainty, ensuring the robot can either stop or reduce speed before a hazardous contact event occurs.

**Example** conceptual SSM control logic:

```python
def compute_required_robot_speed(measured_distance, protective_distance_at_full_speed,
                                    protective_distance_at_stop, max_speed):
    """
    Simplified SSM speed-scaling logic: robot speed scales down
    as measured human distance decreases, reaching zero at the
    minimum protective distance.
    """
    if measured_distance <= protective_distance_at_stop:
        return 0.0  # Safety-rated stop triggered
    elif measured_distance >= protective_distance_at_full_speed:
        return max_speed
    else:
        # Linear interpolation between stop and full-speed distances
        fraction = (measured_distance - protective_distance_at_stop) / (
            protective_distance_at_full_speed - protective_distance_at_stop
        )
        return max_speed * fraction
```

[Unverified] Real-world SSM implementations typically use sensor systems such as safety-rated laser scanners, 3D vision systems, or capacitive/radar-based presence sensing, and the specific detection technology's accuracy and response time directly affect the calculated protective separation distance; system designers should validate actual sensor performance characteristics against the manufacturer's certified specifications rather than assuming ideal detection.

### Power and Force Limiting: Biomechanical Limits

PFL mode relies on body-region-specific force and pressure thresholds established through biomechanical research, below which the risk of injury from robot contact is considered acceptable.

| Body Region Category | Example Regions | Relative Sensitivity |
| --- | --- | --- |
| Skull/Forehead | Head, face | High sensitivity — low force/pressure thresholds |
| Face | Nose, cheek | High sensitivity |
| Neck | Front and sides of neck | Very high sensitivity — among the most restrictive thresholds |
| Back/Shoulders | Upper torso, shoulders | Moderate sensitivity |
| Chest | Sternum region | Moderate sensitivity |
| Abdomen | Soft tissue abdominal region | Moderate sensitivity |
| Pelvis | Hip region | Moderate sensitivity |
| Upper/Lower Arms | Arm segments away from joints | Lower sensitivity — higher thresholds |
| Hands/Fingers | Hands, fingers | Variable; specific thresholds for crushing vs. transient contact |

[Confirmed] ISO/TS 15066 provides biomechanical limit values for both quasi-static contact (where a body part is trapped or clamped) and transient contact (brief, unconstrained impact), specified separately for different regions of the human body, reflecting the varying pain and injury tolerance of different anatomical structures.

$$p_{\text{max}} = \frac{F_{\text{max}}}{A_{\text{contact}}}$$

Pressure ($p$) is a function of both the contact force ($F$) and the contact area ($A$) — a critical design implication being that end-effector and robot surface geometry (rounded vs. sharp, contact area of tooling) directly affects whether a given force transfer remains within the permitted pressure threshold for a given body region.

[Inference] Because pressure thresholds depend on contact area as well as force, two robots exerting identical force at the point of contact can produce very different injury risk outcomes depending on end-effector geometry, which is why PFL risk assessment must evaluate the actual tooling and end-effector design in the specific application, not merely the robot arm's rated force limits in isolation.

### Risk Assessment Process for Collaborative Applications

```mermaid
flowchart TD
    A[Define Application Task and Workspace] --> B[Identify Hazards: ISO 12100 Methodology]
    B --> C[Determine Risk Level per Hazard]
    C --> D{Risk Acceptable?}
    D -->|No| E[Select Collaborative Mode or Risk Reduction Measure]
    E --> F[Apply Mode-Specific Requirements: SSM distance calc, PFL force verification, etc.]
    F --> G[Re-assess Residual Risk]
    G --> D
    D -->|Yes| H[Document Risk Assessment]
    H --> I[Validate via Testing/Measurement]
    I --> J[Deploy with Documented Safety Case]
```

**Key Points**

- Risk assessment must be application-specific: the same physical robot hardware can be certified for collaborative use in one task configuration and require full guarding in another, depending on end-effector, workpiece, and task geometry
- Residual risk after applying a collaborative mode must still be formally evaluated and documented — collaborative operation reduces but does not eliminate risk
- Testing/validation, such as force/pressure measurement using calibrated biofidelic measurement devices, is required to confirm that PFL configurations remain within ISO/TS 15066 thresholds under actual operating conditions, not merely theoretical calculation

[Confirmed] ISO 12100 establishes the general principles and methodology for risk assessment and risk reduction of machinery, providing the overarching framework within which robot-specific standards such as ISO 10218 and ISO/TS 15066 are applied.

### Cobot vs. Conventional Industrial Robot: Comparative Table

| Dimension | Conventional Industrial Robot | Collaborative Robot (Application-Dependent) |
| --- | --- | --- |
| Physical Barriers | Typically required (fencing, light curtains) | May be reduced or eliminated depending on collaborative mode and risk assessment outcome |
| Operating Speed | Generally higher, unconstrained by human proximity | Often reduced near humans (SSM) or limited by design (PFL) |
| Payload Capacity | Generally higher | Often lower, particularly for PFL-capable designs, due to compliance/force-limiting design trade-offs |
| Force/Torque Sensing | Not always required | Frequently integrated (joint torque sensors, skin-based sensing) to support force limiting |
| Certification Path | ISO 10218 | ISO 10218 + ISO/TS 15066 + application-specific risk assessment |

[Inference] The lower typical payload capacity observed in many PFL-designed cobots is not an inherent limitation of collaborative robotics as a category, but rather a common engineering trade-off in current commercial products, since compliant joint mechanisms and lower-torque actuators that support inherent force limiting tend to also constrain achievable payload, meaning higher-payload collaborative applications more often rely on SSM or safety-rated monitored stop modes rather than PFL.

### Common Implementation Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Treating "cobot-branded" hardware as inherently safe | Assuming a robot marketed as collaborative requires no further risk assessment | Perform full ISO 12100/ISO 10218/ISO TS 15066 risk assessment for every specific application configuration |
| Ignoring end-effector/tooling contribution to risk | Evaluating only the robot arm's rated force limits, not the actual tooling geometry and payload | Include end-effector and workpiece geometry explicitly in pressure/force calculations |
| Static risk assessment for dynamic tasks | Assessing risk once without accounting for task or tooling changes over the robot's operational life | Re-assess risk when task, tooling, payload, or workspace layout changes |
| Insufficient sensor validation for SSM | Assuming nominal sensor specifications without field validation | Validate actual detection latency and accuracy of presence-sensing hardware under real operating conditions |

### Implementation Checklist for Collaborative Robot Deployment

**Next Steps**

- Conduct a full ISO 12100-based risk assessment specific to the intended task, workspace, tooling, and payload configuration
- Determine which of the four ISO/TS 15066 collaborative modes (or combination) is appropriate for each phase of the application
- For PFL applications, verify contact force and pressure against ISO/TS 15066 body-region-specific biomechanical limits using the actual end-effector and payload, not generic robot specifications
- For SSM applications, calculate the protective separation distance using validated sensor system performance characteristics, not idealized assumptions
- Document the complete risk assessment, mode selection rationale, and validation testing results as part of the safety case
- Establish a re-assessment trigger policy for any change to task, tooling, payload, or workspace layout following initial deployment

**Related Topics**

- ISO 12100 general machinery risk assessment methodology
- Safety-rated sensor technologies for presence detection (laser scanners, 3D vision, capacitive sensing)
- Torque and force sensing technologies in cobot joint design
- Human factors and ergonomics in human-robot collaborative task design
- Functional safety of robot control systems (IEC 61508 as applied to robotics)
- Digital twin simulation for pre-deployment collaborative workspace validation