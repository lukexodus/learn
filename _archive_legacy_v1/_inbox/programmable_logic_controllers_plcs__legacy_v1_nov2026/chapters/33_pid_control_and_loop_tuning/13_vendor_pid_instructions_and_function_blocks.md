## Vendor PID Instructions and Function Blocks


### Overview

Almost every PLC platform ships a ready-made PID instruction or function block (FB). It packages the control algorithm with the supporting logic a loop needs in production: scaling, output limiting, anti-windup, mode handling, bumpless transfer, alarming, and often an autotuner. Using the vendor block is usually safer and faster than hand-coding a loop. The block is tested, documented, and supported, and it is often integrated with operator faceplates and diagnostics.

**IEC 61131-3 does not define a standard PID block.** Each vendor chooses its own equation form, gain units, parameter names, execution model, and tuning tools. Moving a loop between platforms therefore requires deliberate translation of gains, units, and behaviors. This reference covers the shared architecture of vendor PID blocks, the algorithm forms they implement, the specific instructions from the major PLC vendors, tuning-value conversion, and a commissioning checklist.

**Key Points**

- Vendor PID blocks are proprietary. Equation form, gain units, and mode handling differ across vendors and sometimes across versions of the same vendor's block.
- A time-based block needs a known sample time. Some blocks measure it, some take it from the task period, and some require the programmer to enter it.
- Always confirm gain units (seconds, minutes, milliseconds, percent, repeats per minute) before entering tuning values.
- Parameter names, defaults, and behaviors vary by firmware, software, and library version. Verify against the documentation for the exact version installed.

### PID Algorithm Forms Used by Vendor Blocks

A PID controller computes a control variable (CV, also called manipulated variable, MV) from the error $e(t) = r(t) - y(t)$ between setpoint $r$ and process variable $y$. Vendors implement one or more of the forms below.

#### Independent (Parallel) Form

Each term has its own gain, so changing one gain does not affect the others.

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

#### Dependent (ISA, Standard) Form

A single controller gain $K_c$ multiplies all three terms, with integral time $T_i$ and derivative time $T_d$.

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

The two forms are equivalent when:

$$K_p = K_c,\qquad K_i = \frac{K_c}{T_i},\qquad K_d = K_c\,T_d$$

The proportional band (used on some legacy and DCS-style faceplates) relates to controller gain as:

$$PB\,[\%] = \frac{100}{K_c}$$

#### Derivative Filtering

A pure derivative amplifies measurement noise, so most blocks add a first-order filter with time constant $T_f = T_d/N$, where $N$ is typically between about 5 and 20 (vendor-specific, fixed or configurable):

$$D(s) = \frac{K_c\,T_d\,s}{1 + \dfrac{T_d}{N}\,s}$$

A backward-Euler discretization with derivative acting on the measurement $y$ and sample time $T_s$ gives:

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_c\,T_d}{T_f + T_s}\,(y_k - y_{k-1})$$

#### Setpoint Weighting (Two-Degree-of-Freedom)

Some blocks weight the setpoint in the proportional and derivative terms to reduce setpoint-change overshoot and derivative kick. With weights $b$ (proportional) and $c$ (derivative):

$$u = K_c\left[(b\,r - y) + \frac{1}{T_i s}(r - y) + \frac{T_d s}{1 + \frac{T_d}{N}s}(c\,r - y)\right]$$

Setting $c = 0$ gives the common "derivative on measurement" behavior.

#### Positional and Velocity (Incremental) Discrete Forms

The positional form computes the total output on each execution:

$$u_k = K_c\left[e_k + \frac{T_s}{T_i}\sum_{j=0}^{k} e_j + \frac{T_d}{T_s}(e_k - e_{k-1})\right]$$

The velocity form computes only the change in output and adds it to the previous output. It stores no integral sum, so gain changes are naturally bumpless, and the previous-output term can be preset or cross-limited:

$$\Delta u_k = K_c\left[(e_k - e_{k-1}) + \frac{T_s}{T_i}\,e_k + \frac{T_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})\right],\qquad u_k = u_{k-1} + \Delta u_k$$

**Example**

Take $K_c = 2$, $T_i = 30\ \text{s}$, $T_d = 5\ \text{s}$, $T_s = 0.1\ \text{s}$, with errors in percent of span: $e_k = 5$, $e_{k-1} = 4$, $e_{k-2} = 3$.

$$\Delta u_k = 2\left[(5-4) + \frac{0.1}{30}(5) + \frac{5}{0.1}(5 - 8 + 3)\right] = 2\left[1 + 0.0167 + 0\right] \approx 2.033\%$$

If measurement noise changes $e_{k-2}$ to $4.5$, the second difference becomes $1.5$ and the unfiltered derivative term jumps:

$$\Delta u_k = 2\left[1 + 0.0167 + 50(1.5)\right] \approx 152.0\%$$

**Output**

A $0.5\%$ perturbation in a single past error sample produces a very large unfiltered derivative contribution. This is why vendor blocks offer derivative smoothing, derivative-on-measurement, or a built-in derivative filter.

#### Anti-Windup Approaches

When the output saturates, the integral term can keep accumulating and cause a long recovery overshoot. Vendor blocks typically use one of these approaches:

- **Clamping (conditional integration):** stop integrating when the output is at a limit and the error would drive it further into saturation.
- **Back-calculation:** feed the difference between the saturated and unsaturated output back into the integrator with tracking time $T_t$:

$$I_k = I_{k-1} + \frac{K_c\,T_s}{T_i}\,e_k + \frac{T_s}{T_t}\left(u_{sat,k} - u_{unsat,k}\right)$$

- **External windup flags:** inputs and outputs that let cascaded loops tell each other to stop integrating in one direction.

### Anatomy of a Vendor PID Block

Despite naming differences, vendor blocks share a common interface and internal structure.

#### Typical Interface Groups

| Group | Typical Signals | Purpose |
| --- | --- | --- |
| Process inputs | PV, PV health/fault, PV range (engineering units) | Measured value and its validity |
| Setpoint | SP (program/operator/cascade), SP limits, SP ramp or tracking | Target value and constraints |
| Output | CV (percent), CV in engineering units or raw counts, CV limits, rate limit | Value sent to actuator or secondary loop |
| Tuning | Gains or times, equation form, direction (direct/reverse), derivative filter/smoothing, deadband | Controller dynamics |
| Mode control | Auto, Manual, Cascade/Ratio, Override, Hand, Inactive, Tuning | Operating state and transfer logic |
| Initialization/tracking | Output readback, init request, tracking value | Bumpless startup and transfer |
| Feedforward | FF or disturbance input | Anticipatory correction |
| Alarms/status | PV, deviation, and CV alarms; error codes; mode feedback | Diagnostics and HMI |
| Timing | Sample time, execution mode, task/OB period | Correct discrete-time behavior |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 420" width="100%" role="img" aria-labelledby="pidTitle pidDesc">
<title id="pidTitle">Vendor PID Block Anatomy (svg_diagram)</title>
<desc id="pidDesc">Inputs flow into a PID block containing scaling, error, PID terms, mode logic, anti-windup, limits, and alarms, producing outputs and status.</desc>
<rect x="0" y="0" width="820" height="420" fill="#f8fafc" stroke="#cbd5e1" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Vendor PID Block Anatomy (svg_diagram)</text>
<rect x="190" y="46" width="430" height="330" rx="8" fill="#eef2ff" stroke="#6366f1" stroke-width="1.5" />
<text x="405" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#312e81">PID Instruction / Function Block</text>
<rect x="20" y="70" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">SP (Setpoint)</text>
<rect x="20" y="118" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">PV + PV Fault</text>
<rect x="20" y="166" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Feedforward</text>
<rect x="20" y="214" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Mode Requests</text>
<rect x="20" y="262" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Init / Readback</text>
<rect x="20" y="310" width="130" height="36" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="85" y="333" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#14532d">Tuning Parameters</text>
<line x1="150" y1="88" x2="190" y2="88" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="136" x2="190" y2="136" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="184" x2="190" y2="184" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="232" x2="190" y2="232" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="280" x2="190" y2="280" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="150" y1="328" x2="190" y2="328" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="205" y="76" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="265" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Scale + Limit</text>
<text x="265" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">SP and PV</text>
<rect x="345" y="76" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="405" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Error + Action</text>
<text x="405" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Direction</text>
<rect x="485" y="76" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="545" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">P, I, D Terms</text>
<text x="545" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">+ D Filter</text>
<line x1="325" y1="100" x2="345" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="465" y1="100" x2="485" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="485" y="156" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="545" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Sum + Feed-</text>
<text x="545" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">forward</text>
<rect x="345" y="156" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="405" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Anti-Windup +</text>
<text x="405" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Tracking</text>
<rect x="205" y="156" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="265" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Mode Logic</text>
<text x="265" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Auto/Man/Casc</text>
<line x1="545" y1="124" x2="545" y2="156" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="485" y1="180" x2="465" y2="180" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="345" y1="180" x2="325" y2="180" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="205" y="236" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="265" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Output Limits +</text>
<text x="265" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Rate Limit</text>
<rect x="345" y="236" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="405" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Scale CV to</text>
<text x="405" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Output Units</text>
<rect x="485" y="236" width="120" height="48" rx="5" fill="#ffffff" stroke="#6366f1" />
<text x="545" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Alarms +</text>
<text x="545" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1e1b4b">Diagnostics</text>
<line x1="265" y1="204" x2="265" y2="236" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="325" y1="260" x2="345" y2="260" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="465" y1="260" x2="485" y2="260" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="205" y="312" width="400" height="44" rx="5" fill="#fef9c3" stroke="#ca8a04" />
<text x="405" y="331" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">Execution timing: periodic task, cyclic interrupt OB,</text>
<text x="405" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#713f12">or measured sample time dT</text>
<line x1="620" y1="100" x2="650" y2="100" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="150" x2="650" y2="150" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="200" x2="650" y2="200" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="250" x2="650" y2="250" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="300" x2="650" y2="300" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="650" y="82" width="150" height="36" rx="5" fill="#fee2e2" stroke="#dc2626" />
<text x="725" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">CV (percent)</text>
<rect x="650" y="132" width="150" height="36" rx="5" fill="#fee2e2" stroke="#dc2626" />
<text x="725" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">CV Engineering Units</text>
<rect x="650" y="182" width="150" height="36" rx="5" fill="#fee2e2" stroke="#dc2626" />
<text x="725" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Alarm Flags</text>
<rect x="650" y="232" width="150" height="36" rx="5" fill="#fee2e2" stroke="#dc2626" />
<text x="725" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Status / Error Codes</text>
<rect x="650" y="282" width="150" height="36" rx="5" fill="#fee2e2" stroke="#dc2626" />
<text x="725" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Mode / State Feedback</text>
</svg>

#### Per-Execution Processing Flow

The following flow represents the logic most vendor blocks follow on each execution. Exact ordering varies by vendor.

```mermaid
flowchart TD
    A["Block executes at sample time"] --> B{"Enabled and inputs healthy?"}
    B -- "No" --> C["Hold or fall back: substitute output, set fault status"]
    B -- "Yes" --> D{"First scan or init request?"}
    D -- "Yes" --> E["Initialize: output equals readback, reset previous output"]
    D -- "No" --> F["Select mode: Manual, Auto, Cascade, Override"]
    F --> G["Scale PV and SP, apply SP limits and ramp"]
    G --> H["Compute error with action direction"]
    H --> I["Compute P, I, D terms with filter"]
    I --> J["Add feedforward, apply output limits and rate limit"]
    J --> K{"Output saturated?"}
    K -- "Yes" --> L["Anti-windup: freeze or back-calculate integral"]
    K -- "No" --> M["Scale output to engineering units"]
    L --> M
    M --> N["Update alarms, status, and mode feedback"]
```

#### Generic Mode State Machine

Most blocks implement some subset of these modes. Names and transitions differ per vendor.

```mermaid
stateDiagram-v2
    [*] --> Initializing
    Initializing --> Manual: init complete
    Manual --> Auto: operator or program request, bumpless
    Auto --> Manual: request or input fault
    Auto --> Cascade: cascade permissive and request
    Cascade --> Auto: request or secondary loop leaves cascade
    Auto --> Tuning: tune start
    Tuning --> Auto: tune done, apply gains
    Tuning --> Manual: abort
    Auto --> Override: interlock active
    Override --> Manual: interlock cleared
    Manual --> Hand: hand station selected
    Hand --> Manual: hand station released
```

**Key Points**

- PV and CV scaling is usually done inside the block, with percent of span used internally and engineering units or raw counts at the interface.
- Error is typically calculated in percent of span, so gains are dimensionless with respect to the engineering-unit range.
- Mode logic and initialization are what make transfers bumpless. Wiring analog-output readback and hold status into the block's initialization inputs matters as much as tuning.

### Common Feature Set and Design Considerations

#### Scaling

Blocks scale in one of three ways: engineering units in and out (with configured minimum and maximum), percent in and out, or raw peripheral counts (for example, 0 to 27648 on Siemens analog modules). A mismatch between the PV range configured in the block and the real transmitter range silently changes the effective loop gain, because error is normalized to span.

#### Direct vs Reverse Action

Direct action means the CV increases when PV rises above SP. Reverse action means the CV decreases as PV rises. A tank-level loop with an inlet valve is reverse-acting, while the same loop with an outlet valve is direct-acting. A wrong setting drives the output to saturation immediately, and no amount of tuning will compensate.

#### Derivative Handling

Common options are derivative on error vs derivative on measurement, a fixed or configurable derivative filter, and optional derivative smoothing. For setpoint steps, derivative on measurement avoids derivative kick.

#### Setpoint Handling

Look for SP high and low limits, SP rate-of-change (ramp), SP tracking of PV in manual mode, and setpoint weighting.

#### Deadband and Output Conditioning

Some blocks offer an error deadband (including a zero-crossing deadband), output high and low limits, and CV rate-of-change limits. These reduce actuator wear but add nonlinearity that shows up as limit cycling if over-applied.

#### Feedforward, Cascade, Ratio, and Override

- **Feedforward:** an additive term outside the feedback path, typically summed with the PID output.
- **Cascade:** the primary loop's CV becomes the secondary loop's SP. The secondary loop must respond faster than the primary.
- **Ratio:** the SP is the product of an uncontrolled flow and a ratio multiplier.
- **Override:** the output is forced to a safe value on interlock.

#### Autotuning

Vendor autotuners use techniques such as relay (limit-cycle) feedback or open-loop step response. Availability varies, and some require a license or are limited to certain programming languages.

#### Timing and Execution

A discrete PID block assumes a known, consistent sample time $T_s$. A widely used rule of thumb is to sample several times faster than the dominant process time constant $\tau$, for example $T_s \le 0.1\,\tau$ [Inference: heuristic, not a vendor guarantee]. Platforms handle timing in three main ways:

1. The block assumes it runs in a periodic task and takes $T_s$ from the task period.
2. The block measures elapsed time between executions.
3. The block has an explicit cycle-time parameter that the programmer must set to match the actual call rate.

If the block assumes $T_s$ but is actually called every $T_a$, the effective integral and derivative times scale by the ratio $T_a/T_s$:

$$T_i' = T_i\,\frac{T_a}{T_s},\qquad T_d' = T_d\,\frac{T_a}{T_s}$$

**Key Points**

- Never call a time-based PID block from a variable-period main scan unless the platform explicitly supports measured sample time.
- Anti-windup, initialization, and tracking behaviors are as important as the PID equation for real plant performance.

### Vendor Reference: Rockwell Automation (Allen-Bradley)

#### Instruction Families

| Instruction | Platform | Notes |
| --- | --- | --- |
| PID | Logix5000-family controllers (ladder and structured text); legacy PLC-5, SLC 500, and MicroLogix use a control-block-based PID instruction | Classic PID using a PID structure tag; update time and equation selection are structure members. Details and units differ from PIDE, so consult the instruction help for the installed version. |
| PIDE (Enhanced PID) | Logix5000 / Studio 5000 | Velocity-form algorithm similar to DCS blocks. Available in function block diagram and structured text, not in ladder diagram. |
| P_PIDE and related Add-On Instructions | PlantPAx Library of Process Objects | Wrapper Add-On Instructions around PIDE with faceplate integration, alarming, and a standardized interface [library behavior is version-dependent]. |

#### PIDE Core Behavior

Per the Studio 5000 Logix Designer instruction reference:

- PIDE uses the **velocity form**. The gain terms apply to the change in error or PV, and the new CV equals the previous CV plus the proportional, integral, and derivative increments. Gains can be changed on the fly without re-initializing the algorithm.
- Error is in percent of span. By default the proportional term acts on error and the derivative term acts on PV, which avoids derivative spikes on setpoint changes. `PVEProportional` and `PVEDerivative` change this.
- `DependIndepend` selects the equation form. With the independent form, `PGain` is the unitless proportional gain, `IGain` is in 1/minutes, and `DGain` is in minutes. With the dependent form, `PGain` is the unitless controller gain, `IGain` is the integral time in minutes per repeat, and `DGain` is the derivative time in minutes.
- `DSmoothing` smooths the derivative term, which reduces output jitter on noisy PV but limits the effect of high derivative gains.
- `ControlAction` set to true calculates error as PV minus SP. Cleared, it calculates SP minus PV.

#### Key PIDE Parameters

| Category | Parameters |
| --- | --- |
| Process/Output scaling | `PV`, `PVFault`, `PVEUMax`, `PVEUMin`, `CVEUMax`, `CVEUMin`; outputs `CV` (percent) and `CVEU` (scaled) |
| Setpoint | `SPProg`, `SPOper`, `SPCascade`, `SPHLimit`, `SPLLimit`; output `SP` |
| Modes | Requests `ProgAutoReq`, `ProgManualReq`, `ProgCasRatReq`, `ProgOverrideReq`, `ProgHandReq`, `OperAutoReq`, `OperManualReq`, `OperCasRatReq`; indicators `Auto`, `Manual`, `CasRat`, `Override`, `Hand`, `ProgOper` |
| Initialization/bumpless | `CVInitReq`, `CVInitValue`, `CVFault`, `ManualAfterInit`, `CVSetPrevious`, `CVPrevious`, `HandFB`, `PVTracking` |
| Output conditioning | `CVHLimit`, `CVLLimit`, `CVROCLimit` (percent per second), `CVManLimiting`, `ZCDeadband`, `ZCOff` |
| Windup/cascade | Inputs `WindupHIn`, `WindupLIn`; outputs `WindupHOut`, `WindupLOut`, `InitPrimary` |
| Feedforward/ratio | `FF`, `FFPrevious`, `UseRatio`, `RatioProg`, `RatioOper`, `AllowCasRat` |
| Alarms | PV high-high/high/low/low-low, PV rate-of-change, deviation alarms, CV high/low/rate alarms |
| Timing | `TimingMode` (0 periodic, 1 oversample, 2 real-time sampling), `OversampleDT`, `RTSTime`, `RTSTimeStamp`; output `DeltaT` |
| Autotune | `AtuneAcquire`, `AtuneStart`, `AtuneUseGains`, `AtuneAbort`, `AtuneUnacquire`, plus a `PIDE_AUTOTUNE` tag |
| Diagnostics | `Status1` and `Status2` bitfields with invalid-parameter and timing flags |

#### Timing Modes

In periodic mode (the default), when PIDE runs in a periodic task, it uses the task period as its update time $\Delta t$. Oversample mode and real-time sampling mode support analog modules that sample faster or provide time-stamped data.

#### Autotuning

The PIDE autotuner is an open-loop autotuner. It is supported only in function block programming (not in ladder or structured text) and requires an activation key [licensing requirements may change by software version].

**Example**

A reverse-acting level loop in a periodic task (100 ms), structured text, dependent gains. The tuning is $K_c = 2$, $T_i = 30\ \text{s} = 0.5\ \text{min}$, $T_d = 5\ \text{s} \approx 0.0833\ \text{min}$.



```
// Periodic task, e.g., 100 ms. One-time configuration on first execution.
IF NOT Cfg_Done THEN
    Tank_PIDE.PVEUMax        := 100.0;    // level span, percent
    Tank_PIDE.PVEUMin        := 0.0;
    Tank_PIDE.SPHLimit       := 95.0;
    Tank_PIDE.SPLLimit       := 5.0;
    Tank_PIDE.CVEUMax        := 100.0;    // valve command span
    Tank_PIDE.CVEUMin        := 0.0;
    Tank_PIDE.CVHLimit       := 100.0;
    Tank_PIDE.CVLLimit       := 0.0;
    Tank_PIDE.CVROCLimit     := 5.0;      // percent per second
    Tank_PIDE.DependIndepend := TRUE;     // dependent (ISA) form
    Tank_PIDE.PGain          := 2.0;      // Kc, unitless
    Tank_PIDE.IGain          := 0.5;      // Ti, minutes per repeat
    Tank_PIDE.DGain          := 0.0833;   // Td, minutes
    Tank_PIDE.DSmoothing     := TRUE;
    Tank_PIDE.ControlAction  := FALSE;    // E = SP - PV (inlet valve: reverse acting)
    Tank_PIDE.ManualAfterInit:= TRUE;     // start in Manual after initialization
    Cfg_Done := TRUE;
END_IF;

// Every execution
Tank_PIDE.PV            := Local:1:I.Ch0Data;     // engineering units
Tank_PIDE.PVFault       := Local:1:I.Ch0Fault;
Tank_PIDE.CVFault       := Local:2:I.Ch0Fault;
Tank_PIDE.CVInitReq     := Local:2:I.Ch0InHold;   // output module hold status
Tank_PIDE.CVInitValue   := Valve_Readback;        // output readback
Tank_PIDE.OperAutoReq   := HMI_AutoCmd;
Tank_PIDE.OperManualReq := HMI_ManualCmd;

PIDE(Tank_PIDE);

Local:2:O.Ch0Data := Tank_PIDE.CVEU;
```

**Output**

On the first scan, `CVInitializing` is set and `CVEU` is initialized to `CVInitValue`, so the output does not bump. With `ManualAfterInit` true, the loop starts in Manual and the operator can request Auto, at which point control proceeds from the initialized output. If `PVFault` is true, the instruction forces the loop out of automatic control, and the output does not wind up while the signal is unavailable [behavior per the instruction reference; verify for the installed version].

#### Cascade Wiring Pattern

For a primary and secondary PIDE pair, the documented wiring pattern is:



```
PrimaryLoop.PV            := Temp_PV;
PrimaryLoop.CVInitReq     := SecondaryLoop.InitPrimary;
PrimaryLoop.CVInitValue   := SecondaryLoop.SP;
PrimaryLoop.WindupHIn     := SecondaryLoop.WindupHOut;
PrimaryLoop.WindupLIn     := SecondaryLoop.WindupLOut;
PIDE(PrimaryLoop);

SecondaryLoop.AllowCasRat := TRUE;
SecondaryLoop.PV          := Flow_PV;
SecondaryLoop.SPCascade   := PrimaryLoop.CVEU;
PIDE(SecondaryLoop);
```

The primary's CVEU engineering range should match the secondary's PV range, so the primary's 0 to 100 percent CV scales correctly into the secondary setpoint. The secondary loop's process must respond faster than the primary's for cascade to help.

#### Ratio Pattern

For ratio control, set `AllowCasRat` and `UseRatio`, wire the uncontrolled flow into `SPCascade`, and set the multiplier through `RatioOper` or `RatioProg`. In Cascade/Ratio mode, the setpoint becomes the uncontrolled flow multiplied by the ratio.

### Vendor Reference: Siemens

#### Instruction Families

| Block | Platform | Purpose |
| --- | --- | --- |
| PID_Compact | S7-1200/1500 (TIA Portal) | Continuous PID with integrated pretuning and fine tuning |
| PID_3Step | S7-1200/1500 | Three-step control for motorized valves (with or without position feedback) |
| PID_Temp | S7-1200/1500 | Temperature control with heating and cooling outputs |
| FB41 CONT_C, FB42 CONT_S, FB43 PULSEGEN (and SFB equivalents) | S7-300/400 (STEP 7 Classic) | Continuous, step, and pulse-generation PID blocks |

PID_Compact exists in several versions (V1, V2, V3). V3 availability and behavior depend on the TIA Portal version and CPU family, so check the manual that matches the installed version.

#### PID_Compact Algorithm

PID_Compact uses a PID-T1 form with weighting:

$$y = K_p\left[(b\,w - x) + \frac{1}{T_I\,s}(w - x) + \frac{T_D\,s}{a\,T_D\,s + 1}(c\,w - x)\right]$$

Here $y$ is the output, $w$ the setpoint, $x$ the process value, $K_p$ the proportional gain, $T_I$ the integral action time, $T_D$ the derivative action time, $a$ the derivative delay coefficient, $b$ the proportional action weighting, and $c$ the derivative action weighting. Gain and times are entered in the block configuration, with times in seconds.

#### Key PID_Compact Interface (V2 Style)

| Parameter | Direction | Meaning |
| --- | --- | --- |
| `Setpoint` | Input | Setpoint in process units |
| `Input` | Input | Process value as REAL |
| `Input_PER` | Input | Process value from an analog input (peripheral raw counts, typically 0 to 27648 for unipolar signals) |
| `Disturbance` | Input | Disturbance or pilot-control value |
| `ManualEnable`, `ManualValue` | Input | Manual mode and manual output |
| `Reset` | Input | Restart the controller and clear errors |
| `ModeActivate`, `Mode` | Input / In-Out | Request a mode change (a rising edge on `ModeActivate` activates the mode stored in `Mode`) |
| `Output` | Output | Output as REAL (percent) |
| `Output_PER` | Output | Output as an analog peripheral value |
| `Output_PWM` | Output | Output as a pulse-width-modulated BOOL |
| `State` | Output | Current operating state |
| `Error`, `ErrorBits` | Output | Error indicator and error detail bits |

Only one input form and one output form is used at a time, selected in the block configuration (basic settings and input/output configuration).

#### Modes and States

Typical `Mode` and `State` values are 0 Inactive, 1 Pretuning, 2 Fine tuning, 3 Automatic, 4 Manual. PID_Compact also has a state in which it substitutes an output value under error monitoring. This occurs when errors such as an invalid `Input_PER` value arise in automatic mode, and the block can return to the saved mode afterward when recovery is enabled. `Mode` defaults to Manual (4) in the V2 documentation [version-dependent].

#### Tuning Workflow

1. Configure basic settings (controller type and units), PV scaling, and the output range.
2. Open the commissioning editor and run pretuning to estimate initial parameters. Pretuning needs a measurable PV change.
3. Run fine tuning to refine the parameters. Fine tuning produces a constant, limited oscillation of the process value and optimizes the parameters from it.
4. Upload the tuned parameters to the project so they are not lost on reload.

#### Execution Requirement

PID_Compact must be called in a **cyclic interrupt OB** (for example, OB30) with a fixed period, not in the main cycle OB, because it relies on a consistent sample time.

**Example**



```
// OB30 - cyclic interrupt, 100 ms
"PID_Compact_1"(Setpoint     := "Tank_Temp_SP",
                Input_PER    := "Temp_AI_Raw",
                ManualEnable := "HMI_ManualEnable",
                ManualValue  := "HMI_ManualValue",
                Reset        := "HMI_Reset",
                ModeActivate := "HMI_ModeActivate",   // rising edge applies Mode
                Mode         := "PID_ModeRequest",    // 3 = Automatic
                Output_PER   => "Valve_AO_Raw",
                State        => "PID_State",
                Error        => "PID_Error",
                ErrorBits    => "PID_ErrorBits");
```

**Output**

After tuning is complete, `PID_ModeRequest` is 3, and a rising edge occurs on `HMI_ModeActivate`, then `PID_State` reports 3 (Automatic) and `Valve_AO_Raw` follows the controller output scaled to the configured analog output range. If the analog input reports an invalid value, `PID_Error` is set, `PID_ErrorBits` identifies the cause, and the block applies its configured error response. Behavior varies by block version and CPU firmware.

### Vendor Reference: Schneider Electric

#### Control Expert (formerly Unity Pro): Control Block Library

The Control Block Library contains PID-family blocks such as PIDFF (PID with feedforward). These are elementary function blocks (EFBs) used in ladder, function block diagram, or structured text, with AUTO and manual selection and tuning exposed as block inputs or parameter structures. Schneider's support FAQ states that the Control Expert PID blocks have no on/off control setting. For on/off or time-proportioning output, connect the PID output to a PWM function block.

#### EcoStruxure Machine Expert: Toolbox Library

The Machine Expert Toolbox library provides `FB_P`, `FB_PI`, `FB_PID`, and `FB_PI_PID` (a cascaded PI/PID control loop), alongside 2-point and 3-point controllers. The cascaded block exposes inner-loop manual and hold inputs and a parameter structure for the inner loop's control parameters. A separate TwidoEmulationSupport library offers a Twido-compatible `FB_PID` that works on integer-scaled values and provides a PWM output. In that block, the sampling period is the cycle time of the task that executes it, and the PWM period must be a multiple of that sample time.

**Key Points**

- Schneider platforms differ between product lines (Control Expert for Modicon M340/M580, Machine Expert for M2xx and similar). Confirm which library applies to the target controller.
- Block names, input pins, and parameter structures vary by library version [Unverified: pin-level details should be confirmed in the library guide for the installed version].

### Vendor Reference: Mitsubishi Electric

Mitsubishi platforms provide PID as dedicated instructions rather than as function blocks in many families.

| Family | Typical PID Support |
| --- | --- |
| MELSEC FX series | A single `PID` instruction with a setpoint operand, a process value operand, a parameter-block start device, and an output device. The parameter block holds sampling time, action-direction and alarm flags, filter constant, proportional gain, integral time, derivative gain, and derivative time, with optional autotuning flags. |
| MELSEC Q / iQ-R series | A PID instruction set (`PIDINIT`, `PIDCONT`, `PIDRUN`, `PIDSTOP`, `PIDPRMW`) operating on per-loop data areas. It initializes a loop, executes it periodically, runs and stops loops, and changes parameters. |

Because the parameter block is a register array, the programmer must respect the documented register layout and the time-unit multipliers of the model. For example, integral and derivative times may be expressed in 100 ms or 10 ms units on some FX-family models [Unverified: confirm in the programming manual for the specific CPU]. The sampling time must be set consistently with how often the instruction executes.

### Vendor Reference: Omron

#### CS/CJ/CP Series (CX-Programmer)

The `PIDAT(191)` instruction executes target-value-filtered PID control with two degrees of freedom and includes an autotuning function. It uses a block of control words for parameters. Autotuning uses the limit-cycle method: the instruction forces the manipulated variable between its maximum and minimum while observing the process response. The setpoint, process value, and output are specified as instruction operands.

#### NJ/NX Series (Sysmac Studio)

Sysmac Studio provides PID function block instructions with autotuning for the NJ/NX family, working with REAL-typed process values and manipulated variables. A data-type mismatch between an analog module's value and the block's REAL input is a common commissioning error [Unverified: variable names and options vary by Sysmac Studio version].

### Vendor Reference: CODESYS-Based and Beckhoff Platforms

#### CODESYS Util Library

CODESYS-based controllers (many OEM PLCs) typically expose `PID` and `PID_FIXCYCLE` in the Util library. `PID` uses the dependent form with gain `KP`, reset time `TN`, and rate time `TV`, with times expressed in milliseconds. `PID_FIXCYCLE` takes a fixed cycle-time input for use in periodic tasks. The block provides output limits (`Y_MIN`, `Y_MAX`), a manual mode with `Y_MANUAL`, an output offset `Y_OFFSET`, a `RESET` input, and a limits-active indication.

**Example**

Tuning of $K_c = 2$, $T_i = 30\ \text{s}$, $T_d = 5\ \text{s}$, entered in milliseconds:



```
fbPID(ACTUAL    := rPV,
      SET_POINT := rSP,
      KP        := 2.0,
      TN        := 30000,    // ms
      TV        := 5000,     // ms
      Y_MANUAL  := rManualCV,
      Y_OFFSET  := 0.0,
      Y_MIN     := 0.0,
      Y_MAX     := 100.0,
      MANUAL    := bManual,
      RESET     := bReset);

rCV := fbPID.Y;
```

**Output**

`rCV` follows the PID output, clamped to 0.0 to 100.0. When `bManual` is TRUE, the output follows `rManualCV`. Because the time inputs are in milliseconds, entering seconds-based values (for example, `TN := 30`) would make the integral action 1000 times too fast.

#### Beckhoff TwinCAT

The TwinCAT Controller Toolbox provides PID function blocks such as `FB_CTRL_PID`, driven by a parameter structure that holds controller cycle time, task cycle time, proportional gain, time constants for integral, derivative, and derivative filter, plus output limits and an operating-mode input [Unverified: structure member names and mode enumerations vary by library version].

**Key Points**

- Library-based platforms usually require the programmer to supply or confirm the cycle time. A fixed-cycle block in a task with a different period produces mis-scaled integral and derivative action.
- Time units differ across platforms (milliseconds in CODESYS Util, seconds in Siemens, minutes in Rockwell PIDE). Unit mistakes are the most common porting error.

### Cross-Vendor Comparison

| Feature | Rockwell PIDE | Siemens PID_Compact | CODESYS Util PID | Schneider Machine Expert FB_PID |
| --- | --- | --- | --- | --- |
| Algorithm form | Velocity; dependent or independent selectable | PID-T1 with weighting (b, c) | Dependent (KP, TN, TV) | Library-specific [verify per version] |
| Time units | Minutes (min/repeat or 1/min) | Seconds | Milliseconds | Library-specific |
| Gain basis | Error in percent of span | Process units via configured scaling | Process units | Library-specific |
| Derivative handling | On PV by default; optional smoothing | Filter with delay coefficient; derivative weighting | Filtered derivative [verify] | Library-specific |
| Execution timing | Periodic, oversample, or real-time-sampling modes | Called from a cyclic OB with fixed period | Fixed-cycle variant takes explicit cycle input | Task cycle time |
| Anti-windup | Windup in/out flags; velocity form | Integral freeze at limits [verify for version] | Limit-active indication [verify] | Library-specific |
| Autotune | Open-loop autotuner (FBD only, activation key) | Pretuning and fine tuning built in | Not part of Util PID | Not part of FB_PID [verify] |
| Cascade/ratio | Built-in with windup and init wiring | Via configuration and external wiring | External wiring | FB_PI_PID cascaded block |

### Converting Tuning Values Between Platforms

Start from a baseline tuning expressed as $K_c$, $T_i$, $T_d$ in the dependent (ISA) form, and convert:

$$K_i = \frac{K_c}{T_i},\qquad K_d = K_c\,T_d,\qquad PB\,[\%] = \frac{100}{K_c}$$

**Example**

Baseline: $K_c = 2$, $T_i = 30\ \text{s}$, $T_d = 5\ \text{s}$.

| Platform / Setting | Entered Values |
| --- | --- |
| Rockwell PIDE, dependent | `PGain` = 2.0, `IGain` = 0.5 (min/repeat), `DGain` = 0.0833 (min) |
| Rockwell PIDE, independent | `PGain` = 2.0, `IGain` = 4.0 (1/min), `DGain` = 0.1667 (min) |
| Siemens PID_Compact | `Gain` = 2.0, `TI` = 30.0 s, `TD` = 5.0 s |
| CODESYS Util PID | `KP` = 2.0, `TN` = 30000 ms, `TV` = 5000 ms |
| Proportional band display | 50 % |

The independent Rockwell values follow from $K_i = 2/0.5\ \text{min} = 4\ \text{min}^{-1}$ and $K_d = 2 \times 0.0833\ \text{min} \approx 0.1667\ \text{min}$.

**Output**

All rows should produce the same nominal controller if the other behaviors match: derivative filtering, setpoint weighting, sample time, and scaling. In practice, small differences in these behaviors mean the converted tuning is a starting point and must be re-verified on the process [Inference: exact equivalence is not guaranteed across vendors].

### Implementation Guidance

#### Execution Placement

- Put every time-based PID block in a periodic task or cyclic interrupt whose period matches the block's configured or assumed sample time.
- Group loops of similar speed in the same task. Run fast loops (flow, pressure) at shorter periods than slow loops (temperature, level).
- In cascade, run the secondary loop at least as fast as, and preferably faster than, the primary loop, and execute the primary first within the same task so the new setpoint is used in the same cycle.

#### Wiring Initialization and Fault Signals

- Connect the analog output module's readback and hold status to the block's initialization inputs, where available, so startup and mode transfers are bumpless.
- Connect the analog input's fault status to the PV fault input so the loop does not integrate on a broken signal.
- Decide the fail-safe action for each loop (hold last output, drive to a safe value, or force manual) and implement it explicitly through override or substitute-output features.

#### Parameter Management and HMI Integration

- Keep tuning in retentive memory or load it from recipes, and record the units of every parameter.
- Expose only the parameters operators need (SP, mode, manual output) and protect gains and limits with access levels.
- Where the platform offers standard faceplates or wrapper objects for PID blocks, use them so mode requests, alarms, and trends follow a consistent interface.

### Troubleshooting Reference

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Output saturates immediately | Wrong control action (direct vs reverse), wrong PV scaling, PV fault | Verify action direction, PV range, PV health signal |
| Loop oscillates after porting from another platform | Gain-unit mismatch (seconds vs minutes vs milliseconds), different equation form | Recompute gains using the conversion formulas |
| Integral action far too slow or fast | Time unit error, sample time mismatch | Compare the configured and actual task period |
| Output jumps on mode change | Missing initialization or tracking wiring, no readback | Wire output readback and hold status to init inputs |
| Large overshoot after long saturation | Windup, weak anti-windup, cascade without windup signals | Use block anti-windup features and cascade windup flags |
| Noisy output | Derivative on error, no filter, noisy PV | Enable derivative on measurement and smoothing; filter PV |
| Block does nothing | Block not enabled, mode inactive or manual, not called each cycle | Check mode, enable, and call placement |
| Setpoint step causes output spike | Derivative on error, proportional on error with high gain | Use derivative on measurement or setpoint weighting |
| Simulation behaves differently than hardware | Simulator may not execute technology objects or timing identically | Test timing-dependent blocks on real hardware or a supported simulator [version-dependent] |

### Commissioning Checklist

1. Confirm instrument ranges and engineering units, and configure PV and CV scaling in the block.
2. Set the action direction (direct or reverse) from the process and actuator behavior.
3. Place the block in a periodic task or cyclic interrupt and confirm the real execution period.
4. Wire PV fault, output fault, readback, and hold signals into the block.
5. Start in manual mode and verify the output drives the actuator correctly across its range.
6. Enter conservative initial gains using the correct units for the platform.
7. Perform a bumpless transfer test (manual to auto and back).
8. Perform a setpoint step test and a disturbance test, then adjust the tuning.
9. Verify limits, rate limits, and anti-windup by forcing saturation.
10. Verify fault behavior by simulating PV loss and output module faults.
11. Save the tuning and document units, task period, and block version.

### When to Use a Custom PID Instead

Vendor blocks are preferred in most cases. Consider a custom implementation (or a different library) when the platform block lacks a required feature (for example, gain scheduling, custom anti-windup, or a specific discretization), when the same algorithm must behave identically across multiple vendor platforms, or when a validated, auditable algorithm is required. A custom implementation shifts responsibility for testing, timing, and maintenance to the programmer.

**Conclusion**

Vendor PID instructions and function blocks provide a tested foundation for loop control, but they are not interchangeable. The practical skills are reading the block's equation form and units, matching the sample time to the execution model, wiring initialization and fault signals correctly, and verifying anti-windup, bumpless transfer, and fail-safe behavior on the real system. Tuning values must be converted deliberately when moving between platforms, and block behavior should be checked against the documentation for the exact version installed.

**Related Topics**

- PID tuning methods (Ziegler-Nichols, Cohen-Coon, lambda/IMC tuning)
- Open-loop and relay autotuning principles
- Anti-windup and bumpless transfer techniques
- Cascade, ratio, feedforward, and override control strategies
- Gain scheduling and adaptive control
- Control valve characterization and actuator nonlinearity
- Time-proportioning (PWM) output control for heaters and on/off actuators
- Sample time selection and task scheduling for control loops
- Custom PID function block design in structured text
- HMI faceplates and alarm design for PID loops