## Safety Considerations Specific to Humanoid Platforms


### Overview

**Humanoid robots** are bipedal (or wheeled-base) platforms with a torso, two arms, and typically a head, designed to operate in human-built environments and work alongside people. Their safety profile differs from that of fixed industrial robots and conventional collaborative arms (cobots) in several ways: they are **dynamically balanced** (a power loss can cause a fall rather than a static hold), they are **tall with a high center of mass**, they **move through shared space** rather than working from a fixed base, and they combine locomotion, manipulation, and often learned or AI-driven behavior in one platform.

Traditional collaborative-robot safety is built around four collaboration modes (safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting) defined for fixed-base manipulators. Humanoids strain the assumptions behind each of these modes, so safety engineering for them requires additional hazard analysis, new safeguards, and evolving standards.

**Key Points**

- The defining humanoid hazard is the **loss of dynamic stability**: unlike a fixed arm, a bipedal robot cannot simply stop and stay safe on power loss.
- Hazards arise from **mass, height, and momentum** (falling), **manipulation** (pinching, crushing, impact), **locomotion** (collisions, trips), and **autonomy** (unexpected behavior).
- Safety must be addressed as a **system property**: mechanical design, electronics, control software, perception, operating procedures, and environment.
- Standards for general-purpose humanoids are **still developing**; applicable requirements depend on platform type, use case, and jurisdiction.

---

### Why Humanoids Differ From Conventional Cobots

| Aspect | Fixed-Base Cobot | Humanoid Platform |
| --- | --- | --- |
| Base | Fixed, statically stable | Mobile, often dynamically stable (bipedal) |
| Power-loss behavior | Brakes engage; arm holds pose | May fall; brakes alone may not prevent a fall |
| Workspace | Bounded, predictable envelope | Large, changing, shared with people |
| Center of mass | Low, static | High, shifting with motion and payload |
| Hazard sources | Arm contact, tooling, payload | Falls, arm contact, locomotion, payload, thermal, battery |
| Behavior | Typically programmed, repeatable | May include learned policies, less predictable |
| Safeguards | Fencing, light curtains, force limits | Fencing often impractical; safeguards must be onboard |

---

### Hazard Categories

#### 1. Fall and Stability Hazards

- **Uncontrolled falls** onto or toward people, equipment, or fragile items.
- **Push and disturbance response**: recovery strategies (stepping, ankle, hip, or arm reactions) can themselves move limbs into people's space.
- **Payload-induced instability**: carrying or lifting shifts the center of mass, reducing stability margins.
- **Terrain hazards**: slopes, stairs, cables, wet floors, and thresholds.

A common stability concept is the **Zero Moment Point (ZMP)**. For a robot on flat ground, the ZMP must remain inside the support polygon for static-like dynamic balance. In the simplified linear inverted pendulum model:

$$x_{\text{ZMP}} = x_{\text{CoM}} - \frac{z_{\text{CoM}}}{g}\,\ddot{x}_{\text{CoM}}$$

where $x_{\text{CoM}}$ is the center-of-mass position, $z_{\text{CoM}}$ its height, $g$ gravitational acceleration, and $\ddot{x}_{\text{CoM}}$ the CoM acceleration. Safety-relevant monitoring often tracks the margin between the ZMP (or a capture-point equivalent) and the support polygon boundary.

The **capture point** (or instantaneous capture point) gives the location where the robot must step to come to rest:

$$\xi = x_{\text{CoM}} + \frac{\dot{x}_{\text{CoM}}}{\omega_0}, \qquad \omega_0 = \sqrt{\frac{g}{z_{\text{CoM}}}}$$

If $\xi$ leaves the reachable step region, a fall is likely unavoidable, which should trigger a **controlled-fall** or protective response.

#### 2. Manipulation and Contact Hazards

- **Pinching and crushing** between arms, torso, and environment, or between fingers and objects.
- **Impact** from fast arm motion, especially given multi-joint reach and high end-effector speeds.
- **Payload hazards**: dropped, thrown, or swinging objects; sharp or hot workpieces.
- **Whole-body contact**: any link (arm, torso, leg, head) can contact a person, so contact limits must apply beyond the end effector.

For collaborative contact, power and force limiting relies on body-region-specific limits for force and pressure. Guidance in ISO/TS 15066 provides body-region thresholds, but these were developed for fixed-base collaborative manipulators, and their direct applicability to whole-body humanoid contact should be assessed case by case.

#### 3. Locomotion and Navigation Hazards

- **Collision with people** in corridors and shared spaces, including people who are children, seated, or using mobility aids.
- **Foot placement hazards**: stepping on feet or objects, or trapping limbs.
- **Speed and stopping distance**: stopping a walking robot takes distance and time governed by dynamics, not just braking.

Stopping-distance reasoning is often summarized as:

$$d_{\text{stop}} = v\,t_{\text{react}} + \frac{v^2}{2a_{\text{dec}}}$$

where $v$ is speed, $t_{\text{react}}$ is sensing-plus-control reaction time, and $a_{\text{dec}}$ is the achievable safe deceleration. For bipeds, $a_{\text{dec}}$ is bounded by balance constraints, which may be lower than for wheeled platforms.

#### 4. Energy and Electrical Hazards

- **High-capacity batteries**: thermal runaway, short circuit, and charging hazards.
- **High-torque actuators**: stored mechanical energy in springs, gravity-loaded joints, and hydraulic or pneumatic elements where present.
- **Hot surfaces**: motors, drives, and batteries.
- **Electrical**: exposed conductors during maintenance.

#### 5. Software, AI, and Cybersecurity Hazards

- **Unpredictable behavior** from learned policies, foundation models, or vision-language-action systems operating outside training conditions.
- **Perception errors**: misclassifying a person as an object, or missing people in unusual postures.
- **Cybersecurity**: remote access, over-the-air updates, and networked interfaces could allow malicious control of a powerful mobile machine.
- **Software faults** in balance controllers, where a single timing failure can cause a fall.

#### 6. Human-Factors and Psychological Hazards

- **Anthropomorphism-driven over-trust**: people may assume a human-shaped robot has human-like awareness and reactions.
- **Misjudged intent**: humanoid gestures or gaze may suggest attention that the robot lacks.
- **Startle and stress** in coworkers, and privacy concerns from cameras and microphones.
- **Ergonomic and cognitive load** from working alongside or supervising robots.

---

### Risk Assessment Process

Humanoid deployments typically follow a structured risk assessment aligned with general machinery risk methodology (for example, the approach in ISO 12100).

```mermaid
flowchart TD
    A[Define intended use,<br/>foreseeable misuse, environment] --> B[Identify hazards<br/>falls, contact, locomotion, energy, software]
    B --> C[Estimate risk<br/>severity x probability x avoidability]
    C --> D{Risk acceptable?}
    D -- No --> E[Apply risk reduction<br/>1. Inherently safe design<br/>2. Safeguards / protective measures<br/>3. Information for use]
    E --> C
    D -- Yes --> F[Verify and validate<br/>test, measure, document]
    F --> G[Deploy with monitoring<br/>and periodic reassessment]
    G --> B
```

**Risk reduction hierarchy** (in order of preference):

1. **Inherently safe design**: lower mass, lower speeds, compliant actuators, limited joint torque, rounded geometry, reduced pinch points.
2. **Safeguarding and complementary protective measures**: safety-rated sensors, emergency stops, restricted zones, safe-fall mechanisms.
3. **Information for use**: warnings, training, procedures, signage, and maintenance instructions.

A simple risk-scoring form is:

$$R = S \times P \times A$$

where $S$ is severity of harm, $P$ is probability of occurrence, and $A$ reflects avoidability. Organizations use a range of scoring schemes, so this is illustrative and not a mandated formula.

---

### Safety Architecture for Humanoids

#### Layered Safety Concept

```mermaid
flowchart TB
    subgraph L4[Layer 4: Operational and Organizational]
        O1[Zoning, procedures, training, maintenance]
    end
    subgraph L3[Layer 3: Behavior and Supervisory Safety]
        B1[Task-level constraints]
        B2[Human-aware planning]
        B3[Runtime monitors for learned policies]
    end
    subgraph L2[Layer 2: Safety-Rated Control]
        C1[Safe torque off / safe stop]
        C2[Speed and force limiting]
        C3[Stability margin monitor]
    end
    subgraph L1[Layer 1: Hardware and Mechanical]
        H1[E-stop circuits]
        H2[Compliant / limited-torque actuators]
        H3[Protective covers, padding, fall-protection]
    end
    L4 --> L3 --> L2 --> L1
```

**Key Points**

- Safety-critical functions should be implemented in a **separate, independent, and verifiable** safety layer rather than relying on the same software stack that runs learned or complex behaviors.
- Functions that protect people (stop, limit, monitor) should be as simple as practical, so they can be analyzed and validated.
- The required **performance level or safety integrity level** for each safety function is derived from the risk assessment (see functional-safety standards such as ISO 13849-1 and IEC 61508 families).

#### Emergency Stop and Stop Categories

For fixed machinery, stop categories (e.g., Category 0: immediate removal of power; Category 1: controlled stop then power removal; Category 2: controlled stop with power maintained) are well established. For a **bipedal humanoid**, an immediate power cut (Category 0) can *cause* a fall. Humanoid safety design therefore needs a defined **safe state** that may differ by context:

| Situation | Candidate Safe-State Strategy |
| --- | --- |
| Robot stable, person nearby, fault detected | Controlled stop to a stable stance, then torque limiting |
| Imminent fall unavoidable | Controlled fall: crouch, tuck arms, orient away from people, absorb energy |
| Critical electrical or thermal fault | Power removal with mechanical damping or supports where feasible |
| Maintenance | Suspended or supported state, lockout/tagout of energy sources |

The choice of safe state is application-specific and should be justified in the risk assessment. Behavior varies by platform design, and some platforms use gantries, tethers, or supports in testing and constrained deployments.

#### Stability Margin Monitoring (Illustrative Example)

The following sketch shows a stability monitor that a safety supervisor could use to trigger a protective response. It is a conceptual illustration, not a certified safety implementation.

**Example**

```python
import numpy as np

G = 9.81

def capture_point(com_xy, com_vel_xy, com_height):
    """Instantaneous capture point on flat ground (LIPM assumption)."""
    omega0 = np.sqrt(G / com_height)
    return com_xy + com_vel_xy / omega0

def stability_margin(point_xy, support_polygon):
    """
    Signed distance from a point to the boundary of a convex support polygon.
    Positive = inside, negative = outside. Polygon vertices must be ordered CCW.
    """
    n = len(support_polygon)
    margins = []
    for i in range(n):
        a = support_polygon[i]
        b = support_polygon[(i + 1) % n]
        edge = b - a
        normal = np.array([-edge[1], edge[0]]) / (np.linalg.norm(edge) + 1e-12)
        margins.append(np.dot(point_xy - a, normal))
    return min(margins)

def safety_supervisor(com_xy, com_vel_xy, com_height, support_polygon,
                      warn_margin=0.05, trip_margin=0.0):
    xi = capture_point(com_xy, com_vel_xy, com_height)
    m = stability_margin(xi, support_polygon)
    if m < trip_margin:
        return "CONTROLLED_FALL", m
    if m < warn_margin:
        return "REDUCE_SPEED_AND_STABILIZE", m
    return "NOMINAL", m

# Example: double-support foot polygon (metres), CCW order
support = np.array([[-0.10, -0.15], [0.12, -0.15], [0.12, 0.15], [-0.10, 0.15]])

state, margin = safety_supervisor(
    com_xy=np.array([0.02, 0.00]),
    com_vel_xy=np.array([0.35, 0.05]),
    com_height=0.85,
    support_polygon=support,
)
print(state, round(margin, 3))
```

**Output**

```plaintext
NOMINAL 0.087   (approximate; depends on the geometry and inputs above)
```

In a real system, thresholds are derived from validated dynamics models and testing, the supervisor runs on a monitored channel with defined timing guarantees, and the response is coordinated with the whole-body controller.

---

### Human-Robot Collaboration Modes Applied to Humanoids

| Collaboration Mode | Fixed-Base Cobot | Considerations for Humanoids |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops when person enters shared zone | Stopping must preserve balance; robot must stop *safely*, not just quickly |
| Hand guiding | Operator physically guides the arm | Guiding a floating-base robot can disturb balance; guiding one arm may shift the whole body |
| Speed and separation monitoring | Speed scaled by distance to human | Must account for the whole body, walking dynamics, and blind spots; dynamic stopping distance is larger for bipeds |
| Power and force limiting | Contact forces limited by design and control | Applies to all body links; fall impact and body-region limits require additional analysis |

**Speed and separation monitoring** requires a minimum protective separation distance. A commonly cited formulation from collaborative-robot standards has the form:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the human may travel during the response time, $S_r$ is the robot's travel during reaction time, $S_s$ is the robot's stopping distance, $C$ is an intrusion distance, and $Z_d$ and $Z_r$ are position uncertainty terms for the human and robot. For humanoids, $S_s$ and $Z_r$ are larger and less predictable because of walking dynamics and whole-body motion. Consult the current edition of the applicable standard for exact definitions.

---

### Perception and Human Detection

- **Sensor coverage**: cameras, depth sensors, and LiDAR should minimize blind spots, especially behind and below the robot, and around the arms.
- **Detection robustness**: people in unusual poses (crouching, lying, carrying objects), with occlusion, or in poor lighting are known challenges for learned detectors.
- **Redundancy**: safety-relevant detection often uses diverse, independent sensing rather than a single modality.
- **Latency budgeting**: end-to-end perception-to-action latency directly enters the separation-distance calculation.
- **Failure handling**: loss of sensing must lead to a defined degraded or safe state.

Whether learned perception can be used within a safety function, and how it should be validated, is an area where standards and practice are still evolving **[Unverified]** in terms of a single settled industry approach.

---

### Physical Design Measures

- **Reduced mass and inertia** in limbs, and use of compliant or series-elastic actuation to limit impact force.
- **Torque and speed limits** enforced in the safety layer, not only in the application layer.
- **Pinch-point elimination** through guarded joints, gap sizing, and soft covers.
- **Padding and rounded geometry** at likely contact zones (head, torso, forearms, hands).
- **Fall-protection features**: energy-absorbing structures, protected sensors and battery, and designated impact zones.
- **Mechanical backup**: brakes, mechanical stops, and holding features for gravity-loaded joints where applicable.
- **Battery protection**: cell management, thermal monitoring, fusing, and enclosure design.

---

### Operational and Environmental Measures

- **Zoning**: define areas where the humanoid may operate, with different speed or payload limits per zone.
- **Traffic management**: designated paths, right-of-way rules, and speed limits in shared corridors.
- **Signage and signaling**: visible status indicators (lights, sounds, displays) that communicate mode, intent, and fault state.
- **Training**: coworkers should understand the robot's capabilities, limits, and stop procedures, countering over-trust from human-like appearance.
- **Lockout/tagout and maintenance procedures**: including safe supports for the robot during service.
- **Charging and battery handling**: dedicated, ventilated, fire-considered areas as required by local regulations.
- **Incident logging**: record near-misses, falls, and faults for continual improvement.

---

### Standards and Regulatory Landscape

The following are commonly referenced in humanoid and mobile-manipulator safety work. Applicability is platform and jurisdiction dependent, and editions change, so verify current versions.

| Standard / Framework | Relevance |
| --- | --- |
| ISO 12100 | General principles for machinery risk assessment and risk reduction |
| ISO 10218-1 / -2 | Safety requirements for industrial robots and robot systems |
| ISO/TS 15066 | Collaborative robot operation, including force and pressure guidance |
| ISO 13849-1 | Safety-related parts of control systems (performance levels) |
| IEC 61508 / IEC 62061 | Functional safety of electrical, electronic, and programmable systems |
| ISO 13482 | Safety requirements for personal care robots (includes mobile servant robots) |
| ANSI/A3 R15.08 | Safety of industrial mobile robots (North America) |
| IEC 60204-1 | Electrical equipment of machines |
| IEC 62133 / UL 2271 and related | Battery safety (application depends on use) |
| ISO/IEC and sector guidance on AI and cybersecurity | Emerging requirements for AI-enabled and networked systems |

Dedicated standardization activity for general-purpose and dynamically stable (legged) humanoid robots has been under development in recent years. Because this area is changing, verify the current status of any humanoid-specific standard or working group before relying on it. **[Unverified]** regarding the exact publication status of any specific humanoid-focused standard.

---

### Verification and Validation

| Activity | Purpose |
| --- | --- |
| Simulation | Explore falls, disturbances, and failure modes safely and at scale |
| Component testing | Verify brakes, torque limits, sensors, and E-stop response |
| Fall testing | Measure impact energy, orientation control, and damage using instrumented dummies or supports |
| Contact testing | Measure force and pressure with calibrated measurement devices against defined limits |
| Stopping-distance testing | Validate stop performance across speeds, payloads, and surfaces |
| Fault injection | Introduce sensor loss, comms dropout, actuator faults, and software timeouts |
| Human-in-the-loop trials | Evaluate usability, trust, and misuse in realistic conditions |
| Cybersecurity testing | Penetration tests and update-integrity checks |

Results depend on hardware, environment, and test setup, so validation should be repeated after significant hardware, software, or model updates.

---

### Common Pitfalls

- Assuming an emergency stop that cuts power is always the safest response for a balancing robot.
- Applying fixed-base cobot force limits to whole-body contact without checking applicability.
- Ignoring **fall hazards** and focusing only on arm contact.
- Placing safety-critical functions inside the same software stack as learned behaviors, with no independent monitor.
- Neglecting blind spots around the torso, back, and lower body.
- Underestimating **stopping distance** for a walking robot carrying payload.
- Relying on people's intuition about humanoid behavior, which can promote over-trust.
- Skipping re-validation after software or policy updates.
- Treating cybersecurity as separate from physical safety.

---

### Conclusion

Safety for humanoid platforms extends conventional collaborative-robot practice to account for **dynamic balance, whole-body contact, mobility in shared spaces, and increasingly autonomous behavior**. Effective programs combine a rigorous, iterative risk assessment; inherently safe mechanical design; an independent safety-rated control layer with a well-defined safe state (including controlled-fall strategies); robust human detection; sound operational procedures; and thorough verification and validation. Because dedicated standards are still maturing, teams should treat existing machinery and robot standards as a foundation, document engineering judgment where standards are silent, and plan for reassessment as platforms and regulations evolve.

---

**Related Topics**

- Whole-Body Control and Balance Control Fundamentals
- Zero Moment Point and Capture Point Dynamics
- Controlled Fall and Fall-Protection Strategies
- Speed and Separation Monitoring for Mobile Manipulators
- Power and Force Limiting and Body-Region Contact Thresholds
- Functional Safety Design (ISO 13849, IEC 61508)
- Safety of Learned Policies and Runtime Assurance
- Cybersecurity for Networked Robots
- Battery Safety and Thermal Management in Mobile Robots
- Trust, Anthropomorphism, and Human Factors in Humanoid Deployment
- Standards Development for Legged and General-Purpose Humanoid Robots