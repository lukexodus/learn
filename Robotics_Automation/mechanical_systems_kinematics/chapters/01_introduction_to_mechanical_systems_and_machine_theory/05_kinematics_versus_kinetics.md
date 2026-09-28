## Kinematics versus Kinetics

### Overview

Kinematics and kinetics are the two complementary branches of dynamics that together describe mechanical motion: kinematics addresses the geometry of motion independent of its causes, while kinetics addresses the relationship between motion and the forces and moments that produce it.

### Definitions

#### Kinematics

Kinematics is the study of motion (position, velocity, and acceleration) of points and bodies without reference to the mass or forces causing that motion. It is a purely geometric and time-based description.

**Key Points**

- Concerned exclusively with displacement, velocity, and acceleration as functions of time or of another kinematic variable (e.g., input crank angle)
- Independent of mass, inertia, and force
- Term coined by André-Marie Ampère (1834) from the Greek *kinema* (motion)

#### Kinetics

Kinetics (sometimes called kinetodynamics or simply dynamics in a narrower sense) is the study of the relationship between motion and the forces, moments, and mass properties (inertia) that cause or result from that motion.

**Key Points**

- Governed fundamentally by Newton's second law, $\vec{F} = m\vec{a}$, and its rotational analog, $\vec{M} = I\vec{\alpha}$
- Requires mass, mass moment of inertia, and force/torque data in addition to the kinematic description
- Encompasses both forward problems (given forces, find motion) and inverse problems (given desired motion, find required forces)

### Formal Distinction

| Aspect | Kinematics | Kinetics |
| --- | --- | --- |
| Primary variables | Position, velocity, acceleration | Force, torque, mass, inertia |
| Governing law | Geometric/vector constraint equations | Newton's second law, Euler's equations |
| Requires mass properties? | No | Yes |
| Typical output | Displacement/velocity/acceleration diagrams, trajectories | Required actuator force/torque, joint reaction forces, stress |
| Example question | "How fast does the follower move when the cam rotates at 100 rpm?" | "What torque must the motor supply to achieve that follower motion?" |

### Kinematic Analysis: Governing Relationships

For a rigid body, or a point on a rigid body, the kinematic quantities are related by direct differentiation with respect to time:

$$\vec{v} = \frac{d\vec{r}}{dt}, \qquad \vec{a} = \frac{d\vec{v}}{dt} = \frac{d^2\vec{r}}{dt^2}$$

For a mechanism, kinematic analysis is typically performed via loop-closure equations (vector loop method), relating the input angle (e.g., crank angle $\theta_2$) to the position, velocity, and acceleration of every other link, without any reference to the forces required to produce that motion.

**Example**

For a slider-crank mechanism with crank length $r$, connecting rod length $l$, and crank angle $\theta$, the slider position $x$ is:

$$x = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$$

Differentiating with respect to time (using $\omega = \dot\theta$) yields the slider velocity and acceleration — a purely kinematic result requiring no knowledge of piston mass or gas pressure.

### Kinetic Analysis: Governing Relationships

Kinetics builds directly on a completed kinematic analysis by introducing mass, mass moment of inertia, and applied/reaction forces. The general planar rigid-body equations of motion are:

$$\sum \vec{F} = m\vec{a}_G$$



$$\sum M_G = I_G \alpha$$

Where $m$ is body mass, $\vec{a}_G$ is the acceleration of the center of mass (a kinematic quantity, computed first), $I_G$ is the mass moment of inertia about the center of mass, and $\alpha$ is angular acceleration.

**Example**

Continuing the slider-crank case: once slider acceleration $\ddot{x}$ is known kinematically, the inertial force on the piston is $F_{inertia} = m_{piston}\ddot{x}$. Combined with gas pressure force and rod inertial effects, this yields the crank torque required — a kinetics result that depends on the previously computed kinematics plus mass data.

### The Sequential Relationship

In standard machine design practice, kinematic analysis is performed first and is a necessary prerequisite for kinetic (dynamic force) analysis, since velocity and acceleration terms appear directly in the force and torque equations.

```mermaid
flowchart LR
    A[Mechanism Geometry + Input Motion] --> B[Kinematic Analysis]
    B --> C[Position, Velocity, Acceleration of all links]
    C --> D[Add Mass, Inertia, Applied Forces]
    D --> E[Kinetic Analysis via Newton-Euler Equations]
    E --> F[Joint Reaction Forces, Required Actuator Torque, Stresses]
```

### Sub-Branches and Related Terminology

- **Kinematic synthesis**: the design problem of determining link dimensions to achieve a prescribed motion; purely kinematic (no forces considered)
- **Dynamic force analysis / kinetostatics**: analysis of forces in a mechanism under the assumption that inertial (kinetic) effects are included but the mechanism motion itself is already fully known from kinematics
- **Static force analysis**: a simplified kinetics case where accelerations are assumed zero or negligible ($\vec{a} \approx 0$), reducing Newton's second law to the equilibrium conditions $\sum \vec{F} = 0$, $\sum M = 0$
- **Multibody dynamics**: the general computational framework unifying kinematic constraint equations with kinetic (Newton-Euler or Lagrangian) equations for systems of interconnected rigid or flexible bodies

### Illustrative Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Kinematics vs. Kinetics (svg_diagram)</text>
<rect x="40" y="50" width="280" height="150" rx="8" fill="#ebf8ff" stroke="#2b6cb0" stroke-width="2" />
<text x="180" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a4971">Kinematics</text>
<text x="180" y="105" text-anchor="middle" font-size="11" fill="#333">Position r(t)</text>
<text x="180" y="125" text-anchor="middle" font-size="11" fill="#333">Velocity v = dr/dt</text>
<text x="180" y="145" text-anchor="middle" font-size="11" fill="#333">Acceleration a = dv/dt</text>
<text x="180" y="170" text-anchor="middle" font-size="10" fill="#555" font-style="italic">No mass or force involved</text>
<rect x="380" y="50" width="280" height="150" rx="8" fill="#fff5eb" stroke="#c05621" stroke-width="2" />
<text x="520" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#7c3a0e">Kinetics</text>
<text x="520" y="105" text-anchor="middle" font-size="11" fill="#333">F = m·a</text>
<text x="520" y="125" text-anchor="middle" font-size="11" fill="#333">M = I·α</text>
<text x="520" y="145" text-anchor="middle" font-size="11" fill="#333">Reaction forces, torques</text>
<text x="520" y="170" text-anchor="middle" font-size="10" fill="#555" font-style="italic">Requires mass/inertia data</text>
<line x1="320" y1="125" x2="380" y2="125" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="350" y="115" text-anchor="middle" font-size="9" fill="#333">feeds into</text>
</svg>

### Practical Illustration

Consider a Geneva mechanism used for intermittent indexing:

- The **kinematic** question asks: given a constant-speed driving wheel, what is the angular displacement, velocity, and acceleration profile of the driven (Geneva) wheel over one cycle?
- The **kinetic** question asks: given the mass moment of inertia of the driven wheel and its load, what torque must the driving motor supply throughout the cycle, and what are the peak contact forces at the slot-pin interface?

[Inference] The abrupt acceleration discontinuities characteristic of Geneva mechanism kinematics translate directly into impact-like force spikes in the kinetic analysis, illustrating why kinematic profile smoothness (particularly acceleration and jerk continuity) is a primary design driver for high-speed kinetic performance.

### Related Topics

- Kinematic synthesis methods (Freudenstein's equation, Burmester theory)
- Newton-Euler and Lagrangian formulations for multibody kinetics
- Static force analysis and kinetostatics
- Mass moment of inertia calculation for rigid links
- Jerk and higher-order kinematic derivatives in cam design