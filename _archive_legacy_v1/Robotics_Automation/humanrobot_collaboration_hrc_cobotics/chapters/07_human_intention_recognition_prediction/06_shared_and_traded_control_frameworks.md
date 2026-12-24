## Shared and Traded Control Frameworks


### Overview

Shared and traded control frameworks define how authority over a robot's actions is distributed between a human operator/collaborator and the autonomous system across time and task dimensions. Where prior items in this chapter addressed predicting and anticipating human behavior, this item addresses the complementary control-architecture question: given a (possibly uncertain) understanding of human intent, how should decision-making authority itself be structured, allocated, and transitioned between human and robot? This is foundational to Human-Robot Collaboration (HRC), since even perfect intent prediction is only useful insofar as the control architecture has a well-defined way to act on it.

### Shared Control vs. Traded Control: Core Distinction

**Key Points**

- **Shared control**: human and robot simultaneously contribute to a single control action, typically via blending or arbitration of their respective inputs (e.g., a human steering input blended with an autonomous obstacle-avoidance correction) — authority is distributed *concurrently*.
- **Traded control**: authority is fully assigned to either the human or the robot at any given time, with explicit transitions ("trading") between full human control and full autonomous control at discrete points — authority is distributed *sequentially*, not blended.
- [Inference] The choice between shared and traded control is generally driven by task characteristics: continuous physical co-manipulation tasks (where blending is naturally meaningful, e.g., in impedance-controlled shared payload handling) tend toward shared control, while discrete task-phase tasks (e.g., a robot autonomously executing a pick sequence, then handing full control to a human for a precision insertion step) tend toward traded control.

### Shared Control Architectures

```mermaid
flowchart TD
    A[Human Control Input] --> C[Arbitration / Blending Function]
    B[Autonomous Control Input] --> C
    D[Authority Allocation Signal] --> C
    C --> E[Combined Control Command]
    E --> F[Robot Actuation]
    G[Task Context / Confidence Estimate] --> D
```

**Linear Blending**

The simplest shared control formulation linearly combines human and autonomous commands with a time-varying or context-dependent weight $\alpha \in [0, 1]$:

$$u_{combined} = \alpha \cdot u_{human} + (1-\alpha) \cdot u_{autonomous}$$

**Key Points**

- $\alpha$ can be fixed (a static division of authority determined at design time) or dynamically adapted — for example, increasing autonomous weight ($1-\alpha$) as a safety-relevant constraint is approached, or increasing human weight as intent-prediction confidence in the human's own goal (per Motion Intention Prediction Techniques) is high and the human's inputs are consistent with a sensible action.
- This linear blending structure is directly analogous to the reactive/anticipatory blending discussed for predictive control, but here the blend is between human and autonomous *commands* rather than between reactive and forecast-informed autonomous behavior — a related but distinct authority-allocation problem.

**Constraint-Based Shared Control (Virtual Fixtures)**

Rather than blending commands directly, virtual fixture approaches allow full human control within a permitted region/manifold of motion, while autonomously constraining or guiding motion outside that region:

$$u_{combined} = u_{human} - K_c \cdot \nabla \Phi(x)$$

where $\Phi(x)$ is a constraint potential function (e.g., penalizing deviation from a desired guide path or approaching a forbidden zone) and $K_c$ is a constraint stiffness gain, functioning analogously to a virtual spring/damper guiding the human's motion toward compliant regions without overriding their intent within those regions.

**Key Points**

- Virtual fixtures are commonly categorized as **guidance fixtures** (actively assisting the human toward a desired path, e.g., in teleoperated surgical robotics or precision collaborative assembly) or **forbidden-region fixtures** (preventing motion into hazardous or task-irrelevant zones, directly relevant to keeping a collaboratively-manipulated tool away from a hazard zone).
- This structure closely parallels the impedance/admittance control formalism (a virtual spring/damper relationship), but here the "target" is defined relative to a constraint geometry rather than a fixed equilibrium point, illustrating how the compliance control techniques covered earlier in this curriculum extend naturally into shared-control frameworks.

### Traded Control Architectures

```mermaid
flowchart TD
    A[Task Executing Autonomously] --> B{Trade Trigger Condition Met?}
    B -->|Yes: Task Phase Boundary, Low Confidence, Human Request| C[Transfer Authority to Human]
    C --> D[Human Executes Task Segment]
    D --> E{Handback Condition Met?}
    E -->|Yes: Human Signals Complete, Timeout, Task State Detected| F[Transfer Authority to Robot]
    F --> A
    B -->|No| A
```

**Trade Trigger Mechanisms**

- **Task-phase boundaries**: Authority trades at predefined points in a structured task sequence (e.g., robot autonomously positions a part, then trades control to a human for final precision alignment).
- **Confidence-based triggers**: The autonomous system trades control to the human when its own confidence (in perception, in a learned policy's applicability, or in intent classification of what the human wants) falls below a threshold, per the confidence-based mechanisms discussed in Machine Learning for Intent Classification.
- **Explicit human request**: A human-initiated trigger (a gesture, voice command, or dedicated control input) requests authority transfer, analogous to the explicit command gestures covered in Gesture and Activity Recognition.

**Key Points**

- Trading authority introduces a transition-management problem distinct from either pure human or pure autonomous control: the handoff itself must be smooth (avoiding abrupt discontinuities in robot motion or force at the moment of transfer) and unambiguous (both human and robot must have a shared, correctly-synchronized understanding of who currently holds authority, since a mismatched belief about current authority is itself a safety-relevant failure mode).
- [Inference] Traded control generally requires clearer, more explicit communication of the current authority state to the human (e.g., visual or haptic indication of "you are now in control") than shared control, since in shared control the human is continuously providing input regardless of the exact blend weight, whereas in traded control the human may be entirely passive during autonomous phases and must be clearly cued when their active input becomes required.

### Sliding Autonomy / Adjustable Autonomy

A related and increasingly prominent framework, sliding (or adjustable) autonomy generalizes the shared/traded distinction into a continuous spectrum of autonomy levels the system can occupy, potentially varying not just in blend weight but in the *type* of assistance provided (e.g., pure suggestion, constrained guidance, full autonomous execution with veto), selected dynamically based on task state, human workload, and confidence estimates.

```mermaid
flowchart TD
    A[Level 0: Full Manual Control] --> B[Level 1: Autonomous Suggestion Only]
    B --> C[Level 2: Shared Control with Blending]
    C --> D[Level 3: Autonomous with Human Veto]
    D --> E[Level 4: Full Autonomous Execution]
    F[Dynamic Autonomy Level Selector] -.selects current level based on context.-> A
    F -.-> B
    F -.-> C
    F -.-> D
    F -.-> E
```

**Key Points**

- Sliding autonomy frameworks explicitly parameterize *how much* and *what kind* of autonomous assistance is active, rather than treating shared and traded control as two fixed, mutually exclusive architectures — a given system might use shared (blended) control for continuous motion tasks and traded control for discrete task-phase transitions, unified under a common adjustable-autonomy framework.
- [Inference] Selecting the appropriate autonomy level dynamically generally requires an estimate of both robot competence/confidence in the current situation and an estimate of human state (workload, attention, intent confidence) — connecting adjustable autonomy directly to the probabilistic and predictive methods covered earlier in this chapter as inputs to the level-selection decision.

### Example: Confidence-Based Traded Control Trigger (Python)

```python
from enum import Enum

class AuthorityState(Enum):
    ROBOT_AUTONOMOUS = "robot"
    HUMAN_CONTROL = "human"

class TradedControlManager:
    def __init__(self, confidence_threshold=0.6, hysteresis=0.1):
        self.state = AuthorityState.ROBOT_AUTONOMOUS
        self.confidence_threshold = confidence_threshold
        self.hysteresis = hysteresis  # prevents rapid oscillation near threshold

    def update(self, autonomy_confidence, human_request=False):
        if human_request:
            self.state = AuthorityState.HUMAN_CONTROL
            return self.state, "human_requested"

        if self.state == AuthorityState.ROBOT_AUTONOMOUS:
            if autonomy_confidence < self.confidence_threshold:
                self.state = AuthorityState.HUMAN_CONTROL
                return self.state, "low_confidence_trade"
        else:  # currently HUMAN_CONTROL
            if autonomy_confidence > self.confidence_threshold + self.hysteresis:
                self.state = AuthorityState.ROBOT_AUTONOMOUS
                return self.state, "confidence_restored"

        return self.state, "no_change"

manager = TradedControlManager()
confidence_trace = [0.85, 0.72, 0.55, 0.48, 0.63, 0.78, 0.91]

for t, conf in enumerate(confidence_trace):
    state, reason = manager.update(conf)
    print(f"t={t}: confidence={conf:.2f}, authority={state.value}, reason={reason}")
```

**Output**



```
t=0: confidence=0.85, authority=robot, reason=no_change
t=1: confidence=0.72, authority=robot, reason=no_change
t=2: confidence=0.55, authority=human, reason=low_confidence_trade
t=3: confidence=0.48, authority=human, reason=no_change
t=4: confidence=0.63, authority=human, reason=no_change
t=5: confidence=0.78, authority=robot, reason=confidence_restored
t=6: confidence=0.91, authority=robot, reason=no_change
```

Note the hysteresis band (threshold 0.6, restoration requiring >0.7) preventing rapid oscillation when confidence hovers near the trade threshold.

### Comparative Summary

| Framework | Authority Distribution | Best Suited For | Key Design Challenge |
| --- | --- | --- | --- |
| Shared control (blending) | Concurrent, weighted combination | Continuous co-manipulation, guided motion | Selecting/adapting the blend weight appropriately |
| Shared control (virtual fixtures) | Concurrent, constraint-based | Precision guided tasks, forbidden-zone avoidance | Defining accurate constraint geometry |
| Traded control | Sequential, fully exclusive | Discrete task-phase transitions | Smooth, unambiguous handoff and authority-state communication |
| Sliding/adjustable autonomy | Dynamic spectrum of levels/types | Complex tasks with varying confidence and workload | Reliable level-selection given human and robot state estimates |

### Safety Considerations in Authority Transitions

**Key Points**

- The moment of authority transition (in traded control) or a rapid change in blend weight (in shared control) is a particularly safety-relevant instant, since a discontinuous change in commanded force/motion at the transition point can itself constitute a hazardous event distinct from steady-state operation under either pure control mode.
- Smooth interpolation of control authority across a brief transition window, rather than an instantaneous switch, is a standard mitigation, directly analogous to the smoothing/blending techniques discussed for discrete impedance parameter switching in Variable Impedance and Stiffness Control.
- [Unverified] As with other advisory/optimization layers discussed throughout this curriculum, the underlying certified safety function (Speed and Separation Monitoring, Power and Force Limiting) should generally remain active and independent of which control framework (shared, traded, or a specific autonomy level) currently holds authority, so that a failure or ambiguity in the authority-management logic itself does not compromise the certified protective response; the specific safety-architecture requirements applicable to a given shared/traded control implementation should be verified against current standards guidance for the target application.

### Related Topics

- Anticipatory and Predictive Control Strategies as a related but distinct question of how prediction informs autonomous control decisions
- Impedance Control Fundamentals and Admittance Control Fundamentals underlying virtual fixture constraint implementation
- Machine Learning for Intent Classification as a confidence-estimation source for trade triggers
- Gesture and Activity Recognition for explicit human-initiated authority-transfer commands
- Variable Impedance and Stiffness Control for smooth parameter transition techniques applicable to authority blending
- Human factors and workload estimation for dynamic autonomy-level selection in sliding autonomy frameworks