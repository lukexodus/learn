## Cartesian, CoreXY, Delta, Polar and Belt Kinematics


### Overview

The **kinematic architecture** of a material extrusion (FFF/FDM) printer defines how motor motions map to nozzle position relative to the build surface. It determines the build volume geometry, moving mass, achievable acceleration, mechanical rigidity, footprint, calibration burden, and which firmware transforms are required.

Two coordinate spaces are involved:

- **Cartesian (task) space**: the toolpath coordinates $(X, Y, Z)$ that a slicer emits in G-code.
- **Joint (actuator) space**: the motor positions $(q_1, q_2, q_3, \ldots)$ that the stepper drivers realize.

**Forward kinematics** computes the task-space position from joint positions: $\mathbf{x} = f(\mathbf{q})$. **Inverse kinematics** computes the joint positions needed for a desired task-space position: $\mathbf{q} = f^{-1}(\mathbf{x})$. Firmware executes inverse kinematics for every planned move because G-code is expressed in task space while steppers are commanded in joint space.

**Key Points**

- Cartesian and CoreXY machines have linear (constant-matrix) kinematics; delta, polar, and some belt machines have nonlinear kinematics that require segmentation of long moves.
- The architecture controls which parts move: the bed, the gantry, the toolhead, or combinations.
- Moving mass on the fast axes largely sets the acceleration ceiling.
- Nonlinear kinematics change how resolution, force, and speed vary across the workspace.
- Firmware support, configuration syntax, and default limits vary by firmware and version.

### Architecture Comparison Summary

| Property | Cartesian (bed slinger) | Cartesian (gantry / fixed bed) | CoreXY | Delta | Polar | Belt (infinite Z) |
| --- | --- | --- | --- | --- | --- | --- |
| Kinematics | Linear, decoupled | Linear, decoupled | Linear, coupled XY | Nonlinear | Nonlinear | Linear but sheared |
| Y motion carried by | Bed | Gantry | Toolhead (via belts) | Effector (via arms) | Rotating bed | Belt surface |
| Moving mass at speed | High (bed plus part) | Moderate | Low (toolhead) | Low (effector and arms) | Moderate (bed) | Variable |
| Typical acceleration potential | Limited by bed mass | Moderate | High | High | Moderate | Moderate |
| Build volume shape | Rectangular | Rectangular | Rectangular | Cylindrical | Cylindrical | Prism with unbounded length |
| Footprint efficiency | Moderate | Moderate | Good (enclosure friendly) | Tall, narrow | Compact | Long, shallow |
| Calibration complexity | Low | Low | Moderate (belt tension, squareness) | High | High | Moderate |
| Enclosure friendliness | Moderate | Good | Excellent | Moderate | Moderate | Moderate |

The qualitative entries describe typical designs; individual machines vary.

### Common Notation

| Symbol | Meaning |
| --- | --- |
| $(X, Y, Z)$ | Task-space nozzle coordinates |
| $q_A, q_B, q_C$ | Joint (motor) positions in mm of linear travel equivalent |
| $\theta$ | Rotation angle |
| $r$ | Radial distance |
| $s$ | Steps per mm (or steps per degree) |
| $a$ | Acceleration (mm/s²) |

Motor step count relates to linear travel through the drive ratio:

$$s = \frac{N_{steps} \cdot \mu}{p \cdot n_{teeth}}$$

where $N_{steps}$ is full steps per revolution (200 for a 1.8° motor), $\mu$ is the microstepping factor, $p$ is the belt pitch in mm (2 mm for GT2), and $n_{teeth}$ is the pulley tooth count. For a 200-step motor at 16 microsteps with a 20-tooth GT2 pulley, $s = 200 \times 16 / (2 \times 20) = 80$ steps/mm.

### Cartesian Kinematics

#### Principle

Each axis is driven by its own motor and moves independently. The mapping is the identity transform (up to scaling by steps per mm):

$$\begin{bmatrix} q_X \\ q_Y \\ q_Z \end{bmatrix} = \begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

Common variants:

- **Bed slinger**: the bed moves in Y (and sometimes Z), the toolhead moves in X.
- **Moving gantry / fixed bed**: the bed moves only in Z, and the toolhead carries X and Y motion through a gantry.
- **Dual-Z or multi-Z**: two or more Z lead screws with synchronized or independently leveled motors.

#### Characteristics

| Aspect | Detail |
| --- | --- |
| Advantages | Simple, intuitive, easy to tune, low cost, uniform resolution across the build volume |
| Limitations | Bed slinger acceleration is limited by bed plus part mass; tall tall parts may wobble |
| Typical failure modes | Y-axis ringing from heavy bed, Z-wobble from lead screw misalignment, gantry racking if the X gantry is not square |
| Resolution | Same in all positions; X and Y resolution set by belt pulley and microstepping, Z by lead screw pitch |

Z resolution with a lead screw:

$$\Delta z_{step} = \frac{L_{lead}}{N_{steps} \cdot \mu}$$

where $L_{lead}$ is the screw lead in mm per revolution (for example, 8 mm for a common T8 four-start screw). With 200 full steps and 16 microsteps, the step size is $8 / 3200 = 0.0025$ mm.

#### Klipper Configuration Example

```ini
[printer]
kinematics: cartesian
max_velocity: 300
max_accel: 3000
max_z_velocity: 15
max_z_accel: 100

[stepper_x]
step_pin: PB13
dir_pin: !PB12
enable_pin: !PB14
microsteps: 16
rotation_distance: 40      # 20-tooth GT2: 20 * 2 mm
endstop_pin: ^PC0
position_endstop: 0
position_max: 235
homing_speed: 50
```

`rotation_distance` is the linear distance per motor revolution; Klipper computes steps per mm from it. Pin names are board-specific and illustrative only.

### CoreXY Kinematics

#### Principle

CoreXY uses two fixed motors (A and B) and a single closed belt loop that routes around the gantry so that the toolhead position depends on both motors. The bed moves only in Z. The relationship between motor displacements and toolhead position is:

$$q_A = X + Y, \qquad q_B = X - Y$$

and the inverse:

$$X = \frac{q_A + q_B}{2}, \qquad Y = \frac{q_A - q_B}{2}$$

Written as a matrix equation:

$$\begin{bmatrix} q_A \\ q_B \end{bmatrix} = \begin{bmatrix} 1 & 1 \\ 1 & -1 \end{bmatrix} \begin{bmatrix} X \\ Y \end{bmatrix}$$

Behavior by motion type:

| Desired motion | Motor behavior |
| --- | --- |
| Pure +X | Both motors rotate so that $q_A$ and $q_B$ both increase equally |
| Pure +Y | $q_A$ increases and $q_B$ decreases by equal amounts |
| Diagonal $(+X, +Y)$ | Only motor A moves; motor B is stationary |
| Diagonal $(+X, -Y)$ | Only motor B moves; motor A is stationary |

The sign conventions depend on the belt routing and motor direction pin settings, so firmware configurations differ between machines.

#### Related Variants

- **CoreXZ**: the same coupling applied to X and Z; the bed or gantry moves in Y.
- **H-Bot**: a simpler single-belt layout with the same kinematic equations but unbalanced belt forces that tend to cause racking and skew.
- **Hybrid and cross-gantry designs**: variations such as AWD (all-wheel drive, with additional motors) and designs with independent belts per axis; exact kinematics are design-specific.

#### Characteristics

| Aspect | Detail |
| --- | --- |
| Advantages | Low moving mass (bed does not move in XY), high acceleration potential, enclosure-friendly, motors fixed to the frame |
| Limitations | Belt tension imbalance causes skew; both belts must be equal length and tension; longer belt paths add compliance |
| Typical failure modes | Belt stretch causing XY non-squareness, diagonal binding if gantry misaligned, skipped steps showing as diagonal layer shifts |
| Resolution | Uniform, but each motor step produces diagonal-component motion, so effective step size along X and Y is a function of the coupling |

#### Resolution Detail

With belts at 80 steps/mm per motor, a pure X move of 1 mm requires $q_A = q_B = 1$ mm, i.e. 80 steps on each motor. A pure Y move of 1 mm requires the same step count with opposite directions. The achievable minimum step along X or Y is therefore set by one motor step on each motor, producing $\Delta X = \Delta Y = \tfrac{1}{2}\cdot\tfrac{1}{80}$ mm per single-motor step along the diagonal. Practical resolution depends on the firmware planner.

#### Klipper Configuration Example

```ini
[printer]
kinematics: corexy
max_velocity: 400
max_accel: 5000
max_z_velocity: 20
max_z_accel: 200

[stepper_x]
rotation_distance: 40
position_max: 250

[stepper_y]
rotation_distance: 40
position_max: 250
```

In Klipper, the stepper labelled `stepper_x` drives the motor A belt path and `stepper_y` the motor B path for CoreXY. Marlin selects the same behavior by enabling `COREXY` in `Configuration.h`.

#### Marlin Configuration Example

```c
#define COREXY
#define DEFAULT_MAX_FEEDRATE          { 300, 300, 20, 50 }
#define DEFAULT_MAX_ACCELERATION      { 5000, 5000, 200, 5000 }
```

Macro names and ordering conventions should be verified against the specific Marlin version.

#### CoreXY Move Execution Pseudocode

```python
def corexy_inverse(x, y, z):
    a = x + y
    b = x - y
    return a, b, z

def corexy_forward(a, b, z):
    x = (a + b) / 2.0
    y = (a - b) / 2.0
    return x, y, z
```

### Delta Kinematics

#### Principle

A linear delta printer has three vertical towers arranged at 120° intervals. Each tower carries a carriage that slides vertically; each carriage connects through a pair of parallel rods (or a single rod with ball joints) to a common effector holding the hotend. The bed is fixed. Position is controlled by coordinating the three carriage heights.

Let the tower base positions in the XY plane be $\mathbf{p}_i = (x_i, y_i)$ for $i = 1, 2, 3$, where each tower sits at radius $R$ from the center. The effective horizontal offset between carriage pivot and effector pivot is accounted for by using an effective delta radius $R_{eff} = R_{tower} - R_{effector}$. The inverse kinematics for tower $i$, given rod length $L$ and nozzle target $(X, Y, Z)$, is:

$$h_i = Z + \sqrt{L^2 - (X - x_i)^2 - (Y - y_i)^2}$$

where $h_i$ is the carriage height for tower $i$. The tower positions in the usual symmetric arrangement are:

$$\mathbf{p}_1 = R(\cos 210^\circ, \sin 210^\circ), \quad \mathbf{p}_2 = R(\cos 330^\circ, \sin 330^\circ), \quad \mathbf{p}_3 = R(\cos 90^\circ, \sin 90^\circ)$$

(Tower naming and angle conventions are firmware- and machine-specific.)

Forward kinematics requires intersecting three spheres of radius $L$ centered at the effector-offset carriage positions; it has a closed-form solution (trilateration) with two roots, of which the physical one is selected.

#### Printable Region

The reachable region is limited by:

- The rod length, which bounds the horizontal reach so the square root remains real: $L^2 \ge (X - x_i)^2 + (Y - y_i)^2$ for all $i$.
- The tower height, which bounds $h_i$.
- The carriage collision with the effector at the build-plate edge.

The usable print area is typically a circle of **printable radius** smaller than the delta radius.

#### Nonlinear Properties

| Aspect | Behavior |
| --- | --- |
| Resolution | Varies with position; steps per mm of nozzle travel change across the workspace |
| Force and stiffness | Vary with position and direction; stiffness is lowest near the build edge where rods are more inclined |
| Speed | High vertical (Z) speed since all three carriages move together; XY speed depends on position |
| Segmentation | Long straight moves must be broken into short segments because a straight line in task space is a curve in joint space |

Local resolution is determined by the Jacobian $J$, where $\dot{\mathbf{q}} = J \dot{\mathbf{x}}$. The vertical carriage rate for a unit nozzle displacement in direction $\hat{\mathbf{u}}$ is:

$$\frac{\partial h_i}{\partial \mathbf{x}} = \left( -\frac{(X - x_i)}{\sqrt{L^2 - (X - x_i)^2 - (Y - y_i)^2}},\; -\frac{(Y - y_i)}{\sqrt{L^2 - (X - x_i)^2 - (Y - y_i)^2}},\; 1 \right)$$

As the horizontal offset approaches $L$, the denominator approaches zero and the Jacobian grows without bound; the printer therefore must not operate near that region. This is a kinematic singularity.

#### Segmentation

Firmware divides each G-code move into segments of limited length or duration. A typical firmware parameter is segments per second:

```c
#define DELTA_SEGMENTS_PER_SECOND 200
```

Higher values give more accurate paths but increase CPU load. [Inference] Insufficient segmentation shows up as slightly bowed lines and degraded surface quality on long moves.

#### Calibration Parameters

| Parameter | Description |
| --- | --- |
| Delta radius | Effective horizontal distance from the tower to the effector pivot circle; errors cause center versus edge height differences |
| Diagonal rod length | Rod length used in the IK equation; individual rods may differ and be configured per tower |
| Tower angle offsets | Corrections to the 120° spacing |
| Endstop offsets | Per-tower homing offsets for height equalization |
| Bed probe mesh | Compensates for residual surface deviation |

Typical failure modes include "bowl" or "dome" shaped first layers from delta radius error, circles printing as ovals from tower angle error, and vibration from long rods in tension variations.

#### Klipper Configuration Example

```ini
[printer]
kinematics: delta
max_velocity: 300
max_accel: 3000
max_z_velocity: 300
delta_radius: 105.0
print_radius: 85

[stepper_a]
position_endstop: 300
arm_length: 270.0
rotation_distance: 40
```

Values shown are illustrative; use the machine's measured geometry and Klipper's delta calibration commands.

### Polar Kinematics

#### Principle

A polar printer positions the nozzle in a cylindrical coordinate system. One motor rotates a circular bed (angle $\theta$), a second motor translates the toolhead along a radial arm (radius $r$), and the third axis moves in Z. The mapping from task space to joint space is:

$$r = \sqrt{X^2 + Y^2}, \qquad \theta = \operatorname{atan2}(Y, X)$$

and the forward transform:

$$X = r \cos\theta, \qquad Y = r \sin\theta$$

The bed rotates beneath the radial carriage, so a point in task space is reached by combining radial motion with rotation. The resulting build volume is a cylinder.

#### Nonlinearities and Singularity

- Near the rotation center $r \to 0$, a small Cartesian displacement can require a large angle change, so required angular velocity grows as $1/r$:

$$\dot{\theta} = \frac{X \dot{Y} - Y \dot{X}}{r^2}$$

- The origin is a singularity where $\theta$ is undefined. Firmware must either avoid the exact center or handle it specially.
- Tangential speed of the bed at the nozzle location is $v_t = r \dot{\theta}$, so high rotational speeds at large radius impose a limit on bed angular speed.
- Resolution varies with radius: angular step size $\Delta\theta$ produces linear step $r \Delta\theta$, finer near the center and coarser at the rim.

#### Characteristics

| Aspect | Detail |
| --- | --- |
| Advantages | Compact footprint, only two XY actuators, cylindrical volume suited to round parts |
| Limitations | Complex firmware transform, uneven resolution, centrifugal effects on parts and print adhesion at speed, extruded line orientation changes relative to the bed |
| Typical failure modes | Poor print quality near center, adhesion failure due to centrifugal loading, cable routing complexity |
| Firmware support | Supported in Klipper through the `polar` kinematics type; support is limited or experimental in many other firmwares. [Unverified] Verify support for the specific firmware version. |

#### Klipper Configuration Example

```ini
[printer]
kinematics: polar
max_velocity: 200
max_accel: 2000

[stepper_bed]
rotation_distance: 360     # degrees per motor revolution after gearing
gear_ratio: 5:1
step_pin: PB13
dir_pin: PB12
enable_pin: !PB14
microsteps: 16
```

The polar bed stepper normally is configured with its own section and angular rotation distance. Verify exact section names against current Klipper documentation.

### Belt (Infinite Z) Kinematics

#### Principle

A belt printer uses a conveyor-like build surface, typically a continuous belt, and the print head is mounted at an inclined angle (commonly 45°) relative to the belt surface. Moving the belt along its length provides motion in an unbounded direction, allowing parts to be printed continuously or very long. The printing "layers" are slanted slices rather than horizontal ones, which is why belt printers require a shear transform or slicer-level support.

Define the belt travel axis as $Y_b$ (along the belt) and the gantry-fixed head axes as $X$ and $Z_h$ (perpendicular to the belt plane in the head frame). With the gantry inclined by an angle $\phi$ from the belt normal, the relationship between head coordinates and part coordinates includes a shear. A common formulation maps part coordinates $(x, y, z)$ to machine coordinates $(x_m, y_m, z_m)$:

$$x_m = x, \qquad z_m = z \sin\phi, \qquad y_m = y + z \cos\phi$$

(Equations depend on whether the slicer or firmware applies the transform, sign conventions, and the chosen inclination angle.)

For a 45° gantry, $\sin\phi = \cos\phi \approx 0.707$, so each layer is shifted along the belt by $0.707$ of its height relative to the previous layer. A part is printed leaning at the gantry angle, while the belt advances the finished portion away from the gantry.

#### Characteristics

| Aspect | Detail |
| --- | --- |
| Advantages | Arbitrarily long parts, continuous or batch production through belt ejection, natural part removal |
| Limitations | Overhang geometry differs from vertical printing; supports are needed along the inclined faces; belt adhesion and flatness issues; slicer support required |
| Typical failure modes | Poor first-layer adhesion on belt material, belt tracking drift, skew from incorrect gantry angle |
| Software | Slicers with belt-printer support or plugins apply the shear and handle slanted layers; behavior varies by slicer and version |

Belt printers are, in effect, a Cartesian architecture with a sheared coordinate system, so the firmware kinematics type is often `cartesian` and the shear is applied by the slicer or a coordinate transform.

#### Example Slicer-Side Transform

```python
import math

PHI = math.radians(45.0)   # gantry inclination from belt normal

def part_to_machine(x, y, z):
    xm = x
    zm = z * math.sin(PHI)
    ym = y + z * math.cos(PHI)
    return xm, ym, zm
```

This is a conceptual transform; production belt slicers also handle layer slicing in the inclined plane and the corresponding extrusion width adjustment.

### Dynamics and Performance Considerations

#### Moving Mass and Acceleration

For a given motor force $F_{max}$ available at the belt or drive, the maximum acceleration is limited by:

$$a_{max} \approx \frac{F_{max}}{m_{moving}}$$

Lower moving mass allows higher acceleration. CoreXY and delta designs reduce moving mass on the fast axes, while a bed slinger carries the full bed and print on its Y axis. The mass of the part grows as printing proceeds, so a bed slinger's Y acceleration capability decreases for heavy parts.

#### Belt Torque and Force

Belt force relates to motor torque and pulley radius:

$$F = \frac{T}{r_p}$$

where $T$ is motor torque and $r_p$ is the pulley pitch radius. In CoreXY, both motors contribute to X motion but only one motor moves for pure diagonal motion, so the available force differs by direction. [Inference] Force and acceleration capability can therefore be direction-dependent, which affects the speed of diagonal versus axial moves.

#### Resonance and Input Shaping

Mechanical resonance frequencies depend on moving mass and structural stiffness:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Lower mass and higher stiffness raise the natural frequency. Input shapers (for example, ZV, MZV, EI) and pressure advance can reduce ringing. In CoreXY and other coupled architectures, resonance may differ along the two diagonal directions, so shapers are often tuned per axis.

#### Kinematic Error Sources

| Error Source | Applies To | Effect |
| --- | --- | --- |
| Belt stretch and tension imbalance | CoreXY, H-Bot, belt-driven Cartesian | Dimensional error, skew |
| Gantry racking | Cartesian gantries, CoreXY | Squareness error |
| Lead screw runout | Z axis on most machines | Z wobble |
| Rod length mismatch | Delta | Geometric distortion |
| Tower non-verticality | Delta | Position-dependent height error |
| Backlash | Gear-driven or loose linear systems | Direction reversal error |
| Thermal expansion | All | Gradual dimensional drift |

### Kinematics Selection Flow

```mermaid
flowchart TD
    A[Machine requirements] --> B{Need very long parts?}
    B -- Yes --> C[Belt kinematics]
    B -- No --> D{Need fast acceleration and enclosure?}
    D -- Yes --> E[CoreXY]
    D -- No --> F{Tall, round, fast Z travel preferred?}
    F -- Yes --> G[Delta]
    F -- No --> H{Compact footprint, round parts?}
    H -- Yes --> I[Polar]
    H -- No --> J[Cartesian]
    E --> K[Plan belt tension and squareness tuning]
    G --> L[Plan delta calibration and segmentation settings]
    I --> M[Verify firmware polar support]
    J --> N[Consider bed mass limits on Y acceleration]
    C --> O[Verify slicer shear transform support]
```

### Firmware Execution of Kinematics

```mermaid
flowchart LR
    A[G-code move in task space] --> B[Planner: velocity and acceleration profile]
    B --> C[Segmentation if nonlinear]
    C --> D[Inverse kinematics per segment]
    D --> E[Joint-space step generation]
    E --> F[Stepper drivers and motors]
    F --> G[Toolhead motion]
```

In firmware like Klipper, the planner computes the trapezoidal velocity profile in Cartesian (task) space and the kinematics module converts the resulting motion into per-stepper step timing. In Marlin, delta machines apply segmentation before the planner, and CoreXY applies the linear transform inside the planner.

### Practical Example: Verifying CoreXY Behavior

A quick sanity test for a new CoreXY configuration:

1. Home all axes and move the head by +20 mm in X only. Both motors should rotate in the same belt direction, and the head moves in X only.
2. Move +20 mm in Y only. The motors should move in opposite belt directions, and the head moves in Y only.
3. If X movement produces diagonal motion, one motor direction is inverted. Fix it by inverting the direction pin of one motor.
4. Print a calibration square and measure diagonals to check for skew:

$$\text{skew} \approx \arctan\left(\frac{d_{AC} - d_{BD}}{\text{side length}}\right)$$

where $d_{AC}$ and $d_{BD}$ are the two diagonal lengths. The expression is a small-angle approximation; consult the firmware's skew-correction documentation for the exact formula it uses.

### Choosing and Comparing in Practice

| Use Case | Reasonable Choice | Rationale |
| --- | --- | --- |
| Low-cost entry machine, easy maintenance | Cartesian bed slinger | Simple mechanics and tuning |
| High-speed production in an enclosure | CoreXY | Low moving mass, rigid frame |
| Tall round parts, rapid vertical motion | Delta | Fast Z, light effector, circular build volume |
| Space-constrained, round parts | Polar | Compact footprint |
| Very long parts, continuous production | Belt | Unbounded Y length |
| Large format with heavy parts | Cartesian gantry or CoreXY with moving Z bed carefully supported | Bed mass supported by Z axis instead of dynamic axes |

Selection depends on budget, desired build volume, speed, enclosure needs, and the owner's tolerance for calibration complexity. Performance claims depend on specific machine implementation.

**Conclusion**

Printer kinematics determine the mapping between actuator motion and nozzle position, and with it the machine's speed limits, rigidity, build volume shape, and calibration needs. Cartesian systems are simplest and most uniform, CoreXY lowers moving mass through coupled belt motion, delta machines trade a nonlinear transform for light, fast effectors, polar machines use a rotating bed to achieve a compact cylindrical workspace, and belt machines shear the coordinate system to enable unbounded part length. In every case the firmware performs inverse kinematics, and mechanical accuracy (belt tension, squareness, rod length, tower geometry) remains a prerequisite for the mathematical model to match reality.

**Related Topics**

- Motion planning in firmware: lookahead, junction deviation, and segmentation
- Input shaping and resonance compensation
- Pressure advance and extruder dynamics
- Frame stiffness, linear guides, and bearing selection
- Belt, lead screw, and ball screw drive trains
- Z-axis leveling: dual-Z, quad gantry leveling, and bed meshing
- Delta auto-calibration and probing strategies
- Multi-axis and non-planar printing kinematics
- Toolchangers and multi-toolhead systems
- Kinematic calibration and skew correction