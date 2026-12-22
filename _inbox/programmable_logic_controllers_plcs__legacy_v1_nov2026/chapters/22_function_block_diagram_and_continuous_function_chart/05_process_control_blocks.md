## Process Control Blocks


### Definition and Purpose

A **process control block** is a pre-built, reusable function block (FB) that encapsulates one regulatory-control, signal-conditioning, calculation, alarming, or device-handling task. It is wired to other blocks graphically in a **Function Block Diagram (FBD)** or a **Continuous Function Chart (CFC)**. Typical examples are scaling, filtering, ramping, PID control, ratio, selection, alarm, and totalizing blocks.

Two refreshers define the programming environment:

- **Function Block Diagram (FBD)** is an IEC 61131-3 graphical language. Blocks are drawn in networks and connected by signal lines, and data flows from block outputs to block inputs.
- **Continuous Function Chart (CFC)** is a vendor extension of FBD-style programming, found in tools such as CODESYS and Siemens engineering systems. It allows free placement of blocks, explicit user-editable execution order numbers, and feedback connections. CFC is not defined as a language in IEC 61131-3 itself.

A process control block differs from a simple function in that it is **stateful**. It keeps instance data such as integrator value, filter memory, previous PV, mode, and alarm latches between scans, and it assumes a **fixed, known execution interval** (sample time $T_s$).

**Key Points**

- Process control blocks turn control theory (PID, filters, ramps) into parameterized, reusable, testable library elements.
- Every instance owns its own memory, so each loop requires its own instance.
- Correct behavior depends on a deterministic cycle time. Time-based algorithms (integral, derivative, ramp, filter, totalizer) break down if $T_s$ is wrong or jitters.
- IEC 61131-3 does **not** standardize a PID block, so names, terminals, algorithms, and units differ by vendor and firmware version. Always verify against the manufacturer's documentation.

---

### Classification of Process Control Blocks

| Category | Purpose | Typical Blocks |
| --- | --- | --- |
| Signal conditioning | Convert and clean raw measurements | Scaling, linearization, square-root extraction, low-pass filter, deadband, limiter, rate-of-change limiter |
| Regulatory control | Compute a manipulated variable (MV) | P, PI, PID, on/off controller with hysteresis, three-step controller, ratio, cascade, feedforward |
| Setpoint handling | Shape and limit the target | Setpoint ramp, setpoint limiter, ramp/soak profile, remote/local SP selector |
| Output handling | Protect and condition the MV | Output limiter, output rate limiter, split-range, position-proportional, manual/auto transfer |
| Selection / override | Choose among signals | High/low/median selector, override (constraint) selector, multiplexer |
| Dynamic compensation | Shape time response | Lead-lag, dead-time (transport delay), derivative, integrator |
| Calculation | Process-oriented math | Totalizer, average, min/max hold, function generator (lookup curve) |
| Monitoring / alarms | Detect abnormal conditions | High/low limit alarm with hysteresis, deviation alarm, rate-of-change alarm, signal-quality monitor |
| Device control | Drive discrete field devices | Motor block, 2-state valve, 3-state valve, interlock and permissive handling |

---

### Anatomy of a Process Control Block

Most process control blocks share the same terminal pattern:

- **Process inputs**: PV (process variable), SP (setpoint), feedforward (FF), tracking value.
- **Operator or mode inputs**: manual output value, AUTO/MAN request, cascade request, enable.
- **Tuning and configuration parameters**: gain, integral time, derivative time, limits, direction, sample time.
- **Outputs**: CV (control variable), error, saturation flags, alarm flags, status or quality.

(Interactive-free raw SVG source follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="sans-serif" font-size="13">
<title>PID Process Control Block Anatomy (svg_diagram)</title>
<text x="320" y="18" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">PID Process Control Block Anatomy (svg_diagram)</text>

<text x="260" y="40" text-anchor="middle" font-size="12" fill="currentColor">KP</text>

<text x="320" y="40" text-anchor="middle" font-size="12" fill="currentColor">TI</text>

<text x="380" y="40" text-anchor="middle" font-size="12" fill="currentColor">TD</text>

<line x1="260" y1="46" x2="260" y2="60" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />

<line x1="320" y1="46" x2="320" y2="60" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />

<line x1="380" y1="46" x2="380" y2="60" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />

<rect x="230" y="60" width="180" height="260" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="85" text-anchor="middle" font-weight="bold" fill="currentColor">PID</text>
<text x="320" y="150" text-anchor="middle" font-size="12" fill="currentColor">P + I + D algorithm</text>
<text x="320" y="175" text-anchor="middle" font-size="12" fill="currentColor">Anti-windup</text>
<text x="320" y="200" text-anchor="middle" font-size="12" fill="currentColor">Mode logic (MAN/AUTO)</text>
<text x="320" y="225" text-anchor="middle" font-size="12" fill="currentColor">Bumpless transfer</text>
<text x="320" y="250" text-anchor="middle" font-size="12" fill="currentColor">Output limiting</text>
<line x1="160" y1="110" x2="230" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="160" y1="140" x2="230" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="160" y1="170" x2="230" y2="170" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="160" y1="200" x2="230" y2="200" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="160" y1="230" x2="230" y2="230" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="160" y1="260" x2="230" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<text x="155" y="114" text-anchor="end" fill="currentColor">PV</text>
<text x="155" y="144" text-anchor="end" fill="currentColor">SP</text>
<text x="155" y="174" text-anchor="end" fill="currentColor">MAN_OUT</text>
<text x="155" y="204" text-anchor="end" fill="currentColor">AUTO</text>
<text x="155" y="234" text-anchor="end" fill="currentColor">FF</text>
<text x="155" y="264" text-anchor="end" fill="currentColor">TRK_VAL</text>
<line x1="410" y1="110" x2="480" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="410" y1="150" x2="480" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="410" y1="190" x2="480" y2="190" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="410" y1="230" x2="480" y2="230" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<text x="488" y="114" fill="currentColor">CV</text>
<text x="488" y="154" fill="currentColor">ERR</text>
<text x="488" y="194" fill="currentColor">SAT_HI</text>
<text x="488" y="234" fill="currentColor">SAT_LO</text>
<line x1="270" y1="340" x2="270" y2="322" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<line x1="370" y1="340" x2="370" y2="322" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowA)" />
<text x="270" y="357" text-anchor="middle" font-size="12" fill="currentColor">OUT_LO</text>
<text x="370" y="357" text-anchor="middle" font-size="12" fill="currentColor">OUT_HI</text>
</svg>

---

### Execution Model

Process control blocks run inside a **cyclic task** or **periodic interrupt** so that the sample time is constant. Examples are a cyclic interrupt organization block on Siemens controllers, a periodic task on Rockwell Logix controllers, and a cyclic task on CODESYS-based runtimes.

**Execution rules**

1. The block is called once per task cycle, and each call advances its internal state by one sample.
2. The sample time given to the block (or measured by it) must match the actual call interval. Some vendor blocks measure it automatically, while others require a parameter.
3. **Data-flow order matters.** In FBD, a block executes only after the blocks feeding its inputs. In CFC, the engineer can set execution order explicitly.
4. **Feedback connections introduce a one-scan delay.** If a block output is wired back to an input of a block that executes earlier, the value used is from the previous scan.
5. In a cascade, the **master controller must execute before the slave** so the slave sees a current setpoint.
6. Slow loops (temperature, level) may use a slower task, and fast loops (flow, pressure) a faster task. Do not mix them in one task unless $T_s$ is adequate for both.

```mermaid
flowchart LR
    AI["Analog Input (raw counts)"] --> SC["Scaling / Linearization"]
    SC --> FL["Low-Pass Filter"]
    FL --> AL["Alarm Block (H/L, deviation)"]
    FL --> PID["PID Block"]
    SP["Setpoint Ramp / Limiter"] --> PID
    PID --> OL["Output Limiter / Rate Limiter"]
    OL --> AO["Analog Output Scaling"]
    AO --> VLV["Control Valve / Drive"]
    VLV -. process .-> AI
```

---

### Signal Conditioning Blocks

#### Scaling and Normalization

Analog input modules deliver integer counts. Scaling converts them into engineering units.

$$Y = Y_{lo} + (X - X_{lo})\cdot\frac{Y_{hi} - Y_{lo}}{X_{hi} - X_{lo}}$$

where $X$ is the raw value, $[X_{lo}, X_{hi}]$ is the raw range, and $[Y_{lo}, Y_{hi}]$ is the engineering range.

**Example**

A 4-20 mA pressure transmitter spans 0-10 bar. The module maps 4-20 mA to raw counts 0-27648. This is a common convention on Siemens analog modules, and other vendors use different count ranges. For a raw value of 20736:

$$Y = 0 + \frac{20736 - 0}{27648 - 0}\cdot(10 - 0) = 7.5\ \text{bar}$$

**Key Points**

- Always use **floating-point** engineering values downstream of the scaling block.
- Implement **live-zero fault detection**. A raw value well below the 4 mA equivalent indicates a wire break or transmitter failure. Behavior and thresholds are module-dependent.
- On a bad signal, decide deliberately between holding the last good value and forcing a safe value, and drive the downstream controller to manual or a fail-safe state.
- Guard against division by zero when $X_{hi} = X_{lo}$.

#### Linearization and Square-Root Extraction

Differential-pressure flow transmitters produce a signal proportional to $\Delta P$, but flow is proportional to its square root:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

A **low-flow cutoff** (for example, forcing zero below a small percentage of range) avoids noisy, unstable readings near zero because the square-root curve has infinite slope at the origin. Nonlinear sensors such as thermocouples and RTDs use **function generator** (piecewise linear lookup) blocks.

#### First-Order Low-Pass Filter

Continuous form:

$$\frac{Y(s)}{X(s)} = \frac{1}{T_f s + 1}$$

Discrete (backward Euler) form:

$$y_k = \frac{T_f}{T_f + T_s}\,y_{k-1} + \frac{T_s}{T_f + T_s}\,x_k$$

A larger filter time constant $T_f$ gives smoother output but adds lag, which can degrade loop stability.

#### Limiters, Deadband, and Rate Limiters

| Block | Behavior | Equation |
| --- | --- | --- |
| Limiter (clamp) | Restricts to $[L_{lo}, L_{hi}]$ | $y = \min(\max(x, L_{lo}), L_{hi})$ |
| Deadband | Holds output until input moves more than $\delta$ | $y_k = x_k$ if $\lvert x_k - y_{k-1}\rvert \ge \delta$, else $y_k = y_{k-1}$ |
| Rate-of-change limiter | Limits slew per second | $y_k = y_{k-1} + \min\!\big(\max(x_k - y_{k-1},\,-R_{dn}T_s),\,R_{up}T_s\big)$ |

#### Lead-Lag and Dead-Time Blocks

Lead-lag compensation, commonly used on feedforward paths:

$$G(s) = \frac{T_1 s + 1}{T_2 s + 1}$$

Dead-time (transport delay) is $G(s) = e^{-\theta s}$, implemented with a buffer of $\theta/T_s$ samples. It is used in feedforward alignment and Smith-predictor structures.

---

### Setpoint Handling Blocks

**Setpoint ramp.** Prevents abrupt setpoint changes that would cause output spikes or process upsets. The ramp output advances toward the target at a configured rate:

$$SP_k = SP_{k-1} + \min\!\big(\max(SP_{tgt} - SP_{k-1},\,-R_{dn}T_s),\,R_{up}T_s\big)$$

**Setpoint limiter.** Clamps operator-entered values to a safe operating window.

**Ramp/soak profile block.** Executes a sequence of ramp segments and hold segments, used for thermal profiles and batch heating.

**Setpoint tracking.** In manual mode, the SP follows PV so the operator can return to automatic without a process jump.

---

### The PID Block

#### Control Law

The ISA standard (ideal) form is:

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right),\quad e(t) = SP(t) - PV(t)$$

The parallel (independent gains) form is:

$$u(t) = K_p e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\frac{de(t)}{dt}$$

with the conversion $K_i = K_p/T_i$ and $K_d = K_p T_d$.

The series (interacting) form $u = K_c\left(1 + \frac{1}{T_i' s}\right)(1 + T_d' s)\,e$ converts to the ideal form with:

$$K_p = K_c\left(1 + \frac{T_d'}{T_i'}\right),\quad T_i = T_i' + T_d',\quad T_d = \frac{T_i' T_d'}{T_i' + T_d'}$$

**Key Points**

- Vendors implement different structures, so identical numerical tuning values can behave differently. Confirm the structure before transferring parameters between platforms.
- Some blocks use **proportional band** instead of gain: $PB\,[\%] = 100/K_p$.
- Time units vary (seconds, minutes, or repeats per minute for integral action).

#### Discrete Implementation

With sample time $T_s$:

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}\,e_k$$

A filtered derivative with filter time constant $T_f = T_d/N$ is:

$$D_k = \frac{T_f}{T_f + T_s}D_{k-1} + \frac{K_p T_d}{T_f + T_s}\left(e_k - e_{k-1}\right)$$

The filter factor $N$ is commonly in the range of roughly 5 to 20, but defaults vary by vendor. The derivative filter keeps measurement noise from producing large output spikes.

#### Derivative on Measurement and Setpoint Weighting

Applying the derivative to PV rather than to the error avoids a large output kick when the setpoint changes. Setpoint weighting generalizes the idea:

$$u = K_p\big(b\,r - y\big) + I + D_y,\quad 0 \le b \le 1$$

where $r$ is the setpoint and $y$ is the process variable. A smaller $b$ reduces proportional kick on setpoint steps without affecting disturbance rejection.

#### Controller Action (Direction)

- **Reverse acting**: output increases when PV falls below SP, which suits heating and filling loops. The error is $e = SP - PV$.
- **Direct acting**: output increases when PV rises above SP, which suits cooling and pressure-relief loops. The error is $e = PV - SP$.

Wrong direction causes the output to run to a limit and the loop to diverge.

#### Integral Windup and Anti-Windup

When the output saturates, the integrator keeps accumulating, then takes a long time to unwind once the error reverses. Common countermeasures:

1. **Back-calculation**: feed the saturation difference back into the integrator.

$$I_k = I_{k-1} + \frac{K_p T_s}{T_i}e_k + \frac{T_s}{T_t}\big(u_{sat} - u_{unsat}\big)$$

where $T_t$ is the tracking time constant, often chosen near $T_i$.

2. **Conditional integration (clamping)**: freeze the integrator while the output is saturated and the error would push it further.
3. **External reset / tracking input**: force the integrator to follow an external value. This is essential for cascade and override structures.

#### Operating Modes and Bumpless Transfer

| Mode | Description |
| --- | --- |
| Out of service | Block outputs held at a safe or last value |
| Manual | Operator sets the output directly, and PID computations track internally |
| Automatic | Block computes CV from local SP |
| Cascade | SP comes from a master controller's CV |
| Remote SP / Ratio | SP is supplied by another block or calculation |
| Tracking | Output follows an external value, for example during an override |

**Bumpless transfer** means the output does not jump when the mode changes. In manual, the integrator is back-computed so that the sum of the terms equals the manual output: $I = u_{man} - P - D$. On the first automatic scan, the output then continues from the manual value.

```mermaid
stateDiagram-v2
    [*] --> OutOfService
    OutOfService --> Manual : Enable block
    Manual --> Auto : Operator selects AUTO (bumpless)
    Auto --> Manual : Operator selects MAN or PV signal bad
    Auto --> Cascade : Master loop healthy and CAS requested
    Cascade --> Auto : Master fault or initialization request
    Manual --> OutOfService : Disable block
    Auto --> OutOfService : Disable block
```

#### Typical PID Block Terminals

| Terminal | Direction | Meaning |
| --- | --- | --- |
| PV | Input | Measured process variable (engineering units) |
| SP | Input | Setpoint |
| MAN_OUT | Input | Manual output value |
| AUTO | Input | Automatic mode request |
| REVERSE | Input | Controller action selection |
| KP, TI, TD | Input | Gain, integral time, derivative time |
| N_FILT | Input | Derivative filter factor |
| OUT_HI, OUT_LO | Input | Output limits |
| TS | Input | Sample time (if not measured by the block) |
| FF | Input | Feedforward contribution |
| TRK / TRK_VAL | Input | Tracking enable and value |
| CV | Output | Control variable |
| ERR | Output | Error |
| SAT_HI, SAT_LO | Output | Output saturation flags |

---

### Example: Reference Implementations in Structured Text

The following teaching implementations show the logic that sits inside typical process control blocks. They are illustrative. Production blocks from a vendor library add features such as quality handling, parameter validation, and auto-tuning, and their behavior may vary by platform.

**Example: Scaling block with fault detection**

```iecst
FUNCTION_BLOCK FB_ScaleAI
VAR_INPUT
    RAW          : INT;
    RAW_LO       : INT  := 0;
    RAW_HI       : INT  := 27648;
    RAW_FAULT_LO : INT  := -1000;   // below this: wire break / underrange
    RAW_FAULT_HI : INT  := 28500;   // above this: overrange
    ENG_LO       : REAL := 0.0;
    ENG_HI       : REAL := 100.0;
END_VAR
VAR_OUTPUT
    ENG : REAL;                      // holds last good value on fault
    BAD : BOOL;
END_VAR

BAD := (RAW < RAW_FAULT_LO) OR (RAW > RAW_FAULT_HI) OR (RAW_HI = RAW_LO);

IF NOT BAD THEN
    ENG := ENG_LO + (INT_TO_REAL(RAW) - INT_TO_REAL(RAW_LO))
                  * (ENG_HI - ENG_LO)
                  / (INT_TO_REAL(RAW_HI) - INT_TO_REAL(RAW_LO));
END_IF
END_FUNCTION_BLOCK
```

**Example: First-order lag filter block**

```iecst
FUNCTION_BLOCK FB_LagFilter
VAR_INPUT
    IN   : REAL;
    TF_S : REAL := 1.0;    // filter time constant [s]
    TS_S : REAL := 0.1;    // sample time [s]
END_VAR
VAR_OUTPUT
    OUT : REAL;
END_VAR
VAR
    init : BOOL := TRUE;
END_VAR

IF init THEN
    OUT  := IN;            // avoid start-up transient
    init := FALSE;
ELSIF TF_S <= 0.0 THEN
    OUT := IN;             // filter disabled
ELSE
    OUT := OUT + (TS_S / (TF_S + TS_S)) * (IN - OUT);
END_IF
END_FUNCTION_BLOCK
```

**Example: PID block with filtered derivative, back-calculation anti-windup, and bumpless manual-to-auto transfer**

```iecst
FUNCTION_BLOCK FB_PidBlock
VAR_INPUT
    PV      : REAL;
    SP      : REAL;
    MAN_OUT : REAL;
    AUTO    : BOOL;
    REVERSE : BOOL  := TRUE;     // TRUE: reverse acting (e = SP - PV)
    KP      : REAL  := 1.0;
    TI_S    : REAL  := 10.0;     // integral time [s]; 0 disables I
    TD_S    : REAL  := 0.0;      // derivative time [s]; 0 disables D
    N_FILT  : REAL  := 10.0;     // derivative filter factor
    OUT_HI  : REAL  := 100.0;
    OUT_LO  : REAL  := 0.0;
    TS_S    : REAL  := 0.1;      // sample time [s]
END_VAR
VAR_OUTPUT
    CV     : REAL;
    ERR    : REAL;
    SAT_HI : BOOL;
    SAT_LO : BOOL;
END_VAR
VAR
    pTerm  : REAL;
    iTerm  : REAL;
    dTerm  : REAL;
    uUnsat : REAL;
    pvPrev : REAL;
    dir    : REAL;
    tf     : REAL;
    init   : BOOL := TRUE;
END_VAR

IF init THEN
    pvPrev := PV;
    init   := FALSE;
END_IF

// Error and direction
IF REVERSE THEN
    ERR := SP - PV;  dir := -1.0;
ELSE
    ERR := PV - SP;  dir :=  1.0;
END_IF

pTerm := KP * ERR;

IF NOT AUTO THEN
    // Manual: output follows operator, integrator is back-computed
    CV    := LIMIT(OUT_LO, MAN_OUT, OUT_HI);
    dTerm := 0.0;
    iTerm := CV - pTerm;
ELSE
    // Derivative on measurement with first-order filter
    IF (TD_S > 0.0) AND (N_FILT > 0.0) THEN
        tf    := TD_S / N_FILT;
        dTerm := (tf / (tf + TS_S)) * dTerm
               + (KP * TD_S / (tf + TS_S)) * dir * (PV - pvPrev);
    ELSE
        dTerm := 0.0;
    END_IF

    // Integral
    IF TI_S > 0.0 THEN
        iTerm := iTerm + (KP * TS_S / TI_S) * ERR;
    END_IF

    // Sum, limit
    uUnsat := pTerm + iTerm + dTerm;
    CV     := LIMIT(OUT_LO, uUnsat, OUT_HI);

    // Back-calculation anti-windup (T_t = T_i)
    IF TI_S > 0.0 THEN
        iTerm := iTerm + (TS_S / TI_S) * (CV - uUnsat);
    END_IF
END_IF

pvPrev := PV;
SAT_HI := CV >= OUT_HI;
SAT_LO := CV <= OUT_LO;
END_FUNCTION_BLOCK
```

**Key Points**

- The derivative acts on the measurement, so setpoint steps do not cause derivative kick.
- In manual mode, `iTerm := CV - pTerm` makes the first automatic output equal the manual output, apart from one sample of integral action.
- With `TI_S = 0`, this simplified block disables integral action and therefore its bumpless-transfer logic. Production blocks handle that case explicitly.

**Example: Wiring the blocks into a loop (heated tank temperature)**

```iecst
PROGRAM PRG_TankTemp
VAR
    iRawTemp   : INT;           // from analog input module
    iHeaterRaw : INT;           // to analog output module
    rSetpoint  : REAL := 80.0;  // degC, operator entered
    rManOut    : REAL := 0.0;   // %, operator entered
    xAuto      : BOOL;
    fbScale    : FB_ScaleAI;
    fbFilt     : FB_LagFilter;
    fbPid      : FB_PidBlock;
END_VAR

// Called from a 100 ms cyclic task
fbScale(RAW := iRawTemp, ENG_LO := 0.0, ENG_HI := 200.0);

fbFilt(IN := fbScale.ENG, TF_S := 2.0, TS_S := 0.1);

fbPid(PV      := fbFilt.OUT,
      SP      := rSetpoint,
      MAN_OUT := rManOut,
      AUTO    := xAuto AND NOT fbScale.BAD,   // bad PV forces manual
      REVERSE := TRUE,
      KP      := 2.5,
      TI_S    := 45.0,
      TD_S    := 5.0,
      N_FILT  := 10.0,
      OUT_HI  := 100.0,
      OUT_LO  := 0.0,
      TS_S    := 0.1);

// 0-100 % -> 0-27648 counts
iHeaterRaw := REAL_TO_INT(fbPid.CV * 276.48);
END_PROGRAM
```

When the PV signal is bad, the loop drops to manual and the output goes to `rManOut`. Set that value to a safe level for the process, such as heater off.

**Example: Hand calculation of a manual-to-auto transfer**

Settings: $K_p = 2$, $T_i = 10$ s, $T_s = 1$ s, $T_d = 0$, $SP = 80$, reverse acting, manual output $= 30\%$ while PV $= 70$.

**Output** (illustrative hand-calculated values)

| Scan | Mode | PV | $e$ | $P = K_p e$ | $I$ | $CV$ |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | Manual | 70.0 | 10.0 | 20.0 | 10.0 (back-computed) | 30.0 |
| 1 | Auto | 70.0 | 10.0 | 20.0 | $10.0 + 2\cdot1/10\cdot10 = 12.0$ | 32.0 |
| 2 | Auto | 71.0 | 9.0 | 18.0 | $12.0 + 1.8 = 13.8$ | 31.8 |
| 3 | Auto | 72.5 | 7.5 | 15.0 | $13.8 + 1.5 = 15.3$ | 30.3 |

The output starts at 30%, close to the manual value. The only difference is one sample of integral action on the first automatic scan.

**Example: Anti-windup arithmetic**

If $u_{unsat} = 120$ and $OUT_{HI} = 100$ with $T_s/T_i = 0.1$, the back-calculation correction is $0.1\cdot(100 - 120) = -2$. The integrator is pulled down by 2 units each scan while saturated, which prevents unbounded accumulation.

---

### Cascade Control

A cascade uses two controllers in series. The **master** (primary) controller regulates the main process variable and outputs a setpoint for the **slave** (secondary) controller. The slave regulates a faster inner variable and rejects disturbances in that inner loop before they affect the primary variable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 280" width="860" height="280" font-family="sans-serif" font-size="13">
<title>Cascade Control Structure (svg_diagram)</title>
<text x="430" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Cascade Control Structure (svg_diagram)</text>

<text x="10" y="114" fill="currentColor">SP1</text>

<line x1="40" y1="110" x2="110" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />

<rect x="110" y="70" width="100" height="80" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">PID master</text>
<text x="160" y="125" text-anchor="middle" font-size="12" fill="currentColor">(temperature)</text>
<line x1="210" y1="110" x2="300" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="255" y="100" text-anchor="middle" font-size="12" fill="currentColor">CV1 = SP2</text>
<rect x="300" y="70" width="100" height="80" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">PID slave</text>
<text x="350" y="125" text-anchor="middle" font-size="12" fill="currentColor">(flow)</text>
<line x1="400" y1="110" x2="490" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="445" y="100" text-anchor="middle" font-size="12" fill="currentColor">CV2</text>
<rect x="490" y="70" width="100" height="80" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="540" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">Valve</text>
<text x="540" y="125" text-anchor="middle" font-size="12" fill="currentColor">+ flow path</text>
<line x1="590" y1="110" x2="680" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="635" y="100" text-anchor="middle" font-size="12" fill="currentColor">flow</text>
<rect x="680" y="70" width="100" height="80" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="730" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">Thermal</text>
<text x="730" y="125" text-anchor="middle" font-size="12" fill="currentColor">process</text>
<line x1="780" y1="110" x2="845" y2="110" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="815" y="100" text-anchor="middle" font-size="12" fill="currentColor">PV1</text>
<circle cx="635" cy="110" r="3" fill="currentColor" />
<polyline points="635,110 635,190 350,190 350,150" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="492" y="184" text-anchor="middle" font-size="12" fill="currentColor">PV2 (flow)</text>
<circle cx="810" cy="110" r="3" fill="currentColor" />
<polyline points="810,110 810,240 160,240 160,150" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowB)" />
<text x="485" y="234" text-anchor="middle" font-size="12" fill="currentColor">PV1 (temperature)</text>
</svg>

**Design rules for cascades**

1. The slave loop must be **significantly faster** than the master. A common guideline is a response-time ratio of about 3-5 or more.
2. Tune the **slave first** with the master in manual, then tune the master with the slave in cascade mode.
3. The slave's SP must be **limited** to a safe range.
4. **Initialization**: when the slave is not in cascade mode, the master's output must **track** the slave's SP to avoid a jump when cascade is re-engaged. Many blocks expose handshake terminals for this, often called initialization request and initialization value.
5. If the slave saturates, the master's integrator must be stopped using the slave's saturation or tracking feedback (external reset).

---

### Feedforward, Ratio, Split-Range, and Selector Blocks

#### Feedforward

Feedforward acts on a measured disturbance $d$ before it affects the PV:

$$u = u_{FB} + K_{ff}\cdot G_{lead/lag}(s)\,d$$

The lead-lag block aligns the dynamics of the disturbance path with those of the manipulated-variable path. Feedforward is added to the PID output (or fed into its FF terminal) and does not replace feedback.

#### Ratio Control

Maintains a fixed relationship between two flows, for example air-to-fuel:

$$SP_B = R\cdot PV_A + b$$

where $R$ is the ratio and $b$ is an optional bias. Ratio blocks normally include ratio limits and an operator-adjustable ratio setting.

#### Split-Range Control

One controller output drives two actuators over different segments of its range. For a controller output $u \in [0, 100]\%$ with a 50% split:

$$\text{Valve A} = \min(\max(2u, 0), 100),\qquad \text{Valve B} = \min(\max(2(u-50), 0), 100)$$

A typical use is heating and cooling of the same vessel, with careful treatment of the deadband at the split point.

#### Selectors and Override Control

| Block | Output | Typical Use |
| --- | --- | --- |
| Low selector | $\min(u_1, u_2)$ | Constraint protection, such as a high-pressure override reducing a flow valve |
| High selector | $\max(u_1, u_2)$ | Minimum-flow protection |
| Median selector | Median of 3 | Redundant transmitter voting |

In **override control**, a constraint controller normally sits at its output limit and takes over only when its PV approaches the constraint. The non-selected controller must be kept from winding up, using its tracking or external-reset input fed with the selector output.

---

### Alarm and Monitoring Blocks

| Alarm Type | Condition | Notes |
| --- | --- | --- |
| High-high (HH), High (H) | $PV \ge$ limit | Escalating severity levels |
| Low (L), Low-low (LL) | $PV \le$ limit | Mirrors the high alarms |
| Deviation | $\lvert SP - PV\rvert >$ limit | Detects loops that are not following setpoint |
| Rate of change | $\lvert dPV/dt\rvert >$ limit | Detects sudden process changes or sensor faults |
| Signal quality | Raw out of range, frozen, or flatlined value | Detects instrument faults |

**Alarm block features**

- **Hysteresis (deadband)** at the clear threshold prevents chattering when PV hovers near a limit.
- **On-delay** filters short excursions before declaring an alarm.
- **Latching and acknowledgement** retain an alarm until the operator acknowledges it.
- **Alarm suppression** during startup or shutdown prevents nuisance alarms.

> Process alarms in a control block are not safety functions. Safety-instrumented functions are governed by separate standards such as IEC 61511 and require dedicated safety-rated hardware and logic.

---

### Totalizer and Calculation Blocks

A **totalizer** integrates a flow rate into a volume or mass:

$$V_k = V_{k-1} + Q_k\,T_s$$

When using it, ensure that the flow's time unit matches $T_s$, use a low-flow cutoff to prevent drift from noise, make the accumulator retentive across power cycles if required, and use a wide data type (such as LREAL) for long-running totals, since REAL loses resolution as the total grows.

**Other calculation blocks:** moving average, min/max hold, function generator (lookup table with interpolation), and math blocks for compensation, such as temperature and pressure compensation of gas flow.

---

### Device Control Blocks

Device (equipment) blocks handle discrete field devices such as motors and on/off valves. They provide:

- Command inputs (start/stop, open/close) from the operator, automatic logic, or sequence
- Interlocks and permissives that can block a command
- Feedback monitoring, with a **fail-to-start** or **fail-to-open** alarm if the feedback does not arrive within a timeout
- Mode selection (manual, auto, locked-out)
- Status outputs for HMI faceplates

---

### Vendor Library Examples

The following are examples of vendor-provided blocks. Names and availability depend on the platform and version, so verify them in the manufacturer's documentation.

| Function | Siemens | Rockwell (Logix) | CODESYS |
| --- | --- | --- | --- |
| PID control | PID_Compact, PID_3Step, PID_Temp | PID, PIDE (Enhanced PID) | PID (Util library) |
| Scaling | NORM_X, SCALE_X | SCL, SCP | LIN_TRAFO |
| Ramp | Typically user-built or library-based | RMPS (Ramp/Soak) | RAMP_REAL |
| Alarm / limit monitoring | Library alarm blocks | ALM | LIMITALARM, HYSTERESIS |
| Lead-lag | Library blocks | LDLG | User-built or library-based |
| Totalizer | Library blocks | TOT | INTEGRAL, user-built |
| Selection | MIN, MAX, SEL | SEL, ESEL, SSUM, MUX | MIN, MAX, SEL |

---

### Tuning Basics

#### Process Model

Many self-regulating processes can be approximated by a first-order-plus-dead-time (FOPDT) model:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

where $K$ is the process gain, $\tau$ the time constant, and $\theta$ the dead time.

#### Tuning Methods

| Method | Procedure | Rules |
| --- | --- | --- |
| Ziegler-Nichols (closed loop) | Increase $K_p$ with P-only control until sustained oscillation. Record ultimate gain $K_u$ and period $P_u$ | PID: $K_p = 0.6K_u$, $T_i = P_u/2$, $T_d = P_u/8$. PI: $K_p = 0.45K_u$, $T_i = P_u/1.2$ |
| Open-loop step (reaction curve) | Step the manual output, fit an FOPDT model | Use model-based rules |
| Lambda (IMC-based) PI | Choose a desired closed-loop time constant $\lambda$ | $K_p = \dfrac{\tau}{K(\lambda + \theta)}$, $T_i = \tau$ |
| Relay auto-tune | Controller induces a limit cycle | Vendor auto-tune functions, behavior varies |

Ziegler-Nichols settings are aggressive and often need to be detuned in practice.

#### Sample Time Selection

A common rule of thumb is to choose $T_s$ roughly 1/10 to 1/20 of the dominant process time constant (or closed-loop time constant). Faster sampling than needed wastes CPU and amplifies noise in the derivative term, and slower sampling degrades control quality.

---

### Practical Guidelines

**Design and configuration**

1. Create **one instance per loop**, and never share an instance between loops.
2. Fix the task period and confirm actual cycle time under full load. Jitter distorts integral and derivative action.
3. Keep **engineering units** consistent across the signal chain, and document each block's units.
4. Validate parameters at the block boundary (for example $T_i \ge 0$, $OUT_{LO} < OUT_{HI}$, $T_s > 0$).
5. Define **start-up and restart behavior**: initial mode, retentive parameters, and the first-scan state of filters and integrators.
6. Propagate **signal quality** (good, uncertain, bad) from the input to downstream blocks, and drive the loop to a defined safe state on bad quality.
7. Limit the setpoint, the output, and the output rate of change to protect the process and equipment.

**Commissioning checklist**

- Verify scaling end points with a calibrator (zero, mid, span).
- Check the controller action (direct/reverse) in manual by moving the output and observing the PV trend.
- Confirm bumpless transfer in both directions and in cascade.
- Test fault handling by simulating a wire break and checking the resulting mode and output.
- Confirm anti-windup behavior by forcing saturation and then reversing the error.
- Record final tuning values and the block library version.

**Common pitfalls**

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Wrong controller direction | Output runs to a limit and the loop diverges | Verify action during commissioning |
| Execution order error in a cascade | Slave uses stale setpoint | Execute master before slave |
| Unbounded feedback wiring | Unintended one-scan delay | Make delays explicit and intentional |
| Derivative on a noisy PV | Output chatter | Use a derivative filter and PV filtering, or disable D |
| Sample time mismatch | Wrong effective $T_i$, $T_d$ | Align block $T_s$ with the real task period |
| Ignoring saturation in the master | Master windup during slave saturation | Use tracking or external-reset wiring |
| Mixing tuning values between vendors | Different response | Confirm the PID structure and time units first |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the FBD language and the function-block model (instances, inputs, outputs, internal state), and provides standard blocks such as timers, counters, and edge detectors. It does not include a standard PID block.
- **IEC 61804** defines function blocks for process control and the Electronic Device Description Language (EDDL).
- **FOUNDATION Fieldbus** defines standard function blocks (for example AI, AO, PID, and arithmetic blocks) that run in field devices.
- **IEC 61499** defines an event-driven function block model for distributed control.
- **ISA-5.1** defines instrumentation symbols and identification used on P&IDs, which loop documentation commonly references.
- **IEC 61511** governs safety instrumented systems for the process industry, separate from regulatory control blocks.

**Conclusion**

Process control blocks package the building blocks of continuous control into parameterized, stateful, reusable library elements. A reliable control loop in FBD or CFC depends on proper signal conditioning, correct controller structure and direction, protection against windup, defined mode behavior with bumpless transfer, a deterministic execution interval, and deliberate fault handling. Because block implementations are vendor-specific, always confirm algorithm structure, units, and default behavior in the platform documentation before relying on a block in a real process.

**Related Topics**

- Execution order and data-flow rules in FBD and CFC
- PID structures (ideal, series, parallel) and vendor conversion
- Auto-tuning and adaptive/gain-scheduled control
- Smith predictor and dead-time compensation
- Model predictive control blocks on PLCs
- Cascade, ratio, and override control strategy design
- Analog signal handling: sensor types, noise, grounding, and calibration
- Alarm management (ISA-18.2 / IEC 62682)
- Equipment module and device block design
- Function block library design and versioning
- HMI faceplate design for control blocks
- Loop performance monitoring and control-loop diagnostics
- Safety instrumented functions (IEC 61511) versus basic process control