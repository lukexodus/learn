## Significant Figures, Rounding, and Numerical Error


### Overview

Every number in a PLC program approximates something real. A measured temperature carries sensor uncertainty, an analog input is quantized to a finite number of counts, and a `REAL` variable stores only about seven significant decimal digits. **Significant figures**, **rounding**, and **numerical error analysis** answer three practical questions: how many digits carry meaning, how to discard the rest correctly, and how errors grow as values pass through scaling, arithmetic, and accumulation.

| Area | Typical PLC-Related Concern |
| --- | --- |
| Analog scaling | Converting raw counts to engineering units without losing resolution |
| Displayed values | Showing enough digits without implying false precision |
| Totalizers and counters | Floating-point stall and accumulation drift |
| Integer arithmetic | Overflow and truncation in division; scaling order |
| Comparisons | Equality tests on floating-point values |
| Control algorithms | Round-off in PID integral terms, derivative noise |
| Recipes and setpoints | Decimal values that binary cannot represent exactly |
| Reporting and billing | Rounding rules for batch weights, energy, and custody quantities |
| Safety and limits | Rounding direction for alarm and trip limits |

**Key Points**

- Resolution, accuracy, and displayed digits are three different things. A six-digit display does not make a transmitter accurate to six digits.
- Round once, at the end of a calculation or at a defined output boundary, not at every intermediate step.
- Floating-point numbers are binary approximations. Many decimal values (for example, 0.1) have no exact binary representation.
- Integer arithmetic is exact within its range, but division truncates and overflow is handled differently by each platform (wrap, saturate, or fault). Confirm behavior in the controller documentation.

---

### Accuracy, Precision, Resolution, and Uncertainty

| Term | Meaning | Example |
| --- | --- | --- |
| Accuracy | Closeness of a measurement to the true value | Transmitter reads 50.3 when the true value is 50.0 |
| Precision (repeatability) | Closeness of repeated measurements to each other | Readings 50.31, 50.29, 50.30 |
| Resolution | Smallest change the system can represent or detect | One count of a 12-bit ADC |
| Uncertainty | Quantified doubt about a result, usually $\pm$ with a stated confidence | $50.3 \pm 0.2$ at about 95 % |
| Bias (systematic error) | Consistent offset in one direction | Uncorrected zero shift |
| Random error | Scatter that varies from reading to reading | Electrical noise |

A measurement can be precise but inaccurate (tight scatter, wrong offset) or accurate on average but imprecise (wide scatter around the true value). Resolution limits both, because a signal cannot be known more finely than one count.

**Example 1: Resolution of an analog input.** A 12-bit input spanning 4–20 mA (16 mA of span) has $2^{12} = 4096$ counts.

$$\text{Resolution} = \frac{16\ \text{mA}}{4096} = 3.906\ \mu\text{A per count}$$

If that signal represents 0–10 bar, one count equals $10/4096 = 0.00244$ bar. Reporting the pressure as 5.123456 bar is meaningless, since digits below roughly 0.002 bar are not resolved. Whether even that resolution is real depends on transmitter accuracy and noise. [Inference] Effective resolution is usually lower than the nominal ADC bit count because of noise.

---

### Significant Figures

#### Definition and Counting Rules

**Significant figures** are the digits of a number that carry meaningful information about its precision: all certain digits plus the first uncertain one.

| Rule | Example | Sig. Figs |
| --- | --- | --- |
| Nonzero digits are always significant | 7.382 | 4 |
| Zeros between nonzero digits are significant | 2.0705 | 5 |
| Leading zeros are not significant | 0.00430 | 3 |
| Trailing zeros after a decimal point are significant | 4.500 | 4 |
| Trailing zeros in a whole number without a decimal point are ambiguous | 1500 | 2 to 4 |
| Scientific notation removes the ambiguity | $1.50\times10^3$ | 3 |
| Exact numbers (counts, defined constants) have unlimited significant figures | 12 parts, 60 s/min | unlimited |

Writing $1.500\times10^3$ states four significant figures; writing $1.5\times10^3$ states two. In engineering documents, scientific notation or an explicit uncertainty ($1500 \pm 5$) avoids the ambiguity.

#### Rules for Arithmetic

**Multiplication and division:** the result carries as many significant figures as the factor with the **fewest** significant figures.

$$12.34 \times 2.1 = 25.914 \;\Rightarrow\; 26\ \ (\text{2 sig. figs})$$

**Addition and subtraction:** the result is limited by the **least precise decimal place** (the fewest decimal places).

$$125.4 + 3.27 = 128.67 \;\Rightarrow\; 128.7\ \ (\text{1 decimal place})$$

**Subtraction of nearly equal numbers** loses significant figures sharply:

$$100.52 - 100.49 = 0.03\quad(\text{one sig. fig. remains from two five-figure numbers})$$

This is called **cancellation**, and it is a major source of numerical trouble in calculations such as differences of large totals or pressure drops computed from two absolute readings.

**Logarithms:** for $\log_{10}(x)$, the number of decimal places in the result equals the number of significant figures in $x$. For example, $\log_{10}(2.45\times10^{3}) = 3.389$.

**Powers and roots:** a single power or root keeps the significant figures of the input. Example: $\sqrt{2.5\times10^{2}} = 16$ (2 sig. figs).

**Intermediate steps:** carry at least one or two guard digits beyond the final required precision, then round only at the end.

**Example 2: Flow calculation.** A rectangular channel has width $= 1.25$ m (3 s.f.), depth $= 0.40$ m (2 s.f.), and velocity $= 1.8$ m/s (2 s.f.):

$$Q = 1.25 \times 0.40 \times 1.8 = 0.900\ \text{m}^3/\text{s}\;\Rightarrow\;0.90\ \text{m}^3/\text{s}\ \ (\text{2 s.f.})$$

**Output**

```text
Raw product       = 0.900
Reported (2 s.f.) = 0.90 m3/s
```

**Key Points**

- Significant-figure rules are a simplified shorthand. Rigorous work propagates uncertainty explicitly (see Error Propagation below).
- Exactly defined constants and conversion factors (such as 1 in = 25.4 mm) do not limit significant figures.
- Calibration certificates, datasheets, and standards state the uncertainty to carry. Follow them in preference to rules of thumb.

#### Decimal Places Versus Significant Figures

| Quantity | Decimal Places | Significant Figures |
| --- | --- | --- |
| 0.0450 | 4 | 3 |
| 450.0 | 1 | 4 |
| 12.340 | 3 | 5 |
| $6.02\times10^{23}$ | not applicable | 3 |

HMI numeric fields are normally specified in **decimal places**, not significant figures, so choose the decimal count from the instrument resolution and engineering convention for each tag.

---

### Rounding

#### Common Rounding Methods

| Method | Rule | Example (to 0 decimals) |
| --- | --- | --- |
| Truncation (toward zero) | Discard digits | $2.9 \to 2$; $-2.9 \to -2$ |
| Floor (toward $-\infty$) | Largest integer $\le x$ | $2.9 \to 2$; $-2.1 \to -3$ |
| Ceiling (toward $+\infty$) | Smallest integer $\ge x$ | $2.1 \to 3$; $-2.9 \to -2$ |
| Round half up | Ties go up | $2.5 \to 3$; $-2.5 \to -2$ |
| Round half away from zero | Ties go away from zero | $2.5 \to 3$; $-2.5 \to -3$ |
| Round half to even (banker's rounding) | Ties go to the nearest even digit | $2.5 \to 2$; $3.5 \to 4$ |

Round-half-to-even is the default rounding mode of IEEE 754 arithmetic and avoids a systematic upward bias when many ties are rounded. Round-half-away-from-zero is common in commercial convention. The mode used by a particular PLC conversion instruction (`REAL_TO_INT`, `ROUND`, `TRUNC`, or a vendor equivalent) differs between platforms, so test it with values such as 2.5, 3.5, and -2.5 on the target controller. [Inference] Behavior may also vary with firmware revision.

**Example 3: Effect of tie-breaking.** Rounding the values $0.5, 1.5, 2.5, 3.5$ to integers:

| Method | Results | Sum |
| --- | --- | --- |
| Exact sum |  | 8.0 |
| Round half up | 1, 2, 3, 4 | 10 |
| Round half to even | 0, 2, 2, 4 | 8 |

Half-up rounding creates a bias of +2 over four values. Half-to-even preserves the sum here.

#### Rounding to a Given Number of Decimals

$$x_{rounded} = \frac{\operatorname{round}(x\cdot10^{d})}{10^{d}}$$

```iecst
// Round Value to Decimals places (half away from zero)
Scale := 1.0;
FOR I := 1 TO Decimals DO
    Scale := Scale * 10.0;
END_FOR;

IF Value >= 0.0 THEN
    Rounded := LREAL_TO_REAL(DINT_TO_LREAL(LREAL_TO_DINT(TRUNC(Value * Scale + 0.5))) / Scale);
ELSE
    Rounded := LREAL_TO_REAL(DINT_TO_LREAL(LREAL_TO_DINT(TRUNC(Value * Scale - 0.5))) / Scale);
END_IF;
```

`TRUNC` returns an integer type in IEC 61131-3, so convert back to floating point explicitly before dividing, or the division may be performed on integers. Values whose scaled magnitude exceeds the `DINT` range (about $2.1\times10^9$) overflow, so guard against large values or many decimals. Exact conversion function names and implicit typing rules vary by platform.

#### Rounding Direction in Engineering Decisions

| Situation | Preferred Direction |
| --- | --- |
| Alarm and trip limits for safety | Toward the conservative (safer) side |
| Required material, time, or capacity | Round up (ceiling) |
| Available capacity or allowable load | Round down (floor) |
| Billing or custody totals | Follow the contract or regulation |
| Statistical or general reporting | Half away from zero or half to even, documented |

**Example 4: Round up versus nearest.** A recipe needs 3.2 containers of additive and containers cannot be split. Required containers $= \lceil 3.2 \rceil = 4$, not $\operatorname{round}(3.2) = 3$.

#### Double Rounding

Rounding a value that was already rounded to an intermediate precision can give a different answer than rounding once. For example, $2.4499 \to 2.45 \to 2.5$ (two successive roundings) versus the correct $2.4499 \to 2.4$. Always round from the original, unrounded value.

#### Round-Off Error Bounds

Rounding to $d$ decimal places introduces a maximum error of:

$$|e| \le 0.5\times10^{-d}$$

When many rounded values are summed, the worst-case error grows linearly with the count $n$ as $n\cdot 0.5\times10^{-d}$, while independent random errors grow roughly as $\sqrt{n}\cdot 0.29\times10^{-d}$, since the standard deviation of a uniform rounding error is $10^{-d}/\sqrt{12}$.

**Example 5: Summing rounded line items.** 1000 line items, each rounded to 0.01, have a worst-case total error of $1000\times0.005 = 5.00$, while the typical random error is about $\sqrt{1000}\times0.00289 = 0.091$. If totals must agree exactly with the sum of displayed items (invoices, batch reports), use a reconciliation rule such as carrying the rounding remainder forward.

---

### Absolute, Relative, and Percent Error

For a true (or reference) value $x_{true}$ and an approximate value $x_{approx}$:

$$\varepsilon_{abs} = |x_{approx} - x_{true}|$$



$$\varepsilon_{rel} = \frac{|x_{approx} - x_{true}|}{|x_{true}|},\qquad \varepsilon_{\%} = 100\,\varepsilon_{rel}$$

Instrument specifications express error in several ways:

| Specification | Meaning | Effect on Small Readings |
| --- | --- | --- |
| % of reading | Error scales with the measured value | Constant relative error |
| % of full scale (span) | Error is fixed in engineering units | Relative error rises as the reading falls |
| % of span plus % of reading | Combined | Both terms apply |
| Digits / counts | Fixed number of display counts | Dominates at low readings |

**Example 6: Percent of span versus percent of reading.** A pressure transmitter spanning 0–10 bar is specified as $\pm0.25\ \%$ of span.

- Absolute error band: $\pm0.025$ bar at every point
- At 8 bar: relative error $= 0.025/8 = 0.31\ \%$
- At 0.5 bar: relative error $= 0.025/0.5 = 5\ \%$

Using such a transmitter in the bottom 5 % of its range gives poor relative accuracy even though it is within specification. Selecting a span suited to the operating range preserves accuracy.

**Output**

```text
Error band                 = +/- 0.025 bar
Relative error at 8 bar    = 0.31 %
Relative error at 0.5 bar  = 5.0 %
```

---

### Error Propagation

When a result $f$ is computed from independent inputs $x, y, \dots$ with standard uncertainties $u_x, u_y, \dots$, the combined uncertainty depends on the sensitivity of $f$ to each input.

#### General Formula (Independent Inputs)

$$u_f = \sqrt{\left(\frac{\partial f}{\partial x}\,u_x\right)^2 + \left(\frac{\partial f}{\partial y}\,u_y\right)^2 + \cdots}$$

#### Common Special Cases

| Operation | Result Uncertainty (independent inputs) |
| --- | --- |
| $f = x + y$ or $x - y$ | $u_f = \sqrt{u_x^2 + u_y^2}$ |
| $f = x\cdot y$ or $x/y$ | $\dfrac{u_f}{|f|} = \sqrt{\left(\dfrac{u_x}{x}\right)^2 + \left(\dfrac{u_y}{y}\right)^2}$ |
| $f = x^n$ | $\dfrac{u_f}{|f|} = |n|\,\dfrac{u_x}{|x|}$ |
| $f = kx$ (constant $k$) | $u_f = |k|\,u_x$ |
| $f = \sqrt{x}$ | $\dfrac{u_f}{|f|} = \tfrac12\dfrac{u_x}{|x|}$ |

If errors are **correlated** (for example, two sensors sharing the same reference or supply), the independent-input formula can understate or overstate the true uncertainty. Perfectly correlated bias errors partly cancel in a difference. [Inference] Whether errors are independent is an engineering judgment based on the measurement design.

**Example 7: Differential pressure from two absolute transmitters.** $P_1 = 5.00$ bar and $P_2 = 4.90$ bar, each with $u = 0.0125$ bar.

- $\Delta P = 0.10$ bar
- $u_{\Delta P} = \sqrt{0.0125^2 + 0.0125^2} = 0.01768$ bar
- Relative uncertainty of the difference: $0.01768/0.10 = 17.7\ \%$

Each input is accurate to 0.25 %, yet the difference is uncertain by almost 18 %. This is the standard argument for a dedicated differential-pressure transmitter instead of subtracting two large absolute readings.

**Example 8: Flow through an orifice.** Flow is proportional to $\sqrt{\Delta P}$. If $\Delta P$ has a relative uncertainty of $2\ \%$:

$$\frac{u_Q}{Q} = \tfrac12 \times 2\ \% = 1\ \%$$

Taking a square root halves the relative uncertainty. At low flow, however, the DP signal is small, so its relative uncertainty is large and the flow measurement degrades at the bottom of the range.

**Example 9: Volume from tank geometry.** For a cylindrical tank, $V = \pi r^2 h$ with $r = 1.500$ m ($u_r/r = 0.2\ \%$) and $h = 2.40$ m ($u_h/h = 0.5\ \%$):

$$\frac{u_V}{V} = \sqrt{(2\times0.2)^2 + 0.5^2} = \sqrt{0.16 + 0.25} = 0.640\ \%$$

The radius enters squared, so its uncertainty is doubled.

**Output**

```text
Relative uncertainty of V = 0.64 %
V = pi * 1.5^2 * 2.40 = 16.96 m3  (about +/- 0.11 m3)
```

#### Worst-Case Versus Statistical Combination

| Method | Formula | Characteristic |
| --- | --- | --- |
| Worst-case (linear sum) | $u_{wc} = \sum |c_i u_i|$ | Conservative; assumes all errors align |
| Root-sum-square (RSS) | $u_{rss} = \sqrt{\sum (c_i u_i)^2}$ | Typical for independent random errors |

For three independent contributions of $0.10$, $0.10$, and $0.05\ \%$, the worst-case sum is $0.25\ \%$ and the RSS is $0.15\ \%$. Safety and regulated applications may prescribe which method to use.

---

### Numerical Representation in PLCs

#### Integer Data Types

| Type | Bits | Range | Notes |
| --- | --- | --- | --- |
| `SINT` | 8 | $-128$ to $127$ | Signed |
| `USINT`/`BYTE` | 8 | $0$ to $255$ | Unsigned |
| `INT` | 16 | $-32{,}768$ to $32{,}767$ | Common for raw analog counts |
| `UINT`/`WORD` | 16 | $0$ to $65{,}535$ | Unsigned |
| `DINT` | 32 | $-2{,}147{,}483{,}648$ to $2{,}147{,}483{,}647$ | Counters, timers |
| `UDINT`/`DWORD` | 32 | $0$ to $4{,}294{,}967{,}295$ | Unsigned |
| `LINT` | 64 | about $\pm9.22\times10^{18}$ | Long counters, timestamps |

Integer addition, subtraction, and multiplication are exact within range. **Overflow** occurs when the true result is out of range. Depending on the platform, the result may wrap around, saturate, or set a fault or overflow flag. Do not rely on wrap-around unless it is documented for the target.

**Integer division truncates** toward zero:

$$7/2 = 3,\qquad -7/2 = -3$$

The remainder is available through `MOD`.

#### Floating-Point Types (IEEE 754)

| Type | Bits | Significand Precision | Approx. Decimal Digits | Approx. Range |
| --- | --- | --- | --- | --- |
| `REAL` | 32 | 24 bits | 6 to 7 | $\pm1.18\times10^{-38}$ to $\pm3.4\times10^{38}$ (normalized) |
| `LREAL` | 64 | 53 bits | 15 to 16 | $\pm2.23\times10^{-308}$ to $\pm1.8\times10^{308}$ (normalized) |

A floating-point number is stored as $(-1)^s\times m\times2^e$. Key consequences:

- **Machine epsilon** (spacing between 1.0 and the next representable number): $\epsilon_{32} = 2^{-23}\approx1.19\times10^{-7}$ and $\epsilon_{64} = 2^{-52}\approx2.22\times10^{-16}$.
- **Unit roundoff** (maximum relative error per operation under round-to-nearest) is $\epsilon/2$: about $6\times10^{-8}$ for `REAL`.
- **Absolute spacing grows with magnitude.** Near a value $x$, the gap between adjacent `REAL` numbers is about $|x|\cdot1.19\times10^{-7}$.

| Value Magnitude | Approx. `REAL` Spacing |
| --- | --- |
| 1 | $1.2\times10^{-7}$ |
| 1,000 | $6.1\times10^{-5}$ |
| 1,000,000 | $0.0625$ |
| 16,777,216 ($2^{24}$) | $2$ |

Integers are represented exactly in `REAL` only up to $2^{24} = 16{,}777{,}216$. Above that, not every integer is representable, and a 32-bit `REAL` counter incremented by 1 stops counting at 16,777,216, because $16{,}777{,}216 + 1$ rounds back to $16{,}777{,}216$.

**Example 10: Counter stall.** A `REAL` variable holding 16,777,216 has `Count := Count + 1.0` evaluated, and the stored result is still 16,777,216. Use `DINT`/`UDINT`/`LINT` for counting and reserve `REAL` for measured quantities.

#### Special Floating-Point Values

| Value | Origin | Behavior |
| --- | --- | --- |
| $+\infty$, $-\infty$ | Overflow, division of a nonzero number by zero | Propagates through arithmetic |
| NaN (not a number) | $0/0$, $\sqrt{-1}$, $\infty-\infty$ | Comparisons with NaN are false; propagates to dependent results |
| Subnormal (denormal) | Very small values near zero | Reduced precision; may be slow on some hardware |

[Inference] How a controller reacts to NaN, infinity, or invalid operations (continue, set a flag, raise a minor fault, or stop the task) is platform-specific. Guard inputs and divisors so these values never arise, and check outputs with the platform's validity test where available.

#### Decimal Fractions and Binary

Values such as $0.1$, $0.2$, and $0.3$ cannot be stored exactly in binary floating point. In IEEE 754 double precision, $0.1+0.2$ is not exactly $0.3$ (the stored result differs by about $5.6\times10^{-17}$). In `REAL`, a loop that adds $0.1$ ten times does not necessarily yield exactly $1.0$.

**Example 11: Repeated addition.** Adding $0.1$ ten times in `REAL` rounds to the nearest representable value at every step, so the final result can differ from $1.0$ by roughly $10^{-7}$ depending on the rounding path. A test `IF Sum = 1.0` can therefore fail. Use a tolerance comparison.

---

### Floating-Point Comparison

#### Never Test Floating-Point Equality Directly

Use an **absolute tolerance** when values lie near a known scale, a **relative tolerance** otherwise, or both:

$$|a - b| \le \max\big(\text{abs\_tol},\ \text{rel\_tol}\cdot\max(|a|,|b|)\big)$$

```iecst
FUNCTION APPROX_EQ : BOOL
VAR_INPUT
    A       : REAL;
    B       : REAL;
    AbsTol  : REAL;     // e.g. 1.0E-6
    RelTol  : REAL;     // e.g. 1.0E-5
END_VAR
VAR
    Diff    : REAL;
    Scale   : REAL;
END_VAR

Diff  := ABS(A - B);
Scale := MAX(ABS(A), ABS(B));
APPROX_EQ := Diff <= MAX(AbsTol, RelTol * Scale);
END_FUNCTION
```

#### Practical Alternatives

| Technique | Use |
| --- | --- |
| Compare with `<=` / `>=` instead of `=` | Threshold and limit logic |
| Use hysteresis (deadband) on thresholds | Prevents chatter around a limit from noise and round-off |
| Compare scaled integers | Exact comparison of fixed-point quantities |
| Use `ABS(A - B) < tol` with tolerance set by instrument resolution | Setpoint-reached tests |

**Example 12: Setpoint reached.** A temperature setpoint of 150.0 °C is "reached" when $|PV - SP| \le 0.5$ °C has held for 10 s, not when $PV = SP$ exactly. The tolerance (0.5 °C) is set from sensor resolution and noise, and the timer prevents flicker.

---

### Scaling and Fixed-Point Arithmetic

#### Linear Analog Scaling

To convert a raw count $N$ (range $N_{min}$ to $N_{max}$) into engineering units $EU$ (range $EU_{min}$ to $EU_{max}$):

$$EU = EU_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(EU_{max} - EU_{min})$$

**Example 13: 4–20 mA scaling.** Some analog modules map 4–20 mA to counts 6,400–32,000 (the mapping is module-specific; confirm it in the module documentation). For a 0–150 °C transmitter and a raw count of 19,200:

$$EU = 0 + \frac{19200 - 6400}{32000 - 6400}\times150 = \frac{12800}{25600}\times150 = 75.0\ ^\circ\text{C}$$

**Output**

```text
Temperature = 75.0 degC
```

#### Order of Operations with Integers

Integer scaling must **multiply before dividing** to avoid truncating away resolution, while keeping the intermediate product within range.

| Expression | Result | Problem |
| --- | --- | --- |
| `(N / 25600) * 150` with $N=12800$ (integers) | $0 \times 150 = 0$ | Division truncates to 0 first |
| `(N * 150) / 25600` in 16-bit `INT` | Overflow | $12800\times150 = 1{,}920{,}000$ exceeds 32,767 |
| `(N * 150) / 25600` in `DINT` | 75 | Correct; the wider type holds the product |

Promote operands to `DINT` (or `LINT`) before multiplying:

```iecst
// Scale to tenths of a degree using 32-bit integer math
Temp_x10 := (INT_TO_DINT(Raw - 6400) * 1500) / 25600;     // units of 0.1 degC
```

The constant `1500` represents $150.0\ ^\circ\text{C}$ in tenths. The product `12800 * 1500 = 19,200,000` fits in `DINT`. [Inference] Mixed-width expression typing differs among vendors, so confirm that the expression is evaluated in 32 bits on your platform.

#### Fixed-Point Representation

A fixed-point value stores a real number as an integer multiplied by a fixed scale factor. A temperature of $75.3\ ^\circ$C stored as `753` with an implicit scale of $0.1$ is a fixed-point value with one decimal place.

| Property | Fixed-Point Integer | `REAL` Floating-Point |
| --- | --- | --- |
| Resolution | Uniform across the range | Varies with magnitude |
| Rounding | Explicit and controlled | Implicit (IEEE 754) |
| Exactness of decimals | Exact (as scaled integers) | Not exact |
| Overflow risk | Limited range; must be checked | Very large range |
| Speed on small CPUs | Often faster | Slower without an FPU |

Fixed-point is common for recipe values, currency, and totals where exact decimal behavior and reproducibility matter.

#### Rounding in Integer Division

Integer division truncates. To round to the nearest integer when dividing a non-negative $a$ by a positive $b$:

$$\operatorname{round}\!\left(\frac{a}{b}\right) = \frac{a + b/2}{b}\quad(\text{integer division},\ a \ge 0)$$

**Example 14:** For $a = 758$, $b = 10$: $(758+5)/10 = 76$, whereas plain truncation gives $75$. For $a = 753$: $(753+5)/10 = 75$, the same as truncation.

---

### Accumulated Error

#### Summation Error and Totalizer Stall

Adding a small increment $\delta$ to a large total $T$ in floating point loses the increment when $\delta$ is less than half the spacing of representable values near $T$.

**Example 15: `REAL` totalizer.** At $T = 1{,}000{,}000$ L, the spacing is $0.0625$ L. An increment of $0.02$ L per scan is smaller than half the spacing ($0.03125$), so `T + 0.02` rounds to `T` and the total stops increasing. With `LREAL`, the spacing at $10^6$ is about $1.2\times10^{-10}$, so the increment is retained.

| Technique | Description |
| --- | --- |
| Use `LREAL` for accumulators | Widens the significand to about 15–16 digits |
| Split into integer plus fraction | Carry whole units in `DINT`, fractions in `REAL`, move the carry on overflow |
| Kahan (compensated) summation | Track a running correction to recover lost low-order bits |
| Pulse totalization | Count pulses as integers; scale only for display |
| Periodic reset with archiving | Store totals per batch or day in a historian |

**Kahan summation** keeps a compensation term $c$:

$$y = x_i - c,\qquad t = S + y,\qquad c = (t - S) - y,\qquad S = t$$

```iecst
Y := X - C;
T := Sum + Y;
C := (T - Sum) - Y;
Sum := T;
```

Aggressive compiler optimization can algebraically eliminate the compensation term in some toolchains. [Inference] PLC compilers generally do not reorder floating-point operations this way, but confirm on the target platform.

#### Integration Drift

Numerical integration of a signal with a small constant offset $b$ accumulates error linearly:

$$\varepsilon(t) = b\,t$$

Quantization noise and round-off can add a random-walk component that grows approximately as $\sqrt{t}$. Countermeasures include a low-signal cutoff, periodic re-zeroing, and reconciliation against an independent measurement.

**Example 16: Truncation bias in an integrator.** A flow signal is quantized in $0.1$ L/min steps and the values are truncated instead of rounded. The mean truncation bias is about $-0.05$ L/min. Over 30 days: $0.05\times60\times24\times30 = 2160$ L of accumulated bias. Rounding to nearest removes most of this systematic bias.

#### Catastrophic Cancellation

Subtracting nearly equal numbers preserves the absolute error but removes the leading digits, so the relative error explodes. Algebraic rearrangement can avoid it.

**Example 17: Quadratic roots.** For $x^2 - 1000\,x + 1 = 0$, the small root computed as $\dfrac{1000 - \sqrt{1000^2 - 4}}{2}$ subtracts two nearly equal numbers. The equivalent form $\dfrac{2}{1000 + \sqrt{1000^2 - 4}}$ avoids the cancellation and keeps full precision. The true small root is approximately $0.001000001$.

**Example 18: Variance.** The textbook formula $\dfrac{1}{n}\sum x_i^2 - \bar x^2$ subtracts two large, nearly equal quantities when the data have a large mean and small spread, and in `REAL` it can return a negative variance. A running algorithm (Welford's method, with $\delta = x_k - \bar x_{k-1}$, $\bar x_k = \bar x_{k-1} + \delta/k$, $M_{2,k} = M_{2,k-1} + \delta(x_k - \bar x_k)$) avoids this.

#### Ill-Conditioned Problems

A problem is **ill-conditioned** when small input changes cause large output changes, regardless of the algorithm used. The **condition number** of a function $f$ at $x$ is approximately:

$$\kappa = \left|\frac{x\,f'(x)}{f(x)}\right|$$

A relative input error $\epsilon$ then produces roughly $\kappa\,\epsilon$ relative output error.

| Function | Condition Number | Danger Zone |
| --- | --- | --- |
| $f(x) = \sqrt{x}$ | $0.5$ | Well-conditioned |
| $f(x) = x^n$ | $|n|$ | Large $n$ amplifies error |
| $f(x) = 1/x$ | $1$ | Relative error is fine, but division near zero is still dangerous in practice |
| $f(x) = \tan x$ | $\dfrac{2x}{\sin 2x}$ | Near $x = \pi/2$ |
| $f(x) = \arccos x$ | $\dfrac{x}{\sqrt{1-x^2}\,\arccos x}$ | Near $x = \pm1$ |
| Subtraction $x - y$ | $\dfrac{|x| + |y|}{|x - y|}$ | When $x \approx y$ |

---

### Truncation Error and Numerical Methods

**Truncation error** (also called discretization or method error) arises when a continuous operation is replaced by a finite approximation. It exists even in perfect arithmetic.

| Operation | Approximation | Order of Truncation Error |
| --- | --- | --- |
| Derivative, backward difference | $\dfrac{y_k - y_{k-1}}{\Delta t}$ | $O(\Delta t)$ |
| Derivative, central difference | $\dfrac{y_{k+1} - y_{k-1}}{2\Delta t}$ | $O(\Delta t^2)$ |
| Integral, rectangular rule | $\sum y_k\Delta t$ | $O(\Delta t)$ |
| Integral, trapezoidal rule | $\sum \tfrac{y_k + y_{k-1}}{2}\Delta t$ | $O(\Delta t^2)$ |
| Integral, Simpson's rule | Piecewise parabolic | $O(\Delta t^4)$ |
| Function by Taylor series | Truncated after $n$ terms | Depends on the argument and $n$ |

Reducing $\Delta t$ cuts truncation error but raises round-off error (more operations, and differences of closer values). The total error has a minimum at an intermediate step size:

$$\text{Total error} \approx \underbrace{C_1\,\Delta t^{p}}_{\text{truncation}} + \underbrace{\dfrac{C_2\,\epsilon}{\Delta t}}_{\text{round-off (derivative)}}$$

**Example 19: Taylor series for sine.** For small angles, $\sin\theta\approx\theta - \theta^3/6$. At $\theta = 0.3$ rad the exact value is $0.295520$ and the approximation is $0.3 - 0.0045 = 0.295500$, a truncation error of about $2.0\times10^{-5}$ (roughly $0.007\ \%$). At $\theta = 1.0$ rad the same two-term formula gives $0.8333$ versus the exact $0.8415$ (about $1\ \%$ error).

**Example 20: Euler discretization of a lag.** For a first-order lag with $T_s = 0.1$ s and $\tau = 0.5$ s, backward Euler uses $\alpha = T_s/(\tau+T_s) = 0.1667$, while the exact discretization uses $1 - e^{-T_s/\tau} = 0.1813$. The difference (about $8\ \%$ in the coefficient) is truncation error and shrinks as $T_s/\tau$ shrinks.

#### Sampling and Quantization Error

Quantizing an analog signal to a step $q$ produces an error approximately uniformly distributed between $-q/2$ and $+q/2$ (when the signal exercises many steps):

$$\sigma_q = \frac{q}{\sqrt{12}}\approx0.289\,q$$

For an ideal $N$-bit converter and a full-scale sine wave, quantization noise limits the signal-to-noise ratio to approximately $6.02N + 1.76$ dB. Real converters have a lower **effective number of bits (ENOB)** because of noise and distortion. [Inference] Datasheet ENOB values depend on input frequency and operating conditions.

Averaging $N$ conversions reduces random noise by about $\sqrt{N}$. It can recover resolution below one count only if noise (dither) of roughly one count in amplitude is present to randomize the quantization. If a perfectly stable input sits exactly between two counts, averaging cannot improve the resolution.

---

### Numerical Error Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Error Sources Along a Measurement Chain (svg_diagram)</text>
<rect x="15" y="60" width="115" height="55" />
<text x="30" y="84" fill="currentColor" stroke="none">Sensor</text>
<text x="30" y="102" fill="currentColor" stroke="none">accuracy, drift</text>
<rect x="165" y="60" width="115" height="55" />
<text x="180" y="84" fill="currentColor" stroke="none">Signal / noise</text>
<text x="180" y="102" fill="currentColor" stroke="none">wiring, EMI</text>
<rect x="315" y="60" width="115" height="55" />
<text x="330" y="84" fill="currentColor" stroke="none">ADC</text>
<text x="330" y="102" fill="currentColor" stroke="none">quantization</text>
<rect x="465" y="60" width="115" height="55" />
<text x="480" y="84" fill="currentColor" stroke="none">PLC math</text>
<text x="480" y="102" fill="currentColor" stroke="none">round-off, scaling</text>
<rect x="600" y="60" width="90" height="55" />
<text x="612" y="84" fill="currentColor" stroke="none">Display</text>
<text x="612" y="102" fill="currentColor" stroke="none">rounding</text>
<line x1="130" y1="87" x2="165" y2="87" />
<polygon points="165,87 157,83 157,91" fill="currentColor" />
<line x1="280" y1="87" x2="315" y2="87" />
<polygon points="315,87 307,83 307,91" fill="currentColor" />
<line x1="430" y1="87" x2="465" y2="87" />
<polygon points="465,87 457,83 457,91" fill="currentColor" />
<line x1="580" y1="87" x2="600" y2="87" />
<polygon points="600,87 592,83 592,91" fill="currentColor" />
<text x="15" y="160" fill="currentColor" stroke="none">Systematic: calibration offset, gain error, truncation bias</text>
<text x="15" y="180" fill="currentColor" stroke="none">Random: noise, quantization jitter</text>
<text x="15" y="200" fill="currentColor" stroke="none">Computation: round-off, truncation (method) error, overflow</text>
<text x="15" y="225" fill="currentColor" stroke="none">Combined uncertainty (independent sources): u_total = sqrt(u1^2 + u2^2 + ... + un^2)</text>
</svg>

```mermaid
flowchart TD
    A["Raw measurement"] --> B["Validate range and quality bit"]
    B --> C["Scale to engineering units (multiply before divide, wide type)"]
    C --> D["Process in REAL or LREAL (carry guard digits)"]
    D --> E{"Accumulating?"}
    E -- "Yes" --> F["Use LREAL, integer counts, or compensated sum"]
    E -- "No" --> G["Apply filtering or control math"]
    F --> G
    G --> H["Compare with tolerance and hysteresis, never exact equality"]
    H --> I["Round once at the output boundary"]
    I --> J["Display with decimals matching instrument resolution"]
    I --> K["Archive full-precision value to historian"]
```

---

### Practical Guidelines for PLC Programming

#### Choosing Data Types

| Quantity | Recommended Type | Reason |
| --- | --- | --- |
| Event, part, or pulse counts | `DINT`/`UDINT`/`LINT` | Exact; no float stall |
| Raw analog counts | `INT`/`UINT`/`DINT` | Matches module format |
| Measured process values | `REAL` | Sufficient for typical sensor resolution |
| Long-running totals, accumulated energy or volume | `LREAL` or integer plus fraction | Avoids stall and drift |
| Statistics accumulators, integrators | `LREAL` | Reduces round-off |
| Currency, recipe quantities needing exact decimals | Scaled integer (fixed-point) | Exact decimal representation |
| Elapsed time | `TIME`/`LTIME` or `DINT` milliseconds | Defined resolution |

#### Display and Reporting

- Choose HMI decimal places from instrument resolution and accuracy, not from the variable's data type.
- Keep full-precision values in the controller and historian, round only for presentation, and document the rounding rule used in reports.
- Use a consistent number of decimals within a column so values can be compared at a glance.
- Display invalid or NaN values explicitly (for example, as dashes), never as zero.

#### Defensive Practices

| Practice | Purpose |
| --- | --- |
| Check divisors for zero or near-zero before dividing | Prevents infinity or a fault |
| Validate sensor range and quality before scaling | Avoids propagating a broken value |
| Clamp outputs to physical limits | Contains the effect of numerical faults |
| Use hysteresis on thresholds | Prevents chatter from noise and round-off |
| Convert units once, at the boundary | Avoids compounding conversion error |
| Name variables with units (`Temp_degC`, `Flow_Lpm`) | Prevents scale mix-ups |
| Keep constants at full precision | Avoids systematic error from truncated constants (use `3.14159265`, not `3.14`) |
| Test boundary values (zero, full scale, overflow points) | Reveals range and rounding problems |

#### Margin Between Computation and Requirement

If a requirement states a tolerance of $\pm T$, the combined measurement and computation uncertainty $U$ should be much smaller. A common guideline is a test-uncertainty ratio of about 4:1 ($T/U \ge 4$). [Inference] Specific ratios are set by industry practice, quality systems, or contracts and vary by application.

---

### Verification and Test Vectors

| Test | Input | Expected Result |
| --- | --- | --- |
| Significant figures | $12.34\times2.1$ | 26 (2 s.f.) |
| Addition rule | $125.4+3.27$ | 128.7 |
| Rounding, half away from zero | 2.5, -2.5 | 3, -3 |
| Rounding, half to even | 2.5, 3.5 | 2, 4 |
| Truncation of negatives | `TRUNC(-2.9)` | -2 |
| Ceiling / floor | 3.2 | 4 / 3 |
| Integer division | $7/2$, $-7/2$ | 3, -3 |
| Scaling order, correct | $(12800\times150)/25600$ in `DINT` | 75 |
| Scaling order, wrong | $(12800/25600)\times150$ in integers | 0 |
| `REAL` counter stall | Add 1.0 to 16,777,216 | Remains 16,777,216 |
| `LREAL` counter | Add 1.0 to 16,777,216 | 16,777,217 |
| Float equality | Sum 0.1 ten times in `REAL`, compare with 1.0 | May not be equal; tolerance test passes |
| Totalizer at $10^6$ | Add 0.02 per scan in `REAL` versus `LREAL` | `REAL` stalls; `LREAL` increases |
| Error propagation | $P_1=5.00$, $P_2=4.90$, $u=0.0125$ each | $u_{\Delta P}=0.0177$ bar |
| Variance stability | Large mean, small spread, naive versus Welford | Naive may be wrong; Welford correct |
| Division-by-zero guard | Divisor = 0 | Defined fallback, no fault |
| Display rounding | 75.349 shown at 1 decimal | 75.3 |
| Double rounding | 2.4499 rounded once to 1 decimal | 2.4 |

Recommended additional checks:

- Test the platform's own `REAL_TO_INT` and `ROUND` behavior on ties and negatives, and record the result.
- Compare PLC calculations with a spreadsheet or script using double precision on random inputs, and compute the maximum relative difference.
- Run endurance tests (simulated days or months of totalization) to expose stall and drift.
- Test analog scaling at 0 %, 25 %, 50 %, 75 %, 100 %, and just beyond the limits (under-range and over-range).
- Verify what the controller does on overflow, NaN, and infinity, and make sure the application handles each case deliberately.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Displaying more digits than the instrument supports | False sense of precision | Set decimals from resolution and accuracy |
| Rounding intermediate values | Accumulated round-off, biased results | Carry full precision; round at the output |
| Truncating where rounding is intended | Systematic bias | Use explicit rounding and document the rule |
| Dividing before multiplying in integer scaling | Lost resolution, zero results | Multiply first, using a wider type |
| Overflow in an integer intermediate product | Wrapped or faulted values | Promote to `DINT`/`LINT` before multiplying |
| Using `REAL` for long-running totals | Totalizer stall | Use `LREAL` or integer plus fraction |
| Using `REAL` for counts above 16.7 million | Counter stops incrementing | Use integer types |
| Testing floating-point equality | Intermittent failures | Use tolerance and hysteresis |
| Subtracting nearly equal large numbers | Catastrophic cancellation | Measure the difference directly or rearrange the formula |
| Ignoring percent-of-span effects at low readings | Poor accuracy at the bottom of the range | Select the instrument span to match the operating range |
| Double rounding | Off-by-one-unit results | Round once from the original value |
| Mixing units | Order-of-magnitude errors | Convert once at the boundary; use unit-named variables |
| Assuming all platforms round alike | Different results after migration | Test conversion instructions on the target PLC |
| Entering truncated constants (3.14, 0.0174) | Small systematic error | Use full-precision constants |
| Not handling NaN or infinity | Invalid values propagate to outputs | Validate inputs and divisors; clamp outputs |
| Treating averaging as a cure for bias | Systematic error remains | Calibrate to remove bias; average only to reduce random noise |
| Rounded line items not matching totals | Reconciliation disputes | Carry remainders or compute totals from unrounded values |
| Treating significant-figure rules as rigorous | Under- or overstated uncertainty | Propagate uncertainty explicitly where it matters |

---

**Conclusion**

Reliable numerical work in a PLC rests on knowing how many digits are real, controlling when and how rounding occurs, and understanding how errors originate and propagate: sensor accuracy, quantization, scaling, floating-point round-off, truncation in numerical methods, and accumulation over time. The most effective habits are to choose data types to match the quantity (integers for counts, `LREAL` for accumulators, scaled integers for exact decimals), multiply before dividing in integer scaling, compare floating-point values with tolerances and hysteresis, round only at the output boundary, and verify behavior against reference calculations and boundary cases. Data-type ranges, rounding modes, overflow handling, and invalid-value behavior vary by platform and firmware, so confirm them in the target controller's documentation and test them directly.

**Related Topics**

- Analog signal scaling, calibration, and instrument uncertainty
- IEEE 754 floating-point arithmetic and PLC data types
- Fixed-point arithmetic and scaled-integer design
- Measurement uncertainty (GUM) and test uncertainty ratios
- Statistics for quality and reliability, including Gauge R&R
- Numerical integration and differentiation methods
- Digital filtering and noise reduction for analog inputs
- Totalization, custody transfer, and billing accuracy
- Alarm limits, hysteresis, and deadband design
- Unit systems, conversions, and dimensional analysis
- Sampling theory, aliasing, and ADC resolution (ENOB)