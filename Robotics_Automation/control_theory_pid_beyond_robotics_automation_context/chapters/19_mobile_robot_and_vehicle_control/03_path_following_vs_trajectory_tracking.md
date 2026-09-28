## Path Following vs Trajectory Tracking

### Overview

Path following and trajectory tracking are two related but formally distinct problem formulations in mobile robot motion control, both concerned with driving a robot along a desired geometric course, but differing in how that desired course is parameterized and, consequently, in what a "controller error" even means. Confusing the two is a frequent source of both design mistakes and misapplied stability analysis, since the mathematical tools (particularly Brockett's theorem and Lyapunov-based stability arguments) apply differently to each.

### Key Points

- **Trajectory tracking**: The reference is a function of time, $(x_d(t), y_d(t), \theta_d(t))$, and the controller's objective is to drive the state error $q(t) - q_d(t) \to 0$ at the *specific time* each reference point is scheduled for. The robot is penalized both for spatial deviation and for being early or late.
- **Path following**: The reference is a geometric curve $\mathcal{C}$ in the plane, with no time parameterization attached. The controller's objective is to drive the robot's *spatial distance* to the curve to zero, while a separate, often independent, mechanism governs forward speed along the path.
- **Degrees of freedom**: Path following has one more degree of design freedom than trajectory tracking, because the speed profile along the path is not fixed by the reference — this is often exploited to independently optimize speed for other objectives (fuel/energy efficiency, curvature-based speed limits, obstacle avoidance).

### Formal Distinction

For trajectory tracking, the tracking error is defined directly against a moving target:

$$e(t) = q(t) - q_d(t)$$

For path following, the error is instead defined as the distance from the robot's current position to the *nearest point* on the path, commonly decomposed into:

- **Cross-track error** $e_y$: perpendicular distance from the robot to the path.
- **Heading error** $e_\theta$: angular difference between the robot's heading and the path's tangent direction at the closest point.

A common formalization introduces a **virtual reference point** that moves along the path with its own independent progress variable $s$ (arc length), governed by an auxiliary "virtual speed" law $\dot{s} = v_s$ chosen by the designer (e.g., to keep the virtual point ahead of the projection of the robot, or to implement speed profiles). This technique — sometimes called "path parameterization" or use of a "virtual target" — effectively converts a path-following problem into a trajectory-tracking problem in the augmented state $(q, s)$, which is why many path-following controllers in practice reuse trajectory-tracking machinery internally.

### Why the Distinction Matters: Brockett's Theorem

Brockett's theorem states that no smooth, time-invariant, static-state feedback control law can asymptotically stabilize a driftless nonholonomic system to an isolated fixed point in configuration space. This has different implications for each problem:

- **Trajectory tracking** to a *moving* target with persistently exciting reference velocity is not subject to this obstruction — smooth, time-invariant tracking laws (e.g., the Kanayama-style feedback law) exist and provide formal asymptotic stability guarantees, because the target is not a fixed point.
- **Path following**, when the robot's speed along the path is allowed to go to zero at some point (e.g., approaching a cusp or waiting at an obstacle), can encounter the same obstruction as point stabilization, since the effective error dynamics reduce to a fixed-point stabilization problem in that limit.
- **[Inference]** This is one motivating reason many practical path-following architectures actively enforce a minimum forward progress rate away from problematic path geometries, or transition to a dedicated point-stabilization law only in the final docking/parking phase.

### Comparative Summary

| Aspect | Trajectory Tracking | Path Following |
| --- | --- | --- |
| Reference parameterization | Time, $q_d(t)$ | Arc length or geometric curve, no fixed time schedule |
| Error definition | State error vs. scheduled point $q_d(t)$ | Spatial (cross-track/heading) error vs. nearest path point |
| Speed profile | Fixed by the reference trajectory | Free design variable, often chosen independently |
| Timing penalty | Yes — being early/late is itself an error | No — only spatial deviation matters |
| Brockett obstruction | Avoided given persistent excitation of $v_d$ | Can reappear if forward progress is allowed to vanish |
| Typical applications | Rendezvous, formation control, time-critical tasks | Lane-keeping, field robotics, most waypoint navigation |
| Common implementations | Kanayama controller, feedback linearization, MPC with time-indexed reference | Pure pursuit, Stanley controller, path-parameterized virtual target + tracking law |

### The Stanley Controller (Path Following Example)

A concrete, widely used path-following law (originally developed for autonomous road vehicle lane-keeping) directly targets cross-track and heading error rather than a time-indexed reference:

$$\phi = \theta_e + \arctan\left(\frac{k \, e_y}{v}\right)$$

where $\theta_e$ is the heading error relative to the path tangent, $e_y$ is the cross-track error (signed distance from the front axle to the nearest path point), $v$ is the current forward speed, and $k$ is a gain.

**Key characteristics:**

- The first term $\theta_e$ directly aligns the vehicle heading with the path tangent; the second term contributes an additional steering correction proportional to cross-track error, scaled inversely by speed (larger corrections at low speed, gentler corrections at high speed to avoid overcorrection/oscillation).
- Forward speed $v$ is entirely decoupled from this steering law — it can be set by a separate longitudinal controller responding to curvature, traffic, or energy considerations, illustrating the extra design freedom path following affords relative to trajectory tracking.
- **[Inference]** As with pure pursuit, gain $k$ tuning trades off correction aggressiveness against oscillation risk, and is typically tuned empirically per vehicle and speed range.

### Worked Example: Same Scenario, Two Formulations

Consider a robot currently at $(2.0, 1.0)$ with heading $\theta = 0.1\,\text{rad}$, intended to follow a straight-line path along the $x$-axis at constant desired speed.

**As trajectory tracking**: The reference at the current time $t$ might specify $x_d(t) = 3.0$ (a specific scheduled position based on $x_d(t) = v_d t$). If the robot is behind schedule, $e_x = x_d(t) - x(t) = 1.0\,\text{m}$ is treated as tracking error, and the controller increases forward speed to catch up — even if, spatially, the robot is already exactly on the path.

**As path following**: The nearest path point is simply $(2.0, 0)$, giving cross-track error $e_y = 1.0\,\text{m}$ and heading error $e_\theta = 0.1\,\text{rad}$. There is no notion of being "behind schedule" — the controller only cares about closing the lateral offset $e_y$ and aligning heading; forward speed can be chosen independently (e.g., reduced while correcting a large $e_y$, then restored).

This illustrates the core distinction: identical spatial deviation from a straight path produces a *speed-correcting* response under trajectory tracking but a purely *lateral-correcting* response under path following.

### Diagram: Trajectory Tracking vs Path Following Error (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Trajectory Tracking vs Path Following (svg_diagram)</text>

<text x="170" y="55" font-size="13" font-weight="bold" text-anchor="middle" fill="`#3b5fc0`">Trajectory Tracking</text>

<line x1="50" y1="150" x2="290" y2="150" stroke="#999" stroke-width="2" stroke-dasharray="6,4" />

<circle cx="230" cy="150" r="4" fill="`#c0453b`" />

<text x="235" y="145" font-size="10" fill="`#c0453b`">q_d(t): scheduled point</text>

<circle cx="170" cy="150" r="4" fill="`#3b5fc0`" />

<text x="130" y="175" font-size="10" fill="`#3b5fc0`">robot q(t)</text>

<line x1="170" y1="150" x2="230" y2="150" stroke="`#c08a3b`" stroke-width="1.5" marker-end="url(#arrow4)" />

<text x="175" y="130" font-size="10" fill="`#c08a3b`">error = spatial AND timing</text>

<text x="530" y="55" font-size="13" font-weight="bold" text-anchor="middle" fill="`#3b8a4a`">Path Following</text>

<line x1="410" y1="150" x2="650" y2="150" stroke="#999" stroke-width="2" stroke-dasharray="6,4" />

<circle cx="500" cy="150" r="4" fill="`#c0453b`" />

<text x="505" y="145" font-size="10" fill="`#c0453b`">nearest path point</text>

<circle cx="500" cy="110" r="4" fill="`#3b8a4a`" />

<text x="460" y="100" font-size="10" fill="`#3b8a4a`">robot (any progress rate)</text>

<line x1="500" y1="110" x2="500" y2="150" stroke="`#c08a3b`" stroke-width="1.5" marker-end="url(#arrow4)" />

<text x="510" y="130" font-size="10" fill="`#c08a3b`">e_y: spatial only</text>

<text x="50" y="280" font-size="12" fill="`#1a1a1a`">Trajectory tracking: robot must be at the</text>

<text x="50" y="298" font-size="12" fill="`#1a1a1a`">RIGHT place at the RIGHT time.</text>

<text x="50" y="316" font-size="12" fill="`#1a1a1a`">Speed is fixed by the reference.</text>

<text x="410" y="280" font-size="12" fill="`#1a1a1a`">Path following: robot must stay ON</text>

<text x="410" y="298" font-size="12" fill="`#1a1a1a`">the curve; timing/speed is a free,</text>

<text x="410" y="316" font-size="12" fill="`#1a1a1a`">independently chosen variable.</text>

</svg>

### Diagram: Problem Formulation Decision Flow

```mermaid
flowchart TD
    A[Motion control task] --> B{Is timing/schedule part of the requirement?}
    B -->|Yes: must be at position X at time T| C[Trajectory Tracking]
    B -->|No: only spatial adherence to the route matters| D[Path Following]
    C --> E[Reference: q_d of t; error includes timing]
    D --> F[Reference: geometric curve; error is cross-track/heading only]
    F --> G[Speed profile chosen independently]
    D --> H{Forward progress allowed to vanish?}
    H -->|Yes| I[Brockett obstruction can reappear; needs special handling]
    H -->|No, min progress enforced| J[Standard path-following controllers apply: Stanley, pure pursuit]
```

### Common Pitfalls

- **Using a trajectory-tracking controller for a path-following task**: This unnecessarily penalizes the robot for timing deviations when only spatial adherence matters, often producing jerky speed changes as the controller "catches up" to a schedule the task never actually required.
- **Using a path-following controller for a trajectory-tracking task**: If precise timing/rendezvous is actually required (e.g., synchronized multi-robot formation, docking with a moving target), a path-following controller's decoupled speed profile provides no mechanism to enforce it.
- **Forgetting the virtual-target speed law in path following**: If the "nearest point on path" projection is used naively without a well-designed progress law, the effective reference speed can drop to zero near sharp curvature or path re-entry points, silently reintroducing the Brockett obstruction and degrading stability guarantees.
- **Assuming path-following stability results transfer directly from trajectory tracking**: Because the underlying error dynamics differ, a stability proof for a trajectory-tracking law does not automatically apply to a path-following controller built by simply removing the time index — the virtual-target augmentation must be analyzed as its own closed-loop system.

**Next Steps**

- Virtual target / path-parameterization techniques in detail
- Stanley controller and pure pursuit derivations and tuning
- Speed profile generation along a path (curvature-based speed limiting)
- Point stabilization for nonholonomic robots (docking, parking maneuvers)
- Model Predictive Control formulations for both tracking and following problems
- Formation control and multi-robot coordination requiring time-synchronized tracking