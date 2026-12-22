## Digital PID Implementation


### Overview

A **PID controller** computes a control signal from the error $e(t)=r(t)-y(t)$ as the sum of a proportional, an integral, and a derivative term. The continuous-time **parallel (ideal) form** is

$$u(t)=K_p\,e(t)+K_i\int_0^t e(\tau)\,d\tau+K_d\,\frac{de(t)}{dt}$$

Almost every industrial PID today runs on a digital processor (PLC, microcontroller, DSP, FPGA, or edge node) that executes a control task once per sampling period $T_s$. A direct, naive translation of the textbook equation into code works for demonstrations but fails in real Cyber-Physical Systems (CPS) because of effects that the continuous formula hides:

- **Integrator windup** when the actuator saturates.
- **Derivative kick** when the setpoint steps, and **noise amplification** by the derivative term.
- **Bumps at mode changes** (manual to automatic) and at parameter changes.
- **Sampling and computation delay**, which erode phase margin.
- **Numerical issues** (coefficient quantization, fixed-point overflow, very small or very large $T_s$).
- **Timing jitter** from non-deterministic task scheduling.

In Industry 4.0, digital PID loops are the lowest layer of the automation stack: temperature, flow, pressure, speed, position, and current loops are mostly PID, and higher layers (MPC, optimizers, digital twins) typically act by adjusting PID setpoints and parameters. This reference covers discretization of each term, practical structures, windup protection, derivative filtering, bumpless transfer, tuning in the discrete domain, fixed-point and real-time concerns, and testing.

### Prerequisite Refresher: Sampled-Data Loop

In a sampled-data loop, an ADC samples the measurement $y$ at instants $kT_s$, the controller computes $u[k]$, and a DAC (or PWM stage) holds $u[k]$ constant until the next update, which is a **zero-order hold (ZOH)**. The ZOH adds an effective delay of about $T_s/2$ to the loop, and computing the output within the same period adds a further computational delay, often a full sample if the output is applied at the next tick. The discrete transfer function of a controller is a ratio of polynomials in $z$, where $z^{-1}$ is a unit delay. The controller is stable by itself only if its poles are inside the unit circle, but what matters is closed-loop stability: all closed-loop poles must satisfy $\lvert z\rvert<1$.

### PID Forms and Parameterizations

Different vendors and textbooks use different parameterizations. The same controller can be written in several equivalent ways, and mixing them up is a frequent source of tuning errors.

| Form | Equation (continuous) | Parameters |
| --- | --- | --- |
| **Parallel (ideal)** | $K_p+\dfrac{K_i}{s}+K_ds$ | $K_p,K_i,K_d$ |
| **Standard (ISA, ideal)** | $K_c\left(1+\dfrac{1}{T_is}+T_ds\right)$ | $K_c,T_i,T_d$ |
| **Series (interacting)** | $K_c\left(1+\dfrac{1}{T_is}\right)\left(1+T_ds\right)$ | $K_c,T_i,T_d$ |

Conversion between parallel and standard form: $K_p=K_c$, $K_i=K_c/T_i$, $K_d=K_cT_d$. Some products express integral action as a **rate** (repeats per minute) rather than a **time** (minutes per repeat), and proportional action as a **proportional band** ($\mathrm{PB}=100/K_c$ percent). Always confirm which form a tuning rule or a controller block expects.

**Key Points**

- The derivative term amplifies high-frequency noise, so a practical PID always includes a filter on the derivative: $K_ds\to\dfrac{K_ds}{1+sT_f}$ or $\dfrac{K_ds}{1+sT_d/N}$ with a filter ratio $N$ typically in the range 5 to 20 (a rule of thumb, which depends on the noise level and plant).
- The **two-degree-of-freedom (2-DOF)** structure applies setpoint weights $b$ and $c$ to the proportional and derivative terms so that setpoint response and disturbance rejection can be tuned semi-independently.

### Discretization of Each Term

Let $e[k]=r[k]-y[k]$. The three terms are discretized separately, and the choice of method per term matters.

#### Proportional Term

$$P[k]=K_p\,e[k]$$

There is nothing to discretize. In the 2-DOF form, $P[k]=K_p\left(b\,r[k]-y[k]\right)$ with $0\le b\le1$, which reduces proportional kick on setpoint steps.

#### Integral Term

The integral can be approximated by several numerical integration rules:

| Rule | Update | Characteristics |
| --- | --- | --- |
| **Forward Euler** | $I[k]=I[k-1]+K_iT_s\,e[k-1]$ | Introduces an extra sample delay in the integral path, can lose stability for large $T_s$ |
| **Backward Euler** | $I[k]=I[k-1]+K_iT_s\,e[k]$ | Always maps stable poles to stable poles, simple, common default |
| **Trapezoidal (Tustin)** | $I[k]=I[k-1]+K_i\dfrac{T_s}{2}\left(e[k]+e[k-1]\right)$ | Second-order accurate, preserves stability, no extra delay |

Every one of these has an integrator pole at $z=1$, so the integrator provides infinite DC gain regardless of rule, but the rules differ in phase at higher frequencies and in how they behave under saturation. The trapezoidal rule matches the continuous response best at low frequencies relative to the sampling frequency, while forward Euler adds phase lag.

#### Derivative Term

An ideal difference derivative is

$$D[k]=K_d\,\frac{e[k]-e[k-1]}{T_s}$$

which is the backward-difference approximation of $s$ and has gain growing linearly up to the Nyquist frequency. It is highly sensitive to noise and quantization of the measurement. In practice a **filtered derivative** is used. Taking the continuous form

$$D(s)=\frac{K_ds}{1+sT_f}\,E(s),\qquad T_f=\frac{T_d}{N}$$

and discretizing with backward Euler ($s\to(1-z^{-1})/T_s$) gives

$$D[k]=\frac{T_f}{T_f+T_s}\,D[k-1]+\frac{K_d}{T_f+T_s}\left(e[k]-e[k-1]\right)$$

Discretizing the same filter with the exact (ZOH or matched) pole mapping uses $\alpha=e^{-T_s/T_f}$:

$$D[k]=\alpha\,D[k-1]+\frac{K_d}{T_f}\left(1-\alpha\right)\left(e[k]-e[k-1]\right)\cdot\frac{T_f}{T_s}\cdot\frac{T_s}{T_f}$$

which simplifies in implementation to $D[k]=\alpha D[k-1]+\dfrac{K_d(1-\alpha)}{T_s}\,\bigl(\ldots\bigr)$ only under particular conventions, so it is safest to use the backward-Euler form above or a Tustin form, and to validate the resulting frequency response numerically. A Tustin version is

$$D[k]=\frac{2T_f-T_s}{2T_f+T_s}\,D[k-1]+\frac{2K_d}{2T_f+T_s}\left(e[k]-e[k-1]\right)$$

**Key Points**

- With backward Euler, the filter pole is at $z=T_f/(T_f+T_s)$, which is always in $(0,1)$. With Tustin, the pole is $(2T_f-T_s)/(2T_f+T_s)$, which becomes **negative** when $T_f<T_s/2$, leading to ringing at the Nyquist rate. Keep $T_f$ at least a few times $T_s$ (for example $T_f\ge2T_s$ to $5T_s$) so the derivative filter is well behaved.
- The high-frequency gain of the filtered derivative is limited to about $K_d/T_f=K_dN/T_d$, which sets the noise amplification.

### The Position (Absolute) Algorithm

Assembling the terms gives the **position form**, where the controller outputs the full control value each cycle:

$$u[k]=P[k]+I[k]+D[k]$$

with the integrator state $I[k]$ carried between calls. A convenient and robust implementation uses **derivative on measurement** (the derivative acts on $-y$ rather than on $e$), which avoids a spike when the setpoint steps:

$$D[k]=\frac{T_f}{T_f+T_s}\,D[k-1]-\frac{K_d}{T_f+T_s}\left(y[k]-y[k-1]\right)$$

When the setpoint is constant, $e$ and $-y$ differ by a constant, so the two derivative forms are identical and only the response to setpoint changes differs.

```mermaid
flowchart LR
    R["Setpoint r[k]"] --> E["Error e[k] = r - y"]
    Y["Measurement y[k]"] --> E
    E --> P["P term: Kp * e"]
    E --> I["I term: integrator with anti-windup"]
    Y --> D["D term: filtered derivative of measurement"]
    P --> S["Sum"]
    I --> S
    D --> S
    S --> SAT["Saturation / rate limit"]
    SAT --> U["Output u[k] to actuator (ZOH)"]
    SAT -. "back-calculation or clamping signal" .-> I
```

### The Velocity (Incremental) Algorithm

The **velocity form** computes the change in control action:

$$\Delta u[k]=u[k]-u[k-1]$$

For a parallel PID with backward-Euler integral and unfiltered backward-difference derivative:

$$\Delta u[k]=K_p\left(e[k]-e[k-1]\right)+K_iT_s\,e[k]+\frac{K_d}{T_s}\left(e[k]-2e[k-1]+e[k-2]\right)$$

and the output is $u[k]=u[k-1]+\Delta u[k]$.

**Advantages:**

- **No explicit integrator state** (the sum is held by the output itself or by an external actuator such as a stepper motor or a motorized valve driven by increase/decrease pulses).
- **Windup is naturally limited** if the accumulated output is clamped, because the clamp acts on the same variable that holds the integral.
- **Bumpless transfer** from manual is simpler: initialize $u[k-1]$ to the current manual output.

**Disadvantages:**

- It must contain integral action (a P-only or PD-only controller in velocity form is awkward, because the output would hold its value after an error disappears).
- Setpoint weighting and derivative-on-measurement need care to maintain the intended behavior.
- Roundoff and truncation errors accumulate directly in the output.

### Anti-Windup

**Windup** occurs when the actuator saturates (valve fully open, voltage at the rail) while the error persists. The integrator keeps accumulating, so when the error finally reverses, the controller output remains saturated for a long time (large overshoot and slow recovery).

#### Method 1: Conditional Integration (Clamping)

Freeze the integrator whenever the output is saturated **and** the error would drive it further into saturation:



```
u_unsat = P + I + D
u = clamp(u_unsat, u_min, u_max)
if (u == u_unsat) or (sign(e) != sign(u_unsat - u)):
    I += Ki * Ts * e
```

It is simple, needs no extra tuning parameter, and works well in most cases. A weakness is that it does not account for the actual difference between commanded and applied output when other limits (rate limits, downstream saturation) are present.

#### Method 2: Back-Calculation (Tracking)

Feed the saturation difference back into the integrator so it unwinds at a rate set by a **tracking time constant** $T_t$:

$$I[k]=I[k-1]+K_iT_s\,e[k]+\frac{T_s}{T_t}\left(u[k]-u_{\text{unsat}}[k]\right)$$

where $u$ is the actual (saturated or measured) actuator command. A common starting choice is $T_t=\sqrt{T_iT_d}$ for a PID and $T_t\approx T_i$ or $T_t\approx T_i/2$ for a PI controller. Treat these as rules of thumb and tune against simulation or tests. Smaller $T_t$ unwinds faster but can interact with noise.

#### Method 3: Integrator Clamping on the Integral Term

Limit the integral state to a range, $I\in[I_{\min},I_{\max}]$, chosen so that $I$ alone cannot drive the output beyond what the actuator can deliver. It is the cheapest option, but it has the drawback that a fixed bound is a poor fit when the proportional and derivative terms vary widely.

#### Method 4: Integral State Reset or Conditional Reset

Reset or reduce the integrator when the error crosses zero or when the controller enters saturation. This is a blunt tool and may cause bumps, so it is mainly used in legacy systems.

**Key Points**

- Windup protection must use the **actual applied output** (after saturation, rate limiting, and any downstream override), not only the internal $u_{\min}/u_{\max}$ limits, whenever that information is available. If the actuator is slower than the controller, add an actuator feedback signal.
- With the velocity form, clamp the accumulated output, and the integrator cannot wind up beyond the limits.

### Derivative Handling

- **Derivative on measurement:** eliminates the setpoint kick and is the default in most commercial controllers.
- **Filtering:** choose $T_f$ so that the derivative gain is limited at high frequency. If measurement noise has standard deviation $\sigma_n$, the derivative term's noise contribution scales with $K_d\sigma_n/T_f$ at high frequency, so a noisy sensor calls for a larger $T_f$ (smaller $N$).
- **Quantization:** if the sensor has coarse resolution (for example a low-resolution encoder at slow speeds), the differenced signal becomes a staircase and the derivative produces large spikes. Increase $T_f$, use a longer difference window, or switch to an observer-based velocity estimate.
- **When derivative action is not wanted:** many loops (flow, pressure with noisy sensors, slow thermal processes) are better served by a PI controller. Setting $K_d=0$ removes the derivative path entirely.

### Setpoint Weighting and Reference Handling

The 2-DOF law with weights $b$ (proportional) and $c$ (derivative) is

$$u=K_p\left(b\,r-y\right)+K_i\int\left(r-y\right)dt+K_d\frac{d}{dt}\left(c\,r-y\right)$$

with $c=0$ equivalent to derivative on measurement. A smaller $b$ reduces overshoot to setpoint steps without changing disturbance rejection, which depends on $K_p$, $K_i$, and $K_d$ and not on $b$ or $c$. Additional **reference shaping** (a setpoint rate limiter or a first-order setpoint filter) can further smooth the demand and protect the actuator.

### Bumpless Transfer and Parameter Changes

**Manual/automatic transfer.** When switching from manual to auto, initialize the controller state so that the first automatic output equals the last manual output:

- Position form: set $I=u_{\text{manual}}-P-D$ at the instant of switching.
- Velocity form: set $u[k-1]=u_{\text{manual}}$.

**Setpoint tracking in manual.** Optionally, make the setpoint follow the measurement while in manual so that switching to auto does not cause a jump in error.

**Gain changes.** Changing $K_p$ or $K_i$ online can produce a jump in the output. In the form where the integrator state stores the **integral of error scaled by $K_i$** (that is, $I[k]=I[k-1]+K_iT_se[k]$), a change in $K_i$ affects only future accumulation and does not cause a jump. In the form where the state stores $\sum e$ and is multiplied by $K_i$ each cycle, a change in $K_i$ jumps the output immediately. The first form is therefore preferred for gain scheduling.

**Tracking for cascade and override control.** In cascade loops, the inner loop's setpoint comes from the outer controller, and when the inner loop is in manual or saturated, the outer controller should be told to stop integrating (external reset or tracking input). Override (selector) schemes need the same signal to prevent the non-selected controller from winding up.

### Complete Reference Implementation

The following Python implementation uses derivative on measurement, a backward-Euler filtered derivative, back-calculation anti-windup with an optional measured actuator signal, setpoint weighting, output rate limiting, and bumpless transfer. Python is used for clarity, and the same structure ports directly to C, C++, or IEC 61131-3 Structured Text.

```python
import numpy as np

class DigitalPID:
    def __init__(self, Kp, Ki, Kd, Ts, N=10.0, b=1.0,
                 u_min=-np.inf, u_max=np.inf, rate_limit=None, Tt=None):
        self.Kp, self.Ki, self.Kd = Kp, Ki, Kd
        self.Ts = Ts
        # Derivative filter time constant Tf = Td / N, with Td = Kd / Kp
        Td = Kd / Kp if (Kp != 0 and Kd != 0) else 0.0
        self.Tf = max(Td / N, 2.0 * Ts) if Kd != 0 else 1.0
        self.b = b
        self.u_min, self.u_max = u_min, u_max
        self.rate_limit = rate_limit            # max |du| per second, or None
        # Tracking time constant for back-calculation
        if Tt is None:
            Ti = Kp / Ki if Ki != 0 else np.inf
            Tt = np.sqrt(Ti * Td) if (np.isfinite(Ti) and Td > 0) else Ti
        self.Tt = Tt
        self.reset()

    def reset(self, u_init=0.0, y_init=0.0):
        self.I = 0.0
        self.D = 0.0
        self.y_prev = y_init
        self.u_prev = u_init

    def bumpless_init(self, u_manual, r, y):
        """Call when switching from manual to auto."""
        P = self.Kp * (self.b * r - y)
        self.D = 0.0
        self.I = u_manual - P
        self.y_prev = y
        self.u_prev = u_manual

    def update(self, r, y, u_applied=None):
        Ts = self.Ts

        # Proportional (with setpoint weighting)
        P = self.Kp * (self.b * r - y)

        # Filtered derivative on measurement (backward Euler)
        if self.Kd != 0:
            a = self.Tf / (self.Tf + Ts)
            self.D = a * self.D - (self.Kd / (self.Tf + Ts)) * (y - self.y_prev)
        else:
            self.D = 0.0

        # Unsaturated output using the current integrator state
        u_unsat = P + self.I + self.D

        # Saturation and optional rate limit
        u = np.clip(u_unsat, self.u_min, self.u_max)
        if self.rate_limit is not None:
            du_max = self.rate_limit * Ts
            u = np.clip(u, self.u_prev - du_max, self.u_prev + du_max)

        # Actual actuator value (measured, if available) for back-calculation
        u_act = u if u_applied is None else u_applied

        # Integral update with back-calculation anti-windup
        e = r - y
        windup_term = (Ts / self.Tt) * (u_act - u_unsat) if np.isfinite(self.Tt) else 0.0
        self.I += self.Ki * Ts * e + windup_term

        self.y_prev = y
        self.u_prev = u
        return u
```

**Example**

Simulate the controller on a first-order-plus-dead-time-like plant (first-order lag with a one-sample input delay) with actuator saturation, comparing a controller with and without anti-windup.

```python
import numpy as np

def simulate(anti_windup=True, Ts=0.05, T_end=40.0):
    # Plant: dy/dt = (-y + K*u_delayed)/tau, discretized exactly (ZOH)
    K, tau = 2.0, 5.0
    a = np.exp(-Ts / tau)
    b_plant = K * (1 - a)

    pid = DigitalPID(Kp=1.2, Ki=0.4, Kd=0.0, Ts=Ts,
                     u_min=-1.0, u_max=1.0,
                     Tt=(2.5 if anti_windup else np.inf))
    n = int(T_end / Ts)
    y = np.zeros(n)
    u_hist = np.zeros(n)
    u_delayed = 0.0
    for k in range(1, n):
        r = 1.5 if k * Ts < 20.0 else 0.2      # large step, then smaller step
        u = pid.update(r, y[k - 1])
        y[k] = a * y[k - 1] + b_plant * u_delayed
        u_delayed = u                           # one-sample computation delay
        u_hist[k] = u
    return y, u_hist

y_aw, _ = simulate(True)
y_no, _ = simulate(False)
print("peak without anti-windup:", y_no.max())
print("peak with anti-windup   :", y_aw.max())
```

**Output**

Exact values depend on the tuning, but the qualitative result is consistent. The saturated actuator limits the steady-state gain ($K\cdot u_{\max}=2.0$ exceeds the first setpoint of $1.5$, so it can be reached), and the unprotected integrator accumulates a large value during the initial rise, which produces a larger overshoot and a longer recovery after the setpoint drops. With back-calculation, the integrator is held close to the value that matches the saturated output, so the overshoot is smaller and the recovery is faster. Specific numbers vary with the plant and controller parameters.

### Structured Text (IEC 61131-3) Skeleton

PLC implementations typically use a function block with retained state:



```
FUNCTION_BLOCK FB_PID
VAR_INPUT
    SP, PV         : REAL;   (* setpoint, process value *)
    Kp, Ki, Kd     : REAL;   (* parallel-form gains *)
    Ts             : REAL;   (* sample time, s; match the cyclic task period *)
    Tf             : REAL;   (* derivative filter time constant, s *)
    OutMin, OutMax : REAL;
    Tt             : REAL;   (* anti-windup tracking time constant, s *)
    Auto           : BOOL;
    ManOut         : REAL;
END_VAR
VAR_OUTPUT
    OUT : REAL;
END_VAR
VAR
    I, D, PVprev, OutUnsat : REAL;
    AutoPrev : BOOL;
END_VAR

IF Auto AND NOT AutoPrev THEN              (* bumpless manual -> auto *)
    I := ManOut - Kp * (SP - PV);
    D := 0.0;
    PVprev := PV;
END_IF;

IF Auto THEN
    D := (Tf / (Tf + Ts)) * D - (Kd / (Tf + Ts)) * (PV - PVprev);
    OutUnsat := Kp * (SP - PV) + I + D;
    OUT := LIMIT(OutMin, OutUnsat, OutMax);
    I := I + Ki * Ts * (SP - PV) + (Ts / Tt) * (OUT - OutUnsat);
ELSE
    OUT := ManOut;
END_IF;

PVprev := PV;
AutoPrev := Auto;
```

On a PLC, `Ts` should be the actual cycle time of the cyclic task (or a measured value), and the function block must be called from a task with a fixed period. The skeleton is illustrative, and vendor libraries (for example PLCopen motion and standard PID blocks) add commissioning features, scaling, alarms, and auto-tuning.

### Tuning for Digital Implementation

**Continuous tuning, then discretize.** A common workflow is to tune using continuous-time rules (Ziegler-Nichols, Cohen-Coon, IMC/SIMC, lambda tuning) on a first-order-plus-dead-time model, then implement in discrete time. The rules assume a fast sampling rate. When the sample time is not small compared with the plant dynamics, the sample-and-hold delay should be added to the model's dead time:

$$L_{\text{eff}}\approx L+\frac{T_s}{2}\ (\text{ZOH})\quad\left(+\,T_s\ \text{if the output is applied one sample later}\right)$$

and the tuning recomputed with $L_{\text{eff}}$.

**Typical rule-of-thumb sampling.** A sample time of roughly $T_s\approx0.1\,T_{\text{rise}}$ or less, or about $T_s\le\dfrac{T_i}{10}$, and at most $L/4$ to $L/2$ for dead time dominated plants, are common starting points. These are guidelines only, and the right value depends on the loop's bandwidth, noise, and processor budget.

**SIMC example (PI).** For a FOPDT plant $G(s)=\dfrac{Ke^{-Ls}}{\tau s+1}$ with desired closed-loop time constant $\tau_c$:

$$K_c=\frac{\tau}{K\,(\tau_c+L)},\qquad T_i=\min\left(\tau,\ 4(\tau_c+L)\right)$$

Choosing $\tau_c=L$ gives a good balance of speed and robustness, and larger $\tau_c$ gives more robustness. In discrete time use $L_{\text{eff}}$ in place of $L$.

**Example**

For $K=2$, $\tau=5\ \text{s}$, $L=0.5\ \text{s}$, $T_s=0.1\ \text{s}$ (output applied in the next sample): $L_{\text{eff}}=0.5+0.05+0.1=0.65\ \text{s}$. With $\tau_c=L_{\text{eff}}=0.65$:

- $K_c=\dfrac{5}{2\,(0.65+0.65)}=1.923$
- $T_i=\min(5,\ 4\cdot1.3)=5\ \text{s}$
- $K_i=K_c/T_i=0.385$

These values would then be validated by simulation, including saturation and noise.

**Auto-tuning.** Relay feedback (Åström-Hägglund) identifies the ultimate gain and period from a controlled limit cycle, from which standard rules produce $K_c$, $T_i$, $T_d$. The relay amplitude and hysteresis must be chosen to suit the sensor noise and actuator limits.

**Validation checklist.** After tuning, check (a) setpoint step response, (b) disturbance step at the plant input, (c) behavior with the actuator saturated, (d) noise sensitivity (control-signal variance), and (e) robustness margins (gain margin, phase margin, peak sensitivity $M_s$, commonly targeted at 1.4 to 2.0).

### Stability and Frequency-Domain Analysis

The discrete PID transfer function for a backward-Euler integral and filtered backward-Euler derivative is

$$C(z)=K_p+\frac{K_iT_s}{1-z^{-1}}+\frac{K_d}{T_f+T_s}\cdot\frac{1-z^{-1}}{1-\dfrac{T_f}{T_f+T_s}z^{-1}}$$

so the controller has poles at $z=1$ (integrator) and at $z=T_f/(T_f+T_s)$ (derivative filter). Closed-loop stability is checked with the plant's ZOH-equivalent $G(z)$ and the characteristic equation $1+C(z)G(z)=0$, using root locus, the Jury test, or numerical root finding. The delay from sampling and computation reduces phase margin by approximately $\omega_c\left(\tfrac{T_s}{2}+T_{\text{comp}}\right)$ at the gain crossover $\omega_c$.

```python
import numpy as np
from scipy import signal

Ts = 0.1
Kp, Ki, Kd, Tf = 1.9, 0.38, 0.0, 0.5

# Plant: K e^{-s L}/(tau s + 1), ZOH-discretized with a 6-sample delay (0.6 s)
K, tau, d = 2.0, 5.0, 6
a = np.exp(-Ts / tau); b = K * (1 - a)
num_p = np.concatenate([[b], np.zeros(d)])                  # b z^-d (as polynomial in z)
den_p = np.convolve([1.0, -a], np.r_[1.0, np.zeros(d)])      # (z-a) z^d ... aligned form

# PI controller: Kp + Ki*Ts*z/(z-1)  (backward Euler)
num_c = np.array([Kp + Ki * Ts, -Kp])
den_c = np.array([1.0, -1.0])

# Closed-loop characteristic polynomial: den_c*den_p + num_c*num_p
n_open = np.polyadd(np.polymul(den_c, den_p), np.polymul(num_c, num_p))
poles = np.roots(n_open)
print("max |pole| =", np.abs(poles).max(), " stable:", np.all(np.abs(poles) < 1))
```

**Output**

The code prints the largest closed-loop pole magnitude and a stability flag. The mapping of the delayed plant into a polynomial in $z$ is written for illustration (the numerator is $b$ and the denominator is $z^d(z-a)$), and the result should be checked against a simulation of the actual loop. For these parameters a value below 1 is expected, but the exact number depends on the construction.

### Numerical and Real-Time Considerations

#### Timing and Jitter

- Run the PID in a **fixed-period task** (hardware timer interrupt or cyclic PLC task). Sampling jitter acts like noise on $T_s$ and on the derivative term.
- If $T_s$ varies, use the **measured** period in the integral and derivative updates rather than a nominal constant, and guard against very small or very large values.
- Place the ADC read at the start of the cycle and the DAC write at a fixed point (preferably the end or the next interrupt) so that the computational delay is constant and known.

#### Scaling and Units

- Work in **engineering units** or in consistently scaled normalized units, and document them. A mismatch between the sensor range and the actuator range multiplies all gains.
- For loops with large dynamic range, normalize error and output to $[-1,1]$ or $[0,1]$.

#### Floating-Point vs Fixed-Point

- **Single-precision float:** adequate for most loops, but the integrator can **stall** when $K_iT_se$ becomes smaller than the floating-point resolution of a large accumulated $I$ (the addition has no effect). Use a wider accumulator (double) for slow loops with large accumulated integrals, or scale the integrator.
- **Fixed-point (Q-format):** choose word lengths and scaling so that the products and the accumulator cannot overflow. Use saturating arithmetic for the accumulator, a wider accumulator than the coefficients (for example a 32-bit accumulator with 16-bit coefficients), and avoid truncation bias. Fixed-point PI implementations may need **integral dither or rounding** to avoid deadband limit cycles.
- Prefer coefficients that are computed once at configuration time (not every cycle), and recompute only when parameters change.

#### Quantization and Limit Cycles

An ADC with coarse resolution and a DAC or actuator with deadband, combined with integral action, can create **limit cycles** (small persistent oscillations around the setpoint). Mitigations include a small error deadband (with care), reduced integral gain near the setpoint, higher-resolution measurements, and oversampling and filtering.

#### Oversampling and Anti-Aliasing

Sample the sensor faster than the control rate and decimate with a digital filter, or use an analog anti-aliasing filter whose cutoff is well below the Nyquist frequency of the control loop. Aliased noise folded into the control band cannot be removed afterward.

#### Task Safety

Include sanity checks: NaN and range checks on inputs, a watchdog that drives outputs to a safe state if the control task misses its deadline, and sensor-fault handling (hold last value, switch to manual or a backup sensor, alarm).

### Practical Extensions

| Extension | Purpose |
| --- | --- |
| **Feedforward** | Add a term from a measured disturbance or the setpoint derivative to improve responsiveness without affecting stability |
| **Gain scheduling** | Switch or interpolate $K_p,K_i,K_d$ with operating point (flow, load, speed), using a state form that avoids output jumps |
| **Cascade control** | Fast inner loop (for example current or flow) inside a slower outer loop (for example speed or temperature), with tracking of the inner setpoint limits |
| **Override/selector control** | Several PIDs compete for one actuator via min/max selectors, with external-reset anti-windup |
| **Deadband and gap control** | Reduce actuator wear for small errors, at the cost of a small steady-state error |
| **Smith predictor / dead-time compensation** | Handle processes with a long dead time compared with the time constant |
| **Event-triggered or sporadic PID** | Reduce network or CPU load by updating only on significant error change, with a stability analysis for the trigger rule |
| **Adaptive and self-tuning PID** | Retune online from identified models (for example RLS-based), with safeguards on parameter bounds and excitation |
| **Fractional-order and nonlinear PID** | Special cases where standard PID cannot meet requirements, at higher design complexity |

### Testing and Commissioning

**Software-in-the-loop (SIL) and hardware-in-the-loop (HIL).** Test the controller against a simulated plant, including the sample/hold delay, sensor noise, quantization, saturation, and rate limits, before touching real equipment.

**Unit tests worth writing:**

- Zero error with zero state gives zero output (no drift).
- Output clamps at the limits, and the integrator does not wind up beyond what the back-calculation allows.
- A step in setpoint with derivative on measurement produces no derivative spike.
- Switching from manual to auto yields no output jump (within a tolerance).
- A change of tuning parameters does not produce an output jump (in the integrator-state-scaled form).
- Behavior is correct for the minimum and maximum $T_s$ the system will experience.
- Closed-loop response matches a reference simulation within tolerance.

**Commissioning steps:**

1. Verify sensor scaling, actuator direction (sign), and limits in manual mode.
2. Start with $K_d=0$ and small $K_i$, close the loop with conservative gains.
3. Raise $K_p$ until a fast response with acceptable overshoot is reached, then add integral action to remove steady-state error.
4. Add derivative only if the process and noise allow it.
5. Test disturbance rejection, setpoint steps at several operating points, and actuator saturation scenarios.
6. Log control signals, errors, and cycle-time statistics.

### Diagram: Where Digital Effects Enter the Loop

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" role="img">
<rect x="0" y="0" width="700" height="250" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Digital PID Loop Signal Path (svg_diagram)</text>
<rect x="20" y="85" width="80" height="50" rx="6" fill="#f4f4f4" stroke="#333333" stroke-width="1.5" />
<text x="60" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Setpoint</text>
<text x="60" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">r[k]</text>
<line x1="100" y1="110" x2="150" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#pidArrow)" />
<rect x="152" y="70" width="170" height="80" rx="8" fill="#e8f1fb" stroke="#333333" stroke-width="2" />
<text x="237" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PID algorithm</text>
<text x="237" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">P + I (anti-windup)</text>
<text x="237" y="129" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">+ filtered D on y</text>
<text x="237" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">runs every Ts</text>
<line x1="322" y1="110" x2="360" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#pidArrow)" />
<rect x="362" y="85" width="70" height="50" rx="6" fill="#fdf1e3" stroke="#333333" stroke-width="1.5" />
<text x="397" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DAC / ZOH</text>
<text x="397" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">~Ts/2 delay</text>
<line x1="432" y1="110" x2="470" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#pidArrow)" />
<rect x="472" y="70" width="100" height="80" rx="8" fill="#eaf7ea" stroke="#333333" stroke-width="2" />
<text x="522" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Plant</text>
<text x="522" y="123" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">+ actuator limits</text>
<line x1="572" y1="110" x2="620" y2="110" stroke="#333333" stroke-width="2" />
<text x="660" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">y(t)</text>
<path d="M600,110 L600,200 L460,200" fill="none" stroke="#333333" stroke-width="2" />
<rect x="330" y="178" width="130" height="44" rx="6" fill="#fdf1e3" stroke="#333333" stroke-width="1.5" />
<text x="395" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Anti-alias + ADC</text>
<text x="395" y="213" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">sample y[k]</text>
<path d="M330,200 L237,200 L237,152" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#pidArrow)" />
</svg>

### Applications in CPS and Industry 4.0

| Domain | Loop | Implementation notes |
| --- | --- | --- |
| Process industry | Temperature, flow, level, pressure | PI with anti-windup, bumpless transfer, cascade and override schemes, slow $T_s$ (hundreds of ms to seconds) |
| Motor drives and servos | Current, speed, position loops | Fast $T_s$ (tens of microseconds to ms), fixed-point on DSPs or MCUs, cascade structure with inner current limit |
| Power electronics | Voltage and current regulation in converters | Computation and PWM update delay must be modeled, feedforward of the input voltage, often PI with decoupling |
| Robotics and CNC | Joint position and velocity control | Derivative on measurement with careful filtering, feedforward from the reference trajectory |
| UAV and multirotor | Attitude and rate control | High-rate inner loops, derivative filtering for gyro noise, anti-windup with motor saturation |
| HVAC and smart buildings | Zone temperature, valve or damper control | Slow dynamics, deadband, gain scheduling with weather and load, network-based setpoints |
| Digital twins | Simulating and tuning the loop before deployment | Faithful reproduction of the sample/hold, quantization, and saturation behavior |
| Edge and cloud supervision | Remote retuning, performance monitoring | Control-performance indices (for example IAE, oscillation detection) monitored while the local loop stays autonomous |

### Common Pitfalls

- **Differentiating the error with no filter**, so the control signal is dominated by sensor noise and spikes at every setpoint step.
- **Ignoring saturation**, so the integrator winds up, causing large overshoot and long recovery.
- **Using the nominal $T_s$ when the real period varies**, which scales the integral and derivative actions incorrectly.
- **Implementing the integral as $K_i\sum e$** and then changing $K_i$ online, which makes the output jump. Accumulate $K_iT_se$ in the state instead.
- **Forgetting the sign and unit conventions** between parallel and standard forms, or between time-based and rate-based integral settings, when transferring tuning values.
- **Choosing $T_f<T_s/2$ with a Tustin derivative filter**, giving a negative filter pole and Nyquist-rate ringing.
- **Neglecting the computational and ZOH delay** when tuning aggressively, which lowers the true phase margin.
- **Float stalling of the integrator** on slow loops with large accumulated values and small increments.
- **No bumpless initialization** at startup, mode changes, and after faults.
- **Letting a non-selected or non-active controller wind up** in cascade and override structures because it does not receive a tracking signal.
- **Testing only with ideal simulations**, missing noise, quantization, deadband, rate limits, and jitter that appear on the real system.

**Conclusion**

A digital PID is more than the textbook formula sampled at a fixed interval. Each term needs a deliberate discretization: backward-Euler or trapezoidal integration, a filtered derivative acting on the measurement, and optional setpoint weighting. Windup protection (back-calculation or clamping, based on the actual applied output), bumpless transfer, and parameter-change handling keep the controller well behaved around saturation, mode switching, and tuning. The sampling and computation delay must be included when tuning, and fixed-period execution, correct scaling, and appropriate numeric formats keep the loop deterministic and robust on PLCs and embedded targets. With these implementation details handled, and with simulation, hardware-in-the-loop testing, and structured commissioning, the PID remains the dependable core of Industry 4.0 control stacks, on top of which feedforward, cascade, scheduling, and supervisory optimization are layered.

**Related Topics**

- Discretization methods: ZOH, Tustin, and matched pole-zero
- Z-domain analysis and discrete stability
- Anti-windup theory: conditioning technique and generalized frameworks
- Two-degree-of-freedom controllers and reference shaping
- PID tuning rules: Ziegler-Nichols, SIMC, lambda, and relay auto-tuning
- Cascade, ratio, and override control
- Gain scheduling and adaptive PID
- Smith predictor and dead-time compensation
- Fixed-point arithmetic, quantization, and limit cycles
- Real-time scheduling, jitter, and watchdogs on PLCs and RTOS targets
- Control performance monitoring (IAE, oscillation and stiction detection)
- Event-triggered and networked PID