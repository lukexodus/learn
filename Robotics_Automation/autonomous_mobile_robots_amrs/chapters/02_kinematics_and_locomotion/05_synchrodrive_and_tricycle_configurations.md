## Synchro-Drive and Tricycle Configurations


### Overview

Synchro-drive and tricycle-drive are two distinct wheeled locomotion architectures used in Autonomous Mobile Robots (AMRs), each occupying a different point in the trade-off space between mechanical simplicity, heading control, and payload stability. Both are historically significant in mobile robotics — synchro-drive notably powered early research platforms (e.g., the Nomad 200, B21r), while tricycle configurations remain common in industrial and warehouse AMRs.

### Synchro-Drive Kinematics

**Mechanical Principle**

In a synchro-drive robot, three (or more) wheels are mechanically coupled such that all wheels always point in the same direction and rotate at the same speed, driven by a **single steering motor** and a **single drive motor**, coupled to all wheels via a chain, belt, or gear linkage. Each wheel is independently capable of both rotating (drive) and pivoting (steering about a vertical axis), but the synchronization mechanism forces identical behavior across all wheels simultaneously.

**Key Points**

- Because all wheels always point the same direction and turn at the same rate, the robot chassis itself does **not rotate** during translation — only the wheel assemblies rotate relative to the (typically cylindrical) chassis body.
- The chassis's orientation (heading, $\theta$) can be changed only via a **separate mechanism**: on Nomad-style platforms, the upper chassis is mechanically decoupled from the wheel-steering frame, so the "body" can be rotated independently of the direction of travel — allowing sensors to be pointed independently of the direction of motion.
- This produces a robot with 2 translational DOF and effectively decoupled rotational control, making the low-level drive kinematics resemble a simplified single "virtual wheel" model.

**Kinematic Equations**

Given a common wheel steering angle $\phi$ (heading of travel relative to the chassis reference frame) and common wheel speed $v_w$ (linear speed at the wheel-ground contact), the resulting chassis-frame translational velocity is:

$$v_x = v_w \cos(\phi)$$



$$v_y = v_w \sin(\phi)$$

Since the wheel assembly's rotation is mechanically independent of the chassis body orientation, chassis angular velocity $\dot{\theta}$ is governed by a **separate rotation actuator** (frequently a single motor rotating the upper body/turret relative to the wheel-base frame) and is **not** a function of $v_w$ or $\phi$ — this is the key kinematic distinction from car-like or differential-drive systems, where translation and rotation are coupled through the same drive actuators.

$$\dot{\theta} = \omega_{\text{turret}}$$

This is why synchro-drive is sometimes described as having a kinematic structure similar to an omnidirectional platform in terms of independent heading/translation control, despite using conventional (non-mecanum) wheels — the decoupling is achieved mechanically via the dual-motor/dual-linkage design rather than via wheel roller geometry.

**Key Points**

- Only 2 motors are required regardless of the number of wheels (typically 3), since all wheels are slaved to the same steering and drive linkage — a significant mechanical simplification versus independently-actuated multi-wheel platforms.
- Straight-line tracking tends to be very accurate since all wheels are kinematically forced into perfect agreement (no differential wheel-speed mismatch to induce drift), though the coupling mechanism (chains/belts) introduces its own backlash and maintenance considerations. [Inference: backlash magnitude is implementation-specific and not a universal property of all synchro-drive designs]
- The mechanical coupling linkage (chains, belts, or gear trains connecting all wheel steering pivots) adds complexity, weight, and maintenance burden compared to simpler drive architectures, which has contributed to synchro-drive's decline in favor of differential-drive and omnidirectional designs in modern commercial AMRs.

### System Diagram: Synchro-Drive Mechanism

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Synchro-Drive Coupling (svg_diagram)</text>
<circle cx="350" cy="210" r="150" fill="#eef2ff" stroke="#333" stroke-width="2" />
<text x="350" y="120" text-anchor="middle" font-size="12">Chassis body (independently rotatable)</text>

<g transform="translate(350,290) rotate(20)">
<rect x="-8" y="-20" width="16" height="40" fill="#1f6feb" />
</g>
<g transform="translate(460,150) rotate(20)">
<rect x="-8" y="-20" width="16" height="40" fill="#1f6feb" />
</g>
<g transform="translate(240,150) rotate(20)">
<rect x="-8" y="-20" width="16" height="40" fill="#1f6feb" />
</g>

<circle cx="350" cy="210" r="105" fill="none" stroke="#e05d44" stroke-width="2" stroke-dasharray="6,4" />
<text x="350" y="345" text-anchor="middle" font-size="11" fill="#e05d44">Steering coupling linkage (chain/belt)</text>

<text x="350" y="400" text-anchor="middle" font-size="11" fill="#555">All 3 wheels share identical steering angle φ and speed v_w</text>

</svg>

### Tricycle-Drive Kinematics

**Mechanical Principle**

A tricycle-drive AMR uses two fixed (non-steering) rear wheels for support and, in the most common configuration, a **single front wheel that is both steered and driven** — combining the drive and steering functions into one wheel assembly. This differs from the Ackermann model (which uses two separately-angled steering front wheels) by employing exactly one steerable/driven wheel.

**Key Points**

- The single front wheel provides both propulsion torque and steering angle, while the two rear wheels are typically **passive casters or fixed wheels** providing structural support only.
- This is kinematically a **bicycle-model equivalent** to Ackermann steering, but with a single physical wheel implementing the "virtual front wheel" of the bicycle model directly — no need for a trapezoidal linkage to compute differing inner/outer wheel angles.
- Tricycle-drive is common in industrial tow tractors, forklift-style AMRs, and pallet trucks, where the front-wheel-drive/steer unit is a robust, standalone assembly.

**Kinematic Equations**

Using wheelbase $L$ (distance from front wheel to rear axle), front wheel steering angle $\delta$, and front wheel linear speed $v_f$:

$$\dot{x} = v_f \cos(\delta) \cos(\theta)$$



$$\dot{y} = v_f \cos(\delta) \sin(\theta)$$



$$\dot{\theta} = \frac{v_f \sin(\delta)}{L}$$

Here $\theta$ is the chassis heading and $(x,y)$ tracks the position of the rear axle midpoint, following the same modeling convention as the standard bicycle model. If instead $v$ is defined as the reference velocity at the rear axle midpoint (rather than at the front wheel contact point), the equations reduce to the identical form as Ackermann/bicycle-model equations:

$$\dot{\theta} = \frac{v}{L}\tan(\delta)$$

**Key Points**

- Tricycle-drive shares the same **nonholonomic constraint** as Ackermann steering: the rear axle cannot move laterally, and minimum turning radius is bounded by $L$ and $\delta_{\max}$.
- Because there is only one drive/steer wheel (versus two independently-actuated front wheels in some Ackermann designs), mechanical design is simpler, but traction is concentrated on a single ground-contact point — a disadvantage on low-friction or uneven surfaces, and a potential stability concern under heavy braking or acceleration.
- Weight distribution matters significantly: if the front wheel is under-loaded (e.g., most payload mass is toward the rear), traction and thus achievable acceleration/deceleration are reduced.

### System Diagram: Tricycle-Drive Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Tricycle-Drive Configuration (svg_diagram)</text>
<rect x="220" y="120" width="260" height="160" rx="10" fill="#eef2ff" stroke="#333" stroke-width="2" />

<rect x="200" y="140" width="16" height="40" fill="#555" />
<rect x="200" y="220" width="16" height="40" fill="#555" />
<text x="130" y="165" font-size="12">Rear wheel (fixed/caster)</text>
<text x="130" y="255" font-size="12">Rear wheel (fixed/caster)</text>

<g transform="translate(500,200) rotate(25)">
<rect x="-10" y="-24" width="20" height="48" fill="#1f6feb" />
</g>
<text x="520" y="150" font-size="12">Front wheel</text>
<text x="520" y="168" font-size="12">(driven + steered, δ)</text>
<line x1="208" y1="200" x2="500" y2="200" stroke="#999" stroke-width="2" stroke-dasharray="4,4" />
<text x="300" y="195" font-size="12">L (wheelbase)</text>
</svg>

### Comparison Table

| Property | Synchro-Drive | Tricycle-Drive | Ackermann |
| --- | --- | --- | --- |
| Steered wheels | All wheels (coupled) | 1 front wheel | 2 front wheels (independent angles) |
| Driven wheels | All wheels (coupled) | 1 front wheel | Typically rear wheels |
| Motors required | 2 (drive + steer, shared) | 2 (drive + steer, front wheel) | 3+ (steer × 2, drive) |
| Chassis body rotation | Independently actuated | Coupled to travel direction | Coupled to travel direction |
| Nonholonomic | Effectively decoupled (like omnidirectional heading control) | Yes | Yes |
| Traction distribution | Even (all wheels driven) | Concentrated (1 wheel) | Even (2 driven wheels) |
| Common AMR application | Legacy research platforms | Tow tractors, pallet trucks, forklift AMRs | Outdoor/car-like AMRs |

### Worked Example: Tricycle-Drive

**Example**

Given: wheelbase $L = 1.2\ \text{m}$, front wheel steering angle $\delta = 25°$, front wheel speed $v_f = 1.0\ \text{m/s}$.

$$\dot{\theta} = \frac{v_f \sin(\delta)}{L} = \frac{1.0 \times \sin(25°)}{1.2} = \frac{1.0 \times 0.4226}{1.2} \approx 0.352\ \text{rad/s}$$

**Output**

The chassis yaw rate is approximately $0.352\ \text{rad/s}$ ($\approx 20.2°/\text{s}$), meaning a full 360° in-place-style loop (via continuous turning) would take roughly 17.8 seconds at this fixed steering angle and speed — illustrating how, unlike synchro-drive, heading change in a tricycle-drive system is inseparably tied to forward wheel speed and steering angle.

### Decision Factors for AMR Platform Selection

**Key Points**

- **Synchro-drive** favors applications needing precise straight-line tracking and independent sensor/body orientation (e.g., older research telepresence or inspection robots), but is largely superseded today due to mechanical complexity and maintenance overhead of the coupling linkage.
- **Tricycle-drive** favors applications needing simple, robust, high-torque single-wheel propulsion (heavy tow/tug AMRs), at the cost of reduced traction redundancy and load concentration on one wheel.
- Neither configuration is holonomic in the omnidirectional sense (mecanum/omni wheel systems): synchro-drive decouples *heading* from *translation direction* via a separate turret motor, but does not permit arbitrary instantaneous lateral translation the way mecanum wheels do.

### Kinematic Control Flow

```mermaid
flowchart TD
    A[Drive command input] --> B{Configuration type}
    B -->|Synchro-drive| C[Single steering motor sets phi for all wheels]
    B -->|Synchro-drive| D[Single drive motor sets speed v_w for all wheels]
    B -->|Synchro-drive| E[Separate turret motor sets chassis heading]
    B -->|Tricycle-drive| F[Front wheel steering motor sets delta]
    B -->|Tricycle-drive| G[Front wheel drive motor sets v_f]
    C --> H[Chassis translation vx, vy]
    D --> H
    F --> I[Chassis translation and rotation coupled via bicycle model]
    G --> I
    E --> J[Chassis heading theta, independent of travel direction]
```

**Related Topics**

- Ackermann steering kinematics
- Differential drive kinematics
- Bicycle model vs. unicycle model
- Nonholonomic motion constraints
- Actuator and drivetrain selection for industrial AMRs
- Odometry estimation across differing drive architectures