## Kinematic Chains and Closed Versus Open Loops

### Overview

A **kinematic chain** is an assembly of rigid links connected by kinematic pairs (joints), arranged such that the relative motion between links is constrained in a defined, predictable way. Kinematic chains are the structural backbone of every mechanism: a linkage, a robotic arm, a gear train, and a vehicle suspension are all specific instances of kinematic chains. Chains are classified primarily by their **topology** — specifically, whether the sequence of links forms an **open loop** or a **closed loop** — which fundamentally determines how the chain's mobility and end-point motion are analyzed.

---

### Definitions

**Link:** A rigid body that possesses at least two nodes (attachment points) for connection to other links via joints. Links are classified by node count: binary (2 nodes), ternary (3 nodes), quaternary (4 nodes), etc.

**Kinematic Pair (Joint):** A connection between two links that constrains relative motion (see prior classification by contact type and constraint type).

**Kinematic Chain:** A series of links connected by joints such that relative motion between links is possible and constrained.

A kinematic chain becomes a **mechanism** once one link is fixed (designated the *frame* or *ground link*) and at least one other link is driven as an input.

---

### Open Kinematic Chains

An **open kinematic chain** is a series of links in which at least one link (typically the last one, the "end") connects to only one other link — meaning the chain does not close back on itself. Structurally, an open chain forms a tree (or simple serial path) rather than a loop.

**Key Points**

- [Confirmed] In an open chain, each joint's motion is kinematically independent of the others in the sense that no loop-closure constraint links them — the end-effector pose is a direct, unconstrained function of all joint variables via forward kinematics.
- The total number of DOF of an open chain (with all joints as lower pairs, 1 DOF each) equals the number of joints: $DOF = \sum f_i$.
- Open chains are the dominant topology in serial robotic manipulators, where each joint is independently actuated.

**Example: Forward Kinematics of an Open Serial Chain**

For an $n$-joint open serial chain, the end-effector transformation relative to the base is the sequential product of each joint's local transform:

$$^{0}T_n(\boldsymbol{\theta}) = \,^{0}T_1(\theta_1)\,^{1}T_2(\theta_2) \cdots\, ^{n-1}T_n(\theta_n)$$

Because there is no loop-closure equation, this expression is evaluated directly (no iterative solving required) — this is precisely why forward kinematics is closed-form for open chains, while inverse kinematics is often not.

```mermaid
flowchart LR
    G[Ground/Base] -->|Joint 1| L1[Link 1]
    L1 -->|Joint 2| L2[Link 2]
    L2 -->|Joint 3| L3[Link 3]
    L3 -->|Joint 4| EE[End-Effector]
```

---

### Closed Kinematic Chains

A **closed kinematic chain** is a series of links and joints in which the chain forms one or more closed loops — every link connects to at least two other links, such that following the chain from any starting link eventually returns to that same link.

**Key Points**

- [Confirmed] Closed chains impose **loop-closure constraint equations**: the sum of relative displacement/rotation vectors around any closed loop must return to the starting configuration, which mathematically couples the joint variables together.
- Because of loop-closure coupling, closed-chain mechanisms are generally **not** independently actuated at every joint — a single input (or small number of inputs) drives the entire chain's motion, with the remaining joint variables determined by the constraint equations.
- The four-bar linkage is the canonical minimal closed chain (4 links, 4 revolute joints, 1 DOF).

**Example: Loop-Closure Equation for a Planar Four-Bar Linkage**

For a four-bar linkage with link lengths $L_1$ (ground), $L_2$ (input crank), $L_3$ (coupler), $L_4$ (output rocker), and joint angles $\theta_2, \theta_3, \theta_4$ measured from the ground link, the vector loop-closure equation is:

$$L_2 e^{i\theta_2} + L_3 e^{i\theta_3} - L_4 e^{i\theta_4} - L_1 = 0$$

Separating into real and imaginary parts gives two scalar constraint equations:

$$L_2\cos\theta_2 + L_3\cos\theta_3 - L_4\cos\theta_4 - L_1 = 0$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 - L_4\sin\theta_4 = 0$$

With $\theta_2$ as the single independent input, these two equations are solved simultaneously (typically via trigonometric substitution, e.g., the tangent half-angle method) for the two unknowns $\theta_3$ and $\theta_4$ — a direct numerical demonstration of the 1-DOF constraint coupling all output angles to the single input angle.

```mermaid
flowchart TD
    G[Ground Link L1] --- A[Crank L2]
    G --- D[Rocker L4]
    A --- B[Coupler L3]
    D --- B
    B -.loop closes back to.-> G
```

---

### Comparative Analysis: Open vs. Closed Chains

| Characteristic | Open Chain | Closed Chain |
| --- | --- | --- |
| Topology | Tree / serial path, no loop | One or more closed loops |
| Loop-closure constraint | None | Present (couples joint variables) |
| Forward kinematics | Closed-form, direct computation | May require solving constraint equations |
| Inverse kinematics | Often requires numerical methods | Loop equations directly relate input/output |
| Independent actuation | Typically every joint actuated | Typically only 1 (or few) input joints actuated |
| Structural rigidity (given fixed joint values) | Lower — no closed loop to triangulate | Higher — closed loop provides geometric rigidity |
| Common examples | Serial robot arms, robotic fingers (open chains) | Four-bar linkages, slider-crank, Stewart platforms (closed), suspension linkages |

---

### Mixed and Special Cases

**Hybrid Chains:** Many real mechanisms combine both topologies — e.g., a robotic arm (open chain) with a closed-chain parallel mechanism at the wrist, or a construction excavator (open boom-arm chain actuated by closed four-bar hydraulic-cylinder linkages at each joint).

**Parallel Kinematic Chains:** A special class of closed chain in which multiple independent limbs (often open sub-chains) connect a moving platform to a fixed base in parallel — e.g., the **Stewart platform** (6 parallel limbs, 6 DOF). These are analyzed as closed chains because the limbs collectively form loops through the base and platform, even though each individual limb may itself be a short open chain.

**Key Points**

- [Confirmed] Parallel kinematic chains generally offer higher stiffness and load capacity per unit mass than equivalent-reach serial (open) chains, because load is distributed across multiple closed-loop paths rather than cantilevered through a single serial chain.
- [Inference] Parallel/closed-chain robotic mechanisms typically exhibit a smaller usable workspace relative to serial manipulators of similar size, a common design trade-off, though the exact workspace reduction depends on the specific limb geometry and joint arrangement.

---

### Impact on Degrees-of-Freedom Calculation

The open/closed distinction is what makes the **Kutzbach/Grübler mobility equation** necessary in the first place — for a simple open chain, $DOF$ is trivially the joint count, but closed loops introduce constraint terms that must be explicitly subtracted:

$$M = 3(n-1) - 2j_1 - j_2 \quad \text{(planar, general form)}$$

For a **purely open** planar chain of $n$ links (including ground) connected in series by $n-1$ revolute joints, this reduces trivially to $M = n - 1$ (each joint contributes exactly 1 DOF, with no loop to subtract constraints from). For a **closed** chain, the $-2j_1$ term becomes significant precisely because closing the loop reintroduces constraints that reduce the naive per-joint DOF sum — e.g., the four-bar linkage example above: $n=4$, $j_1=4$, giving $M = 3(3) - 2(4) = 1$, rather than the $4$ DOF a naive open-chain count would suggest.

**Related Topics**

- Kutzbach and Grübler mobility criteria
- Lower pairs and higher pairs (contact-based joint classification)
- Four-bar linkage synthesis and Grashof's criterion
- Parallel kinematic mechanisms (Stewart platforms, delta robots)
- Forward and inverse kinematics of serial manipulators
- Redundant and overconstrained closed-loop mechanisms