## Gain Scheduling

Gain scheduling is a feedback control technique in which the PID controller parameters ($K_p$, $T_i$, $T_d$) are changed automatically according to a measured **scheduling variable** that tracks the operating condition of the process. It lets a single PID loop control a nonlinear or time-varying process across its whole operating range without compromising stability at one end or sluggishness at the other.

In a PLC, a gain scheduler is typically a lookup table (or a function) that maps a scheduling variable such as flow, load, speed, or valve position to a set of tuning parameters. Those parameters are written to a PID block every scan or on a slower update interval.

---

### Refresher: The PID Controller and Process Models

A **PID controller** computes a control output $u$ from the error $e = SP - PV$ (setpoint minus process variable) using proportional, integral, and derivative actions. In the standard (ISA/"ideal") form:

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

Here $K_p$ is the proportional gain, $T_i$ the integral time, and $T_d$ the derivative time.

A **First-Order-Plus-Dead-Time (FOPDT)** model approximates many industrial processes around one operating point:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

where $K$ is the process gain, $\tau$ the time constant, and $\theta$ the dead time. The ratio $\theta/\tau$ largely determines how aggressively a loop can be tuned.

A PID loop tuned at one operating point is optimal only for the $K$, $\tau$, and $\theta$ at that point. If these parameters change with the operating point, a fixed tuning is either too aggressive somewhere (oscillation, instability) or too sluggish somewhere else.

---

### Why Gain Scheduling Is Needed

Many real processes are nonlinear, so their linearized dynamics depend on the operating point.

| Source of Variation | Physical Cause | Parameter Affected | Typical Scheduling Variable |
| --- | --- | --- | --- |
| Valve characteristic | Equal-percentage valve: incremental gain $\propto$ flow | $K$ | Valve position or flow |
| Heat exchanger | Outlet temperature rise $\propto 1/F$; transport delay $\propto 1/F$ | $K$, $\tau$, $\theta$ | Process flow rate |
| Variable-geometry tanks | Cone, sphere, or horizontal cylinder: area varies with level | $K$ (level gain $\propto 1/A(h)$) | Level |
| pH neutralization | Highly nonlinear titration curve | $K$ (orders of magnitude) | pH or reagent demand |
| Drives and motion | Inertia or load varies with position or payload | $K$, $\tau$ | Speed, position, load |
| Boilers and furnaces | Dynamics change with firing rate | $K$, $\theta$ | Firing rate or load |
| Pressure control | Gas volume and compressibility vary | $K$, $\tau$ | Pressure or flow |

For an equal-percentage valve with rangeability $R$ and fractional stem position $x$, the flow is

$$Q = Q_{max}R^{\,x-1} \quad\Rightarrow\quad \frac{dQ}{dx} = Q\ln R$$

so the valve gain grows in proportion to flow. A fixed-gain loop therefore has a loop gain that rises with load.

---

### Core Concept and Mathematical Formulation

Gain scheduling treats the nonlinear process as a family of linear models indexed by the scheduling variable $\sigma$:

$$G(s;\sigma) = \frac{K(\sigma)\,e^{-\theta(\sigma)s}}{\tau(\sigma)s + 1}$$

A PID controller is designed for each fixed $\sigma_i$. The controller parameters become functions of $\sigma$:

$$K_p = K_p(\sigma),\qquad T_i = T_i(\sigma),\qquad T_d = T_d(\sigma)$$

Between design points, linear interpolation is common. For $\sigma_i \le \sigma \le \sigma_{i+1}$:

$$K_p(\sigma) = K_{p,i} + \frac{\sigma - \sigma_i}{\sigma_{i+1} - \sigma_i}\left(K_{p,i+1} - K_{p,i}\right)$$

The same formula applies to $T_i$ and $T_d$.

**Open-loop nature.** Gain scheduling is *open-loop adaptation*. The parameters are looked up from a pre-computed table; the controller does not learn or re-identify the process online. This makes it simple, predictable, and well suited to PLCs, but it only works as well as the table.

**Scheduled control law (integral in accumulation form).** When the gains change in time, how the integral term is formed matters. The recommended form accumulates the *scaled* error so that the integral contribution has the physical units of the controller output:

$$u(t) = K_p(\sigma)\,e(t) + \int_0^t \frac{K_p(\sigma(\tau))}{T_i(\sigma(\tau))}\,e(\tau)\,d\tau - K_p(\sigma)\,T_d(\sigma)\,\frac{dy_f}{dt}$$

where $y_f$ is the filtered process variable (derivative on measurement). The discrete implementation of the integral term is

$$I_k = I_{k-1} + \frac{K_p(\sigma_k)\,T_s}{T_i(\sigma_k)}\,e_k$$

with sample time $T_s$. Because $I_{k-1}$ is stored in output units, a change in $K_p$ or $T_i$ affects only *future* increments and does not cause a jump in the output.

The alternative form, $I_k = \frac{K_p}{T_i}\sum e_j T_s$, multiplies the whole error history by the current gain. When $K_p/T_i$ changes, the integral term jumps instantly, which produces a bump in the output (see the transition handling section).

---

### Gain Scheduler Architecture

```mermaid
flowchart LR
    SV["Scheduling Variable (flow, load, speed, level)"] --> F["Filter / Validity Check"]
    F --> LUT["Gain Table or Function"]
    LUT --> RL["Parameter Smoothing / Rate Limit"]
    RL --> PID["PID Block"]
    SP["Setpoint"] --> PID
    PV["Process Variable"] --> PID
    PID --> OUT["Control Output"]
    OUT --> PROC["Nonlinear Process"]
    PROC --> PV
    PROC -. "operating condition" .-> SV
```

The scheduling path (top) is *outside* the feedback loop. The loop gain does not feed back to the scheduler, which is why gain scheduling is called open-loop adaptation.

---

### Selecting the Scheduling Variable

The choice of scheduling variable determines whether the scheme works.

**Selection criteria**

- **Correlated with the dynamics.** The process $K$, $\tau$, and $\theta$ must change in a repeatable way with $\sigma$.
- **Measurable.** It should be available from a reliable instrument or computed signal.
- **Slowly varying relative to the loop.** A common rule of thumb is that $\sigma$ should change much more slowly than the closed-loop response time. Fast changes can invalidate the "frozen-parameter" assumption behind the design. This is a design heuristic rather than a guarantee, and its adequacy depends on the process.
- **Not strongly affected by the loop's own output.** If $\sigma$ is the controlled variable itself (for example scheduling on PV), the scheme becomes a nonlinear feedback loop. This can work, but it needs more careful stability analysis.
- **Smooth and noise-free enough.** Raw noisy signals cause the gains to jitter, so filter them.

**Common choices**

| Scheduling Variable | Used For |
| --- | --- |
| Process flow (feedforward-like measurement) | Heat exchangers, mixing, blending |
| Setpoint | When the operating point is dictated by the setpoint |
| PV | Level in non-prismatic tanks, pH |
| Controller output (valve position) | Compensating valve characteristics |
| Load or production rate | Boilers, furnaces, kilns |
| Speed or position | Motion and drive control |
| Mode or recipe step | Batch processes with discrete phases |

---

### Scheduling Strategies

**1. Stepwise (piecewise-constant) scheduling.** The operating range is divided into bands, each with its own fixed parameter set. It is simple and easy to audit, but parameters jump at band boundaries. Use **hysteresis** at each boundary to avoid chattering when $\sigma$ hovers near the threshold.

**2. Linear interpolation.** Parameters vary continuously between breakpoints. It is the most common approach in PLCs because it gives smooth transitions with modest code and memory.

**3. Curve-fit or analytic functions.** Parameters follow a formula such as $K_p = a\,\sigma + b$ or $K_p \propto \sigma$, derived from first principles. This gives smooth, compact schedules but requires a trustworthy model.

**4. Logarithmic interpolation.** When a gain spans decades (for example pH control), interpolating $\ln K_p$ instead of $K_p$ distributes the change more evenly across the range.

**5. Multiple-model blending.** The outputs of several fixed controllers are weighted according to $\sigma$. This is more complex and is used when switching parameter sets alone is not smooth enough.

**6. Nonlinearity compensation (related, not identical).** A static inverse of the nonlinearity (for example a linearizing characterizer for a valve or tank) is placed in the loop so the PID sees a roughly linear process. This is often combined with, or used instead of, gain scheduling.

---

### Design Procedure

1. **Define the operating envelope.** Determine the range of the scheduling variable the process will see, including startup and shutdown.
2. **Choose operating points.** Select breakpoints, concentrating them where the dynamics change fastest. As a practical heuristic, 3 to 8 breakpoints suffice for many loops.
3. **Identify the process at each point.** Run open-loop step tests (bump tests) at each operating point, holding $\sigma$ steady, and fit an FOPDT model to get $K_i$, $\tau_i$, $\theta_i$.
4. **Tune a controller at each point.** Apply a tuning rule (next section) to each model.
5. **Check trends.** Plot $K_p$, $T_i$, and $T_d$ versus $\sigma$. The curves should be smooth and monotonic. A zig-zag usually indicates a bad test, not a real process feature.
6. **Choose the interpolation method** and add hysteresis or smoothing as needed.
7. **Implement in the PLC** with validation, limits, and fallback behavior.
8. **Verify at and between breakpoints** with setpoint and disturbance tests, then adjust the table.

---

### Tuning Rules at Each Operating Point

Any standard FOPDT-based rule may be used per operating point. Two common ones follow.

**Lambda (IMC-based) tuning for a PI controller**

$$K_p = \frac{\tau}{K(\lambda + \theta)},\qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant. A frequent starting choice is $\lambda \ge \theta$. Choosing $\lambda$ proportional to $\theta$ across the range keeps closed-loop speed consistent relative to the process dynamics.

**SIMC rule for a PI controller**

$$K_p = \frac{1}{K}\,\frac{\tau}{\tau_c + \theta},\qquad T_i = \min\{\tau,\; 4(\tau_c + \theta)\}$$

where $\tau_c$ is the closed-loop time constant (a typical starting value is $\tau_c = \theta$).

**Why scheduling helps in these formulas.** If $K$ falls as $\sigma$ rises, the formulas push $K_p$ up in proportion. A single fixed $K_p$ cannot satisfy both ends of the range.

---

### Worked Example: Heat Exchanger Outlet Temperature

**Scenario.** A shell-and-tube heat exchanger heats a process stream with steam. The PID loop (TIC-101) manipulates the steam valve to control outlet temperature. The process flow (FT-101, in % of range) varies widely.

**Process behavior.** From an energy balance, the steady-state temperature rise per unit of heat input scales as $1/F$, so the process gain $K \propto 1/F$. Residence time also scales as $1/F$, so $\tau \propto 1/F$ and $\theta \propto 1/F$. Under Lambda tuning with $\lambda = \theta$:

$$K_p = \frac{\tau}{K\cdot 2\theta} \propto F,\qquad T_i = \tau \propto \frac{1}{F}$$

**Identified models and resulting PI tuning** (values are idealized and illustrative; real exchangers deviate from perfect $1/F$ scaling):

| Flow $\sigma$ (%) | $K$ (%PV/%CO) | $\tau$ (s) | $\theta$ (s) | $K_p$ | $T_i$ (s) |
| --- | --- | --- | --- | --- | --- |
| 10 | 10.0 | 150 | 30 | 0.250 | 150 |
| 25 | 4.0 | 60 | 12 | 0.625 | 60 |
| 50 | 2.0 | 30 | 6 | 1.250 | 30 |
| 75 | 1.333 | 20 | 4 | 1.875 | 20 |
| 100 | 1.0 | 15 | 3 | 2.500 | 15 |

A fixed controller tuned at 50% flow ($K_p = 1.25$, $T_i = 30$ s) would be about five times too aggressive at 10% flow (risking oscillation) and about half as aggressive as needed at 100% flow (poor disturbance rejection).

**Schedule shape.**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 320" width="540" height="320" font-family="sans-serif" font-size="12">
<text x="270" y="22" text-anchor="middle" font-size="14" fill="currentColor">Kp versus Flow Schedule (svg_diagram)</text>
<line x1="60" y1="250" x2="490" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="40" stroke="currentColor" stroke-width="1.5" />
<text x="275" y="290" text-anchor="middle" fill="currentColor">Scheduling variable: process flow (%)</text>
<text x="18" y="145" text-anchor="middle" fill="currentColor" transform="rotate(-90 18 145)">Proportional gain Kp</text>
<text x="102" y="266" text-anchor="middle" fill="currentColor">10</text>
<text x="165" y="266" text-anchor="middle" fill="currentColor">25</text>
<text x="270" y="266" text-anchor="middle" fill="currentColor">50</text>
<text x="375" y="266" text-anchor="middle" fill="currentColor">75</text>
<text x="480" y="266" text-anchor="middle" fill="currentColor">100</text>
<text x="52" y="254" text-anchor="end" fill="currentColor">0</text>
<text x="52" y="204" text-anchor="end" fill="currentColor">0.5</text>
<text x="52" y="154" text-anchor="end" fill="currentColor">1.25</text>
<text x="52" y="54" text-anchor="end" fill="currentColor">2.5</text>
<polyline points="60,230 102,230 165,200 270,150 375,100 480,50" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M60,230 H165 V200 H270 V150 H375 V100 H480 V50" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<circle cx="102" cy="230" r="4" fill="currentColor" />
<circle cx="165" cy="200" r="4" fill="currentColor" />
<circle cx="270" cy="150" r="4" fill="currentColor" />
<circle cx="375" cy="100" r="4" fill="currentColor" />
<circle cx="480" cy="50" r="4" fill="currentColor" />
<line x1="80" y1="56" x2="110" y2="56" stroke="currentColor" stroke-width="2" />
<text x="116" y="60" fill="currentColor">Linear interpolation</text>
<line x1="80" y1="76" x2="110" y2="76" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="116" y="80" fill="currentColor">Stepwise (hold)</text>
</svg>

The solid line is the interpolated schedule. The dashed line is the stepwise version, which jumps at each breakpoint. Dots mark the tested operating points.

---

### IEC 61131-3 Structured Text Implementation

The following vendor-neutral Structured Text (ST) implementation has three parts: a parameter table type, a scheduler function block, and a PID function block that accumulates its integral in output units. Syntax details (such as array initialization) vary slightly between IEC 61131-3 runtimes, so confirm against your platform's manual.

**Parameter table type**

```iecst
TYPE ST_SchedPoint :
STRUCT
    rSigma : REAL;  // Breakpoint of scheduling variable (e.g., % flow)
    rKp    : REAL;  // Proportional gain (%CO per %PV)
    rTi    : REAL;  // Integral time (s)
    rTd    : REAL;  // Derivative time (s); 0.0 disables derivative
END_STRUCT
END_TYPE
```

**Gain scheduler function block**

```iecst
FUNCTION_BLOCK FB_GainScheduler
VAR_INPUT
    rSigma       : REAL;          // Scheduling variable (filtered)
    iCount       : INT;           // Number of valid table rows (2..8)
    bInterpolate : BOOL := TRUE;  // TRUE = linear interpolation, FALSE = stepwise
END_VAR
VAR_IN_OUT
    aTable : ARRAY[0..7] OF ST_SchedPoint;
END_VAR
VAR_OUTPUT
    rKp         : REAL;
    rTi         : REAL;
    rTd         : REAL;
    iSegment    : INT;
    bTableValid : BOOL;
END_VAR
VAR
    i     : INT;
    iRow  : INT;
    rSig  : REAL;
    rSpan : REAL;
    rFrac : REAL;
END_VAR

// 1. Validate table: 2..8 rows, strictly ascending breakpoints
bTableValid := (iCount >= 2) AND (iCount <= 8);
IF bTableValid THEN
    FOR i := 1 TO iCount - 1 DO
        IF aTable[i].rSigma <= aTable[i-1].rSigma THEN
            bTableValid := FALSE;
        END_IF
    END_FOR
END_IF
IF NOT bTableValid THEN
    RETURN;  // Caller must alarm and apply a safe fallback tuning
END_IF

// 2. Clamp the scheduling variable to the table range
rSig := LIMIT(aTable[0].rSigma, rSigma, aTable[iCount-1].rSigma);

// 3. Locate the segment [i, i+1] containing rSig
iSegment := 0;
FOR i := 0 TO iCount - 2 DO
    IF rSig >= aTable[i].rSigma THEN
        iSegment := i;
    END_IF
END_FOR

// 4. Evaluate
IF bInterpolate THEN
    rSpan := aTable[iSegment+1].rSigma - aTable[iSegment].rSigma;
    rFrac := (rSig - aTable[iSegment].rSigma) / rSpan;
    rKp := aTable[iSegment].rKp + rFrac * (aTable[iSegment+1].rKp - aTable[iSegment].rKp);
    rTi := aTable[iSegment].rTi + rFrac * (aTable[iSegment+1].rTi - aTable[iSegment].rTi);
    rTd := aTable[iSegment].rTd + rFrac * (aTable[iSegment+1].rTd - aTable[iSegment].rTd);
ELSE
    iRow := iSegment;
    IF rSig >= aTable[iCount-1].rSigma THEN
        iRow := iCount - 1;
    END_IF
    rKp := aTable[iRow].rKp;
    rTi := aTable[iRow].rTi;
    rTd := aTable[iRow].rTd;
END_IF
```

**PID function block with scheduled parameters**

```iecst
FUNCTION_BLOCK FB_ScheduledPID
VAR_INPUT
    rSP     : REAL;
    rPV     : REAL;
    rKp     : REAL;
    rTi     : REAL;
    rTd     : REAL;
    rTs     : REAL;              // Execution interval (s), must be > 0
    rOutMin : REAL := 0.0;
    rOutMax : REAL := 100.0;
    rDerivN : REAL := 10.0;      // Derivative filter ratio: Tf = Td / N
    bAuto   : BOOL;
    rManOut : REAL;              // Manual output (also used for tracking)
END_VAR
VAR_OUTPUT
    rOut : REAL;
END_VAR
VAR
    rE      : REAL;
    rP      : REAL;
    rI      : REAL;              // Integral term stored in output units
    rD      : REAL;
    rIncr   : REAL;
    rUnsat  : REAL;
    rTf     : REAL;
    rPVPrev : REAL;
    bInit   : BOOL := TRUE;
END_VAR

rE := rSP - rPV;
rP := rKp * rE;

// Derivative on measurement with first-order filter
IF (rTd > 0.0) AND (rKp > 0.0) AND (NOT bInit) THEN
    rTf := rTd / rDerivN;
    rD  := (rTf / (rTf + rTs)) * rD
           - (rKp * rTd / (rTf + rTs)) * (rPV - rPVPrev);
ELSE
    rD := 0.0;
END_IF
rPVPrev := rPV;

IF (NOT bAuto) OR bInit THEN
    // Manual or first scan: preset I so that output equals manual value (bumpless)
    rOut := LIMIT(rOutMin, rManOut, rOutMax);
    rI   := rOut - rP - rD;
    bInit := FALSE;
ELSE
    // Integral accumulates scaled error, so gain changes do not jump the output
    IF rTi > 0.0 THEN
        rIncr := rKp * rTs / rTi * rE;
    ELSE
        rIncr := 0.0;
    END_IF

    // Conditional-integration anti-windup
    rUnsat := rP + rI + rIncr + rD;
    IF ((rUnsat > rOutMax) AND (rIncr > 0.0)) OR
       ((rUnsat < rOutMin) AND (rIncr < 0.0)) THEN
        rIncr := 0.0;
    END_IF

    rI   := rI + rIncr;
    rOut := LIMIT(rOutMin, rP + rI + rD, rOutMax);
END_IF
```

**Main program: heat exchanger loop**

```iecst
PROGRAM PRG_TIC101
VAR CONSTANT
    rTs        : REAL := 0.1;    // Must match the cyclic task interval (s)
    rTauSigma  : REAL := 2.0;    // Scheduling-variable filter time constant (s)
    rTauParam  : REAL := 5.0;    // Parameter smoothing time constant (s)
END_VAR
VAR
    fbSched : FB_GainScheduler;
    fbPID   : FB_ScheduledPID;

    aTable : ARRAY[0..7] OF ST_SchedPoint := [
        (rSigma :=  10.0, rKp := 0.250, rTi := 150.0, rTd := 0.0),
        (rSigma :=  25.0, rKp := 0.625, rTi :=  60.0, rTd := 0.0),
        (rSigma :=  50.0, rKp := 1.250, rTi :=  30.0, rTd := 0.0),
        (rSigma :=  75.0, rKp := 1.875, rTi :=  20.0, rTd := 0.0),
        (rSigma := 100.0, rKp := 2.500, rTi :=  15.0, rTd := 0.0)];

    rFlowRaw      : REAL;   // FT-101, % (from analog input)
    rFlowFilt     : REAL;
    rTempPV       : REAL;   // TT-101, % of span
    rTempSP       : REAL;
    rSteamValve   : REAL;   // Output to steam valve, %
    bAuto         : BOOL;
    rManOut       : REAL;

    rKpApplied    : REAL;
    rTiApplied    : REAL;
    bFirstScan    : BOOL := TRUE;
    bTableAlarm   : BOOL;
END_VAR

// 1. Filter the scheduling variable
IF bFirstScan THEN
    rFlowFilt := rFlowRaw;
ELSE
    rFlowFilt := rFlowFilt + (rFlowRaw - rFlowFilt) * rTs / (rTauSigma + rTs);
END_IF

// 2. Look up the tuning
fbSched(rSigma := rFlowFilt, iCount := 5, bInterpolate := TRUE, aTable := aTable);
bTableAlarm := NOT fbSched.bTableValid;

// 3. Smooth parameter changes (first-order lag); fall back to safe tuning on bad table
IF bTableAlarm THEN
    fbSched.rKp := 0.25;    // conservative fallback (lowest-flow tuning)
    fbSched.rTi := 150.0;
    fbSched.rTd := 0.0;
END_IF
IF bFirstScan THEN
    rKpApplied := fbSched.rKp;
    rTiApplied := fbSched.rTi;
    bFirstScan := FALSE;
ELSE
    rKpApplied := rKpApplied + (fbSched.rKp - rKpApplied) * rTs / (rTauParam + rTs);
    rTiApplied := rTiApplied + (fbSched.rTi - rTiApplied) * rTs / (rTauParam + rTs);
END_IF

// 4. Run the PID with the scheduled parameters
fbPID(rSP := rTempSP, rPV := rTempPV,
      rKp := rKpApplied, rTi := rTiApplied, rTd := fbSched.rTd,
      rTs := rTs, bAuto := bAuto, rManOut := rManOut);
rSteamValve := fbPID.rOut;
```

**Output** (scheduler results with linear interpolation for the table above):

| Filtered Flow (%) | Segment | $K_p$ | $T_i$ (s) | Note |
| --- | --- | --- | --- | --- |
| 5.0 | 0 | 0.250 | 150.0 | Clamped to the first breakpoint |
| 10.0 | 0 | 0.250 | 150.0 | Breakpoint |
| 17.5 | 0 | 0.4375 | 105.0 | Midpoint of segment 0 |
| 40.0 | 1 | 1.000 | 42.0 | 60% through segment 1 |
| 62.5 | 2 | 1.5625 | 25.0 | Midpoint of segment 2 |
| 90.0 | 3 | 2.250 | 17.0 | 60% through segment 3 |
| 120.0 | 3 | 2.500 | 15.0 | Clamped to the last breakpoint |

---

### Handling Transitions and Operating Concerns

**Bumpless parameter changes.** A *bump* is an abrupt step in the controller output caused by something other than the process. Changing $K_p$ with non-zero error changes the proportional term immediately, in proportion to $\Delta K_p \cdot e$. Storing the integral in output units (as in `FB_ScheduledPID`) avoids a second jump in the integral term. Sources of larger bumps include large error combined with a large $K_p$ step, and integrators implemented as $\frac{K_p}{T_i}\sum e$.

**Parameter smoothing.** A first-order lag or rate limit on the applied parameters (as in the example) removes steps at stepwise boundaries and filters noise coming through the scheduling variable.

**Hysteresis for stepwise schedules.** For band switching, use separate "up" and "down" thresholds (for example switch up at 52% and down at 48%) to prevent repeated switching when $\sigma$ sits near a boundary.

**Anti-windup.** *Integral windup* occurs when the integral term keeps accumulating while the output is saturated, causing large overshoot afterwards. The conditional-integration scheme in the example stops accumulating when the output would move further into saturation. With scheduled gains, keep this logic active across parameter changes.

**Derivative action.** Applying derivative to the measurement instead of the error avoids derivative kicks on setpoint changes. The filter ratio $N$ limits high-frequency noise amplification.

**Scheduling variable quality.** Apply a plausibility check (range and rate) to the scheduling input. On sensor failure, freeze the last good parameters or drop to a conservative tuning and raise an alarm rather than interpolating on a bad value.

**Mode changes.** When switching from manual to automatic, initialize the controller state so the output equals the manual output, then let the schedule take effect. Reinitialize on first scan and after any restart.

**Scan-time consistency.** Execute the PID in a cyclic task with a constant interval and pass that interval as $T_s$. Variable scan times distort the discrete integral and derivative terms.

---

### Platform and Parameterization Notes

**Parameter conventions differ between vendors.** Tables designed in one convention must be converted before use:

| Convention | Meaning |
| --- | --- |
| Gain and integral time ($K_p$, $T_i$ in seconds) | ISA/ideal form, used in the example above |
| Integral time in minutes or "repeats per minute" | Common in some DCS and PLC faceplates ($1/T_i$ expressed per minute) |
| Proportional band (%) | $PB = 100/K_p$ |
| Independent (parallel) gains ($K_p$, $K_i$, $K_d$) | $K_i = K_p/T_i$, $K_d = K_p T_d$ |

**Vendor PID blocks.** Many vendor PID instructions allow tuning parameters to be written at run time, which is the mechanism for gain scheduling (for example, Rockwell Logix PID/PIDE instructions expose gain members, Siemens PID_Compact exposes parameters in its instance data block, and CODESYS/Beckhoff PID function blocks take parameters as inputs or a parameter structure). Whether a runtime write takes effect immediately, requires a re-initialization, interacts with built-in autotuning, or is blocked in certain modes is **[Unverified]** and version-dependent. Consult the manual for the exact firmware and library version before relying on it.

**Autotuning interaction.** Running a vendor autotuner may overwrite the scheduled parameters. Disable or isolate autotuning on scheduled loops, or run it only at a fixed, known operating point to populate one table row.

**Retentive storage.** Keep the table in retentive memory or a recipe/parameter set so that it survives power cycles, and protect it with access control, since a single wrong entry affects loop stability.

---

### Stability and Performance Considerations

- **Frozen-parameter assumption.** Design and analysis assume that at each instant the process behaves like the linear model at the current $\sigma$. If $\sigma$ changes quickly relative to the loop dynamics, the closed loop can behave differently from any of its frozen-parameter designs. Stability at every fixed operating point does not by itself guarantee stability during rapid transitions.
- **Hidden coupling.** If $\sigma$ depends on the controlled variable or on the controller output, the schedule becomes a nonlinear feedback path. Test with large disturbances and setpoint changes, and consider slower interpolation.
- **Model mismatch between points.** The interpolated parameters between two tested points are not tested designs. Verify mid-segment behavior with additional bump tests where the process allows.
- **Robustness margins.** Tune each point with conservative gain and phase margins so that interpolation and modest model error do not erode stability.
- **Dead-time dominance.** For long dead time relative to the time constant, a simple gain schedule on PID may not suffice. Consider a dead-time compensator (such as a Smith predictor) in combination with scheduling.

---

### Validation and Commissioning

1. **Bench test the scheduler logic.** Drive the scheduling input through the full range (including out-of-range and fault values) and confirm table lookups, clamping, and fault handling.
2. **Check the trends.** Confirm that the parameter curves are smooth and monotonic where the physics suggest they should be.
3. **Closed-loop tests at each breakpoint.** Make a small setpoint step and a disturbance step with $\sigma$ held constant. Confirm overshoot, settling time, and no sustained oscillation.
4. **Transition tests.** Ramp $\sigma$ up and down across the whole range with the loop in automatic. Confirm there are no output bumps and no oscillation near breakpoints.
5. **Failure tests.** Simulate loss of the scheduling signal, check the fallback tuning, and confirm alarms.
6. **Document.** Record the table, test data, interpolation method, smoothing constants, and fallback tuning in the loop's tuning record.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Oscillation at one end of the range | Gains too aggressive there, or wrong schedule direction | Re-run bump test at that point; verify gain trend direction |
| Sluggish response at one end | Gains too conservative there | Retune that breakpoint |
| Output "kicks" when $\sigma$ crosses a boundary | Stepwise schedule or integral jump | Use interpolation, smoothing, and accumulation-form integral |
| Chattering parameter changes | Noisy scheduling variable, no hysteresis | Filter $\sigma$, add hysteresis |
| Loop good in steady state, poor during transitions | $\sigma$ changing faster than assumed | Slow parameter updates, feedforward, or retune conservatively |
| Table works until the vendor autotune runs | Autotune overwrote parameters | Isolate autotune from scheduled loops |
| Wrong behavior after migrating to another PLC | Different parameter convention (minutes versus seconds, PB versus $K_p$) | Convert units explicitly |
| Instability after sensor failure | Scheduler interpolating on bad data | Add validity checks and fallback tuning |

---

### Alternatives and Related Techniques

| Technique | Relationship to Gain Scheduling |
| --- | --- |
| Fixed, robust tuning | Simplest; works when the nonlinearity is mild |
| Signal characterization (linearizer) | Compensates a static nonlinearity in the signal path instead of changing gains |
| Feedforward control | Handles measured disturbances directly; often combined with scheduling |
| Self-tuning / adaptive control | Re-identifies the process online; more flexible but more complex and harder to validate |
| Autotuning | One-off or on-demand identification; can supply table entries |
| Model predictive control | Handles constraints and multivariable interaction using an explicit model |
| Fuzzy or neural scheduling | Nonlinear mapping from $\sigma$ to parameters; harder to audit |

---

**Key Points**

- Gain scheduling changes PID parameters as a function of a measured operating-condition variable, compensating for process nonlinearity.
- It is open-loop adaptation: the table is designed offline and the controller does not learn online.
- A good scheduling variable is measurable, correlated with the process dynamics, and slowly varying relative to the loop.
- Design is based on tuning a PID controller at several operating points (typically via FOPDT models) and interpolating between them.
- Storing the integral term in output units, smoothing parameter changes, and using anti-windup and mode tracking keep transitions bumpless.
- Vendor parameter conventions and runtime-write behavior differ; verify units and block behavior for the specific platform.
- Validate with tests at each breakpoint, across transitions, and under sensor failure.

**Conclusion**

Gain scheduling is one of the most practical ways to make PID control work across a wide, nonlinear operating range on a PLC. It needs only a reliable scheduling signal, a small table of tested tunings, and careful handling of parameter transitions. The quality of the result depends on good process tests at each operating point, smooth interpolation, and disciplined implementation of bumpless transfer, anti-windup, and fault handling.

**Related Topics**

- Feedforward Control and Disturbance Compensation
- Signal Characterization and Linearization of Valves and Tanks
- FOPDT Model Identification and Bump Testing
- Lambda, SIMC, and IMC Tuning Rules
- Bumpless Transfer and Anti-Windup Techniques
- Autotuning and Adaptive Control
- Smith Predictor and Dead-Time Compensation
- Cascade and Ratio Control
- Model Predictive Control in PLC Environments
- Loop Performance Monitoring and Control Loop Auditing