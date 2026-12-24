## Totalization and Integration

### Overview

**Integration** is the numerical accumulation of a continuously measured rate over time. **Totalization** is its most common industrial form: converting an instantaneous flow rate (or power, speed, or other rate signal) into a running quantity such as volume, mass, energy, or distance. A PLC cannot integrate in continuous time, so it approximates the integral by summing small increments once per execution cycle.

Typical applications:

| Rate Signal | Totalized Quantity | Typical Use |
| --- | --- | --- |
| Volumetric flow (m³/h, L/min, GPM) | Volume | Batching, water metering, chemical dosing |
| Mass flow (kg/h) | Mass | Recipe control, mass balance |
| Power (kW) | Energy (kWh) | Energy monitoring, sub-metering |
| Thermal power | Heat energy (BTU, MJ) | Boiler and chiller performance |
| Belt-scale rate (t/h) | Tonnage | Bulk material handling |
| Boolean run status | Runtime (hours) | Maintenance scheduling |

### Mathematical Foundation

The continuous relationship between a rate $Q(t)$ and its accumulated total $V(t)$ is:

$$V(t) = V_0 + \int_{0}^{t} Q(\tau)\,d\tau$$

In a PLC, the rate is sampled every $\Delta t_k$ seconds, so the integral becomes a running sum:

$$V_k = V_{k-1} + \Delta V_k$$

The increment $\Delta V_k$ depends on the integration method. Let $\tau_b$ be the number of seconds in the rate's time base (60 for per-minute, 3600 for per-hour, 86400 for per-day).

**Rectangular (Euler) integration** uses a single sample:

$$\Delta V_k = Q_k \cdot \frac{\Delta t_k}{\tau_b}$$

**Trapezoidal integration** averages the current and previous samples:

$$\Delta V_k = \frac{Q_k + Q_{k-1}}{2} \cdot \frac{\Delta t_k}{\tau_b}$$

| Method | Local Error per Step | Global Error Order | Notes |
| --- | --- | --- | --- |
| Rectangular (left/right) | $O(\Delta t^2)$ | $O(\Delta t)$ | Simplest; biased when the rate is trending |
| Trapezoidal | $O(\Delta t^3)$ | $O(\Delta t^2)$ | Common best practice; exact for linear ramps |
| Simpson's rule | $O(\Delta t^5)$ | $O(\Delta t^4)$ | Needs an even number of intervals; rarely used in PLCs |

For typical PLC periodic tasks (10 ms to 1 s) and process signals that change slowly relative to the sample period, the difference between rectangular and trapezoidal integration is small. Trapezoidal integration is still inexpensive and removes the systematic trend bias.

(svg_diagram) The figure below compares both methods on the same sampled signal.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img" font-family="sans-serif">
<title>Rectangular vs Trapezoidal Integration (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Rectangular vs Trapezoidal Integration (svg_diagram)</text>
<line x1="80" y1="260" x2="600" y2="260" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="50" stroke="currentColor" stroke-width="2" />
<polygon points="80,260 80,240 200,160 320,110 440,100 560,150 560,260" fill="#4a90d9" fill-opacity="0.25" stroke="none" />
<rect x="80" y="240" width="120" height="20" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<rect x="200" y="160" width="120" height="100" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<rect x="320" y="110" width="120" height="150" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<rect x="440" y="100" width="120" height="160" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6 4" />
<polyline points="80,240 200,160 320,110 440,100 560,150" fill="none" stroke="#2a6fb5" stroke-width="3" />
<circle cx="80" cy="240" r="5" fill="#2a6fb5" />
<circle cx="200" cy="160" r="5" fill="#2a6fb5" />
<circle cx="320" cy="110" r="5" fill="#2a6fb5" />
<circle cx="440" cy="100" r="5" fill="#2a6fb5" />
<circle cx="560" cy="150" r="5" fill="#2a6fb5" />
<text x="80" y="280" text-anchor="middle" font-size="12" fill="currentColor">t0</text>
<text x="200" y="280" text-anchor="middle" font-size="12" fill="currentColor">t1</text>
<text x="320" y="280" text-anchor="middle" font-size="12" fill="currentColor">t2</text>
<text x="440" y="280" text-anchor="middle" font-size="12" fill="currentColor">t3</text>
<text x="560" y="280" text-anchor="middle" font-size="12" fill="currentColor">t4</text>
<text x="340" y="298" text-anchor="middle" font-size="12" fill="currentColor">Time (one sample every scan or task period)</text>
<text x="60" y="55" text-anchor="end" font-size="12" fill="currentColor">Q</text>
<rect x="110" y="312" width="18" height="12" fill="#4a90d9" fill-opacity="0.25" stroke="#2a6fb5" />
<text x="134" y="323" font-size="12" fill="currentColor">Trapezoidal area</text>
<rect x="290" y="312" width="18" height="12" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="4 3" />
<text x="314" y="323" font-size="12" fill="currentColor">Rectangular (previous-sample) area</text>
</svg>

### Signal Sources

A totalizer can be fed from three kinds of source:

| Source | Description | Accuracy Considerations |
| --- | --- | --- |
| Analog rate (4–20 mA, 0–10 V) | The PLC scales the signal to engineering units, then integrates it | Limited by transmitter accuracy, ADC resolution, scaling, and timing |
| Pulse / frequency (turbine, vortex, magnetic meters, kWh pulse outputs) | The PLC counts pulses with a high-speed counter (HSC) | The count is exact; only the K-factor limits accuracy |
| Device-resident totalizer (fieldbus or Modbus register) | The instrument keeps its own cumulative total, which the PLC reads | Best for custody transfer; the PLC computes deltas to handle resets and rollover |

Analog integration is the most general approach, because the signal arrives already as a rate. Pulse counting is preferred when the instrument offers it and absolute accuracy matters.

### Signal Path

Raw ADC counts pass through the stages below before reaching the totalizer.

```mermaid
flowchart TD
    A["Raw ADC counts"] --> B["Fault check: wire break, under-range, over-range"]
    B --> C["Linear scaling to engineering rate"]
    C --> D["Optional filtering or density/temperature compensation"]
    D --> E["Low-flow cutoff"]
    E --> F["Time-base conversion: rate x dt / time base"]
    F --> G["Integration method: rectangular or trapezoidal"]
    G --> H["Accumulator: LREAL or dual register"]
    H --> I{"Reset or preset event?"}
    I -->|"Reset edge"| J["Clear batch total"]
    I -->|"Preset reached"| K["Set done bit / close valve"]
    H --> L["Retentive storage, HMI, SCADA"]
```

### Scaling Refresher

**Linear scaling** converts raw ADC counts to an engineering value using two reference points:

$$Q = Q_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}} \cdot (Q_{max} - Q_{min})$$

Many Siemens analog input modules map 4–20 mA to 0–27648 counts. Other platforms use different count ranges, so always use the values from the module documentation.

**Example:** A flow transmitter spans 0–500 m³/h over 4–20 mA, and the module reports 18000 counts (range 0–27648).

$$Q = \frac{18000}{27648} \cdot 500 \approx 325.52\ \text{m}^3/\text{h}$$

With a 100 ms periodic task, the volume added per execution is:

$$\Delta V = 325.52 \cdot \frac{0.1}{3600} \approx 0.009042\ \text{m}^3 \approx 9.04\ \text{L}$$

At a constant 325.52 m³/h, this accumulates to exactly 325.52 m³ after one hour.

### Numerical Method Comparison

**Example:** A flow ramps linearly from 0 to 180 L/min, sampled once per second at $t = 0, 1, 2, 3$ s. The exact integral is $\tfrac{1}{2} \cdot 180 \cdot \tfrac{3}{60} = 4.5$ L.

| Method | Calculation | Result | Error |
| --- | --- | --- | --- |
| Rectangular, previous sample | $(0 + 60 + 120)/60$ | 3.0 L | −1.5 L (−33%) |
| Rectangular, current sample | $(60 + 120 + 180)/60$ | 6.0 L | +1.5 L (+33%) |
| Trapezoidal | $(0.5) + (1.5) + (2.5)$ | 4.5 L | 0 L |

Rectangular integration under-reads or over-reads in proportion to how fast the rate is trending. Trapezoidal integration is exact for linear segments.

### Timing: Choosing Δt

The accuracy of an analog totalizer depends directly on how well $\Delta t$ is known. Three strategies are used:

| Strategy | Description | Remarks |
| --- | --- | --- |
| Fixed periodic task | Run the totalizer in a periodic task or cyclic interrupt and use the configured period as $\Delta t$ | Deterministic; recommended where available |
| Measured $\Delta t$ | Subtract a free-running system timer value from the previous one | Handles jitter, but you must handle timer rollover and implausible values |
| Hardware-timed | Use HSC gate times or timestamped inputs | Highest accuracy for pulse-based rates |

**Example:** If the free-running scan averages 12 ms but the logic assumes 10 ms, every increment is 16.7% too small. A free-running scan time also varies with program branching and communications load, so it makes a poor fixed time base.

Practical guidelines (exact mechanisms vary by vendor and platform):

- Place the totalizer in a periodic task (for example, a cyclic interrupt organization block or a periodic task) and use its configured period.
- Skip the integration step on the first execution after startup or mode change, because no valid previous sample exists.
- Reject implausible $\Delta t$ values (for example, after a program download or a task overrun) with a maximum-$\Delta t$ guard.
- Keep the analog input update rate at least as fast as the totalizer execution rate. Integrating the same stale sample repeatedly is harmless for a constant signal, but it can add jitter-related error on a changing one.

### Numeric Precision

Precision loss is one of the most common causes of totalizer errors. A 32-bit IEEE 754 `REAL` has a 24-bit significand and represents integers exactly only up to $2^{24} = 16{,}777{,}216$. For a value in $[2^e, 2^{e+1})$, the spacing between representable numbers is:

$$\text{ulp} = 2^{e-23}$$

Once a running total is large, a small per-scan increment can be rounded away completely. The table assumes IEEE 754 single precision with round-to-nearest, which most PLC platforms follow, but verify on your target.

**Example:** A 100 L/min flow with a 10 ms task gives $\Delta V = 100 \cdot 0.01/60 \approx 0.01667$ L per execution, added to a `REAL` total.

| Total (L) | ulp | Effect on a 0.01667 L Increment |
| --- | --- | --- |
| 16,384 | 0.00195 | Added with small rounding error |
| 131,072 | 0.015625 | Rounded to 1 ulp (0.015625), about −6% error |
| 262,144 | 0.03125 | Rounded to 1 ulp (0.03125), about +87% error |
| 524,288 and above | 0.0625 | Rounds to zero, so the total stops increasing |

**Remedies:**

1. **Use `LREAL` (64-bit)** for the accumulator. Its 53-bit significand keeps increments of this size meaningful up to very large totals.
2. **Use dual registers**: a whole-number part (integer type) plus a fractional remainder (`REAL`). Whenever the remainder reaches 1.0 or more, transfer the whole units to the integer register.
3. **Use integer accumulation in scaled units** (for example, milliliters in a `LINT`), carrying the sub-unit remainder forward each scan.
4. **Count pulses as integers** and convert to engineering units only for display.

Integer rollover must also be planned for. A `DINT` holding milliliters rolls over at 2,147,483,647 mL (about 2,147 m³), which at 500 m³/h takes only about 4.3 hours. Use a 64-bit type or split the total into multiple registers.

### Offset Drift, Low-Flow Cutoff, and Fault Handling

Integration accumulates every error in the rate signal. A small zero offset becomes a large total over time.

**Example:** A 0.1% span zero error on a 0–500 m³/h transmitter is 0.5 m³/h. Over a day this adds $0.5 \cdot 24 = 12$ m³ of phantom volume while the pipe is empty or flow is stopped.

Mitigations:

- **Low-flow cutoff (dropout):** Treat the rate as zero when it is below a threshold (commonly a small percentage of span; choose based on the instrument specification). Use hysteresis if the signal hovers around the threshold.
- **Bad-quality handling:** If the input is under-range (wire break), over-range, or flagged faulty, define a policy. Common options are to stop accumulating and set a quality flag, to hold the last good rate for a limited time, or to substitute a configured value. The choice is process-specific. Totals accumulated under a substituted value should be flagged as estimated.
- **Zero calibration:** Verify the transmitter zero with the process at a known no-flow condition.
- **Filtering:** A first-order filter on the rate has unity gain at steady state, so it does not change the long-term total. It can suppress noise before the cutoff stage, but excessive filtering delays the response, which matters in short batches.
- **Reverse flow:** If the meter is bidirectional, either clamp negative rates to zero (forward total only) or maintain separate forward and reverse totals, with a net total equal to forward minus reverse.

### Pulse-Based Totalization

Pulse flowmeters emit a number of pulses proportional to the quantity passed. The **K-factor** is the number of pulses per engineering unit:

$$V = \frac{N}{K} \qquad Q = \frac{f}{K}$$

where $N$ is the pulse count and $f$ is the pulse frequency.

**Example:** A turbine meter has $K = 20$ pulses/L. A count of 1,234,567 pulses gives $V = 1{,}234{,}567/20 = 61{,}728.35$ L. At 100 L/min (1.667 L/s), the frequency is $f = 20 \cdot 1.667 \approx 33.3$ Hz.

Key points:

- Use a **high-speed counter (HSC)** input or a counter module, because pulses may arrive faster than the scan can see them.
- Accumulate **integer pulses**, not floating-point volume. This keeps the total exact, and engineering units are derived by division only for display.
- Handle counter rollover by computing deltas between reads, using modular arithmetic on the counter width.
- A rate computed from pulses over a short gate time has coarse resolution at low flow. With a 100 ms window and $K = 20$, one pulse equals 0.05 L, so the rate resolution is 0.05 L / 0.1 s = 0.5 L/s (30 L/min) per pulse. The total remains exact even when the rate display is coarse.
- Changing the K-factor after accumulation changes the meaning of the stored pulse count. If K may be adjusted in service, accumulate in engineering units or archive totals before the change.

### Implementation in Structured Text

The IEC 61131-3 standard does not define a standard totalizer block, and vendor libraries vary. For example, some platforms provide an integral block in a utility library, and Rockwell Logix 5000 includes a Totalizer (TOT) instruction in Function Block Diagram. Verify the exact behavior in your platform documentation. The following portable implementation uses an `LREAL` accumulator and trapezoidal integration.

**Example: Analog totalizer function block**

```iecst
FUNCTION_BLOCK FB_Totalizer
VAR_INPUT
    bEnable      : BOOL;            // Accumulate while TRUE
    bReset       : BOOL;            // Rising edge clears the total
    rRate        : REAL;            // Rate in engineering units per time base
    rTimeBase_s  : REAL := 60.0;    // Seconds per rate unit time (60 = per minute)
    rDt_s        : REAL;            // Elapsed seconds since last execution
    rMaxDt_s     : REAL := 1.0;     // Reject implausibly large time steps
    rLowCut      : REAL := 0.0;     // Rates below this are treated as zero
    bSignalGood  : BOOL := TRUE;    // Input quality
    bTrapezoid   : BOOL := TRUE;    // FALSE = rectangular
    rPreset      : REAL := 0.0;     // 0 = no preset
END_VAR
VAR_OUTPUT
    lrTotal        : LREAL;
    bPresetReached : BOOL;
    bStepRejected  : BOOL;          // TRUE when dt was invalid this cycle
END_VAR
VAR
    rRateUsed   : REAL;
    rRatePrev   : REAL;
    bResetPrev  : BOOL;
    bPrimed     : BOOL;             // FALSE until a valid previous sample exists
    lrIncrement : LREAL;
END_VAR

// --- Reset on rising edge ---
IF bReset AND NOT bResetPrev THEN
    lrTotal := 0.0;
    bPresetReached := FALSE;
END_IF;
bResetPrev := bReset;

// --- Qualify the rate ---
IF (NOT bSignalGood) OR (rRate < rLowCut) THEN
    rRateUsed := 0.0;
ELSE
    rRateUsed := rRate;
END_IF;

// --- Integrate ---
bStepRejected := FALSE;
IF bEnable THEN
    IF bPrimed AND (rDt_s > 0.0) AND (rDt_s <= rMaxDt_s) AND (rTimeBase_s > 0.0) THEN
        IF bTrapezoid THEN
            lrIncrement := (REAL_TO_LREAL(rRateUsed) + REAL_TO_LREAL(rRatePrev)) * 0.5
                           * REAL_TO_LREAL(rDt_s) / REAL_TO_LREAL(rTimeBase_s);
        ELSE
            lrIncrement := REAL_TO_LREAL(rRateUsed)
                           * REAL_TO_LREAL(rDt_s) / REAL_TO_LREAL(rTimeBase_s);
        END_IF;
        lrTotal := lrTotal + lrIncrement;
    ELSIF bPrimed THEN
        bStepRejected := TRUE;
    END_IF;
    rRatePrev := rRateUsed;
    bPrimed := TRUE;
ELSE
    bPrimed := FALSE;   // Re-prime after being disabled
END_IF;

// --- Preset comparison ---
bPresetReached := (rPreset > 0.0) AND (lrTotal >= REAL_TO_LREAL(rPreset));
```

**Example: Instantiation in a 100 ms periodic task**

```iecst
// Scaled rate in m3/h (Siemens-style 0..27648 counts for 4..20 mA)
rFlow_m3h := INT_TO_REAL(iRawFlow) / 27648.0 * 500.0;

fbFlowTot(
    bEnable     := bFlowTotEnable,
    bReset      := bBatchReset,
    rRate       := rFlow_m3h,
    rTimeBase_s := 3600.0,     // rate is per hour
    rDt_s       := 0.1,        // periodic task interval
    rLowCut     := 2.0,        // 2 m3/h cutoff
    bSignalGood := bFlowAIGood,
    rPreset     := rBatchTarget_m3
);
```

**Example: Pulse totalizer with counter rollover handling**

```iecst
FUNCTION_BLOCK FB_PulseTotalizer
VAR_INPUT
    udiCount : UDINT;   // Raw 32-bit HSC value
    rKFactor : REAL;    // Pulses per engineering unit (> 0)
    bReset   : BOOL;
END_VAR
VAR_OUTPUT
    ulPulses : ULINT;   // Exact accumulated pulses
    lrTotal  : LREAL;   // Engineering-unit total
END_VAR
VAR
    udiPrev    : UDINT;
    udiDelta   : UDINT;
    bInit      : BOOL;
    bResetPrev : BOOL;
END_VAR

IF NOT bInit THEN
    udiPrev := udiCount;
    bInit := TRUE;
END_IF;

IF bReset AND NOT bResetPrev THEN
    ulPulses := 0;
END_IF;
bResetPrev := bReset;

// Explicit wrap handling avoids relying on target-specific overflow behavior
IF udiCount >= udiPrev THEN
    udiDelta := udiCount - udiPrev;
ELSE
    udiDelta := (16#FFFFFFFF - udiPrev) + udiCount + 1;
END_IF;
udiPrev := udiCount;

ulPulses := ulPulses + UDINT_TO_ULINT(udiDelta);

IF rKFactor > 0.0 THEN
    lrTotal := ULINT_TO_LREAL(ulPulses) / REAL_TO_LREAL(rKFactor);
END_IF;
```

**Example: Dual-register accumulation for platforms limited to `REAL`**

```iecst
// rIncrement is the per-scan volume increment (e.g., liters)
rFrac := rFrac + rIncrement;
IF rFrac >= 1.0 THEN
    diStep  := TRUNC(rFrac);               // whole units to transfer (cast rules vary by platform)
    diWhole := diWhole + diStep;
    rFrac   := rFrac - DINT_TO_REAL(diStep);
END_IF;

// Extend range: roll whole units into a counter of billions
IF diWhole >= 1000000000 THEN
    diWhole := diWhole - 1000000000;
    diBillions := diBillions + 1;
END_IF;
```

**Example: Ladder or instruction-level equivalent**

On platforms without a high-level math syntax, the same computation is built from compute and add instructions in a periodic task:

| Rung Step | Expression |
| --- | --- |
| Compute increment | `Increment = (Rate * Dt_s) / TimeBase_s` |
| Accumulate | `Total = Total + Increment` |
| Reset | On a one-shot of the reset input, `Total = 0` |
| Preset | Compare `Total >= Preset` and set a done bit |

**Output:** Simulated constant input of 60 L/min for 10 minutes at a 100 ms task period, with an `LREAL` accumulator:

| Quantity | Value |
| --- | --- |
| Increment per execution | $60 \cdot 0.1/60 = 0.1$ L |
| Executions in 10 min | 6000 |
| Expected total | 600.0 L |
| Observed total (ideal arithmetic) | 600.0 L (floating-point rounding is negligible at this magnitude with `LREAL`) |

### Batch Control and Presets

Batching uses a resettable totalizer with a target (preset). The sequence below is a typical pattern:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Armed: Start request, reset batch total, load preset
    Armed --> Filling: Open valve and pump
    Filling --> Closing: Total reaches Preset minus PreAct
    Closing --> Complete: Valve confirmed closed
    Filling --> Fault: Bad signal or no-flow timeout
    Complete --> Idle: Operator acknowledge, record final total
    Fault --> Idle: Operator reset
```

**Pre-act (in-flight compensation):** Material continues to flow while the valve closes. To avoid overfilling, close the valve before the total reaches the target:

$$\text{Close when } V \ge V_{preset} - V_{preact}$$

A first estimate is $V_{preact} \approx Q \cdot t_{close}/2$ for a roughly linear valve closure, though actual valve and line dynamics vary. Many systems learn the pre-act by adjusting it after each batch using the observed overshoot or undershoot, with a damping factor to avoid oscillation.

Additional batching practices:

- Keep **two totalizers**: a resettable batch total and a non-resettable grand total that operators cannot clear.
- Latch the final batch value before the next reset, so it can be logged.
- Use a no-flow timeout so a failed pump or empty supply tank does not leave the batch waiting indefinitely.
- Apply the reset as an edge, not a level. A level-held reset prevents accumulation.

### Retentivity, Rollover, and Resets

- **Retentive memory:** Store totals in retentive (power-fail-safe) memory so they survive power cycles. Behavior depends on the platform, such as battery-backed RAM, supercapacitor-backed memory, or explicit persistent variables.
- **Flash write endurance:** If totals are saved to flash-based storage, write periodically (for example, every minute or on a significant change) rather than every scan. Flash has a limited number of write cycles.
- **Integration gaps:** No accumulation happens while the controller is powered off or stopped. For legal or custody-transfer totals, rely on the instrument's own totalizer and reconcile with it.
- **Rollover:** Define the behavior at the register's maximum: wrap to zero, extend with a higher-order counter, or freeze and alarm. Display systems should account for it.
- **Reset access control:** Restrict reset authority (operator, supervisor) and log resets with a timestamp.
- **Restart behavior:** On startup, prime the integrator with the first valid sample before accumulating.

### Related Quantities and Applications

**Energy totalization** integrates power:

$$E_{kWh} = \int P_{kW}\,dt_h$$

With power in kW and $\Delta t$ in seconds, each increment is $P \cdot \Delta t / 3600$ kWh.

**Thermal energy** uses a compensated rate:

$$\dot{Q} = \dot{m}\,c_p\,(T_{supply} - T_{return})$$

The PLC computes this rate from mass flow and two temperature measurements, then integrates it.

**Compensated flow:** For gas and steam, apply pressure and temperature (or density) compensation to produce mass or standard volumetric flow, then integrate. Compensate first and integrate second, because totalizing uncompensated flow and compensating afterward gives incorrect results when conditions vary.

**Inventory estimation:** A tank's volume can be estimated by integrating net flow:

$$V_{tank}(t) = V_0 + \int \left(Q_{in} - Q_{out}\right) dt$$

Because integration accumulates error, this estimate should be periodically reconciled against a level measurement.

**Runtime and event totals:** The same pattern applies to non-analog quantities. A runtime meter adds $\Delta t$ whenever a status bit is TRUE, and an event counter adds 1 on each rising edge.

**Integral action in PID control:** A PID controller's integral term also accumulates over time, with $u_I = \frac{K_p}{T_i}\int e\,d\tau$. The purpose and design considerations differ. A totalizer is a passive accumulator of a measured quantity, while the PID integral is a control state that needs anti-windup limiting (clamping or back-calculation) so it does not grow without bound while the output is saturated.

### Accuracy Budget

For independent random contributions, a common estimate of total accumulated uncertainty combines the components by root-sum-square:

$$\epsilon_V \approx \sqrt{\epsilon_{sensor}^2 + \epsilon_{ADC}^2 + \epsilon_{scale}^2 + \epsilon_{time}^2}$$

Systematic errors, such as a constant zero offset or a wrong timing assumption, add directly and do not average out.

| Error Source | Typical Contribution | Mitigation |
| --- | --- | --- |
| Transmitter accuracy and zero drift | Often the dominant term | Calibrate; apply low-flow cutoff |
| ADC resolution | Small for 16-bit modules (1 count ≈ 0.0036% of 27648 span) | Choose adequate module |
| Scaling parameters | Systematic if wrong | Verify span and units at commissioning |
| Time base ($\Delta t$) error | Proportional to timing error (for example, 20% if scan time is mis-assumed) | Use a periodic task |
| Numeric truncation | Can freeze the total entirely | Use `LREAL`, integers, or dual registers |
| Rate method (rectangular) | Bias on trending signals | Use trapezoidal integration |
| Signal faults and substitution | Depends on duration | Flag estimated totals |

### Commissioning and Validation Checklist

1. Verify the engineering range, units, and time base (per second, minute, or hour) of the rate signal.
2. Simulate a constant input and compare the total to the hand calculation. For example, 60 L/min for 10 min must give 600 L.
3. Simulate a ramp and confirm trapezoidal results against the analytic integral.
4. Run the totalizer for an extended period (hours) and watch for freezing, drift, or step errors from `REAL` precision limits.
5. Confirm the periodic task period and check the task's overrun and jitter statistics.
6. Test reset, preset, and disable behavior, including the edge-triggered reset.
7. Test power cycle, mode change (STOP/RUN), and download: confirm the retained total and that the first sample is handled correctly.
8. Force signal faults (wire break, over-range) and confirm the configured policy.
9. Compare totals against an independent reference, such as a tank level change, a weigh scale, a proving run, or the instrument's own totalizer.

### Common Pitfalls

| Pitfall | Consequence | Correction |
| --- | --- | --- |
| Using a free-running scan time as $\Delta t$ | Volume error proportional to scan-time mismatch | Use a fixed periodic task |
| `REAL` accumulator for a long-lived total | Increments rounded away and the total stalls | Use `LREAL`, integers, or dual registers |
| No low-flow cutoff | Zero offset accumulates phantom volume | Apply a cutoff with hysteresis |
| Rate and time-base units mismatched | Totals wrong by a factor of 60 or 3600 | Document and validate the time base |
| Level-held reset | Total cannot accumulate | Use a rising-edge reset |
| Non-retentive total | Total lost on power cycle | Use retentive or persistent storage |
| Integrating on the first execution after startup | Large spurious increment | Prime with the first sample, and guard against a large $\Delta t$ |
| Changing K-factor retroactively | Stored pulse count changes meaning | Archive or accumulate in engineering units |
| Ignoring counter rollover | Large negative or erroneous jumps | Use delta computation with wrap handling |
| Totalizing before compensation | Errors from pressure or temperature variation | Compensate first, then integrate |

Behavior of numeric types, overflow, retention, and task timing varies by platform, firmware version, and configuration, so verify these details against the documentation for your controller.

**Key Points**

- Totalization is the discrete-time summation $V_k = V_{k-1} + \Delta V_k$ of a sampled rate, with $\Delta V_k$ depending on the rate, the time base, and $\Delta t$.
- Trapezoidal integration is exact for linear ramps and removes the trend bias of rectangular integration at little extra cost.
- A reliable and known $\Delta t$, normally from a fixed periodic task, is essential for accuracy.
- `REAL` accumulators stall once a total is large relative to the per-scan increment. Use `LREAL`, integer scaled units, integer pulse counts, or dual registers.
- Low-flow cutoff, quality handling, and zero calibration prevent offset drift from becoming phantom volume.
- Pulse totalization with a high-speed counter is exact; only the K-factor limits accuracy.
- Batching requires edge-triggered resets, preset comparison, pre-act compensation, and a separate non-resettable grand total.
- Retentivity, rollover handling, and reset authority must be designed deliberately.

**Conclusion**

Totalization and integration turn a momentary rate measurement into a quantity that carries operational and financial meaning. The numerical method matters less than the supporting details: a trustworthy time base, adequate numeric precision, handling of offsets and faults, and correct persistence and reset behavior. A totalizer that applies these practices and is validated against an independent reference will remain accurate over long operating periods.

**Related Topics**

- Linear scaling and engineering unit conversion for analog inputs
- High-speed counter configuration and quadrature or frequency measurement
- Analog signal filtering (first-order, moving average) before integration
- Flow measurement technologies and their output characteristics (turbine, vortex, magnetic, Coriolis, differential pressure)
- Density, temperature, and pressure compensation for gas and steam flow
- Batch control sequencing and recipe management
- PID integral action and anti-windup strategies
- Periodic tasks, cyclic interrupts, and scan-time determinism
- Retentive memory, persistent data, and data logging
- Energy monitoring and demand calculation
- Custody transfer, legal metrology, and proving procedures