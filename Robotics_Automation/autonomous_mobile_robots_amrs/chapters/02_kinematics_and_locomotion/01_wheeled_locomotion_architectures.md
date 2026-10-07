## Wheeled Locomotion Architectures


### Overview of Wheel Configuration Design Space

Wheeled locomotion architectures are distinguished by wheel type (conventional, omnidirectional, or specialized), wheel count and placement, and the resulting kinematic constraints (holonomic vs. non-holonomic, as characterized by the robot's controllable degrees of freedom relative to its total configuration space). The architecture chosen determines maneuverability, mechanical complexity, and terrain suitability.

### Differential Drive

**Mechanism**: Two independently, separately driven wheels mounted on a common axis (typically at the robot's left and right sides), supplemented by one or more passive caster wheels for stability.

**Kinematics**: Given left and right wheel angular velocities $\omega_L$, $\omega_R$ and wheel radius $r$, the robot's linear velocity $v$ and angular velocity $\omega$ about its center are:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \qquad \omega = \frac{r(\omega_R - \omega_L)}{L}$$

where $L$ is the distance between the two wheels (the wheelbase/track width).

**Key Points**

- Non-holonomic: cannot translate laterally without executing a curved or multi-step maneuver.
- Turning in place ($v = 0$, $\omega \neq 0$) is achieved by driving the two wheels at equal and opposite speeds — a capability not available to Ackermann-steered vehicles, which is a major maneuverability advantage in tight indoor spaces.
- Mechanically simple (two motors, no steering actuator), low cost, and widely used in indoor service and warehouse AMRs (e.g., TurtleBot, many hospital delivery robots).
- Sensitive to wheel slip and uneven individual wheel diameter/calibration errors, which directly corrupt odometry (dead-reckoning) accuracy over distance.

```mermaid
flowchart LR
    A[Left Wheel Motor] -->|omega_L| C[Differential Drive Kinematics]
    B[Right Wheel Motor] -->|omega_R| C
    C --> D[Linear velocity v]
    C --> E[Angular velocity omega]
```

### Ackermann Steering (Car-Like)

**Mechanism**: Front wheels steer via a linkage geometry (the Ackermann steering geometry) that causes the inner and outer front wheels to trace different-radius arcs during a turn, avoiding tire scrubbing; rear wheels (or front wheels, depending on drivetrain) provide drive torque.

**Kinematics**: Modeled via the **bicycle model**, which collapses the two front wheels into a single effective front wheel and two rear wheels into a single effective rear wheel:

$$\dot{x} = v\cos\theta, \quad \dot{y} = v\sin\theta, \quad \dot{\theta} = \frac{v}{L}\tan\delta$$

where $\theta$ is heading, $L$ is wheelbase, and $\delta$ is the front-wheel steering angle.

**Key Points**

- Non-holonomic with an additional constraint beyond differential drive: a **minimum turning radius** $R_{min} = L / \tan(\delta_{max})$, since steering angle $\delta$ is mechanically bounded — the robot cannot turn in place.
- Mechanically robust and well-suited to higher-speed outdoor operation (autonomous cars, agricultural tractors), since the steering geometry provides stable, predictable handling at speed.
- Motion planning for Ackermann-steered robots typically employs **Dubins paths** (shortest paths for a constant-speed vehicle with a minimum turning radius, forward-only) or **Reeds-Shepp curves** (the equivalent allowing both forward and reverse motion), rather than unconstrained geometric path planning.

### Omnidirectional Drive: Mecanum Wheels

**Mechanism**: Each wheel has small rollers mounted at approximately 45° around its circumference, oriented such that the wheel's net contact-point force can be resolved into components both along and perpendicular to the wheel's rolling direction. Four independently driven mecanum wheels (typically arranged in an X or rectangular pattern) allow the combination of individual roller-force vectors to produce net translation in *any* planar direction plus independent rotation.

**Kinematics**: For a four-mecanum-wheel robot with wheel angular velocities $\omega_1, \omega_2, \omega_3, \omega_4$, the body-frame velocities $(v_x, v_y, \omega)$ are obtained via a fixed linear transformation (the inverse kinematic matrix specific to wheel placement geometry) — critically, this transformation is invertible, meaning arbitrary combinations of $(v_x, v_y, \omega)$ can be commanded independently and simultaneously, unlike differential or Ackermann drive.

**Key Points**

- Fully holonomic: the robot's 3 configuration-space DOF $(x, y, \theta)$ are all instantaneously and independently controllable.
- Enables maneuvers impossible for non-holonomic architectures: pure lateral (sideways) translation, and simultaneous translation-while-rotating along an arbitrary path.
- Tradeoffs: mecanum rollers have discontinuous ground contact (only a subset of each roller is in contact at any instant), producing lower traction efficiency, increased mechanical wear, and greater sensitivity to floor surface irregularities compared to conventional wheels; mecanum-drive AMRs are also generally more expensive due to the specialized wheel manufacturing and four-motor requirement.
- **Omni wheels** (a related but distinct design, using small rollers oriented perpendicular rather than at 45° to the wheel's rolling axis) achieve similar holonomic capability via a different roller geometry, often arranged in three-wheel (120° apart) or four-wheel configurations.

```mermaid
flowchart TD
    A[Mecanum Wheel Architecture (svg_diagram)] --> B[4 independently driven wheels, 45-degree rollers]
    B --> C[Individual wheel forces combine via fixed kinematic matrix]
    C --> D[Independent vx, vy, omega control]
    D --> E[Holonomic motion: sideways translation, in-place rotation with simultaneous translation]
```

### Synchro-Drive

**Mechanism**: All wheels are mechanically linked such that they steer in unison (all wheels always point the same direction) and are driven in unison, typically via a shared belt or gear-train linkage connecting a single steering actuator and a single drive actuator to all wheels.

**Key Points**

- The robot chassis orientation remains fixed while the wheel assembly steers independently — the robot's body does not rotate to face the direction of travel, an unusual property distinct from all other wheeled architectures described here.
- [Unverified] Synchro-drive was more common in early mobile robotics research platforms (e.g., certain Nomadic Technologies and B21 robots of the 1990s) and is largely superseded in contemporary commercial AMR design by differential, Ackermann, or mecanum architectures, though the specific historical prevalence figures are not verified here.
- Advantage: simplifies certain sensor-mounting and odometry calculations since sensors do not rotate with direction of travel; disadvantage: mechanically complex linkage and generally lower payload capacity per unit mechanical complexity versus differential drive.

### Tricycle and Skid-Steer Variants

**Tricycle drive**: a single steerable/driven front wheel plus two passive or driven rear wheels; mechanically simpler than full Ackermann linkage but with reduced stability and traction compared to four-wheel designs, common in lower-cost AMR platforms.

**Skid-steer (tank-style wheeled)**: left and right wheel *pairs* (or more) are driven together per side, analogous kinematically to differential drive, but turning is achieved by deliberately allowing wheel slip against the ground rather than a differential axle mechanism — common in outdoor/rugged wheeled robots where simplicity and traction on loose terrain outweigh the energy inefficiency of slip-based turning.

- [Inference] Skid-steer turning inherently dissipates more energy than true differential-drive turning (which does not rely on slip) because the turning mechanism itself relies on friction losses at the tire-ground interface, though the magnitude of this inefficiency depends heavily on surface friction coefficient and is not quantified generically here.

### Comparative Summary

| Architecture | Holonomic | Min Turning Radius | Mechanical Complexity | Typical Domain |
| --- | --- | --- | --- | --- |
| Differential drive | No | Zero (in-place turn) | Low | Indoor AMR, research platforms |
| Ackermann | No | Nonzero, fixed by geometry | Moderate | Outdoor/road vehicles, tractors |
| Mecanum (omnidirectional) | Yes | N/A (any direction) | High | Tight-aisle warehouse AMR |
| Synchro-drive | No | Nonzero | High (linkage) | Legacy research platforms |
| Skid-steer | No | Small (slip-based) | Low-moderate | Outdoor/rugged wheeled robots |

**Example**

A warehouse operator choosing between differential-drive and mecanum-wheeled AMRs for a narrow-aisle picking application faces a direct tradeoff: mecanum drive allows the robot to shift laterally into a picking position without a multi-point turn, reducing cycle time and required aisle width, but at higher per-unit hardware cost, increased wheel maintenance frequency, and reduced energy efficiency per unit distance traveled compared to an equivalent differential-drive robot restricted to wider aisles that accommodate its turning radius.

**Conclusion**

Wheeled locomotion architecture selection is governed primarily by the holonomic/non-holonomic requirement dictated by the operating environment's spatial constraints (aisle width, required maneuvering precision) traded against mechanical cost, traction efficiency, and maintenance burden — with differential drive as the default low-cost non-holonomic choice, Ackermann for higher-speed outdoor operation, and mecanum/omni wheels reserved for applications where holonomic maneuverability justifies its mechanical and efficiency costs.

**Related Topics**

- Bicycle model and Dubins/Reeds-Shepp path planning for Ackermann vehicles
- Inverse kinematic matrices for mecanum and omni-wheel configurations
- Wheel odometry error sources and calibration
- Skid-steer traction modeling and slip estimation
- Legged locomotion as an alternative for discontinuous terrain