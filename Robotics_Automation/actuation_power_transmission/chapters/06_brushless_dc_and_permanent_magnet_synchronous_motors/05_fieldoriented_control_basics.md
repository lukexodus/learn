## Field-Oriented Control Basics


### Overview

Field-Oriented Control (FOC), also called vector control, is a control strategy for AC machines that transforms three-phase, time-varying stator currents into a rotating two-axis reference frame in which torque- and flux-producing current components can be controlled independently, much as they are inherently decoupled in a separately excited DC motor. FOC underlies the sinusoidal commutation of PMSM and BLDC machines discussed under Trapezoidal and Sinusoidal Commutation and the vector control strategy for induction motors introduced under Variable Frequency Drives. This document develops the coordinate transformation chain, current control loop structure, and practical implementation steps in detail.

### Motivation: Why Transform Coordinates

**Key Points**

- In the stationary three-phase frame, stator currents $i_a, i_b, i_c$ are sinusoidal functions of time even under constant torque and speed conditions, making direct PI control of these AC quantities difficult (a PI controller tracking a pure sinusoidal reference exhibits steady-state phase and magnitude error).
- Transforming these AC quantities into a reference frame rotating synchronously with the rotor's magnetic field converts them into DC (constant) quantities under steady-state operation, allowing standard PI controllers — well suited to DC setpoint tracking — to achieve zero steady-state error.
- This transformation directly operationalizes the rotating space-vector concept introduced under Rotating Magnetic Field Fundamentals: the same physical rotating field, viewed from a reference frame rotating at the same speed, appears stationary.

### The Clarke Transformation (abc → αβ)

The first stage converts the three-phase stationary quantities into an equivalent two-axis stationary orthogonal frame ($\alpha\beta$), exploiting the fact that three balanced phase currents summing to zero contain only two independent degrees of freedom:

$$i_\alpha = i_a$$



$$i_\beta = \frac{1}{\sqrt{3}}(i_a + 2i_b)$$

(Equivalent forms exist depending on amplitude-invariant vs. power-invariant convention.) This produces a two-dimensional current vector $(i_\alpha, i_\beta)$ that traces a circular locus over one electrical revolution under balanced sinusoidal excitation — the stationary-frame representation of the same rotating space vector derived under Rotating Magnetic Field Fundamentals.

### The Park Transformation (αβ → dq)

The second stage rotates the stationary $\alpha\beta$ frame into a frame synchronized with rotor electrical angle $\theta_e$ (measured via encoder, resolver, or sensorless estimator, as discussed under Hall Effect and Sensorless Commutation):

$$i_d = i_\alpha\cos\theta_e + i_\beta\sin\theta_e$$



$$i_q = -i_\alpha\sin\theta_e + i_\beta\cos\theta_e$$

**Key Points**

- The $d$-axis is conventionally aligned with the rotor's magnet flux axis (for PMSM) or rotor flux axis (for induction motors); the $q$-axis leads it by 90 electrical degrees.
- Under steady-state balanced operation, $i_d$ and $i_q$ become constant DC values rather than time-varying sinusoids — this is the entire purpose of the transformation chain.
- The inverse Park and inverse Clarke transformations perform the reverse mapping, converting controller-computed $d$/$q$ voltage commands back into three-phase voltage references for PWM generation.

### Diagram: FOC Transformation Chain

```mermaid
flowchart LR
    A[Measured Phase Currents<br/>ia ib ic] --> B[Clarke Transform<br/>abc to alpha-beta]
    B --> C[Park Transform<br/>alpha-beta to dq<br/>using rotor angle theta_e]
    C --> D[d-axis Current Controller<br/>PI Loop]
    C --> E[q-axis Current Controller<br/>PI Loop]
    D --> F[Inverse Park Transform<br/>dq to alpha-beta]
    E --> F
    F --> G[Inverse Clarke / SVPWM<br/>alpha-beta to abc]
    G --> H[Inverter Switching Signals]
    I[Rotor Position Sensor<br/>or Sensorless Estimator] --> C
    I --> F
```

### Cascaded Control Loop Structure

**Key Points**

- **Current (torque) loop** (innermost, fastest): regulates $i_d$ and $i_q$ to their commanded references using PI controllers, typically executed at the PWM switching frequency or a submultiple of it, producing voltage commands $v_d$, $v_q$.
- **Speed loop** (middle): a PI controller compares commanded speed to measured/estimated speed and outputs a torque (equivalently, $i_q$) reference for the current loop, executed at a slower rate than the current loop.
- **Position loop** (outermost, slowest, when present): a controller (often PI or PID) compares commanded position to measured position and outputs a speed reference for the speed loop, used in servo and positioning applications rather than pure speed or torque control applications.
- This cascaded structure allows each loop to be tuned largely independently, provided adequate bandwidth separation exists between loops (each outer loop typically tuned for bandwidth at least 5–10× slower than the loop it commands).

### Diagram: Cascaded Control Loop Structure

```mermaid
flowchart LR
    A[Position Reference] --> B[Position PI Loop]
    B --> C[Speed Reference]
    C --> D[Speed PI Loop]
    D --> E[Torque / iq Reference]
    E --> F[Current PI Loops<br/>id and iq]
    F --> G[Voltage Commands<br/>vd vq]
    G --> H[Motor and Power Stage]
    H -.Measured Speed.-> D
    H -.Measured Position.-> B
    H -.Measured Current.-> F
```

### Reference Frame Alignment Conventions

**Key Points**

- **Rotor flux orientation**: the $d$-axis aligns with the rotor's magnetic flux vector — the standard convention for PMSM (aligned with permanent-magnet flux) and for induction motor rotor-flux-oriented control.
- **Stator flux orientation** and **air-gap flux orientation**: alternative alignment conventions occasionally used in induction motor control, each with different decoupling properties between torque and flux control; rotor flux orientation remains the most common due to its clean decoupling structure matching the torque equation.
- Correct, continuously accurate knowledge of $\theta_e$ is essential to the entire FOC structure: an error in rotor angle estimation directly misaligns the $d$/$q$ axes from the true flux axis, degrading torque accuracy and, in poorly estimated sensorless implementations, risking instability.

### Reference Current Generation

**Key Points**

- For a non-salient PMSM (SPM), the torque equation from Permanent Magnet Synchronous Motors reduces to $T_e \propto \lambda_{pm} i_q$, so the standard reference strategy is simply $i_d^* = 0$ and $i_q^*$ set proportional to the commanded torque.
- For an IPM PMSM with reluctance torque contribution, $i_d^*$ and $i_q^*$ references are jointly computed via the Maximum Torque Per Ampere (MTPA) trajectory discussed under Permanent Magnet Synchronous Motors, typically implemented as a precomputed lookup table indexed by commanded torque.
- For induction motors under rotor-flux-oriented FOC, $i_d^*$ (aligned with rotor flux) is set to establish and maintain the desired air-gap flux level (often held constant below base speed, reduced during field weakening above base speed per Variable Frequency Drives), while $i_q^*$ is set proportional to commanded torque, given a known or estimated rotor flux magnitude.

### Practical Implementation Requirements

**Key Points**

- **Current sensing**: typically two of three phase currents are measured directly (the third computed from Kirchhoff's current law, since balanced three-phase currents sum to zero), using shunt resistors, Hall-effect current sensors, or isolated current transducers, feeding the Clarke transformation.
- **Rotor position/angle sensing**: an encoder or resolver providing direct $\theta_e$ measurement, or a sensorless estimator (back-EMF observer or high-frequency injection, per Hall Effect and Sensorless Commutation) providing an estimated $\hat\theta_e$.
- **PWM generation**: the inverse-transformed voltage commands are converted to switching duty cycles via Space Vector PWM or sinusoidal PWM, as introduced under Variable Frequency Drives, then applied to the inverter bridge.
- **Parameter identification**: accurate FOC performance depends on knowledge of motor parameters ($R_s$, $L_d$, $L_q$, $\lambda_{pm}$ or rotor time constant for induction motors); modern drives commonly include an automated self-commissioning/auto-tuning routine to measure these parameters before normal operation.

### Common Practical Challenges

**Key Points**

- **Current sensor offset and gain errors**: introduce a DC bias or scaling error in the transformed $dq$ currents, manifesting as torque ripple at the fundamental electrical frequency; addressed via sensor calibration routines.
- **Rotor angle estimation error** (in sensorless implementations): directly couples into torque accuracy and, at its worst, control instability, particularly problematic at low speed where sensorless methods are inherently less accurate, as discussed under Hall Effect and Sensorless Commutation.
- **PWM dead-time effects**: the brief interval during which both switches in an inverter leg are deliberately held off (to prevent shoot-through) introduces small voltage distortion at each current zero-crossing, appearing as low-order current harmonics; dead-time compensation algorithms are commonly included in production FOC firmware.
- **Bandwidth interaction between cascaded loops**: insufficient bandwidth separation between current, speed, and position loops can produce oscillatory or unstable overall behavior, requiring careful sequential tuning (innermost loop first) during commissioning.

### Application Guidance

**Key Points**

- FOC is the standard control approach wherever high dynamic performance, low torque ripple, wide speed range (including field weakening), or precise positioning is required across PMSM, BLDC (driven sinusoidally), induction, and synchronous reluctance machine types.
- The specific reference-current generation strategy ($i_d=0$, MTPA, or flux-magnitude-based) must match the underlying machine type (SPM, IPM, or induction), while the overall transformation and cascaded loop architecture remains structurally consistent across machine types.
- Sensored FOC remains preferable wherever full-range (including zero-speed) torque accuracy is required; sensorless FOC is increasingly viable across a growing operating range as estimation algorithms and computational hardware improve.

**Related Topics**

- Rotating Magnetic Field Fundamentals
- Permanent Magnet Synchronous Motors
- Trapezoidal and Sinusoidal Commutation
- Hall Effect and Sensorless Commutation
- Variable Frequency Drives
- Space Vector PWM Implementation
- PI Controller Tuning for Cascaded Motor Control Loops