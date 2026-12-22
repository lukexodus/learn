## Parallel and Series PID Forms


### Overview

A PID controller can be written in several mathematically different **forms**. All forms contain proportional, integral, and derivative actions, but they differ in *how the tuning parameters are defined and how they interact*. The three forms encountered most often in PLC and DCS work are:

- **Parallel (independent) form:** three separate gains, one per action.
- **Standard (ISA, ideal, non-interacting) form:** a single controller gain $K_c$ multiplies all three terms, with integral and derivative expressed as times.
- **Series (interacting, classical) form:** a PI element multiplied by a PD element, a structure inherited from pneumatic and early electronic controllers.

The same numerical tuning values entered into different forms produce *different* controller behavior. Moving tuning constants between vendors, between controller generations, or from a textbook formula into a PLC block without converting forms is a common source of unstable or sluggish loops.

**Key Points**

- The forms are **algebraically equivalent** in capability (for real, well-behaved cases a set of parameters in one form can be converted to another), but the *numerical parameter values differ*.
- The **standard form** and **parallel form** are *non-interacting*: changing $T_d$ (or $K_d$) does not alter the effective integral or proportional action.
- The **series form** is *interacting*: derivative time changes the effective gain and integral time.
- When $T_d \ll T_i$ (or $T_d = 0$), all three forms behave almost identically.
- Not every series-to-standard conversion is possible. A standard-form controller with $T_i < 4T_d$ has *complex zeros* and has no real series equivalent.
- Vendor naming, units (seconds vs. minutes, repeats per minute vs. time), and sign conventions vary. Always confirm the form in the manual for the exact instruction and firmware version.
- Tuning formulas and rules of thumb in this document are starting points. Actual values must be verified on the real process.

---

### Terminology

| Term | Symbol | Meaning |
| --- | --- | --- |
| Controller gain (standard form) | $K_c$ | Multiplies P, I, and D terms |
| Integral time (standard form) | $T_i$ | Time for the integral action to repeat the proportional action under a constant error |
| Derivative time (standard form) | $T_d$ | Lead time of the derivative action |
| Parallel gains | $K_p,\ K_i,\ K_d$ | Independent proportional, integral, and derivative gains |
| Series parameters | $K_c',\ T_i',\ T_d'$ | Parameters of the interacting (series) form, shown with primes in this document |
| Interaction | — | Dependence of the effective P, I, or D action on another parameter |
| Derivative filter factor | $N$ | Limits the high-frequency derivative gain (filter time $T_f = T_d/N$) |
| Reset rate | $1/T_i$ | Repeats per unit time |
| Proportional band | $PB$ | $100/K_c$ in percent, when error and output are both in percent of span |

---

### The Three Forms Compared

#### Parallel (Independent) Form

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$



$$C(s) = K_p + \frac{K_i}{s} + K_d\,s$$

Each gain controls exactly one action. Setting $K_i = 0$ removes integral action completely, and setting $K_d = 0$ removes derivative action completely. Doubling $K_p$ does *not* change the integral or derivative contribution.

#### Standard (ISA, Ideal, Non-Interacting) Form

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$



$$C(s) = K_c\left(1 + \frac{1}{T_i\,s} + T_d\,s\right)$$

$K_c$ scales the whole controller. Doubling $K_c$ doubles the proportional, integral, *and* derivative contributions, but leaves $T_i$ and $T_d$ (the time relationships) unchanged. Because $T_i$ and $T_d$ are times, they are directly comparable to the process time constant and dead time.

#### Series (Interacting, Classical) Form

$$C(s) = K_c'\left(1 + \frac{1}{T_i'\,s}\right)\left(1 + T_d'\,s\right)$$

Expanding the product:

$$C(s) = K_c'\left(1 + \frac{T_d'}{T_i'} + \frac{1}{T_i'\,s} + T_d'\,s\right)$$

The effective proportional gain is $K_c'(1 + T_d'/T_i')$, which is *larger* than $K_c'$ whenever derivative action is present. Changing $T_d'$ therefore changes the effective proportional action and, as shown below, the effective integral time as well.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" font-family="sans-serif" font-size="12">
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Block Structure of Parallel, Standard, and Series PID Forms (svg_diagram)</text>
<text x="20" y="48" font-weight="bold" fill="currentColor">Parallel (independent)</text>
<line x1="20" y1="105" x2="80" y2="105" stroke="currentColor" stroke-width="1.5" />
<text x="30" y="97" font-size="11" fill="currentColor">e</text>
<line x1="80" y1="70" x2="80" y2="140" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="70" x2="140" y2="70" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="80" y1="105" x2="140" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="80" y1="140" x2="140" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<rect x="142" y="55" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="197" y="75" text-anchor="middle" fill="currentColor">Kp</text>
<rect x="142" y="90" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="197" y="110" text-anchor="middle" fill="currentColor">Ki / s</text>
<rect x="142" y="125" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="197" y="145" text-anchor="middle" fill="currentColor">Kd · s</text>
<line x1="252" y1="70" x2="300" y2="70" stroke="currentColor" stroke-width="1.5" />
<line x1="252" y1="105" x2="290" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="252" y1="140" x2="300" y2="140" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="70" x2="300" y2="95" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="300" y1="140" x2="300" y2="115" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<circle cx="300" cy="105" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="110" text-anchor="middle" font-size="13" fill="currentColor">Σ</text>
<line x1="312" y1="105" x2="360" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<text x="375" y="109" fill="currentColor">u</text>
<text x="20" y="195" font-weight="bold" fill="currentColor">Standard (ISA, non-interacting)</text>
<line x1="20" y1="260" x2="60" y2="260" stroke="currentColor" stroke-width="1.5" />
<text x="30" y="252" font-size="11" fill="currentColor">e</text>
<line x1="60" y1="225" x2="60" y2="295" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="225" x2="100" y2="225" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="60" y1="260" x2="100" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="60" y1="295" x2="100" y2="295" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<rect x="102" y="210" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="157" y="230" text-anchor="middle" fill="currentColor">1</text>
<rect x="102" y="245" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="157" y="265" text-anchor="middle" fill="currentColor">1 / (Ti · s)</text>
<rect x="102" y="280" width="110" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="157" y="300" text-anchor="middle" fill="currentColor">Td · s</text>
<line x1="212" y1="225" x2="240" y2="225" stroke="currentColor" stroke-width="1.5" />
<line x1="212" y1="260" x2="228" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="212" y1="295" x2="240" y2="295" stroke="currentColor" stroke-width="1.5" />
<line x1="240" y1="225" x2="240" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<line x1="240" y1="295" x2="240" y2="270" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<circle cx="240" cy="260" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="240" y="265" text-anchor="middle" font-size="13" fill="currentColor">Σ</text>
<line x1="252" y1="260" x2="285" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<rect x="287" y="245" width="70" height="30" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="322" y="265" text-anchor="middle" fill="currentColor">Kc</text>
<line x1="357" y1="260" x2="400" y2="260" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<text x="412" y="264" fill="currentColor">u</text>
<text x="470" y="48" font-weight="bold" fill="currentColor">Series (interacting)</text>
<line x1="470" y1="105" x2="520" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<text x="480" y="97" font-size="11" fill="currentColor">e</text>
<rect x="522" y="85" width="110" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="577" y="103" text-anchor="middle" font-size="11" fill="currentColor">Kc' (1 + 1/(Ti' s))</text>
<text x="577" y="117" text-anchor="middle" font-size="10" fill="currentColor">PI element</text>
<line x1="632" y1="105" x2="670" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<rect x="672" y="85" width="110" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="727" y="103" text-anchor="middle" font-size="11" fill="currentColor">(1 + Td' s)</text>
<text x="727" y="117" text-anchor="middle" font-size="10" fill="currentColor">PD element</text>
<line x1="782" y1="105" x2="840" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrf)" />
<text x="852" y="109" fill="currentColor">u</text>
<text x="470" y="195" font-weight="bold" fill="currentColor">Key difference</text>
<text x="470" y="220" font-size="11" fill="currentColor">Parallel: each action has its own independent gain.</text>
<text x="470" y="240" font-size="11" fill="currentColor">Standard: one Kc scales P, I, and D together.</text>
<text x="470" y="260" font-size="11" fill="currentColor">Series: PI and PD elements are multiplied, so Td'</text>
<text x="470" y="276" font-size="11" fill="currentColor">changes the effective gain and integral time.</text>
<text x="450" y="440" text-anchor="middle" font-size="11" fill="currentColor">Derivative filters, setpoint weighting, and limits are omitted for clarity.</text>
</svg>

---

### Parameter Conversions

#### Parallel and Standard

The parallel and standard forms are related by a direct, always-valid mapping:

$$K_p = K_c, \qquad K_i = \frac{K_c}{T_i}, \qquad K_d = K_c\,T_d$$

and in the other direction:

$$K_c = K_p, \qquad T_i = \frac{K_p}{K_i}, \qquad T_d = \frac{K_d}{K_p}$$

Conversion requires $K_i \neq 0$ to obtain a finite $T_i$. With $K_i = 0$, the standard form equivalent is $T_i \to \infty$ (integral disabled).

#### Series to Standard

Expanding the series form and matching coefficients gives:

$$K_c = K_c'\left(1 + \frac{T_d'}{T_i'}\right), \qquad T_i = T_i' + T_d', \qquad T_d = \frac{T_i'\,T_d'}{T_i' + T_d'}$$

#### Standard to Series

$$K_c' = \frac{K_c}{2}\left(1 + \sqrt{1 - \frac{4T_d}{T_i}}\right)$$



$$T_i' = \frac{T_i}{2}\left(1 + \sqrt{1 - \frac{4T_d}{T_i}}\right)$$



$$T_d' = \frac{T_i}{2}\left(1 - \sqrt{1 - \frac{4T_d}{T_i}}\right)$$

A **real** series equivalent exists only when:

$$T_i \ge 4\,T_d$$

If $T_i < 4T_d$, the square root is imaginary. The standard form then has complex zeros that the series structure (two real zeros) cannot reproduce.

Using $\beta = \sqrt{1 - 4T_d/T_i}$, the series parameters can be written compactly:

$$K_c' = \frac{K_c(1+\beta)}{2}, \qquad T_i' = \frac{T_i(1+\beta)}{2}, \qquad T_d' = \frac{T_i(1-\beta)}{2}$$

#### Worked Example: Standard to Series

Given standard-form values $K_c = 2.0$, $T_i = 40\ \text{s}$, $T_d = 8\ \text{s}$.

Check $T_i \ge 4T_d$: $40 \ge 32$, so a real series equivalent exists.

$$\beta = \sqrt{1 - \frac{4 \times 8}{40}} = \sqrt{1 - 0.8} = \sqrt{0.2} \approx 0.4472$$



$$K_c' = \frac{2.0\,(1 + 0.4472)}{2} \approx 1.447$$



$$T_i' = \frac{40\,(1 + 0.4472)}{2} \approx 28.94\ \text{s}$$



$$T_d' = \frac{40\,(1 - 0.4472)}{2} \approx 11.06\ \text{s}$$

Verification by converting back:

$$K_c = 1.447\left(1 + \frac{11.06}{28.94}\right) = 1.447 \times 1.382 \approx 2.00 \checkmark$$



$$T_i = 28.94 + 11.06 = 40.00\ \text{s} \checkmark$$



$$T_d = \frac{28.94 \times 11.06}{40.00} \approx 8.00\ \text{s} \checkmark$$

**Output**

| Form | Gain | Integral time | Derivative time |
| --- | --- | --- | --- |
| Standard | $K_c = 2.000$ | $T_i = 40.00\ \text{s}$ | $T_d = 8.00\ \text{s}$ |
| Series | $K_c' = 1.447$ | $T_i' = 28.94\ \text{s}$ | $T_d' = 11.06\ \text{s}$ |
| Parallel | $K_p = 2.000$ | $K_i = 0.0500\ \text{s}^{-1}$ | $K_d = 16.00\ \text{s}$ |

The series values look quite different from the standard values even though they describe the same controller. Entering the standard values $(2.0, 40, 8)$ directly into a series-form block would produce a controller with an effective gain of $2.0 \times (1 + 8/40) = 2.4$ and an effective integral time of $48\ \text{s}$, so a noticeably different response.

#### Worked Example: Effect of Entering Values in the Wrong Form

A technician takes standard-form tuning $K_c = 2.0$, $T_i = 40\ \text{s}$, $T_d = 8\ \text{s}$ and types it into a block that uses the series form.

The block's effective standard-form parameters become:

$$K_{c,eff} = 2.0\left(1 + \frac{8}{40}\right) = 2.4$$



$$T_{i,eff} = 40 + 8 = 48\ \text{s}$$



$$T_{d,eff} = \frac{40 \times 8}{48} \approx 6.67\ \text{s}$$

The result is a 20% higher effective gain, a 20% longer integral time, and a shorter effective derivative time. On a loop with marginal stability the 20% gain increase alone can cause oscillation. The error grows with the ratio $T_d/T_i$.

#### Conversion Summary

| From → To | Gain | Integral | Derivative |
| --- | --- | --- | --- |
| Standard → Parallel | $K_p = K_c$ | $K_i = K_c/T_i$ | $K_d = K_c T_d$ |
| Parallel → Standard | $K_c = K_p$ | $T_i = K_p/K_i$ | $T_d = K_d/K_p$ |
| Series → Standard | $K_c = K_c'(1 + T_d'/T_i')$ | $T_i = T_i' + T_d'$ | $T_d = T_i' T_d'/(T_i' + T_d')$ |
| Standard → Series | $K_c' = K_c(1+\beta)/2$ | $T_i' = T_i(1+\beta)/2$ | $T_d' = T_i(1-\beta)/2$ |
| Series → Parallel | Convert via standard | Convert via standard | Convert via standard |

Series ↔ parallel conversion is done in two steps through the standard form.

---

### Interaction Explained

In the **standard** form, changing $T_d$ changes only the derivative contribution. The proportional contribution is $K_c e$ and the integral contribution is $(K_c/T_i)\int e\,dt$, regardless of $T_d$.

In the **series** form, the proportional action in the expanded equation is $K_c'(1 + T_d'/T_i')$. Raising $T_d'$ raises the effective proportional gain, and the effective integral time $T_i = T_i' + T_d'$ also grows. The derivative setting leaks into the other two actions.

| Behavior | Standard | Parallel | Series |
| --- | --- | --- | --- |
| Changing derivative changes effective P gain | No | No | Yes |
| Changing derivative changes effective integral time | No | No | Yes |
| Changing proportional gain changes integral contribution | Yes (scales all terms) | No | Yes (scales all terms) |
| Changing proportional gain changes derivative contribution | Yes (scales all terms) | No | Yes (scales all terms) |
| Adjusting integral time changes proportional action | No | No (via $K_i$) | Yes (through the $1 + T_d'/T_i'$ factor) |

The series form has a practical benefit in one respect. Its two real zeros mean that the PI and PD portions can be viewed and tuned as separate lag and lead elements, a feature that made it natural for pneumatic hardware. Modern PLC libraries mostly use standard or parallel forms. [Inference] Some legacy and DCS-derived blocks still use the series form for backward compatibility with older tuning practice.

#### Effective-Parameter Comparison for Increasing Derivative

Starting from the series values $K_c' = 1.447$, $T_i' = 28.94\ \text{s}$, $T_d' = 11.06\ \text{s}$, consider doubling $T_d'$ to $22.12\ \text{s}$ while leaving the other two series parameters unchanged:

$$K_{c,eff} = 1.447\left(1 + \frac{22.12}{28.94}\right) \approx 2.553$$



$$T_{i,eff} = 28.94 + 22.12 = 51.06\ \text{s}$$

The effective gain rose from 2.0 to 2.55 (about 28%) and the effective integral time rose from 40 s to 51 s, simply from a derivative adjustment. In a standard-form block, the same change in $T_d$ from 8 s to 16 s would leave both $K_c$ and $T_i$ untouched.

---

### Frequency-Domain Comparison

| Form | Transfer function | Zeros | Notes |
| --- | --- | --- | --- |
| Parallel | $\dfrac{K_d s^2 + K_p s + K_i}{s}$ | Roots of $K_d s^2 + K_p s + K_i$ (real or complex) | Direct control of each action |
| Standard | $\dfrac{K_c\,(T_i T_d s^2 + T_i s + 1)}{T_i s}$ | Roots of $T_i T_d s^2 + T_i s + 1$ (real or complex) | Same zero structure as parallel |
| Series | $\dfrac{K_c'\,(T_i' s + 1)(T_d' s + 1)}{T_i' s}$ | Real zeros at $-1/T_i'$ and $-1/T_d'$ | Zeros are always real |

The parallel and standard forms can place the two controller zeros as a complex-conjugate pair. The series form cannot, which is the root of the $T_i \ge 4T_d$ restriction. Complex zeros can be useful for plants with lightly damped oscillatory modes, which is one reason the more general standard and parallel forms are common in modern software. [Inference] The practical advantage depends on the process and is usually modest in typical process loops.

The magnitude and phase effects of each action (integral lag at low frequency, derivative lead at high frequency) are the same in all forms, but the *frequency at which each action takes over* depends on the form and its parameters.

---

### Derivative Filtering in Each Form

A practical derivative term needs a filter because a pure derivative has unbounded high-frequency gain.

| Form | Filtered derivative term |
| --- | --- |
| Standard | $\dfrac{K_c T_d\,s}{T_f s + 1}$, with $T_f = T_d/N$ |
| Parallel | $\dfrac{K_d\,s}{T_f s + 1}$, with a filter time that may be a separate parameter |
| Series | $\dfrac{T_d' s + 1}{(T_d'/N)\,s + 1}$ (a lead-lag element), giving a high-frequency gain limit of $N$ on the PD element |

The filter factor $N$ (or an equivalent filter-time parameter) is commonly in the range of roughly 5 to 20. [Inference] Defaults and ranges depend on the vendor. When converting between forms, the filter factor should also be checked, because a filter specified as a fraction of $T_d$ in one block can be specified as an absolute time or a gain limit in another. A conversion that matches $K_c$, $T_i$, and $T_d$ but ignores the filter still gives a slightly different high-frequency response.

---

### Discrete-Time Implementation of Each Form

All forms use the same sample period $T_s$, which must equal the real execution period of the task.

#### Parallel Form (Velocity-Independent Terms)

$$P_k = K_p\,e_k$$



$$I_k = I_{k-1} + K_i\,T_s\,e_k$$



$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_d}{T_f + T_s}\,\left(PV_k - PV_{k-1}\right)$$



$$u_k = P_k + I_k + D_k$$

#### Standard Form

$$P_k = K_c\,e_k$$



$$I_k = I_{k-1} + \frac{K_c\,T_s}{T_i}\,e_k$$



$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_c\,T_d}{T_f + T_s}\,\left(PV_k - PV_{k-1}\right), \qquad T_f = \frac{T_d}{N}$$

The derivative expression shown uses derivative on measurement with the reverse-acting sign convention.

#### Series Form

The series form can be implemented as a PI stage whose output feeds a PD stage:

$$v_k = K_c'\left(e_k + \frac{T_s}{T_i'}\sum_{j \le k} e_j\right)$$



$$u_k = v_k + \text{derivative lead of } v \text{ (filtered, with time } T_d')$$

Because the derivative acts on the *output of the PI stage* instead of directly on the error, a setpoint change passes through the PI element first. The practical effect is that the derivative responds to the PI output's rate of change. [Inference] Real vendor series-form blocks differ in whether the derivative acts on error, on measurement, or on the PI output, so check the block documentation.

Alternatively, the series form is often implemented by converting the series parameters to standard-form parameters internally and then executing the standard algorithm. The two approaches give the same response except for differences in filtering and derivative-on-measurement handling.

---

### Structured Text: Parameter Conversion Function Blocks

The following IEC 61131-3 function blocks convert tuning parameters between the three forms. They include the validity check for standard-to-series conversion.

**Example**

```st
FUNCTION_BLOCK FB_PID_FormConvert
VAR_INPUT
    // Standard-form inputs
    Kc : REAL;     // Controller gain
    Ti : REAL;     // Integral time, s (> 0)
    Td : REAL;     // Derivative time, s (>= 0)
END_VAR
VAR_OUTPUT
    // Parallel equivalents
    Kp : REAL;
    Ki : REAL;     // per second
    Kd : REAL;
    // Series equivalents
    KcS : REAL;
    TiS : REAL;
    TdS : REAL;
    SeriesValid : BOOL;   // FALSE if Ti < 4*Td (no real series equivalent)
    InputValid  : BOOL;
END_VAR
VAR
    beta, disc : REAL;
END_VAR

InputValid := (Ti > 0.0) AND (Td >= 0.0) AND (Kc > 0.0);
IF NOT InputValid THEN
    SeriesValid := FALSE;
    RETURN;
END_IF;

// Standard -> Parallel
Kp := Kc;
Ki := Kc / Ti;
Kd := Kc * Td;

// Standard -> Series
disc := 1.0 - 4.0 * Td / Ti;
IF disc >= 0.0 THEN
    beta := SQRT(disc);
    KcS  := Kc * (1.0 + beta) / 2.0;
    TiS  := Ti * (1.0 + beta) / 2.0;
    TdS  := Ti * (1.0 - beta) / 2.0;
    SeriesValid := TRUE;
ELSE
    KcS := 0.0;
    TiS := 0.0;
    TdS := 0.0;
    SeriesValid := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

Reverse direction (series to standard):

```st
FUNCTION_BLOCK FB_SeriesToStandard
VAR_INPUT
    KcS : REAL;    // Series gain
    TiS : REAL;    // Series integral time, s (> 0)
    TdS : REAL;    // Series derivative time, s (>= 0)
END_VAR
VAR_OUTPUT
    Kc    : REAL;
    Ti    : REAL;
    Td    : REAL;
    Valid : BOOL;
END_VAR

Valid := (KcS > 0.0) AND (TiS > 0.0) AND (TdS >= 0.0);
IF NOT Valid THEN
    RETURN;
END_IF;

Kc := KcS * (1.0 + TdS / TiS);
Ti := TiS + TdS;
Td := (TiS * TdS) / (TiS + TdS);
END_FUNCTION_BLOCK
```

Typical use:

```st
Conv(Kc := 2.0, Ti := 40.0, Td := 8.0);
// Conv.KcS = 1.447, Conv.TiS = 28.94, Conv.TdS = 11.06, Conv.SeriesValid = TRUE
// Conv.Kp = 2.0, Conv.Ki = 0.05, Conv.Kd = 16.0
```

**Output**

| Output | Value |
| --- | --- |
| Kp | 2.000 |
| Ki | 0.0500 |
| Kd | 16.00 |
| KcS | 1.447 |
| TiS | 28.94 |
| TdS | 11.06 |
| SeriesValid | TRUE |

*Floating-point rounding may produce small differences in the last digits. Behavior may vary with the PLC platform's REAL precision.*

---

### Structured Text: Parallel-Form PID Block

The earlier standard-form implementation can be rewritten in parallel form. This example uses independent gains, derivative on measurement with a filter, conditional-integration anti-windup, and bumpless manual-to-auto transfer.

**Example**

```st
FUNCTION_BLOCK FB_PID_Parallel
VAR_INPUT
    PV        : REAL;
    SP        : REAL;
    Kp        : REAL := 1.0;      // Proportional gain
    Ki        : REAL := 0.03;     // Integral gain, 1/s (0 = integral disabled)
    Kd        : REAL := 0.0;      // Derivative gain
    Tf        : REAL := 1.0;      // Derivative filter time, s (> 0 when Kd > 0)
    OutMin    : REAL := 0.0;
    OutMax    : REAL := 100.0;
    DirectAct : BOOL := FALSE;    // FALSE = reverse acting
    Auto      : BOOL := TRUE;
    ManOut    : REAL := 0.0;
    Ts        : REAL := 0.1;      // Must equal the real execution period, s
END_VAR
VAR_OUTPUT
    Out    : REAL;
    P_Term, I_Term, D_Term : REAL;
END_VAR
VAR
    e, iNew, uTry, sgn, pvPrev : REAL;
    first : BOOL := TRUE;
END_VAR

IF first THEN
    pvPrev := PV;
    first  := FALSE;
END_IF;

IF DirectAct THEN sgn := -1.0; ELSE sgn := 1.0; END_IF;

e      := sgn * (SP - PV);
P_Term := Kp * e;

IF Kd > 0.0 AND Tf > 0.0 THEN
    D_Term := (Tf / (Tf + Ts)) * D_Term
              - sgn * (Kd / (Tf + Ts)) * (PV - pvPrev);
ELSE
    D_Term := 0.0;
END_IF;
pvPrev := PV;

IF NOT Auto THEN
    Out    := LIMIT(OutMin, ManOut, OutMax);
    I_Term := Out - P_Term - D_Term;     // Bumpless transfer
ELSE
    iNew := I_Term + Ki * Ts * e;
    uTry := P_Term + iNew + D_Term;
    IF (uTry >= OutMin AND uTry <= OutMax)
       OR (uTry > OutMax AND e < 0.0)
       OR (uTry < OutMin AND e > 0.0) THEN
        I_Term := iNew;
    END_IF;
    Out := LIMIT(OutMin, P_Term + I_Term + D_Term, OutMax);
END_IF;
END_FUNCTION_BLOCK
```

**Worked Calculation: One Scan of the Parallel Block**

Given $K_p = 2$, $K_i = 0.0667\ \text{s}^{-1}$ (equivalent to $T_i = 30\ \text{s}$), $K_d = 20$, $T_f = 1\ \text{s}$, $T_s = 1\ \text{s}$, reverse acting, with $SP = 50$, $PV = 42$ ($e = 8$), previous PV $= 41.5$, previous integral $= 5$, previous derivative $= 0$, unsaturated output:

$$P = 2 \times 8 = 16$$



$$I = 5 + 0.0667 \times 1 \times 8 = 5.533$$



$$D = \frac{1}{2}(0) - \frac{20}{2}(0.5) = -5$$



$$u = 16 + 5.533 - 5 = 16.533\%$$

This matches the standard-form result for $K_c = 2$, $T_i = 30\ \text{s}$, $T_d = 10\ \text{s}$, $N = 10$, which confirms the parameter mapping $K_i = K_c/T_i$ and $K_d = K_c T_d$.

---

### Step Response Comparison

Consider the same *numerical* values entered into all three forms: gain 2.0, integral time 40 s, derivative time 8 s. They are not equivalent controllers:

| Form | Effective $K_c$ | Effective $T_i$ | Effective $T_d$ |
| --- | --- | --- | --- |
| Standard | 2.000 | 40.0 s | 8.00 s |
| Series (values entered as-is) | 2.400 | 48.0 s | 6.67 s |
| Parallel with $K_p = 2$, $K_i = 2$, $K_d = 8$ | 2.000 | 1.0 s | 4.00 s |

The parallel row shows an even larger discrepancy. Entering "40" as $K_i$ is not meaningful, because $K_i$ is a *gain* (per second), not a time. Entering 2.0 would create an integral time of $K_p/K_i = 1\ \text{s}$, which is far too aggressive for most loops. This is why parameter *names, units, and meaning* must be checked before moving values between blocks.

---

### Identifying the Form in a PLC Block

Vendors rarely label the form prominently. Use the following checks.

| Check | What to look for |
| --- | --- |
| Documentation | The block manual usually gives the equation or transfer function |
| Parameter names | "Proportional gain, Integral gain, Derivative gain" suggests parallel. "Gain, Integral time, Derivative time" suggests standard (or series) |
| Parameter units | Integral in minutes, repeats per minute, or seconds, and derivative in minutes or seconds |
| Dependent or independent gain | Check whether the derivative or integral setting scales with the proportional gain |
| Documented option | Some blocks offer a selectable form, such as "dependent" vs "independent," or "ideal" vs "series" |
| Experimental test | See below |

#### Experimental Test to Distinguish Standard from Series

With the controller in automatic on a simulated or isolated input, apply a step error and observe the output immediately after the step (ignoring derivative kick by using derivative on measurement or a ramp input).

1. Set $T_d = 0$ and note the proportional step.
2. Set a large $T_d$ and repeat with a slow ramp input on the error (if the block allows derivative on error).
3. If the proportional contribution *changes* when only $T_d$ changes, the block is interacting (series).
4. If only the ramp-dependent derivative contribution changes, the block is non-interacting (standard or parallel).

[Inference] Test results depend on how the block implements derivative (on error vs. measurement, filtering, and setpoint weighting), so interpret them together with the documentation.

**Vendor examples (verify in the current manuals, because names and defaults change between versions):**

| Platform family | Commonly documented behavior |
| --- | --- |
| IEC 61131-3 and CODESYS-style PID libraries | Usually standard-style (gain, integral time, derivative time) [Unverified] |
| Rockwell PID and PIDE | Offers dependent (ISA-style) and independent (parallel-style) selections [Unverified] |
| Siemens PID_Compact | Gain with integral and derivative times in seconds, standard-style [Unverified] |
| Some legacy PLC and DCS controllers | Series or interacting form, sometimes with integral in repeats per minute [Unverified] |

These entries are general descriptions. Confirm each against the current documentation for the specific instruction, version, and mode before use.

---

### Tuning-Rule Compatibility

Published tuning rules assume a specific form. Applying them to a different form without conversion produces incorrect parameters.

| Rule or method | Form it assumes (typical) | Note |
| --- | --- | --- |
| Ziegler–Nichols ultimate-gain PID rules | Standard form ($K_c = 0.6K_u$, $T_i = P_u/2$, $T_d = P_u/8$) | Using these values in a series block gives a more aggressive controller |
| Cohen–Coon | Standard form | Check the source for the form |
| Lambda (IMC) | PI most commonly, with PID variants in standard or series form depending on the source | The IMC-PID series-form variants are common in the literature |
| Relay autotune | Depends on the vendor's implementation | The result is returned in the block's own form |

The Ziegler–Nichols closed-loop rules for PID in standard form are:

$$K_c = 0.6\,K_u, \qquad T_i = \frac{P_u}{2}, \qquad T_d = \frac{P_u}{8}$$

where $K_u$ is the ultimate gain and $P_u$ is the ultimate period. Note that $T_i = 4T_d$ exactly, so the conversion boundary is touched: $\beta = 0$, and the series equivalent has a double real zero.

**Worked Example**

A loop reaches sustained oscillation at $K_u = 4.0$ and $P_u = 60\ \text{s}$. The standard-form Z-N values are:

$$K_c = 0.6 \times 4.0 = 2.4, \qquad T_i = \frac{60}{2} = 30\ \text{s}, \qquad T_d = \frac{60}{8} = 7.5\ \text{s}$$

Check $T_i \ge 4T_d$: $30 \ge 30$, which holds with equality, so $\beta = 0$.

Series-form equivalents:

$$K_c' = \frac{2.4(1+0)}{2} = 1.2, \qquad T_i' = \frac{30(1+0)}{2} = 15\ \text{s}, \qquad T_d' = \frac{30(1-0)}{2} = 15\ \text{s}$$

Parallel-form equivalents:

$$K_p = 2.4, \qquad K_i = \frac{2.4}{30} = 0.08\ \text{s}^{-1}, \qquad K_d = 2.4 \times 7.5 = 18$$

**Output**

| Form | Gain | Integral | Derivative |
| --- | --- | --- | --- |
| Standard | 2.4 | $T_i = 30\ \text{s}$ | $T_d = 7.5\ \text{s}$ |
| Series | 1.2 | $T_i' = 15\ \text{s}$ | $T_d' = 15\ \text{s}$ |
| Parallel | 2.4 | $K_i = 0.08\ \text{s}^{-1}$ | $K_d = 18$ |

Z-N tuning is known to produce aggressive, often oscillatory closed-loop behavior, so these values are a starting point that usually needs detuning. [Inference] The degree of detuning depends on the process.

---

### Practical Considerations

#### Choosing a Form in a New Design

| Consideration | Guidance |
| --- | --- |
| Interpretability | The standard form expresses $T_i$ and $T_d$ in time units that can be compared with process time constants and dead time |
| Independent adjustment | The parallel form lets each action be adjusted or disabled without affecting the others |
| Compatibility with existing tuning | Use the same form as the controller being replaced, or convert carefully |
| Software library | Use the form the block provides. Do not build a custom form without a reason |
| Operator and technician familiarity | A consistent form across the plant reduces tuning errors |

#### Migration Between Platforms

1. Identify the form, units, and sign convention in the **old** block.
2. Convert the existing tuning to standard form (as a neutral reference).
3. Convert from standard form to the **new** block's form and units.
4. Check the derivative filter, derivative-on-measurement, setpoint weighting, and anti-windup settings, because these also affect behavior.
5. Check the sample time of both controllers. Different execution periods change the discrete behavior.
6. Commission in manual, transfer to automatic with a small setpoint change, and compare the response with the old controller.
7. Record the old values, converted values, and final values in the loop documentation.

#### Documenting the Form

The loop documentation (instrument index, loop sheet, or tuning record) should state:

- The PID instruction name and firmware or library version
- The form (standard, parallel, or series) and equation
- Parameter units (seconds, minutes, repeats per minute)
- Controller action (direct or reverse)
- Derivative mode (on error or on measurement) and filter factor
- Sample time and task period
- Final tuning values

---

### Troubleshooting

| Symptom | Possible cause related to PID form |
| --- | --- |
| Loop oscillates after copying tuning from another controller | Different form or units, so effective gain or integral time differs |
| Integral action seems far too strong or far too weak | Integral entered in the wrong unit (minutes vs. seconds, or $K_i$ vs. $T_i$) |
| Adding derivative changes the response more than expected | Series (interacting) form, where derivative changes effective gain and integral time |
| Z-N or textbook tuning gives a very aggressive loop | Rule assumes standard form but the block uses series, or the rule is inherently aggressive |
| Conversion fails or gives complex numbers | $T_i < 4T_d$ in a standard-to-series conversion |
| Derivative behavior differs after migration | Different filter factor, derivative on error vs. measurement, or sample time |
| Integral action disappears when changing one parameter | Parallel form with $K_i$ set to zero, or a standard form with $T_i$ at its disable value |
| Same numbers give different response at different scan times | PID not running in a periodic task, or the sample time parameter does not match the real period |

---

### Common Mistakes

- Typing tuning values from one controller into another without checking the form.
- Treating "integral" parameters as interchangeable when one is a time ($T_i$) and the other is a gain ($K_i$) or a rate (repeats per minute).
- Ignoring unit differences (seconds vs. minutes) between blocks.
- Assuming series and standard forms are the same when derivative time is a significant fraction of integral time.
- Attempting standard-to-series conversion with $T_i < 4T_d$ and silently forcing a result.
- Applying published tuning rules without noting which form they were derived for.
- Converting $K_c$, $T_i$, and $T_d$ but forgetting the derivative filter, setpoint weighting, or derivative-on-measurement settings.
- Leaving the form undocumented, so later maintainers retune with the wrong equations.
- Using a custom PID implementation in which the form is not documented.
- Assuming that equivalent parameters give identical behavior when the sample time, filtering, or anti-windup differ.

---

### Review Checklist

| Check | Done |
| --- | --- |
| The PID block's form (standard, parallel, or series) is identified from documentation | ☐ |
| Parameter units are confirmed (seconds, minutes, repeats per minute, or gain per second) | ☐ |
| The sign convention and controller action are confirmed by a manual test | ☐ |
| Existing tuning has been converted to the target form where needed | ☐ |
| For standard-to-series conversion, $T_i \ge 4T_d$ is verified | ☐ |
| Derivative filter, derivative-on-measurement, and setpoint weighting are checked | ☐ |
| Sample time matches the real task period | ☐ |
| Anti-windup and bumpless transfer behavior is verified | ☐ |
| Old and new response are compared on a small setpoint step | ☐ |
| The form and final parameters are recorded in the loop documentation | ☐ |

---

**Conclusion**

Parallel, standard, and series PID forms implement the same three control actions but define their tuning parameters differently. The parallel form gives each action an independent gain, the standard form scales all actions with a single gain and expresses integral and derivative as times, and the series form multiplies a PI and a PD element, which causes derivative time to alter the effective gain and integral time. The forms are related by exact algebraic conversions, with the one restriction that a standard-form controller has a real series equivalent only when $T_i \ge 4T_d$. Because vendors differ in form, units, filtering, and sign conventions, correct PLC tuning depends on identifying the form of the specific block, converting parameters rather than copying them, and verifying behavior with a controlled test before relying on automatic control.

**Related Topics**

- PID tuning methods (Ziegler–Nichols, Cohen–Coon, lambda/IMC, relay autotune)
- Derivative filtering and derivative on measurement
- Setpoint weighting and two-degree-of-freedom PID
- Anti-windup and bumpless transfer techniques
- Velocity (incremental) versus positional PID algorithms
- Vendor PID instructions and parameter mapping
- Proportional band, reset rate, and legacy controller units
- PID in the frequency domain: zeros, phase lead, and phase lag
- Process identification from step tests (FOPDT)
- PLC periodic tasks and sample-time effects on discrete PID
- Loop documentation and tuning records