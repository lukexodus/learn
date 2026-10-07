## Safety zone and collision-avoidance simulation with humans


### Conceptual Foundations

Safety-zone and collision-avoidance simulation is the discipline of modeling, in a digital twin or physics simulator, the dynamic safety envelopes, separation distances, and stop/slowdown behaviors that a robot must exhibit around humans, so that safety-rated behavior can be validated and tuned before deployment on physical hardware. Unlike social navigation (which optimizes for perceived comfort and politeness), safety-zone simulation is fundamentally a **risk-reduction and compliance** problem: its outputs must be traceable to a formal risk assessment and, in industrial/collaborative contexts, to specific normative requirements.

The dominant normative reference for industrial human-robot collaboration is **ISO 10218-1/-2** (robot and robot-system safety requirements) together with the technical specification **ISO/TS 15066**, which formalizes four collaborative operation modes:

1. **Safety-rated monitored stop (SRMS)** — the robot halts completely whenever a human is present in the collaborative workspace.
2. **Hand guiding** — the robot moves only under direct operator control via an end-effector-mounted control device.
3. **Speed and Separation Monitoring (SSM)** — the robot continuously modulates speed based on the measured separation distance to the nearest human, with a protective stop triggered if the minimum separation distance is violated.
4. **Power and Force Limiting (PFL)** — the robot's inherent design or active control limits contact forces/pressures below body-region-specific pain-onset thresholds established from biomechanical study data (the Mainz pain-onset dataset covering 29 body regions), so that even direct contact remains within a tolerable injury severity.

Simulation exists to validate all four modes computationally: SSM and PFL in particular require continuous distance/force computation across a robot's full-body geometry, which is impractical to tune purely through physical trial and error given the safety stakes involved.

### Speed and Separation Monitoring (SSM) — Simulation Model

SSM simulation centers on computing, at every control cycle, a **minimum protective separation distance** $S_p$ that the robot must maintain from the nearest detected human. ISO/TS 15066's canonical formulation composes this distance from robot and human motion terms plus system reaction/uncertainty terms:

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

where:

- $S_h$ — distance the human could travel toward the robot during the system's reaction time, typically approximated using a bounded human walking/reaching speed (commonly 1.6 m/s per ISO/TS 15066 defaults).
- $S_r$ — distance the robot travels during its own reaction time before a commanded stop takes effect.
- $S_s$ — the robot's stopping distance once braking begins (a function of current speed, deceleration profile, and payload/inertia).
- $C$ — an intrusion/uncertainty term accounting for the sensing system's spatial resolution.
- $Z_d, Z_r$ — position uncertainty of the human detection system and the robot's own position uncertainty respectively.

A simulator implementing SSM must therefore couple: (a) a human motion/detection model producing $S_h$-relevant velocity bounds, (b) an accurate robot dynamics/braking model for $S_r + S_s$, and (c) sensor-noise modeling for $C, Z_d, Z_r$. In simulation, the robot's commanded velocity at each timestep is scaled (often linearly or piecewise) as a function of current measured separation $d(t)$ relative to $S_p$:

$$v_{cmd}(t) = \begin{cases} v_{max} & d(t) \geq S_p + \Delta \\ v_{max}\cdot\dfrac{d(t) - S_p}{\Delta} & S_p \leq d(t) < S_p+\Delta \\ 0 & d(t) < S_p \end{cases}$$

This produces the characteristic decelerate-as-approach, protective-stop-at-violation behavior mandated by ISO 10218-1 clause 5.10.4. Combined SSM+PFL strategies (as formalized in later research building on ISO/TS 15066) further scale robot velocity based on the *biomechanical limit* of whichever body region contact would occur with, rather than a single fixed threshold, allowing higher productivity where contact severity would be low.

### Power and Force Limiting (PFL) — Simulation Model

PFL simulation validates that, *if* contact occurs, transferred energy stays under pain-onset/injury thresholds for the specific body region involved. This requires:

- A **biomechanical contact model** mapping robot end-effector mass, velocity, and effective contact geometry (sharp vs. blunt, contact area) to peak contact force/pressure, commonly via quasi-static and transient contact formulas from ISO/TS 15066 Annex A, which differentiate between transient (impact) and quasi-static (clamping) contact events.
- A **body-region threshold table** (pain-onset force/pressure limits per body region — e.g., skull, face, hand, forearm) against which simulated peak values are checked.
- A **maximum permissible robot speed** derived by inverting the contact-force model for the most sensitive relevant body region in the interaction envelope, then constraining the robot's motion planner/controller to that speed limit whenever within reach of that body region.

[Inference] Because PFL thresholds vary substantially by body region and end-effector geometry, most simulation pipelines evaluate PFL compliance per-link and per-tool configuration rather than as a single robot-wide speed cap, since a wrist-mounted gripper and a shoulder joint present very different effective mass and contact geometry to a human collaborator.

### Simulation Architecture

A safety-zone/collision-avoidance simulation pipeline typically layers as follows:

```mermaid
flowchart TD
    A[Robot Kinematic/Dynamic Model] --> B[Full-Body Collision Geometry]
    C[Human Motion Model] --> D[Human Body Segment Geometry]
    B --> E[Continuous Distance Computation]
    D --> E
    E --> F{Distance vs S_p}
    F -->|Above threshold| G[Full Speed Operation]
    F -->|Within slowdown band| H[Speed Scaling - SSM]
    F -->|Below S_p| I[Protective Stop]
    B --> J[Contact Force Estimation - PFL]
    J --> K{Force vs Body-Region Threshold}
    K -->|Exceeds| L[Speed/Force Constraint Applied]
    E --> M[Metrics Logger: min distance, stop events, near-misses]
    H --> M
    I --> M
```

The **continuous distance computation** block is the engineering core of most simulators in this domain: it must compute minimum Euclidean distance between the robot's full swept-volume geometry (often approximated with capsules or convex hulls per link for tractable real-time computation) and a dynamically updated human skeleton/body-segment representation, at controller-rate frequency (commonly 100 Hz–1 kHz in industrial contexts, lower in research simulators).

### Simulation Tooling and Environments

| Tool/Approach | Domain | Role in Safety Simulation |
| --- | --- | --- |
| NIST SSM reference implementation | Industrial SSM | Prototype system using laser scanners to measure human position/velocity in the robot workspace and compute safe separation distance in real time; historically used to validate SSM methodology during ISO/TS 15066 development. |
| Physics engines (MuJoCo, PyBullet, NVIDIA Isaac Sim) | General robotics simulation | Provide accurate rigid-body dynamics, contact/collision detection, and articulated robot models used as the substrate for custom safety-zone logic layered on top. |
| Gazebo/ROS costmap + safety-zone plugins | Mobile robot safety | Encode dynamic safety envelopes as costmap layers that scale with robot velocity, analogous to SSM but for mobile platforms rather than fixed-base manipulators. |
| Digital twin platforms (industrial) | Cell-level validation | Combine CAD-accurate robot/cell geometry with simulated or replayed human motion-capture data to validate SSM/PFL compliance across an entire work-cell layout before commissioning. |

### Practical Example — SSM Distance-Based Speed Scaling in Python

```python
import numpy as np

class SSMController:
    def __init__(self, v_max=1.0, s_stop=0.15, s_slow_start=0.60):
        """
        v_max: maximum commanded robot speed (m/s)
        s_stop: protective stop distance S_p (m) -- from ISO/TS 15066 formula
        s_slow_start: distance at which slowdown begins (m)
        """
        self.v_max = v_max
        self.s_stop = s_stop
        self.s_slow_start = s_slow_start

    def compute_command_velocity(self, min_separation_distance: float) -> float:
        d = min_separation_distance
        if d >= self.s_slow_start:
            return self.v_max
        elif d <= self.s_stop:
            return 0.0  # protective stop
        else:
            # linear scaling in the slowdown band
            frac = (d - self.s_stop) / (self.s_slow_start - self.s_stop)
            return self.v_max * frac

def min_capsule_distance(p1, p2, r1, r2, q1, q2, r_human):
    """
    Approximate min distance between a robot-link capsule (p1-p2, radius r1)
    and a human-segment capsule (q1-q2, radius r_human), simplified to
    endpoint-based bounding for illustration; production systems use full
    segment-to-segment closest point computation.
    """
    pts_robot = np.array([p1, p2])
    pts_human = np.array([q1, q2])
    dists = np.linalg.norm(pts_robot[:, None, :] - pts_human[None, :, :], axis=-1)
    return np.min(dists) - r1 - r_human

# Simulation tick example
ssm = SSMController(v_max=1.2, s_stop=0.15, s_slow_start=0.6)
d_min = min_capsule_distance(
    p1=np.array([0.5, 0.0, 1.0]), p2=np.array([0.7, 0.0, 1.0]), r1=0.05,
    q1=np.array([0.9, 0.0, 1.0]), q2=np.array([0.9, 0.0, 1.6]), r_human=0.2
)
v_cmd = ssm.compute_command_velocity(d_min)
```

This pattern — per-tick minimum-distance query feeding a speed-scaling controller — is the simulation-side analogue of the sensor-driven SSM system described in ISO/TS 15066 reference implementations, and is directly extensible to a per-link/per-body-region evaluation for combined SSM+PFL strategies.

### Safety Envelope Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<title>Safety Envelope Geometry (svg_diagram)</title>
<rect x="0" y="0" width="500" height="300" fill="#ffffff" />
<circle cx="150" cy="150" r="20" fill="#34495e" />
<text x="150" y="185" font-size="11" text-anchor="middle" fill="#2c3e50">Robot end-effector</text>
<circle cx="150" cy="150" r="60" fill="none" stroke="#e74c3c" stroke-width="2" stroke-dasharray="4 3" />
<text x="150" y="95" font-size="10" text-anchor="middle" fill="#c0392b">S_p (protective stop)</text>
<circle cx="150" cy="150" r="120" fill="none" stroke="#e67e22" stroke-width="2" stroke-dasharray="6 4" />
<text x="150" y="20" font-size="10" text-anchor="middle" fill="#af601a">Slowdown band start</text>
<circle cx="380" cy="150" r="18" fill="#2980b9" />
<line x1="380" y1="168" x2="380" y2="230" stroke="#2980b9" stroke-width="6" stroke-linecap="round" />
<line x1="365" y1="185" x2="380" y2="168" stroke="#2980b9" stroke-width="5" stroke-linecap="round" />
<line x1="395" y1="185" x2="380" y2="168" stroke="#2980b9" stroke-width="5" stroke-linecap="round" />
<text x="380" y="255" font-size="11" text-anchor="middle" fill="#2c3e50">Human operator</text>
<line x1="170" y1="150" x2="362" y2="150" stroke="#7f8c8d" stroke-width="1" stroke-dasharray="2 2" />
<text x="270" y="140" font-size="10" text-anchor="middle" fill="#7f8c8d">measured separation d(t)</text>
</svg>

### Validation Metrics for Safety Simulation

- **Minimum observed separation distance** across a scenario run, compared against the computed $S_p$ threshold at each timestep.
- **Protective stop count/frequency** — excessive stops indicate an overly conservative or poorly tuned SSM parameterization degrading productivity.
- **Peak estimated contact force/pressure** per body region under worst-case simulated contact, compared against ISO/TS 15066 Annex A biomechanical thresholds.
- **Reaction-time budget verification** — confirming $S_r$ (robot reaction distance) assumptions used in the $S_p$ formula match actual measured controller/actuator latency in the simulated or real system.
- **False-stop / missed-detection rate** when sensor-noise models are included, relevant for validating the detection-system contribution ($Z_d$) to the separation-distance formula.

[Unverified] Specific numeric defaults (e.g., 1.6 m/s human speed, particular deceleration profiles) vary by jurisdiction, risk assessment outcome, and specific ISO/TS 15066 edition in force; simulation parameterizations should be validated against the current applicable standard revision and the system's own documented risk assessment rather than treated as fixed constants.

**Related Topics:**

- Full risk assessment methodology under ISO 12100 as the basis for selecting SSM vs. PFL vs. SRMS
- Sensor fusion for human detection (LiDAR, depth cameras, capacitive skin) feeding separation-distance computation
- Digital-twin-based commissioning of collaborative work-cell layouts
- Capsule/hull-based collision geometry approximation for real-time distance queries
- Functional safety certification (IEC 61508 / ISO 13849) of the simulated control logic
- Sim-to-real validation of SSM/PFL parameters against physical safety-rated hardware