## Nonholonomic Constraints


### Overview

A nonholonomic constraint is a restriction on a mechanical system's **velocity** (or, more generally, on the differentials of its configuration variables) that **cannot be integrated into an equivalent restriction on position alone**. This concept is central to understanding why wheeled Autonomous Mobile Robots (AMRs) — despite having a well-defined position and orientation — cannot move in arbitrary directions at will, and why path planning for such robots requires fundamentally different tools than planning for a point mass or a fully actuated (holonomic) system.

### Formal Definition

**Key Points**

- A system with configuration $\mathbf{q} \in \mathbb{R}^n$ is subject to a **holonomic constraint** if it can be expressed purely as a function of configuration: $f(\mathbf{q}) = 0$. Such a constraint permanently reduces the reachable configuration space (e.g., a door hinge restricts a door to a 1-DOF arc, regardless of how it got there).
- A system is subject to a **nonholonomic constraint** if the restriction is on generalized velocities and cannot be reduced to a constraint on configuration alone: $g(\mathbf{q}, \dot{\mathbf{q}}) = 0$, where this equation is **non-integrable** (there exists no function $f(\mathbf{q})$ whose derivative reproduces $g$).
- The practical consequence: a nonholonomically-constrained system's **instantaneously reachable velocity directions are restricted**, but its **reachable configuration space over time is not** — given enough maneuvering, the system can still reach any configuration in a connected region, just not along an arbitrary straight-line velocity path.

### The Canonical Example: Rolling Wheel / Differential Drive

For a standard wheel rolling without slipping on a plane, with configuration $(x, y, \theta)$ (position and heading), the no-slip condition requires that velocity at the contact point have zero component perpendicular to the wheel's rolling direction:

$$\dot{x}\sin(\theta) - \dot{y}\cos(\theta) = 0$$

**Key Points**

- This equation involves $\dot{x}, \dot{y}, \theta$ — a relationship between configuration ($\theta$) and velocity ($\dot{x}, \dot{y}$) — and **cannot be integrated** into a constraint purely on $(x, y, \theta)$, because $\theta$ itself changes over time as the robot moves, meaning the "allowed direction" of motion is continuously rotating and no fixed algebraic surface in $(x,y,\theta)$-space satisfies it for all time.
- This is precisely the same constraint underlying the **bicycle-model equations** and the differential-drive kinematic equations covered elsewhere in this chapter — the nonholonomic constraint is the formal mathematical statement of "no lateral slip," and the forward-kinematic equations for wheeled robots are the parameterized solution describing motion that satisfies it.
- The practical result: a car-like or differential-drive robot **cannot translate sideways instantaneously**, even though (given enough space to maneuver, e.g., parallel parking) it can eventually reach any nearby lateral position through a sequence of curved motions.

### Holonomic vs. Nonholonomic: Formal Test (Pfaffian Constraints)

Nonholonomic constraints affecting robot motion are typically expressed as **Pfaffian constraints**: linear-in-velocity equations of the form

$$A(\mathbf{q})\,\dot{\mathbf{q}} = 0$$

**Key Points**

- Whether such a constraint is genuinely nonholonomic (non-integrable) or actually holonomic in disguise (integrable) can be tested formally using the **Frobenius theorem**: a Pfaffian constraint is integrable (holonomic) if and only if a specific condition on the Lie brackets of the constraint's associated vector fields vanishes identically.
- For robotics purposes, the practical marker is simpler: if the number of **independent control inputs** is less than the number of **configuration variables** ($m < n$), and the system can still reach any configuration in a connected neighborhood via some sequence of motions, the constraint is nonholonomic. A unicycle/differential-drive/car has 2 control inputs ($v, \omega$ or $v, \delta$) but 3 configuration variables $(x,y,\theta)$ — this DOF mismatch combined with full reachability is the classic signature.

### Controllability Despite Nonholonomicity

**Key Points**

- Although instantaneous velocity directions are restricted, nonholonomic systems used in AMRs are typically **small-time locally controllable (STLC)**: by combining sequences of admissible motions (e.g., alternating steering angle and forward/reverse motion), the robot can approximate any nearby motion, including an effective "sideways" translation, over a longer time horizon.
- This is precisely why **parallel parking** works for a car (a physical demonstration of nonholonomic controllability): a sequence of forward-left, reverse-right, forward-left motions accumulates net lateral displacement despite no single instantaneous motion providing pure lateral velocity.
- Formally, controllability of driftless nonholonomic systems (the class most wheeled AMRs belong to) is analyzed via the **Lie Algebra Rank Condition (LARC)**: computing iterated Lie brackets of the system's control vector fields and checking whether they span the full tangent space at each configuration.

### Consequences for Motion Planning and Control

**Key Points**

- **Path planning** for nonholonomic AMRs cannot simply interpolate a straight line or arbitrary smooth curve between two poses — the generated path must be **kinematically feasible**, i.e., realizable by some valid sequence of control inputs respecting the constraint. This motivates specialized planners such as **Reeds-Shepp curves** (shortest paths for a car that can move forward and backward) and **Dubins paths** (shortest paths for a forward-only car with bounded curvature).
- **Trajectory tracking control** for nonholonomic systems cannot use naive independent PID control on $(x,y,\theta)$ error, since arbitrary combinations of position/heading error are not simultaneously and instantaneously correctable — this is why specialized nonlinear controllers (e.g., the **Pure Pursuit** algorithm, the **Stanley controller**, or feedback linearization approaches specifically derived for the unicycle/bicycle model) are the standard tools rather than generic linear state-space controllers.
- **Brockett's theorem** establishes a foundational negative result: a broad and important class of nonholonomic driftless systems (including the standard unicycle model) **cannot be asymptotically stabilized to a fixed point using any smooth, time-invariant, static state-feedback control law** — this is why practical unicycle/differential-drive stabilizing controllers typically employ either time-varying feedback, discontinuous feedback, or polar-coordinate transformations to circumvent the theorem's restriction.

### System Diagram: Reachable Velocity vs. Reachable Configuration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Instantaneous vs. Long-Horizon Reachability (svg_diagram)</text>


<text x="175" y="60" text-anchor="middle" font-size="13" font-weight="bold">Instantaneous velocity directions</text>

<circle cx="175" cy="200" r="6" fill="#333" />

<line x1="175" y1="200" x2="175" y2="120" stroke="`#1f6feb`" stroke-width="3" marker-end="url(#a1)" />

<line x1="175" y1="200" x2="230" y2="140" stroke="`#1f6feb`" stroke-width="3" marker-end="url(#a1)" />

<line x1="175" y1="200" x2="120" y2="140" stroke="`#1f6feb`" stroke-width="3" marker-end="url(#a1)" />

<line x1="120" y1="260" x2="175" y2="200" stroke="#ccc" stroke-width="2" stroke-dasharray="4,3" />

<text x="175" y="280" text-anchor="middle" font-size="11">Lateral direction: UNREACHABLE</text>

<text x="175" y="300" text-anchor="middle" font-size="11">at this instant</text>



<text x="525" y="60" text-anchor="middle" font-size="13" font-weight="bold">Reachable set (given time to maneuver)</text>

<circle cx="525" cy="200" r="6" fill="#333" />

<circle cx="525" cy="200" r="90" fill="`#eef2ff`" stroke="`#e05d44`" stroke-width="2" stroke-dasharray="5,3" />

<text x="525" y="310" text-anchor="middle" font-size="11">Any nearby pose reachable</text>

<text x="525" y="330" text-anchor="middle" font-size="11">via a curved/maneuvering sequence</text>

</svg>

### Worked Example: Detecting Nonholonomicity

**Example**

Consider a robot with configuration $(x, y, \theta)$ and constraint $\dot{x}\sin\theta - \dot{y}\cos\theta = 0$, written in Pfaffian form $A(\mathbf{q})\dot{\mathbf{q}} = 0$ with $A = [\sin\theta,\ -\cos\theta,\ 0]$.

Attempt to find $f(x,y,\theta)$ such that $\nabla f = A$: this would require $\partial f/\partial x = \sin\theta$ and $\partial f/\partial y = -\cos\theta$ and $\partial f /\partial \theta = 0$. Integrating the first two with respect to $x$ and $y$ gives $f = x\sin\theta + C_1(y,\theta)$ and $f = -y\cos\theta + C_2(x,\theta)$ — for consistency, $f$ would need to simultaneously equal both forms while satisfying $\partial f/\partial\theta = 0$, but differentiating $x\sin\theta - y\cos\theta$ with respect to $\theta$ gives $x\cos\theta + y\sin\theta \neq 0$ in general.

**Output**

No such $f(x,y,\theta)$ exists — the constraint fails the integrability check, confirming it is genuinely nonholonomic. This formally verifies what is physically obvious (a wheel cannot slide sideways), but the same integrability test is essential for correctly classifying constraints in less intuitive multi-body systems (e.g., a robot with multiple coupled wheels or trailers) where physical intuition alone may not clearly indicate whether a given constraint reduces the reachable configuration space or merely limits instantaneous velocity.

### Constraint Classification Flow

```mermaid
flowchart TD
    A[Constraint on system: g of q and qdot equals 0] --> B{Depends only on q, not qdot?}
    B -->|Yes| C[Holonomic constraint: reduces configuration space directly]
    B -->|No, involves qdot| D{Is g integrable into a function of q alone?}
    D -->|Yes, integrable| C
    D -->|No, not integrable| E[Nonholonomic constraint]
    E --> F[Instantaneous velocity directions restricted]
    E --> G[Configuration space itself NOT reduced]
    G --> H[Check controllability: Lie Algebra Rank Condition]
    H -->|Full rank| I[Small-time locally controllable]
    H -->|Rank deficient| J[Some configurations unreachable]
```

### Comparison Table

| Property | Holonomic system | Nonholonomic system |
| --- | --- | --- |
| Constraint form | $f(\mathbf{q}) = 0$ | $g(\mathbf{q},\dot{\mathbf{q}}) = 0$, non-integrable |
| Effective configuration space | Reduced (lower-dimensional manifold) | Unchanged (full dimension, if controllable) |
| Example | Door hinge, prismatic slider, fully-actuated omni base | Differential-drive robot, Ackermann car, tricycle, rolling coin |
| Straight-line interpolation valid for planning? | Yes | No — must respect velocity constraints |
| Typical planners | Direct interpolation, standard optimal control | Reeds-Shepp, Dubins, kinodynamic RRT |
| Stabilizable by smooth static feedback? | Generally yes | Often no (per Brockett's theorem, for driftless systems) |

### Practical Implications for AMR Software Stacks

**Key Points**

- Motion planners for Ackermann, differential-drive, tricycle, and synchro-drive-style AMRs must explicitly encode the nonholonomic constraint as part of the planning problem (e.g., via kinodynamic planning, control-space sampling as in kinodynamic RRT, or curvature-constrained path primitives) — treating the problem as simple point-to-point Euclidean path planning followed by naive path-tracking produces trajectories the robot physically cannot execute.
- By contrast, mecanum/omni-wheel drive systems are (for practical planning purposes) treated as **holonomic**, since their three controllable DOF match their three configuration DOF — this is precisely why the earlier comparison table in this chapter's mecanum coverage marks such systems "Holonomic: Yes," in direct kinematic contrast to Ackermann, differential-drive, and tricycle systems.
- Recognizing which drive architecture is nonholonomic (and to what degree) is a prerequisite for correctly selecting downstream planning and control algorithms — applying a holonomic-assuming planner/controller to a nonholonomic platform is a common and consequential AMR software design error.

**Related Topics**

- Ackermann steering kinematics
- Differential drive kinematics
- Reeds-Shepp and Dubins path planning
- Kinodynamic motion planning (e.g., kinodynamic RRT)
- Brockett's theorem and stabilizability of driftless systems
- Lie Algebra Rank Condition and nonlinear controllability analysis
- Feedback linearization for unicycle/bicycle models