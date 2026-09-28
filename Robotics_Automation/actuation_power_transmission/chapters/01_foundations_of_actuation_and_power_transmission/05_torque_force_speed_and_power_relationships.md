## Torque, Force, Speed, and Power Relationships


### Overview

Torque, force, speed, and power are the four fundamental quantities used to characterize actuator and transmission performance. Understanding their interrelationships — and how they transform across a transmission stage — is essential for sizing actuators, selecting reduction ratios, and predicting dynamic system behavior.

### Fundamental Definitions

- **Force ($F$)**: a linear push or pull, measured in newtons (N). Force causes linear acceleration per Newton's second law, $F = ma$.
- **Torque ($T$)**: the rotational analog of force — a twisting action about an axis, measured in newton-meters (N·m). Torque is the product of force and the perpendicular lever-arm distance from the axis of rotation, $T = F \times r$.
- **Speed**: linear velocity $v$ (m/s) for translational motion, or angular velocity $\omega$ (rad/s, or commonly RPM in engineering practice) for rotational motion. Conversion between RPM and rad/s: $\omega = \frac{2\pi N}{60}$, where $N$ is speed in RPM.
- **Power ($P$)**: the rate of doing work, measured in watts (W). Power is the product of force/torque and the corresponding velocity:

$$P = F v \quad \text{(linear systems)}$$



$$P = T \omega \quad \text{(rotary systems)}$$

### The Core Torque-Speed-Power Relationship

For rotary actuators, power, torque, and speed are linked such that at constant power, torque and speed are inversely proportional:

$$P = T \omega = \text{constant} \implies T \propto \frac{1}{\omega}$$

This relationship underlies the fundamental tradeoff in all power transmission: a transmission element cannot increase both torque and speed simultaneously without an external power input increase — it can only trade one for the other (minus losses).

```mermaid
flowchart TD
    A["Power = Torque x Angular Velocity (constant P)"]
    A --> B["High Torque, Low Speed"]
    A --> C["Low Torque, High Speed"]
    B -.trade-off.-> C
```

### Torque-Speed Curves of Actuators

Most rotary electric actuators exhibit a characteristic **torque-speed curve** bounding their achievable operating points:

- **Stall torque ($T_{stall}$)**: the maximum torque produced at zero speed (zero back-EMF, maximum current draw for a DC motor).
- **No-load speed ($\omega_{no-load}$)**: the maximum speed achieved at zero torque (all supplied power overcomes internal friction/losses only).
- For a permanent-magnet DC motor, this relationship is approximately linear:

$$T(\omega) = T_{stall}\left(1 - \frac{\omega}{\omega_{no-load}}\right)$$

- **Maximum power point**: occurs at the midpoint of the torque-speed curve for a linear DC motor characteristic, i.e., at $\omega = \omega_{no-load}/2$ and $T = T_{stall}/2$, yielding $P_{max} = \frac{T_{stall} \times \omega_{no-load}}{4}$.

[Inference] This linear torque-speed model is a simplified representation accurate for brushed and many brushless DC motors under steady-state conditions; actual curves may deviate due to thermal derating, magnetic saturation at high current, or controller current limiting, and other actuator types (hydraulic motors, stepper motors) follow substantially different curve shapes.

### Force-Velocity Relationships in Linear Actuators

For linear actuators such as hydraulic and pneumatic cylinders, force is largely determined by pressure and area rather than by velocity directly:

$$F = P \times A$$

Velocity is instead limited by the flow rate of fluid/air supplied to the cylinder:

$$v = \frac{Q}{A}$$

where $Q$ is volumetric flow rate. This means hydraulic/pneumatic cylinders can theoretically sustain constant force across a range of velocities (unlike the electric motor's inverse torque-speed tradeoff), with velocity instead capped by the supply system's maximum flow rate — a fundamentally different actuator characteristic that influences system architecture decisions.

### Effect of Transmission on Torque, Speed, and Power

A transmission stage with reduction ratio $N$ (input speed / output speed) transforms torque and speed while ideally conserving power:

$$\omega_{out} = \frac{\omega_{in}}{N}, \qquad T_{out} = T_{in} \times N \times \eta$$

where $\eta$ is transmission efficiency. Real transmissions always show:

$$P_{out} = \eta \times P_{in} < P_{in}$$

with the power difference dissipated primarily as heat due to friction, windage, and (in fluid systems) viscous and leakage losses.

### Reflected Inertia and Dynamic Torque

When sizing an actuator for an accelerating load, torque must account not just for steady-state load requirements but also for the inertia being accelerated, referred through the transmission ratio:

$$T_{required} = T_{load}/N + \frac{I_{load}}{N^2}\alpha_{motor} + I_{motor}\alpha_{motor}$$

The $N^2$ term reflects that load inertia, as seen from the actuator shaft, scales with the square of the reduction ratio — a critical consideration since high reduction ratios dramatically reduce the effective reflected inertia of the load, easing acceleration demands on the actuator at the cost of reduced output speed.

### System-Level Framing

**Key Points**

- Power is the invariant (modulo losses) quantity connecting torque/force and speed across a transmission stage; torque and speed individually change with reduction ratio, but their product (power) can only decrease due to inefficiency, never increase.
- Electric rotary actuators typically exhibit an inverse torque-speed tradeoff bounded by stall torque and no-load speed, while hydraulic/pneumatic linear actuators typically exhibit near-constant force independent of velocity, with velocity instead bounded by supply flow rate — these are fundamentally different actuator behaviors relevant to domain selection.
- Reflected load inertia scales with the square of the reduction ratio, meaning gear reduction is a powerful tool for reducing the effective inertial burden on an actuator, at the cost of proportionally reduced output speed.
- Maximum power transfer for a linear DC-motor torque-speed curve occurs at the midpoint of the curve, not at stall or no-load conditions — a common sizing consideration for selecting continuous operating points.

### Illustrative Example

A DC motor has $T_{stall} = 10$ N·m and $\omega_{no-load} = 300$ rad/s. To drive a load requiring 2 N·m at 100 rad/s continuously, check whether this operating point lies within the motor's capability using the linear torque-speed model:

$$T(\omega=100) = 10\left(1 - \frac{100}{300}\right) = 10 \times 0.667 = 6.67\ \text{Nm}$$

Since the required torque (2 N·m) is well below the available torque at that speed (6.67 N·m), the motor can drive this load directly without a gearbox, with margin remaining for acceleration transients. Computing the power delivered at the operating point:

$$P = T \omega = 2 \times 100 = 200\ \text{W}$$

[Inference] This example assumes steady-state, continuous-duty operation; if the load additionally requires rapid acceleration, the reflected inertia term would need to be checked separately against the motor's peak (not just continuous) torque rating.

**Related Topics**

- DC Motor Torque-Speed Curve Derivation
- Reflected Inertia and Gear Ratio Selection
- Maximum Power Transfer Theorem in Mechanical Systems
- Hydraulic Force-Velocity Characteristics and Flow Control
- Duty Cycle and Continuous vs. Peak Torque Ratings
- Actuator Sizing Methodology for Accelerating Loads
- Efficiency Losses in Gear, Belt, and Screw Transmissions