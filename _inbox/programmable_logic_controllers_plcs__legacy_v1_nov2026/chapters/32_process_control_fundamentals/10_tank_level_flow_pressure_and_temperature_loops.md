## Tank Level, Flow, Pressure, and Temperature Loops


### Overview

Tank level, flow, pressure, and temperature are the four most common controlled variables in industrial process control. Each has a characteristic dynamic personality, a typical set of sensors and final elements, and a set of recommended PLC control strategies. A **loop** here means a feedback control loop: a sensor measures the **process variable (PV)**, a controller compares it to the **setpoint (SP)**, and a final control element changes the **manipulated variable (MV)** to reduce the **error** $e = SP - PV$.

Understanding how these four loop types differ is the foundation for choosing instruments, selecting a controller structure (P, PI, or PID), picking a sample time, and setting initial tuning values.

**Key Points**

- **Flow** loops are fast, self-regulating, and noisy. PI control with no derivative is the usual choice.
- **Pressure** loops range from very fast (liquid) to moderately fast (gas, depending on vessel volume). PI is common.
- **Level** loops are *integrating* processes. The tank accumulates the difference between inflow and outflow, so the PV does not settle on its own. P or PI control is common, and *averaging* level control is often preferred to tight control.
- **Temperature** loops are slow, with significant lag and often dead time. PID with a filtered derivative is common.
- Sensor and final-element dynamics often dominate loop behavior, particularly in flow and pressure loops.
- Tuning values in this document are *starting points*. They depend on the process, instruments, and vendor PID implementation. [Inference] Actual values must be found by testing.

---

### Comparison of the Four Loop Types

| Characteristic | Flow | Pressure (liquid) | Pressure (gas) | Level | Temperature |
| --- | --- | --- | --- | --- | --- |
| Process type | Self-regulating | Self-regulating | Self-regulating (or near-integrating for small volumes) | Integrating | Self-regulating, often with large lag |
| Speed | Very fast (seconds) | Very fast | Fast to moderate | Slow to moderate | Slow (minutes) |
| Dead time | Small | Small | Small to moderate | Small | Moderate to large |
| Measurement noise | High | Moderate | Low to moderate | Moderate (surface turbulence) | Low |
| Typical controller | PI | PI | PI or PID | P, PI | PID |
| Typical sample time | 0.1–1 s | 0.1–1 s | 0.1–1 s | 1–5 s | 1–10 s |
| Derivative used? | Rarely | Rarely | Sometimes | Rarely | Often (with filter) |
| Typical final element | Control valve, VFD | Control valve, VFD | Control valve, damper | Valve, VFD pump | Steam valve, SCR, VFD, mixing valve |
| Main difficulty | Noise, fast valve dynamics | Valve oversizing, instability | Vessel volume effects | Integrating response, surge | Lag and dead time, nonlinearity |

*Typical values are rule-of-thumb starting points and vary widely by installation.*

---

### Process Dynamics Refresher

Two process models cover most of these loops.

**First-order-plus-dead-time (FOPDT)** describes self-regulating processes (flow, pressure, temperature):

$$G(s) = \frac{K_{proc}\,e^{-\theta s}}{\tau s + 1}$$

where $K_{proc}$ is the steady-state process gain, $\tau$ is the time constant, and $\theta$ is the dead time.

**Integrating process** describes level in a tank with a pump-controlled or constant-demand outflow:

$$G(s) = \frac{K_i\,e^{-\theta s}}{s}$$

where $K_i$ is the integrating gain (rate of PV change per unit of CV change).

The **controllability ratio** $\theta/\tau$ gives a rough indication of difficulty. A ratio well below 0.1 is easy to control, and a ratio near or above 1 is hard and may need a Smith predictor or feed-forward control. These thresholds are guidelines.

---

### Closed-Loop Structure

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" font-family="sans-serif" font-size="12">
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Generic PLC Feedback Loop for Tank Processes (svg_diagram)</text>
<rect x="20" y="60" width="90" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="85" text-anchor="middle" fill="currentColor">SP</text>
<text x="65" y="101" text-anchor="middle" font-size="11" fill="currentColor">(HMI / recipe)</text>
<line x1="110" y1="88" x2="152" y2="88" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<circle cx="170" cy="88" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="170" y="93" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<text x="142" y="82" text-anchor="middle" font-size="11" fill="currentColor">+</text>
<text x="184" y="124" text-anchor="middle" font-size="11" fill="currentColor">−</text>
<line x1="186" y1="88" x2="238" y2="88" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<rect x="240" y="60" width="140" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="310" y="85" text-anchor="middle" fill="currentColor">PLC PID block</text>
<text x="310" y="101" text-anchor="middle" font-size="11" fill="currentColor">P / PI / PID</text>
<line x1="380" y1="88" x2="438" y2="88" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="409" y="80" text-anchor="middle" font-size="10" fill="currentColor">CV %</text>
<rect x="440" y="60" width="150" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="515" y="85" text-anchor="middle" fill="currentColor">Final element</text>
<text x="515" y="101" text-anchor="middle" font-size="11" fill="currentColor">valve / VFD / SCR</text>
<line x1="590" y1="88" x2="648" y2="88" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="619" y="80" text-anchor="middle" font-size="10" fill="currentColor">MV</text>
<rect x="650" y="60" width="220" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="760" y="85" text-anchor="middle" fill="currentColor">Tank / line / vessel</text>
<text x="760" y="101" text-anchor="middle" font-size="11" fill="currentColor">level, flow, pressure, temperature</text>
<text x="760" y="42" text-anchor="middle" font-size="11" fill="currentColor">Disturbances</text>
<line x1="760" y1="46" x2="760" y2="58" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<polyline points="760,116 760,230 592,230" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<rect x="440" y="204" width="150" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="515" y="229" text-anchor="middle" fill="currentColor">Sensor +</text>
<text x="515" y="245" text-anchor="middle" fill="currentColor">transmitter</text>
<line x1="440" y1="232" x2="382" y2="232" stroke="currentColor" stroke-width="1.5" />
<text x="411" y="224" text-anchor="middle" font-size="10" fill="currentColor">4-20 mA</text>
<rect x="240" y="204" width="140" height="56" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="310" y="229" text-anchor="middle" fill="currentColor">AI module</text>
<text x="310" y="245" text-anchor="middle" font-size="11" fill="currentColor">scale to PV</text>
<polyline points="240,232 170,232 170,106" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="205" y="224" text-anchor="middle" font-size="11" fill="currentColor">PV</text>
</svg>

---

### Loop Controller Action and Valve Action

Before enabling automatic control, the sign of the controller must match the process and the final element. Naming of "direct" and "reverse" action differs between vendors, so confirm by testing in manual mode.

| Loop | Final element | Open/increase effect on PV | Controller action (typical) |
| --- | --- | --- | --- |
| Tank level, outlet valve (air-to-open) | Opening the valve lowers level | Decreases PV | Direct acting (output rises as PV rises) |
| Tank level, inlet valve (air-to-open) | Opening the valve raises level | Increases PV | Reverse acting |
| Flow, valve (air-to-open) | Opening raises flow | Increases PV | Reverse acting |
| Pressure, vent or outlet valve | Opening lowers pressure | Decreases PV | Direct acting |
| Pressure, inlet or supply valve | Opening raises pressure | Increases PV | Reverse acting |
| Temperature, heating (steam valve) | Opening raises temperature | Increases PV | Reverse acting |
| Temperature, cooling (cooling water valve) | Opening lowers temperature | Decreases PV | Direct acting |

The **valve failure position** (air-to-open fails closed, air-to-close fails open) is a process safety decision. It does not change the controller action when the valve is configured correctly, because the actuator maps 4–20 mA to travel consistently. Inverted signal-to-travel mappings (for example, a reverse-acting positioner) change the required controller action. Document the full chain on the loop diagram.

---

## Flow Loops

### Characteristics

Flow responds almost immediately to a valve or pump speed change. The process time constant is very short, so the loop is dominated by the **valve stroking speed**, **sensor response**, **transmitter damping**, and **PLC scan time**. Flow measurements are noisy because of turbulence and, for differential-pressure meters, pulsation.

### Typical Instruments

| Item | Options | Notes |
| --- | --- | --- |
| Sensor | Magnetic, Coriolis, vortex, turbine, ultrasonic, orifice plate with DP transmitter | Magnetic needs a conductive liquid. Coriolis gives mass flow directly. |
| Final element | Control valve with positioner, VFD-driven pump, metering pump | VFDs respond faster than most valves and avoid valve nonlinearity. |
| PLC I/O | AI (4–20 mA), AO (4–20 mA) or fieldbus | Pulse input is used for turbine and some vortex meters. |

### Control Strategy

- **PI control**, with derivative omitted because of measurement noise.
- Moderate proportional gain and a short integral time. Initial integral times of a few seconds are typical for fast flow loops. [Inference] Values depend heavily on the valve and line.
- A sample time of 0.1 to 1 s, executed in a periodic task.
- **Square-root extraction** is required when a DP transmitter measures across an orifice or venturi and its output is proportional to differential pressure rather than flow:

$$Q = Q_{max}\sqrt{\frac{I_{mA} - 4}{16}}$$

- **Low-flow cutoff** forces the computed flow to zero below a small threshold, because the square-root function has an infinite slope near zero and amplifies noise.
- Flow loops are often the **inner (slave) loop** of a cascade or the output of a ratio controller.

### Valve Sizing Concern

For liquids in non-choked flow, the required flow coefficient is:

$$C_v = Q\sqrt{\frac{SG}{\Delta P}}$$

with $Q$ in US gpm, $SG$ the specific gravity, and $\Delta P$ in psi across the valve. An **oversized** valve operates near closed, where small stem movements produce large flow changes. This raises effective process gain and causes limit cycling. Real sizing must also consider cavitation, flashing, noise, and choked flow, using the manufacturer's sizing software.

### Flow Loop Example (Structured Text)

The following code scales a DP flow transmitter, applies square-root extraction with a low-flow cutoff, and runs a PI controller with anti-windup.

**Example**

```st
FUNCTION_BLOCK FB_FlowPI
VAR_INPUT
    mA_In     : REAL;            // Scaled loop current, 4..20
    Qmax      : REAL := 500.0;   // Flow at 20 mA (full DP), m3/h
    CutoffPct : REAL := 1.0;     // Low-flow cutoff, % of Qmax
    SP        : REAL;            // Setpoint, m3/h
    Kc        : REAL := 0.5;     // %CV per m3/h of error
    Ti        : REAL := 5.0;     // Integral time, s
    Ts        : REAL := 0.2;     // Execution period, s (must equal task period)
    Auto      : BOOL := TRUE;
    ManOut    : REAL := 0.0;     // Manual output, %
END_VAR
VAR_OUTPUT
    Q   : REAL;                  // Flow after square-root extraction
    Out : REAL;                  // Controller output, %
END_VAR
VAR
    frac, e, iNew, uTry : REAL;
    iTerm : REAL;
END_VAR

// Square-root extraction (DP-proportional transmitter)
frac := (mA_In - 4.0) / 16.0;
IF frac < 0.0 THEN frac := 0.0; END_IF;
IF frac > 1.0 THEN frac := 1.0; END_IF;
Q := Qmax * SQRT(frac);
IF Q < (CutoffPct / 100.0) * Qmax THEN Q := 0.0; END_IF;

// PI control, reverse acting (open valve -> more flow)
e := SP - Q;
IF NOT Auto THEN
    Out   := LIMIT(0.0, ManOut, 100.0);
    iTerm := Out - Kc * e;                // Bumpless transfer
ELSE
    iNew := iTerm + (Kc * Ts / Ti) * e;
    uTry := Kc * e + iNew;
    // Conditional integration anti-windup
    IF (uTry >= 0.0 AND uTry <= 100.0)
       OR (uTry > 100.0 AND e < 0.0)
       OR (uTry < 0.0 AND e > 0.0) THEN
        iTerm := iNew;
    END_IF;
    Out := LIMIT(0.0, Kc * e + iTerm, 100.0);
END_IF;
END_FUNCTION_BLOCK
```

**Worked Calculation**

At 12 mA the fraction is $(12-4)/16 = 0.5$, so $Q = 500\sqrt{0.5} \approx 353.6\ \text{m}^3\text{/h}$. A linear (incorrect) conversion would give 250 m³/h, which is an error of about 29% of the true value.

### Common Flow Loop Problems

| Symptom | Likely cause |
| --- | --- |
| Oscillation at a steady amplitude | Gain too high, valve stiction, oversized valve |
| Noisy output | Derivative enabled, insufficient damping, pulsating flow |
| Reading wrong at low flow | Missing low-flow cutoff or square-root extraction applied twice |
| Controller output saturated | Valve undersized, pump unable to deliver, manual isolation valve closed |

---

## Pressure Loops

### Characteristics

Pressure dynamics depend on the fluid and vessel volume.

- **Liquid-filled systems** are nearly incompressible. Pressure responds extremely quickly to valve movement, and the loop can be unstable if the valve is oversized or the controller is tuned too aggressively.
- **Gas systems** behave like a capacitance. For a vessel of volume $V$, the pressure rate of change is approximately:

$$\frac{dP}{dt} \approx \frac{R\,T}{V}\left(\dot{n}_{in} - \dot{n}_{out}\right)$$

where $\dot{n}$ is the molar flow rate, $R$ is the gas constant, and $T$ is absolute temperature. This is an ideal-gas approximation. Large volumes give slow, nearly integrating behavior, and small volumes give fast response.

### Typical Instruments

| Item | Options | Notes |
| --- | --- | --- |
| Sensor | Piezoresistive, capacitive, strain-gauge pressure transmitter | Gauge, absolute, and differential types exist |
| Final element | Control valve on inlet, outlet, or vent; VFD on compressor, blower, or pump; damper | Choose inlet or outlet location based on the process |
| Safety devices | Pressure relief valve, high-pressure switch | Independent of the control loop |

### Control Strategy

- **PI control** is most common. Derivative is occasionally added on slow, large-volume gas systems.
- For fast liquid pressure loops, use low gain and a modest integral time. Aggressive gain can cause instability.
- Execute at 0.1 to 1 s.
- **Split-range control** is common when one controller must both add and remove pressure. For example, 0–50% of the controller output opens a vent valve (decreasing) and 50–100% opens a supply valve (increasing). Include a small **deadband** around 50% to prevent both valves from acting simultaneously.
- Pressure controllers often serve as **override** or **constraint** controllers (for example, limiting pump discharge pressure when the main goal is flow).

### Split-Range Scaling

For a controller output $CV$ in %, with a vent valve driven over 0–50% and a supply valve over 50–100%:

$$V_{vent} = \max\left(0,\ 100 - 2\,CV\right) \qquad V_{supply} = \max\left(0,\ 2\,CV - 100\right)$$

At $CV = 25\%$, the vent valve is at $50\%$ and the supply valve is closed. At $CV = 75\%$, the vent valve is closed and the supply valve is at $50\%$. At $CV = 50\%$, both are closed.

**Example**

```st
// CV in % from the pressure controller (0 = full vent, 100 = full supply)
VentValve_Pct   := MAX(0.0, 100.0 - 2.0 * PIC201_CV);
SupplyValve_Pct := MAX(0.0, 2.0 * PIC201_CV - 100.0);
```

**Output**

| PIC201_CV (%) | VentValve_Pct | SupplyValve_Pct |
| --- | --- | --- |
| 0 | 100 | 0 |
| 25 | 50 | 0 |
| 50 | 0 | 0 |
| 75 | 0 | 50 |
| 100 | 0 | 100 |

### Common Pressure Loop Problems

| Symptom | Likely cause |
| --- | --- |
| Fast, sustained oscillation | Gain too high, valve oversized, high-speed liquid loop |
| Slow drift from setpoint | Integral too weak, large gas volume, leaking valve |
| Both valves fighting in split range | No deadband, overlapping range scaling |
| Pressure spikes | Fast valve closure (water hammer), poorly set rate limits |

---

## Level Loops

### Characteristics

A tank level responds to the *difference* between inflow and outflow. For a tank of constant cross-sectional area $A$:

$$A\,\frac{dh}{dt} = F_{in} - F_{out}$$



$$h(t) = h(0) + \frac{1}{A}\int_0^t \left(F_{in} - F_{out}\right)dt$$

The level is the integral of the flow imbalance, so it is an **integrating process** and does not settle at a new value on its own unless the flows balance. Tank geometry matters. For non-uniform cross sections (horizontal cylinders, spheres, conical bottoms), the effective area changes with level, so process gain changes with operating point.

**Worked Example**

A cylindrical tank of diameter 2 m has area $A = \pi (1)^2 \approx 3.14\ \text{m}^2$. With inflow 30 m³/h and outflow 20 m³/h, the net imbalance is 10 m³/h:

$$\frac{dh}{dt} = \frac{10}{3.14} \approx 3.18\ \text{m/h} \approx 0.053\ \text{m/min}$$

The level rises about 5.3 cm per minute until something changes.

### Typical Instruments

| Item | Options | Notes |
| --- | --- | --- |
| Sensor | DP (hydrostatic), radar, guided-wave radar, ultrasonic, capacitance, float | DP gives pressure proportional to $\rho g h$ and depends on liquid density |
| Final element | Outlet control valve, inlet control valve, VFD-driven pump | Choose the manipulated stream according to the process objective |
| Alarms and trips | High-high and low-low level switches | Independent of the control transmitter for safety-critical duty |

For hydrostatic measurement:

$$\Delta P = \rho\, g\, h$$

Density changes (temperature, composition) therefore affect the inferred level.

### Control Strategy: Tight vs. Averaging

| Approach | Goal | Tuning | When to use |
| --- | --- | --- | --- |
| **Tight level control** | Hold level close to SP | Higher gain, active integral | Reactor level, boiler drum, small buffer volume, level that affects reaction or safety |
| **Averaging (surge) level control** | Let level float within limits to smooth outflow changes | Low gain, weak or no integral | Buffer tanks between process units where downstream disturbances must be minimized |

For averaging control with proportional-only action, the tank level moves between limits as the inflow changes, and the outflow follows a smoothed version of the inflow. With a P-only controller on an integrating process, a sustained load change produces a permanent offset in level (acceptable in surge tanks as long as it stays within limits).

### Proportional-Only Averaging Level: Sizing Gain

If the controller output goes 0–100% over a level range $\Delta h_{band}$ (level span the engineer allows the PV to use), the proportional gain in %/% is:

$$K_c = \frac{100\%}{\text{allowed level swing (\% of span)}}$$

For example, if the level may swing 40% of span while the outlet valve moves from 0 to 100%, the gain is $K_c = 100/40 = 2.5$. [Inference] This is a conceptual sizing method that assumes the valve is approximately linear and the outflow is proportional to valve position.

### Typical Tuning Approach

- Level loops with tight control and an integral term can become **oscillatory** because both the process and the controller contain integration. Increase integral time significantly relative to what a self-regulating loop would use.
- A common rule of thumb for integrating processes is to choose $T_i$ several times larger than the effective time to ramp across the useful range. [Inference] Exact multiples depend on the method and the acceptable overshoot.
- Execute at 1 to 5 s.
- **Filter the PV** to remove surface slosh. Excess filtering adds lag.
- Use **feed-forward** or **three-element control** (level, feedwater flow, steam flow in boilers) when large flow disturbances make feedback alone inadequate.

### Level Loop Example (Structured Text)

A simple P-only averaging controller with a deadband and output limits:

**Example**

```st
// LIC301: averaging level control, outlet valve air-to-open
// Direct acting: output rises as level (PV) rises
VAR
    Level_Pct    : REAL;   // 0..100 % of span
    Level_SP     : REAL := 50.0;
    Kc           : REAL := 2.0;
    Bias         : REAL := 50.0;  // Outlet valve % at SP when flows balance
    Deadband     : REAL := 1.0;   // %
    err          : REAL;
    LV301_Cmd    : REAL;
END_VAR

err := Level_Pct - Level_SP;           // Direct acting
IF ABS(err) < Deadband THEN
    err := 0.0;
END_IF;

LV301_Cmd := LIMIT(0.0, Bias + Kc * err, 100.0);
```

**Output**

| Level (% of span) | err | LV301_Cmd (%) |
| --- | --- | --- |
| 50 | 0 | 50 |
| 60 | 10 | 70 |
| 70 | 20 | 90 |
| 75 | 25 | 100 (limited) |
| 40 | −10 | 30 |

The valve opens progressively as level rises, passing more flow downstream, and closes as level falls.

### Common Level Loop Problems

| Symptom | Likely cause |
| --- | --- |
| Slow large-amplitude oscillation | Integral too strong for an integrating process |
| Level drifts to a limit | Inflow exceeds the manipulated outflow capacity, wrong controller action |
| Noisy level reading | Surface turbulence, insufficient damping, stilling well missing |
| Inferred level shifts with temperature | Density change in a DP level measurement |
| Downstream flow swings | Tight level control on a tank intended as a surge buffer |

---

## Temperature Loops

### Characteristics

Temperature responds slowly because heat must be transferred through thermal masses. Contributions to the loop delay include:

- **Process thermal capacitance and heat transfer** (the main lag)
- **Sensor and thermowell lag** (can add tens of seconds)
- **Transport delay** from heater to sensor (dead time)

For a well-mixed tank with a heater, a simple energy balance gives:

$$M\,c_p\,\frac{dT}{dt} = Q_{heater} - Q_{loss} - \dot{m}\,c_p\left(T - T_{in}\right)$$

where $M$ is the mass of liquid, $c_p$ is specific heat, $Q_{heater}$ is the heat input, $Q_{loss}$ is the heat loss, and $\dot{m}$ is the through-flow rate. Linearizing around an operating point gives a first-order model with:

$$\tau \approx \frac{M\,c_p}{UA + \dot{m}\,c_p}, \qquad K_{proc} \approx \frac{1}{UA + \dot{m}\,c_p}$$

where $UA$ is the effective loss coefficient (a simplification). The results show that gain and time constant both depend on throughput, which is why temperature loops often need retuning or gain scheduling when flow changes. [Inference] The linearization neglects nonlinear loss terms.

**Worked Example**

A 1000 kg water batch ($c_p \approx 4186\ \text{J/(kg·K)}$) with negligible loss and no through-flow is heated at a constant 20 kW. The temperature ramp rate is:

$$\frac{dT}{dt} = \frac{20000}{1000 \times 4186} \approx 0.00478\ \text{K/s} \approx 0.287\ \text{K/min}$$

Raising the temperature by 30 K takes about 105 minutes, which shows why batch heating loops have very slow dynamics.

### Typical Instruments

| Item | Options | Notes |
| --- | --- | --- |
| Sensor | Pt100 RTD, thermocouple (K, J, T and others), thermistor | RTDs offer high accuracy and stability. Thermocouples cover higher temperatures and respond faster. |
| Thermowell | Stainless or alloy tube protecting the sensor | Adds lag, so keep the wall thin and the sensor in good contact |
| Transmitter | Head-mounted or rail-mounted, 4–20 mA HART | Handles linearization and cold-junction compensation |
| Final element | Steam control valve, hot-oil valve, SCR power controller, SSR, VFD on a pump, three-way mixing valve | SSR with time-proportioning is common for small electric heaters |

### Control Strategy

- **PID** with a filtered derivative and derivative on measurement is a common starting choice.
- Moderate gain, with $T_i$ of the same order as the process time constant, and $T_d$ a fraction of the dead time or lag. [Inference] Exact ratios depend on the tuning method.
- A sample time of 1 to 10 s is typical.
- **Heating-and-cooling (split-range)** is common for jacketed vessels. One output drives a heating valve over part of its range and a cooling valve over the rest, with a deadband around the transition.
- **Cascade control** (jacket temperature as the inner loop, product temperature as the outer loop) greatly improves rejection of utility disturbances such as steam pressure variations.
- **Feed-forward** on inlet flow or temperature compensates for disturbances before they reach the controller.
- **Smith predictor** or dead-time compensators help when $\theta/\tau$ is large.

### Time-Proportioned Output for SSR Heaters

When a heater is switched by a solid-state relay, the PID output (0–100%) is converted to an on-time duty over a fixed cycle:

$$t_{on} = \frac{CV}{100}\,T_{cycle}$$

**Example**

```st
// Time-proportioning output for an SSR heater
// CV: PID output 0..100 %, CycleTime: seconds, e.g. 10 s
VAR
    CycleTimer : TON;
    CycleTime  : TIME := T#10s;
    CV         : REAL;
    OnTime     : TIME;
    Heater_DO  : BOOL;
END_VAR

OnTime := REAL_TO_TIME(CV / 100.0 * TIME_TO_REAL(CycleTime));  // vendor-specific conversions
CycleTimer(IN := NOT CycleTimer.Q, PT := CycleTime);
Heater_DO := CycleTimer.ET < OnTime;
```

*Time/real conversion functions differ between PLC platforms. Verify them in the platform documentation. Choose a cycle time short compared with the process time constant, and respect the SSR's thermal and switching limits.*

**Output** (10 s cycle)

| CV (%) | On time (s) | Off time (s) |
| --- | --- | --- |
| 0 | 0 | 10 |
| 25 | 2.5 | 7.5 |
| 50 | 5 | 5 |
| 100 | 10 | 0 |

### Autotune and On/Off Control

For simple heaters with large lag, **on/off control with hysteresis** may be adequate:

$$\text{Heater ON if } T < SP - \frac{H}{2}, \quad \text{OFF if } T > SP + \frac{H}{2}$$

where $H$ is the hysteresis band. This approach causes a continuous limit cycle around the setpoint, but it is simple and may be acceptable where tight control is not required.

Many PLC PID blocks and temperature controllers include an **autotune** routine, often based on a relay (on/off) test that measures the oscillation amplitude and period. Behavior and results vary between vendors and processes, so review the resulting parameters before accepting them.

### Common Temperature Loop Problems

| Symptom | Likely cause |
| --- | --- |
| Slow response and large overshoot | Integral too strong for the lag, no anti-windup |
| Oscillation with a long period | Gain too high relative to dead time |
| Reading lags the true temperature | Thermowell lag, poor sensor contact, excessive damping |
| Poor control when flow changes | Process gain and time constant change with throughput, so retune or use gain scheduling |
| Sensor reading drifts or jumps | Thermocouple extension wire issues, cold-junction error, loose terminals |
| Output chatters | Derivative on a noisy measurement without a filter |

---

## Initial Tuning Guidance

Tuning starting points differ by loop type. The **lambda (IMC)** method gives a systematic way to choose parameters for a FOPDT process $(K_{proc}, \tau, \theta)$:

$$K_c = \frac{\tau}{K_{proc}\,(\lambda + \theta)}, \qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant. A larger $\lambda$ gives slower, more robust control, and a common starting point is $\lambda \ge \theta$, often 1 to 3 times $\tau$ for conservative tuning.

**Worked Example**

A temperature loop has $K_{proc} = 0.8\ ^\circ\text{C}/\%$, $\tau = 120\ \text{s}$, $\theta = 20\ \text{s}$. Choose $\lambda = 60\ \text{s}$:

$$K_c = \frac{120}{0.8\,(60 + 20)} = \frac{120}{64} = 1.875\ \%/{}^\circ\text{C}, \qquad T_i = 120\ \text{s}$$

For integrating (level) processes with gain $K_i$ and dead time $\theta$, a common IMC-based form is:

$$K_c = \frac{2\lambda + \theta}{K_i\,(\lambda + \theta)^2}, \qquad T_i = 2\lambda + \theta$$

[Inference] Different references give slightly different forms for the integrating case, so verify the formula against the tuning method used on the project.

| Loop | Typical first-pass approach |
| --- | --- |
| Flow | PI, short $T_i$, moderate $K_c$, little or no derivative, short sample time |
| Liquid pressure | PI, low $K_c$, moderate $T_i$, confirm stability in manual step tests |
| Gas pressure | PI, tune according to vessel volume, derivative optional |
| Level (tight) | PI with long $T_i$, low-to-moderate $K_c$ |
| Level (averaging) | P-only or PI with very weak integral |
| Temperature | PID (or PI), $T_i \approx \tau$, small filtered $T_d$ |

**Procedure for an open-loop step test (bump test):**

1. Place the controller in manual and wait for the PV to stabilize.
2. Make a step change in CV, typically 5–10% of span, small enough to stay safe and linear.
3. Record PV and CV at a short, fixed interval until the PV settles (or ramps steadily, for integrating loops).
4. Estimate the process gain, time constant, and dead time from the response.
5. Compute initial tuning values with a chosen method such as lambda, Cohen–Coon, or Ziegler–Nichols.
6. Enter the values, switch to automatic with a small setpoint change, and refine.

**Estimation of FOPDT parameters from a step test**

$$K_{proc} = \frac{\Delta PV}{\Delta CV}$$

$\theta$ is the time from the CV step until the PV begins to respond. $\tau$ is the additional time for the PV to reach 63.2% of its total change. A tangent-based or two-point method gives similar results.

---

## Interactions and Multi-Loop Considerations

In real plants, these loops often interact.

| Interaction | Example | Mitigation |
| --- | --- | --- |
| Flow ↔ pressure | A flow valve change moves line pressure and disturbs another flow loop on the same header | Decouple by tuning loops at different speeds, or use pressure-compensated flow control |
| Level ↔ flow | Tight level control on a surge tank passes disturbances to downstream flow | Use averaging level control |
| Temperature ↔ flow | Changing throughput changes the temperature loop's gain and lag | Feed-forward on flow, or gain scheduling |
| Pressure ↔ temperature | Vessel pressure and temperature are linked in boiling or gas systems | Coordinate setpoints or use cascade or override strategies |

A general design rule is to make **inner loops faster than outer loops** (by a factor of about three to ten in time scale, as a rule of thumb) so the outer loop can treat the inner loop as an almost instantaneous element.

---

## Instrument and I/O Mapping for the Four Loops

| Loop | Tags (example) | PLC I/O | Notes |
| --- | --- | --- | --- |
| Level | LT-301, LIC-301, LV-301, LAH-301, LAHH-301 | AI, AO, DI (independent switches) | Independent high-high level switch recommended for overfill protection |
| Flow | FT-102, FIC-102, FV-102 | AI, AO | Document square-root extraction location |
| Pressure | PT-201, PIC-201, PV-201A (vent), PV-201B (supply), PSHH-201 | AI, AO ×2, DI | Independent high-pressure trip separate from the control loop |
| Temperature | TT-401, TIC-401, TV-401 (steam), TSHH-401 | AI (or RTD), AO, DI | Independent over-temperature protection separate from the control loop |

Instrument tagging follows ISA-5.1, where the first letter gives the measured variable (L, F, P, T), and succeeding letters give the function (T transmitter, I indicator, C controller, V valve, A alarm, S switch, H high, HH high-high).

---

## Practical Commissioning Checklist

1. Verify the sensor range, units, and scaling in the PLC against the loop diagram and datasheet.
2. Confirm that the signal reads correctly at several points (loop check at 0, 25, 50, 75, and 100%).
3. Stroke the final element in manual mode and confirm direction, travel, and fail-safe position.
4. Confirm controller action (direct or reverse) by a small manual step and observing the PV response.
5. Configure PV bad-quality handling, output limits, rate limits, and anti-windup.
6. Confirm the PID task period matches the sample time entered in the block.
7. Run a step test to identify the process, then tune.
8. Test setpoint changes and disturbance rejection in automatic mode.
9. Verify alarm limits, deviation alarms, and independent safety trips.
10. Record final tuning parameters and update the documentation.

---

## Common Mistakes Across All Four Loops

- Enabling automatic control before verifying controller action, giving positive feedback and driving the valve to a limit.
- Tuning a level loop like a self-regulating loop, producing sustained oscillation.
- Using derivative on noisy flow or level measurements without a filter.
- Forgetting square-root extraction (or applying it twice) on DP flow measurements.
- Ignoring valve stiction, backlash, or oversizing, and trying to fix them by detuning the controller.
- Running the PID in a task whose period varies, which breaks integral and derivative calculations.
- Using the control transmitter as the only protection against overfill, overpressure, or overtemperature instead of an independent safety function.
- Failing to handle bad signal quality, so the controller acts on a failed sensor.
- Not retuning after significant changes in throughput, tank geometry, or heat load.

---

**Conclusion**

Level, flow, pressure, and temperature loops share the same feedback structure but differ in dynamics. Flow and liquid pressure are fast, noisy, and valve-dominated. Level is integrating and often benefits from averaging control. Temperature is slow with lag and dead time, and benefits from derivative action, cascade, and feed-forward. Matching the controller structure, sample time, filtering, and tuning method to these characteristics, while verifying controller action, scaling, valve behavior, and independent safety protection, is the basis for stable and robust PLC-based process control.

**Related Topics**

- PID tuning methods (Ziegler–Nichols, Cohen–Coon, lambda, and autotune)
- FOPDT and integrating process identification from step tests
- Cascade, ratio, feed-forward, and split-range control
- Three-element boiler drum level control
- Control valve sizing, characteristics, and installed gain
- Smith predictor and dead-time compensation
- Gain scheduling for nonlinear processes
- Anti-windup, bumpless transfer, and PID mode logic
- Valve stiction detection and loop performance monitoring
- Square-root extraction and DP flow measurement
- Level measurement technologies and density compensation
- Safety instrumented functions for overfill, overpressure, and over-temperature
- PLC periodic tasks and scan-time effects on control