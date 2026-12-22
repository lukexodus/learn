## Tank Level and Pump Control

### Project Overview and Objectives

This capstone project designs, programs, simulates and documents a PLC-based **duplex pump station** that keeps a storage tank within a defined level band. It combines analog signal scaling, hysteresis control, lead/lag/alternation logic, motor protection, alarm handling, HMI design and commissioning.

**Application:** a cylindrical supply tank (T-101) is filled from a source or well by two identical pumps (P-101A and P-101B). A downstream process draws liquid from the tank at a variable rate. The PLC starts and stops the pumps from the measured tank level, protects them from dry running and overload, and alerts the operator to abnormal conditions.

**Learning outcomes:**

- Convert a 4–20 mA level signal into engineering units, with filtering and wire-break detection.
- Implement level control with hysteresis (a deadband between start and stop thresholds that prevents rapid on/off cycling).
- Implement duplex pump logic: lead/lag selection, alternation, automatic failover and anti-short-cycle timers.
- Combine hardwired protection with PLC-based interlocks.
- Build an alarm structure with delays, latching and acknowledgement.
- Test the program against a simulated tank before connecting real equipment.

Behavior of timers, edge detection, retentive memory and scan order differs between PLC platforms. Verify each of these on the target platform.

### Process Description

Liquid flows from the source through a suction header to two parallel pumps. Each pump has a check valve on its discharge. The discharge header enters the top of the tank. The tank outlet feeds the process, and the PLC cannot control the outflow.

The **level transmitter (LT-101)** is the primary measurement. **Float switches** give independent point-level protection:

- LSHH-101 detects a high-high level (overflow risk).
- LSL-001 detects a low level at the source (dry-run risk).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="100%" role="img" aria-labelledby="tkt">
<title id="tkt">Duplex Pump Tank Level Control Schematic (svg_diagram)</title>
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Duplex Pump Tank Level Control Schematic (svg_diagram)</text>
<rect x="20" y="340" width="100" height="90" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="2" />
<text x="70" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Source / Well</text>
<text x="10" y="448" font-family="Arial, sans-serif" font-size="10" fill="#111">LSL-001: suction low-level</text>
<line x1="120" y1="380" x2="150" y2="380" stroke="#444" stroke-width="4" />
<line x1="150" y1="345" x2="150" y2="415" stroke="#444" stroke-width="4" />
<line x1="150" y1="345" x2="188" y2="345" stroke="#444" stroke-width="4" />
<line x1="150" y1="415" x2="188" y2="415" stroke="#444" stroke-width="4" />
<circle cx="210" cy="345" r="22" fill="#dff3e3" stroke="#2f8a4a" stroke-width="2" />
<text x="210" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">A</text>
<text x="210" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">P-101A</text>
<circle cx="210" cy="415" r="22" fill="#dff3e3" stroke="#2f8a4a" stroke-width="2" />
<text x="210" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111">B</text>
<text x="210" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">P-101B</text>
<line x1="232" y1="345" x2="280" y2="345" stroke="#444" stroke-width="4" />
<line x1="232" y1="415" x2="280" y2="415" stroke="#444" stroke-width="4" />
<polygon points="248,337 248,353 262,345" fill="#ffffff" stroke="#444" stroke-width="1.5" />
<line x1="264" y1="337" x2="264" y2="353" stroke="#444" stroke-width="2" />
<text x="256" y="331" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#111">CV</text>
<polygon points="248,407 248,423 262,415" fill="#ffffff" stroke="#444" stroke-width="1.5" />
<line x1="264" y1="407" x2="264" y2="423" stroke="#444" stroke-width="2" />
<text x="256" y="401" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#111">CV</text>
<line x1="280" y1="415" x2="280" y2="40" stroke="#444" stroke-width="4" />
<line x1="280" y1="40" x2="420" y2="40" stroke="#444" stroke-width="4" />
<line x1="420" y1="40" x2="420" y2="78" stroke="#444" stroke-width="4" marker-end="url(#flow)" />
<circle cx="240" cy="200" r="16" fill="#ffffff" stroke="#444" stroke-width="1.5" />
<text x="240" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">FT</text>
<text x="240" y="209" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">101</text>
<line x1="256" y1="200" x2="280" y2="200" stroke="#444" stroke-width="1.5" />
<rect x="332" y="185" width="176" height="133" fill="#cfe5f7" />
<rect x="330" y="70" width="180" height="250" fill="none" stroke="#333" stroke-width="3" />
<text x="420" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">T-101</text>
<line x1="330" y1="85" x2="510" y2="85" stroke="#b33a3a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="89" font-family="Arial, sans-serif" font-size="11" fill="#111">LSHH-101 98% (hardwired)</text>
<line x1="330" y1="113" x2="510" y2="113" stroke="#c27a1a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="117" font-family="Arial, sans-serif" font-size="11" fill="#111">LAH-101 95% high alarm</text>
<line x1="330" y1="141" x2="510" y2="141" stroke="#2f8a4a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="145" font-family="Arial, sans-serif" font-size="11" fill="#111">Lead stop 90%</text>
<line x1="330" y1="169" x2="510" y2="169" stroke="#2f8a4a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="173" font-family="Arial, sans-serif" font-size="11" fill="#111">Lag stop 80%</text>
<line x1="330" y1="197" x2="510" y2="197" stroke="#3b6fb6" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="201" font-family="Arial, sans-serif" font-size="11" fill="#111">Lead start 50%</text>
<line x1="330" y1="225" x2="510" y2="225" stroke="#3b6fb6" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="229" font-family="Arial, sans-serif" font-size="11" fill="#111">Lag start 35%</text>
<line x1="330" y1="253" x2="510" y2="253" stroke="#c27a1a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="257" font-family="Arial, sans-serif" font-size="11" fill="#111">LAL-101 20% low alarm</text>
<line x1="330" y1="281" x2="510" y2="281" stroke="#b33a3a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="520" y="285" font-family="Arial, sans-serif" font-size="11" fill="#111">LALL-101 10% low-low alarm</text>
<circle cx="600" cy="312" r="18" fill="#ffffff" stroke="#444" stroke-width="1.5" />
<text x="600" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">LT</text>
<text x="600" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">101</text>
<line x1="510" y1="312" x2="582" y2="312" stroke="#444" stroke-width="1.5" />
<text x="626" y="316" font-family="Arial, sans-serif" font-size="10" fill="#111">4-20 mA to PLC analog input</text>
<line x1="420" y1="320" x2="420" y2="350" stroke="#444" stroke-width="4" />
<line x1="420" y1="350" x2="700" y2="350" stroke="#444" stroke-width="4" marker-end="url(#flow)" />
<text x="560" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">To process demand (Qd)</text>
<text x="330" y="405" font-family="Arial, sans-serif" font-size="11" fill="#222">LT = level transmitter (4-20 mA) LS = level switch (hardwired, normally closed)</text>
<text x="330" y="423" font-family="Arial, sans-serif" font-size="11" fill="#222">FT = flow transmitter (optional) CV = check valve P = pump (starter or VFD)</text>
<text x="330" y="441" font-family="Arial, sans-serif" font-size="11" fill="#222">Levels are percent of span. Schematic is not to scale.</text>
</svg>

### Functional Requirements

| ID | Requirement |
| --- | --- |
| FR-01 | In Auto, the lead pump starts when level falls to the lead-start setpoint (50%) and stops when it reaches the lead-stop setpoint (90%). |
| FR-02 | The lag pump assists when level falls to the lag-start setpoint (35%) and stops at the lag-stop setpoint (80%). |
| FR-03 | The lead role alternates every cycle, or follows lowest run-time, or is fixed to A or B (operator-selectable). |
| FR-04 | Each pump has an Off / Manual / Auto mode. Manual bypasses level logic but never protective interlocks. |
| FR-05 | Dry-run protection: pumps are inhibited when the source low-level switch (LSL-001) indicates no suction supply. |
| FR-06 | Overflow protection: a hardwired high-high float switch (LSHH-101) removes pump run permission independent of the PLC, with a PLC copy for alarming. |
| FR-07 | Pump protection: overload trip, fail-to-start, unexpected-run detection, minimum run time and minimum off time. |
| FR-08 | If the lead pump is unavailable (fault, Off, Manual or interlocked), the other pump automatically assumes the lead role. |
| FR-09 | If the level transmitter fails, the system degrades to backup float-switch control (lead pump only). |
| FR-10 | Alarms are delayed, prioritized, acknowledged and (where required) latched until reset. |
| FR-11 | The HMI shows level, pump states and alarms, and allows range-limited setpoint entry and trending. |
| FR-12 | After a power failure, pumps restart in Auto only after their minimum-off timers expire, with different timer values staggering the restarts. |
| FR-13 | Run-time hours are accumulated per pump. |
| FR-14 | Loss of PLC power or output failure de-energizes the starters, and the hardwired overflow protection remains effective. |

### Instrumentation and Sensor Selection

| Technology | Principle | Strengths | Limitations | Typical role |
| --- | --- | --- | --- | --- |
| Hydrostatic transmitter | Pressure proportional to liquid head | Robust, low cost, unaffected by foam or vapor above the liquid | Depends on liquid density; sediment can foul the diaphragm | Water tanks and wet wells (primary) |
| Ultrasonic | Echo time of a sound pulse | Non-contact | Dead band near the sensor; affected by foam, vapor, temperature | Open tanks and sumps |
| Radar (non-contact or guided wave) | Microwave echo | Accurate, largely unaffected by temperature and vapor | Higher cost | Process and chemical tanks |
| Float switch | Buoyancy moves a contact | Simple, independent of analog electronics | Point level only; mechanical wear and fouling | High-high, low-level cutouts, backup |
| Conductive probes | Liquid completes a circuit | Inexpensive | Conductive liquids only; corrosion | Pump-down control, dry-run protection |

**Hydrostatic level conversion**

For an open tank, gauge pressure at the tank bottom relates to liquid height as:

$$h = \frac{p}{\rho g}$$

where $p$ is gauge pressure (Pa), $\rho$ is liquid density (kg/m³) and $g = 9.81\ \text{m/s}^2$.

**Example**

The tank has a 4.0 m usable height and holds water ($\rho = 1000\ \text{kg/m}^3$):

$$p_{max} = 1000 \times 9.81 \times 4.0 = 39{,}240\ \text{Pa} = 39.24\ \text{kPa}$$

Range the transmitter 0–39.24 kPa so that 4 mA corresponds to 0 m and 20 mA to 4.0 m. For liquids other than water, scale the range by specific gravity.

### I/O List and Tag Naming

Tags follow ISA-5.1-style identifiers. Addresses are generic IEC notation and must be mapped to the actual hardware.

| Tag | Type | Address | Description | Notes |
| --- | --- | --- | --- | --- |
| LT-101 | AI | %IW0 | Tank level, 4–20 mA | Loop-powered, 0–39.24 kPa |
| ES-001 | DI | %IX0.0 | E-stop relay status | TRUE = healthy (normally closed chain) |
| LSHH-101 | DI | %IX0.1 | High-high float switch | Closed = below high-high; also wired in starter circuits |
| LSL-001 | DI | %IX0.2 | Source low-level float switch | Closed = water present |
| LS-102 | DI | %IX0.3 | Backup float, lead start | TRUE = level at or below start |
| LS-103 | DI | %IX0.4 | Backup float, lead stop | TRUE = level at or above stop |
| P-101A RUN | DI | %IX0.5 | Run feedback (contactor auxiliary) |  |
| P-101A OVL | DI | %IX0.6 | Overload relay healthy | Normally closed, TRUE = healthy |
| P-101B RUN | DI | %IX0.7 | Run feedback |  |
| P-101B OVL | DI | %IX1.0 | Overload relay healthy |  |
| P-101A CMD | DO | %QX0.0 | Run command to starter |  |
| P-101B CMD | DO | %QX0.1 | Run command to starter |  |
| HORN | DO | %QX0.2 | Audible alarm |  |
| BEACON | DO | %QX0.3 | Alarm beacon |  |
| FT-101 | AI (optional) | %IW2 | Discharge flow | Enables no-flow diagnostics |

**Fail-safe wiring principle:** use normally closed contacts for protective devices (overload relays, high-high and low-level floats, E-stop). A broken wire or lost supply then reads as an abnormal condition instead of a false "healthy" state.

### Engineering Calculations

#### Tank Volume and Level Band

For a vertical cylindrical tank with diameter $D$ and liquid height $h$:

$$V = \frac{\pi D^2}{4}\,h$$

The volume between the start and stop levels (the control band) is:

$$V_b = A\,(h_{stop} - h_{start})$$

#### Pump Cycle Time and Starts per Hour

With pump flow $Q_p$ and demand outflow $Q_d$ (both in m³/h, with $Q_d < Q_p$):

$$T_{cycle} = \frac{V_b}{Q_d} + \frac{V_b}{Q_p - Q_d}$$

The first term is the idle (draining) time and the second is the run (filling) time. The cycle time is shortest when $Q_d = Q_p/2$:

$$T_{min} = \frac{4\,V_b}{Q_p}, \qquad N_{max} = \frac{3600}{T_{min}\ [\text{s}]}\ \text{starts/h}$$

Compare $N_{max}$ with the motor and starter manufacturer's allowed starts per hour. Typical limits range from a few to tens of starts per hour depending on motor size and starter type [verify against the actual motor data].

#### Pump Power Estimate

$$P_h = \rho\,g\,Q\,H, \qquad P_{shaft} = \frac{P_h}{\eta_p}, \qquad P_{el} = \frac{P_{shaft}}{\eta_m}$$

where $H$ is total dynamic head (m), $\eta_p$ is pump efficiency and $\eta_m$ is motor efficiency.

#### Analog Scaling

For a 4–20 mA signal delivered as raw counts $N$, where $N_4$ and $N_{20}$ are the counts at 4 mA and 20 mA:

$$I = 4 + 16\,\frac{N - N_4}{N_{20} - N_4}\ \text{mA}$$



$$EU = EU_{min} + \frac{I - 4}{16}\,(EU_{max} - EU_{min})$$

Many Siemens analog modules present 4–20 mA as 0–27648 counts, while other vendors use different count ranges [verify in the module data sheet]. NAMUR NE 43 defines the measuring range as 3.8–20.5 mA and treats currents below 3.6 mA or above 21 mA as failure signals.

#### First-Order Filter

A discrete low-pass filter with time constant $T_f$ and scan time $\Delta t$:

$$y_k = y_{k-1} + \frac{\Delta t}{T_f + \Delta t}\,(x_k - y_{k-1})$$

**Example**

Tank diameter $D = 3.0\ \text{m}$, usable height 4.0 m, lead start 50%, lead stop 90%, pump flow $Q_p = 40\ \text{m}^3/\text{h}$ per pump, demand $Q_d = 15\ \text{m}^3/\text{h}$, total head $H = 25\ \text{m}$, $\eta_p = 0.65$, $\eta_m = 0.90$ (all illustrative).

$$A = \frac{\pi \times 3.0^2}{4} = 7.069\ \text{m}^2$$



$$V_b = 7.069 \times (0.90 - 0.50) \times 4.0 = 7.069 \times 1.6 = 11.31\ \text{m}^3$$



$$T_{cycle} = \frac{11.31}{15} + \frac{11.31}{25} = 0.754 + 0.452 = 1.206\ \text{h} \approx 72.4\ \text{min}$$

That is about 0.83 starts per hour. The worst case at $Q_d = 20\ \text{m}^3/\text{h}$ gives:

$$T_{min} = \frac{4 \times 11.31}{40} = 1.131\ \text{h} \approx 67.9\ \text{min}$$

Pump power:

$$P_h = 1000 \times 9.81 \times \frac{40}{3600} \times 25 = 2.73\ \text{kW}$$



$$P_{shaft} = \frac{2.73}{0.65} = 4.19\ \text{kW}, \qquad P_{el} = \frac{4.19}{0.90} = 4.66\ \text{kW}$$

A 5.5 kW standard motor is a plausible selection, subject to the actual pump curve and system curve.

### Control Strategy Design

#### Level Bands and Setpoints

| Function | Level (%) | Condition | Action | Implemented by |
| --- | --- | --- | --- | --- |
| LSHH-101 | 98 | Level at or above | Remove run permission for both pumps | Hardwired plus PLC alarm |
| LAH-101 | 95 | At or above, 5 s delay | High-level alarm | PLC |
| Lead stop | 90 | At or above | Lead demand reset | PLC |
| Lag stop | 80 | At or above | Lag demand reset | PLC |
| Lead start | 50 | At or below | Lead demand set | PLC |
| Lag start | 35 | At or below | Lag demand set | PLC |
| LAL-101 | 20 | At or below, 5 s delay | Low-level alarm | PLC |
| LALL-101 | 10 | At or below, 5 s delay | Low-low alarm (loss of supply to the process) | PLC |

The setpoints must satisfy the ordering: lag start < lead start < lag stop < lead stop. The lag stop sits below the lead stop so the lag pump drops out first. Together with the lag start sitting below the lead start, this makes the lead pump carry the base load while the lag pump only cycles on peaks.

#### Pump Modes and Permissives

- **Off:** the pump cannot run.
- **Manual:** the operator starts and stops the pump from the HMI. Protective interlocks still apply.
- **Auto:** the pump follows the duplex controller's request.

A pump runs only when all of these are true:

1. Its mode permits the demand.
2. Run permissives are satisfied: E-stop healthy, LSHH-101 healthy, LSL-001 indicating suction supply.
3. No latched pump fault exists.
4. Its minimum-off time has elapsed before a start.

Stops caused by faults or interlocks bypass the minimum-run timer, because protection outranks anti-short-cycle logic.

#### Pump Unit State Model

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> STANDBY: mode set to Manual or Auto
    STANDBY --> STARTING: run command issued
    STARTING --> RUNNING: run feedback received
    STARTING --> FAULT: no feedback within timeout
    RUNNING --> STANDBY: run command removed
    RUNNING --> FAULT: overload trip
    STANDBY --> FAULT: overload trip or unexpected run feedback
    STARTING --> OFF: mode set to Off
    RUNNING --> OFF: mode set to Off
    STANDBY --> OFF: mode set to Off
    FAULT --> STANDBY: reset accepted and cause cleared
```

#### Duplex Decision Flow

```mermaid
flowchart TD
    A["Read level PV and pump availability"] --> B{"Transmitter valid?"}
    B -- yes --> C["Compare level with start and stop setpoints using hysteresis"]
    B -- no --> D["Use backup float switches: lead only"]
    C --> E["Update lead and lag demand flags"]
    D --> E
    E --> F{"Lead demand inactive or lead unavailable?"}
    F -- yes --> G["Select lead pump from alternation rule and availability"]
    F -- no --> H["Keep current lead assignment"]
    G --> I["Map demands to pump requests A and B"]
    H --> I
    I --> J["Pump blocks apply permissives, min run, min off and fault checks"]
    J --> K["Run commands to starters or VFDs"]
```

#### Alternation Strategies

| Mode | Lead selection | When to use |
| --- | --- | --- |
| Cycle alternation | Swap after every completed lead cycle | Default; equalizes wear |
| Run-time equalization | Pump with fewer accumulated hours leads | Unequal pump ages or prior maintenance |
| Fixed A or B | Operator-selected | Commissioning, testing, one pump out of service |

The lead assignment is re-evaluated only when no lead demand is active, or when the current lead becomes unavailable. This prevents mid-cycle swaps that would cause needless stop/start events.

#### Basic Ladder Representation of a Single Pump

A minimal seal-in rung for one pump, shown to connect the function-block design to classical relay logic. The level comparisons stand for analog comparator instructions:

```text
| LEVEL<=START   LEVEL>=STOP   OVL_OK   SUCTION_OK   HOA_AUTO              P101A_CMD |
|----[ ]------+-----[/]---------[ ]-------[ ]----------[ ]------------------( )------|
|             |
| P101A_CMD   |
|----[ ]------+
```

The output contact seals the rung in below the stop level. This gives the hysteresis. The function-block design adds alternation, timers and fault handling that this rung lacks.

### Alarm Philosophy

| Tag | Condition | Delay | Priority | Latched | Response |
| --- | --- | --- | --- | --- | --- |
| LSHH-101 | High-high float opens | 1 s | High | Yes | Pumps inhibited; operator investigates inflow and reset |
| LAH-101 | Level at or above 95% | 5 s | Medium | No | Check pump stop logic and transmitter |
| LAL-101 | Level at or below 20% | 5 s | Medium | No | Check pumps, source, demand |
| LALL-101 | Level at or below 10% | 5 s | High | No | Loss of supply to the process imminent |
| LSL-001 | Source low level | 3 s | High | No | Pumps inhibited to prevent dry running |
| LT-101 | Current outside 3.6–21 mA | 2 s | High | No | Backup float control active; repair transmitter |
| P-101A / B | Overload, fail-to-start, unexpected run | 0 s (latched in pump block) | High | Yes (in pump block) | Inspect motor, starter, feedback wiring |
| No pump available | Neither pump in Auto and healthy | 10 s | High | No | Restore a pump to Auto |
| Setpoint error | Setpoints not strictly ordered or out of range | 1 s | Low | No | Correct setpoints; last valid set stays active |
| No fill detected | Pump running but level not rising (rate-of-change check) | Several minutes | Medium | No | Check suction, air lock, closed valve, broken coupling |

[Inference: the delay values and the rate-of-change threshold for "no fill detected" are illustrative starting points; tune them to the process and instrument noise.]

Principles applied:

- Every alarm has an on-delay to avoid nuisance trips from level slosh and noise.
- Each alarm has a defined operator response.
- Unacknowledged alarms drive the horn (high-priority only) and flash on the HMI.
- Active alarms drive the beacon.

### Implementation in Structured Text

The code follows CODESYS-style IEC 61131-3 syntax. Siemens SCL, Rockwell Structured Text and other dialects differ in declarations, enumeration references, timer handling and function-block call syntax. Adapt accordingly.

#### Data Types

```pascal
TYPE E_PumpMode :
(
    PM_OFF    := 0,
    PM_MANUAL := 1,
    PM_AUTO   := 2
);
END_TYPE

TYPE E_PumpState :
(
    PS_OFF      := 0,
    PS_STANDBY  := 1,
    PS_STARTING := 2,
    PS_RUNNING  := 3,
    PS_FAULT    := 4
);
END_TYPE

TYPE E_AltMode :
(
    ALT_CYCLE   := 0,   // swap lead after each completed lead cycle
    ALT_RUNTIME := 1,   // lead = pump with fewer run seconds
    ALT_FIXED_A := 2,
    ALT_FIXED_B := 3
);
END_TYPE
```

#### Level Input Scaling and Validation

```pascal
FUNCTION_BLOCK FB_LevelInput
VAR_INPUT
    iRaw        : INT;
    iRaw4mA     : INT  := 0;        // counts at 4 mA (module dependent)
    iRaw20mA    : INT  := 27648;    // counts at 20 mA (module dependent)
    rEuMin      : REAL := 0.0;      // engineering value at 4 mA (percent)
    rEuMax      : REAL := 100.0;    // engineering value at 20 mA (percent)
    rFilterTcS  : REAL := 3.0;      // filter time constant [s]
    rCycleS     : REAL := 0.1;      // task cycle time [s]
    rFaultLo_mA : REAL := 3.6;      // NAMUR NE 43 failure threshold
    rFaultHi_mA : REAL := 21.0;
END_VAR
VAR_OUTPUT
    rMilliAmp : REAL;
    rLevelPct : REAL;    // filtered level; holds last good value on failure
    xFault    : BOOL;    // TRUE = measurement invalid
END_VAR
VAR
    rSpan     : REAL;
    rScaled   : REAL;
    xRawFault : BOOL;
    xInit     : BOOL;
    tonFlt    : TON;
END_VAR

rSpan := INT_TO_REAL(iRaw20mA) - INT_TO_REAL(iRaw4mA);

IF rSpan = 0.0 THEN
    xRawFault := TRUE;                       // configuration error
ELSE
    rMilliAmp := 4.0 + 16.0 * (INT_TO_REAL(iRaw) - INT_TO_REAL(iRaw4mA)) / rSpan;
    xRawFault := (rMilliAmp < rFaultLo_mA) OR (rMilliAmp > rFaultHi_mA);
END_IF

// Debounce the fault so brief disturbances do not trigger degraded mode
tonFlt(IN := xRawFault, PT := T#2S);
xFault := tonFlt.Q OR (NOT xInit);           // invalid until a first good sample

IF NOT xRawFault THEN
    rScaled := rEuMin + (rMilliAmp - 4.0) / 16.0 * (rEuMax - rEuMin);
    rScaled := LIMIT(rEuMin, rScaled, rEuMax);
    IF NOT xInit THEN
        rLevelPct := rScaled;
        xInit := TRUE;
    ELSE
        rLevelPct := rLevelPct + (rCycleS / (rFilterTcS + rCycleS)) * (rScaled - rLevelPct);
    END_IF
END_IF
```

**Output**

Scaling checks for the 0–27648 count mapping:

| Raw counts | Current (mA) | Level (%) | xFault (after 2 s) |
| --- | --- | --- | --- |
| 0 | 4.00 | 0.0 | FALSE |
| 6912 | 8.00 | 25.0 | FALSE |
| 13824 | 12.00 | 50.0 | FALSE |
| 27648 | 20.00 | 100.0 | FALSE |
| 29000 | 20.78 | 100.0 (clamped) | FALSE |
| −1000 | 3.42 | holds last good value | TRUE |
| 30000 | 21.36 | holds last good value | TRUE |

#### Pump Unit Control

```pascal
FUNCTION_BLOCK FB_PumpControl
VAR_INPUT
    eMode        : E_PumpMode;
    xAutoRequest : BOOL;      // from duplex controller
    xManualCmd   : BOOL;      // from HMI in Manual mode
    xPermissive  : BOOL;      // E-stop, high-high, suction OK
    xOverloadOk  : BOOL;      // TRUE = overload relay healthy (NC)
    xRunFb       : BOOL;      // contactor auxiliary feedback
    xFaultReset  : BOOL;
    tMinRun      : TIME := T#60S;
    tMinOff      : TIME := T#120S;
    tFbTimeout   : TIME := T#5S;
END_VAR
VAR_OUTPUT
    xRunCmd    : BOOL;
    xFault     : BOOL;
    nFaultCode : INT;        // 0 none, 1 overload, 2 fail to start, 3 unexpected run
    xAvailable : BOOL;       // eligible to be assigned by the duplex controller
    eState     : E_PumpState;
    udiRunSec  : UDINT;      // accumulated run seconds (make retentive on the target)
END_VAR
VAR
    xDemand      : BOOL;
    xTripCond    : BOOL;
    tonMinRun    : TON;
    tonMinOff    : TON;
    tonFailStart : TON;
    tonFailStop  : TON;
    tonTick      : TON;
    rtReset      : R_TRIG;
END_VAR

// --- Timers ---
tonMinRun(IN := xRunCmd, PT := tMinRun);
tonMinOff(IN := NOT xRunCmd, PT := tMinOff);
tonFailStart(IN := xRunCmd AND NOT xRunFb, PT := tFbTimeout);
tonFailStop(IN := (NOT xRunCmd) AND xRunFb, PT := tFbTimeout);
rtReset(CLK := xFaultReset);

// --- Run-time accounting (1 s ticks; requires scan time well below 1 s) ---
tonTick(IN := xRunFb AND NOT tonTick.Q, PT := T#1S);
IF tonTick.Q THEN
    udiRunSec := udiRunSec + 1;
END_IF

// --- Fault latching (first-out code is kept) ---
IF rtReset.Q THEN
    xFault := FALSE;
    nFaultCode := 0;
END_IF
IF NOT xFault THEN
    IF NOT xOverloadOk THEN
        xFault := TRUE;  nFaultCode := 1;
    ELSIF tonFailStart.Q THEN
        xFault := TRUE;  nFaultCode := 2;
    ELSIF tonFailStop.Q THEN
        xFault := TRUE;  nFaultCode := 3;
    END_IF
END_IF

// --- Demand selection by mode ---
IF eMode = E_PumpMode.PM_AUTO THEN
    xDemand := xAutoRequest;
ELSIF eMode = E_PumpMode.PM_MANUAL THEN
    xDemand := xManualCmd;
ELSE
    xDemand := FALSE;
END_IF

xTripCond := xFault OR (NOT xPermissive) OR (eMode = E_PumpMode.PM_OFF);

// --- Run command with anti-short-cycle timers ---
IF xTripCond THEN
    xRunCmd := FALSE;                          // protection bypasses min-run
ELSIF xDemand THEN
    IF (NOT xRunCmd) AND tonMinOff.Q THEN
        xRunCmd := TRUE;
    END_IF
ELSE
    IF xRunCmd AND (tonMinRun.Q OR (eMode = E_PumpMode.PM_MANUAL)) THEN
        xRunCmd := FALSE;
    END_IF
END_IF

// --- Status ---
xAvailable := (eMode = E_PumpMode.PM_AUTO) AND (NOT xFault) AND xPermissive;

IF xFault THEN
    eState := E_PumpState.PS_FAULT;
ELSIF eMode = E_PumpMode.PM_OFF THEN
    eState := E_PumpState.PS_OFF;
ELSIF xRunCmd AND (NOT xRunFb) THEN
    eState := E_PumpState.PS_STARTING;
ELSIF xRunFb THEN
    eState := E_PumpState.PS_RUNNING;
ELSE
    eState := E_PumpState.PS_STANDBY;
END_IF
```

Notes on this block:

- The minimum-off timer starts counting at power-up, which delays the first start after a restart. This is the basis for staggered restarts (FR-12).
- A pump running locally through a hardwired hand switch produces run feedback without a command. This block reports that as "unexpected run" (code 3). Adapt the logic if the plant uses local operation.
- Retentive storage of `udiRunSec` is platform-specific (retain or persistent variables, retentive data blocks, or retained tags).

#### Duplex Controller

```pascal
FUNCTION_BLOCK FB_DuplexController
VAR_INPUT
    rLevelPct     : REAL;
    xLevelValid   : BOOL;
    xBkpStartReq  : BOOL;     // backup float: level at or below start
    xBkpStopReq   : BOOL;     // backup float: level at or above stop
    rLeadStart    : REAL := 50.0;
    rLagStart     : REAL := 35.0;
    rLeadStop     : REAL := 90.0;
    rLagStop      : REAL := 80.0;
    eAltMode      : E_AltMode := E_AltMode.ALT_CYCLE;
    xAvailA       : BOOL;
    xAvailB       : BOOL;
    udiRunSecA    : UDINT;
    udiRunSecB    : UDINT;
END_VAR
VAR_OUTPUT
    xReqA          : BOOL;
    xReqB          : BOOL;
    xLeadIsA       : BOOL := TRUE;
    xLeadDemand    : BOOL;
    xLagDemand     : BOOL;
    xSetpointError : BOOL;
END_VAR
VAR
    rLeadStartI : REAL := 50.0;   // internal copies: last valid setpoint set
    rLagStartI  : REAL := 35.0;
    rLeadStopI  : REAL := 90.0;
    rLagStopI   : REAL := 80.0;
    xSpOk       : BOOL;
    ftLead      : F_TRIG;
    xCycleLeadA : BOOL := TRUE;
    xRtLeadA    : BOOL := TRUE;
    xPrefLeadA  : BOOL := TRUE;
    xLeadLost   : BOOL;
END_VAR

// 1. Setpoint validation: accept only strictly ordered, in-range sets
xSpOk := (rLagStart > 0.0) AND (rLagStart < rLeadStart)
         AND (rLeadStart < rLagStop) AND (rLagStop < rLeadStop)
         AND (rLeadStop < 100.0);
IF xSpOk THEN
    rLeadStartI := rLeadStart;
    rLagStartI  := rLagStart;
    rLeadStopI  := rLeadStop;
    rLagStopI   := rLagStop;
END_IF
xSetpointError := NOT xSpOk;

// 2. Demand flags with hysteresis
IF xLevelValid THEN
    IF rLevelPct <= rLeadStartI THEN
        xLeadDemand := TRUE;
    ELSIF rLevelPct >= rLeadStopI THEN
        xLeadDemand := FALSE;
    END_IF
    IF rLevelPct <= rLagStartI THEN
        xLagDemand := TRUE;
    ELSIF rLevelPct >= rLagStopI THEN
        xLagDemand := FALSE;
    END_IF
ELSE
    // Degraded mode: backup floats drive the lead pump only
    IF xBkpStartReq THEN
        xLeadDemand := TRUE;
    ELSIF xBkpStopReq THEN
        xLeadDemand := FALSE;
    END_IF
    xLagDemand := FALSE;
END_IF

// 3. Preferred lead according to the alternation mode
ftLead(CLK := xLeadDemand);
CASE eAltMode OF
    E_AltMode.ALT_CYCLE:
        IF ftLead.Q THEN
            xCycleLeadA := NOT xCycleLeadA;
        END_IF
        xPrefLeadA := xCycleLeadA;
    E_AltMode.ALT_RUNTIME:
        IF NOT xLeadDemand THEN
            xRtLeadA := (udiRunSecA <= udiRunSecB);
        END_IF
        xPrefLeadA := xRtLeadA;
    E_AltMode.ALT_FIXED_A:
        xPrefLeadA := TRUE;
    E_AltMode.ALT_FIXED_B:
        xPrefLeadA := FALSE;
END_CASE

// 4. Lead assignment: only when idle or when the current lead is lost
xLeadLost := (xLeadIsA AND (NOT xAvailA)) OR ((NOT xLeadIsA) AND (NOT xAvailB));
IF (NOT xLeadDemand) OR xLeadLost THEN
    IF xAvailA AND xAvailB THEN
        xLeadIsA := xPrefLeadA;
    ELSIF xAvailA THEN
        xLeadIsA := TRUE;
    ELSIF xAvailB THEN
        xLeadIsA := FALSE;
    END_IF
END_IF

// 5. Map demands to pump requests
xReqA := (xLeadIsA AND xLeadDemand) OR ((NOT xLeadIsA) AND xLagDemand);
xReqB := ((NOT xLeadIsA) AND xLeadDemand) OR (xLeadIsA AND xLagDemand);
```

#### Alarm Handler

```pascal
FUNCTION_BLOCK FB_Alarm
VAR_INPUT
    xCondition : BOOL;
    tOnDelay   : TIME := T#3S;
    xLatching  : BOOL;
    xAck       : BOOL;
    xReset     : BOOL;      // clears a latched alarm once the condition is gone
END_VAR
VAR_OUTPUT
    xActive  : BOOL;
    xUnacked : BOOL;
END_VAR
VAR
    tonDly : TON;
    rtAct  : R_TRIG;
    rtAck  : R_TRIG;
    xMem   : BOOL;
END_VAR

tonDly(IN := xCondition, PT := tOnDelay);
rtAct(CLK := tonDly.Q);
rtAck(CLK := xAck);

IF xLatching THEN
    IF tonDly.Q THEN
        xMem := TRUE;
    ELSIF xReset THEN
        xMem := FALSE;
    END_IF
    xActive := xMem;
ELSE
    xActive := tonDly.Q;
END_IF

IF rtAct.Q THEN
    xUnacked := TRUE;
ELSIF rtAck.Q THEN
    xUnacked := FALSE;
END_IF
```

#### Main Program

```pascal
PROGRAM PRG_TankLevel
VAR
    // --- Physical inputs (mapped to the I/O list) ---
    iLT101_Raw   : INT;
    xES001_Ok    : BOOL;
    xLSHH101_Ok  : BOOL;
    xLSL001_Ok   : BOOL;
    xLS102_Low   : BOOL;
    xLS103_High  : BOOL;
    xP101A_RunFb : BOOL;
    xP101A_OvlOk : BOOL;
    xP101B_RunFb : BOOL;
    xP101B_OvlOk : BOOL;

    // --- Physical outputs ---
    xP101A_Cmd   : BOOL;
    xP101B_Cmd   : BOOL;
    xHorn        : BOOL;
    xBeacon      : BOOL;

    // --- HMI interface ---
    eModeA       : E_PumpMode := E_PumpMode.PM_AUTO;
    eModeB       : E_PumpMode := E_PumpMode.PM_AUTO;
    xManCmdA     : BOOL;
    xManCmdB     : BOOL;
    eAltMode     : E_AltMode  := E_AltMode.ALT_CYCLE;
    rSpLeadStart : REAL := 50.0;
    rSpLagStart  : REAL := 35.0;
    rSpLeadStop  : REAL := 90.0;
    rSpLagStop   : REAL := 80.0;
    rAlmHigh     : REAL := 95.0;
    rAlmLow      : REAL := 20.0;
    rAlmLowLow   : REAL := 10.0;
    xAckCmd      : BOOL;
    xResetCmd    : BOOL;

    // --- Function block instances ---
    fbLevel      : FB_LevelInput;
    fbDuplex     : FB_DuplexController;
    fbPumpA      : FB_PumpControl;
    fbPumpB      : FB_PumpControl;
    fbAlmH       : FB_Alarm;
    fbAlmL       : FB_Alarm;
    fbAlmLL      : FB_Alarm;
    fbAlmHH      : FB_Alarm;
    fbAlmSuct    : FB_Alarm;
    fbAlmXmtr    : FB_Alarm;
    fbAlmPA      : FB_Alarm;
    fbAlmPB      : FB_Alarm;
    fbAlmNoPmp   : FB_Alarm;
    fbAlmSp      : FB_Alarm;

    // --- Internal ---
    xPermissive  : BOOL;
    xC_High, xC_Low, xC_LowLow, xC_HH, xC_Suction : BOOL;
    xC_Xmtr, xC_PumpA, xC_PumpB, xC_NoPump, xC_Sp  : BOOL;
END_VAR

// 1. Level measurement (rCycleS must equal the task interval)
fbLevel(iRaw := iLT101_Raw, rCycleS := 0.1);

// 2. Run permissives (the hardwired circuit is the primary protection)
xPermissive := xES001_Ok AND xLSHH101_Ok AND xLSL001_Ok;

// 3. Duplex logic
fbDuplex(
    rLevelPct    := fbLevel.rLevelPct,
    xLevelValid  := NOT fbLevel.xFault,
    xBkpStartReq := xLS102_Low,
    xBkpStopReq  := xLS103_High,
    rLeadStart   := rSpLeadStart,
    rLagStart    := rSpLagStart,
    rLeadStop    := rSpLeadStop,
    rLagStop     := rSpLagStop,
    eAltMode     := eAltMode,
    xAvailA      := fbPumpA.xAvailable,
    xAvailB      := fbPumpB.xAvailable,
    udiRunSecA   := fbPumpA.udiRunSec,
    udiRunSecB   := fbPumpB.udiRunSec);

// 4. Pump units (different min-off times stagger restarts after power loss)
fbPumpA(
    eMode := eModeA, xAutoRequest := fbDuplex.xReqA, xManualCmd := xManCmdA,
    xPermissive := xPermissive, xOverloadOk := xP101A_OvlOk,
    xRunFb := xP101A_RunFb, xFaultReset := xResetCmd,
    tMinOff := T#120S);
fbPumpB(
    eMode := eModeB, xAutoRequest := fbDuplex.xReqB, xManualCmd := xManCmdB,
    xPermissive := xPermissive, xOverloadOk := xP101B_OvlOk,
    xRunFb := xP101B_RunFb, xFaultReset := xResetCmd,
    tMinOff := T#150S);

xP101A_Cmd := fbPumpA.xRunCmd;
xP101B_Cmd := fbPumpB.xRunCmd;

// 5. Alarm conditions
xC_High    := (NOT fbLevel.xFault) AND (fbLevel.rLevelPct >= rAlmHigh);
xC_Low     := (NOT fbLevel.xFault) AND (fbLevel.rLevelPct <= rAlmLow);
xC_LowLow  := (NOT fbLevel.xFault) AND (fbLevel.rLevelPct <= rAlmLowLow);
xC_HH      := NOT xLSHH101_Ok;
xC_Suction := NOT xLSL001_Ok;
xC_Xmtr    := fbLevel.xFault;
xC_PumpA   := fbPumpA.xFault;
xC_PumpB   := fbPumpB.xFault;
xC_NoPump  := (NOT fbPumpA.xAvailable) AND (NOT fbPumpB.xAvailable);
xC_Sp      := fbDuplex.xSetpointError;

fbAlmH    (xCondition := xC_High,    tOnDelay := T#5S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmL    (xCondition := xC_Low,     tOnDelay := T#5S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmLL   (xCondition := xC_LowLow,  tOnDelay := T#5S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmHH   (xCondition := xC_HH,      tOnDelay := T#1S,  xLatching := TRUE,  xAck := xAckCmd, xReset := xResetCmd);
fbAlmSuct (xCondition := xC_Suction, tOnDelay := T#3S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmXmtr (xCondition := xC_Xmtr,    tOnDelay := T#1S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmPA   (xCondition := xC_PumpA,   tOnDelay := T#0S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmPB   (xCondition := xC_PumpB,   tOnDelay := T#0S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmNoPmp(xCondition := xC_NoPump,  tOnDelay := T#10S, xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);
fbAlmSp   (xCondition := xC_Sp,      tOnDelay := T#1S,  xLatching := FALSE, xAck := xAckCmd, xReset := xResetCmd);

// 6. Annunciation: horn for unacknowledged high-priority alarms, beacon for any active alarm
xHorn := fbAlmHH.xUnacked OR fbAlmLL.xUnacked OR fbAlmSuct.xUnacked OR fbAlmXmtr.xUnacked
         OR fbAlmPA.xUnacked OR fbAlmPB.xUnacked OR fbAlmNoPmp.xUnacked;
xBeacon := fbAlmH.xActive OR fbAlmL.xActive OR fbAlmLL.xActive OR fbAlmHH.xActive
           OR fbAlmSuct.xActive OR fbAlmXmtr.xActive OR fbAlmPA.xActive OR fbAlmPB.xActive
           OR fbAlmNoPmp.xActive OR fbAlmSp.xActive;
```

Function blocks read the outputs of other blocks from the previous scan (for example, `fbPumpA.xAvailable`). This introduces a one-scan delay, which is negligible for tank dynamics.

### Variable-Speed Pump Variant

A VFD allows the pump to follow the demand instead of cycling on and off. For a tank, the controlled process is an **integrator**: the level changes at a rate proportional to the net flow:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out}$$

Because the tank is a buffer, an **averaging level controller** (low gain, slow integral action) is usually preferred. It lets the level move within its band while smoothing the flow changes sent downstream.

The discrete PI law with error $e$:

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau\right)$$

#### Starting-Point Tuning for an Integrating Process

The SIMC rule for an integrating process with slope $k'$ (level change per second per unit of output) and effective delay $\theta$ gives:

$$K_c = \frac{1}{k'(\tau_c + \theta)}, \qquad T_i = 4(\tau_c + \theta)$$

where $\tau_c$ is the desired closed-loop time constant.

**Example**

Using the tank above, an output change of 1% speed changes flow by $0.4\ \text{m}^3/\text{h} = 1.111\times10^{-4}\ \text{m}^3/\text{s}$, assuming flow is proportional to speed (not accurate against a static head). The level rate in percent of the 4.0 m span is:

$$k' = \frac{1.111\times10^{-4}}{7.069}\times\frac{100}{4.0} = 3.93\times10^{-4}\ \%/\text{s per \%}$$

With $\tau_c = 600\ \text{s}$ and $\theta = 2\ \text{s}$:

$$K_c = \frac{1}{3.93\times10^{-4}\times 602} = 4.2, \qquad T_i = 4\times 602 = 2408\ \text{s}$$

[Inference: this is a first estimate built on a linearized model. Verify it in simulation and on the plant, and adjust for the real pump and system curves.]

#### PI Function Block with Anti-Windup

```pascal
FUNCTION_BLOCK FB_PI
VAR_INPUT
    rSp      : REAL;             // setpoint [%]
    rPv      : REAL;             // process value [%]
    rKp      : REAL := 4.0;
    rTiS     : REAL := 2400.0;   // integral time [s]; 0 disables the integral term
    rOutMin  : REAL := 30.0;     // minimum pump speed [%]
    rOutMax  : REAL := 100.0;
    xAuto    : BOOL;
    rManOut  : REAL;
    xReverse : BOOL := TRUE;     // TRUE: output rises when PV is below SP (fill tank)
    rCycleS  : REAL := 0.1;
END_VAR
VAR_OUTPUT
    rOut : REAL;
END_VAR
VAR
    rErr    : REAL;
    rP      : REAL;
    rI      : REAL;
    rUnsat  : REAL;
END_VAR

IF xReverse THEN
    rErr := rSp - rPv;
ELSE
    rErr := rPv - rSp;
END_IF
rP := rKp * rErr;

IF xAuto THEN
    rUnsat := rP + rI;
    // Conditional integration: stop integrating while saturated and driving further into the limit
    IF rTiS > 0.0 THEN
        IF ((rUnsat < rOutMax) OR (rErr < 0.0)) AND ((rUnsat > rOutMin) OR (rErr > 0.0)) THEN
            rI := rI + rKp * rErr * rCycleS / rTiS;
        END_IF
    END_IF
    rOut := LIMIT(rOutMin, rP + rI, rOutMax);
ELSE
    rOut := LIMIT(rOutMin, rManOut, rOutMax);
    rI := rOut - rP;                 // bumpless transfer to Auto
END_IF
```

Further VFD design points:

- Start and stop still follow level thresholds. The PI controller acts only while the pump is running, and a minimum speed (typically set by the pump manufacturer's minimum-flow and cooling guidance) applies.
- Use ramp times that avoid hydraulic transients such as water hammer.
- Keep an independent hardwired high-high cutout.

### Drain-Mode Variant

In a **sump or wet well** the pumps empty the tank, so the logic mirrors the fill case. Feeding an inverted level $L' = 100 - L$ into the fill-mode controller reuses all the logic:

| Aspect | Fill (supply) tank | Drain (sump / wet well) |
| --- | --- | --- |
| Pumps start when | Level falls to the start setpoint | Level rises to the start setpoint |
| Pumps stop when | Level rises to the stop setpoint | Level falls to the stop setpoint |
| Dry-run protection | Source low-level switch | Tank low-level cutout near the stop level |
| Overflow protection | High-high stops the pumps | High-high starts all available pumps and alarms (inflow cannot be stopped) |
| Setpoint order (low to high) | Lag start < Lead start < Lag stop < Lead stop | Lead stop < Lag stop < Lead start < Lag start |

**Example**

Drain setpoints: lead start 60%, lag start 75%, lag stop 40%, lead stop 20%. Inverting each gives fill-style values: lead start 40, lag start 25, lag stop 60, lead stop 80, which satisfy 25 < 40 < 60 < 80. Apply the inversion to the measurement and to the setpoint display consistently so operators always see real tank level.

### HMI Design

**Overview screen:**

- Tank graphic with level bar, numeric percent and units, and horizontal markers for start, stop and alarm levels.
- Pump symbols with state text and shape change in addition to color: grey (Off or standby), green (running), yellow (starting), red (fault). Never rely on color alone.
- Lead/lag role indicator, run hours and pump fault text.

**Controls:**

- Per-pump Off / Manual / Auto selector, with manual start/stop buttons enabled only in Manual.
- Alternation mode selector and run-hour reset (protected).
- Acknowledge and Reset buttons.

**Setpoints:**

- Entry fields with enforced limits and a password-protected level.
- Visible feedback when the PLC rejects an invalid set (the setpoint-error alarm).

**Alarm list and trends:**

- Alarm list showing time, tag, description, priority and state (active, unacknowledged, returned to normal).
- Trend of level, setpoints and pump running states for diagnosing cycling and fill rates.

### Simulation and Virtual Commissioning

A plant model allows the entire program to be tested before wiring. The tank is an integrator, so a few lines reproduce its behavior.

```pascal
FUNCTION_BLOCK FB_TankSim
VAR_INPUT
    xPumpA     : BOOL;
    xPumpB     : BOOL;
    rQPumpEach : REAL := 40.0;     // m3/h per pump
    rQDemand   : REAL := 15.0;     // m3/h
    rAreaM2    : REAL := 7.0686;
    rHeightM   : REAL := 4.0;
    rCycleS    : REAL := 0.1;
    rSpeedUp   : REAL := 1.0;      // time acceleration factor
END_VAR
VAR_OUTPUT
    rLevelPct : REAL;
    iRaw      : INT;               // simulated 0..27648 analog value
END_VAR
VAR
    rLevelM : REAL := 2.2;         // starting level [m]
    rQin    : REAL;
    rmA     : REAL;
END_VAR

rQin := 0.0;
IF xPumpA THEN rQin := rQin + rQPumpEach; END_IF
IF xPumpB THEN rQin := rQin + rQPumpEach; END_IF

rLevelM := rLevelM + ((rQin - rQDemand) / 3600.0 / rAreaM2) * rCycleS * rSpeedUp;
rLevelM := LIMIT(0.0, rLevelM, rHeightM);

rLevelPct := rLevelM / rHeightM * 100.0;
rmA       := 4.0 + 16.0 * rLevelPct / 100.0;
iRaw      := REAL_TO_INT((rmA - 4.0) / 16.0 * 27648.0);
```

Simulation hookup:

- Feed `iLT101_Raw := fbSim.iRaw`.
- Drive `xPumpA` and `xPumpB` from the command outputs.
- Simulate run feedback with a short on-delay timer on each command (for example 1 s).
- Simulate overload, suction low and high-high through forced inputs.

**Output**

Scenario 1: demand 15 m³/h, one pump (40 m³/h) running, level starts at 55% and falls. Net rates are 0.884 %/min draining and 1.473 %/min filling:

| Time (min) | Level (%) | Event |
| --- | --- | --- |
| 0.0 | 55.0 | Both pumps off, level falling |
| 5.7 | 50.0 | Lead demand set, Pump A starts after the minimum-off timer allows it |
| 32.8 | 90.0 | Lead stop reached, Pump A stops |
| 78.0 | 50.0 | Lead demand set, Pump B becomes lead (cycle alternation) and starts |
| 105.2 | 90.0 | Pump B stops |

The cycle is about 72.4 min, matching the calculation above.

Scenario 2: demand raised to 55 m³/h (above one pump's capacity). Pump A alone loses 15 m³/h net, so level falls about 0.884 %/min. At 35% (about 17 min after the lead start) the lag demand sets and Pump B joins. Both pumps together deliver 80 m³/h, giving a net gain of 25 m³/h, so level rises about 1.473 %/min to 80%, where the lag pump stops (about 30.6 min later). The lead pump then keeps running continuously while the lag pump cycles on peaks.

### Testing and Commissioning

| # | Test | Method | Expected result |
| --- | --- | --- | --- |
| 1 | Loop check of LT-101 | Inject 4, 12, 20 mA | Display 0%, 50%, 100% |
| 2 | Transmitter failure | Disconnect LT-101 | LT fault alarm after about 2 s; backup float control active; last good level held |
| 3 | Float switch action | Lift and lower each float; open the wire | LSHH, LSL and backup floats change state; wire break reads as alarm |
| 4 | Motor rotation and starter check | Bump each motor with the pump isolated and locked out per procedure | Correct rotation and feedback |
| 5 | Lead start and stop | Simulate or raise and lower the level across the setpoints | Starts at 50%, stops at 90% |
| 6 | Lag assist | Increase demand or simulate a low level | Lag starts at 35%, stops at 80% |
| 7 | Alternation | Complete two cycles in Cycle mode | Lead swaps each cycle |
| 8 | Overload | Trip an overload relay on the lead pump | Fault latches, other pump takes over, alarm raised |
| 9 | Fail-to-start | Remove feedback while the command is active | Fault code 2 after the timeout |
| 10 | Unexpected run | Force feedback TRUE with no command | Fault code 3 after the timeout |
| 11 | Dry-run protection | Open LSL-001 | Pumps stop, start inhibited, alarm active |
| 12 | Hardwired overflow protection | Open LSHH-101 with the PLC powered down | Starters cannot energize |
| 13 | Power-fail restart | Cycle control power while demand exists | Pumps restart staggered after their minimum-off times |
| 14 | E-stop | Operate the E-stop | Pumps de-energize; restart requires deliberate reset |
| 15 | Alarm handling | Trigger, acknowledge, clear, reset | Horn and flash behave per the alarm table |
| 16 | Mode changes | Switch Off, Manual and Auto during operation | No unexpected starts or stops |

Keep a signed test record with dates, as-found and as-left values, and the program version.

### Safety, Reliability and Electrical Considerations

- **Independent protection:** a standard PLC is not a safety device. Overflow cutout and dry-run cutout should work without the PLC, for example by wiring the float switches in series with the starter control circuits. Where the risk assessment demands a defined integrity level, use certified safety components and design to the applicable functional safety standard.
- **Motor protection:** use motor-protective circuit breakers or properly sized overload relays, and wire their auxiliary contacts to the PLC.
- **Electrical safety:** follow the applicable electrical code and machine standards (for example IEC 60204-1, NFPA 79 or local equivalents). Use lockout/tagout when working on pumps, and guard rotating equipment.
- **Hazardous areas:** if the liquid or atmosphere is flammable, use equipment and wiring methods rated for the classified area, including intrinsically safe barriers on instrument loops where required.
- **Hydraulic effects:** ramp VFDs or use soft starters, and select check valves that close without slamming, to limit water hammer. Provide priming or flooded suction so pumps do not start dry.
- **Power quality:** consider an uninterruptible supply for the controller and instruments so alarms survive short outages.
- **Cybersecurity:** restrict HMI and network access, protect setpoint changes with authentication, and segment control networks from corporate networks.
- **Manual fallback:** a hardwired hand-off-auto selector in the starter circuit lets operators run a pump if the PLC fails, with the hardwired high-high and low-level interlocks still in effect.

### Vendor Platform Notes

| Function | CODESYS / IEC 61131-3 | Siemens TIA Portal | Rockwell Studio 5000 |
| --- | --- | --- | --- |
| Analog scaling | Arithmetic as in `FB_LevelInput` | `NORM_X` and `SCALE_X` | `SCL` / `SCP` instructions |
| Edge detection | `R_TRIG`, `F_TRIG` | `R_TRIG`, `F_TRIG` or edge contacts | `ONS`, `OSR`, `OSF` |
| Timers | `TON`, `TOF` | IEC timers (`TON`, `TOF`) | `TON` with TIMER tag (`.DN`) |
| Retentive data | `VAR RETAIN` or `PERSISTENT` | Retain option in data blocks | Tag retention across power cycle (verify default behavior) |
| PID | Custom block or library | `PID_Compact` | `PIDE` / `PID` instruction |
| Alarm handling | Custom block | Alarm objects in the HMI | `ALMD` / `ALMA` instructions |

[Unverified: instruction names and defaults can change between versions; consult the documentation of the exact firmware and software release.]

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Pumps never start in Auto | Permissive false (E-stop, LSHH or LSL), mode not Auto, minimum-off timer still running, setpoint error | Check the permissive chain and mode, wait for the timer, check the setpoint-error alarm |
| Pump short-cycles | Band too narrow, noisy level, minimum timers set too low | Widen the band, increase the filter time constant, extend minimum run and off times |
| Level reading jumps | Turbulent inlet, foam, electrical noise | Use a stilling well, shield and ground wiring, increase the filter time constant |
| Fail-to-start fault with a running pump | Feedback wiring, wrong contact, timeout too short | Verify the auxiliary contact and wiring; review the feedback timeout |
| Lag pump never starts | Lag start setpoint too low, demand within one pump's capacity, lag pump unavailable | Review setpoints, check demand versus capacity, check pump mode and faults |
| Lead does not alternate | Fixed-lead mode selected, or one pump unavailable | Check the alternation selector and pump availability |
| Level reads 0% or 100% unexpectedly | Wrong count range for the module, transmitter range mismatch | Check module count range, transmitter range, and engineering-unit limits |
| Fill alarm with a running pump | Closed valve, air lock, clogged suction, broken coupling | Inspect the suction side and pump; check discharge pressure or flow |
| Both pumps trip together | Common cause: permissive loss, power quality, shared interlock | Examine the permissive status and the power supply |

### Extensions

- **Third pump or larger group:** generalize the lead/lag logic to a list of available pumps with ordered starts.
- **Flow-based diagnostics:** use FT-101 to detect dead-heading, dry running and pump wear.
- **Predictive maintenance:** log motor current, vibration and run hours for trending.
- **SCADA and remote access:** expose a defined tag set (level, states, alarms, setpoints, run hours) through OPC UA or Modbus, with authentication and encryption.
- **Energy optimization:** shift pumping to lower-tariff periods when the level band allows, or use VFD optimization.
- **Redundant instrumentation:** add a second transmitter and compare for deviation alarms.

### Capstone Deliverables and Assessment Checklist

| Deliverable | Contents |
| --- | --- |
| Functional design specification | Process description, requirements, modes, setpoints, alarm list |
| P&ID and I/O list | Instruments, tags, signal types, addresses, fail-safe states |
| Electrical schematics | Starter circuits, hardwired interlocks, instrument loops |
| PLC program | Structured, commented code with the function blocks above (or equivalent ladder) |
| HMI project | Screens, alarm list, trends, access levels |
| Simulation and test report | Scenarios, results, fault-injection outcomes |
| Operations notes | Startup, shutdown, alarm responses, restart procedure |

Self-check before submitting:

- Setpoint ordering is validated and documented.
- Every protective input is wired fail-safe.
- Each alarm has a delay, a priority and a documented response.
- Hardwired overflow and dry-run protection is demonstrated independent of the PLC.
- Transmitter loss, pump faults and power-up behavior have each been tested.
- Variables and instances are named consistently and commented.

**Key Points**

- A duplex tank-level controller combines measurement validation, hysteresis, lead/lag/alternation logic and per-pump protection.
- The control band, pump capacity and demand determine cycle time. Check starts per hour against the motor limits.
- Hysteresis and minimum run and off timers prevent rapid cycling and protect motors.
- Availability-based lead selection gives automatic failover when a pump faults or is taken out of Auto.
- Scaling, filtering and wire-break detection make the analog level trustworthy. Backup floats keep the station operating if the transmitter fails.
- Hardwired, normally closed protective devices provide protection that does not depend on PLC software.
- A simple integrator model of the tank allows full logic testing before commissioning.
- Alarms need delays, priorities, acknowledgement and defined operator responses.
- Platform differences in timers, retentive memory and instruction names must be verified on the target controller.

**Conclusion**

The tank level and pump control project brings together the core PLC skills in one realistic system. Scaling and validating an analog signal, building hysteresis and sequencing logic, handling modes and faults, and presenting alarms through an HMI all contribute to a station that behaves predictably, including under failure conditions. A design that keeps protection hardwired and independent of the PLC, proves the logic against a simulated process, and documents its tests is the standard to apply to larger automation projects.

**Related Topics**

- PID tuning for integrating processes and averaging level control
- Variable frequency drive integration and pump curve optimization
- Motor starter types: direct on-line, star-delta and soft starters
- Alarm management (ISA-18.2 style rationalization)
- HMI/SCADA design practices and high-performance HMI
- Redundant sensors and voting logic
- Functional safety for overflow and dry-run protection (ISO 13849, IEC 61511 and IEC 62061)
- OPC UA and Modbus integration for pump stations
- Virtual commissioning with process simulation
- Predictive maintenance for pumps and motors