## Anthropomorphic Hand Design Principles


### Overview

An **anthropomorphic hand** is a robotic end-effector whose kinematic structure, proportions, actuation, and sensing are modeled on the human hand. The motivation is twofold: (1) the human environment (tools, handles, keyboards, doorknobs, cups) is designed for human hands, so a human-like gripper can use it without modification; (2) the human hand demonstrates a proven solution to the trade-off between dexterity, strength, and compactness.

Design targets fall into a spectrum:

| Fidelity level | Description | Typical DoF | Example platforms |
| --- | --- | --- | --- |
| Cosmetic / prosthetic-grade | Human appearance, few motors, underactuated | 6–12 actuated | Many myoelectric prostheses |
| Functional anthropomorphic | Five digits, human-scale, coordinated grasps | 6–16 actuated | Inspire RH56, Ability Hand |
| High-dexterity anthropomorphic | Full finger independence, in-hand manipulation | 16–24+ actuated | Shadow Dexterous Hand, Allegro Hand, DLR Hand II |
| Biomimetic (musculoskeletal) | Tendons, ligaments, compliant joints replicating anatomy | 20+ joints, 30+ actuators | Research prototypes (e.g., Shadow Air Muscle hand, ACT Hand) |

Specific DoF counts and platform specifications vary by version and configuration; consult manufacturer datasheets.

### Human Hand Reference Model

#### Skeletal Structure

The human hand contains 27 bones: 8 carpals, 5 metacarpals, and 14 phalanges. Fingers (index, middle, ring, little) each have three phalanges (proximal, middle, distal); the thumb has two (proximal, distal).

#### Joint Nomenclature and Degrees of Freedom

| Digit | Joint | Abbrev. | DoF | Motion |
| --- | --- | --- | --- | --- |
| Finger (×4) | Metacarpophalangeal | MCP | 2 | Flexion/extension, abduction/adduction |
|  | Proximal interphalangeal | PIP | 1 | Flexion/extension |
|  | Distal interphalangeal | DIP | 1 | Flexion/extension |
| Thumb | Carpometacarpal | CMC (TM) | 2 | Flexion/extension, abduction/adduction (saddle joint) |
|  | Metacarpophalangeal | MCP | 1–2 | Flexion/extension (limited ab/adduction) |
|  | Interphalangeal | IP | 1 | Flexion/extension |

Counting conventions: the commonly cited kinematic model assigns **4 DoF per finger** (×4 = 16) and **5 DoF for the thumb**, totaling **21 DoF** for the digits, excluding wrist. Including 6 DoF for the wrist/palm pose gives the frequently cited **27 DoF** hand-arm model (some authors use 26 or 27 depending on how CMC joints of the ring/little fingers are treated).

#### Actuation Anatomy

The human hand is driven by **extrinsic** muscles (located in the forearm, transmitting force via long tendons) and **intrinsic** muscles (located within the hand). Roughly 34 muscles act on the hand in total (commonly cited figure). Key implications for robot design:

- **Remote actuation:** Placing bulky actuators in the forearm keeps the hand slim, a principle replicated by tendon-driven robot hands.
- **Muscle redundancy:** More actuators than DoF (n + 1 minimum for tendon-driven systems to keep tendons taut).
- **Coupled joints:** DIP flexion is naturally coupled to PIP flexion in most people (approx. $\theta_{DIP} \approx \tfrac{2}{3}\theta_{PIP}$, a commonly cited approximation; individual variation exists).

#### Proportions

Human phalanx lengths follow approximate ratios that have been used in hand design (e.g., ratio of proximal:middle:distal phalanx lengths for the index finger of roughly 1.0 : 0.6 : 0.4 to 1.0 : 0.65 : 0.45, [Inference] varying by population and individual). Golden-ratio–like relationships have been reported but are not a rigorous design law.

### Core Design Principles

#### 1. Kinematic Fidelity vs. Practical DoF Reduction

Full replication of 21+ DoF is costly in mass, complexity, and control. Designers decide which DoF are essential:

- **Finger flexion (MCP, PIP, DIP):** Essential for enveloping grasps.
- **MCP abduction/adduction:** Essential for finger spreading, precision pinch alignment, and in-hand reorientation; often omitted on ring/little fingers in simplified designs.
- **Thumb opposition (CMC 2-DoF):** The single most important functional feature. Studies of hand function loss commonly attribute a large fraction (frequently cited as approximately 40%) of hand function to the thumb.
- **Palm arch (metacarpal arching):** Improves conformity to spherical/cylindrical objects; rarely implemented due to complexity.

#### 2. Thumb Design and Opposition

The thumb's placement and workspace determine the achievable grasp set. Design rules:

- Mount the thumb base **rotated/offset** from the finger plane (typically opposing the palm at an angle of roughly 45–70° from the finger flexion plane in the rest pose [Inference: exact values are design-dependent]).
- Provide a **two-axis CMC equivalent** (e.g., orthogonal revolute axes, or a universal joint) so that the thumb tip can reach all fingertips (**opposition workspace**).
- Ensure the **thumb–index and thumb–middle fingertip workspaces intersect** in a large common volume, enabling precision pinch and tripod grasps.

#### 3. Actuation Architecture

**Comparison of Actuation Strategies**

| Strategy | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Direct-drive in-finger | Motor at or near each joint | Simple transmission, high bandwidth, compact wiring | Heavy fingers, limited torque, heat concentration |
| Tendon/cable-driven (remote) | Motors in forearm; tendons through sheaths | Slim, lightweight hand; anatomically similar | Friction, backlash, tendon stretch, complex routing and tensioning |
| Linkage-driven | Rigid links transmit motion from motor to joints | Robust, precise, predictable kinematics | Less compliant, added link complexity |
| Hydraulic/pneumatic | Fluid pressure in soft or rigid actuators | High power density, inherent compliance | Supply infrastructure, leakage, control non-linearity |
| Artificial muscles (SMA, EAP, McKibben) | Shape-memory alloy, electroactive polymer, pneumatic braided | Muscle-like behavior, lightweight | Low bandwidth, hysteresis, thermal or supply limits |

**Tendon Routing Configurations**

For a finger with $n$ joints, a tendon-driven scheme requires:

- **$n+1$ tendons** (antagonistic minimum) to guarantee tension in all tendons under arbitrary joint torques (**Morecki / Lee & Tsai** result), or
- **$2n$ tendons** for independent bidirectional control per joint with simple antagonistic pairs, or
- **$n$ tendons plus return springs** (single-acting with passive extension).

The relationship between joint torques and tendon tensions is:

$$\boldsymbol{\tau} = \mathbf{R}\,\mathbf{f}$$

where $\boldsymbol{\tau} \in \mathbb{R}^n$ is the joint torque vector, $\mathbf{f} \in \mathbb{R}^m$ is the tendon tension vector (with $f_i \geq 0$), and $\mathbf{R} \in \mathbb{R}^{n \times m}$ is the **structure (moment-arm) matrix**. Realizable joint torques require that $\mathbf{f}$ remain nonnegative:

$$\mathbf{f} = \mathbf{R}^{+}\boldsymbol{\tau} + \mathbf{N}\,\boldsymbol{\lambda}, \quad f_i \geq f_{\min} > 0$$

with $\mathbf{R}^{+}$ the pseudo-inverse, $\mathbf{N}$ a basis of the null space of $\mathbf{R}$, and $\boldsymbol{\lambda}$ the internal (pretension) parameters.

#### 4. Underactuation and Synergies

**Underactuation** uses fewer actuators than joints, relying on mechanical coupling to distribute motion. It exploits the observation that human grasping is dominated by low-dimensional **postural synergies**.

- **Postural synergies:** Santello et al. (1998) found that the first two principal components of hand postures during grasping of imagined objects explained a large majority of posture variance (commonly cited as over 80%). This underpins low-DoF control of high-DoF hands.
- **Mechanical adaptive synergies (Soft Synergies):** Compliant elements (springs, elastomeric joints) allow a single actuator to yield adaptive shape conformity to objects.
- **Differential mechanisms:** Whiffletree/pulley/differential-gear structures distribute a single input across multiple fingers or phalanges, equalizing forces (self-adaptive grasp).

Common underactuated finger coupling ratios:

$$\dot{\theta}_{PIP} = k_1\,\dot{\theta}_{MCP}, \qquad \dot{\theta}_{DIP} = k_2\,\dot{\theta}_{PIP}$$

with $k_1, k_2 \approx 1$ for linkage-coupled designs, or state-dependent for adaptive (contact-triggered) mechanisms.

**Trade-off:** Underactuation reduces cost, mass, and control complexity but sacrifices independent finger-joint control and fine in-hand manipulation.

#### 5. Compliance and Passive Mechanics

Human fingertip and joint compliance provide robustness to uncertainty. Design implementations:

- **Soft fingertip pads** (silicone, polyurethane, gel) increase friction, contact area, and tolerance to positioning error. Contact area growth with normal load follows approximately a power law (Hertzian-type behavior for elastic pads, $A \propto N^{2/3}$, valid for idealized spherical contact; real elastomer pads deviate).
- **Series elastic actuation (SEA):** Spring placed between actuator and joint provides force sensing via deflection ($\tau = k_s\,\Delta\theta$), shock tolerance, and passive compliance.
- **Variable stiffness actuators (VSA):** Allow independent modulation of position and stiffness, mimicking human co-contraction.
- **Compliant (flexure) joints:** Living-hinge or elastomeric joints eliminate backlash and reduce part count at the cost of a nonconstant instantaneous center of rotation.

#### 6. Size, Mass, and Strength Targets

Reference dimensions for an adult human hand (approximate; population-dependent): hand length ≈ 170–200 mm, hand breadth ≈ 75–90 mm, mass ≈ 400 g (hand alone). Practical robotic targets:

| Metric | Human reference (approximate) | Typical robot-hand design goal |
| --- | --- | --- |
| Fingertip force (power grasp) | 10–30 N per finger (task-dependent) | 5–20 N per fingertip |
| Grasp closing time | ~0.2–0.5 s (voluntary) | 0.2–1.0 s |
| Fingertip force bandwidth | High (several Hz to >10 Hz voluntary) | 5–20 Hz for direct-drive designs |
| Hand mass | ~400 g | 0.5–4 kg (highly design-dependent) |
| Payload (power grasp) | Tens of kg possible | 1–10 kg typical |

Values are indicative; actual limits vary by design and use case.

#### 7. Workspace and Reachability

Fingertip workspace should overlap sufficiently for multi-finger contact. The **grasp-relevant volume** is typically evaluated by:

- Computing the forward kinematics of each finger, $\mathbf{p}_i = f_i(\mathbf{q}_i)$.
- Sampling joint space to generate reachable point clouds.
- Intersecting thumb and finger clouds to estimate common opposition volume.

For a planar finger with link lengths $l_1, l_2, l_3$ and joint angles $\theta_1, \theta_2, \theta_3$:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2) + l_3\cos(\theta_1+\theta_2+\theta_3)$$



$$y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2) + l_3\sin(\theta_1+\theta_2+\theta_3)$$

#### 8. Sensing Integration

Anthropomorphic hands should embed sensing analogous to human proprioception and tactile feedback:

- **Proprioception:** Joint encoders (magnetic, Hall-effect, optical), tendon-tension sensors, motor current estimation.
- **Tactile sensing:** Fingertip force/torque sensors, capacitive/piezoresistive arrays, barometric (MEMS) pressure sensors embedded in elastomer, optical (camera-based) sensors.
- **Slip detection:** High-frequency vibration or shear signals to trigger grip adjustments.
- **Thermal/proximity sensing:** Optional for material discrimination and pre-grasp alignment.

Sensor placement follows **mechanoreceptor density** in the human hand, with highest density at the fingertips (index, thumb) and decreasing toward the palm.

### Grasp Taxonomy and Functional Requirements

The hand must support the standard human grasp classes. The Cutkosky taxonomy and the Feix GRASP taxonomy are commonly used references.

| Grasp class | Description | Design implication |
| --- | --- | --- |
| Power (cylindrical, spherical) | Full-palm enveloping | Palm surface conformity, high finger torque, friction-enhancing pads |
| Precision (pinch, tripod) | Fingertip contact | Fingertip workspace overlap, force control resolution |
| Lateral (key) | Thumb pad against side of index finger | Thumb adduction range, index finger lateral surface |
| Hook | Flexed fingers only | Finger flexion torque, no thumb needed |
| Intermediate (e.g., lumbrical) | Mixed power/precision | Independent MCP versus IP control |

The **Feix taxonomy** distinguishes 33 grasp types (reduced to 17 by merging by opposition type and virtual-finger assignment), useful for benchmarking coverage.

### Kinematic Modeling

#### Denavit–Hartenberg (DH) Parameterization

Each finger is modeled as a serial chain from the palm base frame. The homogeneous transform between consecutive links $i-1$ and $i$ is:

$${}^{i-1}\mathbf{T}_{i} =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The fingertip pose in the palm frame is:

$${}^{0}\mathbf{T}_{n} = \prod_{i=1}^{n} {}^{i-1}\mathbf{T}_{i}$$

**Example: Index finger DH table (illustrative values)**

| Joint $i$ | $\theta_i$ | $d_i$ (mm) | $a_i$ (mm) | $\alpha_i$ |
| --- | --- | --- | --- | --- |
| 1 (MCP ab/ad) | $q_1$ | 0 | 0 | $+90°$ |
| 2 (MCP flex) | $q_2$ | 0 | 45 | 0 |
| 3 (PIP) | $q_3$ | 0 | 25 | 0 |
| 4 (DIP) | $q_4$ | 0 | 18 | 0 |

These values are illustrative and not derived from a specific hand; actual parameters should be measured from the target design.

#### Jacobian and Fingertip Force

The finger Jacobian $\mathbf{J}(\mathbf{q}) \in \mathbb{R}^{3 \times n}$ relates joint velocities to fingertip linear velocity and joint torques to fingertip force:

$$\dot{\mathbf{x}} = \mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}}, \qquad \boldsymbol{\tau} = \mathbf{J}^{T}(\mathbf{q})\,\mathbf{F}$$

**Manipulability** (Yoshikawa) quantifies dexterity at a configuration:

$$w(\mathbf{q}) = \sqrt{\det\!\left(\mathbf{J}\mathbf{J}^{T}\right)}$$

Design objective: maximize $w$ over the commonly used grasp workspace and avoid singularities (fully extended finger, where $w \to 0$).

### Grasp Analysis Principles

#### Contact Models

| Model | Transmitted wrench | Typical application |
| --- | --- | --- |
| Point contact without friction | Normal force only | Idealized analysis |
| Point contact with friction (PCWF) | Normal + 2 tangential | Rigid fingertips |
| Soft-finger contact | Normal + 2 tangential + torsional moment | Soft fingertip pads |

The **Coulomb friction cone** constraint:

$$\sqrt{f_{t1}^2 + f_{t2}^2} \le \mu\,f_n, \qquad f_n \ge 0$$

with friction half-angle $\alpha = \arctan\mu$.

#### Form Closure and Force Closure

- **Form closure:** Object constrained by geometry alone; requires at least $n+1$ contacts (7 in 3D, 4 in 2D) for frictionless contacts.
- **Force closure:** Contacts (with friction) can resist any external wrench. In 3D with PCWF, **3 contacts** are sufficient for most objects (a common result); with frictionless contacts, at least 7 are required.

**Grasp matrix:** Maps contact forces to the object wrench:

$$\mathbf{w} = \mathbf{G}\,\mathbf{f}_c$$

Force closure holds if $\mathbf{G}$ has full row rank and there exists $\mathbf{f}_c$ strictly inside the friction cones with $\mathbf{G}\mathbf{f}_c = \mathbf{0}$.

**Grasp quality metric (Ferrari–Canny $\epsilon$):** The radius of the largest ball, centered at the origin, contained in the grasp wrench space (GWS). Larger $\epsilon$ indicates a more robust grasp.

#### Hand Jacobian and Grasp Map

For a hand with joint vector $\mathbf{q}$ and contact forces $\mathbf{f}_c$:

$$\boldsymbol{\tau} = \mathbf{J}_h^{T}\,\mathbf{f}_c, \qquad \mathbf{w} = \mathbf{G}\,\mathbf{f}_c$$

The **grasp/hand Jacobian pair** determines the internal force space and controllable object motions.

### Design Workflow

```mermaid
flowchart TD
    A[Define Target Task Set and Object Class] --> B[Select Grasp Taxonomy Coverage]
    B --> C[Choose Kinematic Topology and DoF]
    C --> D[Select Actuation Strategy]
    D --> E[Design Transmission and Joint Mechanics]
    E --> F[Integrate Sensing]
    F --> G[Model Kinematics and Grasp Quality]
    G --> H{Meets Force, Workspace, Mass Targets?}
    H -- No --> C
    H -- Yes --> I[Prototype and Bench Test]
    I --> J[Grasp Benchmark Evaluation]
    J --> K{Requirements Met?}
    K -- No --> C
    K -- Yes --> L[Design Freeze and Documentation]
```

### Transmission Mechanisms in Detail

#### Linkage-Coupled Finger (Four-Bar Coupling)

A common underactuated implementation couples PIP and DIP using a four-bar linkage, yielding a nearly fixed ratio between joint angles. Advantages: robustness, zero backlash from tendon slack, high stiffness. The coupling ratio is set by the link geometry; the motion is approximately linear over a limited range and nonlinear at extremes.

#### Tendon Sheath (Bowden) Transmission

Friction in the sheath is modeled by the **capstan equation**:

$$T_{out} = T_{in}\,e^{-\mu\,\phi}$$

where $\mu$ is the tendon–sheath friction coefficient and $\phi$ is the cumulative wrap angle (bend) of the sheath. Design implications:

- Minimize total sheath curvature $\phi$.
- Use low-friction liners (PTFE) and polymer-coated tendons (e.g., UHMWPE fibers such as Dyneema).
- Provide adjustable tensioners to compensate creep and stretch.
- Expect hysteresis and backlash, which complicate direct force estimation from motor current alone.

#### Pulley Routing in Joints

For tendon-driven joints the moment arm $r$ determines the torque–tension conversion $\tau = r\,f$ and displacement $\Delta\ell = r\,\Delta\theta$. Constant moment arm (circular pulley) simplifies control; variable moment arm (cam or fixed-path routing) can shape torque profiles, as in human joints.

#### Gear and Screw Drives

- **Worm gears:** Non-backdrivable, allow load holding without power; low efficiency.
- **Lead screws / linear actuators:** Compact for linkage-driven fingers; provide high force; limited speed.
- **Harmonic/planetary gearheads:** High reduction in small packages; add mass and cost.

### Actuator Selection Considerations

| Criterion | Design consideration |
| --- | --- |
| Torque density | Required joint torque at the fingertip force target: $\tau_j = J^T F$ |
| Speed | Fingertip velocity target and bandwidth |
| Backdrivability | Enables compliant interaction and force estimation |
| Thermal limits | Continuous vs. peak current; enclosed hand limits heat dissipation |
| Packaging | Motor diameter and length versus finger and palm volumes |
| Power and wiring | Number of conductors through the wrist; bus protocols (CAN, EtherCAT, RS-485) |

**Example sizing:** For a target fingertip force $F = 10\ \text{N}$ at the tip of a finger with a proximal moment arm of $L = 0.08\ \text{m}$ (approximate distance from MCP to fingertip), the required MCP torque is approximately:

$$\tau_{MCP} \approx F \cdot L = 10 \times 0.08 = 0.8\ \text{N·m}$$

This is a simplified planar estimate assuming a force perpendicular to the finger; the actual torque depends on the configuration, the force direction, and the Jacobian.

### Materials and Manufacturing

| Component | Common materials/processes |
| --- | --- |
| Structural links | Aluminum alloys (CNC), carbon-fiber composites, PA12/nylon (SLS), photopolymer resins, PEEK |
| Joints | Ball-bearing pivots, bushings, flexure hinges (PP, TPU), elastomeric joints |
| Skin and pads | Silicone (Shore 00–A scales), polyurethane, thermoplastic elastomers, textile-reinforced skins |
| Tendons | UHMWPE braided fibers, steel cable (stainless), Kevlar, nylon monofilament |
| Palm | Rigid frame with elastomeric cover; may house electronics, PCBs, and actuators |

Additive manufacturing enables multi-material printing (rigid + soft in one build), integrated flexures, and complex internal tendon channels, but the resulting mechanical properties are anisotropic and process-dependent.

### Control Architecture Principles

**Layered control** is typical:

1. **Low-level joint/tendon control:** Position, velocity, torque (or tension) loops at high rates (often ≥1 kHz).
2. **Mid-level impedance/force control:** Fingertip Cartesian impedance:

$$\mathbf{F} = \mathbf{K}_p(\mathbf{x}_d - \mathbf{x}) + \mathbf{K}_d(\dot{\mathbf{x}}_d - \dot{\mathbf{x}})$$



$$\boldsymbol{\tau} = \mathbf{J}^{T}\mathbf{F} + \mathbf{g}(\mathbf{q})$$

3. **Grasp-level control:** Internal force regulation, slip reaction, grasp switching.
4. **Task-level planning:** Grasp selection, object pose estimation, in-hand manipulation planning (increasingly learning-based).

**Synergy-based control** projects a low-dimensional command vector $\mathbf{s}$ onto joint space:

$$\mathbf{q} = \mathbf{q}_0 + \mathbf{S}\,\mathbf{s}$$

where $\mathbf{S} \in \mathbb{R}^{n \times k}$ ($k \ll n$) is a matrix whose columns are postural synergies.

### Case Study Comparison

Data below are approximate and drawn from public descriptions; verify against current datasheets.

| Hand | Architecture (summary) | Approx. DoF / actuators | Key design idea |
| --- | --- | --- | --- |
| Shadow Dexterous Hand | Tendon-driven fingers, motors in forearm (motor variant) or pneumatic muscles (Air Muscle variant) | ~20 actuated + coupled joints (24 joints total, as commonly stated) | Near-complete human kinematics |
| DLR Hand II | Integrated in-finger motors, harmonic drives | ~13 DoF, 4 fingers (thumb + 3 fingers) | Fully integrated actuation and sensing |
| Allegro Hand | Direct-drive, four fingers (three fingers + thumb) | 16 DoF, 16 actuators | Research platform, robust, lower cost |
| Ability Hand | Linkage-coupled fingers, prosthetic-derived | 6 actuators | Integrated, compact, underactuated |
| Inspire RH56 series | Linkage-coupled fingers, linear actuators | ~6 actuators, ~12 joints | Low-cost, humanoid integration |
| UB Hand / ACT Hand | Biomimetic tendon-driven | 20+ joints | Anatomical replication of extensor mechanism |

### Evaluation Metrics and Benchmarking

| Metric | Definition | Typical measurement |
| --- | --- | --- |
| Grasp taxonomy coverage | Percent of Feix/Cutkosky grasps achievable | Physical trials or simulation |
| Kapandji score | Thumb opposition index, 0–10 | Fingertip reaches defined landmarks |
| Fingertip force | Max sustained and peak normal force | Load cell at fingertip |
| Payload/pull-out force | Max object weight held / pull-out force of cylinder | Standard cylinder test |
| Closing time | Time from open to grasp | High-speed video or logging |
| Repeatability | Fingertip position variance | Optical tracking |
| Benchmark object sets | YCB, NIST manipulation tasks | Success rate and completion time |
| Cycle life | Actuation cycles to failure | Endurance testing |

**Kapandji test:** Originally a clinical test of human thumb opposition, adopted in robotics to grade thumb workspace on a scale of 0 (no contact) to 10 (contact with base of the little finger).

### Common Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Tendon slack or stretch | Creep, thermal cycling, low pretension | Tensioning mechanisms, low-creep fibers, calibration routines |
| Tendon fraying or breakage | Sharp routing edges, small pulley radii | Larger bend radii, guides, sheathing |
| Backlash | Gear clearances, linkage play | Preloaded gearing, flexure joints, backlash compensation in control |
| Overheating | Enclosed motors, continuous stall | Thermal models, current limits, heat spreading, duty-cycle management |
| Sensor drift or crosstalk | Temperature, elastomer viscoelasticity | Recalibration, reference sensors, temperature compensation |
| Skin wear or delamination | Abrasion, adhesive fatigue | Replaceable fingertip covers, textured molds, and reinforcement |
| Joint singularity or lockup | Fully extended or over-flexed poses | Joint limits, singularity-robust inverse kinematics |
| Wiring fatigue | Cable flex through wrist and joints | Flexible PCBs, service loops, strain relief |

### Example: Design Calculation Walkthrough

**Goal:** Size a tendon-driven index finger for a 10 N fingertip force in a pinch posture.

**Assumptions (illustrative):**

- Link lengths: $l_1 = 45\ \text{mm}$, $l_2 = 25\ \text{mm}$, $l_3 = 18\ \text{mm}$
- Pulley radii: MCP 8 mm, PIP 6 mm, DIP 5 mm
- Posture: $q_2 = 30°$, $q_3 = 40°$, $q_4 = 20°$; fingertip force normal to the last link

**Step 1: Compute the Jacobian** (planar flexion chain, ignoring ab/ad):

$$\mathbf{J} =
\begin{bmatrix}
-y_{tip} & -(y_{tip}-y_1) & -(y_{tip}-y_2) \\
x_{tip} & (x_{tip}-x_1) & (x_{tip}-x_2)
\end{bmatrix}$$

where $(x_k, y_k)$ are the positions of joints $k$ and the tip.

**Step 2: Map fingertip force to joint torques:** $\boldsymbol{\tau} = \mathbf{J}^{T}\mathbf{F}$.

**Step 3: Map torques to tendon tensions:** $f_j = \tau_j / r_j$, then add pretension margin $f_{min}$.

**Step 4: Select actuators:** Convert tendon tension to motor torque via the spool radius $r_s$ and gear ratio $N$: $\tau_m = f\,r_s / (N\eta)$, where $\eta$ is the transmission efficiency.

**Step 5: Verify** against thermal, speed, and packaging limits, then iterate.

Sample Python sketch for the planar Jacobian and torque mapping:

```python
import numpy as np

def finger_fk(q, l):
    """Planar FK for 3-joint finger. q, l are length-3 arrays (rad, m)."""
    c = np.cumsum(q)
    p1 = np.array([l[0]*np.cos(c[0]), l[0]*np.sin(c[0])])
    p2 = p1 + np.array([l[1]*np.cos(c[1]), l[1]*np.sin(c[1])])
    p3 = p2 + np.array([l[2]*np.cos(c[2]), l[2]*np.sin(c[2])])
    return np.array([[0.0, 0.0], p1, p2, p3])  # joint and tip positions

def finger_jacobian(q, l):
    pts = finger_fk(q, l)
    tip = pts[3]
    J = np.zeros((2, 3))
    for i in range(3):
        r = tip - pts[i]
        J[:, i] = [-r[1], r[0]]  # z x r for a planar revolute joint
    return J

q = np.deg2rad([30, 40, 20])
l = np.array([0.045, 0.025, 0.018])
J = finger_jacobian(q, l)

# Fingertip force (N) in the base frame; direction chosen normal to last link
phi = np.sum(q)
F = 10.0 * np.array([-np.sin(phi), np.cos(phi)])

tau = J.T @ F                       # joint torques (N·m)
r_pulley = np.array([0.008, 0.006, 0.005])
f_tendon = np.abs(tau) / r_pulley   # simplified: single-acting tendons
print("Joint torques [N·m]:", tau)
print("Tendon tensions [N]:", f_tendon)
```

**Output** (numerical values depend on the chosen posture and force direction):

```plaintext
Joint torques [N·m]: [ ... ]
Tendon tensions [N]: [ ... ]
```

This sketch uses the absolute value of torque as a simplification; a full design must handle antagonistic tendons, the sign of torque, and pretension explicitly.

### Design Trade-Off Summary

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="13">
<title>Dexterity vs. Simplicity Trade-Off (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">Dexterity vs. Simplicity Trade-Off (svg_diagram)</text>
<line x1="70" y1="310" x2="600" y2="310" stroke="#333" stroke-width="2" />
<line x1="70" y1="310" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="335" y="345" text-anchor="middle">Number of Actuators (mechanical / control complexity)</text>
<text x="20" y="180" text-anchor="middle" transform="rotate(-90 20 180)">Manipulation Capability</text>
<path d="M 100 280 Q 250 240 350 150 T 570 70" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="6,4" />
<circle cx="110" cy="275" r="7" fill="#4c78a8" />
<text x="120" y="295" font-size="12">Underactuated adaptive</text>
<circle cx="240" cy="235" r="7" fill="#f58518" />
<text x="250" y="258" font-size="12">Synergy-coupled</text>
<circle cx="380" cy="140" r="7" fill="#54a24b" />
<text x="390" y="163" font-size="12">Fully actuated tendon</text>
<circle cx="560" cy="75" r="7" fill="#e45756" />
<text x="440" y="60" font-size="12">Biomimetic musculoskeletal</text>
</svg>

The curve is a conceptual illustration ([Inference]) showing diminishing returns; it is not derived from measured data.

### Key Points

- The thumb (opposition workspace) is the most impactful single design element for human-like function.
- The 21-DoF digit model (4 per finger, 5 for the thumb) is the standard reference; practical designs typically reduce DoF via coupling and underactuation.
- Tendon-driven designs achieve human-like slimness by placing actuators remotely, at the cost of friction, backlash, and tension management.
- Underactuation leverages postural synergies and adaptive mechanisms for robust grasping with few actuators, but limits in-hand manipulation.
- Compliance (soft pads, SEA, flexure joints) is a foundational design feature, not an afterthought.
- Sensing (proprioception, tactile, slip) must be co-designed with the mechanical structure; retrofitting is difficult.
- Design validation uses grasp taxonomy coverage, Kapandji score, fingertip force, payload, and benchmark object sets.
- Kinematic and grasp models (Jacobian, grasp matrix, friction cones, force closure) provide analytical tools, but real-world performance depends on unmodeled friction, compliance, and control quality; behavior varies with implementation.

### Conclusion

Anthropomorphic hand design is a multi-objective optimization problem spanning kinematics, actuation, transmission, compliance, sensing, and control. No single architecture dominates: fully actuated tendon-driven hands maximize dexterity, underactuated linkage hands maximize robustness and cost-efficiency, and biomimetic designs prioritize anatomical fidelity for research. The correct choice is dictated by the target task set, object variety, payload, packaging limits, and budget. A disciplined process (task definition, grasp coverage analysis, kinematic modeling, actuator sizing, sensor integration, and benchmark-based validation) reduces iteration and yields hands that are functionally effective rather than merely visually humanlike.

### Related Topics

- Tendon-Driven Actuation and Tension Control
- Underactuated and Self-Adaptive Fingers
- Postural Synergies and Low-Dimensional Grasp Control
- Tactile Sensing Technologies for Fingertips
- Soft Robotic Hands and Compliant Grippers
- Grasp Planning and Force-Closure Analysis
- In-Hand Manipulation and Regrasping
- Prosthetic Hand Design and Myoelectric Control
- Series Elastic and Variable Stiffness Actuators
- Learning-Based Dexterous Manipulation (Sim-to-Real)
- Hand Benchmarking Protocols (YCB, NIST, Kapandji)