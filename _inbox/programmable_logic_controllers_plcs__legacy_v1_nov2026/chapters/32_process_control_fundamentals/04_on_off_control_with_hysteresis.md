## On Off Control with Hysteresis

### Overview

On/off control (also called **two-position**, **bang-bang**, or **relay** control) drives the final control element to one of only two states: fully on or fully off. The controller compares the **process variable (PV)**, the measured quantity being controlled, against the **setpoint (SP)**, the desired PV value, and switches the **manipulated variable (MV)**, the quantity the controller adjusts, between its two states.

Without any switching margin, a controller that switches exactly at the setpoint reacts to every tiny fluctuation, caused by sensor noise or by the PV crossing the SP repeatedly, and chatters the output at very high frequency. **Hysteresis** (also called a **deadband** or **differential gap**) solves this by using two different switching thresholds. The output turns on at one PV value and turns off at a different PV value, so the output only changes after the PV has moved a meaningful distance.

On/off control with hysteresis is the simplest feedback strategy in a PLC. It is used where precision is not critical, the actuator is naturally discrete (contactor, relay, solenoid valve, fixed-speed pump), or the process is slow and tolerant of cycling around the setpoint.

**Key Points**

- The output has only two states, so the PV never settles exactly at the SP. It **cycles** around the SP in a sustained oscillation (a limit cycle).
- Hysteresis trades control precision for actuator life: a wider band gives fewer switchings and a larger PV swing.
- The controller has **memory**. For PVs inside the band, the output depends on the previous output state, so the logic needs a latch or a retained internal state.
- The cycling amplitude and period depend on the hysteresis width, the process gain, the time constant, and the dead time.
- On/off control is a form of nonlinear feedback with no tuning parameters other than the SP and the hysteresis, but equipment timing protection (minimum on and off times) is usually required in addition.

### Principle of Operation

#### Control Law

Let $SP$ be the setpoint and $H$ the total hysteresis width (the differential gap). The switching thresholds are placed symmetrically around the SP:

$$PV_{on,heat}=SP-\frac{H}{2},\qquad PV_{off,heat}=SP+\frac{H}{2}$$

For a **reverse-acting** loop (the PV falls when the output is off, such as heating), the output logic is:

$$u_k=
\begin{cases}
1 \ (\text{ON}), & PV_k \le SP-\dfrac{H}{2}\\[4pt]
0 \ (\text{OFF}), & PV_k \ge SP+\dfrac{H}{2}\\[4pt]
u_{k-1}, & \text{otherwise (inside the band)}
\end{cases}$$

For a **direct-acting** loop (the PV rises when the output is off, such as cooling or filling a tank that drains), the thresholds swap roles:

$$u_k=
\begin{cases}
1 \ (\text{ON}), & PV_k \ge SP+\dfrac{H}{2}\\[4pt]
0 \ (\text{OFF}), & PV_k \le SP-\dfrac{H}{2}\\[4pt]
u_{k-1}, & \text{otherwise}
\end{cases}$$

The third case, $u_k=u_{k-1}$, is what gives the controller its hysteresis behavior: within the band the output holds its last state.

| Term | Meaning |
| --- | --- |
| Differential gap $H$ | Total width between the switch-on and switch-off thresholds |
| Upper threshold | $SP+H/2$ for a symmetric band |
| Lower threshold | $SP-H/2$ for a symmetric band |
| Deadband (hysteresis band) | The PV region between thresholds in which the output holds its state |
| Cycle time (period) | Duration of one on-off-on sequence |
| Duty cycle | Fraction of the cycle spent in the ON state |

Some controllers use **asymmetric** bands (for example, switch on at $SP-H$ and off at $SP$) or **offset bands** in which the SP marks the *turn-off* point only. The symmetric form is used here, and each vendor's documentation determines how the threshold positions are defined.

#### Relay Characteristic

The input-output relation is a loop (a hysteresis relay), not a single curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="On/off controller hysteresis characteristic (svg_diagram)">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">On/Off Controller Hysteresis Characteristic, Reverse Acting (svg_diagram)</text>
<line x1="80" y1="340" x2="700" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#arrH)" />
<line x1="80" y1="340" x2="80" y2="50" stroke="#333333" stroke-width="2" marker-end="url(#arrH)" />
<text x="705" y="344" font-family="Arial, sans-serif" font-size="12" fill="#111111">PV</text>
<text x="52" y="46" font-family="Arial, sans-serif" font-size="12" fill="#111111">Output</text>

<text x="62" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">OFF (0)</text>

<text x="62" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">ON (1)</text>

<line x1="80" y1="300" x2="700" y2="300" stroke="`#cccccc`" stroke-width="1" stroke-dasharray="4,4" />

<line x1="80" y1="100" x2="700" y2="100" stroke="`#cccccc`" stroke-width="1" stroke-dasharray="4,4" />

<line x1="280" y1="340" x2="280" y2="100" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="480" y1="340" x2="480" y2="100" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="380" y1="340" x2="380" y2="100" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="2,4" />
<text x="280" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SP − H/2</text>
<text x="380" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SP</text>
<text x="480" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SP + H/2</text>
<line x1="280" y1="395" x2="480" y2="395" stroke="#333333" stroke-width="1.5" marker-start="url(#arrH)" marker-end="url(#arrH)" />
<text x="380" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">hysteresis band H</text>
<polyline points="100,100 280,100 480,100" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="280" y1="100" x2="200" y2="100" stroke="#c0392b" stroke-width="3" marker-end="url(#arrHR)" />
<line x1="480" y1="100" x2="480" y2="296" stroke="#c0392b" stroke-width="3" marker-end="url(#arrHR)" />
<text x="490" y="205" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">turns OFF when PV rises to SP + H/2</text>
<polyline points="100,300 280,300 480,300" fill="none" stroke="#1a56b3" stroke-width="3" />
<line x1="480" y1="300" x2="560" y2="300" stroke="#1a56b3" stroke-width="3" marker-end="url(#arrHB)" />
<line x1="280" y1="300" x2="280" y2="104" stroke="#1a56b3" stroke-width="3" marker-end="url(#arrHB)" />
<text x="100" y="205" font-family="Arial, sans-serif" font-size="12" fill="#1a56b3">turns ON when PV falls to SP − H/2</text>

<text x="380" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">PV decreasing path (red, ON held) | PV increasing path (blue, OFF held)</text>

</svg>

Between $SP-H/2$ and $SP+H/2$ two output values are possible for the same PV, and the path actually followed depends on the direction from which the PV entered the band.

### Time-Domain Behavior

#### Resulting Limit Cycle

With a heating actuator that is either fully on or fully off, the PV follows an alternating rise and fall that stays near the SP.

```mermaid
stateDiagram-v2
    [*] --> OFF
    OFF --> ON: PV falls to SP - H/2 or below
    ON --> OFF: PV rises to SP + H/2 or above
    OFF --> OFF: PV inside band, or above lower threshold
    ON --> ON: PV inside band, or below upper threshold
```

If the process were an ideal first-order system with no dead time, the PV would simply travel between the thresholds. In real processes, **dead time** ($\theta$) and **lag** cause the PV to continue moving after the output switches, so the actual PV swing exceeds the nominal band.

#### Overshoot and Undershoot Due to Dead Time

After the controller turns the output off at the upper threshold, the PV continues to rise for roughly the dead time (plus any additional rise caused by stored energy). The same happens in the other direction after turning on at the lower threshold.

A rule-of-thumb estimate for the PV swing, using the process rate of change near the switching point, is:

$$\Delta PV_{overshoot}\approx\dot{PV}\cdot\theta$$

where $\dot{PV}$ is the PV rate of change at the moment of switching. The peak-to-peak PV swing is approximately:

$$\Delta PV_{p-p}\approx H+\dot{PV}_{heat}\,\theta+\dot{PV}_{cool}\,\theta$$

where $\dot{PV}_{heat}$ is the rate of rise just after turning on and $\dot{PV}_{cool}$ is the rate of fall just after turning off. [Inference: this first-order approximation neglects the time-constant shape of the response and holds best when $\theta$ is small compared with the half-cycle time.]

#### Cycle Time and Switching Frequency

For a process with heating rate $r_h$ (PV units per second while ON) and cooling rate $r_c$ (PV units per second, magnitude, while OFF), and assuming linear ramps and dead time $\theta$, the time spent on each half-cycle is approximately:

$$t_{on}\approx\frac{H+r_c\,\theta}{r_h-r_c\cdot 0}\,\Big/\,\ldots$$

Because the ramp rates vary with PV, a simple and robust approximation uses the effective peak-to-peak swing $\Delta PV_{p-p}$ from above:

$$t_{on}\approx\frac{\Delta PV_{p-p}}{r_h},\qquad t_{off}\approx\frac{\Delta PV_{p-p}}{r_c},\qquad T_{cycle}=t_{on}+t_{off}$$

The duty cycle is:

$$D=\frac{t_{on}}{T_{cycle}}=\frac{r_c}{r_h+r_c}$$

[Inference: these equal-swing ramp expressions are only approximate for exponential responses, and each half-cycle needs to be evaluated using the actual response curve when accuracy is required.]

The switching frequency is $f_{sw}=1/T_{cycle}$. Each switching event wears mechanical contacts, so the number of operations per hour is a design parameter.

**Example**

A thermal process is controlled around $SP=60$ °C with $H=2$ °C. The heater raises the temperature at about $r_h=0.10$ °C/s when ON, and the vessel cools at about $r_c=0.04$ °C/s when OFF. The dead time is $\theta=5$ s.

- Overshoot after turning OFF: $0.10\times5=0.5$ °C above the upper threshold.
- Undershoot after turning ON: $0.04\times5=0.2$ °C below the lower threshold.
- Peak-to-peak swing: $\Delta PV_{p-p}\approx2+0.5+0.2=2.7$ °C.
- On time: $t_{on}\approx2.7/0.10=27$ s.
- Off time: $t_{off}\approx2.7/0.04=67.5$ s.
- Cycle time: $T_{cycle}\approx94.5$ s, or about 38 cycles per hour.
- Duty cycle: $D=0.04/(0.10+0.04)=28.6\%$.

**Output**

| Quantity | Value |
| --- | --- |
| Lower threshold | 59 °C |
| Upper threshold | 61 °C |
| Approximate PV range | 58.8 °C to 61.5 °C |
| Peak-to-peak swing | about 2.7 °C |
| Cycle time | about 94.5 s |
| Switchings per hour | about 76 (38 on and 38 off) |

The calculation assumes constant ramp rates. In real exponential responses the rates fall as the PV approaches the heater's equilibrium temperature, and the values change with ambient conditions and load.

### Selecting the Hysteresis Width

The hysteresis width balances two conflicting aims:

| Aim | Preferred Band | Consequence |
| --- | --- | --- |
| Tight PV regulation | Narrow $H$ | More switching operations, shorter actuator life |
| Long actuator life | Wide $H$ | Larger PV swing |
| Noise immunity | $H$ larger than sensor noise peak-to-peak | Avoids false switching |
| Equipment protection | $H$ large enough to enforce minimum cycle time | Avoids short cycling |

#### Selection Guidelines

1. **Noise margin.** The band must exceed the peak-to-peak noise on the measured PV (after filtering), otherwise noise alone crosses both thresholds. A common starting point is $H \ge 2$ to $3$ times the peak-to-peak noise [Inference: rule of thumb, depends on the noise distribution].
2. **Quantization and sensor resolution.** $H$ must be larger than the smallest PV step the input module can report, with additional margin for sensor accuracy.
3. **Allowed PV swing.** The total swing including overshoot, $\Delta PV_{p-p}$, must remain within the process tolerance.
4. **Minimum cycle time.** For a required minimum cycle time $T_{min}$ (for example, set by compressor or contactor limits), solve for $H$ from the relation above. Using the ramp expressions:

$$T_{cycle}=\Delta PV_{p-p}\left(\frac{1}{r_h}+\frac{1}{r_c}\right)\ \Rightarrow\ \Delta PV_{p-p}\ge\frac{T_{min}}{1/r_h+1/r_c}$$

and then $H=\Delta PV_{p-p}-(r_h+r_c)\theta$ in the simplified form above, if the result is positive. If it is negative, the dead time alone already produces enough swing.

**Example**

A refrigeration compressor must run at least 3 minutes per cycle and have a minimum cycle time of 6 minutes. A cooling process has $r_h=0.02$ °C/s (cooling rate with compressor ON, magnitude) and $r_c=0.005$ °C/s (warming rate with compressor OFF), and $\theta=10$ s.

- Required swing: $\Delta PV_{p-p}\ge360/(1/0.02+1/0.005)=360/(50+200)=1.44$ °C.
- Dead-time swing contribution: $(0.02+0.005)\times10=0.25$ °C.
- Required band: $H\ge1.44-0.25=1.19$ °C, so choose $H\approx1.5$ °C to leave margin.

Check: with $H=1.5$ °C the swing is $1.5+0.25=1.75$ °C, giving $T_{cycle}=1.75\times250=437$ s, or about 7.3 minutes. This satisfies the 6-minute requirement, though the on-time of $1.75/0.02=87.5$ s is shorter than the 3-minute minimum run time, so a separate **minimum on-time timer** is also required (see equipment protection below).

### Equipment Protection Functions

Hysteresis alone does not guarantee safe actuator operation. Common protective timers added in PLC logic include:

| Function | Purpose | Typical Setting |
| --- | --- | --- |
| Minimum ON time | Prevents stopping a motor or compressor before it has reached stable operation | Seconds to minutes, per manufacturer |
| Minimum OFF time (anti-short-cycle) | Allows pressure equalization or motor cooldown before restart | Seconds to minutes, per manufacturer |
| Start delay after power restoration | Staggers starts to avoid inrush overload | Seconds, per site |
| Maximum starts per hour | Limits thermal stress on motor windings | Per motor and compressor datasheet |
| Sensor fault response | Drives the output to a defined safe state when the PV is invalid | Application specific |
| Maximum ON time | Detects an open-loop failure where the PV does not respond | Application specific |

Protective timer values are taken from the equipment manufacturer's documentation. They are not derived from the control calculation.

**Important distinction:** an on/off controller's thresholds are operational limits. Independent protection devices such as a high-limit thermostat, pressure relief device, or a safety instrumented function must provide protection against dangerous conditions. The control loop cannot be relied upon for safety.

### Variants and Related Schemes

| Variant | Description | Typical Use |
| --- | --- | --- |
| Symmetric hysteresis | Thresholds at $SP\pm H/2$ | General heating, cooling, level |
| Asymmetric (offset) hysteresis | Switch-on at $SP-H$, switch-off at $SP$ (or the reverse) | Compressors, boilers where the SP is a maximum |
| On/off with no hysteresis | Switching at SP exactly | Not recommended on real signals |
| Three-position (heat/off/cool) | Two bands with a **neutral zone** between | Heating and cooling in one loop (HVAC) |
| Staged on/off | Multiple bands switch multiple actuators in sequence | Multi-stage chillers, boiler banks, pump lead/lag |
| Time-proportioning (PWM) | Duty cycle set by a continuous controller over a fixed window | Resistance heaters with PID output |
| Differential (two-sensor) control | Output depends on the difference between two PVs | Solar collector pump |
| Dual setpoint (high/low) | Independent SPs for the on and off thresholds | Level control, sump pumps |

#### Three-Position Control with a Neutral Zone

For a loop with both a heater and a cooler, a neutral zone ($H_n$) between the two actions avoids both actuators fighting each other:

- Heat ON when $PV\le SP-H_n/2-H_h$, and heat OFF when $PV\ge SP-H_n/2$.
- Cool ON when $PV\ge SP+H_n/2+H_c$, and cool OFF when $PV\le SP+H_n/2$.

Here $H_h$ and $H_c$ are the individual hysteresis widths of the heating and cooling stages. The neutral zone eliminates simultaneous heating and cooling, which wastes energy.

#### Staged Control

For a system with $n$ stages, define a series of thresholds spaced by a stage differential. Stage $i$ turns on at $SP-i\,\Delta+\ldots$ and off at a higher value, so that each stage has its own hysteresis. Staging reduces the swing from any single actuator and spreads wear, and a **rotation** scheme (lead-lag alternation) equalizes run hours.

### Comparison with Other Control Types

| Aspect | On/Off with Hysteresis | Proportional (P) | PID |
| --- | --- | --- | --- |
| Output | Two states | Continuous | Continuous |
| Steady-state behavior | Limit cycle around SP | Constant offset | Zero offset (with integral action) |
| Tuning parameters | SP, hysteresis | SP, gain | SP, gain, integral, derivative |
| Actuator | Contactor, relay, solenoid | Valve, VFD, SCR | Valve, VFD, SCR |
| Suitable process | Slow, high capacity, tolerant | Moderate | Wide range |
| Typical performance | Coarse | Moderate | Precise |
| Complexity | Minimal | Low | Moderate |

On/off control works best when the process has a **large time constant relative to the dead time** (a small controllability ratio $\theta/\tau$), because the PV moves slowly enough that the overshoot from dead time is small relative to the band. It performs poorly on fast or dead-time-dominant processes, where the PV swing becomes large.

### Implementation in a PLC

#### Execution Flow

```mermaid
flowchart TD
    A["Read analog input and scale to engineering units"] --> B["Validate PV: range check and quality"]
    B --> C{"PV valid?"}
    C -->|"No"| D["Drive output to safe state and raise alarm"]
    C -->|"Yes"| E["Optionally filter PV"]
    E --> F["Evaluate hysteresis thresholds"]
    F --> G["Compute requested output state"]
    G --> H{"Protection timers satisfied?"}
    H -->|"No"| I["Hold current output state"]
    H -->|"Yes"| J["Apply requested state"]
    I --> K["Write digital output"]
    J --> K
    D --> K
```

Run the controller in a **cyclic task** with a fixed interval so that timers and filters use a consistent time base. The scan or task interval should be much shorter than the fastest relevant PV change and the minimum timer settings.

#### Basic Hysteresis Controller (Structured Text)

```pascal
FUNCTION_BLOCK FB_OnOffHyst
VAR_INPUT
    PV         : REAL;                 // measured process variable (engineering units)
    SP         : REAL;                 // setpoint (engineering units)
    Hyst       : REAL := 2.0;          // total hysteresis width H (same units as PV)
    ReverseAct : BOOL := TRUE;         // TRUE: output ON when PV is low (heating, filling)
    Enable     : BOOL := TRUE;         // controller enabled
    PV_Fault   : BOOL := FALSE;        // TRUE when the PV is invalid
    SafeState  : BOOL := FALSE;        // output state to apply on fault or disable
END_VAR
VAR_OUTPUT
    Out        : BOOL;                 // controller output (requested state)
    Lower      : REAL;                 // lower threshold (for HMI)
    Upper      : REAL;                 // upper threshold (for HMI)
END_VAR
VAR
    HalfBand   : REAL;
END_VAR

HalfBand := ABS(Hyst) / 2.0;
Lower    := SP - HalfBand;
Upper    := SP + HalfBand;

IF NOT Enable OR PV_Fault THEN
    Out := SafeState;
ELSIF ReverseAct THEN
    IF PV <= Lower THEN
        Out := TRUE;
    ELSIF PV >= Upper THEN
        Out := FALSE;
    END_IF;                            // inside the band: Out keeps its previous value
ELSE
    IF PV >= Upper THEN
        Out := TRUE;
    ELSIF PV <= Lower THEN
        Out := FALSE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The output `Out` is a function block output, so it retains its value between calls when the block instance is declared in a persistent scope. This retained value implements the hysteresis memory. Confirm the retention behavior of function block outputs on the target platform, and note that on some platforms output variables are not retained across power cycles unless declared retentive.

#### Equivalent Ladder Logic (Set/Reset Latch)

The same behavior in ladder diagram form uses a set-reset latch. For a heating loop (reverse acting):

```plaintext
Rung 1:  | PV <= Lower |----------------------( SET   Heater_Cmd )
Rung 2:  | PV >= Upper |----------------------( RESET Heater_Cmd )
```

Place the reset rung after the set rung (or use a reset-dominant latch) so that a PV that is at or above the upper limit always wins, including under unusual threshold settings. Add a rung that resets `Heater_Cmd` when the PV is invalid or the controller is disabled. The condition `Lower < Upper` must be guaranteed (hysteresis greater than zero), otherwise both rungs can be true at once.

#### Minimum On and Off Time Protection

```pascal
FUNCTION_BLOCK FB_AntiShortCycle
VAR_INPUT
    Request  : BOOL;                // requested state from the controller
    MinOnT   : TIME := T#30s;       // minimum on time
    MinOffT  : TIME := T#60s;       // minimum off time
END_VAR
VAR_OUTPUT
    Out      : BOOL;                // protected output
    OnLock   : BOOL;                // TRUE while stopping is blocked
    OffLock  : BOOL;                // TRUE while starting is blocked
END_VAR
VAR
    tOn      : TON;
    tOff     : TON;
    Initd    : BOOL := FALSE;
END_VAR

IF NOT Initd THEN
    Out   := FALSE;
    Initd := TRUE;
END_IF;

// Run-time and rest-time measurement
tOn(IN := Out,       PT := MinOnT);
tOff(IN := NOT Out,  PT := MinOffT);

OnLock  := Out     AND NOT tOn.Q;   // running and minimum on time not yet reached
OffLock := NOT Out AND NOT tOff.Q;  // stopped and minimum off time not yet reached

IF Request AND NOT Out AND NOT OffLock THEN
    Out := TRUE;                    // permitted start
ELSIF NOT Request AND Out AND NOT OnLock THEN
    Out := FALSE;                   // permitted stop
END_IF;
END_FUNCTION_BLOCK
```

On start-up, `tOff` begins timing from the first scan, so the initial minimum-off period is effectively enforced after each controller restart. For equipment that requires an off delay after a *power loss*, the elapsed off time must be retained or an explicit start delay added. Equipment-protection requirements and the timing behavior of the `TON` instruction may vary by PLC platform.

#### Complete Heating Loop Example

```pascal
PROGRAM PRG_HeaterOnOff
VAR
    AI_Temp_Raw  : INT;                // analog input counts (module dependent)
    DO_Heater    : BOOL;               // digital output to the contactor or SSR
    Temp_C       : REAL;               // scaled temperature
    Temp_Filt    : REAL;               // filtered temperature
    Sp_C         : REAL := 60.0;
    Alpha        : REAL;
    Ts_s         : REAL := 0.1;        // cyclic task interval (s)
    Tf_s         : REAL := 2.0;        // filter time constant (s)
    SensorFault  : BOOL;
    Ctrl         : FB_OnOffHyst;
    Prot         : FB_AntiShortCycle;
    FirstScan    : BOOL := TRUE;
END_VAR

// 1. Scale 4-20 mA (0..27648 counts) to 0..150 degC and detect faults
SensorFault := (AI_Temp_Raw < -691) OR (AI_Temp_Raw > 29376);
IF NOT SensorFault THEN
    Temp_C := (INT_TO_REAL(AI_Temp_Raw) / 27648.0) * 150.0;
END_IF;

// 2. First-order filter on the PV
Alpha := Ts_s / (Tf_s + Ts_s);
IF FirstScan THEN
    Temp_Filt := Temp_C;
ELSIF NOT SensorFault THEN
    Temp_Filt := Temp_Filt + Alpha * (Temp_C - Temp_Filt);
END_IF;

// 3. On/off controller with hysteresis (heater OFF is the safe state)
Ctrl(PV := Temp_Filt, SP := Sp_C, Hyst := 2.0, ReverseAct := TRUE,
     Enable := TRUE, PV_Fault := SensorFault, SafeState := FALSE);

// 4. Equipment protection (minimum on and off times)
Prot(Request := Ctrl.Out, MinOnT := T#10s, MinOffT := T#10s);

// 5. Drive the output (fail-safe: forced OFF on sensor fault)
DO_Heater := Prot.Out AND NOT SensorFault;

FirstScan := FALSE;
END_PROGRAM
```

The analog scaling constants (27648 counts for full scale and the fault thresholds near 3.6 mA and 21 mA) are typical for some module families and vary by vendor and module configuration. When a sensor fault forces the output OFF, the block `Prot` is bypassed by the final `AND NOT SensorFault` so that the safe state is immediate and is not blocked by a minimum on-time timer. Consider whether the actuator tolerates this immediate stop.

**Output**

For `Sp_C = 60.0` and `Hyst = 2.0`, the controller logic behaves as follows:

| `Temp_Filt` (°C) | Previous `Ctrl.Out` | `Ctrl.Out` | Reason |
| --- | --- | --- | --- |
| 55.0 | FALSE | TRUE | Below the lower threshold (59.0) |
| 59.5 | TRUE | TRUE | Inside band, holds ON |
| 60.5 | TRUE | TRUE | Inside band, holds ON |
| 61.2 | TRUE | FALSE | At or above the upper threshold (61.0) |
| 60.5 | FALSE | FALSE | Inside band, holds OFF |
| 59.5 | FALSE | FALSE | Inside band, holds OFF |
| 58.8 | FALSE | TRUE | At or below the lower threshold (59.0) |
| Any (sensor fault) | Any | FALSE | Safe state applied |

The same PV values (60.5 and 59.5) produce different outputs depending on the prior state. This is the hysteresis memory.

### Other Implementation Considerations

#### Dual-Setpoint Level Control (Sump Pump)

A pump fills or drains a tank between two level switches or two setpoints: "pump on" at a high level and "pump off" at a low level. This is a direct-acting hysteresis loop with a wide band, and the width follows from the allowed number of starts per hour:

$$N_{starts/h}=\frac{3600}{T_{cycle}},\qquad T_{cycle}=\frac{V_{band}}{q_{in}}+\frac{V_{band}}{q_{pump}-q_{in}}=\frac{V_{band}\,q_{pump}}{q_{in}(q_{pump}-q_{in})}$$

where $V_{band}$ is the volume between the on and off levels, $q_{in}$ is the inflow rate (constant, assumed), and $q_{pump}$ is the pump capacity ($q_{pump}>q_{in}$). The worst case (most starts per hour) occurs at $q_{in}=q_{pump}/2$, where $T_{cycle}=4V_{band}/q_{pump}$.

**Example**

A sump of area $A=2\ \text{m}^2$ has a pump with $q_{pump}=0.020\ \text{m}^3/\text{s}$. The pump may start at most 10 times per hour, so $T_{cycle,min}=360$ s.

- Worst case: $T_{cycle}=4V_{band}/q_{pump}\ge360$ s, so $V_{band}\ge360\times0.020/4=1.8\ \text{m}^3$.
- Band height: $\Delta h=V_{band}/A=0.9$ m.

A band of at least 0.9 m between the pump-on and pump-off levels keeps the starts within the limit at every inflow rate.

#### Handling Noisy Signals

- Apply a first-order filter to the PV (time constant much smaller than the process time constant) and set the hysteresis larger than the residual noise.
- Add a **confirmation delay** (an on-delay or off-delay timer) on the threshold comparison so a brief excursion across the threshold does not trigger a change. This adds extra dead time.
- Use a debounce on discrete level switches, because waves and splashing can toggle them rapidly.

#### Setpoint Changes and Start-Up

- On start-up the PV may sit far below the lower threshold, so the output switches ON immediately and remains ON until the upper threshold is crossed. This is expected behavior.
- If the SP changes while the PV is inside the new band, the held output state persists. The output will not switch until a threshold is crossed.
- Use a manual or tracking mode only if the output state at transfer matters, because the controller has only two states.

#### Selecting Actuator and Contact Type

| Actuator | Switching Suitability |
| --- | --- |
| Electromechanical relay or contactor | Limited life in switching operations, so use wider bands and long minimum times |
| Solid-state relay (SSR) | High switching tolerance, suited to short cycles and time proportioning |
| Solenoid valve | Moderate, check the coil and valve cycle rating |
| Compressor or large motor | Severe restrictions on starts per hour |
| Gas burner or boiler | Safety sequencing governs restarts, and the burner management system controls the start permissives |

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Very simple to implement and commission | PV continuously cycles around the SP |
| No tuning beyond the SP and hysteresis | Precision limited by dead time and the band |
| Works with inexpensive discrete actuators | Frequent switching wears actuators |
| Robust against model uncertainty | Poor performance on fast, low-capacity, or dead-time-dominant processes |
| Naturally energy-efficient in slow, high-inertia systems | Cannot hold a variable load precisely |
| Predictable behavior | Disturbances change the cycle time and duty cycle |

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Output chatters rapidly near the SP | Hysteresis smaller than noise, or no filtering | Increase $H$, filter the PV, add a confirmation delay |
| Output never turns on | Wrong action direction, or `Lower > Upper` from a negative or mis-scaled band | Verify direction and that $H>0$ |
| Both set and reset rungs active simultaneously | Zero or negative band | Enforce a minimum $H$ and use a reset-dominant latch |
| PV swing much larger than the band | Dead time or stored energy after switching | Estimate $\dot{PV}\theta$, narrow the effective band, or move to PID with time proportioning |
| Equipment trips on starts per hour | Cycle time too short | Widen $H$, add minimum on and off timers |
| Output state lost after power cycle | Output not retained, or wrong start-up state | Define a start-up state and a retained or explicit initialization |
| Mean PV differs from the SP | Asymmetric heat loss or load, so the duty cycle is unbalanced | Adjust the SP or band position, or move to continuous control |
| Cycle time changes with load | Duty cycle follows the load | Expected, and verify against the minimum timers at the extremes of the load |

### When to Move Beyond On/Off Control

Replace on/off control with a proportional or PID strategy (with time-proportioning output for discrete actuators) when:

- The allowed PV swing is smaller than the swing produced by the band plus dead time overshoot.
- Actuator wear from the switching rate is unacceptable.
- The load varies widely so the duty cycle and cycle time are hard to bound.
- A smooth control action is needed to protect product quality or equipment.

**Key Points**

- Always give the controller hysteresis, and size it from the noise level, the allowed PV swing, and the minimum cycle time.
- Include the **dead time overshoot** in the expected PV swing, because it often exceeds the band itself.
- The output state must be retained between scans. Use a latch or a retentive output variable.
- Add minimum on and off timers using the equipment manufacturer's limits, and define a safe state for sensor faults.
- Keep protective trips independent of the control loop.
- Check the action direction (reverse or direct) against the process before commissioning.

**Conclusion**

On/off control with hysteresis converts a continuous measurement into a two-state command using two switching thresholds, giving a simple and robust strategy for slow processes with discrete actuators. The hysteresis band sets the balance between regulation accuracy and switching frequency. Dead time and stored energy widen the actual PV swing beyond the band, and protective timers and independent trips complete a safe implementation. When precision, smoothness, or actuator life cannot be met, the same loop can be upgraded to PID control with a time-proportioned output.

**Related Topics**

- Time-proportioning (PWM) outputs for heaters
- Proportional, integral, and derivative control actions
- Three-position (heat/off/cool) and staged control
- Lead-lag rotation for multi-pump and multi-compressor systems
- Anti-short-cycle timers and motor starts-per-hour limits
- Relay auto-tuning (Åström–Hägglund relay feedback test)
- Process dynamics: gain, time constant, and dead time
- Analog scaling, filtering, and signal validity checks
- Level control with switches and the dual-setpoint method
- Thermostat and HVAC control strategies
- Burner management systems and independent safety instrumented functions
- Limit-cycle analysis using describing functions