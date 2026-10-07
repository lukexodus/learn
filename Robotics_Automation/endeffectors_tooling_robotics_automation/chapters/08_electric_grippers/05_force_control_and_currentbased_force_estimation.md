## Force Control and Current-Based Force Estimation


Electric grippers regulate grip force by controlling the motor that drives the jaws. Because most low-cost and compact grippers omit a dedicated force sensor, the force at the jaws is often **estimated from motor current**. This reference covers the electromechanical model that links current to jaw force, the loss mechanisms that corrupt that link, calibration, estimator structures, control architectures, tuning, safety limits, and validation.

### Why Force Control Matters

- **Part protection:** fragile, thin-walled, or deformable workpieces are damaged by excess force, while insufficient force allows slip.
- **Repeatability:** the same commanded force should give the same grip across parts, temperatures, and gripper units.
- **Collaborative safety:** clamping force limits for human contact require a bounded, known force.
- **Process quality:** assembly, insertion, and handling tasks depend on controlled contact force.

**Key Points**

- Force is not directly controlled by a position-controlled gripper. It arises from the deflection of compliant elements once contact occurs.
- Current-based estimation replaces a force sensor with a model, so its accuracy depends entirely on model fidelity and calibration.
- Three quantities must be kept distinct: **commanded force**, **estimated force**, and **actual force at the jaw-part interface**.

### Electromechanical Force Chain

The path from electrical input to jaw force passes through several stages.

```mermaid
flowchart LR
    A[Current command i_q*] --> B[Motor torque T_m]
    B --> C[Gear or reduction stage]
    C --> D[Screw / rack / linkage]
    D --> E[Jaw force F_jaw]
    E --> F[Contact force on part]
    G[Friction and losses] -.-> C
    G -.-> D
    H[Inertia and acceleration] -.-> B
```

#### Motor Torque from Current

For a permanent-magnet synchronous motor (PMSM) or brushless DC motor under field-oriented control, torque is proportional to the quadrature-axis current:

$$T_m = K_t \, i_q$$

where $K_t$ is the torque constant in N·m/A. For a brushed DC motor, $T_m = K_t \, i_a$ with armature current $i_a$. The torque constant $K_t$ is temperature-dependent because permanent-magnet flux weakens as the magnets heat. [Inference] A decrease on the order of a few tenths of a percent per degree Celsius is typical for common magnet grades, but the actual coefficient depends on the magnet material and should be taken from the motor datasheet.

#### Torque to Jaw Force

For a lead screw drive with lead $L$ and forward efficiency $\eta$, and a gear ratio $N$ (motor turns per screw turn) with gear efficiency $\eta_g$, the axial force is:

$$F_a = \frac{2\pi \, N \, \eta_g \, \eta \, T_{net}}{L}$$

where $T_{net}$ is the motor torque available after subtracting friction and inertial terms. For a parallel gripper where each jaw receives the axial force through a wedge, cam, or rack, an additional mechanical advantage factor $\kappa$ (dimensionless, possibly position-dependent) applies:

$$F_{jaw} = \kappa(x) \, F_a$$

Combining the stages, the ideal current-to-force mapping is:

$$F_{jaw} = \kappa(x)\,\frac{2\pi \, N \, \eta_g \, \eta \, K_t}{L}\,\bigl(i_q - i_{loss}\bigr)$$

where $i_{loss}$ is an equivalent current that accounts for friction and other losses.

### Dynamic Motor Equation and Loss Terms

The motor's torque balance in the presence of motion is:

$$K_t \, i_q = J_{eq}\,\ddot{\theta} + B\,\dot{\theta} + T_{coul}\,\mathrm{sgn}(\dot{\theta}) + T_{stiction} + T_{load}$$

where $J_{eq}$ is reflected inertia, $B$ is viscous friction, $T_{coul}$ is Coulomb friction, and $T_{load}$ is the load torque due to jaw force reflected to the motor shaft. Solving for the load torque gives the estimator's basis:

$$\hat{T}_{load} = K_t \, i_q - J_{eq}\,\ddot{\theta} - B\,\dot{\theta} - T_{coul}\,\mathrm{sgn}(\dot{\theta})$$

During a **quasi-static grip** (velocity and acceleration near zero), the inertial and viscous terms vanish and the estimate reduces to:

$$\hat{T}_{load} \approx K_t \, i_q - T_{fric,static}$$

The static friction term is the dominant uncertainty, and it depends on direction (closing versus opening), position, temperature, and wear.

#### Friction Hysteresis

Friction adds torque in the direction opposing motion. Consequently, the same jaw force requires different current depending on whether the jaws arrived at that force by **closing** or by **releasing**:

$$i_{close} = \frac{T_{load} + T_{fric}}{K_t}, \qquad i_{open} = \frac{T_{load} - T_{fric}}{K_t}$$

The gap between these two currents produces a **hysteresis loop** in the force-versus-current plot. For a self-locking drive, the loop is wide, and the estimate can be off by a large fraction of the setpoint at low forces. [Inference] Relative error is worst at low force because friction is a roughly fixed offset while the signal is small.

**Key Points**

- Estimate direction-specific friction, and select the correct branch using the sign of the most recent motion.
- Low force setpoints carry the largest relative error.
- Highly efficient drives (ball screw, planetary) have lower friction and better estimates, but they require a brake for retention.

### Current Measurement Chain

Estimation quality depends on the accuracy of the measured current.

- **Sensing element:** shunt resistor with an amplifier, or a Hall-effect sensor.
- **ADC resolution and sampling:** sampling should be synchronized with the PWM cycle (typically at the center of the PWM period) to avoid switching noise.
- **Offset and gain error:** calibrate the zero-current offset at startup with the drive disabled.
- **Filtering:** a low-pass filter reduces noise but adds delay, which must be included in the control loop design.
- **Commanded versus measured:** for a well-tuned current loop, commanded $i_q^*$ can approximate measured $i_q$ at low bandwidth, but measured current is preferable when saturation or voltage limits are active.

A first-order low-pass filter for the current signal is:

$$\hat{i}[k] = \alpha\,i[k] + (1-\alpha)\,\hat{i}[k-1], \qquad \alpha = \frac{T_s}{T_s + \tau_f}$$

where $T_s$ is the sample period and $\tau_f$ is the filter time constant.

### Calibration

Calibration converts the theoretical model into a working force estimator. It requires a reference force measurement, typically from a calibrated load cell placed between the jaws.

#### Static Calibration Procedure

1. Mount a load cell (or a calibrated spring fixture) between the jaws.
2. Command a series of increasing current levels while closing, and record steady-state force at each level.
3. Repeat while releasing (decreasing current) to capture the hysteresis branch.
4. Repeat at several jaw positions, since $\kappa(x)$ may vary with stroke.
5. Repeat at several temperatures if the gripper operates over a wide range.
6. Fit the model parameters.

#### Fitting the Mapping

A linear model per direction is often sufficient:

$$F = a_d \, i_q + b_d, \quad d \in \{\text{close}, \text{open}\}$$

The parameters $a_d$ and $b_d$ are found by least squares. For $n$ calibration points $(i_j, F_j)$:

$$\begin{bmatrix} a \\ b \end{bmatrix} = (\Phi^T \Phi)^{-1}\Phi^T \mathbf{F}, \qquad \Phi = \begin{bmatrix} i_1 & 1 \\ \vdots & \vdots \\ i_n & 1 \end{bmatrix}$$

If linearity is poor (for example, due to a position-dependent $\kappa$), use a lookup table with interpolation, or a polynomial in current and position.

**Example**

Suppose a closing-direction calibration of a lead screw gripper gives the following data:

| Current $i_q$ (A) | Measured force (N) |
| --- | --- |
| 0.4 | 5 |
| 0.8 | 24 |
| 1.2 | 44 |
| 1.6 | 63 |
| 2.0 | 83 |

A least-squares fit gives a slope of approximately 48.5 N/A and an intercept of approximately $-14.5$ N. The negative intercept represents the breakaway friction: about 0.30 A is consumed before net force appears. The estimator is therefore:

$$\hat{F}_{close} = 48.5\,i_q - 14.5$$

To command 60 N while closing, the required current is:

$$i_q^* = \frac{60 + 14.5}{48.5} \approx 1.54\ \text{A}$$

[Inference] These figures are illustrative. Real values depend on the specific gripper, and the fit should be validated across the full operating range.

### Estimator Structures

#### 1. Static Map (Feedforward Model)

The simplest approach applies the calibrated linear or lookup mapping. It is computationally trivial and deterministic. It does not compensate for changes in friction with temperature or wear unless recalibrated.

#### 2. Friction-Compensated Estimator

Subtracts a friction model from the current-derived torque:

$$\hat{F} = c\,\bigl(K_t\,i_q - J\,\ddot{\theta}_{est} - B\,\dot{\theta}_{est} - T_c\,\mathrm{sgn}(\dot{\theta}_{est})\bigr)$$

where $c$ is the torque-to-force conversion factor. Velocity and acceleration come from the encoder, with filtering or differentiation noise management.

#### 3. Disturbance Observer (DOB)

A disturbance observer treats the load torque as an unknown disturbance and estimates it from the difference between the actual motor response and a nominal model. In discrete-time form with a nominal inertia $J_n$ and nominal torque constant $K_{tn}$, the estimate is:

$$\hat{d}(s) = Q(s)\bigl[K_{tn}\,i_q(s) - J_n\,s\,\omega(s)\bigr]$$

where $Q(s)$ is a low-pass filter that sets the observer bandwidth, and $\omega$ is the motor angular velocity. The estimated disturbance $\hat{d}$ includes load torque plus friction, so it is often combined with a friction model to isolate the contact force.

**Trade-off:** higher observer bandwidth tracks faster load changes but amplifies measurement noise.

#### 4. Kalman Filter or Extended Kalman Filter

A state-space estimator with states such as position, velocity, and load force (modeled as a slowly varying or random-walk state):

$$\mathbf{x} = \begin{bmatrix}\theta & \omega & F_{load}\end{bmatrix}^T$$



$$\dot{\mathbf{x}} = \begin{bmatrix}\omega \\ (K_t\,i_q - B\omega - c\,F_{load})/J \\ 0\end{bmatrix} + \mathbf{w}$$

The measurement is encoder position (and optionally current). The filter fuses model and measurements, weighting them by the process and measurement noise covariances $Q_n$ and $R_n$. This structure handles noise gracefully and can be extended with friction states for online adaptation.

#### 5. Contact-Stiffness-Based Estimation

When the jaw and part behave as a spring after contact, force can be inferred from position after the contact point:

$$\hat{F} = k_{eff}\,(x - x_{contact})$$

where $k_{eff}$ is the effective system stiffness and $x_{contact}$ is the jaw position at first contact. This method complements current-based estimation and can serve as a cross-check, but $k_{eff}$ varies with the workpiece.

**Key Points**

- A static map is the baseline and is often adequate for repeatable, well-characterized applications.
- Observer and Kalman approaches improve dynamic performance but need identified model parameters.
- Fusing current-based and stiffness-based estimates provides a plausibility check.

### Force Control Architectures

#### Open-Loop Current Limiting (Torque Clamp)

The simplest form of force control: close the jaws in position or speed mode and cap the motor current at a value corresponding to the desired force. When the jaws contact the part, the motor stalls at the current limit, producing approximately the target force.

- **Advantage:** simple, robust, no force estimate needed at runtime.
- **Limitation:** the achieved force inherits all friction and calibration errors, and the force overshoots if the jaws impact the part at speed.

#### Cascaded Position-Velocity-Current Loops with Force Limit

The standard servo structure with an outer force limiter:

```mermaid
flowchart LR
    A[Target position] --> B[Position loop]
    B --> C[Velocity loop]
    C --> D[Current limit i_max from F_target]
    D --> E[Current loop]
    E --> F[Motor and drive train]
    F --> G[Encoder]
    G --> B
    G --> C
    F --> H[Current sense]
    H --> E
    H --> I[Force estimator]
    I --> J[Force monitor / limit check]
```

The force target sets the current ceiling through the inverse of the calibrated map. The position loop drives toward a position past the part surface, and the limit turns the position error into a controlled force after contact.

#### Explicit Force Control Loop

An outer loop compares the estimated force to the target and adjusts the current command:

$$i_q^* = K_p\,e_F + K_i\!\int e_F\,dt + i_{ff}, \qquad e_F = F_{target} - \hat{F}$$

where $i_{ff}$ is the feedforward current from the inverse static map. The feedforward removes most of the steady-state work from the integrator, which improves response and reduces windup.

Anti-windup is essential: when the current saturates, clamp the integrator (for example by back-calculation) so it does not accumulate.

#### Impedance and Admittance Control

Instead of tracking a force setpoint directly, the gripper is made to behave as a virtual mass-spring-damper:

$$F = M_d\,\ddot{e}_x + D_d\,\dot{e}_x + K_d\,e_x$$

where $e_x = x - x_d$ is position error relative to a desired trajectory. Impedance control is useful for compliant, safe interaction, and for gripping deformable objects, because it limits force growth with position error.

#### Hybrid Position-Force Strategy

The most common industrial pattern for pick-and-place:

1. **Approach:** position control at moderate speed.
2. **Contact detection:** detect the rise in current or drop in velocity.
3. **Force ramp:** transition to force control, ramping to the target force.
4. **Hold:** maintain force (or hand off to a lock or brake).
5. **Release:** ramp force down, then open under position control.

### Contact Detection

Detecting first contact allows a smooth transition from motion to force control. Common criteria:

- **Current threshold:** measured current exceeds the free-motion friction level by a margin.
- **Velocity drop:** velocity falls below a fraction of the commanded velocity while current is high.
- **Position error growth:** following error exceeds a threshold.
- **Derivative-based:** the rate of change of estimated force exceeds a threshold.

A robust detector combines conditions and requires them to persist over a short time window, which avoids false triggering from acceleration current spikes at motion start.

$$\text{contact} = \bigl(\hat{F} > F_{th}\bigr)\ \wedge\ \bigl(|\omega| < \omega_{th}\bigr)\ \text{for}\ T_{persist}$$

### Tuning Guidelines

- **Current loop first:** tune for a bandwidth well above the outer loops (commonly a decade or more above them is a reasonable target).
- **Velocity loop next:** set to reject friction disturbances without exciting backlash or elastic resonance.
- **Force loop last:** bandwidth is limited by the current loop, encoder and filter delay, and the mechanical compliance of the contact.
- **Contact impact:** reduce approach speed near the expected contact position to limit overshoot.
- **Stiff versus soft parts:** a stiff part (metal) converts small position errors into large forces, so it demands lower loop gain and slower approach. A soft part is more forgiving but exhibits creep.

**Example**

A rough force-loop stability consideration: for a gripper in contact with a part of stiffness $k_c$, the closed force loop behaves like a stiff plant. If the effective loop gain is $K_p \, g_{plant}$ and the sample delay is $T_d$, then stability generally requires that the crossover frequency stay well below $1/T_d$. Doubling the contact stiffness effectively doubles the loop gain, so a gain tuned on a soft part may go unstable on a rigid one. [Inference] The exact margin depends on the drive dynamics and should be verified experimentally.

### Sources of Error and Mitigation

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Friction (direction dependent) | Offset and hysteresis in $\hat{F}$ | Direction-specific calibration, friction model |
| Temperature (magnet, resistance, lubricant) | Drift of $K_t$ and friction | Temperature compensation, recalibration |
| Position-dependent mechanical advantage | Force varies with stroke | Position-indexed lookup table |
| Current sensor offset and gain | Bias in $\hat{F}$ | Startup offset calibration, gain trim |
| Backlash | Delay and dead-zone in force transitions | Approach from a consistent direction, preload |
| Acceleration currents | False force readings during motion | Estimate only in quasi-static state, or subtract inertial term |
| Wear | Drift of friction over life | Periodic recalibration, drift monitoring |
| Compliance and elasticity | Force lag versus motor torque | Model elasticity or add force sensor |
| Voltage sag or saturation | Current not tracking command | Use measured current, monitor bus voltage |

### Hybrid Sensing: When to Add a Force Sensor

Current-based estimation is adequate for many tasks, but some applications justify a direct sensor:

- **Strain-gauge or load-cell jaws:** direct force measurement, high accuracy, higher cost and complexity.
- **Force-sensitive resistors or piezo films:** low-cost contact sensing, limited accuracy and drift.
- **Series elastic element with position sensing:** measure deflection of a known spring to infer force. This offers good resolution and shock tolerance, but adds compliance.
- **Tactile arrays:** provide contact distribution and slip detection.

Direct sensing enables **closed-loop force control with low dependence on friction**, and it can be used to **calibrate and auto-correct** the current-based model online.

### Slip Detection and Grip Adaptation

Force control is often paired with slip handling:

- **Incipient slip indicators:** vibration in the force or current signal, micro-motion in jaw position.
- **Adaptive grip:** increase grip force by a step when slip indicators appear, up to a safe maximum.
- **Load-aware force setting:** compute the minimum force from the required holding equation and add a margin.

The minimum force to hold a part of mass $m$ under acceleration $a$ with jaw-pad friction $\mu_p$ and $n$ contacts is:

$$F_{min} = \frac{m\,(g+a)}{n\,\mu_p}\cdot SF$$

Adaptive schemes can start near this value and adjust based on detected slip.

### Safety Limits and Monitoring

- **Force ceiling:** enforce a hard upper current limit in firmware and drive hardware, independent of the control loop.
- **Rate limiting:** limit the rate of force change ($dF/dt$) to reduce impact and clamping severity.
- **Collaborative limits:** applications where humans may contact the gripper must respect force and pressure limits from ISO/TS 15066, and the estimator's uncertainty must be included in the limit margin.
- **Plausibility checks:** compare current-based force against position-based stiffness estimates and flag inconsistency.
- **Thermal protection:** sustained high current heats the motor, which changes $K_t$ and can trigger derating. Monitor winding temperature or estimate it from a thermal model.
- **Uncertainty budgeting:** the safe setpoint must account for estimator error. If the estimator has uncertainty $\pm\delta F$, the setpoint should not exceed the limit minus $\delta F$.

$$F_{setpoint} \le F_{limit} - \delta F$$

[Inference] Safety-rated force limiting typically requires a certified safety function and a documented risk assessment; a non-safety-rated current estimate is generally not sufficient on its own.

### Implementation Example

```python
# Illustrative force-control routine with current-based estimation.
# Structure only; parameters must come from calibration.

class CurrentForceEstimator:
    def __init__(self, a_close, b_close, a_open, b_open, alpha=0.2):
        self.a = {"close": a_close, "open": a_open}
        self.b = {"close": b_close, "open": b_open}
        self.alpha = alpha
        self.i_filt = 0.0
        self.direction = "close"

    def update(self, i_q_measured, velocity):
        # Low-pass filter the measured current
        self.i_filt = self.alpha * i_q_measured + (1 - self.alpha) * self.i_filt
        # Track the most recent motion direction for the hysteresis branch
        if velocity > 1e-3:
            self.direction = "close"
        elif velocity < -1e-3:
            self.direction = "open"
        d = self.direction
        return self.a[d] * self.i_filt + self.b[d]

    def current_for_force(self, force_target, direction="close"):
        # Inverse static map (feedforward current)
        return (force_target - self.b[direction]) / self.a[direction]


class ForceController:
    def __init__(self, est, kp, ki, i_max, dt):
        self.est, self.kp, self.ki = est, kp, ki
        self.i_max, self.dt = i_max, dt
        self.integ = 0.0

    def step(self, force_target, i_meas, velocity):
        f_hat = self.est.update(i_meas, velocity)
        err = force_target - f_hat
        i_ff = self.est.current_for_force(force_target)
        integ_next = self.integ + err * self.dt
        i_cmd = i_ff + self.kp * err + self.ki * integ_next
        # Saturate and apply anti-windup (only integrate when unsaturated)
        if abs(i_cmd) < self.i_max:
            self.integ = integ_next
        i_cmd = max(-self.i_max, min(self.i_max, i_cmd))
        return i_cmd, f_hat
```

### Validation and Testing

**Static accuracy test.** Compare $\hat{F}$ against a reference load cell across the force range, in both closing and opening directions. Report error as absolute (N) and relative (% of reading and % of full scale).

**Repeatability test.** Grip the same reference fixture many times and compute the standard deviation of the achieved force.

**Temperature test.** Repeat at cold, ambient, and hot operating conditions, after thermal soak.

**Dynamic response test.** Apply force step commands and measure rise time, overshoot, and settling time against the reference sensor.

**Impact test.** Approach a rigid fixture at various speeds and record peak force overshoot.

**Long-term drift test.** Re-run calibration checks after a defined number of cycles to quantify drift from wear.

**Part-variation test.** Grip a range of part stiffnesses and sizes to confirm the force loop remains stable.

A quantitative acceptance criterion should be stated, for example: "estimated force within a defined tolerance of reference across the rated range, in both directions, at all specified temperatures." [Inference] Appropriate tolerances depend on the application and on the safety margin.

### Common Pitfalls

- Treating estimated force as measured force, and omitting the uncertainty from setpoint choices.
- Ignoring friction hysteresis, which produces different actual forces for the same current on closing versus opening.
- Calibrating at one position or temperature and applying the result everywhere.
- Estimating force during acceleration without removing the inertial current.
- Using a force-loop gain tuned on a soft part with a rigid one.
- Allowing integrator windup at the current limit.
- Neglecting the current-sensor offset, which biases every estimate.
- Assuming a self-locking drive gives an accurate low-force estimate, when friction dominates at low force.

### Conclusion

Force control in electric grippers rests on a chain from current to torque to jaw force, and current-based estimation is a model of that chain. Its accuracy is set by friction, temperature, mechanical advantage variation, and sensing quality. A calibrated static map with friction compensation covers many applications, while disturbance observers, Kalman filters, and hybrid sensing extend performance where precision or safety demands it. Robust designs combine direction-aware calibration, feedforward with anti-windup feedback, contact detection, hard current limits, uncertainty-aware setpoints, and validation against a reference force sensor.

**Related Topics**

- Friction modeling: Coulomb, Stribeck, and LuGre models
- Field-oriented control and current loop design for PMSM drives
- Disturbance observer design and bandwidth selection
- Kalman filter tuning for load estimation
- Series elastic actuators and force sensing by deflection
- Tactile sensing and slip detection
- Impedance and admittance control for grasping
- Gripper safety limits under ISO/TS 15066
- Thermal modeling of motor winding temperature
- Online recalibration and adaptive estimation