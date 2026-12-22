## Auto Tuning Features


### Prerequisites

Auto tuning builds on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller. Controller action must be verified before any tuning, manual or automatic.
- **Standard (ideal) PID form:**

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $K_c$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time.

- **First-order-plus-dead-time (FOPDT) model:** a three-parameter process description

$$G_p(s) = \frac{K_p\,e^{-\theta s}}{\tau s + 1}$$

where $K_p$ is process gain, $\tau$ is the time constant, and $\theta$ is the dead time.

- **Ultimate gain ($K_u$) and ultimate period ($P_u$):** the proportional gain at which a P-only closed loop oscillates with constant amplitude, and the period of that oscillation. The Ziegler–Nichols closed-loop rules convert them into PID settings (for example $K_c = 0.6\,K_u$, $T_i = P_u/2$, $T_d = P_u/8$).
- **Lambda (IMC) tuning:** a model-based method where the user chooses a closed-loop time constant $\lambda$. For a PI controller, $K_c = \dfrac{\tau}{K_p(\lambda+\theta)}$ and $T_i = \tau$.
- **Bumpless transfer:** switching controller modes without a sudden jump in OUT.
- **Anti-windup:** a mechanism that stops the integral term from accumulating while the output is saturated.

**Key Points**

- **Auto tuning** is a built-in routine that disturbs the loop in a controlled way, identifies process dynamics from the response, and calculates PID parameters automatically.
- It does not remove the need for sound instrumentation, correct controller action, and judgment about whether the result is acceptable.

---

### Concrete Example First

An operator presses an "Auto-Tune" button on a temperature loop. The sequence that follows is typical of many controllers:

1. The controller records the steady PV and OUT.
2. It drives OUT to two alternating levels around the current value (for example, ±5 %), switching whenever the PV crosses the setpoint.
3. The PV settles into a regular cycle. The controller measures the cycle period and amplitude over several cycles.
4. It calculates $K_u$ and $P_u$ from those measurements, applies a tuning rule, and writes the new $K_c$, $T_i$, and $T_d$ to the PID block.
5. It returns the loop to normal control and reports success or an error.

The operator never sets a gain, yet the loop receives tuned values. The rest of this section explains each step, the different methods products use, the configuration options that matter, and the ways auto tuning fails.

---

### Why Auto Tuning Exists

| Motivation | Explanation |
| --- | --- |
| Speed | A routine runs the test and calculation in minutes, where trial and error may take hours |
| Consistency | The same procedure produces repeatable results regardless of who runs it |
| Skill access | Technicians without deep control training obtain reasonable starting values |
| Scale | Plants with hundreds of loops need a practical way to tune them |
| Re-tuning | Retuning after process changes becomes a routine task |

[Inference] Auto tuning typically yields a *competent starting point* and not an optimal result. Many experienced engineers inspect and refine the output, especially on critical loops.

---

### Categories of Auto Tuning

```mermaid
flowchart TD
    A[Auto Tuning] --> B[On-demand or one-shot]
    A --> C[Continuous or adaptive]
    B --> B1[Relay feedback]
    B --> B2[Open-loop step test]
    B --> B3[Closed-loop setpoint or load response]
    B --> B4[Pulse or PRBS identification]
    C --> C1[Self-tuning regulator]
    C --> C2[Model reference adaptive control]
    C --> C3[Pattern recognition]
    C --> C4[Gain scheduling with tuned sets]
    A --> D[Software-assisted]
    D --> D1[Offline analysis of trend data]
    D --> D2[Vendor tuning tools and cloud services]
```

| Category | When it runs | Typical trigger | Typical use |
| --- | --- | --- | --- |
| One-shot (on-demand) | Once, when requested | Operator or program command | Commissioning, retuning after changes |
| Continuous or adaptive | Always or on detected degradation | Automatic | Processes whose dynamics drift or vary with load |
| Software-assisted | Offline | Engineer selects data | Analysis of historical or recorded response |

---

### Method 1: Relay Feedback (Åström–Hägglund)

#### Principle

The controller temporarily replaces its PID law with a **relay**: OUT switches between two values, $+d$ and $-d$ around a bias, depending on the sign of the error. Most self-regulating processes with enough phase lag settle into a **limit cycle**, a steady oscillation whose period and amplitude depend on the process.

The oscillation is easier to control than a P-only test at $K_u$, because the relay amplitude $d$ limits how far the PV swings. The loop does not approach instability uncontrolled.

#### Calculations

A describing-function approximation gives the ultimate gain from the relay amplitude $d$ and the PV oscillation amplitude $a$:

$$K_u \approx \frac{4d}{\pi\,a}$$

The period of the limit cycle approximates the ultimate period:

$$P_u \approx \text{measured limit-cycle period}$$

These values then feed a tuning rule such as Ziegler–Nichols or a more conservative variant. [Inference] The describing-function approximation is accurate only if the PV oscillation is close to sinusoidal, so the estimate degrades for strongly nonlinear or very dead-time-dominant processes.

#### Worked Example

A relay test uses $d = 5\ \%$ (OUT alternates between bias $+5\ \%$ and bias $-5\ \%$). The PV oscillates with amplitude $a = 1.5\ °C$ (half of the peak-to-peak swing) and a period of 80 s.

$$K_u = \frac{4 \times 5}{\pi \times 1.5} = \frac{20}{4.712} \approx 4.24\ \%/°C$$



$$P_u = 80\ \text{s}$$

Classic Ziegler–Nichols PID values:

$$K_c = 0.6 \times 4.24 \approx 2.55\ \%/°C$$



$$T_i = \frac{80}{2} = 40\ \text{s}$$



$$T_d = \frac{80}{8} = 10\ \text{s}$$

[Inference] Many products then apply a *less aggressive* rule than classic Ziegler–Nichols. Examples include reducing $K_c$ or lengthening $T_i$, because classic settings tend to produce overshoot.

#### Relay with Hysteresis

Noise near the switching point causes false switching. A **hysteresis band** $\pm\epsilon$ around the setpoint prevents the relay from toggling on small PV fluctuations. The hysteresis should exceed the noise amplitude but remain small compared with the expected oscillation amplitude $a$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="340" y="24" text-anchor="middle" font-weight="bold" font-size="15">Relay Feedback Limit Cycle (svg_diagram)</text>
<line x1="70" y1="150" x2="650" y2="150" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="640" y="142" text-anchor="end" fill="#000000">setpoint</text>
<polyline points="70,60 150,60 150,100 250,100 250,60 350,60 350,100 450,100 450,60 550,60 550,100 650,100" fill="none" stroke="#d93025" stroke-width="3" />
<text x="76" y="52" fill="#d93025">OUT (relay switches between two levels)</text>
<path d="M70,215 C110,215 140,260 200,255 C260,250 280,200 310,190 C360,175 390,255 430,255 C480,255 500,205 540,195 C580,185 610,250 650,252" fill="none" stroke="#1a73e8" stroke-width="3" />
<text x="76" y="280" fill="#1a73e8">PV (steady limit cycle)</text>
<line x1="150" y1="310" x2="350" y2="310" stroke="#188038" stroke-width="2" />
<text x="250" y="326" text-anchor="middle" fill="#188038">one period (P_u)</text>
</svg>

The illustration is schematic. It shows the typical shape and is not data from a real loop.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Oscillation amplitude is bounded by $d$ | Process still cycles for several periods |
| Needs no prior model | Accuracy relies on a near-sinusoidal PV |
| Fast for most loops | Fails or gives poor results for integrating processes with certain dynamics unless modified |
| Closed-loop, so the PV stays near the setpoint | Output must be able to move $\pm d$ without hitting limits |
| Gives a point on the frequency response directly | Slow processes can need long test times |

---

### Method 2: Open-Loop Step Test with Model Fitting

#### Principle

The controller holds OUT steady in Manual, applies a step to OUT, and records the PV response. It then fits an FOPDT model and applies a model-based tuning rule (Cohen–Coon, lambda, or a vendor rule).

#### Steps

1. Confirm that the process is steady.
2. Step OUT by a configured amount (for example 5–10 %).
3. Record PV at the sample rate until the response settles or a time limit expires.
4. Fit $K_p$, $\tau$, and $\theta$.
5. Compute settings.
6. Return to Auto and, if configured, validate.

#### Parameter Estimation

A simple two-point method uses the times to reach 28.3 % and 63.2 % of the final change:

$$\tau = 1.5\,(t_{63.2} - t_{28.3}), \qquad \theta = t_{63.2} - \tau$$

More robust routines fit the model by **least squares**, minimizing

$$J = \sum_{k=1}^{N}\left[PV_k - \widehat{PV}_k(K_p, \tau, \theta)\right]^2$$

over all recorded samples, which reduces sensitivity to noise compared with a two-point estimate.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Gives a physically meaningful model | Needs the loop in Manual (the process runs open loop) |
| Works well with lambda tuning | Any unrelated disturbance corrupts the fit |
| Minimal process disturbance for small steps | Slow processes need long, stable waiting periods |
| Same model can serve other design tools | Integrating and unstable processes need specialized handling |

---

### Method 3: Closed-Loop Response Identification

Some controllers identify the process from **normal operation** or from a deliberate small setpoint change while in Auto. The controller observes how PV responds to its own control actions and estimates a model.

- **Setpoint change method:** the controller makes a small setpoint step, records the closed-loop response, and back-calculates process dynamics using its knowledge of the current PID settings.
- **Load disturbance method:** the controller observes the recovery after a natural disturbance.
- **Noise-driven identification:** [Inference] some advanced systems estimate dynamics from the natural fluctuation in PV and OUT, though this requires sufficient excitation and suitable statistical methods.

| Advantages | Limitations |
| --- | --- |
| Loop stays in Auto | Requires a good model of the current controller |
| Minimal operator involvement | Poor excitation gives poor estimates |
| Suitable where open-loop tests are unsafe | Estimates depend on the existing tuning being at least stable |

---

### Method 4: Pulse and Pseudo-Random Excitation

Instead of a single step, the controller applies a **short pulse** or a **pseudo-random binary sequence (PRBS)** to OUT. The response then contains information over a range of frequencies.

- **Pulse test:** a brief step up followed by a step down. It limits the PV excursion, which matters for sensitive processes.
- **PRBS test:** OUT toggles between two levels at pseudo-random intervals. Statistical analysis (for example, correlation or least squares) extracts a model.

[Inference] These tests give richer data but usually need more sophisticated analysis software, so they appear more often in advanced tuning tools than in basic PLC function blocks.

---

### Method 5: Adaptive and Continuous Tuning

#### Principle

Adaptive tuning adjusts PID parameters **while the process runs**, in response to changing process behavior. It targets processes whose gain, time constant, or dead time vary with load, product, or time.

#### Common Approaches

| Approach | Idea |
| --- | --- |
| **Self-tuning regulator** | Continuously identifies a model (often by recursive least squares) and recomputes the controller from it |
| **Model reference adaptive control** | Adjusts parameters so the closed loop follows a chosen reference model |
| **Pattern recognition** | Watches the shape of the response to disturbances (overshoot, damping, period) and adjusts gains using rules |
| **Gain scheduling (pre-tuned sets)** | Switches among stored tuning sets according to an operating variable such as load or flow |

Recursive least squares estimation updates the parameter estimate $\hat{\theta}_k$ at each sample using:

$$\hat{\theta}_k = \hat{\theta}_{k-1} + K_k\left(y_k - \varphi_k^{T}\hat{\theta}_{k-1}\right)$$

where $y_k$ is the measured output, $\varphi_k$ is the regressor vector of past inputs and outputs, and $K_k$ is the estimator gain. The forgetting factor, a number slightly below 1, lets the estimator weight recent data more heavily.

#### Cautions

- Adaptive schemes need **persistent excitation**. A loop at steady state offers no information, so estimates can drift.
- Adaptation can **destabilize** a loop if the estimator locks onto a poor model. Most implementations restrict parameters to configured limits.
- Operators need visibility into what the adaptation is doing, otherwise troubleshooting becomes difficult.
- [Inference] Because adaptive tuning changes parameters during operation, many plants prefer gain scheduling with verified tuning sets for safety-critical loops.

---

### Typical Configuration Options

Most auto tuning features expose some or all of the following parameters. Names vary by vendor, so consult the product documentation.

| Option | Purpose | Typical considerations |
| --- | --- | --- |
| **Test amplitude** (relay $d$ or step size) | Controls how hard the process is disturbed | Large enough to exceed noise, small enough to stay safe and in the linear range |
| **Hysteresis / noise band** | Avoids false relay switching | Set above the noise amplitude |
| **Maximum test time / timeout** | Aborts a test that does not converge | Long enough for slow processes |
| **Number of cycles** | Cycles averaged for $P_u$ and $a$ | More cycles give better estimates but take longer |
| **Tuning rule or "response speed"** | Selects aggressive, normal, or conservative result | Conservative suits quality-sensitive loops |
| **Controller type** | P, PI, or PID result | Derivative is often omitted for noisy loops |
| **Output limits during test** | Keeps OUT inside safe bounds | Must be narrower than the process safety limits |
| **PV limits / abort limits** | Stops the test if PV drifts too far | Protects equipment and product |
| **Initial output / bias** | Operating point of the test | Choose the normal operating condition |
| **Direction (action)** | Direct or reverse | Must match the process |
| **Lambda or closed-loop speed** | Sets the closed-loop time constant | Applies to model-based rules |

---

### Prerequisites for a Successful Run

Auto tuning is only as good as the conditions of the test.

1. **Correct action and scaling.** Wrong action makes any test invalid.
2. **Steady process.** PV and OUT should be stable before the test starts.
3. **Healthy instruments.** The valve moves freely, the sensor is accurate, and noise is modest.
4. **Normal operating conditions.** Run the test near the typical load and setpoint.
5. **Stable disturbances.** Avoid batch additions, large load changes, or upstream upsets during the test.
6. **Safe limits.** Confirm abort limits and alarm settings before starting.
7. **Operator awareness.** Anyone who depends on the loop must know that a test is running.
8. **Backup of existing settings.** Record the current $K_c$, $T_i$, and $T_d$ so that the loop can be restored.

```mermaid
flowchart TD
    A[Start: loop to be tuned] --> B[Verify action, scaling, limits]
    B --> C[Record existing PID parameters]
    C --> D[Confirm steady process and safe abort limits]
    D --> E[Configure amplitude, hysteresis, timeout, tuning style]
    E --> F[Start auto tune]
    F --> G{Test completed within limits?}
    G -- No --> H[Review error code, fix cause, restore old settings]
    H --> D
    G -- Yes --> I[Inspect new settings and test trend]
    I --> J{Settings reasonable?}
    J -- No --> K[Adjust manually or repeat with different options]
    K --> F
    J -- Yes --> L[Validate with SP step and load disturbance]
    L --> M[Document settings and trends]
```

---

### Auto Tuning State Machine

A typical relay-based routine can be described as a sequence of states.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Settling: Start command
    Settling --> RelayTest: PV and OUT steady
    Settling --> Aborted: Timeout or limit exceeded
    RelayTest --> Calculating: Enough stable cycles collected
    RelayTest --> Aborted: Timeout, limit exceeded, or too noisy
    Calculating --> Applying: Parameters valid
    Calculating --> Failed: Parameters invalid
    Applying --> Idle: New settings written, mode restored
    Aborted --> Idle: Old settings restored
    Failed --> Idle: Old settings restored
```

The states matter for PLC implementation, because a robust routine needs defined exits for every failure case, with the original parameters and mode restored on abort.

---

### Structured Text Implementation: Relay Auto-Tune Core

The following IEC 61131-3 function block implements a simplified relay feedback test. It measures the PV amplitude and period over several cycles, then computes $K_u$ and $P_u$ and conservative PID settings. It is a teaching example. A production version also needs noise filtering, abort handling tied to process alarms, operator confirmation, and a record of the values applied.

```pascal
FUNCTION_BLOCK FB_RelayAutoTune
VAR_INPUT
    Start       : BOOL;     // rising edge starts the test
    Abort       : BOOL;     // TRUE aborts immediately
    PV          : REAL;     // process variable, engineering units
    SP          : REAL;     // setpoint, engineering units
    Bias        : REAL;     // steady output before the test, %
    RelayAmp    : REAL;     // relay amplitude d, % (> 0)
    Hysteresis  : REAL;     // switching band, engineering units (> 0)
    CyclesNeeded: INT;      // cycles to average (e.g. 4)
    Ts          : REAL;     // scan time, seconds (> 0)
    MaxTime     : REAL;     // maximum test time, seconds
    OutMin      : REAL;     // output low limit, %
    OutMax      : REAL;     // output high limit, %
    ReverseActing : BOOL;   // TRUE if raising OUT raises PV
END_VAR
VAR_OUTPUT
    OUT         : REAL;     // output to drive during the test
    Active      : BOOL;
    Done        : BOOL;
    Fault       : BOOL;
    Ku          : REAL;
    Pu          : REAL;
    Kc          : REAL;
    Ti          : REAL;
    Td          : REAL;
END_VAR
VAR
    rStart      : R_TRIG;
    relayHigh   : BOOL;
    elapsed     : REAL;
    sinceCross  : REAL;
    pvMax       : REAL;
    pvMin       : REAL;
    ampSum      : REAL;
    periodSum   : REAL;
    cycleCount  : INT;
    lastPVAbove : BOOL;
    pvAbove     : BOOL;
    firstCross  : BOOL;
    avgAmp      : REAL;
    outHigh     : REAL;
    outLow      : REAL;
END_VAR

rStart(CLK := Start);

// Abort handling: caller restores the old PID settings and mode
IF Abort THEN
    Active := FALSE;
    Fault  := TRUE;
    OUT    := Bias;
    RETURN;
END_IF;

// Start of test
IF rStart.Q AND NOT Active THEN
    IF (RelayAmp <= 0.0) OR (Hysteresis <= 0.0) OR (Ts <= 0.0) OR (CyclesNeeded < 2) THEN
        Fault := TRUE;
        RETURN;
    END_IF;
    Active := TRUE;
    Done := FALSE;
    Fault := FALSE;
    elapsed := 0.0;
    sinceCross := 0.0;
    cycleCount := 0;
    ampSum := 0.0;
    periodSum := 0.0;
    pvMax := PV;
    pvMin := PV;
    firstCross := TRUE;
    relayHigh := TRUE;
    lastPVAbove := PV > SP;
END_IF;

IF NOT Active THEN
    RETURN;
END_IF;

elapsed := elapsed + Ts;
sinceCross := sinceCross + Ts;

IF elapsed > MaxTime THEN
    Active := FALSE;
    Fault := TRUE;
    OUT := Bias;
    RETURN;
END_IF;

// Output levels, clamped to limits
outHigh := LIMIT(OutMin, Bias + RelayAmp, OutMax);
outLow  := LIMIT(OutMin, Bias - RelayAmp, OutMax);

// Relay switching with hysteresis.
// For a reverse-acting loop: PV below (SP - hysteresis) -> output high
//                            PV above (SP + hysteresis) -> output low
IF ReverseActing THEN
    IF relayHigh AND (PV > SP + Hysteresis) THEN
        relayHigh := FALSE;
    ELSIF (NOT relayHigh) AND (PV < SP - Hysteresis) THEN
        relayHigh := TRUE;
    END_IF;
ELSE
    IF relayHigh AND (PV < SP - Hysteresis) THEN
        relayHigh := FALSE;
    ELSIF (NOT relayHigh) AND (PV > SP + Hysteresis) THEN
        relayHigh := TRUE;
    END_IF;
END_IF;

IF relayHigh THEN
    OUT := outHigh;
ELSE
    OUT := outLow;
END_IF;

// Track extremes of PV over the current cycle
IF PV > pvMax THEN pvMax := PV; END_IF;
IF PV < pvMin THEN pvMin := PV; END_IF;

// Detect upward crossings of SP to measure period and amplitude
pvAbove := PV > SP;
IF pvAbove AND (NOT lastPVAbove) THEN
    IF firstCross THEN
        firstCross := FALSE;           // discard the first partial cycle
    ELSE
        periodSum := periodSum + sinceCross;
        ampSum := ampSum + (pvMax - pvMin) / 2.0;
        cycleCount := cycleCount + 1;
    END_IF;
    sinceCross := 0.0;
    pvMax := PV;
    pvMin := PV;
END_IF;
lastPVAbove := pvAbove;

// Finish after enough cycles
IF cycleCount >= CyclesNeeded THEN
    Pu := periodSum / INT_TO_REAL(cycleCount);
    avgAmp := ampSum / INT_TO_REAL(cycleCount);
    IF (avgAmp > 0.0) AND (Pu > 0.0) THEN
        Ku := 4.0 * RelayAmp / (3.14159265 * avgAmp);
        // Conservative settings: lower gain than classic Ziegler-Nichols
        Kc := 0.33 * Ku;
        Ti := 0.5 * Pu;
        Td := 0.125 * Pu;
        Done := TRUE;
        Fault := FALSE;
    ELSE
        Fault := TRUE;
    END_IF;
    Active := FALSE;
    OUT := Bias;
END_IF;

END_FUNCTION_BLOCK
```

**Usage Notes**

- The function block only **computes** and drives the test output. The calling program must switch the PID block to Manual (or output override) during the test, store the old settings, and write `Kc`, `Ti`, and `Td` only after the operator accepts them.
- The `0.33 * Ku` gain is a deliberately conservative choice. [Unverified] Different references use different multipliers, and the best choice depends on the process.
- The amplitude estimate uses the half peak-to-peak value of each cycle. This approximates the sinusoidal amplitude in the describing-function formula.
- Valve stiction, noise, and large dead time can distort the measured cycles. Check that consecutive periods and amplitudes agree within a reasonable tolerance before accepting the result.
- Time units (seconds versus minutes) must match what the target PID block expects.

---

### Vendor Implementations

[Unverified] The descriptions below are recalled from vendor documentation and can differ by product, firmware, and software version. Confirm every detail in the current manual before relying on it.

| Platform | Typical auto tuning feature |
| --- | --- |
| Siemens TIA Portal PID_Compact and PID_3Step | Includes a "pretuning" routine (a step-based identification) and a "fine tuning" routine (a relay-style oscillation test), started from the commissioning editor or by a block input |
| Rockwell Logix | Autotune is available in the PIDE function block (a built-in tune routine) and in dedicated tuning software tools |
| Rockwell PlantPAx and Process libraries | Loop tuning tools and library blocks that support autotune routines |
| CODESYS and IEC-library PID blocks | Some libraries include auto-tune blocks, while others offer only the PID itself |
| Omron, Mitsubishi, and Schneider temperature controllers | Common "AT" (autotune) function, often relay-based with a selectable tuning style |
| Standalone temperature and process controllers | One-button auto-tune, sometimes with a "self-tune" continuous mode |

**Siemens-style two-stage pattern.** A pretuning stage estimates the process with a step and sets initial parameters. A fine-tuning stage uses an oscillation test around the setpoint to refine them. [Inference] Splitting the routine in two reduces risk, because the first stage gives a safe starting tune before the more disruptive second stage runs.

---

### Evaluating the Result

Do not accept auto tuned values blindly. Check them.

#### Quick Sanity Checks

| Check | What to look for |
| --- | --- |
| Magnitude | $K_c$, $T_i$, $T_d$ are plausible for the loop type |
| Time relationships | $T_i$ is comparable to the process time constant or oscillation period, and $T_d$ is a fraction of $T_i$ |
| Signs and action | The result is consistent with the loop's controller action |
| Repeatability | Two runs give similar values |
| Limits | No parameter sits at a configured minimum or maximum |

#### Validation Tests

1. Apply a **small setpoint step** and record the response.
2. Apply or observe a **load disturbance**.
3. Check **overshoot**, **settling time**, and OUT activity.
4. Test at the **low and high ends** of the operating range.
5. Check **OUT** for excessive noise or valve chatter.

#### Typical Acceptance Criteria

[Unverified] The numbers below are common but arbitrary, and each plant sets its own.

| Metric | Example criterion |
| --- | --- |
| Overshoot on setpoint step | Under 10–20 % of the step |
| Settling | Within a few multiples of the process time constant |
| OUT movement | No continuous rapid cycling at steady state |
| Robustness | Loop remains stable when gain is raised by about 50 % in a test |

---

### Common Failure Modes

| Symptom or error | Likely cause | Remedy |
| --- | --- | --- |
| Test never completes (timeout) | Process too slow, relay amplitude too small, or no oscillation reached | Increase amplitude carefully, lengthen timeout, or use a step-based method |
| Erratic or inconsistent cycles | Noise, too small hysteresis, or disturbances | Increase hysteresis, filter PV, repeat when the process is quiet |
| Very large result for $K_c$ | Small measured amplitude from noise or a sticking valve | Check instruments, reject the result |
| Results change run to run | Nonlinear process, stiction, or load changes | Fix mechanical issues, test at fixed conditions |
| Limit cycle remains after tuning | Valve stiction or backlash | Repair the valve, because tuning cannot fix it |
| Output saturates during the test | Amplitude exceeds available range | Lower amplitude or move the operating point |
| Test completes but loop oscillates | Aggressive tuning style, dead-time-dominant process, or model error | Select a conservative style or detune manually |
| Result seems backward | Wrong action | Verify action and repeat |
| Integrating process gives unusable result | Method assumes self-regulation | Use a routine designed for integrating processes |

---

### Limitations of Auto Tuning

- **Process disturbance.** The loop moves during the test, which may be unacceptable for sensitive or hazardous processes.
- **Wrong or hidden assumptions.** Each method presumes a certain process type, usually self-regulating and approximately linear.
- **Poor handling of nonlinearity.** The result represents the process at the test operating point only.
- **Noise sensitivity.** Noise corrupts amplitude and period measurements.
- **Stiction and backlash.** These produce cycles unrelated to true process dynamics.
- **Large dead time.** Standard rules can give oscillatory results when $\theta/\tau$ is large.
- **No knowledge of goals.** The routine does not know whether the plant values speed, smoothness, or minimal valve wear, so it applies a generic compromise.
- **Interacting loops.** Tuning one loop in isolation may upset or be upset by its neighbors.
- **False confidence.** A completed test is not the same as a good result.

---

### Best Practices

1. **Verify action, scaling, and instruments first.**
2. **Back up existing parameters** before running any test.
3. **Run the test at a representative operating point** and under typical load.
4. **Choose conservative tuning styles** for quality-critical or safety-related loops.
5. **Set abort limits** on PV and OUT so the test cannot damage the process.
6. **Tell operators** before a test begins and confirm that the loop can be disturbed.
7. **Inspect the trend and the resulting parameters** before accepting them.
8. **Validate with setpoint and load disturbances.**
9. **Add setpoint weighting or ramping** if overshoot on setpoint changes is a concern.
10. **Document** the method, options, results, and trends.
11. **Re-run** after any change in valve, sensor, pump, or process conditions.
12. **Use gain scheduling or adaptive features carefully**, with limits and visibility.

---

### Worked Case: Auto Tuning a Heater Loop

A reverse acting temperature loop on an electrically heated tank. All values are illustrative.

**Step 1. Prepare.** Action verified. Heater output limits 0–100 %. Existing settings recorded: $K_c = 1.0$, $T_i = 120\ \text{s}$, $T_d = 0$. Steady PV at 60 °C, OUT about 38 %.

**Step 2. Configure.**

| Option | Value |
| --- | --- |
| Relay amplitude $d$ | 5 % |
| Hysteresis | 0.2 °C |
| Cycles to average | 4 |
| Maximum time | 30 min |
| Abort limit | PV above 75 °C |
| Tuning style | Conservative |

**Step 3. Run.** The test measures (illustrative):

| Cycle | Amplitude (°C) | Period (s) |
| --- | --- | --- |
| 1 | 1.55 | 118 |
| 2 | 1.50 | 120 |
| 3 | 1.52 | 121 |
| 4 | 1.51 | 119 |

Averages: $a \approx 1.52\ °C$, $P_u \approx 119.5\ \text{s}$.

**Step 4. Calculate.**

$$K_u = \frac{4 \times 5}{\pi \times 1.52} = \frac{20}{4.775} \approx 4.19\ \%/°C$$

With conservative multipliers ($K_c = 0.33\,K_u$, $T_i = 0.5\,P_u$, $T_d = 0.125\,P_u$):

$$K_c \approx 1.38\ \%/°C$$



$$T_i \approx 59.8\ \text{s}$$



$$T_d \approx 14.9\ \text{s}$$

**Step 5. Review.** The cycles agree closely, so the identification looks trustworthy. The new $T_i$ is half the old value, and $K_c$ is 38 % higher. The derivative time of about 15 s is likely to amplify noise, so the team sets $T_d = 5\ \text{s}$ and adds a PV filter.

**Step 6. Validate (illustrative results).**

| Test | Old settings | New settings |
| --- | --- | --- |
| 5 °C setpoint step: overshoot | About 25 % (slow integral oscillation) | About 8 % |
| Settling time | About 14 min | About 5 min |
| Load disturbance recovery | About 12 min | About 4 min |
| OUT activity | Smooth | Smooth, small noise |

**Step 7. Document.** Final settings, test trends, and the method are recorded, and the old settings are kept for restoration.

---

### Common Pitfalls

- **Running auto tune with wrong controller action.** The test then produces meaningless output.
- **Skipping the check of the result.** A completed routine does not guarantee good tuning.
- **Tuning with an unsteady process.** A drifting PV corrupts the measurement.
- **Using too small a relay amplitude.** The PV oscillation then sinks into the noise.
- **Using too large a relay amplitude.** The process may leave its linear range or hit a safety limit.
- **Ignoring stiction.** Auto tuning will measure the valve and not the process.
- **Forgetting to restore the mode.** The loop is left in Manual or in a test state after an abort.
- **Mixing units.** A routine working in seconds can write to a block expecting minutes.
- **Accepting derivative blindly.** Auto-generated $T_d$ values often need reduction or a filter.
- **Applying one tuning to a nonlinear process everywhere.** Retest at other operating points.
- **Leaving adaptive tuning unmonitored.** Parameters can drift to unsafe values without limits and visibility.
- **Assuming auto tuning handles integrating processes.** Many routines are written for self-regulating processes only, so check the product documentation.

---

### Checkpoints

**Checkpoint 1.** A relay test uses $d = 4\ \%$ and measures a PV amplitude of $a = 2.0$ units with a period of 50 s. What are $K_u$ and $P_u$, and what are the classic Ziegler–Nichols PID settings?

*Answer:* $K_u = \dfrac{4 \times 4}{\pi \times 2.0} \approx 2.55$ and $P_u = 50\ \text{s}$. $K_c = 0.6 \times 2.55 \approx 1.53$, $T_i = 25\ \text{s}$, $T_d = 6.25\ \text{s}$.

**Checkpoint 2.** Why does a relay test usually carry less risk than a Ziegler–Nichols test that raises $K_c$ until sustained oscillation?

*Answer:* The relay amplitude $d$ limits how far OUT moves, so the PV swing stays bounded, and the process is never pushed gradually to the edge of instability by repeated gain increases.

**Checkpoint 3.** The measured periods in four consecutive relay cycles are 80 s, 120 s, 70 s, and 140 s. Should the result be trusted?

*Answer:* No. The large variation suggests noise, stiction, disturbances, or nonlinearity. The cause should be investigated and the test repeated.

**Checkpoint 4.** What is the purpose of the hysteresis band in a relay test?

*Answer:* It stops the relay from switching on small noise fluctuations near the setpoint, so each switch corresponds to a true crossing of the process response.

**Checkpoint 5.** Name two reasons to restore the original PID parameters after an auto tune run.

*Answer:* The test aborted or failed, leaving the loop in an invalid state, and the new settings failed the validation tests. Keeping a backup also allows quick recovery if an operator rejects the result.

**Checkpoint 6.** Why can continuous (adaptive) tuning be riskier than one-shot auto tuning?

*Answer:* Parameters change during normal operation, an estimator can lock onto a poor model when excitation is weak, and the changes may go unnoticed. Parameter limits and operator visibility reduce the risk.

**Checkpoint 7.** A loop shows constant flat-topped cycling at steady state, and an auto tune run then returns an extremely large $K_c$. What should be suspected?

*Answer:* Valve stiction or backlash. The cycle reflects the valve behavior and not the process dynamics, so the calculated gain is unreliable.

**Checkpoint 8.** What does a two-stage routine (pretune then fine tune) gain over a single test?

*Answer:* [Inference] The first stage produces a safe initial tune from a mild test, which makes the second, more disruptive oscillation test safer and more reliable.

---

**Conclusion**

Auto tuning features automate the experiment-and-calculate cycle that a technician would otherwise do by hand. Relay feedback, open-loop step identification, closed-loop response analysis, pulse or random excitation, and adaptive schemes all aim to extract process dynamics and convert them into PID settings. Success depends on correct action and scaling, healthy instruments, a steady process, sensible test options, and a critical review of the outcome. Treat the result as a well-informed starting point, validate it with setpoint and load disturbances, and document it.

**Next Steps**

- Relay feedback theory and the describing-function method
- FOPDT and higher-order model identification from noisy data
- Recursive least squares and adaptive control in depth
- Gain scheduling design and bumpless switching of tuning sets
- Vendor-specific auto tune configuration and error codes
- Tuning integrating and unstable processes
- Setpoint weighting and two-degree-of-freedom PID
- Loop performance monitoring and automatic retuning triggers
- Valve diagnostics: stiction, backlash, and their detection
- Model predictive control as the next step beyond PID