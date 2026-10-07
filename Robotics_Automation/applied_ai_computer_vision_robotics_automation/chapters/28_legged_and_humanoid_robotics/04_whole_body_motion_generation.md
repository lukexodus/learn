## Whole-Body Motion Generation


### Overview

Whole-body motion generation is the problem of computing coordinated joint trajectories or torque commands across a legged or humanoid robot's *entire* kinematic structure — legs, torso, arms, and head — to simultaneously satisfy multiple, often competing task objectives while respecting physical constraints such as joint limits, torque limits, and ground contact conditions. Unlike simplified locomotion models (the LIPM, ZMP, capture point) that reduce balance to a low-dimensional center-of-mass abstraction, whole-body motion generation must reconcile that balance requirement with everything else the robot is simultaneously being asked to do — reaching for an object, orienting a camera, maintaining a particular arm pose — across a high-dimensional joint space.

### The Whole-Body Control Problem

**Key Points**

- A humanoid robot typically has 20–50+ actuated degrees of freedom, far exceeding what is needed to satisfy any single task objective (e.g., center-of-mass position requires only a few degrees of freedom to control), creating substantial **redundancy** that must be resolved by some prioritization or optimization scheme.
- Multiple task objectives are frequently active simultaneously and can conflict: maintaining balance (center-of-mass/ZMP constraints), tracking a desired hand trajectory for manipulation, keeping a camera oriented toward a target, and avoiding self-collision or joint limits all compete for the same underlying joint degrees of freedom.
- Ground contact constraints (the feet, and sometimes hands, being fixed relative to the environment while in contact) must be respected throughout, since violating them corresponds to slipping or losing balance entirely.

```mermaid
flowchart TD
    A[Task Objectives: Balance, Reaching, Gaze, etc.] --> B[Task Prioritization / Weighting]
    B --> C[Whole-Body Optimization: QP or Trajectory Optimization]
    C --> D{Contact Constraints Satisfied?}
    D -->|No| E[Adjust Task Weights or Reject Infeasible Task]
    E --> C
    D -->|Yes| F[Joint Torque / Position Commands]
    F --> G[Execution on Hardware]
    G --> H[State Feedback]
    H --> B
```

### Task-Space Formulation

**Key Points**

- Rather than specifying desired motion directly in joint space (which is unintuitive for task objectives naturally expressed in Cartesian or task-relevant coordinates), whole-body control typically formulates each objective as a **task**, defined by a task-space error and a Jacobian mapping joint velocities to task-space velocities.

For a task variable $x$ (e.g., a hand position, or the center-of-mass position), the task Jacobian relates joint velocity $\dot{q}$ to task velocity:

$$\dot{x} = J(q)\, \dot{q}$$

A desired task velocity $\dot{x}_{des}$ (often computed from a proportional feedback law driving toward a target task-space pose) can be converted into a required joint velocity via the Jacobian pseudoinverse when the task is under-determined relative to the robot's degrees of freedom:

$$\dot{q} = J^{+}(q)\, \dot{x}_{des}$$

When multiple tasks are active, the redundancy remaining after satisfying a higher-priority task can be used to satisfy lower-priority tasks via a **null-space projection**, using the null-space projector $N_1 = I - J_1^+ J_1$ of the higher-priority task's Jacobian:

$$\dot{q} = J_1^+ \dot{x}_{1,des} + N_1 \left(J_2^+ \dot{x}_{2,des}\right)$$

This hierarchical structure ensures the lower-priority task ($\dot{x}_2$, e.g., gaze direction) is pursued only using motion that does not disturb the higher-priority task ($\dot{x}_1$, e.g., balance), a pattern extendable to arbitrarily many prioritized tasks.

### Quadratic Programming (QP) Based Whole-Body Control

**Key Points**

- Modern whole-body controllers for humanoids predominantly formulate the problem as a **Quadratic Program (QP)** solved at each control cycle (often at rates of hundreds of Hz to 1 kHz), simultaneously handling multiple weighted task objectives and hard inequality constraints (joint limits, torque limits, contact friction cone constraints) within a single optimization, rather than using strict hierarchical null-space projection alone.

A representative QP formulation optimizes joint accelerations $\ddot{q}$ and contact forces $f_c$ jointly:

$$\min_{\ddot{q}, f_c} \sum_i w_i \left\| J_i \ddot{q} + \dot{J}_i \dot{q} - \ddot{x}_{i,des} \right\|^2$$

subject to:

- **Equations of motion consistency:** $M(q)\ddot{q} + h(q,\dot{q}) = \tau + J_c^T f_c$, ensuring the commanded accelerations are dynamically consistent with the robot's actual mass/inertia properties and the available contact forces.
- **Friction cone constraints:** Each contact force $f_c$ must lie within its friction cone, consistent with the Coulomb friction constraint used in grasp analysis and locomotion contact modeling.
- **Torque and joint limits:** $\tau_{min} \leq \tau \leq \tau_{max}$ and joint position/velocity limits, respecting actuator physical capability.
- **Contact constraints:** Zero relative acceleration at fixed (non-slipping) contact points, consistent with the ZMP/contact-flatness requirements from bipedal locomotion.

Here, $w_i$ are task weights determining the relative priority given to each task's error when tasks conflict and cannot all be perfectly satisfied simultaneously — a "soft" prioritization alternative to the strict hierarchical null-space approach, generally preferred when some graceful degradation across competing tasks is acceptable rather than an absolute priority ordering.

[Inference] The QP formulation's advantage over strict hierarchical null-space projection is its ability to naturally handle inequality constraints (torque limits, friction cones) that null-space projection methods handle less directly, at the cost of requiring an efficient QP solver capable of running within the tight real-time control loop budget.

### Common Task Types in Humanoid Whole-Body Control

| Task | Typical Priority | Description |
| --- | --- | --- |
| Contact/support constraint | Highest (hard constraint) | Feet (and any other contact points) must not slip or separate unexpectedly |
| Balance (CoM/ZMP tracking) | Very high | Center-of-mass trajectory tracking consistent with capture-point/ZMP stability |
| Torque/joint limit avoidance | High (often hard constraint) | Prevents commanding physically infeasible actuator demands |
| End-effector task (reaching, manipulation) | Medium, task-dependent | Tracks a desired hand or tool pose for a manipulation objective |
| Gaze/head orientation | Lower | Orients sensors (cameras) toward a region of interest |
| Posture/regularization | Lowest | Biases the resolved motion toward a preferred "nominal" posture in the remaining redundant degrees of freedom |

[Inference] This ordering is a common convention rather than a fixed law — some systems intentionally relax the strict "balance above manipulation" ordering for specific tasks (e.g., a robot bracing an arm against a wall specifically *to* assist balance), illustrating that task prioritization is itself a design choice contingent on the specific behavior being generated rather than a universal hierarchy.

### Contact-Consistent Motion for Loco-Manipulation

**Key Points**

- **Loco-manipulation** — tasks combining locomotion and manipulation, such as walking while carrying an object, opening a door while stepping through it, or leaning on a surface for support — requires whole-body motion generation to jointly reason about the contact state of feet *and* hands (or other end effectors) simultaneously, since a hand pressed against a wall for support imposes its own contact/friction-cone constraint exactly analogous to a foot's ground contact.
- **Contact scheduling for loco-manipulation:** Extends the discrete contact-mode reasoning used in dexterous in-hand manipulation and finger gaiting to the whole-body level — planning when hands make and break contact with the environment in coordination with the ongoing footstep sequence.
- **Momentum-based whole-body control:** For tasks involving significant additional contact forces beyond ground contact (e.g., pushing against a door), controlling the robot's overall centroidal momentum (rather than only center-of-mass position) becomes important, since external contact forces at the hands directly influence the robot's angular momentum in ways the simplified LIPM-based balance models do not capture.

### Trajectory Optimization Approaches

**Key Points**

- In contrast to QP-based *reactive* control (re-solved at each control cycle from the current state), **trajectory optimization** approaches solve for an entire motion trajectory over a longer time horizon in advance, useful for generating complex, multi-step whole-body motions (e.g., picking up an object from the floor, which requires substantial torso and leg coordination beyond simple reaching) that a purely reactive QP controller would not discover on its own.
- **Direct collocation and shooting methods:** Standard trajectory optimization techniques from optimal control, discretizing the motion trajectory into a finite set of time steps and solving a large nonlinear program for the joint trajectory (and often contact force/timing) that minimizes a cost function (e.g., energy, task completion time) subject to the same dynamic and contact constraints used in QP-based control.
- **Contact-implicit trajectory optimization:** Advanced formulations that allow the *timing* and *sequence* of contact events (which foot/hand touches what, and when) to be determined by the optimizer itself, rather than requiring contact timing to be pre-specified, at substantially higher computational cost due to the resulting non-smooth, combinatorial nature of the optimization.
- [Inference] Trajectory optimization is generally used for offline motion planning or for generating reference trajectories subsequently tracked by a faster reactive QP controller, rather than being solved from scratch at full control-loop rate, due to its typically higher computational cost relative to a single-timestep QP.

### Learning-Based Whole-Body Motion Generation

**Key Points**

- Similar to the shift seen in locomotion control, reinforcement learning and imitation learning increasingly complement or replace explicit QP/trajectory-optimization-based whole-body control for certain tasks, particularly where explicit task and constraint specification is difficult (e.g., highly dynamic, acrobatic motions, or motions requiring implicit environmental interaction reasoning).
- **Motion imitation from reference data:** Training a whole-body policy to imitate reference motion (captured from human motion-capture data or generated by an offline trajectory optimizer) via a tracking reward, producing more naturalistic and dynamically coordinated whole-body behavior than a purely hand-specified reward, since human or expert-optimized reference motion implicitly encodes coordination patterns difficult to hand-engineer directly.
- **Unified locomotion-manipulation policies:** Increasingly, research systems train a single policy over the robot's full action space (legs and arms together) rather than treating locomotion and manipulation as separately-controlled subsystems coordinated by a hand-designed arbitration scheme, allowing learned whole-body coordination strategies (e.g., using arm swing to assist balance) to emerge from training rather than being explicitly programmed.

[Unverified] The relative maturity and deployment prevalence of learned versus classical QP/trajectory-optimization whole-body control varies significantly by platform and task; both paradigms remain active areas of development, and specific claims about which approach currently dominates production humanoid systems should be verified against current, platform-specific sources rather than treated as settled.

### Practical Challenges

- **Real-time computational cost:** Solving a whole-body QP with many tasks and constraints at high control-loop rates (hundreds of Hz) is computationally demanding, requiring efficient QP solvers and often problem-specific structure exploitation (e.g., sparse matrix techniques leveraging the robot's kinematic tree structure) to meet real-time deadlines.
- **Task weight tuning:** Soft-priority QP formulations require careful tuning of relative task weights to produce sensible behavior when tasks conflict — a process that, [Inference] similar to reward shaping in learned locomotion, often involves substantial empirical iteration rather than a purely principled derivation of correct weight values.
- **Model accuracy dependency:** QP and trajectory-optimization approaches rely on an accurate dynamic model (mass, inertia, friction properties) of the robot; model errors propagate directly into constraint violations or degraded task tracking, motivating either careful system identification or robust/adaptive control extensions.
- **Contact uncertainty in loco-manipulation:** Whole-body tasks involving hand or other non-foot contact with the environment (e.g., leaning on an uncertain surface) introduce additional friction and compliance uncertainty beyond the comparatively better-characterized foot-ground contact assumed in pure locomotion control.

### Related Topics

- Bipedal locomotion fundamentals and the Linear Inverted Pendulum Model
- Zero moment point and capture point control (balance task within the whole-body hierarchy)
- Grasp analysis and grasp quality metrics (friction cone constraints shared with contact-consistent whole-body control)
- Learned locomotion via reinforcement learning (parallels in learning-based whole-body policy training)
- Trajectory optimization and optimal control for robotics
- Loco-manipulation and mobile manipulation task planning