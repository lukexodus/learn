## Autonomy, Adaptivity, and Human in the Loop Design


### Overview

A Cyber-Physical System (CPS) integrates computation, networking, and physical processes through feedback loops in which the physical world affects computation and computation acts back on the physical world. As Industry 4.0 systems (smart factories, collaborative robot cells, autonomous guided vehicles, smart grids) mature, three related design concerns determine how much of the decision-making burden the machine carries and how safely it can be shared with people:

1. **Autonomy**: the capability of a system to sense, decide, and act to achieve goals with limited or no human intervention.
2. **Adaptivity**: the capability of a system to change its own behavior, parameters, or structure in response to changes in its environment, its own condition, or its objectives.
3. **Human-in-the-loop (HITL) design**: the deliberate allocation of roles to human operators, supervisors, and collaborators, and the design of interfaces, protocols, and safeguards through which humans and automation jointly control the physical process.

These are not independent. Greater autonomy shifts the human role from direct controller to supervisor, adaptivity makes system behavior harder for humans to predict, and human involvement constrains how autonomous and adaptive a certifiably safe system can be.

**Key Points**

- Autonomy is a spectrum, not a binary property, and can differ per function within the same system.
- Adaptivity improves performance under uncertainty but complicates verification, because the deployed behavior may differ from the tested behavior.
- Human-in-the-loop design is a safety, usability, and accountability concern, not only a user-interface concern.
- The central design problem is allocating authority between machine and human, and keeping that allocation clear, safe, and appropriate to context.

---

### Autonomy

#### Levels of Automation

Autonomy is commonly described as a scale of automation levels. Sheridan and Verplank's classic ten-level scale runs from the human doing everything (level 1) to the computer deciding and acting entirely on its own while ignoring the human (level 10). Domain-specific scales follow the same idea, such as the SAE J3016 driving automation levels (0 to 5). Levels also apply separately to stages of information processing, as in the Parasuraman, Sheridan, and Wickens model:

| Stage | Function | Example in a factory |
| --- | --- | --- |
| **Information acquisition** | Sensing and filtering data | Vision system collects part images |
| **Information analysis** | Integrating and interpreting data | Classifier flags a suspected defect |
| **Decision selection** | Choosing among actions | Scheduler selects the next job sequence |
| **Action implementation** | Executing the chosen action | Robot performs the pick-and-place |

A single system can be highly automated at one stage and manual at another, so autonomy is described per function rather than per system.

#### Autonomy Architecture: Sense-Plan-Act and Layered Control

Autonomous CPS typically follow a layered structure that separates fast reactive behavior from slower deliberative reasoning:

- **Reactive layer**: hard real-time loops (motor control, emergency stop, collision avoidance) with fixed, verifiable behavior.
- **Executive/sequencing layer**: mode logic and task sequencing, often as state machines or behavior trees.
- **Deliberative layer**: planning, scheduling, and optimization, running at slower time scales.

```mermaid
flowchart TB
    subgraph DELIB[Deliberative Layer: seconds to minutes]
        GOAL[Goal management and mission planning]
        PLAN[Task and path planning]
    end
    subgraph EXEC[Executive Layer: 10 ms to seconds]
        SEQ[Sequencing and mode logic]
        MON[Runtime monitors and safety supervisor]
    end
    subgraph REACT[Reactive Layer: sub-millisecond to 10 ms]
        CTRL[Feedback controllers]
        SAFE[Hard safety functions: e-stop, speed and separation limits]
    end
    PLANT[Physical plant and environment]
    GOAL --> PLAN --> SEQ
    SEQ --> CTRL
    MON -.->|veto or override| CTRL
    CTRL --> PLANT
    SAFE --> PLANT
    PLANT -->|sensing| CTRL
    PLANT -->|sensing| MON
    PLANT -->|perception| PLAN
```

The critical principle is that the layer with the strongest timing and safety guarantees (reactive, safety functions) sits closest to the actuators and can override the layers above it. A learned or planning component should not be able to bypass a certified safety function.

#### Behavior Trees and State Machines for Sequencing

Task sequencing in autonomous machines is often expressed as a finite state machine (FSM) or a **behavior tree** (BT). Behavior trees compose behaviors from fallback, sequence, and parallel nodes and are widely used in robotics because they are modular and readable.

**Example: Minimal Behavior Tree for a Mobile Robot (Python)**

```python
from enum import Enum

class Status(Enum):
    SUCCESS = 1
    FAILURE = 2
    RUNNING = 3

class Sequence:
    """Succeeds only if all children succeed, in order."""
    def __init__(self, children): self.children = children
    def tick(self, ctx):
        for child in self.children:
            s = child.tick(ctx)
            if s != Status.SUCCESS:
                return s
        return Status.SUCCESS

class Fallback:
    """Tries children in order until one does not fail."""
    def __init__(self, children): self.children = children
    def tick(self, ctx):
        for child in self.children:
            s = child.tick(ctx)
            if s != Status.FAILURE:
                return s
        return Status.FAILURE

class Condition:
    def __init__(self, fn): self.fn = fn
    def tick(self, ctx):
        return Status.SUCCESS if self.fn(ctx) else Status.FAILURE

class Action:
    def __init__(self, fn): self.fn = fn
    def tick(self, ctx): return self.fn(ctx)

# Tree: if battery is low, dock and charge; otherwise navigate to the goal.
tree = Fallback([
    Sequence([Condition(lambda c: c["battery"] < 0.2),
              Action(lambda c: c["dock"]())]),
    Action(lambda c: c["navigate"]()),
])
```

The tree is evaluated ("ticked") periodically. Its readable structure eases review by safety engineers compared with tangled event-driven code, though it does not by itself guarantee correctness.

#### Autonomy and Safety Assurance

The more autonomy a system has, the more the safety case must rely on the system's own correct behavior rather than on a human catching errors. Established practices include:

- **Hazard analysis**: HAZOP, FMEA, and STPA (System-Theoretic Process Analysis, which explicitly models control structure and unsafe control actions, including human and automation interactions).
- **Functional safety standards**: IEC 61508 (general), ISO 13849 and IEC 62061 (machinery), ISO 10218 and ISO/TS 15066 (industrial and collaborative robots), ISO 26262 (automotive), and ISO 21448 (SOTIF, addressing hazards from functional insufficiencies even without component faults, such as perception limitations).
- **Safety integrity levels**: SIL (IEC 61508/62061) or Performance Level (ISO 13849) classify the required risk reduction of each safety function.
- **Operational Design Domain (ODD)**: an explicit specification of the conditions (environment, speed, lighting, payload, presence of people) under which the autonomous function is designed to operate. Autonomy is only claimed inside the ODD, and the system must detect ODD exit and respond safely.

#### Runtime Assurance: The Simplex Architecture

Complex or learned controllers are difficult to verify exhaustively. The **simplex architecture** (runtime assurance) pairs a high-performance but unverified controller with a simple, verified safety controller and a decision module that monitors the system:

```mermaid
flowchart LR
    HP[High-performance controller: complex or learned]
    SC[Safety controller: simple and verified]
    DM{Decision module: is the state within the safe envelope?}
    PLANT[Plant]
    HP --> DM
    SC --> DM
    DM -->|use HP output if safe| PLANT
    DM -->|switch to SC output otherwise| PLANT
    PLANT -->|state| DM
    PLANT -->|state| HP
    PLANT -->|state| SC
```

The decision module switches to the safety controller when the plant state approaches the boundary of a verified safe (recoverable) set. The safety argument then rests on the small, verifiable pieces (decision module and safety controller) rather than on the complex controller. This is a common pattern for admitting learning-enabled components into safety-relevant loops, though its guarantees depend on the correctness of the safe-set computation and on timing assumptions (the switch must occur early enough that recovery remains possible).

**Example: Safe-Set Switching Logic (Python)**

```python
import numpy as np

def decision_module(state, u_perf, u_safe, in_safe_set, lookahead):
    """
    Select the performance controller output only if applying it for one
    step keeps the predicted state inside a recoverable safe set.
    in_safe_set(x) -> bool ; lookahead(x, u) -> predicted next state.
    """
    x_next = lookahead(state, u_perf)
    if in_safe_set(x_next):
        return u_perf, "PERFORMANCE"
    return u_safe, "SAFETY"

# Example: a vehicle must keep a minimum stopping margin to an obstacle
def in_safe_set(x):
    pos, vel, obstacle = x
    stopping_distance = vel**2 / (2 * 3.0)      # assumes 3 m/s^2 max braking
    return (obstacle - pos) > stopping_distance + 0.5   # 0.5 m margin
```

**Key Points**

- Autonomy is described per function and per processing stage, not as a single system-wide property.
- Layered architectures keep verified, fast safety functions authoritative over deliberative software.
- The Operational Design Domain bounds where autonomy claims hold and requires ODD-exit detection.
- Runtime assurance (simplex) lets complex components operate under a verified safety envelope.

---

### Adaptivity

#### Forms of Adaptation

Adaptivity is the capacity to modify behavior in response to change. It occurs at several levels:

| Level | What adapts | Example |
| --- | --- | --- |
| **Parameter adaptation** | Controller gains, model parameters | Adaptive control retuning as payload mass changes |
| **Structural adaptation** | Control law, topology, or configuration | Switching controllers per operating mode; reconfiguring after a sensor fault |
| **Behavioral/policy adaptation** | Decision policy | Reinforcement-learned scheduling policy |
| **Architectural/self-adaptive software** | Components, deployment, resource allocation | Migrating a workload from edge to cloud under network degradation |
| **Goal adaptation** | Objectives or constraints | Trading throughput for energy consumption under a demand-response signal |

#### Adaptive Control

When plant parameters are uncertain or time-varying, **adaptive control** adjusts the controller online. Two classical families:

- **Gain scheduling**: precomputed controller parameters are selected according to a measured scheduling variable (speed, load, temperature). It is simple and verifiable because the parameter sets are fixed in advance, but only covers anticipated conditions.
- **Model Reference Adaptive Control (MRAC)**: the controller adjusts so the plant output tracks a reference model.
- **Self-tuning regulators**: estimate plant parameters online (for example, by recursive least squares) and redesign the controller from the estimates.

For a scalar plant $\dot{x} = a x + b u$ with unknown $a$ and $b$, and reference model $\dot{x}_m = -a_m x_m + b_m r$, the MRAC control law is $u = \hat{\theta}_x x + \hat{\theta}_r r$ with adaptation laws derived from a Lyapunov argument, for example:

$$\dot{\hat{\theta}}_x = -\gamma_x\, e\, x\,\mathrm{sgn}(b), \qquad \dot{\hat{\theta}}_r = -\gamma_r\, e\, r\,\mathrm{sgn}(b), \qquad e = x - x_m$$

where $\gamma_x, \gamma_r > 0$ are adaptation gains. Under the standard assumptions (a matching condition and known sign of $b$), this yields bounded signals and tracking-error convergence. Practical implementations add modifications (projection, dead zones, sigma-modification) for robustness against noise and unmodeled dynamics, since the ideal-case guarantees do not automatically extend to real systems.

**Example: Recursive Least Squares Parameter Estimator (Python/NumPy)**

```python
import numpy as np

class RLS:
    """Estimates theta in y_k = phi_k^T theta + noise, with forgetting factor."""
    def __init__(self, n, forgetting=0.99, p0=1e3):
        self.theta = np.zeros((n, 1))
        self.P = p0 * np.eye(n)
        self.lam = forgetting

    def update(self, phi, y):
        phi = phi.reshape(-1, 1)
        denom = self.lam + float(phi.T @ self.P @ phi)
        K = (self.P @ phi) / denom
        err = y - float(phi.T @ self.theta)
        self.theta = self.theta + K * err
        self.P = (self.P - K @ phi.T @ self.P) / self.lam
        return self.theta.flatten()
```

A forgetting factor $\lambda < 1$ discounts old data so the estimator tracks time-varying parameters, at the cost of higher variance and sensitivity to noise. A known practical hazard is **loss of persistent excitation**: if the input does not sufficiently excite the plant, estimated parameters can drift and covariance can wind up, so estimators typically include covariance resetting or bounding.

#### Self-Adaptive Software: The MAPE-K Loop

For adaptation at the software and system-configuration level, the widely used reference model is **MAPE-K** (Monitor, Analyze, Plan, Execute, over shared Knowledge):

```mermaid
flowchart LR
    subgraph AM[Autonomic Manager]
        M[Monitor]
        A[Analyze]
        P[Plan]
        E[Execute]
        K[(Knowledge: models, policies, history)]
        M --> A --> P --> E
        M <--> K
        A <--> K
        P <--> K
        E <--> K
    end
    MS[Managed system: CPS or its software]
    MS -->|sensors and metrics| M
    E -->|effectors and reconfiguration| MS
```

Monitor collects metrics (latency, load, fault indicators); Analyze detects when goals are violated or threatened; Plan selects an adaptation (scale out, reconfigure, degrade a feature); Execute applies it. This is a control loop over the software system itself and inherits the same concerns as any feedback loop: delay, oscillation, and stability. Poorly damped adaptation logic can cause **thrashing**, where the system repeatedly switches configurations. Hysteresis, minimum dwell times, and rate limits are standard countermeasures.

**Example: Adaptation with Hysteresis and Dwell Time (Python)**

```python
import time

class ModeAdapter:
    def __init__(self, high=0.85, low=0.60, min_dwell_s=30.0):
        self.mode = "NORMAL"
        self.high, self.low = high, low
        self.min_dwell_s = min_dwell_s
        self._last_switch = time.monotonic()

    def step(self, cpu_load):
        now = time.monotonic()
        if now - self._last_switch < self.min_dwell_s:
            return self.mode                      # enforce minimum dwell time
        if self.mode == "NORMAL" and cpu_load > self.high:
            self.mode, self._last_switch = "DEGRADED", now   # shed optional work
        elif self.mode == "DEGRADED" and cpu_load < self.low:
            self.mode, self._last_switch = "NORMAL", now
        return self.mode
```

The gap between the `high` and `low` thresholds provides hysteresis, so noise near a single threshold does not cause rapid toggling.

#### Learning-Enabled Adaptation

Machine learning enables adaptation beyond hand-designed rules: reinforcement learning for scheduling and control, online anomaly detection, and learned perception. These introduce specific issues:

- **Distribution shift**: performance degrades when operating data differ from training data.
- **Non-stationarity and concept drift**: the relationship between inputs and outcomes changes over time (tool wear, seasonal demand), requiring monitoring and retraining.
- **Unsafe exploration**: a learning agent that experiments on a physical process can cause damage. Mitigations include training in simulation or a digital twin, **safe reinforcement learning** with constraints, shielding (an external monitor that blocks unsafe actions), and simplex-style fallback.
- **Sim-to-real gap**: policies trained in simulation may behave differently on hardware because of unmodeled dynamics and noise.
- **Limited explainability**: opaque models hinder debugging, certification, and operator trust.

#### The Verification Challenge of Adaptivity

A system that changes itself after deployment defeats the assumption that the tested configuration is the running configuration. Approaches to manage this include:

- **Bounded adaptation**: restrict adaptation to a verified envelope (parameter ranges, permitted modes, rate limits) so every reachable configuration is covered by the safety argument.
- **Runtime verification and monitoring**: check safety properties online against a specification and trigger fallback on violation.
- **Verification of the adaptation mechanism itself**: prove properties such as boundedness and stability of the adaptation law.
- **Re-certification gates**: require offline validation (in simulation or a digital twin) before an adapted model or policy is promoted to production, with staged rollout and rollback.
- **Audit and traceability**: log adaptation decisions and the data behind them for investigation and compliance.

**Key Points**

- Adaptation occurs at parameter, structural, behavioral, architectural, and goal levels.
- Adaptive control and MAPE-K loops are themselves feedback systems that can oscillate or become unstable if poorly designed.
- Learning-enabled adaptation adds distribution shift, unsafe exploration, and explainability problems.
- Safe adaptation typically means bounded adaptation plus runtime monitoring plus verified fallback.

---

### Human-in-the-Loop Design

#### Human Roles Relative to Automation

The human's relationship to the control loop can be classified by where they sit:

| Role | Description | Example |
| --- | --- | --- |
| **Human-in-the-loop** | The human must approve or perform a step for the process to proceed | Operator confirms a batch release |
| **Human-on-the-loop** | The system acts autonomously; the human supervises and can intervene | Supervisor monitors autonomous forklifts and can halt them |
| **Human-out-of-the-loop** | No real-time human involvement | Fully automated lights-out cell within its ODD |
| **Human-as-collaborator** | Human and machine share a workspace and task | Collaborative robot assisting an assembly worker |

The choice depends on hazard severity, required response speed, the reliability of the automation, and regulatory expectations. Some functions must retain a human decision by regulation or policy (for example, authorization of high-consequence actions), regardless of technical capability.

#### Supervisory Control

In **supervisory control**, the human sets goals, monitors, and intervenes, while the automation closes the fast control loops. The human's tasks are planning, teaching (commanding), monitoring, intervening, and learning. Human reaction times (on the order of hundreds of milliseconds at best, and seconds for complex decisions) are far slower than many control loops, so a human cannot be relied on for fast hazard responses; those belong to automated safety functions.

#### Human Factors Problems in Automation

Automation changes rather than removes human error, and introduces well-documented issues:

- **Automation bias and complacency**: operators over-trust automation, monitor it inadequately, and fail to notice errors or accept incorrect recommendations.
- **Mode confusion and mode error**: the operator misunderstands which automation mode is active and what it will do, a documented contributing factor in aviation and industrial incidents.
- **Loss of situational awareness**: being out of the loop reduces understanding of system state, so recovery is slower and worse when the automation fails.
- **Skill degradation**: infrequent manual practice erodes the skills needed for takeover.
- **Ironies of automation** (Bainbridge): automation leaves the human the hardest, rarest tasks (handling abnormal situations) while removing the practice that builds skill, and asks them to monitor a system too complex to monitor well.
- **Takeover problem**: when automation hands control back, the human needs time to regain situational awareness. Handover requests must give sufficient lead time, which is a timing requirement in the same sense as any real-time deadline. [Inference] Required takeover time is context-dependent and should be established empirically for the specific application rather than assumed.
- **Alarm flooding and alert fatigue**: too many or poorly prioritized alarms lead operators to ignore or disable them.
- **Trust calibration**: the goal is calibrated trust, where reliance matches the automation's actual reliability, avoiding both misuse (over-reliance) and disuse (under-reliance).

#### Design Principles for Human-Automation Interaction

1. **Keep the human informed.** Make system state, active mode, intent, and confidence visible. Provide "what is it doing, why, and what will it do next."
2. **Make modes unambiguous.** Use distinct, persistent indication of the current mode and of pending mode transitions. Minimize the number of modes and avoid hidden transitions.
3. **Provide meaningful control and authority.** The human's authority to override, pause, or stop should be clear and always available. Define explicitly who has authority at each moment.
4. **Support appropriate handover.** Provide advance warning, context summaries, and grace periods before requiring takeover, and design a safe fallback if the human does not respond.
5. **Design for the abnormal case.** Optimize for anomalies, faults, and degraded modes, not only the nominal path.
6. **Alarm management.** Prioritize alarms, suppress consequential or nuisance alarms, and follow standards such as ISA-18.2 and EEMUA 191 for alarm rationalization.
7. **Explainability.** Present reasons and evidence for autonomous or learned decisions at the level the operator needs, while avoiding information overload.
8. **Keep skills alive.** Include training, simulation drills, and deliberate manual-operation exercises.
9. **Include humans in the safety model.** Model human actions and errors in hazard analysis (for example, in STPA or human reliability analysis) rather than treating the human as an unmodeled, perfectly reliable safeguard.
10. **Design the interface for the operating context.** Consider noise, gloves, lighting, cognitive load, shift patterns, and distance from the machine.

#### Human-Robot Collaboration in Industry 4.0

Collaborative robot cells place people and machines in shared space, which makes human safety a physical requirement. ISO 10218 and ISO/TS 15066 define four collaborative operation modes:

| Mode | Principle |
| --- | --- |
| **Safety-rated monitored stop** | Robot stops when a human enters the collaborative space; resumes when they leave |
| **Hand guiding** | Human physically guides the robot through motion using an enabling device |
| **Speed and separation monitoring (SSM)** | Robot slows and stops as separation distance to the human decreases |
| **Power and force limiting (PFL)** | Contact is permitted but forces and pressures are limited to biomechanically acceptable thresholds |

For speed and separation monitoring, the minimum protective separation distance must cover the distance the human can travel and the distance the robot travels during the system reaction and stopping time. In simplified form:

$$S_p = v_h (T_r + T_s) + v_r T_r + B_s + C + Z_d + Z_r$$

where $v_h$ is the human approach speed, $v_r$ is the robot speed toward the human, $T_r$ is the reaction time of the sensing and control chain, $T_s$ is the robot's stopping time, $B_s$ is the robot stopping distance, and $C$, $Z_d$, and $Z_r$ are intrusion distance and position-uncertainty terms for the sensor and robot. This is a simplified form of the relationship in ISO/TS 15066; the standard should be consulted for the exact formulation and required values. The equation shows how timing (reaction and stopping time) and uncertainty (sensor and position error) translate directly into a physical safety distance.

**Example: Speed-and-Separation Scaling of Robot Velocity (Python)**

```python
def allowed_speed(separation_m, v_max=1.5, s_stop=0.5, s_full=2.0):
    """
    Scale the permitted robot speed linearly with human separation.
    Below s_stop the robot must be stopped; above s_full it may run at v_max.
    Thresholds are illustrative and must come from a safety analysis
    incorporating actual stopping time, sensor latency, and uncertainty.
    """
    if separation_m <= s_stop:
        return 0.0
    if separation_m >= s_full:
        return v_max
    return v_max * (separation_m - s_stop) / (s_full - s_stop)
```

#### Shared Autonomy and Mixed-Initiative Control

In **shared autonomy**, control authority is blended between human and automation rather than switched. Examples include assistive teleoperation (the operator gives coarse commands and the system refines them), driver-assistance systems that correct steering, and haptic shared control. Design questions include how to arbitrate when human and automation disagree, how to signal the system's intent to the human, and how to avoid the two fighting each other. A common formulation blends commands:

$$u = \alpha\, u_{human} + (1 - \alpha)\, u_{auto}, \qquad \alpha \in [0, 1]$$

where the authority parameter $\alpha$ may be fixed or adapted based on operator state, confidence, and risk. In mixed-initiative systems, either party can take the initiative. Sudden changes in $\alpha$ can be disorienting or unsafe, so transitions are typically rate-limited.

```mermaid
stateDiagram-v2
    [*] --> Manual
    Manual --> Assisted : operator enables assist
    Assisted --> Autonomous : conditions within ODD and operator consent
    Autonomous --> Assisted : takeover request (advance warning issued)
    Assisted --> Manual : operator disengages
    Autonomous --> MinimalRisk : ODD exit and no operator response
    MinimalRisk --> Manual : operator resumes control
    MinimalRisk --> [*] : safe stop achieved
```

The state machine illustrates a controlled authority transition design: explicit modes, defined triggers, a warning before takeover, and a **minimal-risk condition** (safe stop) if the human does not respond in time.

#### Digital Twins, Augmented Reality, and Operator Support

Industry 4.0 provides new interfaces for human involvement:

- **Digital twins** allow operators and engineers to preview the effect of an action or an adaptation in simulation before applying it to the physical process.
- **Augmented reality (AR)** overlays instructions, status, and hazard zones on the operator's view of the machine.
- **Decision-support and recommender systems** provide advice while leaving authority with the human (the "operator 4.0" concept).
- **Wearable and workforce sensing** can monitor location and, in some designs, physiological state, raising privacy, consent, and labor-relations issues that must be addressed in the design.

#### Ethics, Accountability, and Regulation

Allocating decisions to autonomous and adaptive systems raises questions of responsibility and transparency. Design implications include clear accountability for automated decisions, logging sufficient to reconstruct events, privacy protection for operator data, fairness and non-discrimination when systems evaluate workers, and compliance with applicable regulation. Relevant frameworks include the EU Machinery Regulation and the EU AI Act (which classifies certain AI uses as high-risk and imposes requirements such as human oversight, record-keeping, and robustness); specific obligations and timelines depend on jurisdiction and application and should be verified against current legal text.

**Key Points**

- The human's role (in, on, or out of the loop, or collaborator) should be chosen deliberately from hazard, speed, and reliability considerations.
- Known human-factors problems (automation bias, mode confusion, takeover delay, alarm fatigue) must be designed against.
- Safe human-robot collaboration converts timing and uncertainty into concrete separation distances and speed limits.
- Authority transitions between human and machine must be explicit, warned, rate-limited, and backed by a minimal-risk fallback.

---

### Integrated Design Perspective

Autonomy, adaptivity, and human involvement should be designed together in a single architecture rather than added on separately.

```mermaid
flowchart TB
    HUMAN[Human operator / supervisor]
    HMI[Interface: state, intent, confidence, alarms, override]
    AUTO[Autonomy layer: planning and decision]
    ADAPT[Adaptation engine: bounded parameter, mode, and policy changes]
    RA[Runtime assurance: monitors and safe-envelope enforcement]
    SAFE[Hard safety functions: certified, independent of learned components]
    PLANT[Physical process and environment]
    LOG[(Audit log and digital twin)]
    HUMAN <--> HMI
    HMI <--> AUTO
    ADAPT --> AUTO
    AUTO --> RA
    RA --> SAFE
    SAFE --> PLANT
    PLANT -->|sensing| AUTO
    PLANT -->|sensing| RA
    PLANT -->|sensing| ADAPT
    AUTO --> LOG
    ADAPT --> LOG
    RA --> LOG
    LOG -.->|offline validation before promotion| ADAPT
```

Design guidelines that follow from this structure:

1. **Define the Operational Design Domain** and detect its boundary; grant autonomy only inside it.
2. **Bound adaptation** to a verified envelope and require validation (digital twin, staged rollout) before promoting changes.
3. **Keep certified safety functions independent** of, and authoritative over, autonomous and learned components.
4. **Allocate authority explicitly**, document who or what decides in each mode, and make it visible to the operator.
5. **Design transitions carefully**: warned, rate-limited handovers with a minimal-risk fallback.
6. **Model the human** in hazard analysis and design for realistic human performance, including fatigue, complacency, and slow takeover.
7. **Log and explain** decisions to support accountability, debugging, and regulatory review.
8. **Test with people**: use human-in-the-loop simulation and usability studies, not only technical verification.

**Example Scenario: Adaptive Collaborative Assembly Cell**

A collaborative robot assists a worker with assembly. The reactive layer enforces speed and separation monitoring using a certified safety laser scanner and safety controller (hard safety function). The executive layer sequences tasks with a behavior tree. An adaptation engine tunes the robot's approach speed profile to the individual worker's observed working pace, but only within limits set by the safety analysis (bounded adaptation). The interface displays the robot's next intended motion and active mode; the worker can pause the robot at any time by hand guiding or a stop button. If the worker's pace falls outside the adaptation bounds or a sensor becomes unreliable, the system reverts to a conservative fixed profile and notifies the supervisor. All adaptation events are logged, and updated speed-profile policies are validated in a digital twin before deployment across other cells.

**Conclusion**

Autonomy determines how much of the sense-decide-act loop the machine performs; adaptivity determines how that behavior changes over time; human-in-the-loop design determines how people supervise, collaborate with, and remain accountable for the result. The principal engineering tension is that autonomy and adaptivity improve performance and reduce workload but make behavior harder to verify and predict, while human involvement provides judgment and accountability but is slow and fallible. Effective CPS design resolves this by layering verified safety functions beneath autonomous and adaptive components, bounding and monitoring adaptation, making authority allocation explicit and visible, and treating the human as a modeled, supported participant rather than an unexamined safety net.

---

### Related Topics

- SAE J3016 automation levels and Operational Design Domain specification
- STPA (System-Theoretic Process Analysis) and human-inclusive hazard analysis
- ISO 10218, ISO/TS 15066, and collaborative robot safety design
- ISO 21448 (SOTIF) and safety of learning-enabled components
- Runtime verification and simplex/runtime assurance architectures
- Model Reference Adaptive Control and self-tuning regulators
- MAPE-K and self-adaptive systems engineering
- Safe reinforcement learning and shielding
- Behavior trees and hierarchical state machines for robotics
- Alarm management (ISA-18.2, EEMUA 191)
- Human factors: situational awareness, automation bias, and trust calibration
- Shared autonomy and haptic shared control
- Digital twins and augmented reality for Operator 4.0
- Explainable AI for industrial decision support
- EU AI Act and Machinery Regulation implications for autonomous systems