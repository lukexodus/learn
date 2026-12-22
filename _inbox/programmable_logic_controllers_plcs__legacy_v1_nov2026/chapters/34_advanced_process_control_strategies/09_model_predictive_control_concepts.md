## Model Predictive Control Concepts


### Overview

**Model Predictive Control (MPC)** is an advanced control strategy that uses an explicit dynamic model of the process to predict future behavior. At every execution cycle it solves a constrained optimization problem to choose the best sequence of future control moves. Only the first move is applied. At the next cycle the process is re-measured and the whole optimization is repeated. This is called the **receding horizon** principle.

A refresher on the baseline: a **PID controller** computes one output from the error of one measured variable, using only present and past information, and has no built-in knowledge of constraints or of interactions between loops. In a PLC-based system, PID loops form the **regulatory layer**. MPC typically sits above that layer as a **supervisory multivariable controller**, or occasionally replaces PID loops directly in small applications.

MPC is valuable in PLC-controlled processes because it can:

- Handle **multiple interacting inputs and outputs** simultaneously.
- Respect **hard physical limits** (valve positions, motor speed, rate-of-change limits, quality limits) inside the controller rather than patching them afterwards.
- Compensate for **dead time** and **measured disturbances** through prediction and feedforward.
- Drive the process toward **economically optimal operating points** while keeping all constraints satisfied.

**Key Points**

- MPC = model + prediction horizon + optimizer + constraints + receding-horizon feedback.
- Only the first computed move is implemented, and the problem is re-solved each sample.
- Constraints are handled explicitly, which is the main advantage over PID with clamping.
- MPC does not replace safety systems or interlocks. It operates inside them.
- IEC 61131-3 does not define a standard MPC function block. Availability, execution environment, and performance are vendor- and platform-specific, and behavior may vary by firmware and hardware.
- Most industrial MPC runs on a companion industrial PC, edge device, or vendor APC package, exchanging data with the PLC through OPC UA or a similar interface. Small MPC problems can run inside the PLC CPU.

---

### The Receding Horizon Principle

At each sample instant $k$, the controller performs the following sequence:

1. **Measure or estimate** the current process state and outputs.
2. **Predict** the future outputs over a prediction horizon $P$ for a candidate sequence of future moves.
3. **Optimize** the move sequence over a control horizon $M$ to minimize a cost function subject to constraints.
4. **Apply** only the first move $u(k)$ to the process.
5. **Shift** the time window forward by one sample and repeat.

Re-solving each cycle provides feedback. Model errors and unmeasured disturbances show up as a mismatch between prediction and measurement, and the next optimization corrects for them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="100%" role="img" aria-label="Receding horizon principle">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Receding Horizon Principle (svg_diagram)</text>
<text x="180" y="52" text-anchor="middle" font-size="13" fill="currentColor">Past</text>
<text x="510" y="52" text-anchor="middle" font-size="13" fill="currentColor">Future</text>
<line x1="60" y1="60" x2="60" y2="220" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="220" x2="720" y2="220" stroke="currentColor" stroke-width="1.5" />
<text x="44" y="72" font-size="13" fill="currentColor">y</text>
<line x1="60" y1="95" x2="720" y2="95" stroke="#e08a00" stroke-width="2" />
<text x="70" y="88" font-size="12" fill="#e08a00">Setpoint r</text>
<polyline points="60,200 120,195 180,178 240,155 300,135" fill="none" stroke="#2f7fd1" stroke-width="2.5" />
<text x="80" y="182" font-size="12" fill="#2f7fd1">measured y</text>
<polyline points="300,135 360,115 420,103 480,97 540,95 600,95 660,95 720,95" fill="none" stroke="#2f7fd1" stroke-width="2.5" stroke-dasharray="7,5" />
<text x="560" y="122" font-size="12" fill="#2f7fd1">predicted y</text>
<line x1="300" y1="56" x2="300" y2="410" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="300" y1="240" x2="720" y2="240" stroke="currentColor" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="510" y="235" text-anchor="middle" font-size="12" fill="currentColor">Prediction horizon P</text>
<line x1="300" y1="262" x2="540" y2="262" stroke="currentColor" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="420" y="257" text-anchor="middle" font-size="12" fill="currentColor">Control horizon M</text>
<line x1="60" y1="280" x2="60" y2="410" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="410" x2="720" y2="410" stroke="currentColor" stroke-width="1.5" />
<text x="44" y="292" font-size="13" fill="currentColor">u</text>
<line x1="60" y1="305" x2="720" y2="305" stroke="#d13b3b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="70" y="299" font-size="12" fill="#d13b3b">u max (constraint)</text>
<polyline points="60,390 120,390 120,375 180,375 180,360 240,360 240,355 300,355" fill="none" stroke="#2f7fd1" stroke-width="2.5" />
<text x="68" y="404" font-size="12" fill="#2f7fd1">past u</text>
<polyline points="300,355 300,320 360,320 360,332 420,332 420,340 480,340 480,342 720,342" fill="none" stroke="#2f7fd1" stroke-width="2.5" stroke-dasharray="7,5" />
<text x="440" y="372" font-size="12" fill="#2f7fd1">planned moves (only the first is applied)</text>
<text x="300" y="428" text-anchor="middle" font-size="12" fill="currentColor">k (now)</text>
<text x="540" y="428" text-anchor="middle" font-size="12" fill="currentColor">k+M</text>
<text x="720" y="428" text-anchor="middle" font-size="12" fill="currentColor">k+P</text>
</svg>

---

### Core Building Blocks

#### Variable Classification

| Symbol | Name | Description | PLC Example |
| --- | --- | --- | --- |
| MV | Manipulated Variable | Quantity the controller adjusts | Valve position, VFD speed, heater power |
| CV | Controlled Variable | Measured output to be controlled | Temperature, level, pressure, flow, pH |
| DV | Measured Disturbance Variable | Measured input that cannot be manipulated | Feed flow, ambient temperature |
| UD | Unmeasured Disturbance | Unmodeled effects, handled by estimation | Fouling, feed composition changes |

#### Components

| Component | Role | Notes |
| --- | --- | --- |
| Process model | Predicts CV response to MV and DV changes | Quality of the model largely determines MPC performance |
| Prediction horizon $P$ | How far ahead outputs are evaluated | Should cover dead time plus the dominant dynamics |
| Control horizon $M$ | Number of free future moves | Moves after $M$ are held constant; $M \le P$ |
| Cost function | Quantifies tracking error and move effort | Usually quadratic |
| Constraints | Limits on MV, MV rate, and CV | Hard or soft |
| Optimizer | Solves for the best move sequence | Quadratic programming (QP) for linear MPC |
| Estimator | Corrects model with measurements | Output bias update or Kalman filter |
| Reference trajectory | Smooth path from current value to setpoint | Tunes aggressiveness of setpoint response |

---

### Mathematical Formulation

#### Linear Discrete-Time Model

A common linear model is the discrete state-space form:

$$x(k+1) = A\,x(k) + B\,u(k) + B_d\,d(k)$$



$$y(k) = C\,x(k)$$

where $x$ is the state vector, $u$ the manipulated inputs, $d$ the measured disturbances, and $y$ the outputs.

#### Cost Function

A standard quadratic cost penalizes tracking error and control move size:

$$J = \sum_{i=1}^{P} \left\| y(k+i|k) - r(k+i) \right\|_{Q}^{2} + \sum_{i=0}^{M-1} \left\| \Delta u(k+i|k) \right\|_{R}^{2} + \rho\,\|\varepsilon\|^{2}$$

- $r$ is the reference trajectory.
- $\Delta u(k+i) = u(k+i) - u(k+i-1)$ is the control move.
- $Q$ is the output weight matrix and $R$ is the move-suppression weight matrix.
- $\varepsilon$ is a slack variable for soft constraints, weighted by a large $\rho$.

#### Constraints

$$u_{min} \le u(k+i) \le u_{max}, \qquad \Delta u_{min} \le \Delta u(k+i) \le \Delta u_{max}, \qquad y_{min} - \varepsilon \le y(k+i) \le y_{max} + \varepsilon$$

#### Prediction in Compact Form

Stacking the predictions over the horizon gives the sum of a **free response** (what would happen if no further moves were made) and a **forced response** (the effect of the new moves):

$$\mathbf{Y} = \mathbf{Y}_{free} + \mathbf{G}\,\Delta\mathbf{U}$$

The matrix $\mathbf{G}$ is the **dynamic matrix**. It is lower triangular with step-response coefficients on its diagonals. The cost then becomes a quadratic program in $\Delta\mathbf{U}$:

$$\min_{\Delta\mathbf{U}} \; \tfrac{1}{2}\,\Delta\mathbf{U}^{T} H\,\Delta\mathbf{U} + f^{T}\,\Delta\mathbf{U}
\quad \text{s.t.} \quad L\,\Delta\mathbf{U} \le b$$

with $H = \mathbf{G}^{T}\bar{Q}\,\mathbf{G} + \bar{R}$ and $f = -\mathbf{G}^{T}\bar{Q}\,(\mathbf{R}_{ref} - \mathbf{Y}_{free})$. Here $\bar{Q}$ and $\bar{R}$ are block-diagonal stackings of the weights.

#### Unconstrained Solution

When no constraint is active, the optimum has a closed form:

$$\Delta\mathbf{U}^{*} = \left(\mathbf{G}^{T}\bar{Q}\,\mathbf{G} + \bar{R}\right)^{-1}\mathbf{G}^{T}\bar{Q}\,\left(\mathbf{R}_{ref} - \mathbf{Y}_{free}\right)$$

The gain matrix $K = (\mathbf{G}^{T}\bar{Q}\,\mathbf{G} + \bar{R})^{-1}\mathbf{G}^{T}\bar{Q}$ depends only on the model and weights, so it can be **precomputed offline**. This is the basis of lightweight PLC implementations.

#### Reference Trajectory

A first-order reference trajectory with filter factor $\alpha \in [0,1)$ smooths the approach to the setpoint $s$:

$$r(k+i) = \alpha^{i}\,y(k) + (1-\alpha^{i})\,s$$

A larger $\alpha$ gives a slower, gentler setpoint response.

#### Worked Numeric Example

Consider a single-input single-output process with $P=2$, $M=1$, $Q=1$, $R=0.1$, and step-response coefficients $a_1 = 0.2$, $a_2 = 0.35$. The dynamic matrix is the column $\mathbf{G} = [0.2,\; 0.35]^{T}$.

$$\mathbf{G}^{T}\mathbf{G} + R = 0.04 + 0.1225 + 0.1 = 0.2625$$



$$K = \frac{[0.2,\; 0.35]}{0.2625} = [0.7619,\; 1.3333]$$

If the predicted error over the two steps is $[1.0,\; 1.0]$ (setpoint minus corrected free response), then:

$$\Delta u = 0.7619 \cdot 1.0 + 1.3333 \cdot 1.0 = 2.0952$$

Increasing $R$ shrinks the denominator's inverse and therefore the move, which is the effect of **move suppression**.

#### Stability and Robustness

- Finite-horizon MPC does not automatically guarantee closed-loop stability.
- Common remedies are a long prediction horizon, a **terminal cost**, a **terminal constraint set**, or an infinite-horizon formulation.
- **Recursive feasibility** means that if the problem is feasible now, it remains feasible at the next step. It must be ensured through constraint softening or terminal sets.
- Model mismatch is tolerated better with larger $R$ and longer $P$. Robust or tube-based MPC variants address this formally. [Inference] In practice, most industrial linear MPC applications rely on conservative tuning and soft constraints rather than formal robust guarantees.

---

### Model Types

| Model Form | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Step or impulse response (FIR / FSR) | Table of coefficients from step tests, used in Dynamic Matrix Control (DMC) | Intuitive, easy to identify, handles dead time naturally | Many coefficients, only stable (self-regulating) processes without modification |
| Transfer function / ARX | Parametric polynomial models, used in Generalized Predictive Control (GPC) | Compact, supports integrating processes | Model structure selection needed |
| State-space | Matrices $(A,B,C)$ | Natural for multivariable systems, Kalman filtering | Requires identification or first-principles derivation |
| Nonlinear first-principles | Differential or algebraic equations | Valid across wide operating range | Heavy computation, harder to validate |
| Data-driven / machine learning | Neural networks or regression models | Useful when physics is unclear | Needs extensive data, extrapolation risk |

#### Model Identification

1. Bring the process to a stable steady state under normal regulatory control.
2. Apply **step tests** or **pseudo-random binary sequence (PRBS)** moves to each MV, one at a time or simultaneously using uncorrelated signals.
3. Record CV responses at the planned controller sample time.
4. Fit gains, time constants, and dead times (or full FIR/state-space models).
5. Validate on a separate data set that was not used for fitting.

---

### Constraints and Feasibility

| Constraint Type | Example | Handling |
| --- | --- | --- |
| MV absolute | Valve 0 to 100 percent | Hard |
| MV rate | Maximum 2 percent per second | Hard |
| CV range | Temperature between 80 and 90 degrees | Usually soft |
| Quality or safety-adjacent limit | Maximum pressure for operating margin | Soft with high penalty, plus independent protection |

**Soft constraints** add a slack variable $\varepsilon \ge 0$ with a heavy penalty. When the problem would otherwise be infeasible (for example, a large disturbance pushes a CV out of range regardless of what the MVs do), the optimizer violates the soft constraint minimally instead of failing.

**Zone (range) control** treats a CV as acceptable anywhere within a band instead of tracking a point. This frees degrees of freedom for economic objectives.

**Priority handling** assigns different slack penalties so that lower-priority constraints are relaxed before higher-priority ones.

#### Steady-State Target Optimization

Many industrial MPC products include a separate layer that first computes economically optimal steady-state targets with a linear program (LP) or QP. The dynamic MPC layer then drives the process toward those targets. [Inference] The exact formulation varies by vendor.

---

### Disturbance Handling and State Estimation

- **Output bias (constant disturbance) update**: the difference between measured output and model prediction is assumed constant over the horizon and added to all predictions. This is simple and common in DMC-style controllers and provides integral action.
- **Integrating disturbance model with Kalman filter**: disturbance states are appended to the model and estimated together with the process states. This performs better with noise and multivariable interaction.
- **Feedforward from measured disturbances**: the DV model contributes to the free response, so the MPC anticipates the disturbance before the CV is affected.
- **Moving horizon estimation (MHE)**: an optimization-based estimator that can include constraints on estimated states. It is more computationally demanding and typically used with nonlinear MPC.

---

### Variants of MPC

| Variant | Key Feature | Typical Use |
| --- | --- | --- |
| Linear MPC | Linear model, QP optimization | Majority of industrial APC |
| Nonlinear MPC (NMPC) | Nonlinear model, NLP solved each cycle | Batch reactors, wide operating ranges |
| Explicit MPC | Solution precomputed offline as a piecewise-affine function of the state (multi-parametric QP) | Fast, small problems on limited hardware |
| Robust / tube MPC | Guarantees under bounded uncertainty | Safety-sensitive applications |
| Stochastic MPC | Probabilistic constraints | Uncertain disturbance environments |
| Economic MPC | Cost function is an economic measure rather than tracking error | Energy and throughput optimization |
| Hybrid / mixed-integer MPC | Includes on/off or discrete decisions (MIQP) | Pump staging, multi-boiler sequencing |
| Distributed MPC | Several coordinated MPCs for subsystems | Large plants, networked units |

---

### Tuning

| Parameter | Effect When Increased | Starting Heuristic |
| --- | --- | --- |
| Sample time $T_s$ | Lower compute load but coarser resolution and slower disturbance rejection | Resolve the fastest relevant dynamics and dead time; for FIR models, choose so settling time spans about 30 to 120 samples |
| Prediction horizon $P$ | More robust and smoother, slower, more computation | Cover dead time plus most of the open-loop settling time |
| Control horizon $M$ | More aggressive and more flexible, more computation | Typically 2 to 6 moves per MV |
| Output weight $Q$ | CV is tracked more tightly relative to others | Scale by engineering-unit span; raise for priority CVs |
| Move suppression $R$ | Smoother, slower moves, more tolerance to model mismatch | Increase until MV motion is acceptable |
| Reference filter $\alpha$ | Slower setpoint approach | Start between 0.5 and 0.9 |
| Slack penalty $\rho$ | Constraint violations are penalized more heavily | Much larger than $Q$, ordered by constraint priority |

These are general heuristics. Appropriate values depend on the process and model quality.

#### Tuning Procedure

1. **Normalize** all variables to dimensionless scaled units (for example, percent of span) so weights are comparable.
2. Select $T_s$, $P$, and $M$ from the identified dynamics.
3. Start with moderate $R$ and equal $Q$ weights.
4. Simulate setpoint steps, disturbance steps, and constraint activation using the identified model.
5. Test **model mismatch** in simulation by perturbing gains and dead times by roughly plus or minus 20 to 50 percent.
6. Raise $R$ if oscillation or excessive MV motion appears. Lower it if response is too sluggish.
7. Adjust $Q$ to reflect operating priorities.
8. Commission in stages (see the implementation section).

---

### MPC Compared with PID

| Aspect | PID | MPC |
| --- | --- | --- |
| Structure | One loop, single input to single output | Multivariable, handles interaction |
| Constraints | Output clamping, anti-windup after the fact | Explicit within optimization |
| Dead time | Requires Smith predictor or similar add-on | Handled inherently by the model |
| Feedforward | Added separately | Built into the prediction |
| Look-ahead | None | Optimizes future trajectory |
| Model required | No | Yes |
| Computation | Trivial | QP or NLP each cycle |
| Engineering effort | Low | High (testing, identification, tuning) |
| Typical position | Regulatory layer | Supervisory layer, or small-scale replacement |

---

### Architecture in a PLC-Based System

#### Deployment Options

| Option | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| Embedded in PLC | Function block or library inside the PLC CPU | Lowest latency, no extra hardware | Limited CPU, memory, and solver capability; small problems only |
| Companion PC or edge device | MPC engine on an industrial PC; data exchanged via OPC UA or similar | Powerful solvers, flexible tools | Communication reliability, cybersecurity, lifecycle management |
| Vendor integrated APC package | Packaged MPC offered with a PLC or DCS platform | Integrated engineering, vendor support | Licensing, platform lock-in, version-dependent features |
| Cloud-hosted optimization | Remote solver | Scalability | Latency and availability; a local fallback is essential |

#### Layered Architecture

```mermaid
flowchart TB
    subgraph L3["Level 3: Optimization and Scheduling"]
        RTO["Economic targets, RTO, MES"]
    end
    subgraph L2["Level 2: Supervisory MPC"]
        MPC["MPC engine: model, estimator, QP solver"]
        HS["Handshake: heartbeat, mode, limits"]
    end
    subgraph L1["Level 1: PLC Regulatory and Protective Layer"]
        MODE["Mode logic: OFF, TRACKING, MPC"]
        CLAMP["Clamps, rate limiters, interlocks"]
        PID["PID loops: SP, PV, OUT"]
    end
    subgraph SIS["Independent Safety Layer"]
        S["Safety PLC or SIS"]
    end
    subgraph L0["Level 0: Field"]
        SENS["Sensors and transmitters"]
        ACT["Valves, drives, heaters"]
    end
    RTO -->|targets and weights| MPC
    MPC <-->|OPC UA or fieldbus data| HS
    HS <--> MODE
    MODE --> CLAMP
    CLAMP -->|setpoints or outputs| PID
    PID --> ACT
    SENS -->|PV, status, DV| PID
    SENS -->|PV, status, DV| HS
    SENS --> S
    S -->|trip commands| ACT
```

#### PLC-Side Integration Design

- **Cascade-to-PID**: MPC writes setpoints to existing PID loops. This preserves proven regulatory behavior and allows easy fallback. It is the most common and lowest-risk pattern.
- **Direct output**: MPC writes valve or drive commands directly. This is appropriate when the MPC is the primary controller (for example, fast, small multivariable systems).
- **Handshake and watchdog**: exchange a heartbeat counter between the PLC and the MPC engine. If the counter stops changing within a timeout, the PLC reverts to fallback.
- **Clamping in the PLC**: the PLC independently enforces absolute limits and rate limits on anything the MPC writes. The MPC's own constraints are not a substitute.
- **Signal quality**: the PLC passes PV quality flags to the MPC. On bad quality, the MPC holds, switches to a degraded model, or drops to fallback.
- **Interlocks take priority**: protective logic always overrides MPC outputs.
- **Safety**: MPC is a performance function, not a safety function. Safety instrumented functions must remain independent.

#### Mode Management

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> TRACKING: Operator request and PV quality good
    TRACKING --> MPC_ACTIVE: Model initialized and heartbeat OK
    MPC_ACTIVE --> TRACKING: Operator hold
    MPC_ACTIVE --> FALLBACK: Heartbeat lost or bad PV or solver infeasible
    FALLBACK --> TRACKING: Conditions restored
    FALLBACK --> OFF: Operator abort
    TRACKING --> OFF: Operator disable
```

In **TRACKING**, the MPC does not write to the process, but its internal state follows the actual plant values so that the transition to MPC_ACTIVE is **bumpless**.

---

### Implementation Example: SISO Dynamic Matrix Control

This example shows a lightweight, unconstrained DMC controller suitable for a PLC. The gain row is computed offline, and the PLC executes only multiply-accumulate operations. Move and position limits are applied afterward ("clipped" unconstrained MPC). This is simpler than, and not equivalent to, solving the full constrained QP.

#### Offline Computation (Python)

```python
import numpy as np

# First-order-plus-dead-time process (example values)
Kp, tau, theta, Ts = 2.0, 30.0, 6.0, 2.0
N, P, M = 60, 30, 5          # model length, prediction horizon, control horizon

# Step-response coefficients a_1 ... a_N (a[0] corresponds to a_1)
a = np.array([
    0.0 if (i * Ts) <= theta else Kp * (1.0 - np.exp(-(i * Ts - theta) / tau))
    for i in range(1, N + 1)
])

# Dynamic matrix G (P x M)
G = np.zeros((P, M))
for i in range(P):
    for j in range(M):
        if i >= j:
            G[i, j] = a[i - j]

Q = np.eye(P)
R = 0.5 * np.eye(M)          # move suppression

K = np.linalg.inv(G.T @ Q @ G + R) @ G.T @ Q
K1 = K[0, :]                 # only the first move is implemented

print("aStep :=", ", ".join(f"{v:.6f}" for v in a))
print("aK1   :=", ", ".join(f"{v:.6f}" for v in K1))
```

Here `K1` has $P=30$ entries and `a` has $N=60$ entries. These are pasted into PLC data (initial values or a retentive data block).

#### PLC Function Block (IEC 61131-3 Structured Text)

```iecst
FUNCTION_BLOCK FB_DMC_SISO
VAR_INPUT
    bEnable  : BOOL;     // TRUE = MPC drives the output
    rSP      : REAL;     // Setpoint (engineering units)
    rPV      : REAL;     // Measured controlled variable (good quality only)
    rUTrack  : REAL;     // Actual actuator value, used while disabled
    rUMin    : REAL;     // Absolute MV low limit
    rUMax    : REAL;     // Absolute MV high limit
    rDUMax   : REAL;     // Maximum move magnitude per execution
END_VAR
VAR_IN_OUT
    aStep : ARRAY[1..60] OF REAL;   // Step-response coefficients a_1..a_N
    aK1   : ARRAY[1..30] OF REAL;   // First row of the DMC gain matrix
END_VAR
VAR_OUTPUT
    rU          : REAL;     // Controller output
    bLimited    : BOOL;     // TRUE when a limit modified the move
    rModelError : REAL;     // PV minus model prediction (diagnostic)
END_VAR
VAR
    aY         : ARRAY[0..60] OF REAL;  // Free-response prediction vector
    i          : INT;
    rE         : REAL;
    rDURaw     : REAL;
    rDU        : REAL;
    rUNew      : REAL;
    rDUApplied : REAL;
END_VAR

IF NOT bEnable THEN
    // Tracking: follow the plant so that enabling is bumpless
    rU := rUTrack;
    FOR i := 0 TO 60 DO
        aY[i] := rPV;
    END_FOR;
    bLimited    := FALSE;
    rModelError := 0.0;
ELSE
    // 1. Model-plant mismatch (output bias)
    rE := rPV - aY[0];
    rModelError := rE;

    // 2. Unconstrained first move: K1 * (reference - corrected free response)
    rDURaw := 0.0;
    FOR i := 1 TO 30 DO
        rDURaw := rDURaw + aK1[i] * (rSP - (aY[i] + rE));
    END_FOR;

    // 3. Rate and absolute limits
    rDU        := LIMIT(-rDUMax, rDURaw, rDUMax);
    rUNew      := LIMIT(rUMin, rU + rDU, rUMax);
    rDUApplied := rUNew - rU;
    bLimited   := ABS(rDUApplied - rDURaw) > 0.000001;

    // 4. Update and shift the prediction using the APPLIED move
    FOR i := 0 TO 59 DO
        aY[i] := aY[i + 1] + aStep[i + 1] * rDUApplied;
    END_FOR;
    aY[60] := aY[59];   // steady-state extension of the model

    rU := rUNew;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

The function block produces the following qualitative behavior (exact values depend on the identified model and weights):

- Following a setpoint step, `rU` makes a sizable initial move, then decays smoothly as the predicted output approaches the setpoint.
- With a limit active, `bLimited` is TRUE. Because the prediction vector is updated with the move that was actually applied, the internal model stays consistent with the plant, which gives inherent anti-windup behavior.
- With a persistent modeling error, `rModelError` remains nonzero until the output bias correction absorbs it.

**Implementation Notes**

- Call the block **once per sample time $T_s$** from a dedicated cyclic task or OB. Calling it every scan cycle without timing control changes the effective sample time and invalidates the model.
- Changing the model or weights requires recomputing `aK1` and `aStep` offline, then loading them. Several parameter sets can be stored for gain scheduling.
- This simplified DMC form suits self-regulating (stable) processes. Integrating processes require a modified formulation.
- Platform-specific details (array bound rules, `VAR_IN_OUT` array handling, `RETURN` and `LIMIT` support, floating-point behavior) can differ between PLC vendors and versions.

---

### Implementation Considerations

#### Computational Load

- The QP has roughly $n_u \cdot M$ decision variables, where $n_u$ is the number of MVs. Constraints add rows to the problem.
- Active-set and interior-point methods are common QP solvers. **Warm starting** from the previous solution greatly reduces solve time.
- **Explicit MPC** moves the optimization offline and leaves only a region lookup plus a linear evaluation at runtime. Memory grows quickly with problem size.
- If the solver runs in the PLC, put it in a low-priority task so that it cannot cause scan-time overruns for time-critical logic. Define a maximum iteration count and a fallback move if the solver times out.

#### Practical Engineering Issues

- **Scaling**: normalize all variables to comparable scaled units to keep the problem numerically well conditioned and the weights meaningful.
- **Actuator nonidealities**: valve stiction, backlash, and deadband violate the smooth-model assumption. Use larger $R$, a minimum move threshold, or lower-level positioners.
- **Sample time alignment**: sensor update rates, network latency, and the MPC execution period should be consistent.
- **Bad data handling**: freeze, substitute, or fall back when instruments fail.
- **Dead time changes**: variable transport delays (for example, flow-dependent) degrade performance. Consider scheduled or adaptive models.
- **Nonlinearity**: a linear model is valid only near its operating point. Use gain scheduling, multiple models, or NMPC for wide ranges.

#### Commissioning Sequence

1. Verify and tune the underlying regulatory PID loops, since MPC depends on stable lower layers.
2. Perform step or PRBS tests and identify the model.
3. Validate the model on independent data.
4. Simulate controller responses offline.
5. Run in **shadow (advisory) mode**: the MPC computes moves but does not write them. Compare against operator and PID actions.
6. Enable with **narrow limits** and small rate limits, then widen progressively.
7. Document the fallback behavior and train operators on mode changes.

---

### Typical Applications

| Domain | Example Use |
| --- | --- |
| Process industries | Distillation columns, reactors, furnaces, kilns |
| Power and utilities | Boiler and steam header pressure control, combined heat and power |
| Water and wastewater | Aeration control, pump scheduling, reservoir level |
| Building systems | Multi-zone HVAC and chiller optimization |
| Manufacturing | Extruders, drying ovens, web tension, coordinated multi-axis motion |
| Energy storage and microgrids | Dispatch under constraints |

---

### Common Pitfalls

- **Poor model**: the dominant cause of poor MPC performance. Invest in good plant testing.
- **Unmodeled constraints**: limits that exist physically but are absent from the controller lead to saturation surprises.
- **Over-aggressive tuning**: low $R$ with model mismatch causes oscillation.
- **Ignoring regulatory layer health**: sticky valves and badly tuned PIDs undermine MPC.
- **No fallback**: loss of the MPC engine or network must leave the process in a defined safe state.
- **Treating MPC as a safety layer**: protection must be independent.
- **Execution timing errors**: variable call intervals corrupt predictions.
- **Neglecting maintenance**: process changes degrade model accuracy over time.

---

### Performance Monitoring and Maintenance

| Metric | Purpose |
| --- | --- |
| Service factor (percent of time MPC is active) | Reveals operator distrust or frequent fallbacks |
| Model prediction error trend | Detects model degradation |
| CV variance and constraint-violation counts | Measures control quality |
| MV travel and move frequency | Detects excessive actuator wear |
| Solver time and infeasibility count | Detects computational or modeling problems |
| Time at active constraints | Indicates economic benefit and bottlenecks |

Retest and update models when equipment, feed, or operating conditions change materially. Review weights and constraints regularly.

---

**Conclusion**

Model Predictive Control combines a dynamic process model, prediction over a finite horizon, constrained optimization, and receding-horizon feedback. It handles multivariable interaction, dead time, disturbances, and constraints in a single framework, which PID loops alone cannot. In PLC-based systems it is most often deployed as a supervisory layer on top of well-tuned regulatory PID loops, exchanging data through standard industrial protocols. Lightweight forms such as clipped DMC can run directly in a PLC. Reliable results depend on a validated model, careful scaling and tuning, PLC-side clamping and watchdog logic, and a clearly defined fallback behavior.

**Related Topics**

- Dynamic Matrix Control (DMC) and Generalized Predictive Control (GPC) algorithms
- System identification for MPC (step testing, PRBS, subspace methods)
- Quadratic programming solvers for embedded control
- Kalman filtering and state estimation for control
- Explicit (multi-parametric) MPC
- Nonlinear MPC and moving horizon estimation
- Constraint handling and soft-constraint design
- OPC UA integration between PLCs and external optimization engines
- Smith predictor and dead-time compensation
- Cascade, feedforward, and ratio control
- Real-time optimization (RTO) and economic MPC
- Control performance monitoring and loop auditing
- Functional safety (SIS) separation from advanced control
- Gain scheduling and multi-model control