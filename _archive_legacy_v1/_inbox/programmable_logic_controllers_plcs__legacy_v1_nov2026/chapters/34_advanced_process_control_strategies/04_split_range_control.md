## Split Range Control

### Overview

Split range control is a strategy in which a single controller output is divided across two or more final control elements, each of which operates over a different portion of the controller's output range. As the controller output moves from 0 % to 100 %, the first element moves through its stroke while the second stays idle, then the second element takes over (or the elements overlap, depending on the design).

Basic terms used throughout:

- **Controller output ($u$)**: the PID output signal, normally expressed as 0 to 100 %.
- **Final control element (FCE)**: a valve, damper, variable-speed drive, or heater that acts on the process.
- **Split point**: the controller output value at which control passes from one element to the next.
- **Valve-position command ($v_i$)**: the 0 to 100 % command sent to the $i$-th element after the split-range calculation.
- **Deadband**: a region around the split point where neither element is active, or where both are held closed.
- **Overlap**: a region around the split point where both elements are partly open at the same time.
- **Bumpless transfer**: changing modes without a sudden step in controller output.
- **Integral windup**: accumulation of the integral term while the output is saturated.

**Key Points**

- Split range control expands the controllable range of the manipulated variable beyond what one valve or device can provide, or allows a single loop to drive two different types of action (for example heating and cooling).
- It uses one measurement, one setpoint, and one PID controller. The splitting is a static (and sometimes dynamic) mapping from $u$ to the individual FCE commands.
- The mapping must account for different valve sizes, characteristics, gains, and rangeability. The result is often a nonlinear loop.
- In a PLC, the main design issues are the split mapping, scaling, hysteresis handling, tuning across both regions, anti-windup, tracking in manual, and fail-safe positions of the elements.

### When Split Range Control Is Used

| Application | Element 1 | Element 2 | Purpose |
| --- | --- | --- | --- |
| Reactor or jacket temperature | Heating medium valve (steam or hot water) | Cooling medium valve (chilled water) | One loop both heats and cools |
| Pressure control of a vessel | Inlet (make-up) valve | Vent or relief valve | Raise or lower pressure with one controller |
| Inert gas blanketing | Nitrogen supply valve | Vent valve | Maintain blanket pressure within narrow limits |
| Large rangeability flow | Small control valve | Large control valve | Fine control at low flow, high capacity at high flow |
| pH neutralization | Acid reagent valve | Base reagent valve | Control pH in both directions |
| HVAC | Heating coil valve | Cooling coil valve or damper | Maintain room or supply-air temperature |
| Fermentation and brewing | Heating | Cooling | Hold a temperature profile |
| Variable-speed plus valve | Pump speed | Throttling valve | Use speed at high flow and valve at low flow |

Split range control is a good fit when:

1. A single process variable must be controlled with actions in two opposite directions (heating/cooling, add/vent, acid/base).
2. A required flow range exceeds the rangeability of a single valve, and a small and large valve are used together.
3. One device is preferred under normal conditions and a second is used only to extend capacity.
4. The two elements act on the same process variable and do not need independent setpoints.

### Split Range Configurations

#### Configuration 1: Opposite-Action Split (Heating and Cooling)

The two elements perform opposite actions on the process. A common choice puts the split at 50 %.

- $0 \le u < 50\ \%$: the cooling valve is active. It is fully open at $u = 0\ \%$ and fully closed at $u = 50\ \%$.
- $50\ \% < u \le 100\ \%$: the heating valve is active. It is closed at $u = 50\ \%$ and fully open at $u = 100\ \%$.

$$v_{cool} = \begin{cases} 100 \cdot \dfrac{50 - u}{50}, & u < 50 \\ 0, & u \ge 50 \end{cases}
\qquad
v_{heat} = \begin{cases} 0, & u \le 50 \\ 100 \cdot \dfrac{u - 50}{50}, & u > 50 \end{cases}$$

```mermaid
flowchart LR
    SP["Setpoint"] --> SUM(("+/-"))
    PV["Process Variable"] -.-> SUM
    SUM --> PID["PID Controller (0 to 100 %)"]
    PID -->|"u"| SPLIT["Split Range Block"]
    SPLIT -->|"v_cool"| CV["Cooling Valve"]
    SPLIT -->|"v_heat"| HV["Heating Valve"]
    CV --> PROC["Process"]
    HV --> PROC
    PROC --> PV
```

#### Configuration 2: Same-Action Sequence (Range Extension)

Both elements act in the same direction. The small element handles the low range, and the large element opens only after the small element is fully open.

- $0 \le u < u_s$: the small valve strokes from closed to fully open. The large valve is closed.
- $u_s \le u \le 100\ \%$: the small valve stays fully open and the large valve strokes from closed to fully open.

$$v_{small} = \min\left(100,\; 100\cdot\frac{u}{u_s}\right), \qquad
v_{large} = \max\left(0,\; 100\cdot\frac{u - u_s}{100 - u_s}\right)$$

where $u_s$ is the split point. The split point is often chosen from the capacity ratio of the two valves, so that the combined flow is roughly proportional to $u$.

#### Configuration 3: Overlapped Split

Both elements are partly open near the split point, which avoids a dead zone and keeps the process under control during hand-over. For an opposite-action split with an overlap of $\pm\delta$ around $u_s$:

$$v_{cool} = 100\cdot\frac{(u_s + \delta) - u}{u_s + \delta}\ \text{(clamped to 0 to 100 \%)}, \qquad
v_{heat} = 100\cdot\frac{u - (u_s - \delta)}{100 - (u_s - \delta)}\ \text{(clamped to 0 to 100 \%)}$$

Overlap means that both heating and cooling operate at once in the overlap band. This wastes energy. Overlap is only used where the control quality benefit outweighs the cost.

#### Configuration 4: Deadband Split

A deadband around the split point keeps both elements closed for a small range of $u$. This saves energy and reduces cycling between heating and cooling, but the process drifts in the deadband because no correcting action is applied.

#### Comparison

| Attribute | No overlap, no deadband | Overlap | Deadband |
| --- | --- | --- | --- |
| Energy use at split point | Low | Higher (both active) | Lowest |
| Control quality at split point | Good, but gain change at the hand-over | Best, smooth hand-over | Poorest (no action in the band) |
| Risk of limit cycling | Moderate | Low | Moderate to high |
| Typical use | General | Tight temperature or pressure control | Energy-sensitive HVAC, utility systems |

### Mapping Between Controller Output and Valve Commands

```mermaid
flowchart TD
    A["Controller output u (0 to 100 %)"] --> B{"u compared with split point us"}
    B -->|"u below us"| C["Element 1 active: v1 = scaled u; Element 2 = 0"]
    B -->|"u above us"| D["Element 2 active: v2 = scaled u; Element 1 = 0 or fully open"]
    C --> E["Apply hysteresis, rate limit, and fail-safe checks"]
    D --> E
    E --> F["Write FCE commands"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Split Range Characteristic, Opposite Action (svg_diagram)</text>
<line x1="80" y1="320" x2="640" y2="320" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="60" stroke="currentColor" stroke-width="2" />
<text x="360" y="360" text-anchor="middle" fill="currentColor">Controller output u (%)</text>
<text x="30" y="190" text-anchor="middle" transform="rotate(-90 30 190)" fill="currentColor">Valve command (%)</text>
<text x="80" y="338" text-anchor="middle" fill="currentColor">0</text>
<text x="360" y="338" text-anchor="middle" fill="currentColor">50</text>
<text x="640" y="338" text-anchor="middle" fill="currentColor">100</text>
<text x="68" y="324" text-anchor="end" fill="currentColor">0</text>
<text x="68" y="64" text-anchor="end" fill="currentColor">100</text>
<line x1="80" y1="60" x2="360" y2="320" stroke="currentColor" stroke-width="3" />
<line x1="360" y1="320" x2="640" y2="320" stroke="currentColor" stroke-width="3" />
<line x1="80" y1="320" x2="360" y2="320" stroke="currentColor" stroke-width="3" stroke-dasharray="8 5" />
<line x1="360" y1="320" x2="640" y2="60" stroke="currentColor" stroke-width="3" stroke-dasharray="8 5" />
<line x1="360" y1="60" x2="360" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="3 4" />
<text x="150" y="120" fill="currentColor">Cooling valve</text>
<text x="150" y="137" fill="currentColor">(solid line)</text>
<text x="500" y="120" fill="currentColor">Heating valve</text>
<text x="500" y="137" fill="currentColor">(dashed line)</text>
<text x="368" y="80" fill="currentColor">Split point</text>
</svg>

#### Linear Mapping with Compensation for Valve Size

When the two valves have different capacities, a plain linear split gives a process gain that changes at the split point. A gain-matching factor can be applied. If element 1 has maximum effect $E_1$ and element 2 has maximum effect $E_2$ (for example maximum heat duty and maximum cooling duty), then the net effect on the process is approximately:

$$Q_{net} = E_{heat}\cdot\frac{v_{heat}}{100} - E_{cool}\cdot\frac{v_{cool}}{100}$$

For a heating/cooling system, a split point of 50 % gives a symmetric controller output range only if $E_{heat} = E_{cool}$. If heating capacity and cooling capacity differ, the split point can be moved so that the controller output is roughly proportional to the net duty:

$$u_s = 100\cdot\frac{E_{cool}}{E_{cool} + E_{heat}}$$

For example, a cooling capacity of 30 kW and a heating capacity of 70 kW gives $u_s = 100\cdot 30/100 = 30\ \%$. With this choice, the full controller range corresponds to the full net duty range from $-30$ kW to $+70$ kW. [Inference: this holds only when each valve's installed characteristic is approximately linear. Real valves require characterization.]

### Process Gain Across the Split

The effective loop gain differs in each region because the two elements have different gains $k_1$ and $k_2$ from the manipulated variable to the process variable.

$$\text{Region 1: } \frac{\Delta y}{\Delta u} = k_1\cdot\frac{100}{u_s}\cdot\frac{1}{100}\cdot E_1, \qquad
\text{Region 2: } \frac{\Delta y}{\Delta u} = k_2\cdot\frac{100}{100 - u_s}\cdot\frac{1}{100}\cdot E_2$$

A PID tuned for one region may be too aggressive or too sluggish in the other. Options:

1. **Tune for the high-gain region.** The loop is then conservative in the low-gain region. This is the simplest approach.
2. **Characterize the output.** Apply a nonlinear function that equalizes the gain (for example, scaling each region's slope to the same $\Delta y/\Delta u$).
3. **Gain scheduling.** Use different PID parameters depending on whether $u$ is below or above the split point.
4. **Separate controllers.** Use two PID controllers with a selector, so that each region has its own tuning. This is a variant of split range control and is sometimes preferred where regions are very different.

The dynamics can also differ. A steam heating path often responds faster than a chilled-water cooling path (or the reverse in jacketed vessels), so the dead time and time constant change across the split point.

### Valve Characteristics, Hysteresis, and Sticking

Practical split-range loops are sensitive to valve behavior near the split point, because the elements pass through the closed position there.

- **Stiction and backlash.** Valves that sit near the closed position and rarely move accumulate friction. Small commands may not move the valve, which can lead to limit cycling.
- **Minimum controllable opening.** Control valves are usually not controllable at the very bottom of their stroke (for example below about 2 to 5 % of travel). [Inference: the exact value depends on the valve, actuator, and positioner.]
- **Leakage.** A closed valve may still pass some flow. In heating/cooling applications, this causes unnecessary energy use and adds a bias.
- **Positioner calibration.** The valve positioner must be calibrated so that 0 % and 100 % commands correspond to fully closed and fully open.
- **Installed characteristic.** An equal-percentage valve in a real system has a different effective gain at different openings. Characterize the combined output.

A small **sticky-valve compensation** can be added: a minimum-command threshold below which the command is forced to exactly 0 %, and a small starting step when crossing out of the closed region (sometimes called a kick-off). This makes the loop move reliably through the split point, but adds a small nonlinearity, so it must be tested.

### Mathematical Basis for Design

#### General N-Element Split

For $N$ elements with split points $0 = s_0 < s_1 < \dots < s_N = 100$, element $i$ strokes over $[s_{i-1}, s_i]$:

$$v_i = 100\cdot\min\left(1,\; \max\left(0,\; \frac{u - s_{i-1}}{s_i - s_{i-1}}\right)\right)$$

This is valid for same-action sequencing. Elements before the active one are fully open (value 100), and those after are closed (value 0).

#### Choosing Split Points for Capacity Matching

For same-action sequencing of valves with maximum flow capacities $C_1, C_2, \dots, C_N$, a split proportional to capacity gives approximately constant incremental flow per unit of $u$:

$$s_i = 100\cdot\frac{\sum_{j=1}^{i} C_j}{\sum_{j=1}^{N} C_j}$$

For example, a small valve with $C_1 = 20$ and a large valve with $C_2 = 80$ gives $s_1 = 20\ \%$ and $s_2 = 100\ \%$. [Inference: with equal-percentage characteristics, a capacity-proportional split will not give perfect linearity and may still need characterization.]

### Fail-Safe Positions and Valve Action

The action of each valve (air-to-open or air-to-close, called fail-closed or fail-open) must be chosen together with the split design.

| Application | Heating valve failure | Cooling valve failure | Reason |
| --- | --- | --- | --- |
| Exothermic reactor | Fail closed | Fail open | Failure should add cooling, not heat |
| Vessel with overpressure risk | Supply valve fails closed | Vent valve fails open | Failure should reduce pressure |
| Heat-sensitive product | Fail closed | Fail open | Prevent overheating |
| Freeze-sensitive system | Fail open or per analysis | Fail closed | Prevent freezing |

The split-range block must account for valve action in the mapping. A reverse-acting valve is commanded by a signal that is $100 - v$ in some systems, and the PLC program or positioner configuration must keep the logical meaning consistent. Document the relationship between the PLC output, the positioner action, and the valve failure position in the control narrative.

### Anti-Windup and Tracking

The split range block is a nonlinear mapping after the PID, so the controller output $u$ is the signal that saturates, not the individual valve commands.

- **Saturation:** When $u$ reaches 0 % or 100 %, both elements are at their limits. The PID integral must stop accumulating.
- **Back-calculation:** Use the PID's native anti-windup. The PID output limits are 0 and 100 %, which are the ends of the split range.
- **Hold during valve rate limiting:** If a rate limiter is applied after the split block, the integral can wind up against it. A simple solution is to apply the rate limit on $u$ before the split, so that the PID sees the limited value in its tracking path.
- **Tracking in manual:** In manual, the operator may command each valve individually or command $u$ directly. In both cases the PID must track the equivalent $u$ so that switching to auto causes no step.

If the operator sets valve positions individually in manual, compute the equivalent controller output by inverting the split mapping:

$$u_{track} = \begin{cases} u_s\cdot\left(1 - \dfrac{v_{cool}}{100}\right), & v_{heat} = 0 \\[2mm] u_s + (100 - u_s)\cdot\dfrac{v_{heat}}{100}, & v_{cool} = 0 \end{cases}$$

for the opposite-action split (cooling valve active below $u_s$, heating valve above it). If both valves are nonzero in manual, there is no unique equivalent $u$, and the program should refuse the transfer to auto or force a defined state.

### Tuning Procedure

1. **Identify each region separately.** Put the loop in manual. Step $u$ within region 1 (for example from 20 % to 30 % when the split is at 50 %) and record the PV. Fit an FOPDT model with gain $k_1$, time constant $\tau_1$, and dead time $\theta_1$. Repeat in region 2 to obtain $k_2$, $\tau_2$, $\theta_2$.
2. **Compare the two models.** If they differ by less than a factor of about two, a single PID tuning may be acceptable.
3. **Choose the tuning approach.** Use a single conservative tuning, gain scheduling, or an output characterization to equalize the gains.
4. **Apply a tuning rule.** The SIMC rules for a PI controller on an FOPDT process give:

$$K_c = \frac{1}{k}\,\frac{\tau}{\tau_c + \theta}, \qquad T_i = \min\left(\tau,\; 4(\tau_c + \theta)\right)$$

where $\tau_c$ is the desired closed-loop time constant. Use the model with the highest $k$ and the longest $\theta$ for a single conservative tuning.

5. **Test across the split point.** Make setpoint changes and disturbances that cause the controller output to cross the split point in both directions. Check for limit cycling, hunting, and excessive energy use near the split.
6. **Adjust deadband, overlap, and the kick-off step** based on the observed behavior.

**Example**

A jacketed reactor uses a steam valve (heating) and a chilled-water valve (cooling) under a single temperature controller. The split point is 50 %. The assumed step test data (illustrative values) are:

| Region | Gain $k$ | Time constant $\tau$ | Dead time $\theta$ |
| --- | --- | --- | --- |
| Cooling (u in 0 to 50 %) | $-0.50\ ^\circ$C per % | 120 s | 15 s |
| Heating (u in 50 to 100 %) | $-0.50 \to +0.80\ ^\circ$C per %: use $k = 0.80\ ^\circ$C per % | 80 s | 8 s |

Because the controller output increases with heating, the controller is reverse-acting in the sense that a falling temperature raises $u$. The cooling region gain magnitude is 0.50 °C per %, with the sign handled by the mapping. The heating region has the higher gain magnitude (0.80) and the shorter dead time.

A single conservative tuning uses the heating-region gain (0.80) with the longer cooling-region dead time (15 s) and time constant (120 s). The SIMC rule with $\tau_c = 30$ s gives:

$$K_c = \frac{1}{0.80}\cdot\frac{120}{30 + 15} = 3.33, \qquad T_i = \min\left(120,\; 4(30+15)\right) = 120\ \text{s}$$

**Output**

The single tuning with $K_c = 3.33$ and $T_i = 120$ s is reasonably aggressive in the cooling region relative to its own gain of 0.50 (the loop gain is $K_c k = 1.67$ there, compared with $2.67$ in the heating region). It is therefore stable in both regions, but the cooling response is slower than the heating response. If the difference matters, a gain-scheduled $K_c$ for the cooling region (about $K_c = 5.3$ using the same rule on its own model with $\theta = 15$ s) would equalize the response speeds. [Inference: a larger cooling gain also increases sensitivity to noise and valve stiction, and should be verified on the plant.]

### PLC Implementation

#### Execution Order and Timing

- Execute in this order within each scan: read and condition the PV, execute the PID, compute the split mapping, apply hysteresis and rate limits, then write the valve outputs.
- Run the loop in a cyclic task with a fixed period. For temperature and pressure loops, a period of 100 ms to 1 s is typical, depending on the dynamics. Make sure the PID block's configured sample time equals the real call period.
- Never let two different program sections write to the same valve output. The split block should be the only writer in automatic mode.

#### Structured Text: Split Range Block

The following IEC 61131-3 function block implements an opposite-action or same-action split with an adjustable split point, overlap, deadband, minimum-command cutoff, output rate limiting, and an inverse calculation for tracking. Adjust data types and instruction names (such as `LIMIT`) to your platform.

```iecst
FUNCTION_BLOCK FB_SplitRange
VAR_INPUT
    U              : REAL;              // Controller output, 0..100 %
    SplitPoint     : REAL := 50.0;      // Split point us, %
    Overlap        : REAL := 0.0;       // Overlap half-width delta, % (>= 0)
    Deadband       : REAL := 0.0;       // Deadband half-width, % (>= 0); ignored if Overlap > 0
    OppositeAction : BOOL := TRUE;      // TRUE: heat/cool style, FALSE: small/large sequence
    MinCommand     : REAL := 2.0;       // Commands below this are forced to 0 %
    KickOff        : REAL := 0.0;       // Initial step when leaving the closed state, %
    RateLimit      : REAL := 100.0;     // Maximum command change per second, %/s
    ManualMode     : BOOL := FALSE;
    V1_Manual      : REAL := 0.0;       // Element 1 manual command, %
    V2_Manual      : REAL := 0.0;       // Element 2 manual command, %
    Ts             : REAL := 0.1;       // Execution period, s
END_VAR
VAR_OUTPUT
    V1             : REAL;              // Element 1 command (cooling or small valve), %
    V2             : REAL;              // Element 2 command (heating or large valve), %
    U_Track        : REAL;              // Equivalent controller output for PID tracking, %
    BothActive     : BOOL;              // Both elements above zero (overlap or manual)
    TrackValid     : BOOL;              // U_Track is a unique value
END_VAR
VAR
    V1_Target, V2_Target : REAL;
    V1_Prev, V2_Prev     : REAL;
    Us, Dlt, Db          : REAL;
    MaxStep              : REAL;
    Init                 : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

Us  := LIMIT(1.0, SplitPoint, 99.0);
Dlt := MAX(Overlap, 0.0);
Db  := MAX(Deadband, 0.0);
MaxStep := RateLimit * Ts;

IF ManualMode THEN
    V1_Target := LIMIT(0.0, V1_Manual, 100.0);
    V2_Target := LIMIT(0.0, V2_Manual, 100.0);
ELSIF OppositeAction THEN
    IF Dlt > 0.0 THEN
        // Overlapped split: both elements may be partly open around Us
        V1_Target := LIMIT(0.0, 100.0 * ((Us + Dlt) - U) / (Us + Dlt), 100.0);
        V2_Target := LIMIT(0.0, 100.0 * (U - (Us - Dlt)) / (100.0 - (Us - Dlt)), 100.0);
    ELSE
        // Simple split with optional deadband
        IF U < (Us - Db) THEN
            V1_Target := LIMIT(0.0, 100.0 * ((Us - Db) - U) / (Us - Db), 100.0);
        ELSE
            V1_Target := 0.0;
        END_IF;
        IF U > (Us + Db) THEN
            V2_Target := LIMIT(0.0, 100.0 * (U - (Us + Db)) / (100.0 - (Us + Db)), 100.0);
        ELSE
            V2_Target := 0.0;
        END_IF;
    END_IF;
ELSE
    // Same-action sequence: element 1 first, element 2 after Us
    V1_Target := LIMIT(0.0, 100.0 * U / Us, 100.0);
    V2_Target := LIMIT(0.0, 100.0 * (U - Us) / (100.0 - Us), 100.0);
END_IF;

// Minimum-command cutoff and kick-off (automatic mode only)
IF NOT ManualMode THEN
    IF V1_Target < MinCommand THEN
        V1_Target := 0.0;
    ELSIF V1_Prev <= 0.0 AND KickOff > 0.0 THEN
        V1_Target := MAX(V1_Target, KickOff);
    END_IF;
    IF V2_Target < MinCommand THEN
        V2_Target := 0.0;
    ELSIF V2_Prev <= 0.0 AND KickOff > 0.0 THEN
        V2_Target := MAX(V2_Target, KickOff);
    END_IF;
END_IF;

// Output rate limiting; initialize without a step on the first call
IF Init THEN
    V1_Prev := V1_Target;
    V2_Prev := V2_Target;
    Init    := FALSE;
END_IF;

IF V1_Target > V1_Prev THEN
    V1 := MIN(V1_Prev + MaxStep, V1_Target);
ELSE
    V1 := MAX(V1_Prev - MaxStep, V1_Target);
END_IF;
IF V2_Target > V2_Prev THEN
    V2 := MIN(V2_Prev + MaxStep, V2_Target);
ELSE
    V2 := MAX(V2_Prev - MaxStep, V2_Target);
END_IF;
V1_Prev := V1;
V2_Prev := V2;

BothActive := (V1 > 0.0) AND (V2 > 0.0);

// Inverse mapping for PID tracking (no overlap or deadband assumed)
TrackValid := TRUE;
IF OppositeAction THEN
    IF V1 > 0.0 AND V2 > 0.0 THEN
        TrackValid := FALSE;
        U_Track    := Us;
    ELSIF V1 > 0.0 THEN
        U_Track := Us * (1.0 - V1 / 100.0);
    ELSE
        U_Track := Us + (100.0 - Us) * V2 / 100.0;
    END_IF;
ELSE
    IF V2 > 0.0 THEN
        U_Track := Us + (100.0 - Us) * V2 / 100.0;
    ELSE
        U_Track := Us * V1 / 100.0;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Notes on the block:

- The `U_Track` inverse is exact for the simple split without overlap or deadband. With overlap or deadband, it is an approximation, and the tracking error is small if the band is small [Inference: acceptable accuracy depends on the band width and on how the process reacts to a small step on transfer].
- In manual mode the block applies the operator's valve commands directly. `TrackValid` is FALSE when both are open at the same time, since no single $u$ reproduces that state. The calling program should hold the transfer to auto or force a defined state.
- The rate limiter and the kick-off both introduce nonlinearities. Use them only when valve behavior requires it.
- The rate limiter makes the actual valve command lag $U$. If it is slower than the loop dynamics, it can cause oscillation, so choose the rate high enough to be outside the loop bandwidth.

#### Structured Text: Program Using the Split Range Block

```iecst
PROGRAM PRG_SplitRangeTemp               // Called from a 100 ms cyclic task
VAR
    TT_PV          : REAL;               // Reactor temperature [degC]
    TT_OK          : BOOL := TRUE;       // Transmitter status
    Temp_SP        : REAL := 70.0;
    CmdAuto        : BOOL;               // TRUE: Auto, FALSE: Manual
    CoolValve_Man  : REAL := 0.0;        // Manual cooling valve command [%]
    HeatValve_Man  : REAL := 0.0;        // Manual heating valve command [%]
    CoolValve_Cmd  : REAL;               // Cooling valve command [%]
    HeatValve_Cmd  : REAL;               // Heating valve command [%]

    PID_Temp       : FB_PID;
    Split          : FB_SplitRange;
    AutoOK         : BOOL;
END_VAR

AutoOK := CmdAuto AND TT_OK;

// Split block placed first in the manual path so that U_Track from the previous scan is available
Split(
    U              := PID_Temp.Out,
    SplitPoint     := 50.0,
    Overlap        := 0.0,
    Deadband       := 2.0,
    OppositeAction := TRUE,
    MinCommand     := 2.0,
    KickOff        := 4.0,
    RateLimit      := 20.0,
    ManualMode     := NOT AutoOK,
    V1_Manual      := CoolValve_Man,
    V2_Manual      := HeatValve_Man,
    Ts             := 0.1);

PID_Temp(
    PV             := TT_PV,
    SP             := Temp_SP,
    Kp             := 3.3,
    Ti             := 120.0,
    Td             := 0.0,
    Ts             := 0.1,
    OutMin         := 0.0,
    OutMax         := 100.0,
    ReverseActing  := TRUE,              // low temperature -> higher u -> more heating
    TrackEnable    := NOT AutoOK,
    TrackValue     := Split.U_Track,
    HoldIntegrator := FALSE);

CoolValve_Cmd := Split.V1;
HeatValve_Cmd := Split.V2;
END_PROGRAM
```

Design notes on this program:

- `FB_PID` is any PID block that provides output limits, a tracking input for bumpless transfer, and anti-windup. Built-in blocks from Siemens, Rockwell, and CODESYS provide equivalents.
- The split block takes `PID_Temp.Out` from the previous scan when called before the PID, which adds one scan of delay. Calling the PID first and the split block second removes the delay in automatic mode but needs the tracking value from the previous scan. At a 100 ms period and loop time constants of tens of seconds, the one-scan delay is negligible.
- On a failed temperature transmitter, the program forces Manual, which holds the operator's valve commands. The right fail-safe state for the valves must follow the process hazard analysis.
- The valve action (fail-open or fail-closed) must be consistent with the PLC output scaling.

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Rockwell Automation (Studio 5000 Logix):** The enhanced `PIDE` instruction produces a control variable that can be mapped with `SCL` or `CPT` instructions. A dedicated split-range arrangement is commonly built from two scaling operations on the control output, or from the `SCL` instruction with different input and output ranges for each valve. Confirm the available instructions in your firmware documentation.
- **Siemens (S7-1200/1500, TIA Portal):** `PID_Compact` has an output in percent. Use `NORM_X` and `SCALE_X` (or the `LIMIT` function) in the same cyclic interrupt OB to produce the two valve signals. `PID_Temp` has a dedicated heating/cooling variant in some libraries and in the `PID_3Step` and `Temperature controller` families, so check whether a built-in heat/cool controller already covers the application.
- **CODESYS-based controllers:** Build the split with the custom block above or with `LIMIT`-based scaling in the same task as the PID.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Many offer a heat/cool PID instruction with separate heating and cooling outputs and a deadband parameter. For the others, implement the mapping with floating-point arithmetic after the PID output.

### Split Range Versus Alternatives

| Approach | Description | Advantage | Limitation |
| --- | --- | --- | --- |
| Split range | One PID, one output split across elements | Simple, one tuning, one loop | Single tuning for different gains and dynamics |
| Two controllers with selector | Separate PIDs for each element, with logic to pick one | Independent tuning per element | Needs switching logic and mode coordination |
| Heat/cool PID with two outputs | PID block that has heating and cooling gain parameters | Built-in handling of deadband and gain ratio | Platform specific |
| Cascade plus split | Master temperature controller sets the setpoint of slave loops (for example jacket temperature), with split range on the slave | Rejects utility disturbances | More instrumentation and tuning effort |
| Sequenced valves with feedforward | Valves sequenced by load and trimmed by feedback | Efficient for large rangeability | Needs a good load signal |

For a jacketed reactor, split range is often combined with cascade control. The master controller (reactor temperature) sets the setpoint of a jacket-temperature controller, and the jacket controller's output drives the split range block for steam and cooling-water valves. This isolates the loop from utility pressure and temperature variations.

### Alarms, Interlocks, and Failure Handling

- **Both-valves-open alarm:** In overlap or manual operation, alarm when heating and cooling are open together beyond a time limit, because this wastes energy and may indicate a fault.
- **Valve position feedback comparison:** Alarm when the measured valve position differs from the command by more than a threshold for a set time. This detects stuck valves.
- **Saturation alarm:** An output at 0 % or 100 % for an extended time means the process cannot be controlled with the available capacity.
- **Limit-cycle detection:** Count crossings of the split point in a time window. A high count indicates hunting between elements, and the deadband, overlap, or tuning needs review.
- **Signal quality:** Range and rate-of-change checks on the PV, with a defined fallback when the signal is bad.
- **Independent protection:** Overtemperature or overpressure protection must be implemented as separate safety functions, such as a safety instrumented function designed to IEC 61511, plus mechanical relief devices where required. Do not rely on the split range loop for hazard protection.
- **HMI faceplates:** Show the setpoint, PV, controller output, both valve commands, valve positions, the active region, and the mode.

### Commissioning and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| PV oscillates near the split point | Valve stiction at the closed position, gain change at the split, or insufficient overlap | Add kick-off or minimum command, add overlap, retune |
| Heating and cooling run together, wasting energy | Overlap too large or leaking valves | Reduce overlap; inspect valve seats and positioners |
| PV drifts while $u$ is in the deadband | Deadband too wide | Reduce the deadband or replace it with a small overlap |
| Good control in one region, poor in the other | Different process gains and dynamics | Gain scheduling, output characterization, or two controllers |
| Valve opens when it should close | Mismatch in valve action (fail-open vs fail-closed) between the PLC and the positioner | Verify actions, scaling, and positioner configuration |
| Jump in valve command when switching to Auto | PID not tracking the equivalent $u$ | Use the inverse mapping for tracking |
| Control is sluggish after a large setpoint change | Integrator windup or rate limiter too slow | Check the anti-windup; increase the rate limit |
| Second element never opens | Split point wrong or large valve command clipped by `MinCommand` | Check split point, scaling, and the minimum command |
| Flow or duty jumps at the hand-over | Valve sizes differ and no characterization | Move the split point using capacity ratios; characterize each valve |
| Loop performance changes with season or supply conditions | Utility temperature or pressure variation | Add cascade with an inner loop; consider gain scheduling |

### Common Pitfalls

1. Choosing a 50 % split point regardless of the capacities of the two elements.
2. Tuning the PID in only one region and ignoring the change in gain and dynamics at the split point.
3. Ignoring valve stiction and leakage at the closed position.
4. Using overlap or deadband without evaluating the energy and control-quality trade-off.
5. Mismatching valve action between the split block, the PLC output scaling, and the positioner.
6. Forgetting to track the equivalent controller output in manual mode, so that the valves jump on transfer to auto.
7. Applying a rate limiter after the PID without including it in the anti-windup logic.
8. Allowing two program sections to write to the same valve output.
9. Choosing fail-safe valve actions without reference to the process hazards.
10. Treating the split range loop as a safety function instead of providing independent protection.
11. Running the PID in a task whose period differs from the configured sample time.

**Conclusion**

Split range control uses a single feedback controller to command two or more final control elements through a mapping of the controller output into separate valve commands. It is used for heating and cooling, pressure addition and venting, acid and base dosing, and range extension with small and large valves. Reliable performance depends on a split point matched to element capacity, awareness of the gain and dynamic changes between regions, a careful treatment of overlap, deadband, and valve stiction near the hand-over, correct fail-safe valve actions, and tracking and anti-windup logic that match the nonlinear mapping. Behavior depends on the process, instrumentation, and controller platform, so verify the design in simulation or in a controlled commissioning environment before applying it to a live process.

**Related Topics**

- Cascade control and jacket temperature loops
- Ratio control and blending
- Feedforward control and combined feedforward-feedback strategies
- Override (selector) control and constraint handling
- Gain scheduling and output characterization
- Control valve selection, installed characteristics, and rangeability
- Valve stiction detection and positioner tuning
- Heat/cool PID algorithms and deadband handling
- pH control and neutralization strategies
- Anti-windup methods and bumpless transfer
- Process safety and safety instrumented functions (IEC 61511)