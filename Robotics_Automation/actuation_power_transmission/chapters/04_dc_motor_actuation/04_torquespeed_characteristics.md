## Torque-Speed Characteristics


### Overview

Torque-speed characteristics describe the relationship between output torque and rotational speed that a DC motor can sustain across its full operating range, forming the single most important performance specification for actuator selection and sizing. While the general torque-speed relationship and its boundary points (stall torque, no-load speed) were introduced in the context of permanent magnet DC motors specifically, this topic examines the torque-speed curve as a general analytical and selection tool applicable across DC motor types, including the distinct curve shapes produced by series, shunt, and compound winding configurations.

### The Fundamental Torque-Speed Relationship

For a motor operating at fixed applied voltage, steady-state torque and speed are related through the interaction of the motor's electrical and magnetic characteristics. For a constant-flux motor (permanent magnet or shunt-wound at fixed field current), this relationship is linear:

$$\omega = \frac{V}{K_e} - \frac{R}{K_e K_t}T$$

producing a straight-line torque-speed curve bounded by stall torque at zero speed and no-load speed at zero torque, as established in the PMDC motor topic. This linear characteristic is the baseline reference against which other motor types' curve shapes are typically compared.

```mermaid
flowchart LR
    A["Stall Point<br/>(omega=0, T=T_stall)"] --> B["Linear Torque-Speed Line"]
    B --> C["No-Load Point<br/>(T=0, omega=omega_no-load)"]
    D["Max Power Point<br/>(midpoint of line)"] -.occurs along.-> B
```

### Key Points on the Torque-Speed Curve

- **Stall torque ($T_{stall}$)**: maximum torque at zero speed, drawing maximum (stall) current; represents the motor's peak torque capability but is typically sustainable only briefly due to thermal limits, since stall current substantially exceeds continuous current rating.
- **No-load speed ($\omega_{no-load}$)**: maximum speed at zero external torque, limited only by internal friction and windage losses (idealized as zero-load in the simplified linear model).
- **Rated (continuous) operating point**: the torque-speed combination at which the motor can operate indefinitely without exceeding thermal limits, typically well below stall torque, defining the motor's practical continuous-duty capability.
- **Maximum power point**: for a linear torque-speed curve, mechanical output power $P = T\omega$ is maximized at the curve's midpoint ($T = T_{stall}/2$, $\omega = \omega_{no-load}/2$), yielding $P_{max} = T_{stall}\omega_{no-load}/4$ — though this point typically corresponds to a current well above continuous rating and is therefore a peak, not continuous, capability.
- **Maximum efficiency point**: generally occurs at a different operating point than maximum power, typically at lower torque/higher speed than the power-maximizing midpoint, since efficiency is degraded by the $I^2R$ copper losses that dominate near stall.

### Curve Shape Variation by Motor Type

Different motor winding configurations, as established under series, shunt, and compound wound motors, produce distinctly different torque-speed curve shapes despite all being DC motors:

- **Permanent magnet / shunt wound**: approximately linear (straight-line) torque-speed relationship, from stall torque to no-load speed.
- **Series wound**: a steep, hyperbolic-like curve with very high torque at low speed (approximately $T \propto 1/\omega^2$ in the idealized unsaturated region, since $T \propto I^2$ and speed drops sharply as current/torque rises), with speed rising toward a theoretically unbounded value as load torque approaches zero — the physical basis of series motor runaway risk.
- **Cumulative compound wound**: an intermediate curve shape between the linear shunt characteristic and the steep series characteristic, with the relative proportion of series-to-shunt winding contribution determining how closely the curve resembles one extreme or the other.

```mermaid
flowchart TD
    A["Torque-Speed Curve Shapes<br/>(svg_diagram)"] --> B["Series: Steep/Hyperbolic<br/>High Torque at Low Speed"]
    A --> C["Shunt/PM: Linear<br/>Constant Slope"]
    A --> D["Cumulative Compound:<br/>Intermediate Curve"]
```

### Load Lines and Operating Point Determination

A motor's actual steady-state operating point is determined by the intersection of its torque-speed curve with the **load line** — the torque-speed relationship demanded by the connected mechanical load. Different load types produce characteristically different load lines:

- **Constant torque load** (e.g., a hoist lifting a fixed weight, a conveyor with constant friction): a horizontal line on a torque-speed plot, intersecting the motor curve at whatever speed produces that required torque.
- **Constant power load** (e.g., certain machining or winding applications): a hyperbolic load line ($T \times \omega = \text{constant}$), requiring the motor to trade torque for speed while maintaining constant power delivery across its operating range.
- **Fan/pump (quadratic) load**: torque requirement increases with the square of speed ($T \propto \omega^2$), typical of centrifugal fans and pumps where aerodynamic/hydraulic resistance grows rapidly with velocity.
- **Inertial (acceleration) load**: during acceleration transients, the effective load line shifts based on the instantaneous acceleration torque demand ($T = I\alpha$ from Newton's second law in rotational form), settling to the steady-state load line once target speed is reached.

The intersection of motor curve and load line identifies the **stable operating point**, and stability itself depends on the relative slopes of the two curves at their intersection: if the load line's torque requirement increases with speed more steeply than the motor's torque capability decreases with speed at that point, the operating point is typically unstable, with small disturbances tending to grow rather than self-correct — a consideration particularly relevant to series motor applications where the curve's steep, non-monotonic shape can interact unfavorably with certain load characteristics.

### Continuous vs. Intermittent (Peak) Operating Regions

Manufacturer torque-speed curves are frequently annotated with distinct **continuous operating region** and **intermittent (peak) operating region** boundaries, reflecting thermal duty-cycle limitations:

```mermaid
flowchart TD
    A["Full Torque-Speed Curve<br/>(Stall to No-Load)"] --> B["Continuous Region<br/>(Safe for Indefinite Operation)"]
    A --> C["Intermittent/Peak Region<br/>(Time-Limited by Thermal Rise)"]
    C --> D["Duty Cycle and Thermal<br/>Time Constant Determine<br/>Allowable Duration"]
```

Operating within the continuous region indefinitely does not exceed the motor's steady-state thermal dissipation capacity, while operation within the intermittent region is permissible only for durations short enough that the motor's thermal mass prevents winding temperature from exceeding safe limits before the load returns to the continuous region or is removed — directly connecting torque-speed curve interpretation to the duty cycle concepts introduced under actuator scope and definitions.

### Effect of Voltage on the Torque-Speed Curve

For constant-flux motors, changing applied voltage shifts the entire torque-speed curve while preserving the curve's slope (since slope depends on $R$, $K_e$, and $K_t$, which are voltage-independent motor construction parameters):

$$\omega_{no-load} = \frac{V}{K_e} \quad \text{(shifts proportionally with V)}$$



$$T_{stall} = \frac{K_t V}{R} \quad \text{(shifts proportionally with V)}$$

This produces a family of parallel torque-speed lines at different voltage levels, the basis for PWM voltage-based speed control: at any given required torque, reducing supply voltage proportionally reduces achievable speed while maintaining the same underlying curve slope (and thus similar torque-per-unit-speed-drop behavior).

### System-Level Framing

**Key Points**

- The torque-speed curve is the primary specification used to verify whether a candidate motor can satisfy a load's torque and speed requirements simultaneously, distinct from checking either torque or speed capability in isolation.
- Curve shape varies substantially by motor winding configuration — linear for permanent magnet/shunt motors, steep and hyperbolic for series motors, intermediate for compound motors — directly affecting which motor type suits a given load's torque-speed demand profile.
- The intersection of a motor's torque-speed curve with a load's torque-speed demand (load line) determines the actual steady-state operating point, and the relative slopes of these two curves at their intersection determine operating point stability.
- Continuous and intermittent operating regions on a torque-speed curve reflect thermal duty-cycle limitations, not fundamental torque-production limits — a motor can typically exceed its continuous torque rating for a limited duration without immediate damage, provided thermal buildup does not exceed safe limits before the load condition changes.
- Voltage changes shift a constant-flux motor's entire torque-speed curve proportionally while preserving slope, the underlying principle enabling PWM-based voltage control to achieve variable speed at a given required torque.

### Illustrative Example

A shunt-wound DC motor with a linear torque-speed curve (stall torque 8 N·m, no-load speed 400 rad/s at rated voltage) drives a fan load with a quadratic load line, requiring $T_{load} = 0.00003\,\omega^2$ N·m.

The motor's linear curve is $T_{motor} = 8\left(1 - \dfrac{\omega}{400}\right)$. Setting motor torque equal to load torque to find the operating point:

$$8\left(1 - \frac{\omega}{400}\right) = 0.00003\,\omega^2$$



$$8 - 0.02\omega = 0.00003\,\omega^2$$



$$0.00003\,\omega^2 + 0.02\omega - 8 = 0$$

Solving this quadratic for the positive root using the quadratic formula:

$$\omega = \frac{-0.02 + \sqrt{0.02^2 + 4(0.00003)(8)}}{2(0.00003)} = \frac{-0.02 + \sqrt{0.0004 + 0.00096}}{0.00006} \approx \frac{-0.02 + 0.0374}{0.00006} \approx 290\ \text{rad/s}$$

At this intersection, the fan reaches a stable operating speed of approximately 290 rad/s, well below the motor's 400 rad/s no-load speed, reflecting the torque the motor must supply to overcome the fan's quadratic load demand at that speed. [Inference] This calculation assumes idealized linear motor behavior and an idealized quadratic fan load model; a real system would additionally require verification that this steady-state operating point falls within the motor's continuous (not merely intermittent) torque-speed region to confirm sustained operation is thermally acceptable.

**Related Topics**

- Load Line Analysis for Motor-Load Matching
- Continuous vs. Intermittent Torque Rating and Thermal Duty Cycle
- Maximum Power Transfer Point on the Torque-Speed Curve
- PWM Voltage Control and Torque-Speed Curve Shifting
- Operating Point Stability at Motor-Load Curve Intersections
- Series, Shunt, and Compound Motor Curve Shape Comparison
- Fan, Pump, and Constant-Torque Load Characterization