## Classification of Spatial Mechanisms


### Overview

A spatial mechanism is a linkage or joint assembly whose constituent links do not all move within parallel planes, distinguishing it from planar mechanisms (where every point traces a path confined to a single plane or set of parallel planes) and spherical mechanisms (where every point moves on a sphere concentric with a common fixed point). Spatial mechanisms are classified according to the type and arrangement of their kinematic joints, the mobility (degrees of freedom) of the resulting system, and the geometric relationships between successive joint axes.

**Key Points**

- Classification of spatial mechanisms rests on two pillars: the type of joints used (each contributing a specific number of relative degrees of freedom) and the mobility of the overall linkage, computed via spatial mobility formulas
- Unlike planar mechanisms (which use only revolute, prismatic, and a small set of other lower-pair joints, all producing 1-DOF planar constraints), spatial mechanisms employ joints capable of 1 through 5 degrees of freedom, since motion is no longer confined to a plane
- Spatial mechanism analysis and synthesis rely heavily on screw theory and homogeneous transformation methods, since simple planar vector geometry is insufficient to describe general 3D link motion

### Kinematic Joint Types in Spatial Mechanisms

Spatial mechanisms are built from a broader palette of joint types than planar mechanisms, each characterized by the number of relative degrees of freedom (DOF) it permits between the two links it connects:

| Joint (Pair) | Symbol | DOF | Motion Permitted |
| --- | --- | --- | --- |
| Revolute | R | 1 | Rotation about a single axis |
| Prismatic | P | 1 | Translation along a single axis |
| Helical (screw) | H | 1 | Coupled rotation and translation about/along a single axis (fixed pitch) |
| Cylindrical | C | 2 | Independent rotation about and translation along a single axis |
| Universal (Hooke's) | U | 2 | Rotation about two intersecting, perpendicular axes |
| Spherical (ball) | S | 3 | Rotation about all three axes through a common point |
| Planar | E (or Pl) | 3 | Translation in two directions plus rotation about the perpendicular axis |
| Flat (point-plane) contact | — | up to 5 | Unconstrained motion except separation, depending on contact geometry |

Joints permitting 1 DOF (R, P, H) are termed **lower pairs** when contact is surface-to-surface (R, P, H, C, S, E all qualify as lower pairs under Reuleaux's classification, since they maintain conformal surface contact); joints with point or line contact (such as a cam-follower or gear tooth interface) are **higher pairs**.

### Spatial Mobility Formula

The general mobility (degrees of freedom) of a spatial mechanism is computed via the Kutzbach–Grübler criterion, generalized for three-dimensional motion:

$$M = 6(n-1) - \sum_{i=1}^{j} (6 - f_i)$$

where:

- $n$ = total number of links (including the fixed/ground link)
- $j$ = number of joints
- $f_i$ = degrees of freedom permitted by joint $i$

This is the spatial analog of the planar Kutzbach criterion (which uses a coefficient of 3 rather than 6, since a rigid body in a plane has 3 DOF, whereas a rigid body in three-dimensional space has 6 DOF: three translations and three rotations). The equation reflects that each link, before being joined to any other, possesses 6 DOF relative to ground, and each joint removes $(6 - f_i)$ of those freedoms.

**Overconstrained mechanisms**: many practical spatial mechanisms (e.g., certain closed-loop linkages) yield $M \leq 0$ from the general formula yet are observed to move. This occurs because special geometric relationships among the joint axes (parallelism, intersection, or specific angular alignments) introduce redundant constraints that do not actually restrict the physically realizable motion. Such mechanisms are called **overconstrained** or **paradoxical** mechanisms, and their correct mobility analysis requires accounting for the specific geometric dependencies, often via screw-theory-based rank analysis of the constraint system rather than the naive Kutzbach–Grübler count.

### Classification by Structure: Open vs. Closed Chains

- **Open kinematic chains (serial mechanisms)**: a sequence of links connected end-to-end by joints, with one end fixed to ground and the other free (the end-effector). Industrial robot arms are the archetypal example. Mobility of an open chain equals the sum of the individual joint freedoms:



  $$M = \sum_{i=1}^{j} f_i$$
- **Closed kinematic chains**: links form one or more closed loops, such that following a path of links and joints returns to the starting link. Closed spatial chains include spatial four-bar analogs (e.g., RSSR, RSCR mechanisms) and parallel-kinematic manipulators (e.g., the Stewart-Gough platform), where multiple independent closed loops connect a moving platform to a fixed base.
- **Hybrid mechanisms**: combine serial and parallel (closed-loop) sub-chains, common in robotic manipulators that use a parallel mechanism for a wrist or end-effector stage mounted on a serial arm.

### Classification by Joint-Axis Geometry (Spatial Four-Bar Family)

A widely used classification scheme for single-loop spatial mechanisms names them by the sequence of joint types around the loop, since the specific combination determines the mechanism's mobility and motion characteristics. Common single-loop spatial four-bar mechanisms include:

- **RSSR** (Revolute-Spherical-Spherical-Revolute): two revolute joints connected to ground, linked via a coupler with spherical joints at both ends; commonly used to convert rotation between two non-parallel, non-intersecting shafts, and a foundational mechanism in automotive steering and suspension linkage analysis
- **RSSP** (Revolute-Spherical-Spherical-Prismatic): similar to RSSR but with the output link constrained to translate rather than rotate
- **RCCC** (Revolute-Cylindrical-Cylindrical-Cylindrical): a spatial four-bar built entirely from lower pairs with combined rotational/translational freedom, used where a purely lower-pair (rather than spherical-joint) chain is preferred for load-carrying capacity
- **RRSS, RRCC**, and other permutations extend the family further, each yielding distinct coupler-point motion characteristics

Mobility for these single-loop spatial four-bars is computed directly from the Kutzbach–Grübler formula using the joint DOF values in the table above; for example, an RSSR mechanism ($n=4$ links, joints R+S+S+R with $f = 1,3,3,1$) yields:

$$M = 6(4-1) - [(6-1)+(6-3)+(6-3)+(6-1)] = 18 - (5+3+3+5) = 2$$

[Unverified] The interpretation of this $M=2$ result requires care: one DOF corresponds to the mechanism's primary output motion, while the second often corresponds to a "free" spin of the coupler link about the line connecting its two spherical joints, a passive DOF that does not affect the input-output relationship — this decomposition is standard in spatial mechanism theory but the exact passive/active DOF split depends on the specific joint arrangement being analyzed.

### Classification by Motion of the Coupler/Output

- **Spatial function-generation mechanisms**: designed so the output link's rotation or translation follows a prescribed mathematical function of the input link's motion (the spatial analog of planar four-bar function generation)
- **Spatial path-generation mechanisms**: designed so a specific point on the coupler link traces a prescribed three-dimensional curve
- **Spatial motion-generation (rigid-body guidance) mechanisms**: designed so the coupler link passes through a prescribed sequence of spatial positions and orientations (poses)

### Parallel-Kinematic (Platform) Mechanisms

A significant category of spatial mechanisms consists of parallel manipulators, where a moving platform is connected to a fixed base through multiple independent kinematic chains (legs) operating in parallel, as opposed to the single serial chain of a robot arm.

- **Stewart-Gough platform**: six extensible prismatic legs, each connecting the base to the platform through spherical (or universal) joints at each end, providing full 6-DOF spatial positioning of the platform. Widely used in flight simulators and precision positioning systems.
- **Delta robot**: a parallel mechanism using three (or more) arms with parallelogram linkages, constraining the end-effector to pure translation (3-DOF) while eliminating rotational freedom, valued for high-speed pick-and-place applications due to low moving mass
- **Tricept and hexapod hybrid architectures**: combine parallel struts for stiffness with a serial wrist stage for additional orientation freedom

[Inference] Parallel mechanisms are generally preferred over serial mechanisms specifically where high stiffness, high positioning accuracy, and high speed/acceleration are simultaneously required, since actuator mass in a parallel architecture can remain fixed to the base rather than being carried on a moving arm; the specific trade-off against a parallel mechanism's typically smaller and more complex-shaped workspace depends on the particular application's spatial reach requirements.

### Spatial Mechanism Classification Tree

```mermaid
flowchart TD
    A[Spatial Mechanisms] --> B[Open Kinematic Chains / Serial]
    A --> C[Closed Kinematic Chains]
    C --> D[Single-Loop Spatial Linkages]
    C --> E[Multi-Loop / Parallel-Kinematic Mechanisms]
    D --> D1[RSSR, RSSP, RCCC, and related permutations]
    E --> E1[Stewart-Gough Platform - 6 DOF]
    E --> E2[Delta Robot - 3 DOF translation]
    E --> E3[Hybrid serial-parallel architectures]
    A --> F[Overconstrained / Paradoxical Mechanisms]
    F --> F1[Requires screw-theory rank analysis, not naive Kutzbach-Grubler count]
```

### Joint Symbol Notation Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Spatial Joint Types by Degrees of Freedom (svg_diagram)</text>
<g font-family="sans-serif" font-size="12">
<circle cx="80" cy="90" r="6" fill="black" />
<line x1="80" y1="70" x2="80" y2="110" stroke="black" stroke-width="2" />
<text x="80" y="130" text-anchor="middle">Revolute (R)</text>
<text x="80" y="146" text-anchor="middle" font-size="10">1 DOF</text>
<rect x="165" y="75" width="14" height="35" fill="none" stroke="black" stroke-width="2" />
<text x="172" y="130" text-anchor="middle">Prismatic (P)</text>
<text x="172" y="146" text-anchor="middle" font-size="10">1 DOF</text>
<line x1="250" y1="70" x2="250" y2="110" stroke="black" stroke-width="2" />
<path d="M 240 75 Q 260 85 240 95 Q 260 105 240 110" fill="none" stroke="black" stroke-width="1.5" />
<text x="260" y="130" text-anchor="middle">Cylindrical (C)</text>
<text x="260" y="146" text-anchor="middle" font-size="10">2 DOF</text>
<circle cx="350" cy="90" r="14" fill="none" stroke="black" stroke-width="2" />
<line x1="350" y1="76" x2="350" y2="60" stroke="black" stroke-width="2" />
<line x1="336" y1="90" x2="320" y2="90" stroke="black" stroke-width="2" />
<text x="350" y="130" text-anchor="middle">Universal (U)</text>
<text x="350" y="146" text-anchor="middle" font-size="10">2 DOF</text>
<circle cx="450" cy="90" r="16" fill="none" stroke="black" stroke-width="2" />
<circle cx="450" cy="90" r="16" fill="none" stroke="black" stroke-width="1" stroke-dasharray="2,2" transform="rotate(45 450 90)" />
<text x="450" y="130" text-anchor="middle">Spherical (S)</text>
<text x="450" y="146" text-anchor="middle" font-size="10">3 DOF</text>
<rect x="530" y="80" width="50" height="20" fill="none" stroke="black" stroke-width="2" />
<text x="555" y="130" text-anchor="middle">Planar (E)</text>
<text x="555" y="146" text-anchor="middle" font-size="10">3 DOF</text>
</g>
</svg>

### Analytical Tools for Spatial Mechanism Classification

- **Screw theory**: represents general spatial motion as a screw (rotation coupled with translation along the same axis), providing a unified framework for velocity analysis, force/torque (wrench) analysis, and constraint classification across all spatial joint types
- **Denavit-Hartenberg (D-H) parameters**: a standardized convention for assigning coordinate frames to successive links in a spatial (typically serial/open-chain) mechanism, enabling systematic homogeneous transformation matrix chaining for position and orientation analysis
- **Grübler-Kutzbach exceptions and line geometry**: identifying overconstrained mechanisms typically requires examining the Plücker line coordinates of joint axes to detect special geometric dependencies (parallel axes, concurrent axes, or axes lying on a common regulus) that reduce the effective constraint count below the naive sum

### Related Topics

- Screw theory and instantaneous screw axis analysis
- Denavit-Hartenberg parameterization for serial manipulators
- Stewart-Gough platform kinematics and inverse/forward position analysis
- Overconstrained mechanism analysis (Bennett, Bricard, and Myard linkages)
- Delta and parallel robot kinematics
- Spherical four-bar mechanisms and their relation to spatial classification