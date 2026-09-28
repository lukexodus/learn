## Classification of Kinematic Pairs by Constraint Type

### Overview

Beyond the contact-based classification (lower vs. higher pairs), kinematic pairs can be classified along several independent axes based on the nature of the **constraint** they impose: how motion is limited, how closure (contact maintenance) is achieved, and how many degrees of freedom (DOF) remain. This constraint-based classification is essential for correctly applying mobility equations and for understanding failure modes such as overconstraint and force-closure dependency.

A **kinematic pair** (joint) reduces the 6 DOF of unconstrained relative rigid-body motion (3 translations + 3 rotations in 3D, or 3 DOF in 2D planar motion) down to some smaller number by imposing geometric constraints at the contact interface.

---

### Classification by Degrees of Freedom (DOF) Constrained

This is the most direct constraint-based classification: a pair is categorized by how many of the 6 spatial DOF it removes.

$$f = 6 - c$$

where $f$ is the number of relative DOF remaining and $c$ is the number of constraints imposed by the pair.

| Class | DOF Remaining ($f$) | Constraints Imposed ($c$) | Examples |
| --- | --- | --- | --- |
| Class I | 1 | 5 | Revolute, Prismatic, Screw |
| Class II | 2 | 4 | Cylindrical |
| Class III | 3 | 3 | Spherical, Planar |
| Class IV | 4 | 2 | Cylinder-on-plane contact (higher pair) |
| Class V | 5 | 1 | Sphere-on-plane contact (higher pair) |

**Key Points**

- [Confirmed] This DOF-based classification directly parallels the lower-pair/higher-pair split: Classes I–III correspond to the six lower pairs, while Classes IV–V correspond to common higher pairs.
- The general spatial mobility equation sums constraints across all joints: $M = 6(n-1) - \sum_{i=1}^{j} c_i$, making this classification the direct numerical input to mobility analysis, rather than a separate descriptive scheme.

---

### Classification by Nature of Constraint: Form Closure vs. Force Closure

This classification distinguishes **how** the contact constraint is physically maintained.

**Form-Closed (Self-Closed) Pairs**

The geometry of the mating surfaces itself prevents separation, independent of any external force. The constraint is guaranteed purely by shape.

- **Example:** A pin inside a fully enclosing hole (revolute pair) — the pin cannot separate from the hole regardless of load direction, because the surrounding material geometrically traps it.
- **Example:** A dovetail slide (prismatic pair) — the mating T-shaped or dovetail profile prevents the slider from lifting out perpendicular to the sliding direction.

**Force-Closed (Externally Closed) Pairs**

The contact is maintained only because an external force (gravity, a spring, magnetic attraction, or the mechanism's own operating load) holds the two surfaces together. Remove that force, and the pair separates.

- **Example:** A cam-follower with a flat-faced follower resting on a cam under spring preload — if the spring fails or the cam profile's deceleration exceeds what the spring can compensate for, the follower can lift off (a failure mode called **jump** or **follower float**).
- **Example:** A ball resting in a shallow socket under gravity alone (not a true ball-and-socket joint), or a wheel maintaining contact with a rail under gravity/normal load.

**Key Points**

- [Confirmed] Force-closed pairs are inherently more susceptible to unintended separation under dynamic conditions (high speed, high acceleration, or sudden load reversal) than form-closed pairs, since maintaining contact depends on the closing force continuously exceeding the separating (inertial or external) force.
- [Inference] In high-speed cam mechanism design, spring preload is typically sized specifically to prevent follower float across the full operating speed range, though the exact margin used varies by application and safety factor convention.
- Form closure is generally preferred wherever mechanically feasible (e.g., grooved/track cams instead of open cams) precisely because it removes the dependency on a secondary force source.

```mermaid
flowchart TD
    A[Kinematic Pair Constraint] --> B[Form Closure]
    A --> C[Force Closure]
    B --> B1[Geometry alone prevents separation]
    B1 --> B2[Example: pin in enclosed hole]
    B1 --> B3[Example: dovetail slide]
    C --> C1[External force maintains contact]
    C1 --> C2[Example: spring-loaded cam follower]
    C1 --> C3[Example: gravity-loaded wheel on rail]
    C1 --> C4[Risk: separation / follower float under dynamic load]
```

---

### Classification by Motion Type Permitted

Pairs can also be grouped by the **kind** of relative motion the constraint allows, independent of DOF count.

| Motion Type | Description | Pair Examples |
| --- | --- | --- |
| Turning (rotary) | Pure rotation about a fixed axis | Revolute (R) |
| Sliding (translating) | Pure translation along a fixed axis | Prismatic (P) |
| Rolling | Contact point velocities match (no relative sliding at contact) | Ideal rolling wheel, some gear tooth contact regions |
| Sliding + Rolling (mixed) | Combined rolling and sliding at the contact interface | Most real gear meshes, cam-followers |
| Screwing (helical) | Coupled rotation and translation | Screw pair (H) |
| Spherical (multi-axis rotation) | Rotation about all three axes simultaneously | Ball-and-socket (S) |

**Rolling Without Slipping — Constraint Equation**

For a wheel of radius $R$ rolling without slipping along a flat surface, the kinematic constraint linking the center's translational velocity $v$ to the wheel's angular velocity $\omega$ is:

$$v = R\omega$$

This is a **non-holonomic constraint** in its general (path-dependent) form when extended to 2D rolling — it constrains velocity but does not integrate to a simple constraint on position alone, which distinguishes rolling pairs analytically from all the lower pairs discussed above (which impose **holonomic** constraints, directly expressible as position-level equations).

**Key Points**

- [Confirmed] The holonomic vs. non-holonomic distinction is a separate but related constraint classification: all six standard lower pairs are holonomic, while pure rolling contact (without slipping) introduces a non-holonomic velocity constraint.
- [Unverified] Whether a specific real-world rolling contact should be modeled as ideal rolling, ideal sliding, or mixed rolling-sliding is a modeling decision that depends on friction coefficient, load, and surface conditions particular to the system in question; the classification above describes idealized cases used for initial kinematic analysis.

---

### Classification by Reversibility / Directionality

- **Reversible pairs:** Motion can be driven from either link equally (e.g., a revolute or prismatic pair used in most linkages) — torque/force applied at either end produces equivalent kinematic behavior in reverse.
- **Irreversible (self-locking) pairs:** Motion can be driven from one side but not backdriven from the other, due to friction or geometry (e.g., a worm-and-worm-gear pair, or a screw pair with a lead angle below the friction angle).

**Self-Locking Condition for a Screw Pair**

A screw thread is self-locking (irreversible) when the helix (lead) angle $\lambda$ is less than the friction angle $\phi$ at the thread interface:

$$\lambda < \phi = \tan^{-1}(\mu)$$

where $\mu$ is the coefficient of friction between the mating threads. This directional constraint property is why lead screws and worm gears are widely used in mechanisms requiring **back-drive prevention** (e.g., jacks, some robotic joint actuators).

---

### Summary: Overlapping Classification Schemes

It's important to recognize these classification schemes are **orthogonal** — a single physical pair is described by a combination of them simultaneously:

| Pair | Contact Type | DOF Class | Closure Type | Motion Type | Reversibility |
| --- | --- | --- | --- | --- | --- |
| Door hinge | Lower | Class I (1 DOF) | Form-closed | Turning | Reversible |
| Lead screw (steep thread) | Lower | Class I (1 DOF) | Form-closed | Screwing | Reversible |
| Worm gear | Higher | Class V-like (2 DOF, often simplified) | Form-closed | Sliding + rolling | Irreversible |
| Spring-loaded cam follower | Higher | Class V (5 DOF) | Force-closed | Sliding + rolling | Reversible (follower side) |
| Ball-and-socket joint | Lower | Class III (3 DOF) | Form-closed | Spherical | Reversible |

**Key Points**

- Correctly identifying all applicable classifications for a given pair — not just contact type — is required to predict mechanism behavior fully: DOF class feeds mobility calculations, closure type predicts failure risk, and reversibility determines whether back-driving is mechanically possible.

**Related Topics**

- Lower pairs and higher pairs (contact-based classification)
- Kutzbach and Grübler mobility criteria
- Holonomic vs. non-holonomic constraints in mechanism analysis
- Cam-follower jump and dynamic force analysis
- Self-locking conditions in power screws and worm gearing
- Redundant (overconstrained) and underconstrained kinematic chains