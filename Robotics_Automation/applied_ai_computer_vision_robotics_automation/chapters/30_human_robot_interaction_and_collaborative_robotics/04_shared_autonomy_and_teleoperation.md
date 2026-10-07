## Shared Autonomy and Teleoperation


### Overview

Shared autonomy and teleoperation address the spectrum of control arrangements between a human operator and a robot's own autonomous decision-making, ranging from **direct teleoperation** (the human continuously specifies low-level motion and the robot merely executes it) to **fully autonomous operation** (the robot acts without operator input) with a wide middle ground where authority is blended or dynamically arbitrated. The central technical problem in shared autonomy is *arbitration*: given a noisy, partial, or intermittent signal of human intent (from a joystick, haptic device, gaze, or brain-computer interface), how should the system combine that input with autonomous assistance to produce robot behavior that is both responsive to the human and safer/more efficient than raw teleoperation alone.

---

### The Autonomy Spectrum

```mermaid
graph LR
    A[Direct Teleoperation] --> B[Rate/Position Control with Assistance]
    B --> C[Shared Control - blended commands]
    C --> D[Supervisory Control - human sets goals, robot executes]
    D --> E[Full Autonomy]
    style A fill:#f9f9f9,stroke:#333
    style E fill:#f9f9f9,stroke:#333
```

- **Direct teleoperation**: Operator commands map near-directly to actuator commands (e.g., master-slave manipulator control, joystick-driven mobile base).
- **Shared control**: The system blends the human's continuous input with autonomous correction (e.g., obstacle avoidance nudging a teleoperated trajectory away from collision).
- **Supervisory control**: The human specifies discrete goals or waypoints; the robot autonomously executes the motion/manipulation to achieve them.
- **Traded control**: Authority switches discretely between human and autonomy (e.g., autonomy handles transit, human takes over for fine manipulation).

**Key Points**

- Shared autonomy is distinguished from traded control by *simultaneous* blending of human and autonomous input, rather than discrete handoff of full authority.
- The appropriate point on this spectrum is task-dependent: high-precision surgical teleoperation typically favors direct control with motion scaling and tremor filtering, while assistive robotic arms for users with limited motor control typically favor stronger autonomous assistance.

---

### Teleoperation: Core Technical Components

#### 1. Control Mapping

Maps operator input device space to robot command space.

- **Position mapping**: Operator hand position maps directly to end-effector position (common in master-slave surgical systems), often with a scaling factor $k$ for precision:



  $$x_{robot} = k \cdot x_{operator} + x_{offset}$$
- **Rate/velocity mapping**: Operator input maps to a velocity command rather than a position, common for joystick-controlled mobile bases and cranes, since it avoids requiring the operator's physical range of motion to match the robot's full workspace.
- **Indexing/clutching**: Mechanism allowing the operator to reposition their input device without moving the robot (analogous to lifting a mouse), necessary when the operator's physical workspace is smaller than the robot's.

#### 2. Haptic Feedback

Force/torque information from the robot's environment is rendered back to the operator through the input device, closing the sensorimotor loop.

- **Force reflection**: Direct force measured at the robot end-effector (e.g., from a wrist-mounted force/torque sensor) is scaled and rendered on the master device.
- **Bilateral teleoperation**: Both position and force are exchanged in both directions between master and slave, subject to a fundamental stability-transparency tradeoff — increasing force-feedback fidelity (transparency) tends to reduce closed-loop stability margins, especially under network latency, and system designs typically must trade off between the two rather than maximizing both simultaneously.

#### 3. Latency and Time Delay

Network or communication latency between operator and robot (particularly relevant for remote/space/undersea teleoperation) degrades both stability and task performance.

- **Wave variable / passivity-based control**: Classical approaches (Anderson & Spong, Niemeyer & Slotine) that reformulate the bilateral control signals to preserve passivity (and hence stability) even under significant communication delay.
- **Predictive displays**: Rendering a simulated/predicted robot state to the operator ahead of the actual delayed feedback, reducing the perceptual effect of round-trip latency, particularly in supervisory move-and-wait teleoperation of remote vehicles.
- **Move-and-wait strategies**: For very high latency (e.g., multi-second planetary rover round-trip delay), operators issue discrete motion commands and wait for confirmation rather than attempting continuous closed-loop control.

---

### Shared Autonomy: Arbitration Architectures

#### Blending-Based Arbitration

The final robot command is a weighted combination of the human's input and an autonomous policy's suggested action:

$$u_{final} = \alpha(t) \, u_{human} + (1 - \alpha(t)) \, u_{autonomy}$$

The arbitration function $\alpha(t) \in [0, 1]$ is the core design variable:

- **Confidence-based arbitration**: $\alpha$ decreases (autonomy takes more authority) as the system's confidence in the inferred human goal increases, on the reasoning that once the robot is confident about the target, it can more safely assist toward it. [Inference] This is the dominant conceptual pattern in the shared-autonomy literature (e.g., work stemming from Javdani, Srinivasa, and Bagnell on shared autonomy via hindsight optimization), though the specific functional form of $\alpha(t)$ varies across implementations and applications.
- **Safety-based arbitration**: Autonomy authority increases specifically near collision or constraint-violation boundaries, otherwise leaving the human predominantly in control — closely related to the assistive/corrective-only design philosophy used in some driver-assistance and assistive-manipulation systems.

#### Intent Inference for Arbitration

Shared autonomy typically requires a real-time estimate of the human's intended goal from noisy control input, using the same probabilistic-inference pattern as intent recognition:

$$P(g \mid u_{1:t}) \propto P(u_{1:t} \mid g) \, P(g)$$

where $u_{1:t}$ is the history of operator control inputs and $g$ ranges over a discrete or continuous set of candidate goals (e.g., candidate grasp targets in a cluttered scene).

```mermaid
flowchart TD
    A[Operator Input Device] --> B[Raw Control Signal u_t]
    B --> C[Intent Inference: P of g given u_1:t]
    D[Environment / Candidate Goals] --> C
    C --> E[Arbitration Function alpha_t]
    B --> F[Blend]
    C --> G[Autonomous Policy for inferred goal]
    G --> F
    E --> F
    F --> H[Robot Command u_final]
    H --> I[Robot Execution]
    I --> J[Updated Environment State]
    J --> C
```

**Key Points**

- Poorly calibrated intent inference is a primary failure mode of shared autonomy: overconfident early commitment to an incorrect goal produces autonomous assistance that actively fights the operator's true intent, which can be more frustrating and less safe than no assistance at all.
- Maintaining a multi-modal belief over candidate goals (rather than committing early to a single most-likely goal) is generally preferred until sufficient evidence accumulates, mirroring the multi-modality considerations in human intent prediction.

---

### Implementation Pattern: Confidence-Weighted Shared Control

```python
import numpy as np

class SharedAutonomyArbitrator:
    def __init__(self, candidate_goals):
        """
        candidate_goals: dict {goal_id: np.array(position)}
        """
        self.goals = candidate_goals
        n = len(candidate_goals)
        self.belief = {g: 1.0 / n for g in candidate_goals}

    def update_belief(self, ee_pos, human_input_direction, beta=3.0):
        # Likelihood: operator input aligned with direction toward goal
        raw = {}
        for g, pos in self.goals.items():
            direction = pos - ee_pos
            norm = np.linalg.norm(direction) + 1e-8
            direction_unit = direction / norm
            input_norm = np.linalg.norm(human_input_direction) + 1e-8
            cos_sim = np.dot(direction_unit, human_input_direction / input_norm)
            raw[g] = np.exp(beta * cos_sim)
        posterior = {g: raw[g] * self.belief[g] for g in self.goals}
        z = sum(posterior.values()) + 1e-12
        self.belief = {g: v / z for g, v in posterior.items()}
        return self.belief

    def arbitration_weight(self):
        # alpha -> 0 (more autonomy) as belief entropy decreases (more confident)
        probs = np.array(list(self.belief.values()))
        probs = probs[probs > 0]
        entropy = -np.sum(probs * np.log(probs))
        max_entropy = np.log(len(self.belief))
        normalized_entropy = entropy / max_entropy if max_entropy > 0 else 0.0
        alpha = normalized_entropy  # high entropy -> alpha near 1 -> human dominant
        return np.clip(alpha, 0.0, 1.0)

    def blend_command(self, human_cmd, ee_pos):
        alpha = self.arbitration_weight()
        # Most likely goal drives the autonomous assist direction
        best_goal = max(self.belief, key=self.belief.get)
        auto_direction = self.goals[best_goal] - ee_pos
        auto_direction = auto_direction / (np.linalg.norm(auto_direction) + 1e-8)
        final_cmd = alpha * human_cmd + (1 - alpha) * auto_direction
        return final_cmd, alpha, best_goal
```

**Output** (illustrative trace as belief sharpens over three timesteps)



```
step 1: alpha=0.94, belief={'mug': 0.36, 'bowl': 0.34, 'bottle': 0.30}
step 2: alpha=0.71, belief={'mug': 0.58, 'bowl': 0.24, 'bottle': 0.18}
step 3: alpha=0.33, belief={'mug': 0.81, 'bowl': 0.11, 'bottle': 0.08}
```

As belief entropy drops (the system becomes confident the operator is reaching for the mug), $\alpha$ decreases and the autonomous assist direction increasingly dominates the blended command.

---

### Application Domains

| Domain | Typical Configuration |
| --- | --- |
| Surgical robotics | Direct teleoperation with motion scaling, tremor filtering, and haptic feedback; minimal autonomy due to certification and liability constraints |
| Space/planetary robotics | Supervisory control with move-and-wait due to communication latency; onboard autonomy handles local obstacle avoidance |
| Assistive robotic manipulation | Shared autonomy with strong autonomous assistance, since operators (e.g., users with motor impairments controlling a wheelchair-mounted arm) often provide low-bandwidth, noisy input (e.g., single-switch or sip-and-puff interfaces) |
| Search and rescue / disaster robotics | Traded control — autonomous navigation/mapping combined with human-supervised manipulation for uncertain, high-consequence actions |
| Industrial telemanipulation (nuclear, undersea) | Bilateral teleoperation with force feedback; high emphasis on stability under communication constraints |

---

### Design and Safety Considerations

- **Operator trust calibration**: Autonomous assistance that frequently overrides or fights correct operator intent degrades trust and can lead operators to disable assistance features even when they would otherwise be beneficial.
- **Transparency of arbitration**: Operators generally benefit from some indication of when and how much autonomy is intervening (e.g., haptic cues, visual overlays), rather than a fully opaque blend.
- **Graceful degradation on inference failure**: If intent inference confidence is low or ambiguous across incompatible goals, the system should default toward direct operator control rather than committing to an autonomous action that could be wrong.
- **Stability under delay**: Any bilateral force-feedback teleoperation system must explicitly account for communication delay in its control design (e.g., via passivity-based methods); naive bilateral control becomes unstable under even modest delay. [Inference] The specific delay threshold at which instability manifests is system- and controller-dependent and should not be treated as a fixed universal bound.

---

### Evaluation Metrics

- **Task completion time and success rate**, compared against pure teleoperation and pure autonomy baselines.
- **Operator workload** (e.g., NASA-TLX subjective workload scale), since a key motivation for shared autonomy is reducing cognitive/physical burden relative to full manual teleoperation.
- **Intervention frequency/magnitude**: How often and how strongly the autonomous component overrides or corrects operator input.
- **Goal inference accuracy and time-to-confidence**: How quickly and correctly the arbitration system identifies the operator's true intended goal.

---

### Related Topics

- Human intent recognition and prediction
- Haptic device design and force-feedback control
- Passivity-based bilateral control under communication delay
- Assistive robotics and accessible interface design
- Task and motion planning for autonomous assist policies
- Trust and transparency in human-robot interaction