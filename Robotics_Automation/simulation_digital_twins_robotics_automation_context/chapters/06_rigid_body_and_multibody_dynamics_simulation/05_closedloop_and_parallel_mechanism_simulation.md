## Closed-Loop and Parallel Mechanism Simulation

### Defining the Problem: When Trees Are Not Enough

A **closed kinematic loop** exists when a mechanism's links form a cycle — a chain of joints that returns to a link already reached by another path — rather than the strict tree topology (each link having exactly one parent) assumed throughout the articulated body algorithms covered earlier in this chapter. A **parallel mechanism** is a specific and important class of closed-loop system in which multiple independent kinematic chains connect a common base to a common end-effector or platform simultaneously, as opposed to a **serial mechanism** (the single open chain assumed by standard forward-kinematics and ABA/RNEA treatments). Both closed loops and parallel mechanisms violate the single-parent-per-link assumption that makes the standard recursive tree algorithms (ABA, CRBA, RNEA) directly applicable, and require additional simulation machinery beyond what was introduced for tree-structured chains.

### Why Closed Loops Break the Standard Recursive Algorithms

**Key Points**

- The Articulated Body Algorithm's $O(n)$ efficiency, established under articulated body algorithms, depends fundamentally on each link's articulated-body inertia being computable from exactly its child links' already-computed inertias in a single well-defined inward pass — a closed loop breaks this by creating a link that is reachable via two different paths through the mechanism, meaning there is no longer a single unambiguous parent-to-child recursion order that respects the mechanism's true connectivity.
- The standard workaround, briefly introduced under articulated body algorithms, is to conceptually **cut the loop** at one joint, treating the mechanism as a tree for the purposes of running ABA/CRBA/RNEA, and then imposing an explicit **loop-closure constraint** — a Lagrange-multiplier-based or velocity-level constraint condition, formulated using the same Jacobian-based approach as ordinary joint constraints (as covered under joint types and constraint formulations) — that forces the two sides of the cut joint to remain kinematically coincident despite being computed via the tree-structured recursion as if they were independent.
- This hybrid approach (tree recursion plus explicit loop-closure constraint) preserves the $O(n)$ efficiency of the underlying tree-structured computation for the bulk of the mechanism, paying an additional cost only for solving the relatively small number of loop-closure constraint equations — a cost that scales with the number of independent closed loops in the mechanism (frequently small, even for mechanisms with many links) rather than with the total number of links.

```mermaid
flowchart TD
    A["Mechanism with closed kinematic loop(s)"] --> B["Identify and 'cut' one joint per independent loop"]
    B --> C["Resulting structure: valid tree topology"]
    C --> D["Run standard tree algorithms (ABA/CRBA/RNEA) on the cut tree"]
    D --> E["Impose explicit loop-closure constraint(s) at each cut joint"]
    E --> F["Solve combined system: tree dynamics + loop-closure constraints"]
```

### Parallel Mechanisms: A Structurally Important Special Case

**Key Points**

- Parallel mechanisms — where multiple kinematic chains (often called "legs," regardless of whether the mechanism is used for locomotion) connect a shared base to a shared moving platform — are common in specific robotics contexts distinct from typical serial-arm manipulators: **parallel manipulators** (such as Stewart platforms, used for flight simulators and precision positioning, with six independent legs each contributing one degree of constraint to fully determine the platform's six-DOF pose) and increasingly in **legged robot leg mechanisms** themselves, where a single leg may internally use a parallel four-bar or more complex linkage to achieve desired force transmission or workspace characteristics rather than a simple serial chain of revolute joints.
- Parallel mechanisms exhibit **inverse kinematics that is often simpler (frequently closed-form) than their forward kinematics**, which is often the more analytically difficult direction and may require numerical iteration or admit multiple solutions — this is a notable inversion of the typical situation for serial manipulators (introduced under kinematics), where forward kinematics is the simple, direct computation and inverse kinematics is generally the harder, often non-unique problem. This role-reversal is a direct structural consequence of the closed-loop topology: specifying the platform's pose over-determines each leg's required joint values in a way that is often straightforward to solve per-leg, while working backward from arbitrary joint values to a consistent platform pose requires satisfying all legs' loop-closure constraints simultaneously.
- Parallel mechanisms generally offer higher structural stiffness and higher force/payload capacity relative to their mass compared to equivalent-reach serial mechanisms, since applied loads are distributed across multiple parallel chains rather than concentrated through a single chain's joints — a well-established practical motivation for using parallel mechanisms in high-precision or high-load applications despite their added simulation and control complexity. [Inference: the specific stiffness and payload advantage magnitude is mechanism-design-dependent, though the general structural principle is well established in mechanism design literature]

### Numerical Approaches to Closed-Loop Constraint Satisfaction

**Key Points**

- **Coordinate partitioning / cut-joint methods** (as described above) treat the loop-closure condition as an explicit constraint solved alongside the tree-structured dynamics — this is the approach conceptually aligned with the maximal-coordinate-plus-constraint-solver philosophy introduced under constraint solvers, and naturally accommodates the same iterative LCP-style solving techniques already covered in that section, simply applied to loop-closure constraints in addition to ordinary joint and contact constraints.
- **Fully maximal-coordinate formulations** (treating every link with its full 6 degrees of freedom and expressing every joint — including those that close a loop — as an explicit constraint, with no distinction between tree joints and loop-closing joints) sidestep the tree/loop distinction entirely, since a maximal-coordinate solver (as used in Bullet, ODE, and PhysX per comparing physics engines) handles all joints uniformly as constraints regardless of whether the resulting topology happens to form a tree or contain loops — this is precisely why maximal-coordinate engines were noted, under scene description languages and physics engine comparisons, as naturally accommodating closed loops without special-case handling, in contrast to generalized-coordinate engines' need for the cut-joint workaround.
- Specialized closed-loop solvers, such as the Kamino solver within the Newton physics engine (introduced under comparing physics engines), are purpose-built to handle mechanisms with multiple closed loops per limb — such as certain multi-link walking robot leg designs with intricate parallel linkage kinematics — reflecting that generic cut-joint approaches, while functionally correct, may not scale as efficiently or robustly as a solver specifically architected around common closed-loop mechanism patterns encountered in practice. [Unverified: the precise algorithmic advantages of specialized closed-loop solvers over generic cut-joint approaches, and the specific technical mechanisms by which they achieve this, should be confirmed against current technical documentation from the relevant project, since this is an active development area]

### Constraint Drift in Closed-Loop Systems

**Key Points**

- Closed-loop mechanisms are particularly susceptible to the **constraint drift** phenomenon discussed under constraint solvers, since the loop-closure constraint (unlike constraints intrinsic to a tree-structured joint's generalized coordinate) is an *additional*, separately-enforced condition layered on top of the tree-structured dynamics — small numerical errors in satisfying this constraint accumulate over many timesteps exactly as with any other iteratively-solved constraint, and because a closed loop's geometry is often more sensitive to small joint-position errors than an open chain (small errors at multiple joints around the loop must remain mutually consistent to keep the loop physically closed), stabilization techniques (Baumgarte stabilization or post-stabilization position correction, as covered under constraint solvers) are frequently more critical for visually and physically acceptable closed-loop simulation than for open serial chains. [Inference: the relative sensitivity of closed-loop geometry to joint-position error versus open-chain geometry is mechanism-specific, though the general principle that loop-closure constraints compound existing drift concerns is a structural consequence of adding constraints on top of an already-approximate tree solution]
- This drift sensitivity is a key part of why closed-loop mechanism simulation is generally considered more numerically demanding than equivalent-complexity open-chain simulation, and why dedicated engineering attention (careful stabilization tuning, potentially higher solver iteration counts specifically around loop-closure constraints) is often warranted when closed-loop mechanisms are a core part of a simulated robot's kinematic design, rather than treating loop-closure constraints as simply one more constraint indistinguishable in importance from ordinary joint limits or contacts.

### Practical Example: A Four-Bar Linkage Within a Leg Mechanism

**Example**

Consider a legged robot's leg design using an internal four-bar parallel linkage (rather than a simple serial chain of revolute joints) specifically to achieve a desired foot trajectory shape or improved force transmission characteristics at the joint actuators — a design choice covered more extensively under mechanical systems and kinematics. Simulating this leg requires recognizing that the four-bar linkage forms exactly one independent closed loop: one joint within the four-bar linkage would be cut for tree-algorithm purposes, with the remaining three joints of the four-bar forming a valid (if geometrically constrained) tree branch, and an explicit loop-closure constraint imposed at the cut joint enforcing that the linkage's fourth link returns to coincide with where the tree-structured computation would otherwise leave it disconnected. A generalized-coordinate engine without native closed-loop support would require exactly this cut-and-constrain treatment per leg, while a maximal-coordinate engine or a specialized solver such as Kamino would handle the same four-bar linkage's closed-loop structure natively, without requiring the engineer to manually identify and cut a specific joint.

**Conclusion**

Closed-loop and parallel mechanisms represent a structurally distinct simulation challenge from the tree-structured serial and branched chains addressed by standard articulated body algorithms, requiring either an explicit cut-joint-plus-constraint hybrid approach layered on top of tree-structured dynamics, a fully maximal-coordinate formulation that handles all joints uniformly, or a specialized solver purpose-built for common closed-loop patterns. This distinction directly explains several previously-introduced but only briefly noted points across this course — the tree-only limitation of core URDF, the "requires loop-cutting" caveat attached to ABA and CRBA under articulated body algorithms, and the motivation behind Newton's Kamino solver under physics engine comparisons — situating closed-loop handling as a recurring, cross-cutting concern in multi-body dynamics simulation rather than an isolated topic.

**Related Topics**

- Articulated body algorithms for kinematic chains
- Joint types and constraint formulations
- Comparing physics engines: PhysX, Bullet, ODE, DART, MuJoCo, Newton
- Constraint solvers and iterative methods (drift and stabilization)
- Parallel manipulator kinematics (Stewart platforms and related designs)
- Mechanical systems and kinematics of four-bar and parallel linkages