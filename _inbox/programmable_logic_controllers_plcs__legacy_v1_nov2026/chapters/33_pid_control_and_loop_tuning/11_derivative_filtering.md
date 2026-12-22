## Derivative Filtering


### Prerequisites

Derivative filtering builds on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller.
- **Standard (ideal) PID form:**

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $K_c$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time.

- **Derivative action:** a term that responds to the *rate of change* of the error (or of the PV). It anticipates where the PV is heading and adds damping.
- **Measurement noise:** small, rapid, random fluctuations on the PV signal from the sensor, wiring, electrical interference, or signal quantization (the step size of the analog-to-digital converter).
- **First-order low-pass filter:** a filter that smooths a signal with a time constant $T_f$. Slow changes pass through, and fast changes are attenuated. In the Laplace domain it is $\dfrac{1}{T_f s + 1}$.
- **Frequency response and gain:** how much a system amplifies a sinusoidal input at each frequency. A pure differentiator has a gain that grows in direct proportion to frequency.
- **Derivative kick:** a large spike in OUT caused by differentiating a step in the setpoint. Derivative on measurement avoids it by differentiating the PV only.
- **Discrete-time PID:** the form executed by a PLC at a fixed scan time $T_s$, where derivatives become differences between samples.

**Key Points**

- A pure derivative term **amplifies high-frequency noise** without limit.
- **Derivative filtering** places a low-pass filter on the derivative action so that its gain is bounded at high frequency.
- Almost every practical PID uses a filtered derivative. An unfiltered derivative is rarely acceptable on real signals.

---

### Concrete Example First

A temperature loop has $K_c = 3\ \%/°C$ and $T_d = 20\ \text{s}$. The PV is steady at 60 °C but carries small noise of ±0.05 °C that changes sign every scan, with scan time $T_s = 0.1\ \text{s}$.

Unfiltered derivative on measurement, worst case when the noise reverses from +0.05 °C to −0.05 °C between two scans:

$$\Delta PV = 0.10\ °C, \qquad \frac{dPV}{dt} \approx \frac{0.10}{0.1} = 1.0\ °C/s$$



$$u_D = K_c\,T_d\,\frac{dPV}{dt} = 3 \times 20 \times 1.0 = 60\ \%$$

A noise amplitude of only 0.05 °C produces a derivative contribution of up to ±60 % of output, flipping sign every scan. The heater output chatters violently while the true temperature has not moved at all.

With a derivative filter of ratio $N = 10$ (so the filter time constant is $T_f = T_d / N = 2\ \text{s}$), the high-frequency gain of the derivative term is capped at $K_c N = 30$ per unit PV change. The same noise then produces roughly

$$|u_D| \lesssim K_c\,N\,\Delta PV = 3 \times 10 \times 0.10 = 3\ \%$$

[Inference] This is an upper-bound estimate for a step-like change in noise. In practice, the filter also averages successive noise samples, which makes the realized chatter smaller still. The filter reduces the worst-case noise contribution by about a factor of 20 here, while leaving the derivative's response to real, slow PV movements nearly unchanged.

---

### Why an Unfiltered Derivative Is a Problem

#### Frequency-Domain View

An ideal derivative has the transfer function $T_d\,s$. For a sinusoid of angular frequency $\omega$, its magnitude is

$$|T_d\,j\omega| = T_d\,\omega$$

The gain grows linearly with frequency without bound. Real PV signals contain noise at frequencies well above the process dynamics, so those components are amplified the most.

| Frequency component | Derivative gain | Effect |
| --- | --- | --- |
| Slow process movement | Low | Useful damping |
| Fast noise | Very high | Large, meaningless OUT movement |
| Quantization steps (sudden jumps of one count) | Extremely high at the instant of the jump | Spikes in OUT |

#### Time-Domain Consequences

| Consequence | Explanation |
| --- | --- |
| Output chatter | OUT jumps up and down every scan |
| Actuator wear | Valves, relays, contactors, and motors cycle continuously |
| Saturation | Spikes can drive OUT to 0 % or 100 % repeatedly |
| Disturbance to other loops | Noise-driven output movement propagates downstream |
| Loss of useful tuning | Operators reduce or remove derivative action, losing its benefit |
| Quantization spikes | A PV that moves by one count produces a large $\Delta PV / T_s$ |

```mermaid
flowchart TD
    A[Noisy PV] --> B[Unfiltered derivative: gain rises with frequency]
    B --> C[Noise amplified]
    C --> D[OUT chatters or spikes]
    D --> E[Actuator wear and process disturbance]
    A --> F[Filtered derivative: gain capped at high frequency]
    F --> G[Noise attenuated]
    G --> H[OUT smooth, derivative damping preserved]
```

---

### The Filtered Derivative

#### Standard Form

The most common filtered derivative replaces the ideal $T_d\,s$ with

$$D(s) = \frac{T_d\,s}{\dfrac{T_d}{N}\,s + 1} = \frac{T_d\,s}{T_f\,s + 1}, \qquad T_f = \frac{T_d}{N}$$

where $N$ is the **derivative filter coefficient** (also called the derivative gain limit or filter ratio).

#### Behavior

| Frequency range | Behavior |
| --- | --- |
| Low frequency ($\omega \ll 1/T_f$) | $D(j\omega) \approx T_d\,j\omega$, an ordinary derivative |
| High frequency ($\omega \gg 1/T_f$) | $D(j\omega) \to T_d/T_f = N$, a constant gain |

The filter turns the unbounded rising gain into a gain that rises until about $\omega = 1/T_f$ and then levels off at $N$. The **corner frequency** is

$$\omega_c = \frac{1}{T_f} = \frac{N}{T_d}$$

#### Full Controller with a Filtered Derivative (Ideal Form)

$$U(s) = K_c\left[E(s) + \frac{1}{T_i s}E(s) + \frac{T_d\,s}{T_f\,s + 1}\,\big(\text{derivative input}\big)\right]$$

For derivative on measurement the derivative input is $-PV(s)$ (reverse acting controller), so setpoint steps do not cause a derivative kick.

#### Equivalent View: Derivative Plus First-Order Lag

The filtered derivative is the same as an ideal derivative cascaded with a first-order low-pass filter of time constant $T_f$, up to a constant factor:

$$\frac{T_d\,s}{T_f\,s + 1} = T_d\,s \cdot \frac{1}{T_f\,s + 1}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="Arial, sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-weight="bold" font-size="15">Derivative Gain vs. Frequency (svg_diagram)</text>
<line x1="70" y1="290" x2="650" y2="290" stroke="#333333" stroke-width="2" />
<line x1="70" y1="290" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="360" y="328" text-anchor="middle" fill="#000000">Frequency (log scale)</text>
<text x="24" y="170" fill="#000000" transform="rotate(-90 24,170)">Gain (log scale)</text>
<line x1="70" y1="270" x2="620" y2="60" stroke="#d93025" stroke-width="3" />
<text x="430" y="95" fill="#d93025">ideal derivative: gain keeps rising</text>
<polyline points="70,270 360,160 650,160" fill="none" stroke="#188038" stroke-width="3" />
<text x="450" y="150" fill="#188038">filtered derivative: gain levels off at N</text>
<line x1="360" y1="160" x2="360" y2="290" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="360" y="306" text-anchor="middle" fill="#000000">corner 1/T_f = N/T_d</text>
</svg>

The illustration is schematic. It shows the shape of the gain curves and is not computed data.

---

### Choosing the Filter Coefficient $N$

#### Trade-Off

| Larger $N$ (smaller $T_f$) | Smaller $N$ (larger $T_f$) |
| --- | --- |
| Less filtering, more noise amplification | More filtering, less noise amplification |
| Derivative acts more like an ideal derivative | Derivative acts over a smaller frequency range |
| Faster anticipation of PV changes | More lag in the derivative action |
| Higher chance of output chatter | Reduced damping benefit if too small |

The filter introduces **phase lag** into the derivative path. If $T_f$ is too large, the lag cancels the phase lead that derivative action is meant to provide, and the benefit is lost.

#### Typical Ranges

[Unverified] The ranges below are commonly quoted in the literature and in vendor documentation. They differ between sources and products, so confirm the recommended value for the specific block.

| Situation | Typical $N$ |
| --- | --- |
| Quiet PV, fast loop | 10 to 20 |
| General industrial loops | About 8 to 10 |
| Noisy PV | 3 to 5 |
| Very noisy PV (consider extra PV filtering instead) | Below 3, or no derivative |

Another convention expresses the filter as a fraction of $T_d$:

$$T_f = \alpha\,T_d, \qquad \alpha = \frac{1}{N}$$

with $\alpha$ commonly between 0.1 and 0.2 (equivalent to $N$ between 5 and 10). Some products take $\alpha$ as the parameter instead of $N$. Confirm which one the block uses.

#### Worked Example

A temperature loop has $T_d = 15\ \text{s}$.

| $N$ | $T_f = T_d/N$ (s) | Corner frequency $1/T_f$ (rad/s) | High-frequency derivative gain |
| --- | --- | --- | --- |
| 3 | 5.0 | 0.20 | $3\,K_c$ |
| 5 | 3.0 | 0.33 | $5\,K_c$ |
| 10 | 1.5 | 0.67 | $10\,K_c$ |
| 20 | 0.75 | 1.33 | $20\,K_c$ |

The high-frequency gain of the derivative path is $K_c\,N$ (the filtered derivative's limit as $\omega \to \infty$).

#### Using the Scan Time as a Lower Bound

In a discrete implementation, $T_f$ should be **comfortably larger than the sample period** $T_s$. A filter with $T_f$ close to or below $T_s$ does almost no filtering.

$$T_f \ge 2\,T_s \quad\text{(a common minimum)}$$

[Unverified] Various references quote slightly different minimums, but the principle holds: the filter has to span several samples to smooth anything.

---

### Alternative: Filtering the Measurement

Instead of (or in addition to) filtering only the derivative term, the **PV itself** can be filtered before it enters the controller:

$$PV_f(s) = \frac{1}{T_{pv}\,s + 1}\,PV(s)$$

| Aspect | Derivative filter only | PV filter (all terms) |
| --- | --- | --- |
| Noise reduction on derivative | Yes | Yes |
| Noise reduction on proportional term | No | Yes |
| Phase lag added to the proportional and integral paths | None | Yes, reduces stability margin |
| Effect on disturbance response | Minimal | Slower detection of real changes |
| Typical use | Standard approach with derivative action | Very noisy PV or where P noise matters too |

A PV filter adds lag to the *whole* loop, so use the smallest time constant that gives acceptable noise levels. [Inference] The derivative filter is usually the first choice because it leaves the proportional and integral paths untouched, and a PV filter is added when noise on the proportional path is also a problem.

```mermaid
flowchart TD
    A[Noise on PV causes OUT chatter] --> B{Is noise mostly from the derivative term?}
    B -- Yes --> C[Increase filtering: reduce N]
    B -- No --> D[Add a PV low-pass filter]
    C --> E{Chatter acceptable?}
    E -- No --> F{Still too noisy at small N?}
    F -- Yes --> D
    F -- No --> C
    E -- Yes --> G{Damping benefit still present?}
    G -- No --> H[Filter too heavy: increase N or reduce PV filter]
    G -- Yes --> I[Accept and document]
    D --> E
```

---

### Where the Filter Sits in the Controller

#### Derivative on Measurement with Filter

The most common practical structure applies the derivative to the PV only and filters it:

$$U_D(s) = -K_c\,\frac{T_d\,s}{T_f\,s + 1}\,PV(s)$$

(sign for a reverse acting controller; the sign follows the controller action).

#### Derivative on Error with Filter

If derivative acts on the error, the filter applies to the error:

$$U_D(s) = K_c\,\frac{T_d\,s}{T_f\,s + 1}\,E(s)$$

A setpoint step then produces a bounded (but still large) pulse in OUT of height up to $K_c\,N\,\Delta SP$. The filter limits the kick but does not remove it.

| Structure | Setpoint step behavior | Noise behavior |
| --- | --- | --- |
| Unfiltered derivative on error | Infinite impulse (ideal), huge spike (discrete) | Worst |
| Filtered derivative on error | Pulse of height up to $K_c N \Delta SP$ | Bounded |
| Unfiltered derivative on measurement | No kick | Noise amplified |
| Filtered derivative on measurement | No kick | Bounded noise, preferred |

#### Series (Interacting) Form

In the series form, the filter is typically attached to the derivative factor:

$$C(s) = K_c'\left(1 + \frac{1}{T_i' s}\right)\left(\frac{1 + T_d' s}{1 + \dfrac{T_d'}{N}s}\right)$$

This is the **lead-lag** form. The same $N$ concept applies, but the parameters $T_i'$ and $T_d'$ differ from those of the ideal form, so settings must be converted when moving between forms.

---

### Discrete-Time Implementation

#### Filtered Derivative on Measurement

Start from the continuous term $-K_c\dfrac{T_d s}{T_f s + 1}PV(s)$. Using the backward-difference (implicit Euler) approximation, the derivative contribution $D_k$ is

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_c\,T_d}{T_f + T_s}\,\left(PV_k - PV_{k-1}\right)$$

with $T_f = T_d / N$.

Simplifying the coefficients, define

$$a = \frac{T_f}{T_f + T_s}, \qquad b_d = \frac{K_c\,T_d}{T_f + T_s}$$

so that

$$D_k = a\,D_{k-1} - b_d\,(PV_k - PV_{k-1})$$

#### Behavior Check

| Condition | Result |
| --- | --- |
| $PV$ constant | $D_k = a\,D_{k-1}$, decays to zero |
| $PV$ ramping at rate $r$ per second | $D_k \to -K_c\,T_d\,r$, the ideal derivative value |
| Single noise step of size $\delta$ | Initial $|D| = b_d\,\delta$, then decays by factor $a$ per scan |

For a PV step of size $\delta$ at one scan, the first output is

$$|D_1| = \frac{K_c\,T_d}{T_f + T_s}\,\delta = \frac{K_c\,N\,\delta}{1 + N\,T_s/T_d}$$

This is below the bound $K_c\,N\,\delta$ and approaches it as $T_s \ll T_f$.

#### Worked Example

Parameters: $K_c = 2$, $T_d = 10\ \text{s}$, $N = 10$ (so $T_f = 1\ \text{s}$), $T_s = 0.1\ \text{s}$.

$$a = \frac{1}{1 + 0.1} = 0.909, \qquad b_d = \frac{2 \times 10}{1 + 0.1} = 18.18$$

The PV is constant at 50.0, then steps to 50.5 on one scan and stays there.

| Scan | $PV_k$ | $PV_k - PV_{k-1}$ | $D_k$ (%) |
| --- | --- | --- | --- |
| 0 | 50.0 | 0 | 0 |
| 1 | 50.5 | 0.5 | $0.909 \times 0 - 18.18 \times 0.5 = -9.09$ |
| 2 | 50.5 | 0 | $0.909 \times (-9.09) = -8.26$ |
| 3 | 50.5 | 0 | $-7.51$ |
| 4 | 50.5 | 0 | $-6.83$ |

The spike of $-9.09\ \%$ decays smoothly with a time constant of about $T_f = 1\ \text{s}$. Without the filter, the one-scan derivative would be $-K_c\,T_d\,\Delta PV / T_s = -2 \times 10 \times 0.5 / 0.1 = -100\ \%$.

This shows that the filter reduces the response to a step-like noise event from $-100\ \%$ to $-9.09\ \%$ in the first scan.

#### Alternative Discretizations

| Method | Formula idea | Notes |
| --- | --- | --- |
| Backward difference (implicit Euler) | As above | Stable for any $T_f > 0$, common choice |
| Forward difference (explicit Euler) | $D_k = (1 - T_s/T_f)D_{k-1} - \ldots$ | Unstable if $T_s > 2T_f$, so avoid unless $T_f \gg T_s$ |
| Tustin (bilinear) | Based on trapezoidal integration | Good frequency matching, but can show ringing for very small $T_f$ |

---

### Interaction With Other Features

#### Anti-Windup

The derivative term does not accumulate, so it does not wind up. It still contributes to the demand $u_{cmd}$ that anti-windup compares with the output limits. Noise in the derivative can make the demand flicker across a limit, which makes conditional-integration logic toggle on and off. Filtering the derivative lessens this.

#### Bumpless Transfer

The derivative filter has an internal state $D_{k-1}$. On a mode change, set the derivative state to **zero** (and the previous PV to the current PV) so the derivative contribution begins at rest:

$$D_{k-1} \leftarrow 0, \qquad PV_{k-1} \leftarrow PV_k$$

Otherwise the first scan in Auto can produce a spike. When initializing the integral state in Manual, include the derivative contribution if it is nonzero:

$$I_{init} = u_{prev} - K_c\,e - D$$

#### Setpoint Weighting

With derivative weight $c = 0$, the derivative acts on the PV only, which removes the setpoint kick. If $c > 0$ the weighted setpoint component passes through the same derivative filter, so the kick is bounded by the filter but not removed.

#### Cascade Control

An inner (secondary) loop is usually fast and often uses little or no derivative. The outer loop may use derivative with a filter, but the outer controller's output is the inner loop's setpoint, so derivative noise from the outer controller would pass into the inner loop. Filter the outer derivative generously.

#### Tuning

Tuning rules such as Ziegler–Nichols give $T_d$ without a filter coefficient. After applying a rule, set $N$ so the derivative is filtered, and recheck the loop. The filter reduces the effective phase lead, so the loop may need slightly more derivative time or a larger $N$ than the unfiltered design suggested. [Inference] Large dead time reduces the useful role of derivative action, so on dead-time-dominant loops the derivative is often omitted.

---

### Effect of the Filter on Phase and Stability

The ideal derivative adds $+90°$ of phase lead at all frequencies. The filtered derivative's phase is

$$\phi(\omega) = 90° - \arctan(\omega\,T_f)$$

| $\omega T_f$ | Phase of filtered derivative |
| --- | --- |
| 0.1 | About 84° |
| 0.5 | About 63° |
| 1.0 | 45° |
| 2.0 | About 27° |
| 10 | About 6° |

At frequencies well below the corner $1/T_f$ the filtered derivative behaves like the ideal one, with nearly $90°$ of lead. Near the corner the lead falls to $45°$, and above it the term behaves like a constant gain with almost no lead.

**Design consequence.** The filter corner should sit **above the loop's crossover frequency**, where the derivative's phase lead is needed. If the corner is at or below the crossover, the lead is lost and the derivative adds mostly high-frequency gain, which hurts robustness.

$$\frac{1}{T_f} \gtrsim 3\,\omega_{gc} \quad\text{(a rough guideline)}$$

where $\omega_{gc}$ is the gain crossover frequency of the loop. [Unverified] This ratio is a rule of thumb, and suitable values depend on the process and the required margins.

---

### Structured Text Implementation

The following IEC 61131-3 function block implements a PID controller with a **filtered derivative on measurement**, a selectable filter coefficient $N$, optional **derivative on error**, conditional-integration anti-windup, and derivative-state initialization in Manual. It is a teaching example. A production version also needs PV filtering, setpoint weighting, rate limiting, and alarm handling.

```pascal
FUNCTION_BLOCK FB_PID_FilteredD
VAR_INPUT
    Auto          : BOOL;    // TRUE = automatic, FALSE = manual
    SP            : REAL;    // setpoint, engineering units
    PV            : REAL;    // process variable, engineering units
    ManualOut     : REAL;    // manual output, %
    Kc            : REAL;    // controller gain, % per engineering unit (> 0)
    Ti            : REAL;    // integral time, seconds (> 0)
    Td            : REAL;    // derivative time, seconds (>= 0)
    N             : REAL;    // derivative filter coefficient (> 0), e.g. 10
    Ts            : REAL;    // sample period, seconds (> 0)
    OutMin        : REAL;    // output low limit, %
    OutMax        : REAL;    // output high limit, %
    DirectActing  : BOOL;    // TRUE = direct acting, FALSE = reverse acting
    DOnError      : BOOL;    // TRUE = derivative on error, FALSE = on measurement
END_VAR
VAR_OUTPUT
    OUT           : REAL;    // controller output, %
    DTerm         : REAL;    // derivative contribution, % (for trending)
    Saturated     : BOOL;
    Fault         : BOOL;
END_VAR
VAR
    iTerm         : REAL := 0.0;   // integral contribution, %
    dState        : REAL := 0.0;   // filtered derivative contribution, %
    prevSignal    : REAL := 0.0;   // previous derivative input (PV or error)
    e             : REAL;
    sgn           : REAL;
    dInput        : REAL;
    Tf            : REAL;
    aCoef         : REAL;
    bCoef         : REAL;
    iStep         : REAL;
    uCmd          : REAL;
    firstScan     : BOOL := TRUE;
END_VAR

// Parameter validation
IF (Ti <= 0.0) OR (Ts <= 0.0) OR (Td < 0.0) OR (N <= 0.0) OR (OutMax <= OutMin) THEN
    Fault := TRUE;
    OUT := OutMin;
    RETURN;
END_IF;
Fault := FALSE;

// Error and sign convention
IF DirectActing THEN
    e := PV - SP;
    sgn := -1.0;     // derivative of PV enters with opposite sign for direct action
ELSE
    e := SP - PV;
    sgn := 1.0;
END_IF;

// Select the derivative input.
// On measurement: use -PV (reverse acting) so that a rising PV produces a negative contribution.
// On error: use e directly.
IF DOnError THEN
    dInput := e;
ELSE
    dInput := -sgn * PV;
END_IF;

// Filter time constant and discrete coefficients (backward difference)
IF Td > 0.0 THEN
    Tf := Td / N;
    aCoef := Tf / (Tf + Ts);
    bCoef := Kc * Td / (Tf + Ts);
ELSE
    aCoef := 0.0;
    bCoef := 0.0;
END_IF;

// First scan: start the derivative at rest
IF firstScan THEN
    prevSignal := dInput;
    dState := 0.0;
    firstScan := FALSE;
END_IF;

// ---------- Manual mode ----------
IF NOT Auto THEN
    OUT := LIMIT(OutMin, ManualOut, OutMax);

    // Derivative at rest while in manual, ready for a smooth transfer
    dState := 0.0;
    prevSignal := dInput;
    DTerm := 0.0;

    // Integral tracks so that Kc*e + iTerm + dState reproduces the manual output
    iTerm := OUT - Kc * e - dState;
    iTerm := LIMIT(OutMin - OutMax, iTerm, OutMax - OutMin);
    Saturated := FALSE;
    RETURN;
END_IF;

// ---------- Automatic mode ----------
// Filtered derivative: D_k = a*D_(k-1) + b*(input_k - input_(k-1))
dState := aCoef * dState + bCoef * (dInput - prevSignal);
prevSignal := dInput;
DTerm := dState;

iStep := Kc * Ts / Ti * e;
uCmd  := Kc * e + iTerm + iStep + dState;

// Conditional-integration anti-windup
IF uCmd > OutMax THEN
    OUT := OutMax;
    IF iStep < 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSIF uCmd < OutMin THEN
    OUT := OutMin;
    IF iStep > 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSE
    OUT := uCmd;
    iTerm := iTerm + iStep;
END_IF;

Saturated := (OUT >= OutMax) OR (OUT <= OutMin);

END_FUNCTION_BLOCK
```

**Usage Notes**

- The derivative input is $-PV$ for a reverse acting controller on measurement, so a rising PV lowers OUT. For a direct acting controller the sign `sgn` flips it so the contribution still opposes the PV movement in the sense that the action requires. Verify the sign by a test on the real loop, and check the product's documentation if replacing the block with a vendor block.
- `N` between about 5 and 20 suits most loops. Reduce it for noisy PV signals.
- The derivative state is zeroed in Manual, so the first Auto scan begins with no derivative spike. The integral tracking subtracts `dState` (zero in Manual), which keeps the transfer bumpless.
- Check that `Td/N` is comfortably larger than `Ts`. If `Tf` is smaller than about two scans, the filter does almost nothing.
- Time units (seconds versus minutes) must match what the target PID block expects.
- Change `N`, `Td`, or `DOnError` only while in Manual, because changing them in Auto changes the derivative contribution immediately.

---

### Vendor Implementations

[Unverified] The descriptions below are recalled from vendor documentation and can differ by product, firmware, and software version. Confirm every detail in the current manual before relying on it.

| Platform | Typical derivative filter handling |
| --- | --- |
| Siemens TIA Portal PID_Compact | A derivative delay coefficient parameter (the filter ratio relative to the derivative time), plus a derivative weighting parameter |
| Rockwell Logix PID and PIDE | A derivative filter or "D-term filter" option, and an option for derivative on PV versus error |
| CODESYS and IEC-library PID blocks | Varies by library, with some exposing a filter time constant and others a fixed internal ratio |
| Standalone temperature and process controllers | A fixed internal derivative filter, or a "derivative filter" percentage parameter |
| Drives (VFD PID functions) | Often a derivative filter time in seconds or milliseconds |

Some products specify the filter **as a time constant**, others **as a ratio $N$ or $\alpha$**, and others **as a cutoff frequency**. Convert carefully:

| Given | Convert to |
| --- | --- |
| Ratio $N$ | $T_f = T_d / N$ |
| Fraction $\alpha$ | $T_f = \alpha\,T_d$ |
| Cutoff frequency $f_c$ (Hz) | $T_f = 1/(2\pi f_c)$ |
| Cutoff frequency $\omega_c$ (rad/s) | $T_f = 1/\omega_c$ |

---

### Choosing and Tuning the Filter in Practice

1. **Confirm that derivative is justified.** Derivative helps on loops with significant lag and modest dead time, such as temperature and some level loops. It rarely helps on flow loops, noisy loops, or loops with large dead time.
2. **Tune P and I first** with derivative off, as the base loop.
3. **Add derivative on measurement** with a conservative $T_d$ (for example, about $T_i/4$ to $T_i/8$ as a starting ratio).
4. **Set a conservative filter**, for example $N = 5$ to $10$.
5. **Trend OUT at steady state.** Look for high-frequency movement. If present, reduce $N$ or add a small PV filter.
6. **Check the damping benefit.** Apply a setpoint step and a load disturbance, and confirm that overshoot and oscillation are no worse than without derivative.
7. **Raise $N$ gradually** if the loop needs more derivative anticipation and noise allows.
8. **Check the actuator.** Look at valve or drive movement in the trend and in the actuator's own diagnostics.
9. **Document** $T_d$, $N$, $T_s$, the structure (on measurement or on error), and the trend screenshots.

#### Noise Sizing Estimate

A quick check of the noise contribution to OUT from the derivative term, for a PV noise amplitude $\sigma_{pp}$ (peak-to-peak):

$$\Delta OUT_{noise} \approx K_c\,N\,\sigma_{pp}$$

[Inference] This is an upper-bound estimate for abrupt noise changes, and real noise is usually smoothed by the filter. If this value is a large fraction of the allowed OUT movement, reduce $N$ or filter the PV.

| Example | Result |
| --- | --- |
| $K_c = 2$, $N = 10$, $\sigma_{pp} = 0.2$ | $\Delta OUT \approx 4\ \%$ |
| Same, $N = 5$ | $\approx 2\ \%$ |
| Same, $N = 5$, PV filter halves the noise | $\approx 1\ \%$ |

---

### Quantization and Resolution Effects

A PV from a low-resolution analog input moves in discrete steps. A change of one count produces a sudden jump in $\Delta PV$.

Example: a 12-bit input spanning 0–100 °C has a step of about $100/4096 \approx 0.024\ °C$ per count. If the PV flips by one count between scans, with $K_c = 3$, $T_d = 20\ \text{s}$, $T_s = 0.1\ \text{s}$, the unfiltered derivative gives

$$\frac{3 \times 20 \times 0.024}{0.1} \approx 14.6\ \%$$

per count. A filter with $N = 10$ reduces this by roughly a factor of 20 in this case, because $\dfrac{1}{1 + N T_s / T_d}$ and the lag shape cap the first-scan response near $K_c N \delta = 3 \times 10 \times 0.024 \approx 0.7\ \%$.

Remedies for quantization noise:

| Remedy | Description |
| --- | --- |
| Higher-resolution input | Use a 16-bit module or a transmitter with higher resolution |
| Averaging or filtering the PV | A light PV filter smooths count-to-count jitter |
| Larger filter time constant | Reduce $N$ |
| Longer derivative sample interval | Compute the derivative over several scans instead of one |
| Deadband on the derivative input | Ignore PV changes below a small threshold (use with care, since it adds nonlinearity) |

---

### Common Pitfalls

- **Using an unfiltered derivative on a real PV.** Noise is amplified without limit, and OUT chatters.
- **Filter time constant below the scan time.** The filter has no smoothing effect when $T_f \lesssim T_s$.
- **Filtering too heavily.** The lag erases the derivative's phase lead, so the derivative adds noise without damping.
- **Confusing $N$ with $\alpha$ or a time constant.** Products use different parameterizations, so convert before entering values.
- **Filtering only the derivative when the proportional term is also noisy.** A small PV filter may be needed.
- **Adding a large PV filter and also a large derivative filter.** The total lag may destabilize the loop.
- **Derivative on error with setpoint steps.** A bounded but large pulse still appears. Use derivative on measurement.
- **Not resetting the derivative state on mode changes.** The first Auto scan can produce a spike.
- **Changing $T_d$ or $N$ in Auto.** The derivative contribution jumps.
- **Using forward-difference discretization with a small $T_f$.** It becomes unstable when $T_s > 2T_f$.
- **Applying derivative to a noisy flow loop.** Flow signals are usually noisy and fast, so derivative is often left off.
- **Ignoring dead time.** On dead-time-dominant loops derivative offers little benefit, because the process cannot respond to the anticipation.
- **Treating the filter as a fix for sensor problems.** A loose connection or a bad sensor needs repair, not a stronger filter.
- **Mixing units.** Seconds versus minutes in $T_d$ or $T_f$ changes the filter by a factor of 60.

---

### Checkpoints

**Checkpoint 1.** A loop has $K_c = 4$, $T_d = 12\ \text{s}$, and $N = 8$. What are the filter time constant and the high-frequency derivative gain?

*Answer:* $T_f = 12/8 = 1.5\ \text{s}$. The high-frequency derivative gain is $K_c N = 4 \times 8 = 32$ (in % of output per unit of PV change, at the limit of high frequency).

**Checkpoint 2.** Why does an ideal derivative amplify noise?

*Answer:* Its gain is $T_d\,\omega$, which grows in direct proportion to frequency. Noise has high-frequency components, so it receives the highest gain.

**Checkpoint 3.** For $K_c = 2$, $T_d = 10\ \text{s}$, $N = 10$, $T_s = 0.1\ \text{s}$, what is the first-scan derivative response to a PV step of 0.3 units, using the backward-difference filter?

*Answer:* $T_f = 1\ \text{s}$, $b_d = \dfrac{2 \times 10}{1.1} = 18.18$. The magnitude is $18.18 \times 0.3 \approx 5.45\ \%$.

**Checkpoint 4.** What happens to the derivative's usefulness if $T_f$ is made very large?

*Answer:* The filter corner moves below the loop's crossover frequency, so the phase lead is lost and the derivative contributes mostly lag and high-frequency gain, with little damping.

**Checkpoint 5.** Why is derivative on measurement with a filter generally preferred over derivative on error?

*Answer:* Derivative on measurement avoids the derivative kick on setpoint changes, and the filter bounds the noise gain. Derivative on error with a filter only limits the setpoint kick without removing it.

**Checkpoint 6.** A product specifies the derivative filter as a cutoff frequency of 0.2 Hz. What is $T_f$?

*Answer:* $T_f = \dfrac{1}{2\pi \times 0.2} \approx 0.80\ \text{s}$.

**Checkpoint 7.** After a Manual to Auto switch, a spike appears in OUT in the first scan, although the integral tracked correctly. What is the likely cause?

*Answer:* The derivative state or the stored previous derivative input was not reset, so the first calculation saw a large apparent change in the derivative input.

**Checkpoint 8.** When is a PV filter preferable to, or needed in addition to, a derivative filter?

*Answer:* When the noise also reaches the proportional term or when quantization is large, because the derivative filter does not protect those paths. The PV filter adds lag to the whole loop, so keep its time constant as small as the noise allows.

---

**Conclusion**

Derivative action anticipates PV movement, but an ideal derivative has unbounded gain at high frequency and turns measurement noise into output chatter. A derivative filter, normally a first-order low-pass with time constant $T_f = T_d/N$, caps the high-frequency gain at $K_c N$ while preserving the derivative's behavior at the frequencies that matter for control. Choose $N$ to balance noise suppression against phase lead, keep $T_f$ well above the scan time, apply derivative to the measurement, reset the derivative state on mode changes, and add a PV filter only when noise also affects the other terms. Confirm each product's parameterization, test the result on the real loop, and treat a persistent need for heavy filtering as a signal to check the sensor and wiring.

**Next Steps**

- Measurement filtering and signal conditioning for analog inputs
- Frequency-response analysis of PID controllers with filtered derivative
- Setpoint weighting and two-degree-of-freedom PID
- Discretization methods for PID controllers (backward Euler, Tustin)
- Noise analysis and actuator wear considerations
- Derivative action in cascade and dead-time-dominant loops
- Robustness measures: gain margin, phase margin, and sensitivity peak
- Anti-windup interaction with noisy derivative terms
- Sensor diagnostics: noise, resolution, and fault detection
- Choosing between PI and PID based on process dynamics