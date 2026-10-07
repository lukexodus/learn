## Humanoid Robot Hands and General-Purpose Manipulation


### Overview

A humanoid robot hand is a multi-fingered end-effector whose kinematics, size, and capabilities are modeled on the human hand. The goal is **general-purpose manipulation**: using one end-effector to grasp, hold, reorient, and use a wide range of objects and human-designed tools without per-task tooling changes. This contrasts with the dominant industrial approach, in which a dedicated gripper is engineered for each part family.

The motivation is that human environments (tools, handles, containers, switches, packaging) are designed around the human hand. A hand with comparable dexterity can in principle operate in that environment unmodified. The engineering trade-off is substantial: more degrees of freedom bring more actuators, more sensors, more wiring, more control complexity, and lower robustness than a two-finger parallel gripper.

**Key Points**

- Dexterity is determined by the combination of kinematic structure (degrees of freedom, finger layout), actuation (torque, speed, backdrivability), sensing (tactile, proprioceptive, visual), and control and learning software. No single factor is sufficient.
- Hand design must trade off dexterity, strength, size and weight, robustness, cost, and controllability.
- General-purpose manipulation remains an open research and engineering problem. Reliability, durability, and cost are the main barriers to broad industrial deployment [Inference: based on the general state of the field; individual products vary].

---

### Human Hand Reference Model

The human hand is the design reference for anthropomorphic hands.

| Feature | Approximate characteristic |
| --- | --- |
| Fingers | Four fingers and one opposable thumb |
| Joints | Roughly 20 to 21 joint degrees of freedom (commonly cited), with each finger having MCP (2 DoF), PIP (1 DoF), and DIP (1 DoF) joints, and the thumb having additional DoF for opposition |
| Total DoF with wrist | Commonly cited as around 27 DoF for the hand and wrist [values vary by modeling convention] |
| Actuation | Muscles in the forearm (extrinsic) and hand (intrinsic), coupled through tendons |
| Sensing | Dense mechanoreceptors, thermoreceptors, proprioceptors, with high fingertip density |
| Compliance | Soft tissue, skin friction, tendon elasticity |

Key functional features worth replicating:

- **Opposable thumb** enabling pinch and wrap grasps
- **Palm** providing a large contact surface and a mounting base for enveloping grasps
- **Fingertip pulp** providing friction and compliant contact
- **Synergies:** coordinated movement patterns that reduce effective control dimensionality

---

### Grasp Taxonomy and Manipulation Types

#### Grasp Types

Common grasp classifications (for example the Cutkosky and Feix taxonomies) divide grasps into:

- **Power grasps:** large contact area with palm and fingers, emphasizing stability and force (cylindrical wrap, spherical wrap, hook)
- **Precision grasps:** fingertip-based, emphasizing fine control (two-finger pinch, tripod, lateral pinch)
- **Intermediate grasps:** mixtures of the two (for example the lateral key grasp)

#### Manipulation Types

| Type | Description | Example |
| --- | --- | --- |
| Prehension | Hold an object stably | Carrying a cup |
| Non-prehensile manipulation | Moves objects without grasping | Pushing, sliding, toppling |
| In-hand manipulation | Reposition or reorient an object within the hand | Rotating a pen, rolling a ball |
| Finger gaiting | Repositioning fingers while others maintain the grasp | Regrasping a tool |
| Tool use | Using a grasped object to act on another | Screwdriver, scissors |
| Bimanual manipulation | Coordinated use of two hands | Opening a jar |

In-hand manipulation requires fine control of contact locations, forces, and (often) rolling and sliding at the contacts, and is considered among the hardest manipulation problems.

---

### Hand Kinematics and Degrees of Freedom

#### Degrees of Freedom and Mobility

For a hand with $n_f$ fingers where finger $i$ has $q_i$ joints, the total number of joint degrees of freedom is

$$n_q = \sum_{i=1}^{n_f} q_i$$

A hand is **fully actuated** if the number of independent actuators equals $n_q$. Many practical hands are **underactuated**, with fewer actuators than joints and mechanical coupling (tendons, linkages, differentials) distributing motion.

#### Forward Kinematics of a Finger

For a serial finger with joint angles $\mathbf{q} = (q_1, \dots, q_k)$, the fingertip pose is

$$\mathbf{T}_{base}^{tip}(\mathbf{q}) = \prod_{j=1}^{k} \mathbf{T}_{j-1}^{j}(q_j)$$

The fingertip velocity relates to joint velocities by the finger Jacobian $\mathbf{J}(\mathbf{q})$:

$$\dot{\mathbf{x}}_{tip} = \mathbf{J}(\mathbf{q})\,\dot{\mathbf{q}}$$

and the joint torques supporting a fingertip force $\mathbf{f}$ are

$$\boldsymbol{\tau} = \mathbf{J}(\mathbf{q})^{T}\mathbf{f}$$

#### Planar Two-Link Finger Example

For a planar finger with link lengths $l_1, l_2$ and joint angles $q_1, q_2$:

$$x = l_1\cos q_1 + l_2\cos(q_1 + q_2)$$



$$y = l_1\sin q_1 + l_2\sin(q_1 + q_2)$$



$$\mathbf{J} = \begin{bmatrix} -l_1\sin q_1 - l_2\sin(q_1+q_2) & -l_2\sin(q_1+q_2) \\ l_1\cos q_1 + l_2\cos(q_1+q_2) & l_2\cos(q_1+q_2) \end{bmatrix}$$

#### Hand Workspace and Dexterity Measures

- **Fingertip workspace overlap:** the shared reachable volume of multiple fingertips, which determines in-hand manipulation capability
- **Manipulability ellipsoid:** characterized by the singular values of $\mathbf{J}$, with the manipulability measure $w = \sqrt{\det(\mathbf{J}\mathbf{J}^{T})}$
- **Kinematic redundancy:** extra DoF allow the hand to meet secondary objectives (avoiding collisions, maximizing grasp quality) without changing fingertip positions

---

### Grasp Mechanics

#### Contact Models

| Model | Transmits | Notes |
| --- | --- | --- |
| Point contact without friction | Normal force only | Idealized, rarely sufficient |
| Point contact with friction (hard finger) | Normal force plus tangential forces within the friction cone | Common basic model |
| Soft finger | Normal force, tangential forces, and torsional moment about the normal | Models fingertip pad deformation |

The Coulomb friction cone constrains each contact force:

$$\|\mathbf{f}_t\| \le \mu\, f_n, \quad f_n \ge 0$$

#### Grasp Matrix

Contact forces map to the net wrench on the object through the **grasp matrix** $\mathbf{G}$:

$$\mathbf{w}_{obj} = \mathbf{G}\,\mathbf{f}_c$$

where $\mathbf{f}_c$ stacks contact forces expressed in contact frames, and $\mathbf{w}_{obj}$ is the resulting 6D force and torque on the object.

#### Force Closure and Form Closure

- **Form closure:** the object is geometrically constrained, independent of friction. For a spatial object, it requires at least 7 frictionless contacts.
- **Force closure:** the grasp can resist any external wrench using contact forces within the friction cones. Frictional point contacts can achieve force closure with as few as 3 contacts in the plane and 4 in space under suitable geometry [commonly cited results from grasp theory; exact conditions depend on geometry and friction].

Force closure requires that for any external wrench $\mathbf{w}_{ext}$ there exist contact forces $\mathbf{f}_c$ inside the friction cones such that $\mathbf{G}\,\mathbf{f}_c = -\mathbf{w}_{ext}$.

#### Grasp Quality Metrics

- **Epsilon metric (Ferrari–Canny):** the radius of the largest ball centered at the origin contained in the grasp wrench space, representing the worst-case wrench resistance for a bounded contact force:

$$\epsilon = \min_{\|\mathbf{w}\|=1}\; \max\{\lambda : \lambda\mathbf{w} \in \mathcal{W}\}$$

where $\mathcal{W}$ is the grasp wrench space.

- **Volume of the grasp wrench space** as a measure of overall capability
- **Distance of contact points from friction cone boundaries** (robustness to friction uncertainty)
- **Manipulability and force isotropy** at the grasp configuration

#### Minimum Grip Force

For a precision pinch holding mass $m$ against gravity with $n$ opposing contacts, friction coefficient $\mu$ and safety factor $S$, a simplified estimate is

$$f_n = \frac{S\,m\,g}{n\,\mu}$$

where $n$ is the number of contacts providing friction against the gravity direction.

**Example:** $m = 0.3$ kg, $\mu = 0.6$, $S = 2$, $n = 2$ contacts:

$$f_n = \frac{2 \times 0.3 \times 9.81}{2 \times 0.6} = 4.9\ \text{N per contact}$$



---

### Actuation Architectures

#### Direct (In-Finger) Actuation

Motors located in the finger or palm directly drive joints, usually through small gearheads.

- Advantages: simple force transmission, compact wiring paths, better control of joint torque
- Limitations: limited volume, heat dissipation in a small enclosure, and increased finger mass and inertia

#### Tendon-Driven Actuation

Cables or tendons run from remote actuators (in the forearm or palm) to the joints, as in the human hand.

- Advantages: low distal mass and inertia, compact fingers, possible compliance via tendon elasticity
- Limitations: friction in tendon routing, tendon stretch and wear, coupling between joints, and tension maintenance

For a tendon-driven finger with joint torque $\tau_j = \sum_k r_{jk}\,T_k$ where $T_k$ is tendon tension and $r_{jk}$ the moment arm of tendon $k$ at joint $j$, the **structure matrix** is $\mathbf{R} = [r_{jk}]$ and

$$\boldsymbol{\tau} = \mathbf{R}\,\mathbf{T}$$

Tendons can only pull, so controlling $n$ joints with antagonistic tendons requires at least $n+1$ tendons.

#### Underactuation and Synergies

Mechanical differentials, linkages, and compliant elements couple joints so a few actuators produce adaptive grasping. Fingers close until blocked by the object, then distal joints continue to wrap. This gives good passive adaptation and robust grasping with simple control, but limits independent joint control and some in-hand manipulation.

A synergy model expresses joint angles as a combination of a low-dimensional synergy vector $\mathbf{s}$:

$$\mathbf{q} = \mathbf{q}_0 + \mathbf{S}\,\mathbf{s}$$

where the columns of $\mathbf{S}$ are synergy patterns (often found by principal component analysis of human grasp data) and $\dim(\mathbf{s}) \ll \dim(\mathbf{q})$.

#### Hydraulic and Pneumatic Actuation

Fluidic actuators (artificial muscles, soft pneumatic chambers) offer high power density and compliance.

- Advantages: inherent compliance, safe interaction, good force-to-weight for some designs
- Limitations: need pumps or compressed air supply, control nonlinearity, leak risk, and bandwidth limits

#### Emerging Actuator Technologies

- **Electrohydraulic (HASEL-type) actuators:** electrostatically driven fluid-filled pouches
- **Dielectric elastomer actuators**
- **Shape-memory alloys:** compact but slow and thermally limited
- **Twisted and coiled polymer artificial muscles**
- **Series elastic and variable-stiffness actuators** for compliance and impact tolerance

Most of these remain at research stage for hand-scale, durable, repeatable deployment [Inference: general state of the field].

#### Backdrivability and Transmission

Low gear ratios and transparent transmissions (quasi-direct drive, cycloidal, or planetary gears with low ratio) improve force sensing from motor current and make interaction safer. High gear ratios increase torque but reduce backdrivability and increase sensitivity to impacts.

#### Actuator Selection Trade-off Summary

| Actuation | Fingertip force | Speed | Compliance | Complexity | Robustness |
| --- | --- | --- | --- | --- | --- |
| Direct motor with gearhead | High | Medium–High | Low (unless series elastic) | Medium | High |
| Tendon-driven (remote motors) | Medium–High | Medium–High | Moderate (elastic tendon) | High | Medium (tendon wear) |
| Underactuated linkage | Medium | Medium | High (adaptive) | Low–Medium | High |
| Pneumatic / soft | Low–Medium | Medium | Very High | Medium | Medium |
| Artificial muscles (research) | Variable | Variable | High | High | Low–Medium |

These are qualitative generalizations, and individual designs differ widely.

---

### Sensing for Dexterous Hands

#### Proprioception

- Joint encoders (magnetic or optical)
- Motor current for torque estimation
- Tendon tension sensors (load cells, strain gauges, elastic tendon displacement)
- Joint torque sensors in some research hands

#### Tactile Sensing

Tactile sensors on fingertips, finger phalanges, and the palm provide contact location, force, slip, and sometimes shape information. Fingertip sensors are most valuable for precision and in-hand manipulation, while palm and phalanx sensing support enveloping grasps and contact localization.

Common approaches include capacitive and piezoresistive arrays, magnetic (Hall-effect) taxels, barometric sensors embedded in soft pads, and vision-based tactile sensors (a camera behind a gel).

#### Vision and Multimodal Sensing

- Wrist or palm cameras for close-range object viewing, which helps with occlusion by the hand during grasp
- External RGB-D cameras for object pose estimation
- Proximity sensors on the palm and fingers for pre-grasp alignment
- Force/torque sensors at the wrist for gross contact force estimation

#### Sensor Fusion

A hand state estimator combines proprioception, tactile data, and vision to estimate in-hand object pose during manipulation, typically through a Kalman filter family, particle filter, or factor-graph optimization.

---

### Hand Architecture

```mermaid
flowchart TB
    subgraph Perception
        A[External cameras / depth]
        B[Wrist and palm cameras]
        C[Tactile arrays]
        D[Joint encoders / motor current]
    end
    subgraph Estimation
        E[Object pose and shape estimation]
        F[Contact state estimation]
        G[Hand state estimation]
    end
    subgraph Planning and Policy
        H[Grasp planner]
        I[Manipulation policy: learned or model-based]
        J[Task planner / language interface]
    end
    subgraph Control
        K[Finger impedance / torque control]
        L[Grasp force controller]
        M[Arm-hand coordination]
    end
    subgraph Hardware
        N[Actuators]
        O[Transmission: tendons, gears, linkages]
        P[Fingers, palm, skin]
    end
    A --> E
    B --> E
    C --> F
    D --> G
    E --> H
    F --> I
    G --> I
    H --> I
    J --> H
    I --> K
    I --> L
    K --> N
    L --> N
    M --> N
    N --> O --> P
```

---

### Representative Hands and Platforms

The following are well-known examples in research and commercial literature. Specifications, availability, and product lines change over time and should be checked against current manufacturer documentation.

| Hand / Platform | Notes |
| --- | --- |
| Shadow Dexterous Hand | Tendon/pneumatic or motor-driven anthropomorphic research hand with roughly 20 actuated DoF (variants differ) |
| Allegro Hand | Four-finger, 16 DoF, fully actuated, widely used in learning research |
| LEAP Hand | Low-cost, open-design dexterous hand used in learning research |
| DLR hands (for example DLR Hand Arm System) | High-performance research hands with variable stiffness actuation |
| Schunk SVH | Five-finger industrial-style anthropomorphic hand |
| Robotiq 3-Finger / 2-Finger adaptive grippers | Underactuated adaptive grippers, widely deployed in industry |
| iCub hand | Tendon-driven hand with tactile sensing for humanoid research |
| Humanoid-platform hands (various vendors) | Several humanoid developers integrate in-house multi-fingered hands, with specifications and sensing varying by product |

Many robot developers have announced new humanoid hands in recent years. Because specifications and availability change rapidly, verify current figures from primary sources rather than relying on secondary summaries.

---

### Control of Dexterous Hands

#### Joint-Level Control

- **Position control:** simple and common, but sensitive to contact stiffness errors
- **Impedance control:** emulates a spring-damper at the joint or fingertip, giving safe interaction

$$\boldsymbol{\tau} = \mathbf{K}_p(\mathbf{q}_d - \mathbf{q}) + \mathbf{K}_d(\dot{\mathbf{q}}_d - \dot{\mathbf{q}}) + \mathbf{g}(\mathbf{q})$$

- **Torque control** with gravity and friction compensation, requiring torque sensing or accurate current-to-torque models

#### Cartesian Fingertip Impedance Control

$$\mathbf{f}_{tip} = \mathbf{K}_x(\mathbf{x}_d - \mathbf{x}) + \mathbf{D}_x(\dot{\mathbf{x}}_d - \dot{\mathbf{x}})$$



$$\boldsymbol{\tau}_{cmd} = \mathbf{J}^{T}\mathbf{f}_{tip}$$

#### Grasp Force Control

Distribute contact forces to balance the object wrench while staying inside friction cones. This is often formulated as an optimization (a quadratic or second-order cone program):

$$\min_{\mathbf{f}_c}\; \|\mathbf{f}_c\|^2 \quad \text{s.t.}\quad \mathbf{G}\,\mathbf{f}_c = -\mathbf{w}_{ext},\;\; \|\mathbf{f}_{t,i}\| \le \mu_i f_{n,i},\;\; f_{n,i} \ge f_{min}$$

#### Hybrid Position/Force Control

Position is controlled along unconstrained directions, and force along constrained directions defined by the contact geometry.

#### In-Hand Manipulation Control

Approaches:

- **Model-based:** contact kinematics and planning with rolling/sliding models, often combined with optimization or model predictive control (MPC) using contact-implicit formulations
- **Learning-based:** reinforcement learning (RL) policies trained in simulation with domain randomization, then transferred to hardware
- **Hybrid:** learned policies with model-based safety or low-level control layers

---

### Learning-Based General-Purpose Manipulation

Recent progress in dexterous manipulation has been driven largely by machine learning, supported by increased simulation and compute capability.

#### Approaches

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Reinforcement learning in simulation (sim-to-real) | Train in physics simulators with randomized parameters | Large data, no hardware wear during training | Sim-to-real gap, reward engineering |
| Imitation learning from demonstrations | Teleoperation or demonstration data trains policies | Data from human skill, simpler reward | Demonstration collection cost, distribution shift |
| Learning from human video | Use human hand video to learn priors or retarget motion | Large available data | Embodiment gap, hand pose estimation noise |
| Teleoperation with motion retargeting | Operator hand motion mapped to the robot hand (gloves, vision-based tracking, VR devices) | Generates data and enables remote operation | Kinematic mismatch, latency |
| Vision-language-action (VLA) models | Large models map images and language to robot actions | Task generalization, language interface | Data hunger, precision limits, safety validation |
| Diffusion and transformer-based policies | Generative sequence models for action trajectories | Multimodal action distributions, strong results in manipulation benchmarks | Inference latency, data requirements |

The effectiveness of any method depends strongly on the task, hardware, and amount of data [Inference]. Claims about general-purpose capability should be evaluated against the specific tasks, success rates, and conditions reported.

#### Hand Retargeting

Mapping human hand poses to robot hand joints is a core operation for teleoperation and learning from human data. A common formulation minimizes the difference between human and robot fingertip positions (and possibly key-vector relationships) subject to joint limits:

$$\min_{\mathbf{q}}\; \sum_{i} \left\| \alpha\,\mathbf{p}^{h}_i - \mathbf{p}^{r}_i(\mathbf{q}) \right\|^2 + \lambda\|\mathbf{q}-\mathbf{q}_{prev}\|^2 \quad \text{s.t.}\quad \mathbf{q}_{min}\le\mathbf{q}\le\mathbf{q}_{max}$$

where $\mathbf{p}^{h}_i$ are scaled human fingertip positions, $\alpha$ is a scale factor, $\mathbf{p}^{r}_i(\mathbf{q})$ are robot fingertip positions from forward kinematics, and $\lambda$ regularizes motion smoothness.

#### Illustrative Retargeting Sketch

```python
import numpy as np
from scipy.optimize import minimize

def retarget(human_tips, robot_fk, q_prev, q_min, q_max,
             scale=1.0, smooth_weight=0.05):
    """
    Map human fingertip targets to robot joint angles by optimization.

    human_tips: (n_fingers, 3) fingertip positions in the hand frame
    robot_fk:   callable q -> (n_fingers, 3) robot fingertip positions
    q_prev:     previous joint solution (warm start, smoothness term)

    Illustrative sketch only. Production teleoperation also needs collision
    handling, filtering of noisy hand tracking, and latency management.
    """
    def cost(q):
        tips = robot_fk(q)
        pos_err = np.sum((scale * human_tips - tips) ** 2)
        smooth = smooth_weight * np.sum((q - q_prev) ** 2)
        return pos_err + smooth

    bounds = list(zip(q_min, q_max))
    result = minimize(cost, q_prev, bounds=bounds, method="L-BFGS-B")
    return result.x
```

#### Sim-to-Real Considerations

- **Domain randomization:** vary friction, mass, object size, actuator gains, delays, and sensor noise
- **System identification:** calibrate simulation parameters to the real hand
- **Contact modeling:** simulators approximate contact, so soft-body and deformable fingertip behavior is difficult to capture
- **Observation design:** choose observations available on hardware (for example proprioception plus limited tactile data), or use teacher-student distillation from privileged simulation state
- **Safety layers:** torque and velocity limits, temperature monitoring, and fault detection around learned policies

---

### Design Trade-offs and Methodology

#### Key Design Questions

1. **Task scope:** Which grasps and in-hand manipulations are required?
2. **DoF and actuator count:** More DoF increase capability but also cost, mass, and failure modes.
3. **Fingertip force and speed:** Match target payload and cycle time.
4. **Size:** Human-scale enables tool use in human environments, and size constrains actuator volume.
5. **Sensing suite:** Which proprioceptive and tactile signals are essential?
6. **Compliance:** Passive compliance improves robustness and safety but reduces precision.
7. **Durability and maintenance:** Number of cycles, replaceable fingertip skins, and serviceability.
8. **Cost and manufacturability.**
9. **Integration:** Wrist and arm interface, power, communication, and software API.

#### Worked Example: Fingertip Force and Actuator Torque Sizing

**Requirement:** a fingertip must apply 10 N normal force with a planar two-link finger at the configuration $q_1 = 40°$, $q_2 = 50°$, with $l_1 = 45$ mm and $l_2 = 30$ mm, force applied along the global $-y$ direction (pressing down), so $\mathbf{f} = (0, -10)^T$ N.

**Jacobian:**

$$J_{11} = -l_1\sin q_1 - l_2\sin(q_1+q_2) = -0.045\sin 40° - 0.030\sin 90° = -0.02893 - 0.03 = -0.05893\ \text{m}$$



$$J_{12} = -l_2\sin(q_1+q_2) = -0.030\ \text{m}$$



$$J_{21} = l_1\cos q_1 + l_2\cos(q_1+q_2) = 0.045\cos 40° + 0.030\cos 90° = 0.03447 + 0 = 0.03447\ \text{m}$$



$$J_{22} = l_2\cos(q_1+q_2) = 0\ \text{m}$$

**Joint torques** $\boldsymbol{\tau} = \mathbf{J}^T\mathbf{f}$:

$$\tau_1 = J_{11}f_x + J_{21}f_y = 0 + 0.03447 \times (-10) = -0.345\ \text{N·m}$$



$$\tau_2 = J_{12}f_x + J_{22}f_y = 0 + 0 = 0\ \text{N·m}$$

**Interpretation:** at this posture, the entire fingertip force is supported by the proximal joint (magnitude 0.345 N·m), and the distal joint carries no torque for a vertical force. This shows how joint torque requirements depend strongly on posture and force direction, so actuator sizing must consider the worst-case postures and force directions, not just one configuration. Adding a safety factor and accounting for transmission efficiency then gives the required motor and gearhead rating.

**Output:** the proximal joint actuator must provide at least about 0.35 N·m at this posture for 10 N of fingertip force, before efficiency and safety margins.

---

### Challenges and Limitations

- **Mechanical complexity and cost:** high DoF multiply parts, assembly effort, and failure points.
- **Durability:** fingertip wear, tendon fatigue, gear damage from impact, and wiring flex fatigue at joints.
- **Power density and thermal limits:** compact actuators run hot under sustained loads.
- **Force versus dexterity:** hands capable of high grip force and fine in-hand manipulation are hard to design in one package.
- **Sensing integration:** wiring and electronics for dense tactile sensing in compact fingers.
- **Control and learning generalization:** policies trained for specific objects or conditions may fail outside their distribution.
- **Sim-to-real gap** for contact-rich tasks.
- **Benchmarking:** no universally accepted benchmark for general-purpose manipulation, which makes comparing hands and policies difficult.
- **Safety:** more powerful, more dexterous hands working near people need validated limits on force, speed, and pinch hazards. Applicable requirements include ISO 10218 and, for collaborative operation, ISO/TS 15066 as determined by risk assessment.
- **Cost-effectiveness against specialized grippers:** for fixed, high-volume tasks, dedicated tooling typically remains cheaper, faster, and more reliable.

---

### Evaluation Metrics

| Metric | Description |
| --- | --- |
| Grasp success rate | Fraction of attempts that acquire and hold an object, reported by object set and conditions |
| Object set diversity | Variety of shapes, sizes, weights, and materials tested |
| In-hand reorientation performance | Success rate and time for reorienting objects to target poses |
| Fingertip force range and resolution | Minimum and maximum controllable force |
| Speed | Finger closing time, cycle time |
| Payload | Maximum mass held |
| Repeatability and positioning accuracy | Consistency of fingertip positions |
| Mean time between failures | Durability under defined cycling |
| Mean time to repair | Maintainability |
| Data efficiency | Amount of data or training needed for a new task |
| Robustness to perturbation | Success under pushes, slip, and misalignment |

---

### Research Frontiers

1. **Anatomically inspired hands** with muscle-tendon-like structures, skin, and compliant joints.
2. **High-density integrated tactile skins** across fingers and palm, with on-device processing.
3. **Robust, repairable designs** with modular fingers and replaceable skins.
4. **Foundation models for manipulation** (vision-language-action models trained on large multi-embodiment datasets) and their adaptation to dexterous hands.
5. **Cross-embodiment transfer:** policies that transfer between different hand designs.
6. **Large-scale teleoperation and data collection infrastructure** for dexterous demonstration.
7. **Contact-rich simulation fidelity** and differentiable simulation for faster policy learning.
8. **Tool use and functional grasping:** grasping objects according to intended function.
9. **Bimanual and whole-body dexterity** coordinated with humanoid locomotion.
10. **Efficient, high-torque-density, backdrivable actuators** for hand-scale packaging.
11. **Certification pathways** for general-purpose humanoid manipulators operating among people.

---

**Key Points**

- Humanoid hands aim to use human-designed tools and environments without custom tooling, at the cost of mechanical, sensing, and control complexity.
- Fundamental concepts include hand kinematics (Jacobian mapping $\boldsymbol{\tau} = \mathbf{J}^T\mathbf{f}$), contact models, the grasp matrix, force closure, and grasp quality metrics.
- Actuation architecture (direct, tendon, underactuated, fluidic) determines force, compliance, mass distribution, and maintainability.
- Tactile and proprioceptive sensing are essential for in-hand manipulation, slip handling, and contact state estimation.
- Learning methods (sim-to-real RL, imitation, VLA and diffusion policies) drive recent progress, but performance depends on task, data, and hardware, and should be evaluated against explicit success criteria.
- Durability, cost, and benchmarking remain principal barriers to broad deployment.

**Conclusion**

Humanoid robot hands and general-purpose manipulation bring together mechanical design, actuation, sensing, control, and machine learning to approach human-level versatility in grasping and in-hand manipulation. Progress in learning-based control and sensing has expanded demonstrated capabilities, yet reliability, durability, cost, and safety validation currently limit use in production settings, where task-specific end-effectors often remain preferable. A sound engineering approach starts from explicit task requirements, selects the minimum dexterity needed, and validates performance with defined metrics.

**Related Topics**

- Grasp planning and synthesis algorithms
- In-hand manipulation and contact-implicit model predictive control
- Tactile sensing and robotic skin integration
- Underactuated and adaptive gripper design
- Teleoperation, motion retargeting, and demonstration data collection
- Vision-language-action models and diffusion policies for manipulation
- Sim-to-real transfer and domain randomization for contact-rich tasks
- Series elastic and variable-stiffness actuation
- Safety standards for humanoid and collaborative manipulators