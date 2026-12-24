## Test Stands and Laboratory Automation


### Overview

A **test stand** (also called a test bench or test rig) is an instrumented machine that applies controlled stimuli (speed, torque, force, pressure, temperature, voltage, flow) to a Device Under Test (DUT) and measures the response to verify performance, durability, or conformance to a specification. **Laboratory automation** applies the same control and data principles to repeatable sample-processing workflows such as liquid handling, incubation, plate movement, and analysis. A Programmable Logic Controller (PLC) is a ruggedized industrial computer that executes cyclic scan logic (read inputs, run program, write outputs). In both domains it provides deterministic sequencing, interlocking, closed-loop control, and a bridge to supervisory software that handles high-speed analysis, reporting, and enterprise integration.

| Domain | Typical Examples | Primary Control Goals |
| --- | --- | --- |
| Rotating machinery stands | Engine/motor dynamometers, gearbox and transmission rigs, pump and compressor test loops | Speed/torque control, power measurement, overspeed protection |
| Structural/fatigue stands | Servo-hydraulic and servo-electric fatigue frames, shaker tables, durability rigs | Force/displacement control, cycle counting, run-out detection |
| Environmental stands | Temperature/humidity chambers, thermal shock, salt-fog, altitude chambers | Ramp/soak profiles, cascade control, independent over-limit protection |
| Fluid/pneumatic stands | Valve flow benches, leak testers, hydraulic component rigs, burst/proof pressure test | Pressure/flow regulation, decay measurement, safe pressure venting |
| End-of-line (EOL) stations | Functional test, hipot (high-potential electrical safety test), leak, calibration, flash/programming | Short cycle time, pass/fail verdict, traceability |
| Hardware-in-the-Loop (HIL) benches | ECU/controller test with simulated plant | Real-time I/O emulation, fault injection |
| Laboratory workcells | Liquid handlers, plate hotels, incubators, centrifuges, readers, conveyors, robots | Scheduling, sample tracking, timed steps, instrument handshakes |

**Key Points**

- A test stand is a measurement system as much as a control system. Result quality depends on sensors, calibration, filtering, timing, and traceability, not only on logic correctness.
- Three kinds of limits must be kept distinct: **DUT specification limits** (pass/fail), **operator warning limits** (flag only), and **machine protection limits** (abort and safe state). They have different owners, different integrity requirements, and different responses.
- Safety functions (guard locking, emergency stop, overspeed, overpressure, over-temperature) must not rely solely on standard PLC logic. Use safety-rated devices or independent hardware limiters appropriate to the risk assessment.
- Regulated laboratories add data-integrity, validation, and audit-trail obligations. The software and its change control are part of the compliance scope.

### System Architecture

(svg_diagram) Test Stand and Laboratory Automation Architecture is shown in the following illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Test Stand and Laboratory Automation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Test Stand and Laboratory Automation Architecture (svg_diagram)</text>
<rect x="40" y="44" width="720" height="60" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="400" y="70" text-anchor="middle" font-weight="bold" fill="#111111">Enterprise Layer: LIMS, ELN, MES, Report Database, Calibration Management</text>
<text x="400" y="90" text-anchor="middle" fill="#111111">Test orders, recipes, results, audit trail</text>
<rect x="40" y="136" width="720" height="70" rx="6" fill="#efe8fb" stroke="#6b46c1" />
<text x="400" y="162" text-anchor="middle" font-weight="bold" fill="#111111">Supervisory Layer: Test Sequencer, HMI/SCADA, High-Speed DAQ, Historian</text>
<text x="400" y="184" text-anchor="middle" fill="#111111">Recipe download, result upload, analysis, reporting</text>
<rect x="40" y="238" width="440" height="80" rx="8" fill="#fff4e0" stroke="#c05621" stroke-width="2" />
<text x="260" y="266" text-anchor="middle" font-weight="bold" fill="#111111">Control PLC</text>
<text x="260" y="286" text-anchor="middle" fill="#111111">Sequencing, interlocks, PID, motion, alarms</text>
<text x="260" y="304" text-anchor="middle" fill="#111111">Recipe execution, local buffering</text>
<rect x="500" y="238" width="260" height="80" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="630" y="266" text-anchor="middle" font-weight="bold" fill="#111111">Safety PLC / Safety Relays</text>
<text x="630" y="286" text-anchor="middle" fill="#111111">E-stop, guard locking, STO,</text>
<text x="630" y="304" text-anchor="middle" fill="#111111">overspeed / overpressure trips</text>
<rect x="40" y="350" width="720" height="60" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="400" y="376" text-anchor="middle" font-weight="bold" fill="#111111">Field Layer: Remote I/O, Signal Conditioners, Drives, Valves, Instrument Interfaces</text>
<text x="400" y="396" text-anchor="middle" fill="#111111">PROFINET, EtherNet/IP, EtherCAT, IO-Link, RS-485</text>
<rect x="40" y="426" width="720" height="40" rx="6" fill="#f2f2f2" stroke="#555555" />
<text x="400" y="451" text-anchor="middle" font-weight="bold" fill="#111111">DUT and Stand: Sensors, Actuators, Dynamometer, Chamber, Robot, Liquid Handler</text>
<line x1="400" y1="104" x2="400" y2="134" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<text x="412" y="124" fill="#444444">SQL, REST, SiLA 2</text>
<line x1="260" y1="206" x2="260" y2="236" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<text x="272" y="226" fill="#444444">OPC UA, Modbus TCP, EtherNet/IP</text>
<line x1="260" y1="318" x2="260" y2="348" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="630" y1="318" x2="630" y2="348" stroke="#c53030" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#ar)" />
<line x1="480" y1="278" x2="498" y2="278" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<line x1="400" y1="410" x2="400" y2="424" stroke="#333333" stroke-width="1.5" marker-start="url(#ar)" marker-end="url(#ar)" />
<text x="640" y="228" fill="#c53030">Red dashed: safety path</text>
</svg>

#### Division of Responsibilities

| Function | PLC | Supervisory PC / DAQ | Safety System |
| --- | --- | --- | --- |
| Deterministic sequencing and interlocks | Primary | Requests only | Overrides |
| Closed-loop control (temperature, pressure, speed) | Primary for slow/medium loops | Setpoints, tuning UI | Independent limits |
| High-speed sampling (kHz and above), FFT, waveform capture | Limited | Primary | None |
| Recipe/test-plan authoring and versioning | Executes | Primary | None |
| Pass/fail verdict | Often (simple limits) | Often (complex analysis) | None |
| Archiving, reports, audit trail | Local buffer | Primary | None |
| Emergency stop, guard locking, safe torque off | Status only | None | Primary |

#### PLC-Based vs PC-Based vs Hybrid

| Approach | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- |
| PLC-centric | Rugged, deterministic, long lifecycle, familiar to maintenance staff | Limited high-speed capture, analysis, and flexible reporting | Production EOL, environmental chambers, simple rigs |
| PC/DAQ-centric (for example, LabVIEW, PXI, or custom software) | High-speed acquisition, rich analysis, rapid test development | Weaker real-time determinism and long-term OS maintenance | R&D, characterization, validation labs |
| Hybrid (PLC for control and safety, PC for DAQ and test management) | Combines determinism and analysis flexibility | Needs clean interface, time alignment, and version management | Most modern test stands |

### Instrumentation and Signal Chain

#### Common Sensors

| Quantity | Sensor | Typical Output | Notes |
| --- | --- | --- | --- |
| Temperature | RTD (Pt100/Pt1000), thermocouple (K, J, T) | Resistance, millivolts | Thermocouples need cold-junction compensation; RTDs need lead-wire compensation (3 or 4 wire) |
| Pressure | Strain-gauge or piezoresistive transmitter | 4–20 mA, 0–10 V | Select range with margin for overpressure; use burst-rated devices |
| Force/load | Load cell (strain-gauge bridge) | mV/V | Needs bridge amplifier or bridge input module |
| Torque | Rotary torque flange, reaction torque cell | mV/V, frequency, or digital | Rotary transducers may output digital with high bandwidth |
| Displacement | LVDT, magnetostrictive, potentiometric | Voltage, current, SSI | Servo-hydraulic stands favor LVDT or magnetostrictive |
| Speed/position | Incremental or absolute encoder, tachometer | Pulses, SSI, EnDat, BiSS | High-speed counter inputs may be needed |
| Flow | Coriolis, turbine, differential pressure | Pulse, 4–20 mA, fieldbus | Mass flow needs density and temperature validity |
| Electrical | Power analyzer, shunt, current transformer | Digital link or analog | Power measurements often use a dedicated analyzer |
| Weight (lab) | Balance, load cell | RS-232/Ethernet ASCII | Gravimetric verification for dispensing |

#### Signal Conversion Fundamentals

**RTD resistance (Callendar–Van Dusen, temperatures at or above 0 °C, IEC 60751 coefficients):**

$$R(T)=R_0\left(1+AT+BT^2\right),\quad A=3.9083\times10^{-3},\; B=-5.775\times10^{-7}$$

**Example:** For a Pt100 ($R_0=100\ \Omega$) at $T=100\ ^\circ\mathrm{C}$:

$$R=100\left(1+0.39083-0.005775\right)\approx138.51\ \Omega$$

**Quarter-bridge strain gauge (approximate, small strain):**

$$\frac{V_{out}}{V_{ex}}\approx\frac{GF\cdot\varepsilon}{4}$$

**Example:** For gauge factor $GF=2.0$, strain $\varepsilon=1000\ \mu\varepsilon=10^{-3}$, and excitation $V_{ex}=5\ \mathrm{V}$:

$$V_{out}\approx5\cdot\frac{2.0\cdot10^{-3}}{4}=2.5\ \mathrm{mV}$$

**Load cell output (full bridge):** output is proportional to load fraction.

$$V_{out}=S\cdot V_{ex}\cdot\frac{F}{F_{cap}}$$

where $S$ is the rated sensitivity (commonly about 2 mV/V). For $S=2\ \mathrm{mV/V}$, $V_{ex}=10\ \mathrm{V}$, and $F_{cap}=10\ \mathrm{kN}$, a 3 kN load gives $2\cdot10\cdot0.3=6\ \mathrm{mV}$.

**Analog-to-digital resolution** for an $N$-bit converter over an engineering span $FS$:

$$LSB=\frac{FS}{2^{N}}$$

**Example:** A 0–100 bar transmitter on a 16-bit channel gives $100/65536\approx0.0015\ \mathrm{bar}$ per count. Noise, linearity, and sensor accuracy typically dominate before converter resolution does.

**Sampling:** To avoid aliasing, the sample rate must satisfy $f_s\ge2f_{max}$, and practical systems use several times that. Analog anti-alias filtering belongs before the converter. For a PLC cyclic task of period $T_s$, the effective Nyquist frequency is $\frac{1}{2T_s}$. [Inference] Content above roughly one-tenth of the task rate is usually better captured by a dedicated high-speed module or DAQ.

**First-order low-pass digital filter:**

$$y_k=y_{k-1}+\alpha\,(x_k-y_{k-1}),\qquad \alpha=\frac{\Delta t}{\tau+\Delta t}$$

Filtering adds lag. Do not place heavy filters in the path of protection logic, where response time matters.

#### Scaling with Fault Detection

NAMUR NE 43 defines 3.8–20.5 mA as the valid measurement range for 4–20 mA devices, with failure signaling at or below 3.6 mA or at or above 21 mA. The following function block scales raw counts and flags wire break and over-range. Raw count ranges depend on the analog module, so treat the threshold values as configuration.

```iecst
FUNCTION_BLOCK FB_ScaleAI
VAR_INPUT
    iRaw            : INT;    // raw counts from analog module
    iRawLow         : INT;    // counts at 4 mA (span low)
    iRawHigh        : INT;    // counts at 20 mA (span high)
    rEngLow         : REAL;   // engineering value at span low
    rEngHigh        : REAL;   // engineering value at span high
    iWireBreakBelow : INT;    // counts below which the loop is treated as open
    iOverRangeAbove : INT;    // counts above which the signal is treated as over-range
END_VAR
VAR_OUTPUT
    rValue      : REAL;       // last valid scaled value (held when invalid)
    xValid      : BOOL;
    xWireBreak  : BOOL;
    xOverRange  : BOOL;
END_VAR
VAR
    rRaw, rLo, rHi : REAL;
END_VAR

rRaw := INT_TO_REAL(iRaw);
rLo  := INT_TO_REAL(iRawLow);
rHi  := INT_TO_REAL(iRawHigh);

xWireBreak := iRaw < iWireBreakBelow;
xOverRange := iRaw > iOverRangeAbove;
xValid     := NOT xWireBreak AND NOT xOverRange AND (rHi <> rLo);

IF xValid THEN
    rValue := rEngLow + (rRaw - rLo) * (rEngHigh - rEngLow) / (rHi - rLo);
END_IF
```

**Notes:** Behavior of out-of-range values and analog module diagnostics varies by hardware. A control loop or pass/fail routine should treat `xValid = FALSE` as a fault, not as a low reading.

### Test Sequencing and Recipe Management

#### ISA-88 Refresher

ISA-88 (IEC 61512) is the batch control standard. It separates a **procedural model** (procedure, unit procedure, operation, phase) from a **physical model** (equipment modules, control modules) and keeps recipes (data) separate from equipment logic (code). The same separation suits test stands: the equipment logic provides reusable actions such as "ramp temperature," "hold pressure," and "measure channel," while the **test recipe** is data that selects and parameterizes them. Changing a test then does not require changing validated PLC code.

#### Test Sequence State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Preparing: Start requested and recipe valid
    Preparing --> Conditioning: DUT present, interlocks OK, calibration valid
    Preparing --> Aborting: Precheck failed
    Conditioning --> Running: Setpoints stable
    Running --> Holding: Hold command or soft alarm
    Holding --> Running: Resume
    Running --> Evaluating: Last step complete
    Running --> Aborting: Abort limit or E-stop
    Holding --> Aborting: Abort
    Evaluating --> Completing: Verdict computed
    Aborting --> Aborted: Safe state reached
    Completing --> Complete: Record saved
    Aborted --> Idle: Reset and acknowledge
    Complete --> Idle: DUT removed
```

#### Operating Modes

| Mode | Purpose | Typical Restrictions |
| --- | --- | --- |
| Automatic | Execute a recipe unattended | Guards closed and locked, calibration valid, recipe approved |
| Manual/Setup | Jog axes, open valves, tune loops | Reduced speed/pressure/power, enabling device, door interlocks retained |
| Maintenance/Calibration | Sensor calibration, brake tests, leak checks of the stand itself | Results flagged as non-production, restricted access level |
| Simulation/Dry run | Execute the sequence with simulated measurements | No hazardous energy, clearly marked on HMI and in the data record |

Mode changes should be allowed only in a defined idle or safe state, and the active mode should be written into every result record.

#### Recipe Data Structure

```iecst
TYPE E_StepType : (STEP_NONE := 0, STEP_RAMP := 1, STEP_SOAK := 2, STEP_DWELL := 3,
                   STEP_MEASURE := 4, STEP_WAIT_EVENT := 5);
END_TYPE

TYPE ST_TestStep :
STRUCT
    eType        : E_StepType;
    rTarget      : REAL;      // setpoint in engineering units
    rDuration    : REAL;      // s (ramp time, soak time, or dwell)
    rTolerance   : REAL;      // stability band (EU), 0 = disabled
    rLimitLow    : REAL;      // DUT pass/fail low limit (measure steps)
    rLimitHigh   : REAL;      // DUT pass/fail high limit
    rAbortLow    : REAL;      // machine/test protection limits
    rAbortHigh   : REAL;
    iMeasChannel : INT;
END_STRUCT
END_TYPE

TYPE ST_Recipe :
STRUCT
    sName      : STRING[32];
    sVersion   : STRING[16];
    iStepCount : INT;
    aSteps     : ARRAY[1..50] OF ST_TestStep;
END_STRUCT
END_TYPE
```

Recipes should be versioned, checksummed, and approved before use in production. The executing PLC should reject recipes that fail range validation (for example, setpoints beyond stand capability or abort limits wider than hardware protection settings).

#### Ramp/Soak Profile Runner

This function block executes ramp and soak steps from a recipe. Soak timing is "guaranteed": the soak timer runs only while the process variable is inside the tolerance band.

```iecst
FUNCTION_BLOCK FB_ProfileRunner
VAR_INPUT
    xStart  : BOOL;
    xHold   : BOOL;
    xAbort  : BOOL;
    rPV     : REAL;      // measured process value
    rDt     : REAL;      // execution period, s
END_VAR
VAR_IN_OUT
    Recipe  : ST_Recipe;
END_VAR
VAR_OUTPUT
    rSP      : REAL;     // setpoint sent to the controller
    iStep    : INT;
    xDone    : BOOL;
    xFault   : BOOL;
    xAborted : BOOL;
END_VAR
VAR
    iState   : INT := 0;
    rT       : REAL;
    rSP0     : REAL;
END_VAR

IF xAbort AND iState <> 0 AND iState < 90 THEN
    iState := 92;
END_IF

CASE iState OF
0:  // Idle
    xDone := FALSE; xFault := FALSE; xAborted := FALSE;
    IF xStart AND Recipe.iStepCount >= 1 AND Recipe.iStepCount <= 50 THEN
        iStep := 1; rSP := rPV; iState := 10;
    END_IF

10: // Load step
    IF iStep > Recipe.iStepCount THEN
        xDone := TRUE; iState := 90;
    ELSE
        rT := 0.0; rSP0 := rSP; iState := 20;
    END_IF

20: // Execute step
    CASE Recipe.aSteps[iStep].eType OF
    STEP_RAMP:
        IF NOT xHold THEN rT := rT + rDt; END_IF
        IF Recipe.aSteps[iStep].rDuration > 0.0 THEN
            rSP := rSP0 + (Recipe.aSteps[iStep].rTarget - rSP0)
                   * MIN(rT / Recipe.aSteps[iStep].rDuration, 1.0);
            IF rT >= Recipe.aSteps[iStep].rDuration THEN
                iStep := iStep + 1; iState := 10;
            END_IF
        ELSE
            rSP := Recipe.aSteps[iStep].rTarget;
            iStep := iStep + 1; iState := 10;
        END_IF

    STEP_SOAK:
        rSP := Recipe.aSteps[iStep].rTarget;
        IF NOT xHold AND (Recipe.aSteps[iStep].rTolerance <= 0.0
           OR ABS(rPV - rSP) <= Recipe.aSteps[iStep].rTolerance) THEN
            rT := rT + rDt;
        END_IF
        IF rT >= Recipe.aSteps[iStep].rDuration THEN
            iStep := iStep + 1; iState := 10;
        END_IF

    ELSE
        xFault := TRUE; iState := 91;   // unsupported step type for this runner
    END_CASE

90, 91, 92: // Done, fault, aborted
    xAborted := (iState = 92);
    IF NOT xStart THEN iState := 0; END_IF
END_CASE
```

**Notes:** On abort, the setpoint is frozen and the safe response (venting, heater off, torque off) belongs to the equipment-level logic and independent protection, not to this block. Retentive behavior after power loss is application-specific. Many test standards require that an interrupted test be invalidated, not resumed.

### Closed-Loop Control in Test Stands

#### PID Block with Anti-Windup and Bumpless Transfer

A Proportional-Integral-Derivative (PID) controller computes an output from the error between setpoint and process variable. Test stands often saturate actuators (heaters at full power, valves fully open), so **anti-windup** matters. Derivative action on measurement avoids kicks on setpoint changes.

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    rSP, rPV           : REAL;
    rKp                : REAL;     // proportional gain (output units per EU)
    rTi                : REAL;     // integral time, s (0 = no integral)
    rTd                : REAL;     // derivative time, s (0 = no derivative)
    rDt                : REAL;     // execution period, s (must be > 0)
    rOutMin, rOutMax   : REAL;
    xAuto              : BOOL;
    rManOut            : REAL;
    rFF                : REAL;     // feedforward term in output units
END_VAR
VAR_OUTPUT
    rOut               : REAL;
END_VAR
VAR
    rI, rPVprev, rDfilt : REAL;
    rE, rP, rD, rDraw, rTf, rUnsat, rSat : REAL;
    xFirst             : BOOL := TRUE;
    rN                 : REAL := 10.0;   // derivative filter ratio
END_VAR

rE := rSP - rPV;
IF xFirst THEN rPVprev := rPV; rDfilt := 0.0; xFirst := FALSE; END_IF

IF NOT xAuto THEN
    // Manual: track output so the switch to automatic is bumpless
    rOut    := LIMIT(rOutMin, rManOut, rOutMax);
    rI      := rOut - rKp * rE - rFF;
    rPVprev := rPV;
ELSE
    rP     := rKp * rE;
    rDraw  := (rPV - rPVprev) / rDt;
    rTf    := rTd / rN;
    rDfilt := rDfilt + (rDt / (rTf + rDt)) * (rDraw - rDfilt);
    rD     := -rKp * rTd * rDfilt;

    rUnsat := rP + rI + rD + rFF;
    rSat   := LIMIT(rOutMin, rUnsat, rOutMax);

    // Conditional integration: integrate unless saturated in the direction of the error
    IF rTi > 0.0 AND ( (rUnsat = rSat)
                    OR ((rUnsat > rOutMax) AND (rE < 0.0))
                    OR ((rUnsat < rOutMin) AND (rE > 0.0)) ) THEN
        rI := rI + (rKp / rTi) * rE * rDt;
    END_IF

    rOut    := rSat;
    rPVprev := rPV;
END_IF
```

Most PLC platforms ship a tested PID instruction with autotuning. Prefer the vendor block where available, and use custom code only when its behavior is fully specified and validated.

#### Tuning with the SIMC Rules

For a process approximated as first-order plus dead time (process gain $k$, time constant $\tau$, dead time $\theta$), the Skogestad IMC (SIMC) rules give:

$$K_c=\frac{1}{k}\cdot\frac{\tau}{\tau_c+\theta},\qquad T_i=\min\left(\tau,\;4(\tau_c+\theta)\right)$$

where $\tau_c$ is the desired closed-loop time constant (a common starting choice is $\tau_c=\theta$ for tight but robust control).

**Example:** A chamber with $k=2\ ^\circ\mathrm{C}/\%$, $\tau=120\ \mathrm{s}$, $\theta=10\ \mathrm{s}$, and $\tau_c=10\ \mathrm{s}$:

$$K_c=\frac{1}{2}\cdot\frac{120}{20}=3.0\ \%/^\circ\mathrm{C},\qquad T_i=\min(120,80)=80\ \mathrm{s}$$

#### Control Structures Used in Test Stands

| Structure | Use | Notes |
| --- | --- | --- |
| Cascade (outer: product/DUT temperature, inner: air temperature) | Environmental chambers | Inner loop must be faster than the outer loop; limit the inner setpoint range |
| Feedforward | Disturbance compensation (for example, known load change or inertia torque) | Added to the PID output; verify sign and scaling |
| Gain scheduling | Nonlinear plants such as pneumatic volume vs pressure | Switch tuning by operating point with smooth interpolation |
| Rate-limited setpoint | Protect DUT from thermal or mechanical shock | Ramp generator in front of the PID |
| Split-range | One loop drives two actuators (heat and cool) | Define a dead band to prevent simultaneous heating and cooling |
| Override/limit control | Keep a secondary variable (for example, pressure) within bounds | Min/max selectors with anti-windup on the unselected controller |

### Rotating Machinery and Dynamometers

A dynamometer applies or absorbs torque on a rotating DUT (engine, electric motor, gearbox, pump). Modern stands use AC regenerative dynamometers, driven by four-quadrant drives that can both absorb and supply power, or eddy-current or hydraulic absorbers for absorption only.

**Shaft power** with torque $T$ in N·m and speed $n$ in rpm:

$$P_{kW}=\frac{T\cdot n}{9549.3}$$

**Example:** At $T=250\ \mathrm{N\cdot m}$ and $n=3000\ \mathrm{rpm}$: $P=\frac{250\cdot3000}{9549.3}\approx78.5\ \mathrm{kW}$.

**Acceleration torque** from rotating inertia $J$:

$$T_{acc}=J\cdot\alpha,\qquad \alpha=\frac{2\pi\,\Delta n}{60\,\Delta t}$$

**Example:** For $J=0.5\ \mathrm{kg\cdot m^2}$ accelerating 0 to 3000 rpm in 5 s: $\alpha=62.8\ \mathrm{rad/s^2}$ and $T_{acc}=31.4\ \mathrm{N\cdot m}$. This torque is in addition to the load torque and may be significant for dynamic cycles.

**Reaction torque measurement** with a stator-mounted load cell on a lever arm $L$ uses $T=F\cdot L$. It includes bearing and windage losses of the dynamometer, so inline torque flanges are preferred for high accuracy.

#### Control Modes

| Dyno Mode | DUT Mode | Typical Test |
| --- | --- | --- |
| Speed control | DUT sets torque (throttle, current limit) | Engine steady-state mapping, full-load curve |
| Torque control | DUT sets speed (motor drive speed reference) | Electric motor efficiency map |
| Constant power | Varies | Traction and generator characterization |
| Road-load simulation | Vehicle or powertrain | Dyno applies $F=A+Bv+Cv^2$ plus grade; coefficients from coast-down testing |
| Transient/replay | Drive-cycle following | Setpoint profile with tight tracking; dedicated dyno controller usually runs the fast loop |

A dedicated dynamometer controller typically closes the speed/torque loop at kHz rates, while the PLC handles the stand sequence: cooling water, lubrication, ventilation, fuel or battery conditioning, guard status, and test-cell safety.

**Key Points**

- Rotating shafts store large energy. Guards, shaft-failure containment, and guard locking are mandatory design considerations, assessed per ISO 12100 risk assessment and the applicable machinery standards.
- Overspeed and overtorque trips should be independent of the PLC program (for example, a speed relay on the dyno drive or a safety-rated speed monitor).
- Torsional resonances of the shaft train can cause failures even at power levels well within rating. Coupling selection and critical-speed avoidance are mechanical design tasks, and the PLC should enforce resonance speed-skip bands if the design requires them.

### Servo-Hydraulic and Fatigue Test Stands

A servo-hydraulic stand controls force, displacement, or strain with a servo valve fed by a Hydraulic Power Unit (HPU). A dedicated digital controller typically closes the inner loop at 1 kHz or faster, and the PLC supervises the surrounding system.

**Hydraulic power estimate:** with pressure $p$ in bar and flow $Q$ in L/min, hydraulic power in kW is $\frac{p\cdot Q}{600}$.

**Example:** At 210 bar and 60 L/min: $P_{hyd}=\frac{210\cdot60}{600}=21\ \mathrm{kW}$. With a 0.85 overall pump/motor efficiency, electrical input is about 24.7 kW.

#### HPU and Stand Supervision Sequence

1. Verify oil level, oil temperature, and filter differential pressure.
2. Start the pump at low pressure (unloaded start) and confirm flow or pressure rise within a timeout.
3. Ramp to working pressure in stages, checking for leaks and accumulator charge.
4. Enable the servo controller only after the DUT is gripped, guards are locked, and force/displacement limits are armed.
5. On stop or fault, ramp the actuator to a safe position or load (typically zero force), then lower pressure and dump accumulators through a monitored valve.

#### Fatigue Parameters and Cycle Counting

- **Stress ratio:** $R=\frac{\sigma_{min}}{\sigma_{max}}$. Fully reversed loading has $R=-1$.
- **Run-out** is a predetermined number of cycles (commonly in the range of $10^6$ to $10^7$ for many materials) after which the specimen is considered to have survived.
- **Duration:** $10^7$ cycles at 20 Hz takes $\frac{10^7}{20}=5\times10^5\ \mathrm{s}\approx5.8$ days, so reliability, unattended operation, and restart behavior matter.

A Schmitt-trigger (hysteresis) cycle counter is robust against noise:

```iecst
// Execute at a rate well above the test frequency (for example, at least 20 samples per cycle)
IF NOT xHigh AND rSignal > (rLevel + rHyst) THEN
    xHigh := TRUE;
    diCycles := diCycles + 1;
ELSIF xHigh AND rSignal < (rLevel - rHyst) THEN
    xHigh := FALSE;
END_IF
```

The hysteresis band must exceed sensor noise but remain smaller than the cycle amplitude. For variable-amplitude spectra, rainflow counting is performed on the supervisory PC or in post-processing.

**Failure detection:** common triggers are a drop in stiffness (force amplitude falling at fixed displacement), displacement drift beyond a threshold, or an error-signal limit exceeded (the controller cannot track). These should stop the test and record cycles-to-failure.

### Environmental Test Chambers

Chambers control temperature and often humidity according to a ramp/soak profile. Typical hardware includes electric heaters, a mechanical refrigeration system (often cascade refrigeration for low temperatures), a circulation fan, and a humidifier/dehumidifier.

**Heating power estimate** for a thermal mass $m$ with specific heat $c_p$ over a temperature rise $\Delta T$ in time $t$ (ignoring losses and chamber mass):

$$P\approx\frac{m\,c_p\,\Delta T}{t}$$

**Example:** An aluminum load of 100 kg ($c_p\approx900\ \mathrm{J/(kg\cdot K)}$) heated by 100 K in 30 minutes: $P\approx\frac{100\cdot900\cdot100}{1800}=5\ \mathrm{kW}$ for the load alone. Chamber walls, air, and fixtures add to this.

| Topic | Practice |
| --- | --- |
| Control structure | Cascade with product (or air) temperature as outer loop and heater/refrigeration as inner loops; split-range for heat/cool with a dead band |
| Humidity | Control dew point or relative humidity by steam injection or water spray and dehumidification, within the chamber's published temperature-humidity envelope; avoid condensation on the DUT by limiting cooling rate relative to dew point |
| Refrigeration | Compressor short-cycle protection, staged capacity, defrost handling, and pressure cutouts |
| Independent protection | A separate over-temperature limiter (own sensor, own contactor) that cuts heater power independent of the PLC |
| Profile accuracy | Guaranteed soak and ramp-rate monitoring (°C/min) so deviations are recorded and can invalidate the test |
| Powered DUT | Interface for DUT power, DUT monitoring, and "DUT failure" abort conditions (for example, DUT overcurrent) |

### End-of-Line and Leak Testing

EOL stations verify each manufactured unit before shipment. The key requirements are **short cycle time, repeatable verdicts, and complete traceability**.

#### Typical EOL Station Sequence

1. Scan the unit serial number and verify the routing (the unit passed all upstream stations).
2. Clamp and connect the DUT (pneumatic/electrical connectors, fixture presence sensors).
3. Confirm fixture and instrument calibration status.
4. Run the test steps (for example, leak, functional, electrical safety).
5. Evaluate against limits with the configured decision rule.
6. Write the result record, label or mark the unit, and route to pass or reject.
7. Enforce retest policy (for example, a maximum number of retests before quarantine).

#### Pressure-Decay Leak Test

The test pressurizes the DUT, isolates it, waits for thermal and mechanical stabilization, and measures pressure drop over a measurement time. The leak rate is approximately:

$$Q=\frac{V\cdot\Delta P}{\Delta t}$$

where $V$ is the total test volume (DUT plus tubing and fixture), $\Delta P$ the pressure drop, and $\Delta t$ the measurement time.

**Example:** For $V=0.5\ \mathrm{L}$, $\Delta P=0.2\ \mathrm{mbar}$ over $\Delta t=10\ \mathrm{s}$:

$$Q=\frac{0.5\cdot0.2}{10}=0.01\ \mathrm{mbar\cdot L/s}\approx0.59\ \mathrm{sccm}$$

using the conversion $1\ \mathrm{mbar\cdot L/s}\approx59.2\ \mathrm{sccm}$.

**Thermal effects dominate small leaks.** From the ideal gas relation at constant volume, $\frac{\Delta P}{P}\approx\frac{\Delta T}{T}$. At 2000 mbar absolute and 300 K, a 1 K temperature change shifts the pressure by about 6.7 mbar, which is 30 times larger than the 0.2 mbar leak signal in the example. Stabilization time, temperature compensation, or a reference (master) part comparison is therefore essential.

| Leak Test Method | Principle | Notes |
| --- | --- | --- |
| Pressure decay | Absolute pressure drop over time | Simple; sensitive to temperature and volume |
| Differential pressure | Compare DUT with a reference volume | Cancels common-mode thermal effects |
| Mass flow | Measure make-up flow to hold pressure | Good for larger leaks and fast tests |
| Tracer gas (helium or hydrogen mixtures) | Detect escaping tracer | Very sensitive; needs sniffer or chamber and gas handling safety |

**Safety note:** Pressurized tests require pressure-rated fixtures, an independent relief device, and a verified vent path. Hipot (high-voltage) tests require interlocked enclosures, discharge of stored charge, and control of access during energized states.

### Hardware-in-the-Loop and Functional Test Benches

HIL benches test a controller (ECU, PLC, drive) by connecting its real I/O to a real-time simulator of the plant. Typical capabilities include analog/digital I/O emulation, CAN or other bus simulation, PWM measurement, and **fault injection** (open circuit, short to supply, short to ground) through relay matrices. The PLC on such a bench usually handles relay sequencing, power supply control, safety, and test-case orchestration, while the real-time simulator runs the plant model.

PLC programs themselves are tested by *virtual commissioning* and software-in-the-loop (SIL) approaches, where a simulated plant replaces the real machine before site installation. Tool support and fidelity vary by vendor.

### Data Acquisition, Logging, and Traceability

#### Timing and Determinism

A PLC samples inputs once per scan or per fast task, so the sampling instant and jitter depend on the task configuration. Options for better timing include:

- Dedicated high-speed analog/counter modules that buffer samples in hardware and deliver blocks to the PLC.
- Time-stamped inputs or oversampling modules (availability varies by vendor).
- Distributed clocks (EtherCAT) or IEEE 1588 Precision Time Protocol (PTP) to align timestamps across devices.
- A separate DAQ system that records high-speed data while the PLC provides event markers and step context.

#### Trigger-Based Capture with Pre-Trigger Buffer

```iecst
FUNCTION_BLOCK FB_TriggerCapture
VAR_INPUT
    xArm       : BOOL;
    xTrigger   : BOOL;
    rSample    : REAL;
    iPostCount : INT;       // samples to record after the trigger (1..999)
END_VAR
VAR_IN_OUT
    aBuf       : ARRAY[0..999] OF REAL;
END_VAR
VAR_OUTPUT
    xDone      : BOOL;
    iTrigIndex : INT;       // buffer index of the trigger sample
    iHeadOut   : INT;       // next write index; oldest sample when the buffer has wrapped
END_VAR
VAR
    iHead  : INT := 0;
    iPost  : INT := 0;
    iState : INT := 0;      // 0 idle, 1 armed (circular fill), 2 post-trigger, 3 done
END_VAR

CASE iState OF
0:  xDone := FALSE; iHead := 0;
    IF xArm THEN iState := 1; END_IF

1:  aBuf[iHead] := rSample;
    IF xTrigger THEN
        iTrigIndex := iHead;
        iPost      := iPostCount;
        iState     := 2;
    ELSIF NOT xArm THEN
        iState := 0;
    END_IF
    iHead := (iHead + 1) MOD 1000;

2:  aBuf[iHead] := rSample;
    iHead := (iHead + 1) MOD 1000;
    iPost := iPost - 1;
    IF iPost <= 0 THEN iState := 3; xDone := TRUE; END_IF

3:  IF NOT xArm THEN iState := 0; END_IF
END_CASE

iHeadOut := iHead;
```

Pre-trigger depth is the buffer length minus `iPostCount`. Run this block in a fixed-period task so that sample spacing is known.

#### Running Statistics (Welford's Algorithm)

Welford's method updates the mean and variance numerically stably without storing all samples:

```iecst
iN     := iN + 1;
rDelta := rX - rMean;
rMean  := rMean + rDelta / DINT_TO_LREAL(iN);
rM2    := rM2 + rDelta * (rX - rMean);
IF iN > 1 THEN
    rStd := SQRT(rM2 / DINT_TO_LREAL(iN - 1));   // sample standard deviation
END_IF
```

Use `LREAL` for `rMean`, `rDelta`, `rM2`, and `rStd` when long runs are expected, to limit round-off.

#### Process Capability

For a specification with upper and lower limits $USL$ and $LSL$, process mean $\mu$, and standard deviation $\sigma$:

$$C_p=\frac{USL-LSL}{6\sigma},\qquad C_{pk}=\min\left(\frac{USL-\mu}{3\sigma},\;\frac{\mu-LSL}{3\sigma}\right)$$

**Example:** $USL=10.5$, $LSL=9.5$, $\mu=10.1$, $\sigma=0.12$ gives $C_p=1.39$ and $C_{pk}=\min(1.11,\,1.67)=1.11$. The process is capable but off-center toward the upper limit.

#### Test Record Contents

| Field | Purpose |
| --- | --- |
| Test ID, DUT serial, lot/batch | Identification and genealogy |
| Operator and access level | Attribution |
| Recipe name and version (with checksum) | Reproducibility |
| PLC program and parameter version | Software configuration at time of test |
| Stand/station ID and operating mode | Equipment traceability and non-production flagging |
| Instrument tags and calibration due dates | Measurement validity |
| Start/end timestamps (with time source) | Contemporaneous record |
| Measured values, limits, units, and per-step verdicts | Result evidence |
| Alarms, holds, aborts, and manual interventions | Context for the verdict |
| Overall verdict and retest count | Disposition |

**Output** (illustrative record structure):

```plaintext
{
  "testId": "T-2026-004217",
  "dutSerial": "PMP-88213",
  "station": "EOL-03",
  "mode": "AUTOMATIC",
  "recipe": {"name": "PumpEOL", "version": "1.4", "checksum": "9f3a1c"},
  "plcSoftwareVersion": "3.2.1",
  "start": "2026-11-23T08:14:07Z",
  "end": "2026-11-23T08:14:49Z",
  "steps": [
    {"step": 3, "name": "LeakDecay", "value": 0.42, "unit": "sccm",
     "limitHigh": 0.60, "verdict": "PASS"},
    {"step": 5, "name": "FlowAt3bar", "value": 11.8, "unit": "L/min",
     "limitLow": 12.0, "verdict": "FAIL"}
  ],
  "alarms": [],
  "verdict": "FAIL",
  "retest": 0
}
```

#### Data Integrity (ALCOA+)

Regulated environments use the ALCOA+ principles: data should be **A**ttributable, **L**egible, **C**ontemporaneous, **O**riginal, and **A**ccurate, plus complete, consistent, enduring, and available. Practical measures include write-once result storage, time synchronization, audit trails for parameter and recipe changes, user authentication, and a store-and-forward buffer on the PLC or edge device to prevent data loss during network outages.

#### Common File and Interface Formats

| Format/Interface | Typical Use |
| --- | --- |
| CSV | Simple exports, human-readable |
| HDF5, TDMS, ASAM MDF4 | Large, structured, high-rate measurement data (selection depends on toolchain) |
| SQL database | Result records and traceability |
| OPC UA | Structured, secure data exchange with supervisory systems and historians |
| MQTT | Lightweight telemetry to edge/cloud platforms |

### Calibration and Measurement Uncertainty

Calibration compares an instrument against a reference of known, traceable accuracy. Test stands that make pass/fail decisions should track every critical instrument's calibration due date and prevent production testing when a critical calibration has expired.

**Combined standard uncertainty** (independent contributions, root-sum-square) and **expanded uncertainty** with coverage factor $k$ (commonly $k=2$ for about 95 % coverage):

$$u_c=\sqrt{u_{ref}^2+u_{res}^2+u_{rep}^2+\dots},\qquad U=k\cdot u_c$$

**Example:** With $u_{ref}=0.05$, $u_{res}=0.03$, and $u_{rep}=0.04$ bar: $u_c=\sqrt{0.0025+0.0009+0.0016}=0.071$ bar and $U=0.141$ bar.

**Test Uncertainty Ratio (TUR)** compares tolerance to uncertainty. A common guideline is a ratio of about 4:1 or better:

$$TUR=\frac{USL-LSL}{2U}$$

**Guard banding:** When measurement uncertainty is comparable to the tolerance, a decision rule such as acceptance only if the measured value lies inside the limits reduced by $U$ avoids false accepts. For $USL=10.0$ bar and $U=0.141$ bar, accept only if the reading is at or below $9.859$ bar. ILAC-G8 describes decision rules and statements of conformity for laboratories. The rule applied must be defined in the test procedure and implemented in one validated place.

#### Calibration Status Interlock

```iecst
TYPE ST_Instrument :
STRUCT
    sTag      : STRING[24];
    dtCalDue  : DT;
    xCritical : BOOL;     // used for pass/fail decisions
END_STRUCT
END_TYPE

// dtNow is read from the controller's real-time clock (function name varies by platform)
xAllCalOK := TRUE;
FOR i := 1 TO C_NUM_INSTR DO
    aCalExpired[i] := aInstr[i].xCritical AND (dtNow > aInstr[i].dtCalDue);
    IF aCalExpired[i] THEN
        xAllCalOK := FALSE;
    END_IF
END_FOR
// xAllCalOK is a precondition for starting production tests
```

Calibration data (offsets, gains, correction tables) should be stored with a version and date, and changes should require a privileged, logged action.

### Laboratory Automation

#### Scope and Components

| Component | Function | Typical Interface |
| --- | --- | --- |
| Liquid handler / dispenser | Aspirate, dispense, dilute, transfer | Vendor software/API, SiLA 2, REST, digital I/O |
| Plate handler / robot arm | Move microplates and tubes | Robot controller (digital I/O, fieldbus, Ethernet) |
| Conveyor/track | Move sample carriers between stations | PLC-controlled drives, RFID/barcode tracking |
| Incubator / shaker / thermocycler | Timed temperature-controlled steps | RS-232/485, Ethernet, digital contacts |
| Centrifuge | Separation | Digital contacts, serial, door lock interface |
| Decapper/capper, sealer, labeler | Container handling | Digital I/O, vendor serial protocol |
| Plate washer, reader, analyzer | Assay processing and measurement | Vendor drivers, serial/Ethernet, file or database output |
| Balance / gravimetric station | Volume verification and QC | RS-232/USB ASCII |
| Storage (freezers, hotels, stackers) | Sample and plate storage | Vendor API, OPC UA, digital I/O |
| Barcode/RFID reader | Sample identification | Serial, Ethernet, fieldbus |

Many analytical instruments (chromatography, mass spectrometry, plate readers) are controlled by vendor software on a PC. The PLC then typically integrates through simple handshakes (start, ready, busy, error contacts), through a middleware layer, or through a standard interface, rather than controlling the instrument internals.

#### Representative Workcell Flow

```mermaid
flowchart LR
    A[Sample intake and barcode scan] --> B{LIMS order found}
    B -- No --> R[Reject to exception rack]
    B -- Yes --> C[Decap and aliquot]
    C --> D[Liquid handler reagent addition]
    D --> E[Incubator timed step]
    E --> F[Plate washer]
    F --> G[Reader or analyzer]
    G --> H[Result upload to LIMS]
    H --> I{Review rules pass}
    I -- Yes --> J[Archive plate]
    I -- No --> K[Flag for retest]
```

#### Sample Tracking

- **Identity verification** at every transfer point (barcode or RFID read compared against the expected ID) prevents sample mix-ups. A read failure should divert the carrier to an exception position, not continue.
- **Position tracking** uses a table (array or FIFO) in the PLC that associates each carrier or plate with its sample ID, assay, and next destination. Conveyor sensors, encoder counts, and RFID confirm movement and correct drift.
- **Consistency checks** compare the controller's tracking table against physical sensors at every handoff. Mismatches should raise a diagnosable alarm and block downstream processing.
- **Plate geometry:** the ANSI/SLAS microplate footprint standard specifies a 127.76 mm × 85.48 mm outer footprint, which most grippers, hotels, and readers assume. Gripper tolerances and plate lid/seal conditions still need verification per labware.

#### Scheduling and Throughput

Throughput is limited by the slowest resource. For resource $i$ with capacity $c_i$ (parallel units or plates held) and residence/service time $t_i$:

$$\lambda_{max}=\min_i\frac{c_i}{t_i}$$

**Example:** A plate washer ($c=1$, $t=90\ \mathrm{s}$) allows 40 plates/h. An incubator holding 30 plates with a 30-minute incubation allows $\frac{30}{0.5}=60$ plates/h. A reader ($c=1$, $t=60\ \mathrm{s}$) allows 60 plates/h. The washer is the bottleneck at 40 plates/h.

**Little's Law** relates average work in process $L$, throughput $\lambda$, and average cycle time $W$:

$$L=\lambda\cdot W$$

At 40 plates/h and a 1.5 h average cycle, about 60 plates are in process at any time. This sizes buffers, hotels, and carrier pools.

Many assays have **time-critical steps** (for example, incubation windows with minimum and maximum times). The scheduler must treat these as constraints, which usually requires a dynamic scheduler on the supervisory PC with the PLC executing and confirming each step. A static PLC-only sequence is practical for simple, fixed workflows.

#### Liquid Handling Example

A syringe pump driven by a stepper motor converts steps to volume. For a 1 mL syringe (1000 µL) with 60 mm of plunger travel, a 1 mm-pitch lead screw, and a motor at 3200 microsteps/rev:

$$\text{steps per }\mu\mathrm{L}=\frac{60\ \mathrm{mm}\cdot3200\ \mathrm{steps/mm}}{1000\ \mu\mathrm{L}}=192$$

**Example:** Dispensing 50 µL requires $50\cdot192=9600$ steps. Real accuracy also depends on air gap, backlash, liquid viscosity and surface tension (liquid class), tip fit, and temperature. Gravimetric verification (weighing dispensed water on a calibrated balance), as described in ISO 8655 for piston-operated volumetric apparatus, provides periodic performance checks.

#### Device Integration and Standards

| Interface | Characteristics | Notes |
| --- | --- | --- |
| Digital contact closure (start/ready/busy/error) | Simple, robust, minimal data | Good for legacy instruments and safety-related status |
| RS-232/RS-485 ASCII or Modbus RTU | Common on balances, pumps, incubators | Needs framing, timeouts, retries, and checksum handling |
| TCP/IP sockets, REST/HTTP | Flexible vendor APIs | Needs authentication and defined message schemas |
| SiLA 2 | Open lab-device standard based on gRPC over HTTP/2 with defined feature definitions | Adoption and feature coverage vary by vendor |
| OPC UA with laboratory companion specifications (for example, LADS for laboratory and analytical devices) | Standard information models over OPC UA | Availability depends on device vendor |
| LIMS/ELN interfaces | Orders, results, sample status | Often REST, SQL, or middleware; must handle retries and duplicates |

#### Supervisory Command Handshake

Pulse bits are fragile over networks because a command can be missed or repeated. A sequence-counter handshake is more robust: the supervisory system increments a command sequence number with each new command, and the PLC echoes it back after accepting or rejecting the command.

```iecst
FUNCTION_BLOCK FB_CmdHandshake
VAR_INPUT
    diCmdSeq : DINT;     // incremented by the supervisory system for every new command
    iCmdCode : INT;      // 1..10 valid in this example
    xBusy    : BOOL;     // PLC sequence is busy
END_VAR
VAR_OUTPUT
    diAckSeq : DINT;     // echoes diCmdSeq once the command is handled
    iRspCode : INT;      // 1 accepted, 2 rejected busy, 3 rejected invalid
    xNewCmd  : BOOL;     // one-scan pulse for the sequence logic
    iCmdOut  : INT;
END_VAR
VAR
    diAck : DINT;
END_VAR

xNewCmd := FALSE;

IF diCmdSeq <> diAck THEN
    IF xBusy THEN
        iRspCode := 2;
    ELSIF iCmdCode < 1 OR iCmdCode > 10 THEN
        iRspCode := 3;
    ELSE
        iRspCode := 1;
        xNewCmd  := TRUE;
        iCmdOut  := iCmdCode;
    END_IF
    diAck := diCmdSeq;      // response code is written in the same scan as the ack
END_IF

diAckSeq := diAck;
```

The supervisory side should read the response code and acknowledgment as one consistent block where the protocol supports it, then retry on timeout with the same logic.

#### Laboratory Environmental and Storage Monitoring

- **Incubators and thermocyclers** use PID control with ramp rate and overshoot limits, and alarms for out-of-tolerance excursions that may invalidate samples.
- **Ultra-low freezers and cold rooms** need independent monitoring with alarm escalation (local annunciation, remote notification) and logging of excursions.
- **Clean rooms and containment spaces** may require pressure cascades, airflow monitoring, and interlocked doors. The PLC logs and alarms, and the building system or dedicated controller usually retains primary control.
- **Gas environments** (CO2, nitrogen, oxygen depletion, hydrogen) require gas detection with independent alarms and safe ventilation responses.

### Safety and Protection

| Hazard | Where Found | Typical Protective Measures |
| --- | --- | --- |
| Rotating shaft, flywheel energy | Dynamometers, drive trains | Fixed guards or interlocked guards with guard locking (ISO 14119), containment, overspeed trip, safe torque off |
| Stored hydraulic/pneumatic energy | Servo-hydraulic rigs, pressure tests | Accumulator dump valves, pressure relief, lockout of stored energy, burst-rated enclosures |
| High temperature / extreme cold | Chambers, ovens, cryogenic storage | Independent over-temperature limiters, warning lights, insulated surfaces, cryogen PPE and oxygen monitors |
| High voltage | Hipot, battery and power-electronics test | Interlocked enclosures, discharge circuits, lockout of energized conductors, test-state indicators |
| Specimen or fixture failure | Fatigue, burst, structural tests | Containment shields, force/displacement abort limits, remote operation |
| Chemical, biological, or toxic exposure | Laboratory workcells | Enclosures, biosafety cabinets, airflow interlocks, waste handling, exposure monitoring |
| Robots and moving automation | Workcells, EOL handling | ISO 10218 requirements, safeguarded zones, speed-and-separation or force-limited operation where applicable, light curtains/scanners |
| Flammable or explosive atmospheres | Fuel systems, hydrogen tests, solvent handling | Gas detection, ventilation interlocks, hazardous-area classification and rated equipment |

**Limit Classification**

| Limit Type | Action | Implemented In |
| --- | --- | --- |
| DUT specification limit | Fail the DUT, continue or end the test according to recipe | Test logic (PLC or PC) |
| Warning limit | Alarm and log, allow operator action | Test logic |
| Abort limit | Stop test, go to controlled safe state | PLC logic, with independent hardware backup for safety-relevant variables |
| Protection/trip limit | Remove hazardous energy | Safety relay/safety PLC or independent limiter |

**Key Points**

- Define the **safe state** for each stand (for example, heaters off, hydraulic pressure vented, torque off, gas valves closed, robots stopped), and verify that loss of power, loss of air, and loss of communication lead to it.
- Use risk assessment (ISO 12100) to assign required performance levels or safety integrity (ISO 13849-1, IEC 62061, IEC 61508). Laboratory equipment is additionally covered by IEC 61010-1 for electrical safety. Verify the editions and regional requirements applicable to the installation.
- Safety function modifications require re-validation. Keep safety logic physically or logically separate from test logic and protect it with access control and change management.
- Alarm philosophy (for example, ISA-18.2/IEC 62682) prevents alarm floods. Each alarm should have a cause, consequence, and required operator action.

### Validation and Compliance

| Topic | Typical Practice |
| --- | --- |
| Qualification | Installation Qualification (IQ), Operational Qualification (OQ), and Performance Qualification (PQ) for regulated or high-assurance systems |
| Computerized system validation | Risk-based approaches such as GAMP 5 guidance for configured and custom software; scope depends on category and intended use |
| Electronic records and signatures | 21 CFR Part 11 and EU Annex 11 requirements for audit trails, access control, and signatures in applicable regulated industries |
| Testing laboratory competence | ISO/IEC 17025 for calibration and testing laboratories, including traceability, uncertainty, and record control |
| Change control | Version-controlled code and recipes, documented impact assessment, regression testing, and approval before release |
| Backup and recovery | Tested backup of programs, parameters, recipes, calibration data, and result archives |
| Cybersecurity | Network segmentation, role-based access, authenticated remote access, patching strategy, and logging (for example, IEC 62443 concepts) |

Applicability of each regulation depends on the industry, product, and jurisdiction. Confirm requirements with the responsible quality or regulatory function.

### Commissioning and Verification

1. **Documentation and wiring checks:** verify I/O lists, sensor ranges, grounding, shielding, and emergency-stop and guard-lock circuits with power isolated.
2. **Safety function verification:** test each emergency stop, door interlock, guard lock, overspeed trip, over-temperature limiter, and pressure relief device individually, including fault conditions such as broken wire and welded contact where the design claims detection.
3. **Instrument verification:** calibrate or verify each critical sensor against a traceable reference at several points across the range.
4. **Loop checks:** confirm scaling, polarity, units, and failure behavior of every analog and digital channel.
5. **Actuator and drive tests:** verify direction, limits, brake behavior, and manual-mode restrictions at low energy.
6. **Control tuning:** tune loops at representative operating points with the DUT or a representative dummy load and record the tuning rationale.
7. **Sequence tests:** run recipes through normal, hold, abort, and power-loss scenarios and confirm correct recorded outcomes.
8. **Measurement system analysis:** use a golden (reference) DUT or artifact for repeatability and reproducibility studies (Gage R&R) and compare the measurement variation with the tolerance.
9. **Data path verification:** compare values on the sensor, PLC, supervisory display, and stored record for consistency including units and timestamps.
10. **Acceptance and handover:** record test evidence, as-built documents, software and parameter versions, and training.

### Troubleshooting Guide

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Noisy or drifting measurements | Ground loops, poor shielding, long unshielded runs, thermal drift, insufficient excitation | Verify shield grounding at one end, check cable routing near VFDs, check supply stability and sensor warm-up |
| Pass/fail results vary between runs | Insufficient stabilization, temperature effects, fixture wear, inconsistent clamping | Review stabilization times, compare with a golden unit, inspect seals and fixtures |
| Control loop oscillates | Gain too high, dead time underestimated, actuator saturation or backlash | Check actuator travel and limits, retune using step-response data, verify anti-windup behavior |
| Chamber overshoots at the end of a ramp | Heater/refrigeration staging, cascade tuning, thermal lag of the load | Review inner/outer loop tuning, add setpoint approach limit or feedforward |
| Leak test unstable | Temperature drift, volume changes, valve leakage, fixture seals | Increase stabilization, check reference leak, test the empty fixture |
| Missing or duplicated result records | Network interruption, retry without idempotency, buffer overflow | Check store-and-forward, unique record IDs, and acknowledgments |
| Fatigue cycle count mismatch | Hysteresis too small or large, sample rate too low, controller restart | Compare counts with the controller's native counter, review sampling, check restart logic |
| Sample tracking mismatch in a workcell | Missed barcode read, sensor fault, manual intervention without update | Reconcile tracking table with sensors, require operator confirmation for manual moves |
| Instrument handshake hangs | Timeout missing, protocol mismatch, instrument in error state | Add timeouts and retry limits, log raw messages, require explicit error acknowledgment |
| Random trips on drives or sensors | EMI, regenerative overvoltage, incorrect earthing | Inspect shielding and grounding, braking resistor/regen settings, filter placement |

### Programming Best Practices

- **Modularize by equipment function.** Keep reusable blocks (valve, motor, PID loop, sensor input, instrument handshake) separate from recipe data and from test-specific logic.
- **Separate recipe data from code.** Validate recipe ranges on download and bind the executed recipe version to the result record.
- **Use explicit state machines** with timeouts for every transition that depends on an external device, and define the recovery path for each state.
- **Treat invalid measurements as faults.** Carry validity flags with signals and require valid, in-calibration inputs for pass/fail decisions.
- **Keep protection independent.** Do not rely on the same sensor, the same code path, or the same output for both control and protection of a hazardous variable.
- **Log context, not only values.** Record step, mode, setpoints, operator actions, alarms, and software versions with each result.
- **Design for restart.** Define what happens after power loss, network loss, and operator abort. Many tests must be invalidated or resumed only under documented conditions.
- **Isolate timing-sensitive code.** Put fast loops and capture in fixed-period tasks, and move parsing, file I/O, and database access to non-critical tasks or to the supervisory system.
- **Maintain simulation capability.** A simulation mode with simulated sensors speeds development and testing, but it must be clearly flagged and impossible to confuse with production data.
- **Apply cybersecurity controls.** Restrict remote writes to recipe and parameter data, authenticate users, segment the network, and log administrative changes.

### Common Mistakes

- Using DUT specification limits as the only protection and having no independent hardware limit on hazardous variables.
- Applying heavy filtering to a signal that is also used for protection or fast abort decisions.
- Ignoring thermal effects, volume changes, and stabilization time in pressure and leak tests.
- Running pass/fail tests with expired or unknown calibration status.
- Mixing production and simulation or maintenance data in the same result set without a mode flag.
- Hard-coding test parameters in PLC code, which forces revalidation for each product change.
- Using pulse-style commands over networks without acknowledgment and sequence handling.
- Relying on a single barcode read, or continuing after a read failure, in sample tracking.
- Resuming an interrupted test without evaluating whether the interruption invalidates the result.
- Treating the PLC clock as a trusted time source without synchronization.
- Letting a lab scheduler violate time-critical assay constraints because the PLC sequence is fixed.

**Conclusion**

Test stands and laboratory automation use the same PLC foundations as other industrial systems, but result trustworthiness is the central requirement. Reliable sequencing, closed-loop control, and interlocks are necessary but not sufficient: sensors must be calibrated and validated, signals scaled and filtered correctly, limits clearly classified, data recorded with full context, and safety functions kept independent of ordinary test logic. In test stands, the main design choices concern the stimulus (speed, force, temperature, pressure), the measurement chain, and the decision rule. In laboratory automation, they concern sample identity, scheduling, and device integration. The most reliable architectures use a PLC for deterministic control and safety supervision, a supervisory layer for recipes, high-speed analysis, and reporting, and strict change control across both. Equipment behavior, standards, and regulatory requirements vary by industry, vendor, and jurisdiction, so verify each design against the applicable standards and manufacturer documentation.

**Related Topics**

- Functional Safety for Machinery (ISO 13849-1, IEC 62061, IEC 61508)
- Safety PLCs, Guard Locking, and Safe Drive Functions (STO, SS1, SLS)
- Measurement Uncertainty, Calibration Management, and Gage R&R
- High-Speed Data Acquisition and Time Synchronization (EtherCAT Distributed Clocks, IEEE 1588 PTP)
- Servo-Hydraulic Control and Hydraulic Power Unit Design
- Dynamometer Drive Systems and Torsional Dynamics
- Environmental Chamber Control and Thermal Modeling
- ISA-88 Batch Control and Recipe Management
- OPC UA Information Models and Companion Specifications for Laboratories (LADS)
- SiLA 2 and Laboratory Device Integration
- LIMS/ELN/MES Integration and Sample Genealogy
- Computerized System Validation (GAMP 5, 21 CFR Part 11, EU Annex 11)
- Virtual Commissioning and Hardware-in-the-Loop Simulation
- Robot Integration and Collaborative Workcell Safety (ISO 10218)