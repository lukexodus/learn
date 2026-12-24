## Robot Classes and Morphologies


### Purpose and Framing

A robot's **class** describes what role it plays (industrial, service, field, medical, etc.), while its **morphology** describes its physical form: how its links, joints, wheels, legs, rotors, or fins are arranged and how it interacts with its environment. Morphology largely determines workspace, payload, speed, precision, stability, energy consumption, and the control and perception problems the architecture must solve. Selecting the wrong morphology cannot be repaired by better software; it is among the earliest and most consequential architectural decisions in a robotics project.

**Key Points**

- Class answers *"what job and setting?"*; morphology answers *"what physical form?"*. The two axes are related but not interchangeable.
- Every morphology embodies trade-offs among workspace, payload, speed, precision, stiffness, dexterity, cost, safety, and energy efficiency.
- Morphology defines kinematic structure, and kinematic structure defines the control, planning, and calibration problems.
- Hybrid morphologies (mobile manipulators, legged-wheeled robots, soft-rigid hybrids) are increasingly common but multiply integration complexity.
- Mechanism-level quantities such as degrees of freedom, singularities, and workspace shape should be evaluated during concept design, not after hardware is fixed.

---

### 1. Foundational Concepts

#### 1.1 Links, Joints, and Kinematic Chains

A robot mechanism is modeled as **rigid links** connected by **joints**. Common joint types:

| Joint Type | Motion | DoF | Symbol |
| --- | --- | --- | --- |
| **Revolute (R)** | Rotation about an axis | 1 | R |
| **Prismatic (P)** | Translation along an axis | 1 | P |
| **Cylindrical (C)** | Rotation + translation on same axis | 2 | C |
| **Spherical (S)** | Rotation about a point | 3 | S |
| **Universal (U)** | Two orthogonal rotations | 2 | U |
| **Planar** | Two translations + one rotation | 3 | E |

A **serial chain** connects links end to end from base to end effector. A **parallel chain** connects the base and end platform through multiple independent legs. A **hybrid** mechanism combines both.

#### 1.2 Degrees of Freedom and Mobility

The **degrees of freedom (DoF)** of a mechanism is the number of independent parameters needed to specify its configuration. For spatial mechanisms, the **Grübler–Kutzbach criterion** gives:

$$M = 6(N - 1 - J) + \sum_{i=1}^{J} f_i$$

where $M$ is mobility, $N$ is the number of links (including the ground/base), $J$ is the number of joints, and $f_i$ is the DoF of joint $i$. For planar mechanisms the constant 6 is replaced by 3.

**Example**: A serial 6R arm has $N = 7$ (six moving links plus base), $J = 6$, and $\sum f_i = 6$:

$$M = 6(7 - 1 - 6) + 6 = 6$$

Six DoF are the minimum needed for arbitrary position (3) and orientation (3) of an end effector in 3D space. Arms with fewer DoF cannot reach arbitrary poses; arms with more than six are **kinematically redundant**, permitting obstacle avoidance and posture optimization through the null space of the Jacobian.

#### 1.3 Workspace, Singularities, and Manipulability

- **Reachable workspace**: all points the end effector can reach with at least one orientation.
- **Dexterous workspace**: all points reachable with every orientation.
- **Singularity**: a configuration where the Jacobian $J(\mathbf{q})$ loses rank, causing loss of instantaneous motion capability in some direction and potentially unbounded joint velocities.

The velocity relationship is:

$$\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

**Yoshikawa's manipulability measure** quantifies proximity to singularity:

$$w(\mathbf{q}) = \sqrt{\det\!\big(J(\mathbf{q})\,J(\mathbf{q})^{T}\big)}$$

Values approaching zero indicate a nearby singularity.

#### 1.4 Embodiment and Morphological Computation

The concept of **embodiment** holds that physical form contributes to behavior. **Morphological computation** refers to the phenomenon where body dynamics (passive compliance, elastic tendons, passive-dynamic walking) offload work from the controller. Well-chosen morphology can reduce sensing, computation, and energy requirements.

---

### 2. Top-Level Classification Overview

```mermaid
flowchart TD
    R[Robot Classes and Morphologies] --> F[Fixed-Base Manipulators]
    R --> M[Mobile Robots]
    R --> MM[Mobile Manipulators]
    R --> H[Humanoid and Bio-Inspired]
    R --> S[Soft and Continuum Robots]
    R --> X[Micro / Nano and Modular]
    F --> F1[Articulated]
    F --> F2[SCARA]
    F --> F3[Delta and Parallel]
    F --> F4[Cartesian and Gantry]
    F --> F5[Collaborative Arms]
    M --> M1[Wheeled and Tracked]
    M --> M2[Legged]
    M --> M3[Aerial]
    M --> M4[Aquatic and Underwater]
    M --> M5[Hybrid Locomotion]
    S --> S1[Pneumatic Soft Actuators]
    S --> S2[Tendon-Driven Continuum]
    S --> S3[Concentric Tube]
    X --> X1[Modular Reconfigurable]
    X --> X2[Swarm Units]
    X --> X3[Microrobots]
```

---

### 3. Fixed-Base Manipulators

#### 3.1 Articulated (Serial Revolute) Arms

**Structure**: A chain of typically 4 to 7 revolute joints. The most common industrial configuration is 6R with a spherical (three-intersecting-axes) wrist, which admits closed-form inverse kinematics for many geometries.

**Characteristics**

| Attribute | Typical Behavior |
| --- | --- |
| Workspace | Large, roughly spherical shell |
| Payload | From under 1 kg to over 1,000 kg depending on model |
| Repeatability | Commonly in the range of tens of micrometers to about a millimeter, model-dependent |
| Stiffness | Moderate; compliance accumulates along the chain |
| Strengths | Versatility, dexterity, reach |
| Weaknesses | Lower stiffness and absolute accuracy than parallel or Cartesian designs; singularities at wrist alignment and elbow/shoulder extension |

**Applications**: arc and spot welding, painting, machine tending, assembly, palletizing, dispensing.

**Wrist singularity**: For a spherical wrist, alignment of the first and third wrist axes causes loss of one rotational DoF.

#### 3.2 SCARA

**Structure**: *Selective Compliance Assembly Robot Arm*. Two parallel-axis rotary joints in the horizontal plane plus a vertical prismatic axis and a final rotary axis (RRPR). The structure is stiff vertically and compliant horizontally, which suits peg-in-hole insertion.

**Characteristics**: high speed and repeatability in a planar work envelope, limited reach vertically, generally lower payload.

**Applications**: electronics assembly, screw driving, small-part pick-and-place, dispensing.

#### 3.3 Delta and Other Parallel Robots

**Structure**: Typically three (or four) lightweight arms linking a fixed upper base to a moving lower platform. Actuators sit on the base, so moving mass is small.

**Characteristics**

| Attribute | Typical Behavior |
| --- | --- |
| Speed and acceleration | Very high; among the fastest pick-and-place morphologies |
| Payload | Low to moderate |
| Stiffness | High relative to mass |
| Workspace | Compact, roughly dome- or cylinder-shaped |
| Kinematics | Direct kinematics is the harder problem (multiple solutions); inverse kinematics is comparatively straightforward |

**Related parallel structures**

- **Stewart–Gough platform (hexapod)**: six prismatic actuators connecting base to platform; delivers 6-DoF motion with high stiffness and precision, used in motion simulators, precision positioning, and telescope mounts.
- **Hexapod-style micro-positioners** and **cable-driven parallel robots (CDPRs)**, in which cables replace rigid legs, enabling very large workspaces (stadium cameras, facade work), with the limitation that cables can only pull, not push.

#### 3.4 Cartesian and Gantry Robots

**Structure**: Three orthogonal linear (PPP) axes; **gantry** variants span the workspace overhead with a bridge structure.

**Characteristics**: simple kinematics (decoupled axes), high rigidity, easy scalability of stroke, and excellent absolute accuracy; the footprint is large relative to the workspace and orientation freedom is limited unless a wrist is added.

**Applications**: 3D printing, CNC-style handling, laboratory automation, palletizing, large-format inspection.

#### 3.5 Cylindrical, Polar (Spherical), and Legacy Types

- **Cylindrical (RPP)**: rotary base plus two linear axes; workspace is a cylindrical shell.
- **Polar/spherical (RRP)**: two rotations plus one extension; workspace is a spherical shell. These are historically important and still appear in specialized or legacy installations.

#### 3.6 Collaborative Arms (Cobots)

Cobots are usually 6R or 7R articulated arms designed for shared workspaces. Common design features include lightweight links, torque sensing at joints, rounded geometry, limited speed/force, and power-and-force limiting. Payload and reach are typically lower than for traditional industrial arms of comparable size. Collaborative safety depends on the **application** (tooling, workpiece, speed, human body region contacted), not the arm alone.

#### 3.7 Redundant and Dual-Arm Manipulators

- **7-DoF arms** provide a one-dimensional null space for elbow repositioning without moving the end effector.
- **Dual-arm systems** enable bimanual tasks (assembly, handovers, tool-holding while operating) and mimic human workcell layouts, at the cost of coordinated planning and calibration between arms.

**Comparison of Fixed-Base Morphologies**

| Morphology | Speed | Payload | Accuracy/Stiffness | Workspace/Footprint Ratio | Dexterity |
| --- | --- | --- | --- | --- | --- |
| Articulated | Medium-High | Low-Very High | Medium | High | High |
| SCARA | High | Low-Medium | Medium-High (planar) | Medium | Medium (planar) |
| Delta | Very High | Low | High | Low-Medium | Low (typically 3-4 DoF) |
| Cartesian/Gantry | Low-Medium | Medium-Very High | High | Low (large frame) | Low |
| Hexapod | Low-Medium | Medium-High | Very High | Low | High (small range) |
| Cobot | Low-Medium | Low | Medium | Medium | High |

*Ratings are qualitative and depend on the specific product; consult manufacturer data sheets for measured values.*

---

### 4. End Effectors as Morphological Elements

The end effector is part of the morphology of the manipulation system and often dominates task capability.

| Type | Mechanism | Typical Use | Notes |
| --- | --- | --- | --- |
| **Parallel-jaw gripper** | Two opposing fingers | Rigid, regular parts | Simple, robust, limited generality |
| **Multi-finger / dexterous hand** | Articulated fingers, tendons | In-hand manipulation | High cost, complex control |
| **Vacuum / suction** | Suction cups, ejectors | Boxes, sheets, smooth surfaces | Requires sealable surface; energy use scales with flow |
| **Magnetic** | Electro/permanent magnets | Ferrous parts | Only ferromagnetic materials |
| **Soft / adaptive gripper** | Compliant fingers, granular jamming | Delicate, irregular items | Lower precision and force |
| **Process tools** | Weld torch, spray gun, screwdriver | Application-specific | Often require tool changers |
| **Tool changers** | Quick-change interface | Multi-tool cells | Adds mass, compliance, and interface standard (mechanical, pneumatic, electrical) |

---

### 5. Mobile Robots

#### 5.1 Wheeled Mobile Robots

Wheel arrangements define **kinematic constraints**. Many wheeled robots are **nonholonomic**: they cannot instantaneously move in every direction even though they can eventually reach any pose.

**Differential drive**: two independently driven wheels plus passive casters.

$$\dot{x} = \frac{r}{2}(\omega_R + \omega_L)\cos\theta, \quad \dot{y} = \frac{r}{2}(\omega_R + \omega_L)\sin\theta, \quad \dot{\theta} = \frac{r}{L}(\omega_R - \omega_L)$$

where $r$ is wheel radius, $L$ is the wheel separation, $\omega_R,\omega_L$ are wheel angular velocities, and $(x, y, \theta)$ is the planar pose.

| Drive Type | Holonomic? | Notes |
| --- | --- | --- |
| **Differential drive** | No | Simple, low cost, can spin in place |
| **Ackermann (car-like)** | No | Steering geometry; minimum turning radius; suits outdoor/road |
| **Skid-steer / tracked** | No | Robust on rough terrain; high slip, imprecise odometry |
| **Omnidirectional (Mecanum, omni-wheel)** | Yes (planar) | Move in any planar direction; sensitive to floor flatness, lower payload efficiency, slip |
| **Swerve / steerable-wheel** | Yes (planar) | Independently steered and driven wheels; mechanically complex, efficient |
| **Synchro drive** | Partial | Wheels steered and driven together; orientation of chassis does not follow heading |

**AGV vs. AMR** (refresher): an *Automated Guided Vehicle* follows fixed guidance infrastructure (tape, wire, reflectors), while an *Autonomous Mobile Robot* localizes and plans with onboard sensing and maps.

**Terrain classes**: wheels excel on smooth surfaces; tracks distribute load on soft or uneven ground; rocker-bogie suspensions (as used on planetary rovers) maintain wheel contact over obstacles.

#### 5.2 Legged Robots

Legged morphologies trade mechanical and control complexity for terrain versatility.

| Configuration | Static Stability | Characteristics |
| --- | --- | --- |
| **Bipedal** | Dynamic balance required | Human-compatible environments; hardest balance problem |
| **Quadrupedal** | Statically stable with 3 feet down (creeping gait); dynamic gaits (trot, bound) possible | Good balance, payload, and terrain adaptability |
| **Hexapod (six-legged)** | Very stable (tripod gait keeps 3 legs on ground) | Redundancy against leg failure, high energy use |
| **Monopod / hopping** | Dynamic | Primarily research platforms |

**Stability concepts**

- **Support polygon**: convex hull of ground-contact points. Static stability requires the center of mass (CoM) projection to lie inside it.
- **Zero Moment Point (ZMP)**: point on the ground about which net horizontal moment of active forces is zero; commonly used for biped gait planning. Stability is maintained if the ZMP remains within the support polygon.
- **Capture point / divergent component of motion**: quantity describing where a biped must step to come to rest.

The **cost of transport** normalizes locomotion efficiency:

$$\text{CoT} = \frac{P}{m\,g\,v}$$

where $P$ is power consumption, $m$ is mass, $g$ is gravitational acceleration, and $v$ is speed. Wheeled robots on flat ground generally exhibit lower CoT than legged robots [Inference: actual values vary widely by platform and terrain].

**Actuation trends**: proprioceptive, low-gear-ratio (quasi-direct-drive) electric actuators enable force-transparent legs suited to dynamic locomotion; hydraulic actuation offers high power density at the cost of complexity and noise.

#### 5.3 Aerial Robots (UAVs)

| Type | Lift Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Multirotor** (quad-, hexa-, octocopter) | Multiple fixed-pitch rotors | Hover, VTOL, mechanical simplicity | Short endurance, limited payload fraction |
| **Fixed-wing** | Aerodynamic lift | Endurance, range, efficiency | Requires forward motion; no hover |
| **VTOL hybrid** (tail-sitter, tilt-rotor, quad-plane) | Combined | Hover plus efficient cruise | Mechanical/control complexity |
| **Helicopter (single-rotor)** | Variable-pitch main rotor | Payload efficiency, endurance | Mechanical complexity, maintenance |
| **Flapping-wing / micro air vehicles** | Bio-inspired flapping | Small size, agility | Low payload, research-stage in many cases |

A quadrotor is an **underactuated** system: four rotor thrusts control six DoF of rigid-body motion. Translation is achieved by tilting, which couples attitude and position control. Aerial manipulators (a drone with an arm) add coupled dynamics and center-of-gravity shifts.

#### 5.4 Aquatic and Underwater Robots

| Type | Description | Typical Use |
| --- | --- | --- |
| **ROV** (Remotely Operated Vehicle) | Tethered, operator-controlled | Inspection, intervention, offshore oil and gas |
| **AUV** (Autonomous Underwater Vehicle) | Untethered, pre-programmed or autonomous | Survey, mapping, oceanographic sampling |
| **Underwater glider** | Buoyancy-driven with wings | Long-duration ocean sensing |
| **USV** (Unmanned Surface Vehicle) | Surface craft | Hydrography, patrol, environmental monitoring |
| **Bio-inspired swimmers** | Fish-like or eel-like undulation | Research, quiet operation |

Underwater robots face constraints of pressure, waterproofing, limited RF communication (acoustic modems are low-bandwidth and high-latency), and buoyancy/trim design.

#### 5.5 Hybrid and Reconfigurable Locomotion

Examples include wheel-legged robots (legs terminating in powered wheels), transformable aerial-ground vehicles, amphibious robots, climbing robots (magnetic, suction, or gecko-inspired adhesion), and snake-like robots. Hybrid designs combine advantages but increase mechanical parts count, mass, and control-mode switching complexity.

---

### 6. Mobile Manipulators

A **mobile manipulator** mounts an arm (or arms) on a mobile base, extending the effective workspace at the cost of coupled challenges:

- **Base-arm coordination**: whole-body planning versus sequential "navigate then manipulate."
- **Reduced accuracy**: base localization error adds to arm positioning error; precision tasks often use vision or force feedback to compensate.
- **Stability**: arm motion shifts CoM; tip-over margins must be considered, particularly for tall or narrow bases.
- **Redundancy**: combined DoF (base plus arm) is typically redundant, enabling optimization but requiring a redundancy-resolution strategy.

Common uses: warehouse picking, hospital logistics, machine tending across multiple stations, laboratory automation, inspection with contact sensing.

---

### 7. Humanoid and Bio-Inspired Morphologies

**Humanoids** have torso, two arms, and typically two legs. Rationale: environments, tools, and workflows are built for humans, so a human-like form can operate in them with fewer changes. Trade-offs include high DoF counts (often 20 to 50+), complex balance control, energy use, cost, and safety challenges from a tall, heavy, dynamically balancing body.

**Variants**: full-body humanoids, upper-body humanoids on wheeled bases (a common practical compromise), and android-style robots emphasizing human appearance for social interaction.

**Other bio-inspired forms**

| Inspiration | Morphology | Benefit |
| --- | --- | --- |
| Snakes | Serial chain of modules with many joints | Access confined spaces, pipes, rubble |
| Insects | Hexapod, crawling/hopping/flying micro-robots | Small scale, robustness |
| Fish | Undulating or oscillating fin | Efficient, low-noise swimming |
| Octopus/elephant trunk | Continuum arms | Compliance, reach in clutter |
| Geckos | Adhesive climbing | Vertical surface traversal |

---

### 8. Soft, Continuum, and Compliant Robots

**Rigid-link robots** approximate rigid bodies; **continuum robots** bend continuously along their length; **soft robots** are made of compliant materials that deform with large strains.

| Type | Actuation | Advantages | Challenges |
| --- | --- | --- | --- |
| **Pneumatic soft actuators** (e.g., fluidic elastomer actuators) | Pressurized air/fluid in chambers | Inherently safe, conformal grasping | Nonlinear modeling, hysteresis, need for pumps/valves |
| **Tendon-driven continuum** | Cables routed along a flexible backbone | Slender, access to confined spaces | Friction, tendon-backbone coupling, modeling error |
| **Concentric tube robots** | Pre-curved nested elastic tubes | Very slender, used in minimally invasive surgery | Elastic instability, complex kinematics |
| **Shape memory alloy / electroactive polymer** | Thermal or electrical stimulus | Compact, silent | Slow response (SMA), low force |
| **Variable-stiffness mechanisms** | Jamming, phase-change materials | Adjustable compliance | Added mechanical complexity |

Modeling techniques include **piecewise constant curvature (PCC)** approximations and **Cosserat rod theory**. Control of soft robots remains an active research area; precise accuracy is usually lower than for rigid arms [Inference: depends on application and sensing].

**Series elastic actuators (SEA)** and **variable stiffness actuators (VSA)** bring compliance into otherwise rigid morphologies, improving force control fidelity and impact tolerance.

---

### 9. Modular, Reconfigurable, Swarm, and Micro/Nano Robots

- **Modular self-reconfigurable robots**: identical or heterogeneous modules that connect in different topologies (chain, lattice, mobile) to adapt to tasks. Benefits include versatility and fault tolerance; limitations include mechanical strength, power distribution, and connector reliability.
- **Swarm robotics**: many simple units coordinating through local rules; emphasizes scalability, redundancy, and emergent behavior. Verification of emergent behavior remains challenging.
- **Microrobots and nanorobots**: driven by external fields (magnetic, acoustic, optical) or chemical propulsion; used in research for targeted drug delivery, microassembly, and cell manipulation. Most remain at research or early-clinical stages.

---

### 10. Medical, Exoskeleton, and Wearable Morphologies

| Class | Morphology | Notes |
| --- | --- | --- |
| **Surgical robots** | Multi-arm teleoperated systems, remote-center-of-motion (RCM) mechanisms | RCM constrains motion about a fixed entry point (trocar) |
| **Rehabilitation robots** | End-effector-based or exoskeleton-based | Adjustable assistance, safety monitoring |
| **Exoskeletons** | Wearable rigid or soft structures aligned with human joints | Kinematic alignment with the human body, comfort, and intent detection are central problems |
| **Prosthetics** | Powered limb replacements | Weight, battery, and control interface (EMG, pattern recognition) constraints |

Human-worn devices require **joint axis alignment**, adjustability for anthropometric variation, and stringent safety mechanisms (torque limits, mechanical hard stops, emergency release).

---

### 11. Morphology Selection Framework

Architects should evaluate candidate morphologies against quantified requirements.

```mermaid
flowchart TD
    A[Task and Environment Analysis] --> B{Environment structured?}
    B -- Yes, fixed station --> C{Speed vs payload vs reach}
    B -- No / multi-station --> D{Terrain and access}
    C -- High speed, light parts --> E[Delta or SCARA]
    C -- Large reach, varied tasks --> F[Articulated or Cobot]
    C -- High rigidity, large stroke --> G[Cartesian or Gantry]
    C -- Precision 6-DoF, small range --> H[Hexapod]
    D -- Flat indoor --> I[Wheeled AMR or Mobile Manipulator]
    D -- Rough or stairs --> J[Legged or Tracked]
    D -- Airborne access --> K[Multirotor or Fixed-wing]
    D -- Underwater --> L[ROV or AUV]
    D -- Confined or delicate --> M[Continuum or Soft]
    E --> N[Validate: workspace, singularities, safety, cost]
    F --> N
    G --> N
    H --> N
    I --> N
    J --> N
    K --> N
    L --> N
    M --> N
```

**Weighted decision matrix (example)**

**Example**: choose a morphology for machine tending across three CNC stations spaced 4 m apart, with 15 kg parts.

| Criterion (weight) | Fixed Articulated on Rail | Mobile Manipulator | Gantry |
| --- | --- | --- | --- |
| Payload capability (0.25) | 5 | 3 | 5 |
| Reach/coverage of 3 stations (0.25) | 4 | 5 | 4 |
| Positioning accuracy at station (0.20) | 5 | 3 | 5 |
| Layout flexibility (0.15) | 2 | 5 | 1 |
| Cost and complexity (0.15) | 4 | 2 | 3 |
| **Weighted score** | 4.10 | 3.65 | 3.80 |

The weighted score is computed as:

$$S = \sum_{k} w_k\, s_k$$

For the articulated-on-rail option: $0.25(5) + 0.25(4) + 0.20(5) + 0.15(2) + 0.15(4) = 4.10$.

*Scores are illustrative; a real evaluation would use measured requirements and vendor data.*

---

### 12. Worked Example: Kinematics of a 2-Link Planar Arm

A 2R planar arm (a minimal serial morphology) with link lengths $l_1, l_2$ and joint angles $\theta_1, \theta_2$ has forward kinematics:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2)$$



$$y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2)$$

The Jacobian is:

$$J = \begin{bmatrix} -l_1\sin\theta_1 - l_2\sin(\theta_1+\theta_2) & -l_2\sin(\theta_1+\theta_2) \\ l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2) & l_2\cos(\theta_1+\theta_2) \end{bmatrix}$$

Its determinant simplifies to:

$$\det J = l_1 l_2 \sin\theta_2$$

Singularities occur when $\sin\theta_2 = 0$, that is, when the arm is fully extended ($\theta_2 = 0$) or folded back ($\theta_2 = \pi$). At these poses the end effector cannot move along the direction of the aligned links.

Inverse kinematics (elbow-down/elbow-up solutions):

$$\cos\theta_2 = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1 l_2}$$

**Example**

```python
import numpy as np

def fk(theta1, theta2, l1=1.0, l2=0.8):
    x = l1*np.cos(theta1) + l2*np.cos(theta1 + theta2)
    y = l1*np.sin(theta1) + l2*np.sin(theta1 + theta2)
    return x, y

def jacobian(theta1, theta2, l1=1.0, l2=0.8):
    s1, c1 = np.sin(theta1), np.cos(theta1)
    s12, c12 = np.sin(theta1 + theta2), np.cos(theta1 + theta2)
    return np.array([[-l1*s1 - l2*s12, -l2*s12],
                     [ l1*c1 + l2*c12,  l2*c12]])

def manipulability(theta1, theta2, l1=1.0, l2=0.8):
    J = jacobian(theta1, theta2, l1, l2)
    return np.sqrt(np.linalg.det(J @ J.T))

for th2 in [np.pi/2, np.pi/4, 0.05, 0.0]:
    print(f"theta2={th2:.3f} rad -> w={manipulability(0.3, th2):.4f}")
```

**Output** (approximate; computed values follow $w = l_1 l_2 |\sin\theta_2|$ for this arm)

```plaintext
theta2=1.571 rad -> w=0.8000
theta2=0.785 rad -> w=0.5657
theta2=0.050 rad -> w=0.0400
theta2=0.000 rad -> w=0.0000
```

The manipulability decays to zero as the arm approaches full extension, illustrating how morphology (link arrangement) creates a configuration-dependent loss of dexterity.

---

### 13. Design Trade-Offs and Scaling Considerations

| Design Variable | Effect of Increase | Consideration |
| --- | --- | --- |
| Link length | Larger workspace | Lower stiffness, higher inertia, greater deflection |
| Payload | Requires stronger actuators and links | Higher moving mass, lower speed, greater energy use |
| DoF count | Greater dexterity and redundancy | More actuators, sensors, cost, calibration, failure points |
| Gear ratio | Higher torque, precision | Reduced backdrivability, added friction and backlash |
| Compliance | Safer, more tolerant of contact | Lower positioning accuracy, harder control |
| Robot mass | More stable, higher payload capacity | Higher energy and safety risk on impact |

**Scaling behavior [Inference: general engineering heuristics, not strict laws]**: mass and inertia grow rapidly with linear dimensions (roughly cubic for geometrically similar bodies), while cross-sectional strength grows roughly quadratically. Consequently, larger robots require disproportionately more structural material and actuator power, whereas small robots can achieve high accelerations and relatively large payload-to-weight ratios.

---

### 14. Common Pitfalls

- Selecting a morphology from vendor marketing categories without checking **workspace shape**, **singularity regions**, and **reach at required orientations**.
- Ignoring **cable, hose, and tool-dressing** effects on reachable poses and joint limits.
- Treating a mobile manipulator as a fixed arm for accuracy budgeting; base localization error must be included.
- Assuming omnidirectional wheels perform as well as conventional wheels on uneven or dirty floors.
- Overlooking **thermal, duty-cycle, and payload-moment limits**, which are often more restrictive than the headline payload value.
- Using humanoid or legged forms where a wheeled or fixed morphology meets the requirement more simply and reliably.
- Neglecting serviceability, spare-parts availability, and interface standards (tool flange per ISO 9409-1, for example) during morphology selection.

*Behavior and specifications vary by manufacturer, model, and installation; verify with vendor data and site-specific validation.*

---

### Conclusion

Robot class and morphology jointly determine what a system can physically accomplish and how hard the control, perception, and safety problems will be. A rigorous approach quantifies the task (workspace, payload, cycle time, accuracy, terrain, human interaction), evaluates candidate kinematic structures against those numbers, examines singularities and stability, and accounts for integration effects such as end effectors, cabling, and base coupling. Because morphology is expensive to change after hardware commitment, it deserves early, explicit, and documented trade-off analysis.

---

### Related Topics

- Forward and inverse kinematics of serial and parallel manipulators
- Jacobians, singularities, and redundancy resolution
- Robot dynamics and actuator sizing
- Actuation technologies (electric, hydraulic, pneumatic, series-elastic)
- End-effector and gripper design and selection
- Mobile robot kinematics, odometry, and localization
- Legged locomotion control (ZMP, whole-body control, model predictive control)
- Soft robotics modeling and control
- Workspace analysis and workcell layout optimization
- Human-robot collaboration and morphology-dependent safety