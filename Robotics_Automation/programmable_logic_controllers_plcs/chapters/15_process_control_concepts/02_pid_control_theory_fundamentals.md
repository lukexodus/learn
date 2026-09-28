## PID Control Theory Fundamentals


### Overview

Proportional-Integral-Derivative (PID) control is the most widely deployed feedback control algorithm in industrial process control. It computes a control output by combining three terms, each responding to a different characteristic of the error signal over time: its current magnitude, its accumulated history, and its rate of change.

### The Error Signal

All PID action is driven by the error between the desired setpoint and the measured process variable:

$$e(t) = SP(t) - PV(t)$$

where $SP$ is the setpoint and $PV$ is the process variable (the measured value from the sensor).

### The Standard PID Equation

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

An equivalent and common industrial form uses time constants instead of the integral/derivative gains directly:

$$u(t) = K_p \left[ e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d \frac{de(t)}{dt} \right]$$

where $T_i$ is the integral time (reset time) and $T_d$ is the derivative time (rate time). The relationship between the two forms is $K_i = K_p / T_i$ and $K_d = K_p T_d$.

```mermaid
flowchart LR
    SP[Setpoint] --> S((Sum))
    PV[Process Variable] --> S
    S -.error e t.-> P[Proportional: Kp * e]
    S -.error e t.-> I["Integral: Ki * Integral(e dt)"]
    S -.error e t.-> D["Derivative: Kd * de/dt"]
    P --> Sum2((Sum))
    I --> Sum2
    D --> Sum2
    Sum2 --> U[Control Output u t]
    U --> Proc[Process]
    Proc --> PV
```

### Proportional Term

$$u_P(t) = K_p \, e(t)$$

**Key Points**

- Produces an output directly proportional to the current error — larger error produces a larger corrective action.
- Acting alone (P-only control), a proportional controller nearly always exhibits **steady-state offset**: a persistent residual error, because some nonzero error is required to sustain a nonzero output that balances the process load.
- Increasing $K_p$ reduces steady-state offset and speeds up response but increases the risk of overshoot and oscillation as $K_p$ grows large.

**Example**

For a temperature loop with $K_p = 2$ and a $5°C$ error, the proportional term contributes $10\%$ additional controller output (assuming output is expressed as a percentage and gain units are configured accordingly).

### Integral Term

$$u_I(t) = K_i \int_0^t e(\tau)\,d\tau = \frac{K_p}{T_i}\int_0^t e(\tau)\,d\tau$$

**Key Points**

- Accumulates error over time, so even a small persistent error eventually produces a significant corrective output — this is what eliminates the steady-state offset left by proportional-only control.
- A smaller $T_i$ (integral time) means more aggressive integral action; a larger $T_i$ means slower, gentler accumulation.
- **Integral windup**: If the controller output saturates (e.g., valve fully open) while error persists, the integral term continues accumulating unboundedly. When the error finally reverses, the controller may take an extended time to "unwind" the excess accumulated integral, causing significant overshoot. Anti-windup mechanisms (clamping, back-calculation) are standard mitigations.

```mermaid
flowchart TD
    A[Error persists while output saturated] --> B[Integral term keeps accumulating]
    B --> C[Error reverses sign]
    C --> D[Output remains saturated until integral unwinds]
    D --> E[Significant overshoot before recovery]
```

### Derivative Term

$$u_D(t) = K_d \frac{de(t)}{dt} = K_p T_d \frac{de(t)}{dt}$$

**Key Points**

- Responds to the rate of change of error, effectively anticipating future error based on the current trend and providing a "braking" effect against rapid changes.
- Improves transient response and can reduce overshoot by counteracting fast-approaching error correction before it overshoots the setpoint.
- Highly sensitive to measurement noise, since noise produces large instantaneous rate-of-change values; derivative action is often applied to a filtered signal or applied to the process variable rather than the error (to avoid "derivative kick" from setpoint step changes).

**Derivative Kick**

A sudden setpoint change causes an instantaneous spike in $de/dt$ if derivative acts on the error signal directly, producing an abrupt, undesirable output spike. Most industrial PID implementations instead compute the derivative term on the measured PV:

$$u_D(t) = -K_d \frac{dPV(t)}{dt}$$

since the process variable typically changes smoothly, avoiding the artificial discontinuity introduced by a stepped setpoint.

### Combined Response Behavior

| Term | Responds to | Primary Benefit | Primary Risk |
| --- | --- | --- | --- |
| Proportional (P) | Current error magnitude | Fast, simple correction | Steady-state offset |
| Integral (I) | Accumulated error over time | Eliminates steady-state offset | Overshoot, integral windup |
| Derivative (D) | Rate of change of error | Dampens oscillation, anticipates trend | Amplifies measurement noise |

### Step Response Characteristics

Key performance metrics used to evaluate a tuned PID loop's step response:

- **Rise time**: Time for the PV to first reach the setpoint (or a defined percentage band, e.g., 90%).
- **Overshoot**: The amount by which PV exceeds setpoint before settling, usually expressed as a percentage of the setpoint step size.
- **Settling time**: Time required for PV to remain within a specified tolerance band (e.g., ±2%) around setpoint.
- **Steady-state error**: The residual difference between PV and setpoint after the transient response has settled.

```mermaid
flowchart LR
    subgraph Response["Typical Underdamped Step Response"]
        direction LR
        A[Setpoint Step] --> B[Rise]
        B --> C[Overshoot Peak]
        C --> D[Damped Oscillation]
        D --> E[Settled within Tolerance Band]
    end
```

### Discrete-Time Implementation (PLC Scan Cycle Context)

**Key Points**

- A PLC executes its control program on a fixed or bounded **scan cycle**, so the continuous PID equation must be discretized for implementation.
- The integral term is commonly implemented as a running sum updated each scan:

$$I_n = I_{n-1} + K_i \, e_n \, \Delta t$$

- The derivative term is commonly implemented as a backward difference:

$$D_n = K_d \frac{PV_{n-1} - PV_n}{\Delta t}$$

where $\Delta t$ is the scan interval (or a fixed control-loop execution interval, which may run slower than the base PLC scan for numerical stability).

**Example (Discrete PID Pseudocode)**

```text
// Executed once per control interval (dt)
error := Setpoint - PV;
P_term := Kp * error;

Integral := Integral + (Ki * error * dt);
Integral := CLAMP(Integral, Integral_Min, Integral_Max);  // anti-windup

Derivative := -Kd * (PV - PV_previous) / dt;  // derivative on PV, not error

Output := P_term + Integral + Derivative;
Output := CLAMP(Output, Output_Min, Output_Max);

PV_previous := PV;
```

[Confirmed] Deriving the derivative term from the measured PV rather than the error, and clamping the integral term, are both standard practices implemented in commercial PID function blocks (e.g., Rockwell PIDE, Siemens PID_Compact), though exact internal structuring and additional filtering vary by vendor and firmware version.

### Controller Structures: Ideal, Parallel, and Series

**Key Points**

- **Ideal (standard) form**: The form shown above, with a single $K_p$ scaling all three terms via $T_i$ and $T_d$.
- **Parallel form**: $P$, $I$, and $D$ gains ($K_p$, $K_i$, $K_d$) are entirely independent, with no shared scaling factor.
- **Series (interacting) form**: Historically derived from analog pneumatic controller design, where the proportional and integral stages interact multiplicatively with the derivative stage.
- [Inference] Because these forms are mathematically related but not numerically identical, tuning parameters derived for one form generally cannot be directly transferred to another form without conversion, which is a common source of confusion when migrating control strategies between platforms.

### Practical Tuning Considerations (Introductory)

**Key Points**

- Tuning seeks to balance responsiveness (fast rise time) against stability (low overshoot, minimal oscillation) — these objectives are generally in tension with one another.
- A common qualitative starting approach: increase $K_p$ until the loop is responsive but not excessively oscillatory, then add integral action to eliminate steady-state offset, then optionally add derivative action to dampen overshoot if the process is not excessively noisy.
- [Speculation] Some practitioners deliberately omit derivative action entirely on noisy or fast processes (e.g., flow control), since the noise-amplification drawback frequently outweighs the transient-response benefit in those specific loop types — though this is a general heuristic rather than a fixed rule, and its applicability depends on-the actual noise characteristics of the specific signal.

**Next Steps**

- PID tuning methodologies: Ziegler-Nichols, Cohen-Coon, and relay auto-tuning
- Anti-windup strategies: clamping, back-calculation, and conditional integration
- Cascade, feedforward, and ratio control architectures built on PID fundamentals
- Process identification: first-order-plus-dead-time (FOPDT) modeling
- PID function block implementation differences across major PLC platforms