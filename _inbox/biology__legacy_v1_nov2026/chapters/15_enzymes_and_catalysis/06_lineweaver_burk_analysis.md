## Lineweaver Burk Analysis

### Overview

**Lineweaver-Burk analysis** (also called the **double-reciprocal plot** or **1/v vs 1/[S] plot**) is a graphical linearization of the Michaelis-Menten equation. It was introduced by Hans Lineweaver and Dean Burk in 1934. By plotting the reciprocal of the initial reaction rate against the reciprocal of the substrate concentration, the hyperbolic saturation curve becomes a straight line from which the kinetic parameters $V_{max}$ and $K_M$ can be read directly.

The method was historically dominant because straight lines were far easier to fit and interpret by hand than hyperbolas. Today, nonlinear regression is preferred for parameter estimation, but the Lineweaver-Burk plot remains widely used for **visualizing inhibition mechanisms**, diagnosing multi-substrate mechanisms, and teaching.

The **Michaelis-Menten equation** (the standard rate law relating initial velocity $v_0$ to substrate concentration $[S]$ through the maximum velocity $V_{max}$ and the Michaelis constant $K_M$, the substrate concentration giving half-maximal rate) is:

$$v_0 = \frac{V_{max}[S]}{K_M + [S]}$$

**Key Points**

- Plot $1/v_0$ (y-axis) against $1/[S]$ (x-axis).
- The y-intercept is $1/V_{max}$, the x-intercept is $-1/K_M$, and the slope is $K_M/V_{max}$.
- The plot is excellent for **distinguishing inhibition types** by the pattern of intersecting or parallel lines.
- It is statistically unreliable for parameter estimation because the transformation distorts experimental error.

### Derivation

Start from the Michaelis-Menten equation:

$$v_0 = \frac{V_{max}[S]}{K_M + [S]}$$

Take the reciprocal of both sides:

$$\frac{1}{v_0} = \frac{K_M + [S]}{V_{max}[S]}$$

Split the fraction:

$$\frac{1}{v_0} = \frac{K_M}{V_{max}}\cdot\frac{1}{[S]} + \frac{1}{V_{max}}$$

This has the form of a straight line, $y = mx + b$, with:

| Quantity | Expression |
| --- | --- |
| $y$ | $1/v_0$ |
| $x$ | $1/[S]$ |
| Slope $m$ | $K_M/V_{max}$ |
| y-intercept $b$ | $1/V_{max}$ |
| x-intercept | $-1/K_M$ |

Setting $y = 0$ gives the x-intercept:

$$0 = \frac{K_M}{V_{max}}x + \frac{1}{V_{max}} \;\Rightarrow\; x = -\frac{1}{K_M}$$

The slope can also be written as the product of $K_M$ and the y-intercept, which is a useful check on any fitted line.

```mermaid
flowchart TD
    A["Michaelis-Menten: v0 = Vmax[S]/(KM + [S])"] --> B["Take reciprocal of both sides"]
    B --> C["1/v0 = (KM + [S]) / (Vmax[S])"]
    C --> D["Separate terms"]
    D --> E["1/v0 = (KM/Vmax)(1/[S]) + 1/Vmax"]
    E --> F["Straight line: y = mx + b"]
    F --> G["y-intercept = 1/Vmax; x-intercept = -1/KM; slope = KM/Vmax"]
```

### Illustration

The schematic shows a typical Lineweaver-Burk plot with the intercepts labeled.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 460" width="100%" role="img" aria-label="Lineweaver-Burk double reciprocal plot">
<title>Lineweaver-Burk Plot (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Lineweaver-Burk Plot (svg_diagram)</text>
<line x1="60" y1="330" x2="650" y2="330" stroke="currentColor" stroke-width="2" />
<line x1="230" y1="60" x2="230" y2="400" stroke="currentColor" stroke-width="2" />
<text x="500" y="378" text-anchor="middle" font-size="14" fill="currentColor">1/[S]</text>
<text x="262" y="72" font-size="14" fill="currentColor">1/v0</text>
<line x1="90" y1="395" x2="600" y2="105" stroke="#4a90d9" stroke-width="3" />
<line x1="90" y1="395" x2="230" y2="315" stroke="#4a90d9" stroke-width="3" stroke-dasharray="6 4" />
<circle cx="230" cy="315" r="6" fill="#f28c28" />
<circle cx="152" cy="330" r="6" fill="#f28c28" />
<text x="240" y="305" font-size="12" fill="currentColor">y-intercept = 1/Vmax</text>
<text x="152" y="352" text-anchor="middle" font-size="12" fill="currentColor">x-intercept = -1/KM</text>
<text x="430" y="210" font-size="12" fill="currentColor">slope = KM/Vmax</text>
<text x="150" y="388" text-anchor="middle" font-size="11" fill="currentColor">(extrapolated)</text>
<circle cx="300" cy="275" r="4" fill="#3cb371" />
<circle cx="365" cy="238" r="4" fill="#3cb371" />
<circle cx="440" cy="196" r="4" fill="#3cb371" />
<circle cx="520" cy="150" r="4" fill="#3cb371" />
<circle cx="590" cy="110" r="4" fill="#3cb371" />
<circle cx="560" cy="440" r="4" fill="#3cb371" />
<text x="572" y="444" font-size="12" fill="currentColor">measured data</text>
</svg>

The dashed segment indicates **extrapolation** to the intercepts, which is where most of the uncertainty in the method originates.

### Construction Procedure

1. **Measure initial rates** $v_0$ at a series of substrate concentrations $[S]$ at fixed enzyme concentration, temperature, and pH.
2. **Compute reciprocals** $1/[S]$ and $1/v_0$ for each point.
3. **Plot** $1/v_0$ on the y-axis against $1/[S]$ on the x-axis.
4. **Fit a straight line** (ideally by weighted regression, see the section on error weighting).
5. **Read parameters**: $V_{max}=1/\text{y-intercept}$, $K_M=-1/\text{x-intercept}$ (or $K_M=\text{slope}\times V_{max}$).
6. **Derive** $k_{cat}=V_{max}/[E]_T$ when the total enzyme concentration $[E]_T$ is known.

**Key Points**

- Choose substrate concentrations so that the **reciprocals are evenly spaced** across the plot (for example, $[S]$ values such as $K_M/ $ 1, 2, 3, 4, ... giving $1/[S]$ evenly distributed). A geometric series in $[S]$ clusters points near the y-axis and degrades the fit.
- Include points below and above $K_M$, roughly in the range $0.2K_M$ to $5K_M$, if possible.

### Worked Example

The following data are **synthetic and illustrative**, generated for an enzyme with $V_{max}=100\ \mu M\,min^{-1}$ and $K_M=20\ \mu M$.

| $[S]$ ($\mu M$) | $v_0$ ($\mu M\,min^{-1}$) | $1/[S]$ ($\mu M^{-1}$) | $1/v_0$ ($\mu M^{-1}\,min$) |
| --- | --- | --- | --- |
| 5 | 20.0 | 0.200 | 0.0500 |
| 10 | 33.3 | 0.100 | 0.0300 |
| 20 | 50.0 | 0.0500 | 0.0200 |
| 40 | 66.7 | 0.0250 | 0.0150 |
| 80 | 80.0 | 0.0125 | 0.0125 |

Fit the line $1/v_0 = m(1/[S]) + b$. Using the first and last points as a quick estimate:

$$m=\frac{0.0500-0.0125}{0.200-0.0125}=\frac{0.0375}{0.1875}=0.200\ min$$



$$b = 0.0125 - 0.200\times0.0125 = 0.0100\ \mu M^{-1}\,min$$

Convert to kinetic parameters:

$$V_{max}=\frac{1}{b}=\frac{1}{0.0100}=100\ \mu M\,min^{-1}$$



$$K_M = m\,V_{max} = 0.200\times100 = 20\ \mu M$$

The x-intercept check gives $-b/m=-0.0100/0.200=-0.0500\ \mu M^{-1}$, so $K_M=1/0.0500=20\ \mu M$, which agrees. With an enzyme concentration of $[E]_T=0.5\ \mu M$:

$$k_{cat}=\frac{100\ \mu M\,min^{-1}}{0.5\ \mu M}=200\ min^{-1}\approx3.33\ s^{-1}$$

### Python Implementation

**Example**

```python
import numpy as np

S = np.array([5, 10, 20, 40, 80], dtype=float)          # uM
v = np.array([20.0, 33.3, 50.0, 66.7, 80.0])             # uM/min

x = 1.0 / S
y = 1.0 / v

# Ordinary least squares on the reciprocals
m, b = np.polyfit(x, y, 1)

Vmax = 1.0 / b
Km = m * Vmax
x_int = -b / m

print(f"slope     = {m:.4f} min")
print(f"intercept = {b:.5f} uM^-1 min")
print(f"Vmax      = {Vmax:.1f} uM/min")
print(f"Km        = {Km:.1f} uM")
print(f"x-intercept = {x_int:.4f} uM^-1 (expected -1/Km = {-1/Km:.4f})")
```

**Output**

```plaintext
slope     = 0.2001 min
intercept = 0.00999 uM^-1 min
Vmax      = 100.1 uM/min
Km        = 20.0 uM
x-intercept = -0.0499 uM^-1 (expected -1/Km = -0.0499)
```

The printed values are approximate because the example data were rounded, and slight differences are expected.

### Weighted Regression and Error Propagation

#### Why Unweighted Fitting Is Biased

If the experimental error in $v_0$ has constant standard deviation $\sigma_v$ (homoscedastic), the error in the reciprocal is approximately:

$$\sigma_{1/v} \approx \frac{\sigma_v}{v^2}$$

so small velocities (measured at low substrate) produce **large** errors in $1/v_0$. An unweighted least-squares fit treats all points equally, so the line is dragged toward the noisiest points, which are the points with the smallest $v_0$ and largest $1/[S]$.

#### Weighting Scheme

Weighted linear regression uses weights inversely proportional to the variance of each $y$ value:

$$w_i = \frac{1}{\sigma_{1/v_i}^2} \approx \frac{v_i^4}{\sigma_v^2}$$

When the **relative** error is constant (a coefficient of variation $\sigma_v/v$ independent of $v$), the appropriate weights are instead proportional to $v_i^2$. Weighted fitting reduces the bias, but nonlinear regression on untransformed data handles the error structure directly and is generally preferred.

**Example**

```python
import numpy as np

S = np.array([5, 10, 20, 40, 80], dtype=float)
v = np.array([20.0, 33.3, 50.0, 66.7, 80.0])

x, y = 1.0 / S, 1.0 / v
w = v**2                      # weights for constant relative error

# np.polyfit weights multiply residuals, so pass sqrt of the variance weights
m, b = np.polyfit(x, y, 1, w=np.sqrt(w))
print(f"Weighted Vmax = {1/b:.1f}, Km = {m/b:.1f}")
```

Behavior depends on the true error model of the assay, so the weighting choice should be justified for the specific data.

### Interpreting Inhibition Patterns

The principal modern use of the Lineweaver-Burk plot is to diagnose **reversible inhibition**. Experiments are repeated at several fixed inhibitor concentrations $[I]$, producing a family of lines. Define $\alpha = 1+[I]/K_i$ and $\alpha' = 1+[I]/K_i'$, where $K_i$ is the dissociation constant of the enzyme-inhibitor complex $EI$ and $K_i'$ is that of the enzyme-substrate-inhibitor complex $ESI$.

#### General Inhibited Equation

$$\frac{1}{v_0} = \frac{\alpha K_M}{V_{max}}\cdot\frac{1}{[S]} + \frac{\alpha'}{V_{max}}$$

This single expression covers all reversible inhibition types:

| Type | Binds To | $\alpha$ | $\alpha'$ | Slope | y-intercept | x-intercept | Line Pattern |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **No inhibitor** | N/A | 1 | 1 | $K_M/V_{max}$ | $1/V_{max}$ | $-1/K_M$ | Reference line |
| **Competitive** | $E$ only | $>1$ | 1 | Increases | Unchanged | Moves toward zero (less negative) | Intersect on y-axis |
| **Uncompetitive** | $ES$ only | 1 | $>1$ | Unchanged | Increases | Moves away from zero (more negative) | Parallel |
| **Pure noncompetitive** | $E$ and $ES$ equally ($K_i=K_i'$) | $>1$ | $=\alpha$ | Increases | Increases | Unchanged | Intersect on x-axis |
| **Mixed** | $E$ and $ES$ unequally | $>1$ | $>1$, $\ne\alpha$ | Increases | Increases | Shifts | Intersect off the axes (left of the y-axis) |

The x-intercept in the general case is:

$$-\frac{\alpha'}{\alpha K_M}$$

The intersection point of two lines at different inhibitor concentrations can be found by setting the two inhibited equations equal. For mixed inhibition, the intersection occurs at:

$$\frac{1}{[S]}=-\frac{1}{K_M}\cdot\frac{K_i}{K_i'}\;\;\text{(that is, } x=-\tfrac{1}{\alpha_0 K_M}\text{-type form depending on the notation)}$$

and its location relative to the axes indicates whether $K_i<K_i'$ (intersection above the x-axis, to the left of the y-axis) or $K_i>K_i'$ (intersection below the x-axis).

#### Decision Flow

```mermaid
flowchart TD
    A["Family of Lineweaver-Burk lines at several [I]"] --> B{"Lines parallel?"}
    B -->|"Yes"| C["Uncompetitive inhibition"]
    B -->|"No"| D{"Where do lines intersect?"}
    D -->|"On the y-axis"| E["Competitive inhibition"]
    D -->|"On the x-axis"| F["Pure noncompetitive inhibition"]
    D -->|"Off-axis, left of y-axis"| G["Mixed inhibition"]
```

#### Competitive Inhibition Plot

All lines share the same $1/V_{max}$ y-intercept because sufficiently high substrate overcomes the inhibitor. The slope grows with $[I]$:

$$\text{slope}=\frac{K_M}{V_{max}}\left(1+\frac{[I]}{K_i}\right)$$

**Example**

An enzyme has $V_{max}=100\ \mu M\,min^{-1}$ and $K_M=20\ \mu M$. A competitive inhibitor at $[I]=10\ \mu M$ with $K_i=5\ \mu M$ gives $\alpha=1+10/5=3$.

- Uninhibited slope: $0.200\ min$
- Inhibited slope: $3\times0.200=0.600\ min$
- y-intercept (both): $0.0100\ \mu M^{-1}\,min$
- Apparent $K_M=3\times20=60\ \mu M$, so the x-intercept moves from $-0.0500$ to $-0.0167\ \mu M^{-1}$

$K_i$ can be obtained from a **secondary plot** of slope against $[I]$. The slope is linear in $[I]$:

$$\text{slope}=\frac{K_M}{V_{max}}+\frac{K_M}{V_{max}K_i}[I]$$

so the x-intercept of that replot equals $-K_i$.

#### Uncompetitive Inhibition Plot

The slope is unchanged, so the lines are parallel and shift upward with $[I]$. The y-intercept is:

$$\frac{1}{V_{max}}\left(1+\frac{[I]}{K_i'}\right)$$

A replot of the y-intercept against $[I]$ has an x-intercept of $-K_i'$.

#### Noncompetitive and Mixed Inhibition Plots

For pure noncompetitive inhibition, both slope and y-intercept increase by the same factor $\alpha$, and the x-intercept stays at $-1/K_M$. In mixed inhibition, $K_i$ and $K_i'$ differ, and both secondary plots (slope vs $[I]$, y-intercept vs $[I]$) are used to extract the two constants. These replots give $K_i$ and $K_i'$ respectively.

#### Summary of Apparent Parameters

| Type | Apparent $V_{max}$ | Apparent $K_M$ |
| --- | --- | --- |
| Competitive | $V_{max}$ | $\alpha K_M$ |
| Uncompetitive | $V_{max}/\alpha'$ | $K_M/\alpha'$ |
| Pure noncompetitive | $V_{max}/\alpha$ | $K_M$ |
| Mixed | $V_{max}/\alpha'$ | $\alpha K_M/\alpha'$ |

### Illustration of Inhibition Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-label="Lineweaver-Burk inhibition patterns">
<title>Inhibition Patterns on Lineweaver-Burk Plots (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Inhibition Patterns on Lineweaver-Burk Plots (svg_diagram)</text>
<g>
<line x1="30" y1="230" x2="280" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="130" y1="60" x2="130" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="40" y1="260" x2="270" y2="140" stroke="#4a90d9" stroke-width="2.5" />
<line x1="60" y1="290" x2="270" y2="90" stroke="#f28c28" stroke-width="2.5" />
<line x1="40" y1="290" x2="270" y2="100" stroke="#3cb371" stroke-width="0" />
<circle cx="130" cy="200" r="4" fill="currentColor" />
<text x="155" y="55" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Competitive</text>
<text x="155" y="330" text-anchor="middle" font-size="11" fill="currentColor">common y-intercept</text>
</g>
<g>
<line x1="330" y1="230" x2="580" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="430" y1="60" x2="430" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="340" y1="270" x2="570" y2="170" stroke="#4a90d9" stroke-width="2.5" />
<line x1="340" y1="235" x2="570" y2="135" stroke="#f28c28" stroke-width="2.5" />
<text x="455" y="55" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Uncompetitive</text>
<text x="455" y="330" text-anchor="middle" font-size="11" fill="currentColor">parallel lines</text>
</g>
<g>
<line x1="630" y1="230" x2="880" y2="230" stroke="currentColor" stroke-width="1.5" />
<line x1="730" y1="60" x2="730" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="640" y1="275" x2="870" y2="165" stroke="#4a90d9" stroke-width="2.5" />
<line x1="640" y1="300" x2="870" y2="95" stroke="#f28c28" stroke-width="2.5" />
<circle cx="680" cy="230" r="4" fill="currentColor" />
<text x="755" y="55" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Noncompetitive</text>
<text x="755" y="330" text-anchor="middle" font-size="11" fill="currentColor">common x-intercept</text>
</g>
</svg>

In each panel, the blue line is the lower-inhibitor (or uninhibited) condition and the orange line is the higher-inhibitor condition. The panels are schematic and not drawn to scale.

### Multi-Substrate Diagnostics

For a reaction with two substrates $A$ and $B$, the Lineweaver-Burk plot of $1/v_0$ vs $1/[A]$ is repeated at several fixed concentrations of $B$.

| Mechanism | Pattern in Primary Plot | Interpretation |
| --- | --- | --- |
| **Sequential** (ordered or random) | Lines **intersect** (to the left of the y-axis) | Both substrates bind before any product is released |
| **Ping-pong** (double displacement) | **Parallel** lines | The first product leaves before the second substrate binds; a modified enzyme intermediate forms |

For a bisubstrate sequential mechanism, the double-reciprocal form is:

$$\frac{1}{v_0}=\frac{1}{V_{max}}\left(1+\frac{K_B}{[B]}\right)+\frac{K_A}{V_{max}}\left(1+\frac{K_{iA}K_B}{K_A[B]}\right)\frac{1}{[A]}$$

and for a ping-pong mechanism:

$$\frac{1}{v_0}=\frac{1}{V_{max}}\left(1+\frac{K_B}{[B]}\right)+\frac{K_A}{V_{max}}\cdot\frac{1}{[A]}$$

In the ping-pong case the slope $K_A/V_{max}$ does not depend on $[B]$, which produces the parallel lines. Distinguishing between ordered and random sequential mechanisms generally requires further experiments, such as product inhibition or isotope exchange studies.

### Comparison With Other Linearizations

| Method | Plot | Strength | Weakness |
| --- | --- | --- | --- |
| **Lineweaver-Burk** | $1/v_0$ vs $1/[S]$ | Clear visual diagnosis of inhibition and mechanism | Strongly distorts error; compresses high-$[S]$ data and inflates low-$[S]$ error |
| **Eadie-Hofstee** | $v_0$ vs $v_0/[S]$ | Spreads data more evenly; shows deviations well | $v_0$ appears on both axes, so errors are correlated |
| **Hanes-Woolf** | $[S]/v_0$ vs $[S]$ | Better error behavior than Lineweaver-Burk | Less intuitive for inhibition |
| **Direct linear plot (Eisenthal-Cornish-Bowden)** | $V_{max}$ vs $K_M$ intersecting lines | Robust, nonparametric (median-based) | Less common, harder to automate historically |
| **Nonlinear regression** | $v_0$ vs $[S]$ | Statistically preferred; correct error treatment | Requires software |

### Limitations and Sources of Error

- **Error distortion.** Taking reciprocals amplifies the uncertainty of low-rate measurements, so they dominate the regression unless weights are applied.
- **Data compression.** Points at high $[S]$ cluster near the y-axis and have little leverage, while the intercept (which carries $V_{max}$) is determined by extrapolation.
- **Extrapolation to the x-intercept.** $K_M$ is estimated from a long extrapolation beyond the data range, so its uncertainty can be large.
- **Choice of substrate range.** Using only high or only low $[S]$ values produces poorly determined parameters.
- **Model dependence.** The plot assumes simple hyperbolic Michaelis-Menten behavior. Substrate inhibition, cooperativity, and tight binding cause curvature, and a curved plot signals deviations from the model.
- **Initial-rate validity.** Rates must be measured before significant substrate depletion or product accumulation, and the reverse reaction should be negligible.
- **Inhibitor depletion.** When $[I]$ is comparable to $[E]_T$ (tight-binding inhibitors), the free inhibitor concentration is reduced, and the standard inhibition patterns do not apply. The Morrison equation is used instead.
- **Ambiguity of patterns.** Experimental scatter can make a mixed inhibitor look competitive or noncompetitive. Statistical model comparison (for example, global nonlinear fitting to each inhibition model and comparing fit quality) is more reliable than visual inspection. Observed behavior may vary with assay conditions.

### Common Deviations From Linearity

| Observation | Possible Cause |
| --- | --- |
| Upward curve at low $1/[S]$ (high $[S]$) | Substrate inhibition |
| Downward-concave or sigmoidal curve | Positive cooperativity or allosteric behavior |
| Upward curve at high $1/[S]$ (low $[S]$) | Negative cooperativity, multiple enzyme forms, or impurities |
| Lines fanning at unexpected points | Mixed inhibition, or a mechanism with multiple binding sites |
| Systematic curvature | Product inhibition, enzyme instability, or substrate depletion |

### Common Misconceptions

- **"The Lineweaver-Burk plot is the best way to determine $K_M$ and $V_{max}$."** It is the most familiar method but generally not the most statistically reliable, and nonlinear regression is preferred.
- **"Parallel lines always indicate a ping-pong mechanism."** Parallel lines indicate a ping-pong pattern in two-substrate analysis, and uncompetitive inhibition in single-substrate analysis, and the two situations should not be confused.
- **"The x-intercept is a measured quantity."** It is typically an extrapolated value outside the data range.
- **"Intersecting lines on the y-axis prove competitive inhibition."** They are consistent with it, but experimental error and limited inhibitor concentrations can obscure the true pattern.
- **"The $y$-intercept is $V_{max}$."** The y-intercept is $1/V_{max}$.
- **"Slope equals $K_M$."** The slope equals $K_M/V_{max}$.

### Practical Recommendations

1. Use the Lineweaver-Burk plot to **inspect and communicate** the data, and fit parameters by **nonlinear regression** of the untransformed Michaelis-Menten equation.
2. Choose $[S]$ values so that $1/[S]$ is roughly evenly spaced.
3. Use at least **five substrate concentrations** and at least **three inhibitor concentrations** (including zero) when diagnosing inhibition.
4. Replicate each measurement and report parameter confidence intervals.
5. Confirm the inhibition mechanism with global fitting of all rate data to competing models and with orthogonal experiments, such as structural data or binding assays.

### Self-Check Questions

1. **What are the axes, slope, and intercepts of a Lineweaver-Burk plot?** The axes are $1/v_0$ (y) and $1/[S]$ (x); the slope is $K_M/V_{max}$, the y-intercept is $1/V_{max}$, and the x-intercept is $-1/K_M$.
2. **A line has slope 0.30 min and y-intercept 0.015 $\mu M^{-1}$ min. What are $V_{max}$ and $K_M$?** $V_{max}=1/0.015\approx66.7\ \mu M\,min^{-1}$ and $K_M=0.30\times66.7=20\ \mu M$.
3. **How does a competitive inhibitor change the plot?** The slope increases, the y-intercept is unchanged, and the lines intersect on the y-axis.
4. **What pattern identifies uncompetitive inhibition?** Parallel lines, because slope $K_M/V_{max}$ is unchanged while the y-intercept rises with inhibitor.
5. **Why is the Lineweaver-Burk plot a poor choice for parameter estimation?** Reciprocals magnify the error of low-rate data, which then dominate an unweighted fit, and the parameters come from extrapolation.
6. **How can $K_i$ be found for a competitive inhibitor from a Lineweaver-Burk experiment?** Replot the slopes against $[I]$. The x-intercept of that replot is $-K_i$.
7. **What does a family of parallel lines indicate in a two-substrate experiment?** A ping-pong (double displacement) mechanism.
8. **If apparent $K_M$ increases while $V_{max}$ is unchanged, which inhibition type is most consistent?** Competitive inhibition.

**Conclusion**

Lineweaver-Burk analysis converts the hyperbolic Michaelis-Menten relationship into a straight line whose intercepts and slope encode $V_{max}$ and $K_M$. Its lasting value lies in the clear geometric signatures of competitive, uncompetitive, noncompetitive, and mixed inhibition, and of sequential versus ping-pong mechanisms. Because reciprocal transformation distorts experimental error, quantitative parameters are best obtained by nonlinear regression, with the double-reciprocal plot serving as a diagnostic and communication tool.

**Related Topics**

- Michaelis-Menten kinetics and the steady-state derivation
- Eadie-Hofstee, Hanes-Woolf, and direct linear plots
- Competitive, uncompetitive, noncompetitive, and mixed inhibition
- Secondary plots and determination of inhibition constants
- Multi-substrate mechanisms: ordered, random, and ping-pong
- Nonlinear regression and weighted least squares for kinetic data
- Global fitting and model discrimination (AIC, F-test)
- Tight-binding inhibition and the Morrison equation
- Substrate inhibition and allosteric kinetics (Hill equation)
- Dixon and Cornish-Bowden plots for inhibitor analysis