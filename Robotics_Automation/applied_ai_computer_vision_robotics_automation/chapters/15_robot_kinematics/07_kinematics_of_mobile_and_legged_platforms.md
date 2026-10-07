## Kinematics of Mobile and Legged Platforms


### Overview

Mobile and legged robot kinematics extends the fixed-base manipulator formulation to platforms whose base itself moves through the world, often subject to non-holonomic constraints (restrictions on instantaneous motion direction that do not restrict reachable configurations overall). This chapter covers wheeled mobile robot kinematic models, legged locomotion kinematics, and the distinctive constraint structures that differentiate them from fixed-base manipulator kinematics.

### Holonomic vs. Non-Holonomic Constraints

**Key Points**

- A constraint is **holonomic** if it can be expressed purely as a function of configuration variables (position/orientation), reducing the *dimension* of reachable configuration space
- A constraint is **non-holonomic** if it restricts the *velocity* direction at each instant without reducing the reachable configuration space's dimension — the system can still reach any nearby configuration, just not by moving directly toward it
- **Example**: a standard car cannot move sideways instantaneously (non-holonomic constraint on velocity direction), yet through a sequence of forward/backward/steering motions (parallel parking) it can reach any nearby position and orientation — the constraint restricts the *path*, not the *reachable set*

### Wheeled Mobile Robot Kinematics

#### Differential Drive

**Key Points**

- Two independently-driven wheels on a common axis (plus passive casters for stability); the simplest and most common mobile robot drive configuration
- Given left/right wheel angular velocities $\omega_L, \omega_R$ and wheel radius $r$, wheel separation $L$:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \quad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

where $v$ is forward linear velocity and $\omega$ is angular velocity (turning rate) of the robot body

- The robot's pose evolves via the non-holonomic unicycle model:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \omega$$

- **Key constraint**: the robot cannot move directly sideways (perpendicular to its heading) — this is the canonical non-holonomic constraint in mobile robotics

#### Ackermann Steering (Car-Like)

- Front wheels steer at an angle $\phi$, rear wheels are fixed and drive; models standard automobile kinematics
- Given wheelbase $L$ and steering angle $\phi$:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \frac{v\tan\phi}{L}$$

- **Key Points**: shares the non-holonomic sideways-motion constraint with differential drive, but additionally has a bounded minimum turning radius $R_{min} = L/\tan(\phi_{max})$, a constraint absent from differential drive (which can rotate in place, $R=0$)

#### Omnidirectional (Mecanum/Omni-Wheel) Drive

- Uses specialized wheels with rollers oriented at an angle (Mecanum) or free rollers around the wheel circumference (omni-wheels), allowing force generation in directions not aligned with the wheel's primary rolling axis
- **Key Points**: achieves **holonomic** motion (independent control of $\dot{x}, \dot{y}, \dot{\theta}$ simultaneously) at the cost of increased mechanical complexity, reduced traction/efficiency compared to standard wheels (rollers introduce additional rolling resistance and slippage), and typically higher manufacturing cost
- Kinematic model for a 4-Mecanum-wheel platform relates individual wheel speeds to body-frame velocity via a fixed matrix determined by wheel roller angles and placement geometry, inverting to solve for required wheel speeds given a desired body velocity command

### Mobile Robot Kinematic Models Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300">
\<style\>
.hdr { fill: #4a6fa5; }
.hdrtxt { font-family: sans-serif; font-size: 13px; fill: white; font-weight: bold; }
.cell { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1; }
.celltxt { font-family: sans-serif; font-size: 11px; fill: #222; }
\</style\>
<rect class="hdr" x="20" y="10" width="180" height="35" />
<text class="hdrtxt" x="110" y="32" text-anchor="middle">Property</text>
<rect class="hdr" x="200" y="10" width="190" height="35" />
<text class="hdrtxt" x="295" y="32" text-anchor="middle">Differential Drive</text>
<rect class="hdr" x="390" y="10" width="190" height="35" />
<text class="hdrtxt" x="485" y="32" text-anchor="middle">Ackermann</text>
<rect class="hdr" x="580" y="10" width="190" height="35" />
<text class="hdrtxt" x="675" y="32" text-anchor="middle">Omnidirectional</text>
<rect class="cell" x="20" y="45" width="180" height="40" />
<text class="celltxt" x="30" y="70">Holonomic?</text>
<rect class="cell" x="200" y="45" width="190" height="40" />
<text class="celltxt" x="210" y="70">No</text>
<rect class="cell" x="390" y="45" width="190" height="40" />
<text class="celltxt" x="400" y="70">No</text>
<rect class="cell" x="580" y="45" width="190" height="40" />
<text class="celltxt" x="590" y="70">Yes</text>
<rect class="cell" x="20" y="85" width="180" height="40" />
<text class="celltxt" x="30" y="110">Turn in place?</text>
<rect class="cell" x="200" y="85" width="190" height="40" />
<text class="celltxt" x="210" y="110">Yes (R=0)</text>
<rect class="cell" x="390" y="85" width="190" height="40" />
<text class="celltxt" x="400" y="110">No (min radius)</text>
<rect class="cell" x="580" y="85" width="190" height="40" />
<text class="celltxt" x="590" y="110">Yes</text>
<rect class="cell" x="20" y="125" width="180" height="40" />
<text class="celltxt" x="30" y="150">Mechanical complexity</text>
<rect class="cell" x="200" y="125" width="190" height="40" />
<text class="celltxt" x="210" y="150">Low</text>
<rect class="cell" x="390" y="125" width="190" height="40" />
<text class="celltxt" x="400" y="150">Medium</text>
<rect class="cell" x="580" y="125" width="190" height="40" />
<text class="celltxt" x="590" y="150">High</text>
<rect class="cell" x="20" y="165" width="180" height="40" />
<text class="celltxt" x="30" y="190">Traction efficiency</text>
<rect class="cell" x="200" y="165" width="190" height="40" />
<text class="celltxt" x="210" y="190">High</text>
<rect class="cell" x="390" y="165" width="190" height="40" />
<text class="celltxt" x="400" y="190">High</text>
<rect class="cell" x="580" y="165" width="190" height="40" />
<text class="celltxt" x="590" y="190">Lower (roller slip)</text>
<rect class="cell" x="20" y="205" width="750" height="40" />
<text class="celltxt" x="30" y="230">Typical use: Differential — indoor AMRs; Ackermann — outdoor/road vehicles; Omni — tight-space warehouse robots</text>
</svg>

### Legged Robot Kinematics

**Key Points**

- Each leg is itself a serial kinematic chain (typically 2-3 DOF per leg for simple designs, more for highly articulated legs), analyzed via standard forward/inverse kinematics on a per-leg basis
- The overall body pose is determined by which legs are currently in **stance** (in contact with the ground, forming closed kinematic chains with the ground) versus **swing** (in the air, following an open kinematic chain trajectory) — this stance/swing state changes discretely over the gait cycle, making legged kinematics fundamentally a hybrid (continuous + discrete-mode-switching) system unlike wheeled platforms
- During stance phase, a leg in contact with the ground constrains the body's motion relative to that foot's fixed ground contact point — body forward kinematics during stance is effectively computed by inverting the stance leg's kinematic chain (holding the foot fixed and solving for body pose), the reverse direction from typical swing-leg forward kinematics (holding the body fixed and solving for foot position)

#### Support Polygon and Stability

- The **support polygon** is the convex hull of all ground contact points at a given instant; static stability requires the robot's center of mass (projected vertically) to remain within this polygon
- **Key Points**: quadruped and hexapod robots can maintain static stability with 3+ legs in stance at all times (statically stable gaits), while bipedal robots generally cannot maintain a large support polygon and rely on dynamic balance (actively controlling momentum to remain stable despite a small or momentarily empty support polygon), a fundamentally different control problem from static stability

#### Gait Kinematics

- A gait defines the sequence and timing of which legs are in stance vs. swing over a locomotion cycle; different gaits (walk, trot, gallop for quadrupeds) trade off speed, stability margin, and energy efficiency
- Kinematic gait planning computes each leg's foot trajectory (in swing) and required joint angles (via per-leg inverse kinematics) to execute a specified body velocity while respecting the chosen gait's stance/swing timing pattern

### Legged Gait and Stance/Swing State Machine

```mermaid
stateDiagram-v2
    [*] --> AllStance
    AllStance --> Leg1Swing: gait phase trigger
    Leg1Swing --> AllStance: foot touchdown
    AllStance --> Leg2Swing: gait phase trigger
    Leg2Swing --> AllStance: foot touchdown
    AllStance --> Leg3Swing: gait phase trigger
    Leg3Swing --> AllStance: foot touchdown
    AllStance --> Leg4Swing: gait phase trigger
    Leg4Swing --> AllStance: foot touchdown
```

Note: rendered here as a state diagram per Mermaid syntax conventions; the underlying notation remains within the required fenced/marked block regardless of diagram sub-type.

```mermaid
flowchart TD
    A[Desired body velocity command] --> B[Select gait pattern: walk/trot/gallop]
    B --> C[Determine stance/swing schedule per leg]
    C --> D{Leg currently in stance or swing?}
    D -->|Stance| E[Compute body pose via inverted stance-leg kinematics]
    D -->|Swing| F[Plan foot trajectory for swing leg]
    F --> G[Solve per-leg inverse kinematics for joint angles]
    E --> H[Combine into full-body joint commands]
    G --> H
    H --> I[Check support polygon / dynamic balance margin]
    I --> J[Execute joint commands, advance gait phase]
```

### Practical Considerations

- **Wheel slip and odometry drift**: wheeled kinematic models assume pure rolling without slipping; real-world wheel slip introduces odometry error that grows unbounded over time without external correction (e.g., from visual/LiDAR localization), a practical limitation of dead-reckoning kinematic models regardless of which drive type is used
- **Non-holonomic path planning implications**: motion planners for non-holonomic platforms (differential drive, Ackermann) must generate paths respecting the velocity-direction constraint (e.g., using Dubins or Reeds-Shepp path primitives), unlike holonomic platforms where any straight-line path in configuration space is directly followable
- **Legged platform complexity**: [Inference] the combinatorial stance/swing state space and the need for real-time balance control generally make legged robot kinematics-and-control substantially more computationally and algorithmically demanding than wheeled platforms, though the exact complexity gap depends heavily on the specific gait, terrain, and control architecture employed

### Example

A quadruped robot executing a trotting gait (diagonal leg pairs move together) at a commanded forward velocity of 0.5 m/s:

1. Gait scheduler assigns legs 1&4 (diagonal pair) to swing while legs 2&3 remain in stance, then switches
2. For stance legs, body forward kinematics is computed by treating the stance feet as fixed ground contacts and solving for the resulting body pose consistent with the commanded velocity
3. For swing legs, a foot trajectory (e.g., a smooth arc from lift-off to touchdown position) is generated, and per-leg inverse kinematics solves for the joint angles executing that trajectory
4. Throughout the cycle, the support polygon formed by stance legs is monitored to confirm the (in this case, dynamically-balanced) body trajectory remains within acceptable stability margins

### Conclusion

Mobile and legged platform kinematics both extend fixed-base manipulator kinematics to a moving base, but introduce distinct additional structure: wheeled platforms are primarily characterized by their holonomic/non-holonomic drive constraints, while legged platforms introduce a hybrid discrete-continuous kinematic structure driven by the stance/swing gait cycle and support polygon stability considerations. Both domains build directly on the serial-chain forward/inverse kinematics and Jacobian formulations used for fixed-base manipulators, applied per-wheel or per-leg.

### Related Topics

- Non-holonomic motion planning (Dubins paths, Reeds-Shepp paths)
- Wheel odometry and dead-reckoning error accumulation
- Dynamic balance and zero-moment-point (ZMP) control for bipedal robots
- Gait generation and central pattern generators
- Forward and inverse kinematics of serial chains
- Whole-body control for legged and mobile manipulators
- Terrain-adaptive foot placement planning