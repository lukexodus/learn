## Adaptive Control


### Overview

**Adaptive control** is a control strategy in which controller parameters (or structure) are adjusted automatically, online, in response to changes in process behavior. A fixed-gain controller is tuned for one operating condition. When process gain, time constant, or dead time drifts, performance degrades. An adaptive controller detects that change and retunes itself.

A refresher on the baseline: a **PID controller** computes its output from the error between setpoint and process variable using fixed proportional, integral, and derivative parameters ($K_p$, $T_i$, $T_d$). In a PLC these parameters are normally set once during commissioning. Adaptive control adds a supervisory mechanism that modifies those parameters during operation.

Common reasons a process changes over time or with operating point:

- **Nonlinear process gain**: valve characteristics, pH titration curves, heat exchanger gain versus flow.
- **Variable dead time**: transport delay that depends on flow rate or line speed.
- **Time-varying dynamics**: fouling, catalyst aging, wear, tank level changes affecting effective capacity.
- **Load and feed changes**: different products, recipes, or raw material properties.
- **Equipment changes**: valve stiction growth, pump wear, sensor drift.

**Key Points**

- Adaptive control changes controller parameters online. Conventional control keeps them fixed.
- Main families are **gain scheduling**, **Model Reference Adaptive Control (MRAC)**, **Self-Tuning Regulators (STR)**, **auto-tuning with relay feedback**, **fuzzy/rule-based adaptation**, and **adaptive Model Predictive Control**.
- Gain scheduling is the most common and lowest-risk technique on PLCs because adaptation is a precomputed table lookup.
- Online identification-based methods require **persistent excitation** to estimate parameters reliably.
- Adaptation must be **bounded, supervised, and freezable**. Unconstrained adaptation can drive a loop unstable.
- IEC 61131-3 does not define a standard adaptive controller block. Availability and behavior are vendor- and platform-specific and may vary by firmware version.

---

### Adaptive Control Taxonomy

| Approach | Adaptation Mechanism | Needs Online Model? | PLC Suitability |
| --- | --- | --- | --- |
| Gain scheduling | Parameters looked up from a table indexed by a measured scheduling variable | No (model is offline) | Excellent |
| Auto-tuning (on demand) | Test experiment (relay or step) then compute new PID settings | Temporary | Very good |
| Self-tuning regulator (STR) | Recursive parameter estimation plus controller design each sample | Yes | Moderate (small orders) |
| MRAC | Parameters adjusted to make plant follow a reference model | Reference model only | Moderate |
| Pattern-recognition / expert tuning | Rules observe response shape (overshoot, decay) and retune | No | Good |
| Fuzzy or neural adaptation | Rule base or network adjusts gains | No or learned | Moderate |
| Adaptive MPC | Prediction model updated online | Yes | Usually on companion PC |

#### Direct versus Indirect Adaptation

- **Indirect adaptation** (explicit self-tuning): first estimate the process model, then compute controller parameters from the estimate.
- **Direct adaptation** (implicit self-tuning): controller parameters are estimated directly, with no intermediate plant model.

#### Feedforward versus Feedback Adaptation

- **Open-loop adaptation** (gain scheduling): the parameter change is driven by a measured auxiliary variable. There is no feedback from performance to the adaptation law.
- **Closed-loop adaptation** (MRAC, STR): the parameter change is driven by observed control performance or estimation error.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="100%" role="img" aria-label="Adaptive control structures">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Adaptive Control Loop Structure (svg_diagram)</text>
<rect x="40" y="150" width="130" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="105" y="175" text-anchor="middle" font-size="13" fill="currentColor">Controller</text>
<text x="105" y="193" text-anchor="middle" font-size="11" fill="currentColor">C(θ)</text>
<rect x="300" y="150" width="130" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="365" y="175" text-anchor="middle" font-size="13" fill="currentColor">Process</text>
<text x="365" y="193" text-anchor="middle" font-size="11" fill="currentColor">(time-varying)</text>
<rect x="300" y="270" width="130" height="60" rx="6" fill="none" stroke="#2f7fd1" stroke-width="2" />
<text x="365" y="295" text-anchor="middle" font-size="13" fill="#2f7fd1">Estimator /</text>
<text x="365" y="313" text-anchor="middle" font-size="13" fill="#2f7fd1">Performance monitor</text>
<rect x="40" y="270" width="130" height="60" rx="6" fill="none" stroke="#e08a00" stroke-width="2" />
<text x="105" y="295" text-anchor="middle" font-size="13" fill="#e08a00">Adaptation</text>
<text x="105" y="313" text-anchor="middle" font-size="13" fill="#e08a00">mechanism</text>
<line x1="5" y1="180" x2="38" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<text x="8" y="170" font-size="12" fill="currentColor">SP</text>
<line x1="170" y1="180" x2="298" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<text x="228" y="172" font-size="12" fill="currentColor">u</text>
<line x1="430" y1="180" x2="560" y2="180" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<text x="560" y="172" font-size="12" fill="currentColor">y (PV)</text>
<line x1="490" y1="180" x2="490" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="490" y1="300" x2="432" y2="300" stroke="currentColor" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="235" y1="180" x2="235" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="235" y1="250" x2="330" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="330" y1="250" x2="330" y2="268" stroke="currentColor" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="298" y1="300" x2="172" y2="300" stroke="#2f7fd1" stroke-width="2" marker-end="url(#a1)" />
<text x="235" y="292" text-anchor="middle" font-size="11" fill="#2f7fd1">estimates / error</text>
<line x1="105" y1="268" x2="105" y2="212" stroke="#e08a00" stroke-width="2" marker-end="url(#a1)" />
<text x="112" y="245" font-size="11" fill="#e08a00">θ (parameters)</text>
<text x="600" y="120" font-size="12" fill="currentColor">Inner loop: feedback control</text>
<text x="600" y="290" font-size="12" fill="currentColor">Outer loop: adaptation</text>
</svg>

---

### Gain Scheduling

**Gain scheduling** selects or interpolates controller parameters according to a measurable **scheduling variable** that correlates with process dynamics.

#### Typical Scheduling Variables

| Process | Scheduling Variable | Reason |
| --- | --- | --- |
| Flow-dependent heat exchanger | Flow rate | Gain and dead time vary with flow |
| Level in a conical or spherical tank | Level | Cross-sectional area changes |
| pH neutralization | pH value or reagent demand | Highly nonlinear titration curve |
| Web or roll winding | Roll diameter | Inertia and gain change with diameter |
| Furnace or kiln | Production rate or load | Dynamics shift with throughput |
| Boiler | Steam load | Gain and lag vary with load |

#### Design Steps

1. Identify the scheduling variable $\sigma$ and its operating range.
2. Choose several **operating points** $\sigma_1, \sigma_2, \dots, \sigma_n$.
3. Identify the process model at each point (step test or tuning rules).
4. Compute PID parameters at each point (for example Lambda tuning or SIMC).
5. Store the parameters in a table.
6. At runtime, **interpolate** between table entries.
7. Prevent bumps when parameters change (see bumpless considerations).

#### Linear Interpolation

For $\sigma_i \le \sigma < \sigma_{i+1}$:

$$K_p(\sigma) = K_{p,i} + \frac{\sigma - \sigma_i}{\sigma_{i+1} - \sigma_i}\left(K_{p,i+1} - K_{p,i}\right)$$

The same formula applies to $T_i$ and $T_d$.

#### Worked Example: Compensating a Nonlinear Process Gain

Suppose the process gain varies inversely with flow $F$ so that $K_{proc}(F) = \dfrac{c}{F}$ with $c = 120$. To keep the loop gain $K_p \cdot K_{proc}$ constant at a design value $L = 1.5$:

$$K_p(F) = \frac{L}{K_{proc}(F)} = \frac{L \cdot F}{c}$$

At $F = 40$: $K_{proc} = 3.0$ and $K_p = 0.50$.

At $F = 80$: $K_{proc} = 1.5$ and $K_p = 1.00$.

Doubling the flow halves the process gain, so the controller gain doubles. The loop gain stays at 1.5 across the range.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Fast response to known changes | Requires a measurable scheduling variable |
| No online identification needed | Needs many plant tests to build the table |
| Deterministic and easy to validate | No correction for unmodeled drift (open-loop adaptation) |
| Easy to implement in any PLC | Stability between operating points is not automatically guaranteed |

#### Structured Text: Gain Scheduler with Interpolation

```iecst
FUNCTION_BLOCK FB_GainSchedule
VAR_INPUT
    rSigma : REAL;   // Scheduling variable (for example flow)
END_VAR
VAR_IN_OUT
    aSigma : ARRAY[1..5] OF REAL;  // Breakpoints, ascending order
    aKp    : ARRAY[1..5] OF REAL;
    aTi    : ARRAY[1..5] OF REAL;
    aTd    : ARRAY[1..5] OF REAL;
END_VAR
VAR_OUTPUT
    rKp : REAL;
    rTi : REAL;
    rTd : REAL;
END_VAR
VAR
    i      : INT;
    rFrac  : REAL;
    rSpan  : REAL;
    rSigC  : REAL;
END_VAR

// Clamp the scheduling variable to the table range
rSigC := LIMIT(aSigma[1], rSigma, aSigma[5]);

// Find the segment
i := 1;
WHILE (i < 4) AND (rSigC > aSigma[i + 1]) DO
    i := i + 1;
END_WHILE;

// Interpolate within the segment
rSpan := aSigma[i + 1] - aSigma[i];
IF rSpan > 0.000001 THEN
    rFrac := (rSigC - aSigma[i]) / rSpan;
ELSE
    rFrac := 0.0;
END_IF;

rKp := aKp[i] + rFrac * (aKp[i + 1] - aKp[i]);
rTi := aTi[i] + rFrac * (aTi[i + 1] - aTi[i]);
rTd := aTd[i] + rFrac * (aTd[i + 1] - aTd[i]);
END_FUNCTION_BLOCK
```

Notes:

- The scheduling variable should be **filtered** to avoid noise-induced parameter jitter.
- Breakpoints must be strictly ascending. Validate this at startup.
- The parameters feed an existing PID block. Many vendor PID blocks accept parameter changes at runtime, but bumpless behavior on parameter changes varies by platform.

---

### Bumpless Parameter Changes

Changing $K_p$ or $T_i$ while a PID is running can cause the output to jump. In a positional PID form $u = K_p\left(e + \frac{1}{T_i}\int e\,dt + T_d\,\dot{e}\right)$, changing $K_p$ rescales the entire stored integral contribution.

Mitigation techniques:

- Use the **velocity (incremental) form** where only output changes are computed.
- Store the **integral term as a contribution to the output** rather than as a raw error integral, and rescale it when parameters change so $u$ is continuous.
- Apply **rate-limited parameter transitions** (ramping from old to new values over several seconds).
- Switch parameters only when the error is small, or hold the integrator during the transition.

---

### Auto-Tuning (On-Demand Adaptation)

**Auto-tuning** runs a short identification experiment and computes new controller settings once, on operator request or when a trigger occurs. It is often called "one-shot" adaptation.

#### Relay Feedback Method (Åström–Hägglund)

1. Replace the controller temporarily with a **relay** that switches the output between $u_0 + d$ and $u_0 - d$ when the error changes sign.
2. The process output settles into a sustained oscillation of amplitude $a$ and period $T_u$.
3. Estimate the **ultimate gain** with the describing-function approximation:

$$K_u = \frac{4d}{\pi a}$$

4. Use $K_u$ and $T_u$ in tuning rules.

Classic Ziegler–Nichols closed-loop PID rules:

$$K_p = 0.6\,K_u, \qquad T_i = 0.5\,T_u, \qquad T_d = 0.125\,T_u$$

These rules tend to give aggressive, oscillatory responses. Many implementations apply more conservative variants (such as Tyreus–Luyben or reduced-gain factors).

**Worked example**: relay amplitude $d = 10\%$, measured output oscillation amplitude $a = 2.5$ units, period $T_u = 60$ s.

$$K_u = \frac{4 \times 10}{\pi \times 2.5} = 5.09$$



$$K_p = 0.6 \times 5.09 = 3.05, \quad T_i = 30\text{ s}, \quad T_d = 7.5\text{ s}$$

#### Step-Response (Open-Loop) Method

1. Bring the process to steady state in manual.
2. Apply a step $\Delta u$ and record the response.
3. Fit a **First-Order Plus Dead Time (FOPDT)** model:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

4. Apply tuning rules such as **Lambda (IMC) tuning** for a PI controller:

$$K_p = \frac{\tau}{K\,(\lambda + \theta)}, \qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant. A common starting point is $\lambda \ge \theta$ for robustness.

**Worked example**: $K = 2.0$, $\tau = 40$ s, $\theta = 8$ s, $\lambda = 16$ s.

$$K_p = \frac{40}{2.0 \times (16 + 8)} = 0.833, \qquad T_i = 40\text{ s}$$

#### Auto-Tune Safety Practices

- Run only when the process is in a stable, controllable state.
- Enforce **output amplitude limits** and a **maximum test duration**.
- Require an **operator confirmation** before applying the new parameters.
- Store the previous parameters so the operator can roll back.
- Interlocks and alarms must remain active during the test.

---

### Self-Tuning Regulators (STR)

An STR combines **recursive parameter estimation** with a **control design rule** applied at every sample (or every few samples).

#### Structure

1. Measure input $u(k)$ and output $y(k)$.
2. Update the process model parameter estimates with an estimator.
3. Compute controller parameters from the current estimate.
4. Apply the control law.

#### Process Model (ARX Form)

$$y(k) = -a_1 y(k-1) - a_2 y(k-2) + b_1 u(k-d-1) + b_2 u(k-d-2) + e(k)$$

In regression form:

$$y(k) = \boldsymbol{\varphi}^{T}(k)\,\boldsymbol{\theta} + e(k)$$

with the regressor $\boldsymbol{\varphi}(k) = [-y(k-1),\; -y(k-2),\; u(k-d-1),\; u(k-d-2)]^{T}$ and parameter vector $\boldsymbol{\theta} = [a_1, a_2, b_1, b_2]^{T}$.

#### Recursive Least Squares (RLS) with Forgetting Factor

At each sample:

$$\varepsilon(k) = y(k) - \boldsymbol{\varphi}^{T}(k)\,\hat{\boldsymbol{\theta}}(k-1)$$



$$\mathbf{K}(k) = \frac{P(k-1)\,\boldsymbol{\varphi}(k)}{\lambda + \boldsymbol{\varphi}^{T}(k)\,P(k-1)\,\boldsymbol{\varphi}(k)}$$



$$\hat{\boldsymbol{\theta}}(k) = \hat{\boldsymbol{\theta}}(k-1) + \mathbf{K}(k)\,\varepsilon(k)$$



$$P(k) = \frac{1}{\lambda}\left[P(k-1) - \mathbf{K}(k)\,\boldsymbol{\varphi}^{T}(k)\,P(k-1)\right]$$

where $\lambda \in (0,1]$ is the **forgetting factor** (typical values 0.95 to 0.999) and $P$ is the covariance matrix (initialized to a large diagonal value such as $100\,I$ to $10^{4} I$).

- A smaller $\lambda$ tracks changes faster but is noisier.
- With $\lambda < 1$ and no excitation, $P$ can grow without bound (**estimator windup** or covariance blow-up). Use **variable forgetting**, covariance resetting limits, or freeze updates when excitation is low.

#### Control Design Rules

| Design Rule | Description |
| --- | --- |
| Pole placement | Place closed-loop poles at specified locations using the estimated model |
| Minimum variance | Minimize output variance (aggressive, requires minimum-phase process) |
| Generalized minimum variance | Adds control effort weighting |
| IMC / Lambda design from estimated FOPDT | Convert the estimate to PI settings |
| Adaptive GPC | Predictive design with the estimated model |

#### Persistent Excitation

Parameter estimates converge only if the input signal is **persistently exciting**. In steady operation with constant setpoint, there is little information in the data. Practical measures:

- **Freeze estimation** when the signal activity is below a threshold.
- Inject a small **dither** or PRBS signal where acceptable.
- Estimate only during setpoint changes or disturbances.

[Inference] In many industrial applications, event-triggered estimation (updating only after significant setpoint changes or disturbances) is more robust than continuous estimation, though the benefit depends on the process and noise level.

#### Structured Text: Second-Order RLS Estimator

```iecst
FUNCTION_BLOCK FB_RLS4
VAR_INPUT
    bEnable   : BOOL;    // Update enable (excitation and quality OK)
    bReset    : BOOL;    // Reset estimates and covariance
    rY        : REAL;    // Current output y(k)
    rLambda   : REAL;    // Forgetting factor, for example 0.98
    rPInit    : REAL;    // Initial covariance diagonal, for example 1000.0
    rPMax     : REAL;    // Upper limit for covariance diagonal (anti-blowup)
END_VAR
VAR_IN_OUT
    aPhi   : ARRAY[1..4] OF REAL;   // Regressor, prepared by caller
    aTheta : ARRAY[1..4] OF REAL;   // Parameter estimates
END_VAR
VAR_OUTPUT
    rErr : REAL;
END_VAR
VAR
    aP    : ARRAY[1..4, 1..4] OF REAL;
    aPPhi : ARRAY[1..4] OF REAL;
    aK    : ARRAY[1..4] OF REAL;
    aPhiP : ARRAY[1..4] OF REAL;
    i, j  : INT;
    rDen  : REAL;
    rPred : REAL;
    bInit : BOOL := FALSE;
END_VAR

IF bReset OR NOT bInit THEN
    FOR i := 1 TO 4 DO
        aTheta[i] := 0.0;
        FOR j := 1 TO 4 DO
            IF i = j THEN aP[i, j] := rPInit; ELSE aP[i, j] := 0.0; END_IF;
        END_FOR;
    END_FOR;
    bInit := TRUE;
END_IF;

IF bEnable THEN
    // P*phi and phi'*P
    FOR i := 1 TO 4 DO
        aPPhi[i] := 0.0;
        aPhiP[i] := 0.0;
        FOR j := 1 TO 4 DO
            aPPhi[i] := aPPhi[i] + aP[i, j] * aPhi[j];
            aPhiP[i] := aPhiP[i] + aPhi[j] * aP[j, i];
        END_FOR;
    END_FOR;

    // Denominator: lambda + phi'*P*phi
    rDen := rLambda;
    FOR i := 1 TO 4 DO
        rDen := rDen + aPhi[i] * aPPhi[i];
    END_FOR;

    IF rDen > 0.000001 THEN
        // Prediction error
        rPred := 0.0;
        FOR i := 1 TO 4 DO
            rPred := rPred + aPhi[i] * aTheta[i];
        END_FOR;
        rErr := rY - rPred;

        // Gain vector, parameter and covariance updates
        FOR i := 1 TO 4 DO
            aK[i] := aPPhi[i] / rDen;
            aTheta[i] := aTheta[i] + aK[i] * rErr;
        END_FOR;
        FOR i := 1 TO 4 DO
            FOR j := 1 TO 4 DO
                aP[i, j] := (aP[i, j] - aK[i] * aPhiP[j]) / rLambda;
            END_FOR;
        END_FOR;

        // Anti-blowup: limit diagonal growth
        FOR i := 1 TO 4 DO
            IF aP[i, i] > rPMax THEN aP[i, i] := rPMax; END_IF;
        END_FOR;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Notes:

- The caller builds `aPhi` from past `y` and `u` samples and calls the block **once per sample period**.
- Sensor quality, excitation, and range checks should gate `bEnable`.
- Clamping only the diagonal of $P$ is a simple safeguard. It is not a rigorous covariance-limiting method. Numerical behavior in single-precision floating point can degrade, so platform testing is advised.
- Estimates should be checked for plausibility (positive gain, stable poles) before use in a control design.

---

### Model Reference Adaptive Control (MRAC)

In **MRAC**, a **reference model** defines the desired closed-loop response. An adaptation law adjusts controller parameters so that the plant output tracks the reference-model output.

#### Structure

- **Reference model** $G_m(s)$: specifies the ideal response to the setpoint.
- **Adjustable controller**: parameters $\boldsymbol{\theta}$.
- **Adaptation law**: updates $\boldsymbol{\theta}$ to reduce the model-following error $e_m = y - y_m$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="100%" role="img" aria-label="MRAC structure">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">MRAC Structure (svg_diagram)</text>
<rect x="260" y="50" width="150" height="55" rx="6" fill="none" stroke="#2f7fd1" stroke-width="2" />
<text x="335" y="73" text-anchor="middle" font-size="13" fill="#2f7fd1">Reference Model</text>
<text x="335" y="91" text-anchor="middle" font-size="12" fill="#2f7fd1">Gm(s)</text>
<rect x="100" y="170" width="150" height="55" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="175" y="193" text-anchor="middle" font-size="13" fill="currentColor">Adjustable</text>
<text x="175" y="211" text-anchor="middle" font-size="13" fill="currentColor">Controller</text>
<rect x="340" y="170" width="150" height="55" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="415" y="193" text-anchor="middle" font-size="13" fill="currentColor">Plant</text>
<text x="415" y="211" text-anchor="middle" font-size="12" fill="currentColor">(unknown params)</text>
<rect x="100" y="270" width="150" height="55" rx="6" fill="none" stroke="#e08a00" stroke-width="2" />
<text x="175" y="293" text-anchor="middle" font-size="13" fill="#e08a00">Adaptation Law</text>
<text x="175" y="311" text-anchor="middle" font-size="12" fill="#e08a00">dθ/dt = f(e, ...)</text>
<line x1="20" y1="197" x2="98" y2="197" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<text x="24" y="188" font-size="12" fill="currentColor">r</text>
<line x1="60" y1="197" x2="60" y2="78" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="78" x2="258" y2="78" stroke="currentColor" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="250" y1="197" x2="338" y2="197" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<text x="290" y="189" font-size="12" fill="currentColor">u</text>
<line x1="490" y1="197" x2="620" y2="197" stroke="currentColor" stroke-width="2" marker-end="url(#a2)" />
<text x="560" y="189" font-size="12" fill="currentColor">y</text>
<line x1="410" y1="78" x2="620" y2="78" stroke="#2f7fd1" stroke-width="2" marker-end="url(#a2)" />
<text x="560" y="70" font-size="12" fill="#2f7fd1">ym</text>
<circle cx="580" cy="137" r="14" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="580" y="142" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<line x1="580" y1="78" x2="580" y2="123" stroke="#2f7fd1" stroke-width="1.5" />
<line x1="580" y1="197" x2="580" y2="151" stroke="currentColor" stroke-width="1.5" />
<text x="600" y="140" font-size="12" fill="currentColor">em = y − ym</text>
<line x1="566" y1="137" x2="520" y2="137" stroke="#e08a00" stroke-width="1.5" />
<line x1="520" y1="137" x2="520" y2="297" stroke="#e08a00" stroke-width="1.5" />
<line x1="520" y1="297" x2="252" y2="297" stroke="#e08a00" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="175" y1="268" x2="175" y2="227" stroke="#e08a00" stroke-width="2" marker-end="url(#a2)" />
<text x="182" y="252" font-size="11" fill="#e08a00">θ</text>
</svg>

#### MIT Rule

The classic **MIT rule** adjusts a parameter $\theta$ along the negative gradient of a squared-error criterion $J = \tfrac{1}{2}e_m^{2}$:

$$\frac{d\theta}{dt} = -\gamma\,e_m\,\frac{\partial e_m}{\partial \theta}$$

where $\gamma > 0$ is the **adaptation gain**.

**Example (adaptive feedforward gain)**: plant $G(s) = k\,G_0(s)$ with unknown gain $k$, reference model $G_m(s) = k_0\,G_0(s)$, controller $u = \theta\,r$. Then $y = k\theta\,G_0 r$ and $y_m = k_0\,G_0 r$, giving $\partial e_m/\partial\theta = k\,G_0 r = (k/k_0)\,y_m$. The adaptation law becomes:

$$\frac{d\theta}{dt} = -\gamma'\,y_m\,e_m, \qquad \gamma' = \gamma\,\frac{k}{k_0}$$

When $\theta = k_0 / k$ the error vanishes.

#### Lyapunov-Based MRAC

Laws derived from a Lyapunov function guarantee that the model-following error converges for the idealized assumptions (known model order, noise-free signals). The MIT rule has no general stability guarantee, and with large $\gamma$ or large reference amplitude it can become unstable. [Inference] For this reason, many practical implementations either choose Lyapunov-derived laws or limit the adaptation gain conservatively.

#### Discrete-Time Implementation of the MIT Rule

```iecst
FUNCTION_BLOCK FB_MRAC_Gain
VAR_INPUT
    bEnable   : BOOL;
    rR        : REAL;    // Setpoint / reference input
    rY        : REAL;    // Plant output (scaled)
    rYm       : REAL;    // Reference model output (computed by caller)
    rGamma    : REAL;    // Adaptation gain
    rTs       : REAL;    // Sample time in seconds
    rThetaMin : REAL;
    rThetaMax : REAL;
    rDeadband : REAL;    // Error deadband to avoid adapting on noise
END_VAR
VAR_OUTPUT
    rU     : REAL;
    rTheta : REAL;
END_VAR
VAR
    rEm   : REAL;
    rInit : BOOL := FALSE;
END_VAR

IF NOT rInit THEN
    rTheta := 1.0;
    rInit  := TRUE;
END_IF;

rEm := rY - rYm;

IF bEnable AND (ABS(rEm) > rDeadband) THEN
    rTheta := rTheta - rGamma * rYm * rEm * rTs;   // Euler integration
    rTheta := LIMIT(rThetaMin, rTheta, rThetaMax);
END_IF;

rU := rTheta * rR;
END_FUNCTION_BLOCK
```

The reference model output `rYm` is produced by a discrete first-order filter computed by the caller:

$$y_m(k) = \alpha\,y_m(k-1) + (1-\alpha)\,k_0\,r(k), \qquad \alpha = e^{-T_s/\tau_m}$$



---

### Rule-Based and Pattern-Recognition Adaptation

Expert-system tuners monitor closed-loop response features and apply heuristic retuning rules. They are widely used in commercial PID controllers.

| Observed Feature | Typical Interpretation | Rule-Based Action |
| --- | --- | --- |
| Large overshoot after setpoint step | Gain too high or integral too fast | Reduce $K_p$, increase $T_i$ |
| Slow approach, no overshoot | Gain too low | Increase $K_p$ |
| Sustained oscillation with period near $T_u$ | Loop near instability | Reduce $K_p$ |
| Slow oscillation, period much longer than $T_u$ | Integral action too strong | Increase $T_i$ |
| Long tail on disturbance recovery | Integral action too weak | Decrease $T_i$ |

Features measured typically include **overshoot**, **decay ratio**, **oscillation period**, **settling time**, and **integrated absolute error (IAE)**.

#### Fuzzy Adaptive PID

A fuzzy supervisor takes error $e$ and its rate $\dot{e}$ as inputs and outputs corrections $\Delta K_p$, $\Delta K_i$, $\Delta K_d$. Typical structure:

1. **Fuzzification** of $e$ and $\dot{e}$ into linguistic sets (for example Negative Big, Zero, Positive Big).
2. **Rule base** (for example: if $e$ is large and $\dot{e}$ is small, then increase $K_p$).
3. **Inference** and **defuzzification** to numeric corrections.
4. Corrections are added to base parameters and clamped.

IEC 61131-7 defines fuzzy control programming concepts. Support in actual PLC products varies.

---

### Adaptive Control Using Dead-Time Compensation

Variable dead time is a common cause of degraded PID performance. Adaptive dead-time compensation combines a **Smith predictor** with online updating of the dead-time estimate.

The Smith predictor's internal model is:

$$\hat{G}(s) = \hat{G}_0(s)\,e^{-\hat{\theta} s}$$

The estimate $\hat{\theta}$ can be scheduled against a measured variable. For a transport delay, the dead time often follows:

$$\theta = \frac{L_{pipe}}{v} = \frac{V_{pipe}}{F}$$

where $L_{pipe}$ is pipe length, $v$ is fluid velocity, $V_{pipe}$ is the pipe volume, and $F$ is the volumetric flow. A flow measurement can therefore update the dead time directly, which is a scheduling approach rather than a true identification.

Smith predictors are sensitive to dead-time mismatch. [Inference] Because of this, scheduling the dead time from a reliable flow measurement is generally more robust than estimating it from noisy closed-loop data.

---

### Adaptive MPC and Other Advanced Forms

- **Adaptive MPC**: the prediction model is updated online (parameter estimation or model switching). It is commonly run on a companion industrial PC or edge device because of computational load.
- **Multiple-model adaptive control (MMAC)**: a bank of models is kept, each with its own controller. A supervisor switches or blends based on which model best explains recent data.
- **Extremum-seeking control**: perturbs an input and measures an objective to climb a performance gradient without a model, used for optimizing operating points.
- **L1 adaptive control** and **neural-network adaptive control**: appear in aerospace and research settings. [Unverified] Their use in standard PLC-based process applications is limited and depends on vendor tooling.

---

### Supervision and Safety of Adaptation

Adaptation introduces a second feedback loop, and the combination can become unstable even when each loop would be fine alone. A robust implementation needs a **supervisory layer**.

#### Supervisory Functions

| Function | Purpose |
| --- | --- |
| Excitation monitor | Blocks estimation when signals are not informative |
| Parameter bounds | Hard limits on every adapted parameter |
| Rate limits on adaptation | Limits how quickly parameters may change |
| Model plausibility checks | Rejects estimates with wrong signs, unstable poles, or implausible gain |
| Bad-data detection | Freezes adaptation on bad sensor quality, saturation, or manual mode |
| Saturation awareness | Freezes adaptation when the actuator is saturated |
| Performance check | Reverts to baseline settings if performance worsens |
| Operator override | Allows freeze, reset, and rollback |

#### Adaptation Enable Conditions

Adaptation should normally be enabled only when:

- The loop is in **automatic** mode.
- PV and output signals are of **good quality**.
- The actuator is **not saturated**.
- A **setpoint change or disturbance** has occurred (sufficient excitation).
- No interlock or abnormal situation is active.

#### Supervisory State Machine

```mermaid
stateDiagram-v2
    [*] --> BASELINE
    BASELINE --> MONITORING: Loop in auto and signals good
    MONITORING --> ADAPTING: Excitation detected and no saturation
    ADAPTING --> MONITORING: Estimate converged or excitation lost
    ADAPTING --> FROZEN: Saturation or bad PV or estimate implausible
    MONITORING --> FROZEN: Operator freeze
    FROZEN --> MONITORING: Conditions restored
    FROZEN --> BASELINE: Operator reset or performance degraded
    MONITORING --> BASELINE: Loop leaves auto
    ADAPTING --> BASELINE: Operator reset
```

#### Safety Position

Adaptive control is a **performance function**. It must not be relied on for protection. Safety instrumented functions, trip logic, and hard interlocks stay independent of adaptation and override it.

---

### Architecture in a PLC-Based System

```mermaid
flowchart TB
    subgraph SUP["Supervisory Adaptation Layer"]
        EXC["Excitation and quality monitor"]
        EST["Estimator or schedule table"]
        DES["Parameter design and bounds check"]
    end
    subgraph REG["Regulatory Control Layer"]
        PID["PID or advanced controller"]
        BL["Bumpless transfer and rate limiting"]
    end
    subgraph PROT["Protection Layer"]
        ILK["Interlocks and SIS, independent"]
    end
    subgraph FLD["Field"]
        SENS["Sensors"]
        ACT["Actuators"]
    end
    SENS -->|PV, quality| PID
    SENS -->|PV, scheduling variable| EXC
    EXC --> EST
    EST --> DES
    DES -->|Kp, Ti, Td| BL
    BL --> PID
    PID -->|OUT| ACT
    ILK -->|override| ACT
    SENS --> ILK
```

#### Execution Considerations

- Run the **control loop** at the fast sample time and the **adaptation mechanism** at a slower rate (for example every few control cycles), since adaptation should be slower than the loop dynamics.
- Use a **dedicated cyclic task** with fixed timing. Variable call intervals corrupt both the estimator regressors and controller discretization.
- Hold adapted parameters in **retentive memory** so that a restart resumes with the last good set, with a validity check on restart.
- Log parameter trajectories, estimator error, and mode states for diagnostics.
- Floating-point precision and memory limits of the target CPU can restrict estimator order. Test numerics on the actual platform.

---

### Implementation Example: Gain-Scheduled PI with Supervision

This example combines a scheduler with a rate-limited parameter transition and an adaptation-enable supervisor. The block outputs parameters for a downstream PID block.

```iecst
FUNCTION_BLOCK FB_AdaptiveParamSupervisor
VAR_INPUT
    bAuto       : BOOL;    // Loop is in automatic mode
    bPVGood     : BOOL;    // PV quality good
    bSaturated  : BOOL;    // Actuator saturated
    bFreeze     : BOOL;    // Operator freeze
    bReset      : BOOL;    // Operator reset to baseline
    rKpTarget   : REAL;    // Scheduled or estimated Kp
    rTiTarget   : REAL;
    rKpBase     : REAL;    // Baseline (safe) parameters
    rTiBase     : REAL;
    rKpMin      : REAL;
    rKpMax      : REAL;
    rTiMin      : REAL;
    rTiMax      : REAL;
    rKpRate     : REAL;    // Max change of Kp per second
    rTiRate     : REAL;    // Max change of Ti per second
    rTs         : REAL;    // Execution period in seconds
END_VAR
VAR_OUTPUT
    rKp      : REAL;
    rTi      : REAL;
    bAdapting : BOOL;
END_VAR
VAR
    rKpClamped : REAL;
    rTiClamped : REAL;
    rKpStep    : REAL;
    rTiStep    : REAL;
    bInit      : BOOL := FALSE;
END_VAR

IF NOT bInit OR bReset OR NOT bAuto THEN
    rKp := rKpBase;
    rTi := rTiBase;
    bInit := TRUE;
    bAdapting := FALSE;
ELSE
    bAdapting := bPVGood AND (NOT bSaturated) AND (NOT bFreeze);

    IF bAdapting THEN
        // Bound the requested values
        rKpClamped := LIMIT(rKpMin, rKpTarget, rKpMax);
        rTiClamped := LIMIT(rTiMin, rTiTarget, rTiMax);

        // Rate-limited approach to the target (bumpless transition)
        rKpStep := rKpRate * rTs;
        rTiStep := rTiRate * rTs;
        rKp := rKp + LIMIT(-rKpStep, rKpClamped - rKp, rKpStep);
        rTi := rTi + LIMIT(-rTiStep, rTiClamped - rTi, rTiStep);
    END_IF;
    // When not adapting, the previous values are held (frozen)
END_IF;
END_FUNCTION_BLOCK
```

**Output**

- During normal operation with good signals, `rKp` and `rTi` move smoothly toward the scheduled targets without exceeding the specified rates.
- If the actuator saturates or the PV quality goes bad, the parameters hold at their last values.
- On reset or when the loop leaves automatic, the parameters return to the baseline values.

Platform-specific behaviors (initialization of `VAR` with `:=` in function blocks, retentive attributes, `LIMIT` availability) vary by vendor and version.

---

### Comparison of Adaptive Approaches

| Criterion | Gain Scheduling | Auto-Tuning | STR | MRAC | Rule-Based |
| --- | --- | --- | --- | --- | --- |
| Online identification | No | Temporary | Yes | Indirect or none | No |
| Computation | Very low | Low, intermittent | Moderate | Low to moderate | Low |
| Handles unknown changes | No | Yes, on demand | Yes | Yes | Partly |
| Handles known nonlinearity | Excellent | Poor | Good | Good | Fair |
| Stability analysis | Local | Not applicable | Difficult | Lyapunov possible | Heuristic |
| Risk | Low | Low | Moderate to high | Moderate to high | Low to moderate |
| Typical PLC use | Very common | Very common | Occasional | Rare | Common in PID blocks |

---

### Commissioning Sequence

1. Confirm instrumentation health: calibrated sensors, working valve positioners, understood stiction and deadband.
2. Tune the **baseline fixed-gain controller** and verify stable operation at the nominal point.
3. Characterize how the process varies (plant tests at multiple operating points, or review of historical data).
4. Select the adaptation method that matches the variation (known scheduling variable leads to gain scheduling).
5. Configure parameter bounds and rate limits **before** enabling adaptation.
6. Test in **simulation or shadow mode**, where the adaptation computes parameters but does not apply them.
7. Enable adaptation with **narrow parameter ranges** and slow rates, then widen gradually.
8. Verify behavior over the full operating range, including startup, shutdown, and disturbances.
9. Document the fallback and train operators on freeze, reset, and rollback.

---

### Common Pitfalls

- **Adapting in the wrong conditions**: estimating while the actuator is saturated or the signal is flat gives biased or divergent estimates.
- **No excitation**: parameter drift and covariance blow-up during steady operation.
- **Too-fast adaptation**: the adaptation loop interacts with the control loop and can destabilize it.
- **Poorly conditioned estimator**: unscaled signals and low precision cause numerical issues.
- **Ignoring actuator nonlinearity**: stiction and backlash produce limit cycles that the estimator misinterprets as process dynamics.
- **Unbounded parameters**: a bad estimate can create unstable controller settings.
- **Missing bumpless transfer**: parameter changes cause output spikes.
- **Irregular sample time**: corrupts discrete models.
- **Overly large scheduling tables with sparse test data**: interpolation between poorly characterized points can mislead.
- **Treating adaptation as a substitute for fixing hardware problems**: a sticky valve or bad sensor is better repaired than adapted around.

---

### Performance Assessment and Monitoring

| Metric | Use |
| --- | --- |
| IAE or ISE after setpoint change | Compare performance before and after adaptation |
| Overshoot and settling time | Check whether adapted settings behave as intended |
| Output variance and valve travel | Watch for excessive actuator wear |
| Parameter trend over time | Detects drift, hunting, or saturation at bounds |
| Estimator residual | Indicates model fit quality |
| Time spent in each supervisory state | Shows how often adaptation is frozen or reset |
| Time at parameter bounds | Indicates the range may be too narrow, or the process has changed fundamentally |

**Control performance index (illustrative)**: the ratio of the achieved output variance to a minimum-variance benchmark gives a unitless measure of how much improvement is theoretically possible:

$$\eta = \frac{\sigma_{mv}^{2}}{\sigma_{y}^{2}}$$

Values near 1 indicate near-benchmark performance. The benchmark requires a known or estimated dead time.

---

### Typical Applications

| Domain | Adaptive Technique | Reason |
| --- | --- | --- |
| pH neutralization | Gain scheduling on pH or titration curve | Extreme nonlinearity |
| Winders and unwinders | Gain scheduling on roll diameter | Inertia changes with diameter |
| Heat exchangers | Scheduling on flow | Flow-dependent gain and dead time |
| Boilers | Scheduling on load | Dynamics vary with firing rate |
| Spherical or conical tanks | Scheduling on level | Variable area |
| Batch reactors | Auto-tuning, adaptive MPC | Changing recipes and exothermic behavior |
| Extruders and dryers | Rule-based or self-tuning | Product and ambient variation |
| Motion systems | Adaptive inertia and friction compensation | Payload changes |

---

**Conclusion**

Adaptive control gives a controller the ability to maintain performance as process dynamics change. For PLC-based systems the most practical technique is **gain scheduling**, supported by **auto-tuning** and rule-based tuners. Identification-based methods such as **self-tuning regulators** and **MRAC** offer greater flexibility but require persistent excitation, careful numerical implementation, and strong supervision. In every case, adaptation should be bounded, rate-limited, freezable, and supervised, should preserve bumpless behavior, and should operate inside independent protection layers.

**Related Topics**

- Gain scheduling design and interpolation strategies
- PID tuning methods (Ziegler–Nichols, Lambda, SIMC, IMC)
- Relay feedback auto-tuning
- Recursive least squares and system identification
- Model Reference Adaptive Control and Lyapunov stability
- Smith predictor and dead-time compensation
- Bumpless transfer and anti-windup
- Multiple-model adaptive control
- Adaptive and nonlinear Model Predictive Control
- Control loop performance monitoring and valve diagnostics
- Fuzzy logic control (IEC 61131-7)
- Extremum-seeking control
- Persistent excitation and experiment design
- Functional safety separation from advanced control