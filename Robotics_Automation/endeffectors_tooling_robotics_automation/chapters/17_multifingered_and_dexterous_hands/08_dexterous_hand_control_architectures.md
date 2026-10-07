## Dexterous Hand Control Architectures


### Overview and Definitions

A **dexterous hand control architecture** is the organization of sensing, estimation, planning, and feedback loops that turns a task goal (grasp, hold, reorient, use a tool) into actuator commands. It defines which quantities are controlled at each layer (object pose, contact force, fingertip position, joint torque, tendon tension, motor current), how fast each layer runs, and how layers exchange data and switch modes.

Four terms are used throughout:

- **Hand Jacobian** $J_h(q)$: maps joint velocities to fingertip contact-point velocities, $v_c = J_h\dot q$. It maps contact forces to joint torques, $\tau = J_h^\top f_c$.
- **Grasp map** $G$: maps stacked contact forces to the net wrench on the object, $w = Gf_c$. Contact forces in $\mathrm{null}(G)$ are **internal forces**, which squeeze the object without moving it.
- **Friction cone**: the set of contact forces satisfying Coulomb friction, $\lVert f_t\rVert \le \mu f_n$. Contacts must stay inside it to avoid slip.
- **Force closure**: the contact set can resist any external wrench using forces inside the friction cones.

Dexterous hands are hard to control for several reasons:

- They have many degrees of freedom (DOF) in a small volume, with tight actuator, wiring, and thermal limits.
- They operate almost entirely in contact, so the system switches between free motion and constrained motion.
- Many hands are underactuated or tendon-driven, so joint torque is not directly commanded.
- Sensing is partial: joint encoders are reliable, but object pose and contact state are noisy or occluded.

**Key Points**

- Architectures are almost always layered, with slow planning or policy layers over fast force and impedance loops, because contact stability requires high-rate, low-latency inner loops.
- The command interface the hardware exposes (motor current, joint torque, joint position with a current limit, tendon tension) largely decides which architecture is feasible.
- Compliance (physical, or emulated by control) is the central design tool. It tolerates model and pose errors and stabilizes contact transitions.
- Model-based, learned, and hybrid architectures differ mainly in how the upper layers are built. The lower loops are similar in all of them.

### Design Drivers

| Driver | Implication for the Architecture |
| --- | --- |
| High DOF and coupled kinematics | Per-finger decomposition, or a synergy or object-level abstraction to reduce the command space |
| Contact-rich operation | Impedance or hybrid force/position control, plus contact-state supervision |
| Underactuation or tendon coupling | Control in actuator space with a transmission model, or in a low-dimensional synergy space |
| Limited or noisy sensing | State estimation and sensor fusion, robust margins |
| Latency and bus bandwidth | Local finger or joint controllers with a low-rate command from the host |
| Thermal and current limits | Duty-cycle-aware control, torque and temperature monitoring |
| Sim-to-real gap for learned policies | Simple low-level interface (position targets plus PD), filtering, domain randomization |
| Safety around people and payloads | Force and current limits enforced below the planner, independent watchdogs |

### Layered Control Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-label="Layered Dexterous Hand Control Stack (svg_diagram)">
<title>Layered Dexterous Hand Control Stack (svg_diagram)</title>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Layered Dexterous Hand Control Stack (svg_diagram)</text>
<text x="265" y="48" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#444">Control layers (commands flow down)</text>
<text x="655" y="48" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#444">Feedback signals</text>
<rect x="30" y="58" width="470" height="56" rx="8" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="1.5" />
<text x="45" y="80" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Task and Skill Layer</text>
<text x="45" y="100" font-family="sans-serif" font-size="11" fill="#333">planner, learned policy, contact-phase state machine</text>
<text x="490" y="80" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="end" fill="#1a4b8c">about 1-30 Hz</text>
<rect x="30" y="130" width="470" height="56" rx="8" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="1.5" />
<text x="45" y="152" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Object and Grasp Layer</text>
<text x="45" y="172" font-family="sans-serif" font-size="11" fill="#333">object impedance, force distribution, synergy commands</text>
<text x="490" y="152" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="end" fill="#1a4b8c">about 50-200 Hz</text>
<rect x="30" y="202" width="470" height="56" rx="8" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="1.5" />
<text x="45" y="224" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Finger Layer</text>
<text x="45" y="244" font-family="sans-serif" font-size="11" fill="#333">fingertip impedance, hybrid force/position, admittance</text>
<text x="490" y="224" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="end" fill="#1a4b8c">about 200 Hz-1 kHz</text>
<rect x="30" y="274" width="470" height="56" rx="8" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="1.5" />
<text x="45" y="296" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Joint and Actuator Layer</text>
<text x="45" y="316" font-family="sans-serif" font-size="11" fill="#333">joint PD, torque loop, tendon tension, transmission model</text>
<text x="490" y="296" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="end" fill="#1a4b8c">about 1-10 kHz</text>
<rect x="30" y="346" width="470" height="56" rx="8" fill="#e8f0fe" stroke="#1a4b8c" stroke-width="1.5" />
<text x="45" y="368" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Drive Layer</text>
<text x="45" y="388" font-family="sans-serif" font-size="11" fill="#333">current loop, commutation, thermal and current limits</text>
<text x="490" y="368" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="end" fill="#1a4b8c">about 10-50 kHz</text>
<line x1="265" y1="114" x2="265" y2="129" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="265" y1="186" x2="265" y2="201" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="265" y1="258" x2="265" y2="273" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="265" y1="330" x2="265" y2="345" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="560" y="58" width="190" height="56" rx="8" fill="#fef6e4" stroke="#b7791f" stroke-width="1.5" />
<text x="655" y="91" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Vision, object pose</text>
<rect x="560" y="130" width="190" height="56" rx="8" fill="#fef6e4" stroke="#b7791f" stroke-width="1.5" />
<text x="655" y="163" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Tactile arrays</text>
<rect x="560" y="202" width="190" height="56" rx="8" fill="#fef6e4" stroke="#b7791f" stroke-width="1.5" />
<text x="655" y="235" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Contact and force estimates</text>
<rect x="560" y="274" width="190" height="56" rx="8" fill="#fef6e4" stroke="#b7791f" stroke-width="1.5" />
<text x="655" y="307" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Joint encoders, torque</text>
<rect x="560" y="346" width="190" height="56" rx="8" fill="#fef6e4" stroke="#b7791f" stroke-width="1.5" />
<text x="655" y="379" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111">Motor current, temperature</text>
<line x1="560" y1="86" x2="502" y2="86" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="560" y1="158" x2="502" y2="158" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="560" y1="230" x2="502" y2="230" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="560" y1="302" x2="502" y2="302" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="560" y1="374" x2="502" y2="374" stroke="#555" stroke-width="1.5" marker-end="url(#ar)" />

<text x="390" y="426" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#444">Rates are typical ranges and vary by platform. Not every hand implements every layer.</text>

</svg>

#### Layer Responsibilities

| Layer | Typical Rate [Unverified: ranges vary by platform] | Controlled Variables | Typical Methods |
| --- | --- | --- | --- |
| Task and skill | 1-30 Hz | Goal object pose, contact sequence, grasp type | Planners, state machines, RL or imitation policies |
| Object and grasp | 50-200 Hz | Object wrench or twist, internal force, synergy coordinates | Object impedance, force optimization, kinematic in-hand control |
| Finger | 200 Hz-1 kHz | Fingertip position, fingertip force | Cartesian impedance, hybrid force/position, admittance |
| Joint and actuator | 1-10 kHz | Joint torque or position, tendon tension | PD, torque loops, tension control with friction compensation |
| Drive | 10-50 kHz | Motor current | Field-oriented control, current limiting, thermal protection |

The layers are usually implemented as **cascaded loops**. Each inner loop must be faster and better damped than the loop that commands it, commonly by a factor of several, so the outer layer can treat the inner one as an ideal actuator. Tuning proceeds from the inside out.

#### Architecture Patterns

| Pattern | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- |
| Hierarchical model-based | Interpretable, explicit force and stability margins | Needs accurate kinematics, friction, and contact models | Torque-controlled hands, industrial tooling |
| Decentralized joint control with high-level planner | Simple, robust, scales to many joints | Contact forces only implicit | Servo-based research hands |
| Underactuated adaptive | Few actuators, self-adapting grasp shape, robust | Limited in-hand dexterity, restricted force distribution | Grippers and prosthetic-style hands |
| Learned policy over PD loops | Discovers gaits and rolling strategies | Sim-to-real gap, limited safety guarantees | In-hand reorientation research |
| Hybrid (learned high level, model-based low level, or residual learning) | Combines flexibility with force safety | More integration and tuning effort | Force-sensitive dexterous tasks |

### Actuation and Transmission Architectures

The actuator and transmission define which quantity the controller can command and measure.

| Class | Description | Control Implication |
| --- | --- | --- |
| In-finger geared motors | Motors and gearing inside the finger links | Direct joint control; friction and backlash in gearheads; heat dissipation is tight |
| Remote tendon-driven | Motors in a palm or forearm pull tendons through sheaths | Control in tendon space; sheath friction, tendon elasticity, and pretension management |
| Linkage-driven | Rigid linkages couple actuator and joints | Fixed kinematic coupling; low compliance |
| Underactuated adaptive | Differentials, springs, or pulleys distribute one actuator over several joints | Controlled in a low-dimensional actuator space; fingers conform passively |
| Series elastic actuator (SEA) | Spring between motor and joint | Torque from spring deflection; lower reflected impedance and impact tolerance; bandwidth limited by spring stiffness |
| Variable stiffness actuator (VSA) | Stiffness adjustable in hardware | Extra control DOF for stiffness; added mechanical complexity |
| Hydraulic or pneumatic | Fluid-driven | High force density; valve dynamics and nonlinearity |

#### Tendon-Driven Control

Let $R$ be the routing (moment-arm) matrix, $q\in\mathbb{R}^{n}$ the joint angles, $s\in\mathbb{R}^{m}$ the tendon excursions, and $T\in\mathbb{R}^{m}$ the tendon tensions. Under a consistent sign convention,

$$s = Rq, \qquad \tau = R^\top T, \qquad T \ge 0$$

Tendons can only pull, so independent control of all $n$ joints with positive tensions needs at least $m \ge n+1$ tendons. Any desired joint torque $\tau_d$ can be realized by a family of tensions:

$$T = (R^\top)^{+}\tau_d + N_R\,T_0, \qquad R^\top N_R = 0$$

The null-space term $N_RT_0$ sets **pretension**, chosen so that all tensions stay between $T_{min}$ (no slack) and $T_{max}$ (motor and tendon limits). A common formulation is a small QP:

$$\min_T \lVert T\rVert^2 \quad \text{s.t.} \quad R^\top T = \tau_d,\; T_{min}\le T\le T_{max}$$

Practical issues:

- **Elasticity**: with elastic tendons, $T_k = k_t\max\left(0,\, r_k\theta_{m,k} - s_k\right)$, where $\theta_{m,k}$ is motor angle and $r_k$ the pulley radius. Tension control then depends on motor position and joint position, and identification of $k_t$ matters.
- **Sheath friction** in remote-actuated hands is direction-dependent and load-dependent. Friction models or tension sensors at the drive end and joint end reduce force error.
- **Slack and creep** change pretension over time, so periodic recalibration or automatic tension homing is common.

#### Series Elastic Actuation

For a spring of stiffness $k_s$ between motor angle $\theta$ and joint angle $q$:

$$\tau_s = k_s(\theta - q), \qquad J_m\ddot\theta + b_m\dot\theta = \tau_m - \tau_s$$

Torque is measured by spring deflection, and a torque loop (typically PI with feedforward) commands motor torque $\tau_m$. Low $k_s$ improves force resolution and impact tolerance but lowers the achievable torque bandwidth.

#### Underactuation and Synergies

Postural synergy models describe hand posture in a reduced coordinate space:

$$q = q_0 + S z, \qquad S\in\mathbb{R}^{n\times n_s},\; n_s\ll n$$

Here $z$ are synergy coordinates and the columns of $S$ are synergy directions (from principal component analysis of human grasps, or from the mechanical design). By virtual work, actuator effort in synergy space and joint torque are related by

$$\tau_z = S^\top\tau$$

In **soft synergies**, the joints behave elastically about a synergy-defined reference:

$$\tau = K_q\left(q_r - q\right), \qquad q_r = q_0 + S\sigma$$

Here $K_q$ is the joint stiffness and $\sigma$ the commanded reference synergy. The fingers conform to the object because the joints are compliant, and the controller commands only $\sigma$. In **adaptive-synergy** hardware, a differential or tendon-pulley mechanism realizes a similar effect passively. The trade-off is that only force distributions in the reachable subspace can be realized.

### Joint-Level Control

#### Position Control With Compensation

A common baseline for joint-controlled hands is PD control with gravity and friction feedforward:

$$\tau = K_p(q_d - q) + K_d(\dot q_d - \dot q) + g(q) + \tau_f$$



$$\tau_f = F_c\,\mathrm{sign}(\dot q_d) + F_v\,\dot q_d$$

Here $F_c$ and $F_v$ are Coulomb and viscous friction coefficients. Gravity terms are small for small fingers but matter in palm-down operation and for heavy tools. Friction compensation can matter more than model-based dynamic terms in tendon-driven and highly geared hands. Use feedforward based on the desired velocity (not measured velocity) to avoid chatter near zero speed.

#### Torque and Current Control

For geared motors, joint torque is approximately

$$\tau_j \approx \eta\, N\, k_t\, i$$

with gear ratio $N$, efficiency $\eta$, motor torque constant $k_t$, and current $i$. Efficiency and friction depend on load and direction, so open-loop current-to-torque mapping can be poor for high-ratio gearboxes. Options in increasing order of complexity:

1. Current as a torque proxy with identified friction offsets.
2. Joint torque sensing (strain gauges, or spring deflection for SEAs) with a closed torque loop.
3. Disturbance observers that estimate external torque from the model residual, $\hat\tau_{ext} = \tau_{cmd} - \tau_{model}(q,\dot q,\ddot q)$, without dedicated sensors [Inference: accuracy is limited by friction modelling and acceleration noise].

#### Position-Controlled Servo Hands

Many low-cost hands expose only joint position targets with a configurable current limit. In this case:

- The current limit bounds the maximum joint torque, so it acts as a crude force limit. Position error produces torque up to that limit, so the servo acts like a joint spring with saturation.
- Stiffness is set through the servo's internal gains, and it is not equivalent to a Cartesian stiffness.
- Squeeze force can be regulated by commanding position offsets beyond the contact, which the servo converts to torque.
- Force-controlled behavior can be layered on top through admittance control using current-based torque estimates (see below).

**Key Points**

- Inner loops set the quality of everything above them. Poor friction handling or loose torque tracking cannot be fixed by tuning a Cartesian controller.
- Always saturate torque and current commands, and add anti-windup to any integral term.

### Fingertip Impedance and Hybrid Force-Position Control

#### Cartesian Impedance

Fingertip impedance control makes each fingertip behave like a mass-spring-damper about a desired trajectory:

$$\tau = J^\top(q)\left[K_x(x_d - x) + D_x(\dot x_d - \dot x) + f_{ff}\right] + g(q)$$

Here $x$ is fingertip position, $K_x$ and $D_x$ are stiffness and damping, and $f_{ff}$ is a feedforward force (for example a desired contact force). Damping can be set from the operational-space inertia $\Lambda(q) = \left(JM^{-1}J^\top\right)^{-1}$. For a single Cartesian axis with stiffness $k$ and effective mass $\lambda$,

$$d = 2\zeta\sqrt{k\lambda}$$

where $\zeta$ is the damping ratio. Near kinematic singularities $\Lambda$ becomes ill-conditioned, so limit gains or use damped inverses there.

#### Stiffness Mapping

The joint-space stiffness that produces a desired fingertip stiffness, including the geometric term from force applied through a changing Jacobian, is

$$K_q = J^\top K_x J + \left.\frac{\partial J^\top}{\partial q}\right|_{f}$$

The second term matters when contact forces are large relative to the stiffness. Ignoring it can change the effective stiffness or produce unintended instability.

#### Hybrid Force-Position Control

Along constrained directions (contact normal) the controller regulates force, and along free directions it regulates position. With a diagonal selection matrix $\Sigma$ ($1$ for position-controlled axes in the contact frame):

$$f_{cmd} = \Sigma\left[K_x(x_d - x) + D_x(\dot x_d - \dot x)\right] + (I-\Sigma)\left[f_d + K_i\!\int\!(f_d - f)\,dt\right]$$

Force feedback requires force information from fingertip sensors, joint torque sensing, or an observer. Impedance control with a stiffness low enough that position error maps to a bounded force is often more forgiving than pure force control with a stiff environment.

#### Admittance Control

When only position commands are available, a virtual dynamic system converts measured or estimated force into a position offset:

$$M_d\ddot e + D_d\dot e + K_d e = \hat f_{ext}, \qquad x_c = x_d + e$$

Here $e$ is the compliance offset and $x_c$ the position command sent to the inner position loop. The offset is integrated numerically each cycle, and inverse kinematics maps $x_c$ to joint targets. Stability depends on the inner loop bandwidth being well above the admittance bandwidth, and on the quality of $\hat f_{ext}$.

#### Sampled-Data Stability

Contact with stiff surfaces is sensitive to sampling and delay. Two useful rules:

- **Delay phase loss**: a delay $t_d$ adds phase lag $\omega_c t_d$ at loop crossover frequency $\omega_c$. Budget total sensor-to-actuator latency against the desired crossover.
- **Virtual wall passivity** (Colgate and Schenkel): for a sampled virtual spring of stiffness $K$, virtual damping $B$, sample time $T$, and physical damping $b$, a necessary condition for passivity is approximately

$$b > \frac{KT}{2} + |B|$$

[Unverified: exact form recalled from the haptics literature; applying it to a specific hand requires checking its actuator and sensing model]. The practical lesson is that higher stiffness needs faster sampling or more physical damping.

### Object-Centric Grasp Control

An object-centric architecture computes what the object should do, then works out what the contacts must do to make it happen.

```mermaid
flowchart TD
    A["Goal object pose or twist"] --> B["Object impedance: desired wrench"]
    B --> C["Force distribution: contact forces plus internal squeeze"]
    C --> D{"Inside friction cones with margin?"}
    D -->|no| E["Raise squeeze, reduce wrench, or trigger regrasp"]
    D -->|yes| F["Map to joint torques via hand Jacobian transpose"]
    E --> C
    F --> G["Joint and actuator loops"]
    G --> H["Hand and object"]
    H --> I["Estimate object pose, contact forces, slip"]
    I --> B
```

#### Object Impedance and Force Mapping

The desired wrench on the object combines feedforward and feedback:

$$w_d = w_{ff} + K_o\,\xi + D_o\left(V_d - V_o\right)$$

Here $\xi$ is the pose error expressed as a twist, $V_d$ and $V_o$ are desired and estimated object twists, $K_o$ and $D_o$ are object stiffness and damping, and $w_{ff}$ contains inertial terms and the negative of the estimated external wrench (gravity, process loads). Contact forces that realize $w_d$ are

$$f_c = G^{+}w_d + \left(I - G^{+}G\right)f_{int}$$

The first term is the minimum-norm solution. The second adds an internal force $f_{int}$ in $\mathrm{null}(G)$ to raise normal forces, which keeps every contact inside its friction cone. Joint torques then follow from

$$\tau = J_h^\top f_c + g(q)$$

When a force-optimization solver is used, the problem is a small second-order cone program (a QP with a pyramid approximation):

$$\min_{f_c}\;\lVert f_c\rVert^2 \quad \text{s.t.}\quad Gf_c = w_d,\; f_{n,i}\ge f_{min},\; \lVert f_{t,i}\rVert\le\frac{\mu_i}{\eta}f_{n,i}$$

Here $\eta>1$ is a safety factor on friction. Add joint torque limits $\lvert J_h^\top f_c\rvert\le\tau^{max}$ where actuators are limiting.

#### Kinematic Object Control

For position-controlled hands, object motion is commanded kinematically. With contacts that neither slip nor roll, the constraint $J_h\dot q = G^\top V_o$ gives

$$\dot q_d = J_h^{+}G^\top V_d + \left(I - J_h^{+}J_h\right)z$$

The null-space term $z$ can be used to stay away from joint limits and to keep fingers at comfortable postures. The command is only realizable if $G^\top V_d \in \mathrm{range}(J_h)$ (a manipulable grasp). Because rigid position-controlled contacts can build large internal forces from small kinematic errors, the fingers' compliance or a squeeze-regulation loop must absorb the mismatch.

#### Grasp Stiffness

Approximating contacts as fixed and ignoring geometric changes in $G$, the stiffness the object experiences is

$$K_o \approx G K_c G^\top, \qquad K_c = \left(J_hK_q^{-1}J_h^\top + C_s\right)^{-1}$$

Here $K_q$ is joint stiffness (physical or controlled) and $C_s$ is local surface compliance at the contacts. This links controller gains and pad softness to how firmly the object is held, and it shows why very soft pads or low joint stiffness reduce grasp stiffness even with perfect control.

#### Slip-Aware Squeeze

A reactive grip rule keeps the normal force above the amount needed to carry the measured tangential load:

$$f_n^{cmd} = \max\left(f_{n,min},\; \eta\frac{\lVert f_t\rVert}{\hat\mu}\right)$$

Here $\hat\mu$ is an estimated friction coefficient and $\eta>1$ is a margin. Tactile slip detection (vibration signatures, shear-to-normal ratio approaching $\hat\mu$) can trigger an increase of $\eta$ temporarily.

### Contact-State Supervision

Dexterous tasks are hybrid systems: the active controller and its gains depend on the contact mode. A supervisor (finite-state machine, hybrid automaton, or behavior tree) selects the mode from sensor-based guards.

```mermaid
stateDiagram-v2
    [*] --> Preshape
    Preshape --> Approach : object pose available
    Approach --> ContactMaking : distance below threshold
    ContactMaking --> ForceRamp : contact detected on all fingers
    ContactMaking --> Approach : contact timeout, retry
    ForceRamp --> Hold : squeeze reaches target
    Hold --> Manipulate : goal received and stance margin OK
    Manipulate --> Hold : goal reached
    Manipulate --> Regrasp : slip or margin violation
    Regrasp --> Hold : contacts re-established
    Hold --> Release : task complete
    Release --> [*]
    Hold --> FaultSafe : limit or watchdog trip
    Manipulate --> FaultSafe : limit or watchdog trip
    FaultSafe --> [*]
```

| State | Active Controller | Typical Guard to Exit |
| --- | --- | --- |
| Preshape, Approach | Position or low-stiffness impedance | Distance to object below threshold |
| ContactMaking | Low-stiffness impedance with guarded move | Tactile or force reading above a debounced threshold |
| ForceRamp | Force or hybrid control, ramped set point | Measured normal force within tolerance of target |
| Hold | Object impedance with internal force regulation | New goal, slip event, or task end |
| Manipulate | Object-level or finger-gaiting control | Goal error small, or stance margin violated |
| Regrasp | Sequenced contact changes with margin checks | All contacts re-established and stable |
| FaultSafe | Limited-torque hold or controlled release (application-dependent) | Operator or supervisor reset |

Switching practices:

- **Debounce** contact detection (require a threshold for several consecutive samples) to avoid chatter.
- **Ramp gains and set points** across a mode switch and initialize integrators to the current output (bumpless transfer).
- **Guarded moves**: approach at limited speed with a force limit, so an unexpected contact ends the move safely.
- **Ownership of command interfaces**: one controller at a time should drive each actuator, so define the handover explicitly.

### Sensing, Estimation, and Fusion

| Modality | Role in the Loop | Notes |
| --- | --- | --- |
| Joint encoders | State for all inner loops, fingertip kinematics | Fast and reliable; accuracy limited by calibration and, in tendon hands, by tendon stretch |
| Motor current and temperature | Torque proxy, contact detection, thermal protection | Torque accuracy depends on friction and gear efficiency |
| Joint torque or tension sensors | Torque and tension control | Adds cost and wiring, greatly improves force fidelity |
| Fingertip force/torque or tactile arrays | Contact detection, force regulation, slip detection | Coverage, calibration, wear, and update rate vary widely across sensor types |
| Vision or depth | Object pose and shape, goal specification | Occluded by fingers, latency of tens of milliseconds is common [Unverified: depends on pipeline] |
| Inertial or proximity sensing | Motion cues and pre-contact sensing in some designs | Application-specific |

**Object state estimation** fuses sources with different rates and error types. A typical filter (extended Kalman filter or particle filter) uses kinematic contact constraints as measurements: if a fingertip is known to touch the object at a surface point, that constrains object pose regardless of vision. A simplified structure:

- **State**: object pose and twist (and optionally friction or mass parameters).
- **Prediction**: rigid-body motion model, or a contact-consistent model driven by fingertip motion.
- **Updates**: vision pose at low rate (with delay compensation), contact-location constraints from tactile sensing, joint-based fingertip positions at high rate.

Time alignment matters. Sensor timestamps should come from hardware or a common clock, and delayed measurements should be applied at their capture time (or with a buffered filter) instead of at arrival time.

### Learning-Based and Hybrid Architectures

Learned in-hand manipulation controllers typically sit above a conventional low-level loop:

```mermaid
flowchart LR
    OBS["Observations: joint state, tactile, object pose, goal"] --> POL["Policy network, 10-30 Hz"]
    POL --> AF["Action filter: smoothing, rate and range limits"]
    AF --> PD["Joint PD or impedance loop, kHz"]
    PD --> HW["Hand hardware"]
    HW --> OBS
    SAFE["Safety monitor: torque, temperature, joint limits"] -.-> AF
    SAFE -.-> PD
```

Design points:

- **Action space**: joint position targets (absolute or as increments from the current or previous target) executed by PD control are the most common interface, because the PD loop supplies compliance and damping.
- **Action smoothing**: an exponential moving average of the policy output reduces jitter and actuator wear:

$$q_{d,t} = \alpha\,\hat q_t + (1-\alpha)\,q_{d,t-1}, \qquad 0<\alpha\le 1$$

Here $\hat q_t$ is the raw policy action and $q_{d,t}$ the target sent to the joint controller.

- **Observation history**: stacking recent observations or using a recurrent network lets the policy infer hidden quantities such as friction and object mass.
- **Privileged teacher, deployable student**: the teacher sees simulator-only information (friction, exact object pose), and the student learns to act from onboard sensing. This decouples exploration from deployment sensing.
- **Residual architectures**: a learned policy adds corrections to a model-based controller output, retaining the base controller's force limits and stability properties.
- **Imitation and teleoperation**: demonstrations are collected through glove or vision-based teleoperation. A retargeting step maps human fingertips to robot joints by solving $\min_q\sum_i\lVert x_i^{robot}(q)-x_i^{human}\rVert^2$, and policies are then trained by behavior cloning or by generative policy classes (for example action-chunking transformers or diffusion policies) [Inference: suitability varies with task and data quantity].
- **Safety wrapper**: torque, current, temperature, and joint-limit checks in the low-level layer must remain active regardless of what the policy outputs.

Learned policies are typically limited by the sim-to-real gap in friction, actuator latency, and contact behavior. Domain randomization, system identification of actuator dynamics, and evaluation on hardware at reduced speed are standard mitigations. Behavior varies across hands, controller gains, and simulator versions.

### Computing, Communication, and Software Architecture

#### Distributed Computation

A common physical split is:

- **Joint or finger boards**: current loop, commutation, encoder or torque-sensor reading, temperature monitoring, and sometimes the joint PD loop.
- **Palm or hand controller** (microcontroller or small SoC): gathers sensor data, may run fingertip impedance and safety logic, and provides a single interface to the host.
- **Host computer**: state estimation, object-level control, planning or policy inference, logging.

Pushing fast loops close to the actuator reduces bus traffic and latency, and keeps the hand safe if the host stalls.

#### Buses and Interfaces

| Interface | Characteristics | Considerations for Hands |
| --- | --- | --- |
| CAN (classical) | Up to about 1 Mbit/s, 8-byte payload per frame | Low wiring count, easily saturated by many joints at kHz rates |
| CAN-FD | Larger payloads and a faster data phase | More headroom for multi-joint state |
| EtherCAT | Deterministic, distributed clocks, sub-millisecond cycles common in industrial use | Precise synchronization, needs specialized hardware or master |
| RS-485 or half-duplex serial (TTL) | Multi-drop serial used by many servo protocols | Simple and cheap, polling latency grows with the number of devices |
| USB | Convenient host link | Latency and jitter depend on host scheduling and adapter settings (for example USB-serial latency timers) |
| SPI or UART | Board-level links between microcontrollers and sensors | Short distance, low latency |

**Bandwidth check.** The payload rate is $B = N_j\,b_j\,f_s$, where $N_j$ is the number of joints, $b_j$ bytes per joint per cycle, and $f_s$ the update rate. For 16 joints with 12 bytes each (position, velocity, current, status) at 1 kHz, $B = 16\times12\times1000 = 192{,}000$ B/s, about 1.5 Mbit/s of payload before protocol overhead. This exceeds classical CAN's nominal capacity, so reduce the rate, reduce the fields, use a faster bus, or move the fast loop onto the hand.

#### Real-Time Software

- Run control loops on a real-time-capable kernel (for example Linux with the PREEMPT_RT patch) or on a microcontroller, and pin critical threads to reserved cores.
- Avoid dynamic memory allocation, blocking I/O, and logging inside the control loop. Use lock-free queues or preallocated buffers to pass data to non-real-time threads.
- Measure and log loop period, jitter, and deadline misses continuously. Treat missed deadlines as faults above a threshold.
- Timestamp sensor data at the source.

In **ros2_control**, the hardware interface exposes state interfaces (position, velocity, effort) and command interfaces (position, velocity, effort), and a controller manager runs a fixed-rate read, update, write cycle. Command interfaces are claimed exclusively, so only one controller drives a given interface at a time. Layered architectures are then implemented as controllers that chain or switch.

```yaml
controller_manager:
  ros__parameters:
    update_rate: 500          # Hz, real-time read/update/write cycle

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    finger_position_controller:
      type: position_controllers/JointGroupPositionController

    finger_effort_controller:
      type: effort_controllers/JointGroupEffortController

finger_position_controller:
  ros__parameters:
    joints: [ff_j1, ff_j2, ff_j3, ff_j4]

finger_effort_controller:
  ros__parameters:
    joints: [ff_j1, ff_j2, ff_j3, ff_j4]
```

Controller plugin names and required parameters vary across distributions and versions, so check the current documentation. A fingertip or object impedance controller would be a custom controller plugin that reads position and velocity states and writes effort commands.

#### Simulation in the Loop

Physics simulators (for example MuJoCo and GPU-based robotics simulators) are used to prototype controllers, train policies, and test safety logic before hardware runs. Contact models, friction, and actuator dynamics differ from hardware, so use simulation to compare architectures and catch logic errors, then validate quantitatively on the real hand.

### Representative Hand Platforms

| Platform | Actuation and Transmission | Typical Control Interface |
| --- | --- | --- |
| DLR-style research hands | In-finger motors with joint torque sensing | Joint torque and Cartesian impedance control [Unverified: details vary by hand generation] |
| Shadow Dexterous Hand | 20 actuated DOF; tendon-driven motor version available | Joint-level position or effort control via vendor drivers |
| Allegro Hand | 16 DOF, joint motors | Joint torque commands with host-side PD control over CAN [Unverified: check manufacturer documentation] |
| LEAP Hand | 16 DOF, integrated servos | Position control with current limiting on a serial servo bus |
| Pisa/IIT SoftHand-style hands | One motor with tendon and adaptive synergy | Single grasp-closure command, compliance from mechanism |
| Parallel-jaw grippers | One or two actuators | Position, velocity, or force with current limits |

Specifications and interfaces change between versions, so verify against the manufacturer's current documentation.

### Safety, Thermal Management, and Fault Handling

Small actuators in compact fingers overheat under sustained load. A first-order thermal model of the windings is

$$C_{th}\dot T = R_w i^2 - \frac{T - T_{amb}}{R_{th}}$$

The steady-state temperature is $T_{amb} + R_{th}R_wi^2$, so the continuous current limit is

$$i_{max}=\sqrt{\frac{T_{max}-T_{amb}}{R_{th}R_w}}$$

Winding resistance $R_w$ rises with temperature, which raises heating for a given current. Thermal-aware controllers reduce current limits as temperature approaches the limit, and squeeze-heavy holds may be moved onto self-locking or passive mechanisms where the hand allows it.

| Fault or Hazard | Detection | Response |
| --- | --- | --- |
| Overcurrent or overtemperature | Current and temperature monitoring | Derate torque, then disable |
| Joint limit violation | Encoder limits, soft limits | Clamp or stop, block commands that push further |
| Excessive contact force | Force or current threshold | Reduce stiffness or set point, back off |
| Sensor dropout or stale data | Timestamp and sequence checks | Fall back to a safe mode, do not command with stale data |
| Communication loss | Heartbeat or watchdog timers on the hand controller | Hand-side safe behavior (hold at limited torque or relax, chosen per application) |
| Policy or planner outputs out of range | Range and rate limiting below the planner | Saturate, log, and flag |
| Tendon slack or break | Tension or position-tension mismatch | Stop and re-home |

For a held payload, relaxing on fault may drop the object and holding may overheat the actuators. Choose the fault response per application and test it.

### Practical Example: Fingertip Impedance Against a Wall

This script simulates a planar two-link finger under Cartesian impedance control pressing against a compliant wall. The commanded goal lies slightly inside the wall, so steady-state contact force is set by the impedance stiffness.

```python
import numpy as np

# Planar 2R finger: point masses at link ends, horizontal plane (gravity ignored)
l1 = l2 = 0.05   # link lengths [m]
m1 = m2 = 0.05   # lumped masses [kg]


def fk(q):
    q1, q12 = q[0], q[0] + q[1]
    return np.array([l1 * np.cos(q1) + l2 * np.cos(q12),
                     l1 * np.sin(q1) + l2 * np.sin(q12)])


def jac(q):
    q1, q12 = q[0], q[0] + q[1]
    return np.array([[-l1 * np.sin(q1) - l2 * np.sin(q12), -l2 * np.sin(q12)],
                     [ l1 * np.cos(q1) + l2 * np.cos(q12),  l2 * np.cos(q12)]])


def dyn(q, qd):
    c2, s2 = np.cos(q[1]), np.sin(q[1])
    M = np.array([[(m1 + m2) * l1**2 + m2 * l2**2 + 2 * m2 * l1 * l2 * c2,
                   m2 * l2**2 + m2 * l1 * l2 * c2],
                  [m2 * l2**2 + m2 * l1 * l2 * c2, m2 * l2**2]])
    h = m2 * l1 * l2 * s2
    c = np.array([-h * (2 * qd[0] * qd[1] + qd[1]**2), h * qd[0]**2])
    return M, c


def simulate(K=300.0, D=8.0, kw=2000.0, bw=5.0, depth=0.005, T=3.0, dt=1e-4):
    """Returns the contact force history [N]. Wall stiffness kw [N/m], damping bw [Ns/m]."""
    q = np.array([-0.6, 1.3])
    qd = np.zeros(2)
    x0 = fk(q)
    xw = x0[0] + 0.01                        # wall plane, 10 mm ahead of start
    xg = np.array([xw + depth, x0[1]])       # goal lies `depth` inside the wall
    ramp = 1.0                               # reference ramp time [s]
    Kx = np.diag([K, K])
    force = np.zeros(int(T / dt))

    for k in range(force.size):
        t = k * dt
        s = min(t / ramp, 1.0)
        xd = x0 + s * (xg - x0)
        vd = (xg - x0) / ramp if t < ramp else np.zeros(2)

        J, x = jac(q), fk(q)
        v = J @ qd
        F = Kx @ (xd - x) + D * (vd - v)     # Cartesian impedance force
        tau = J.T @ F                        # joint torques

        pen = x[0] - xw                      # wall penetration
        fx = min(0.0, -(kw * pen + bw * v[0])) if pen > 0 else 0.0
        f_env = np.array([fx, 0.0])          # wall can only push back

        M, c = dyn(q, qd)
        qdd = np.linalg.solve(M, tau + J.T @ f_env - c)
        qd += qdd * dt                       # semi-implicit Euler
        q += qd * dt
        force[k] = -fx
    return force


if __name__ == "__main__":
    K, kw, depth = 300.0, 2000.0, 0.005
    f = simulate(K=K, kw=kw, depth=depth)
    print("peak contact force [N]:", round(float(f.max()), 3))
    print("final contact force [N]:", round(float(f[-2000:].mean()), 3))
    print("analytic steady state [N]:", round(kw * K * depth / (K + kw), 3))
```

**Output**

The script prints the peak contact force, the mean force over the last 0.2 s, and the analytic steady-state value. At steady state the fingertip spring and the wall spring act in series, so

$$f_{ss} = \frac{k_w K\,\Delta x}{K + k_w}$$

where $\Delta x$ is the commanded penetration. For the default parameters this is about 1.3 N, and the simulated final force should approach it. The peak force depends on approach speed and damping, and exact values depend on step size and integration details.

Observations from varying parameters:

- Doubling the commanded depth roughly doubles the steady-state force, and lowering $K$ reduces force sensitivity to errors in the estimated wall position, which is the main robustness benefit of low stiffness.
- As $K\to\infty$, force approaches $k_w\Delta x$, so small position errors produce large force errors and the loop becomes more prone to chatter with delay.
- Reducing the damping $D$ increases overshoot and contact bounce. Adding artificial sample delay to the loop makes the effect visible and illustrates the stability limits discussed earlier.

### Practical Example: Contact Force Distribution With Squeeze

This script builds a planar grasp map for three fingertip contacts on a disk, computes minimum-norm contact forces that balance gravity, and adds a normal-direction squeeze in $\mathrm{null}(G)$ until every contact meets a friction margin and a minimum normal force.

```python
import numpy as np


def planar_grasp_map(pts, normals):
    """G (3 x 2k) for planar point contacts with friction.
    Force ordering per contact: [f_t, f_n]. Wrench ordering: [f_x, f_y, torque]."""
    cols = []
    for p, n in zip(pts, normals):
        t = np.array([-n[1], n[0]])
        for d in (t, n):
            cols.append([d[0], d[1], p[0] * d[1] - p[1] * d[0]])
    return np.array(cols).T


def distribute_forces(G, w_ext, mu, f_min, eta=1.5, k=3):
    """Balance -w_ext with min-norm forces, then add equal normal squeeze.
    Returns (forces [ft1, fn1, ft2, fn2, ...], squeeze s)."""
    f0 = np.linalg.pinv(G) @ (-w_ext)
    d = np.zeros(2 * k)
    d[1::2] = 1.0                              # equal squeeze along contact normals
    assert np.allclose(G @ d, 0.0, atol=1e-9), "squeeze direction not in null(G)"
    ft0, fn0 = f0[0::2], f0[1::2]
    mu_eff = mu / eta                          # friction safety factor
    s = max(0.0,
            float(np.max(np.abs(ft0) / mu_eff - fn0)),   # cone constraint
            float(np.max(f_min - fn0)))                  # minimum normal force
    return f0 + s * d, s


if __name__ == "__main__":
    r, mass, g, mu = 0.03, 0.1, 9.81, 0.4
    ang = np.deg2rad([90.0, 210.0, 330.0])     # three contacts, 120 degrees apart
    pts = [r * np.array([np.cos(a), np.sin(a)]) for a in ang]
    nrm = [-p / np.linalg.norm(p) for p in pts]  # inward normals

    G = planar_grasp_map(pts, nrm)
    w_ext = np.array([0.0, -mass * g, 0.0])    # gravity on the object [N, N, N*m]

    f, s = distribute_forces(G, w_ext, mu=mu, f_min=0.5)
    rank = np.linalg.matrix_rank(G)
    print("rank(G):", rank, " null-space dimension:", G.shape[1] - rank)
    print("squeeze added [N]:", round(s, 3))
    print("normal forces [N]:", np.round(f[1::2], 3))
    print("tangential forces [N]:", np.round(f[0::2], 3))
    print("wrench residual:", np.round(G @ f + w_ext, 9))
    print("cone margins [N]:", np.round(mu * f[1::2] - np.abs(f[0::2]), 3))
```

**Output**

The script reports that $G$ has rank 3 (three planar wrench components) with a 3-dimensional null space, followed by the squeeze amount, per-contact normal and tangential forces, a wrench residual near zero (equilibrium), and friction-cone margins. The margins are computed with the unreduced $\mu$, so they are at least as large as those enforced with the reduced $\mu/\eta$. Numeric values depend on the geometry and parameters chosen.

Notes:

- The equal-normal squeeze is in $\mathrm{null}(G)$ here because the three normals are radial, symmetric, and sum to zero. For other contact layouts, project the desired squeeze onto the null space.
- The next step in a full controller is $\tau = J_h^\top f$ followed by checking $\lvert\tau\rvert\le\tau^{max}$. If a torque limit is violated, reduce squeeze, change contact locations, or lower the commanded wrench.

### Evaluation and Tuning

Common evaluation metrics:

- **Force tracking**: steady-state and transient error of contact force, overshoot on contact.
- **Stiffness range**: achievable minimum and maximum Cartesian stiffness with stable contact.
- **Bandwidth and latency**: torque loop and end-to-end sensor-to-actuator delay.
- **Transparency**: how well free-space motion follows commands with low apparent friction.
- **Grasp robustness**: disturbance wrench resisted before slip, drop rate under perturbation.
- **Repeatability and thermal endurance**: performance drift over a long duty cycle.

Tuning procedure (inside out):

1. Identify friction, inertia, and current-to-torque mapping for each joint. Validate the current loop.
2. Tune joint position or torque loops with saturation and anti-windup. Verify step responses and check for backlash limit cycles.
3. Add gravity and friction feedforward and confirm free-motion tracking.
4. Add fingertip impedance with conservative stiffness. Raise it until contact chatter or noise limits it, then back off.
5. Add object-level control and force distribution, then test against known disturbances.
6. Add supervision, guards, and fault handling, and test each fault path deliberately.

### Failure Modes and Debugging

| Failure Mode | Likely Cause | Diagnostic or Mitigation |
| --- | --- | --- |
| Contact chatter or buzzing | Stiffness too high for sampling rate or delay, noisy force signal | Reduce stiffness, add damping, increase rate, filter force with attention to added lag |
| Overshoot on contact | Approach speed too high, low damping | Guarded approach, lower speed, raise damping |
| Fingertip drift under load | Missing gravity or friction compensation, integrator windup | Add feedforward, anti-windup, check calibration |
| Object slips during motion | Squeeze too low, friction overestimated | Raise margin $\eta$, measure friction, add slip detection |
| Joint torque saturation | Excess squeeze or an infeasible wrench | Check torque limits in force distribution, reduce load, change contacts |
| Actuator overheating | Sustained squeeze or high gains | Thermal model, derating, passive holding mechanisms |
| Tendon slack or unequal tension | Pretension drift, sheath friction | Re-home, tension sensing, tension null-space regulation |
| Erratic behavior near singularity | Ill-conditioned Jacobian in operational-space terms | Damped pseudo-inverse, limit gains, avoid the configuration |
| Learned policy jitter | Noisy observations, high-gain PD, no action filtering | Action smoothing, lower gains, observation filtering |
| Latency-related instability | Bus or scheduling jitter, USB buffering | Measure end-to-end latency, move loops on-board, tune adapters and thread priorities |
| Stale or misaligned sensor data | No hardware timestamps, delayed vision | Timestamp at source, delay-compensated fusion |

**Design Rules of Thumb**

- Put the fastest, most safety-critical loops as close to the actuator as possible, and keep hard limits independent of upper layers.
- Choose the command interface deliberately. Prefer torque or tension control where force matters, and position-plus-current-limit control where robustness and low cost matter more.
- Use impedance or compliance rather than stiff position control whenever contact is expected, and keep stiffness only as high as the task needs.
- Reserve friction margin. Use a safety factor on $\mu$ and a minimum normal force, because friction varies with pressure, contamination, and wear.
- Keep the total sensor-to-actuator latency within a fraction of the fastest loop period, and measure it rather than assuming it.
- Ramp gains and set points across mode switches, and debounce contact detection.
- Log everything at the control rate, including commands, states, temperatures, and loop timing, because contact problems are usually diagnosed from data.

**Conclusion**

Dexterous hand control architectures are layered systems. Fast joint and current loops provide accurate torque or position, fingertip impedance and hybrid force control shape contact behavior, and object-level control distributes forces subject to friction and torque limits. A supervisory layer manages contact modes and faults. The actuator and transmission type (geared, tendon-driven, series elastic, underactuated) determines which layers are practical, and communication and computing design determines what latency and rates are achievable. Learned policies typically sit above conventional low-level loops and depend on them for compliance and safety. Robust systems combine clear command interfaces, adequate friction and thermal margins, careful timing, and hardware validation. Behavior varies with hardware and environment, so verify parameters and stability empirically.

**References**

Bibliographic details below are cited from memory. [Unverified] Confirm venues and years before formal citation.

- Salisbury (1980), active stiffness control of a manipulator in Cartesian coordinates.
- Raibert and Craig (1981), hybrid position/force control of manipulators.
- Hogan (1985), impedance control: an approach to manipulation.
- Khatib (1987), a unified approach for motion and force control of robot manipulators: the operational space formulation.
- Cutkosky and Kao (1989), computing and controlling the compliance of a robotic hand.
- Colgate and Schenkel (1994), passivity of a class of sampled-data systems: application to haptic interfaces.
- Murray, Li, and Sastry (1994), *A Mathematical Introduction to Robotic Manipulation*.
- Pratt and Williamson (1995), series elastic actuators.
- Santello, Flanders, and Soechting (1998), postural hand synergies for tool use.
- Bicchi (2000), hands for dexterous manipulation and robust grasping.
- Butterfaß et al. (2001), DLR-Hand II.
- De Luca et al. (2006), collision detection and reaction.
- Albu-Schäffer, Ott, and Hirzinger (2007), unified passivity-based control for flexible joint robots.
- Bicchi, Gabiccini, and Santello (2011), modelling natural and artificial hands with synergies.
- Catalano et al. (2014), adaptive synergies for the design and control of the Pisa/IIT SoftHand.
- Kappassov, Corrales, and Perdereau (2015), tactile sensing in dexterous robot hands.
- Andrychowicz et al. (2020), learning dexterous in-hand manipulation.
- Handa et al. (2020), DexPilot.
- Shaw, Agarwal, and Pathak (2023), LEAP Hand.
- Zhao et al. (2023), action chunking transformers for low-cost bimanual manipulation.
- Chi et al. (2023), diffusion policy.
- Siciliano and Khatib (eds.), *Springer Handbook of Robotics*.

**Related Topics**

- Force closure and grasp quality metrics
- Tactile sensing technologies and slip detection
- Underactuated and compliant hand design
- Synergy-based grasp planning and control
- In-hand manipulation, finger gaiting, and regrasping
- Impedance and admittance control theory, passivity, and delay compensation
- Contact-implicit trajectory optimization and model predictive control for hands
- Sim-to-real transfer, system identification, and domain randomization
- Teleoperation, retargeting, and imitation learning for dexterous hands
- Real-time software, fieldbus design, and ros2_control integration