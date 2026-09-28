## Discrete-Time PID Implementation

### Overview

Nearly all practical PID controllers today run on digital hardware — microcontrollers, PLCs, or embedded processors — rather than as continuous-time analog circuits. Implementing PID in discrete time requires approximating the continuous integral and derivative operations using sampled data, selecting an appropriate sample rate, and addressing numerical and structural issues (accumulator representation, filtering, computational order) that do not arise in the idealized continuous-time formulation.

### From Continuous to Discrete: The Sampling Framework

Given a continuous-time PID law (see The Complete PID Control Law):

$$u(t)=K_pe(t)+K_i\int_0^te(\tau)\,d\tau+K_d\frac{de(t)}{dt}$$

A digital implementation samples the error at discrete intervals $T_s$ (the sample period), computing $u_k$ from $e_k=e(kT_s)$ and past values, then holding this value constant (zero-order hold) until the next sample.

**Key Points**

- The sample period $T_s$ must be chosen small relative to the closed-loop system's dominant time constant — a common guideline is $T_s\leq\frac{1}{10}$ of the closed-loop rise time or dominant time constant, though the appropriate margin depends on the specific application and desired discretization fidelity [Inference — this is a widely cited rule of thumb in digital control practice, not a strict mathematical requirement].
- Sampling introduces inherent delay (roughly $T_s/2$ on average due to the zero-order hold) and can degrade stability margins compared to the continuous-time design if $T_s$ is too large relative to the loop bandwidth — this connects directly to the discussion of delay margin in Stability Margins from Frequency Response.

### Discretizing the Integral Term

The continuous integral $\int_0^te(\tau)d\tau$ is most commonly approximated using one of two numerical integration rules:

**Forward/Backward Euler (Rectangular) Rule**:

$$I_k=I_{k-1}+K_ie_kT_s\quad\text{(backward, using current sample)}$$

**Trapezoidal (Tustin) Rule**:

$$I_k=I_{k-1}+K_i\frac{e_k+e_{k-1}}{2}T_s$$

**Key Points**

- The **recursive (incremental) form** — updating $I_k$ from $I_{k-1}$ rather than resumming the entire error history at each step — is standard in embedded implementations, since it requires only storing the previous accumulator value, not the full error history.
- The trapezoidal rule is generally more accurate (lower discretization error for a given $T_s$) than the simple rectangular rule, at the cost of requiring both $e_k$ and $e_{k-1}$ in the update (a negligible implementation cost in practice).
- This recursive accumulator form naturally supports anti-windup clamping (see Integral Windup and Its Consequences) by simply limiting the update to $I_k$ before it is used in the control sum.

### Discretizing the Derivative Term

The continuous derivative $de(t)/dt$ is most commonly approximated via **backward finite difference**:

$$D_k=K_d\frac{e_k-e_{k-1}}{T_s}$$

or, using derivative-on-measurement (standard practice, see Derivative Control and Damping Improvement) to avoid setpoint kick:

$$D_k=-K_d\frac{y_k-y_{k-1}}{T_s}$$

**Key Points**

- Raw finite-differencing amplifies high-frequency noise (each sample-to-sample difference of a noisy signal is itself noisy), so a **discrete low-pass filter** is standard practice, implemented as a first-order IIR filter applied either to the raw measurement before differencing or to the computed derivative term itself.
- A common discrete filtered-derivative form (bilinear/Tustin discretization of the continuous filtered derivative $\frac{K_ds}{1+(T_d/N)s}$) takes the recursive structure:



  $$D_k=\alpha D_{k-1}+\beta(y_k-y_{k-1})$$

  where $\alpha$, $\beta$ are coefficients derived from $K_d$, the filter time constant $T_d/N$, and $T_s$ [Inference — the exact coefficient derivation depends on the specific discretization method (Tustin, matched pole-zero, etc.) used, and differs slightly across control libraries/textbooks].

### Standard (Positional) Form Implementation

**Procedure**

The direct discretized parallel-form PID, computing the absolute control output at each step:

$$u_k=K_pe_k+I_k+D_k$$

with $I_k$ and $D_k$ updated recursively as above, followed by actuator saturation and anti-windup logic.

**Example**

Pseudocode for one control loop iteration:



```
e_k = setpoint - measurement
I_k = I_prev + Ki * e_k * Ts        // or trapezoidal form
D_k = -Kd * (measurement - meas_prev) / Ts   // derivative on measurement
u_ideal = Kp * e_k + I_k + D_k
u_applied = saturate(u_ideal, u_min, u_max)
if (u_applied != u_ideal):          // anti-windup clamping
    I_k = I_prev                    // freeze integral update
apply u_applied to actuator
I_prev = I_k
meas_prev = measurement
```

**Output**: This structure requires storing only $I_{prev}$ and $meas\_prev$ (or $e_{prev}$) between iterations — minimal memory footprint suited to resource-constrained embedded targets.

### Incremental (Velocity) Form Implementation

An alternative formulation computes the **change** in control output rather than its absolute value:

$$\Delta u_k=K_p(e_k-e_{k-1})+K_iT_se_k+\frac{K_d}{T_s}(e_k-2e_{k-1}+e_{k-2})$$



$$u_k=u_{k-1}+\Delta u_k$$

**Key Points**

- Naturally suited to actuators that expect incremental commands (e.g., stepper motor drivers, some valve positioners) rather than absolute setpoints.
- Since only $\Delta u_k$ is computed and then explicitly saturated/rate-limited, some implementations find this form simplifies bumpless transfer between manual and automatic modes (the "bump" at transfer is naturally limited to a single incremental step) [Inference — the degree of implementation simplification depends on the specific system architecture and is not automatic without explicit handling in all cases].
- Still requires explicit anti-windup consideration in practice — the incremental form does not eliminate windup risk automatically, since prolonged saturation of $u_k$ still means the plant is not responding to the "intended" trajectory implied by continued nonzero $\Delta u_k$ computation [Unverified — the exact windup behavior of the incremental form under prolonged saturation is implementation-dependent and requires the same explicit handling as the positional form in most practical cases].

```mermaid
flowchart TD
    A["Sample error e_k = setpoint - measurement"] --> B["Update integral accumulator I_k"]
    A --> C["Compute filtered derivative D_k (on measurement)"]
    B --> D["Sum: u_ideal = Kp*e_k + I_k + D_k"]
    C --> D
    D --> E{"u_ideal within actuator limits?"}
    E -->|"Yes"| F["Apply u_ideal; proceed to next sample"]
    E -->|"No"| G["Saturate; apply anti-windup logic"]
    G --> F
    F --> H["Wait for next sample period Ts"]
    H --> A
```

### Fixed-Point vs. Floating-Point Implementation

**Key Points**

- On resource-constrained microcontrollers without hardware floating-point units, PID arithmetic is sometimes implemented in **fixed-point** representation for computational efficiency, requiring careful scaling of gains and intermediate values to avoid overflow or excessive quantization error.
- **Integer overflow of the integral accumulator** is a particular hazard in fixed-point implementations with prolonged saturation or large sustained error — explicit bounds checking on the accumulator (which also serves as a coarse anti-windup safety net, see Integral Limiting in Integral Windup and Its Consequences) is important.
- Modern embedded processors with hardware floating-point support (common in current microcontroller families used in robotics) reduce the practical necessity of fixed-point implementation for most PID applications, though fixed-point remains relevant in cost- or power-constrained designs [Inference — the prevalence of floating-point-capable hardware in modern embedded robotics platforms is a general trend, but specific project constraints may still favor fixed-point implementation].

### Computational Order and Timing Considerations

**Key Points**

- The control loop's computational steps (sensor read, error computation, PID calculation, output write) should complete well within one sample period $T_s$ to avoid introducing additional, effectively-unmodeled delay into the loop — a common guideline is keeping computation time to a small fraction of $T_s$ to preserve timing margin for scheduling jitter and other system tasks [Inference — the specific fraction considered acceptable is application- and criticality-dependent, not a universal fixed threshold].
- **Sampling jitter** (variation in the actual time between samples, rather than a perfectly constant $T_s$) can degrade performance, particularly for the derivative term, which is directly sensitive to the assumed $T_s$ in its finite-difference calculation — real-time operating systems or dedicated timer interrupts are commonly used in robotics control loops specifically to minimize this jitter.
- In systems with multiple cascaded control loops (see cascade architectures referenced elsewhere in this curriculum), inner loops (e.g., current/torque) typically run at a substantially higher sample rate than outer loops (e.g., position), reflecting their faster dynamics and tighter timing requirements.

### Practical Considerations for Robotics

**Key Points**

- Robotic joint controllers commonly implement discrete PID within a real-time control loop running on a dedicated motor controller or real-time-capable embedded processor, with sample rates ranging from hundreds of Hz to several kHz depending on the loop (current loops fastest, position loops typically slower) [Inference — specific sample rate ranges vary substantially across different robotic platforms, actuator technologies, and application requirements, and no single value is universal].
- **Encoder quantization** interacts directly with the discrete derivative term: at low velocity, a low-resolution encoder can produce a derivative estimate that jumps discretely rather than varying smoothly, requiring either higher-resolution sensing, derivative filtering, or velocity estimation techniques (e.g., observer-based velocity estimation) beyond simple finite-differencing.
- Communication latency in networked or distributed robotic control architectures (e.g., control commands sent over a fieldbus to a remote actuator) adds effective dead time to the loop, which should be accounted for in both sample-rate selection and stability margin verification (connecting to the delay-margin discussion in Stability Margins from Frequency Response).

**Conclusion**: Discrete-time PID implementation requires translating the idealized continuous-time control law into a sampled, recursive computation, with explicit attention to numerical integration/differentiation method, derivative filtering, anti-windup logic, sample-rate selection, and timing consistency — none of which are visible in the continuous-time transfer-function analysis but all of which materially affect real-world controller performance. The positional (absolute) and incremental (velocity) forms offer alternative implementation structures suited to different actuator interfaces, but both require the same underlying care regarding windup, noise, and timing that any practical digital control system demands.

**Related Topics**

- Integral Windup and Anti-Windup Implementation
- Derivative Filtering and Noise Rejection in Discrete Systems
- Sample-Rate Selection and the Discretization-Stability Tradeoff
- Cascade Control Architectures with Multi-Rate Sampling
- Real-Time Operating Systems and Timing Jitter in Embedded Control