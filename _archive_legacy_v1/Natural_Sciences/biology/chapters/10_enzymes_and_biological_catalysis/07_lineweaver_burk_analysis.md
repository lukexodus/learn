## Lineweaver-Burk Analysis

### Overview

The Lineweaver-Burk plot (double-reciprocal plot) is a linear transformation of the Michaelis-Menten equation, historically used to determine kinetic parameters ($K_M$, $V_{max}$) graphically and to visually diagnose enzyme inhibition mechanisms. Developed by Hans Lineweaver and Dean Burk (1934), it remains pedagogically important despite being largely superseded by nonlinear regression in modern practice.

### Mathematical Derivation

Starting from the Michaelis-Menten equation:

$$v_0 = \frac{V_{max}[S]}{K_M + [S]}$$

Taking the reciprocal of both sides:

$$\frac{1}{v_0} = \frac{K_M + [S]}{V_{max}[S]} = \frac{K_M}{V_{max}}\cdot\frac{1}{[S]} + \frac{1}{V_{max}}$$

This has the form of a linear equation $y = mx + b$, where:

- $y = 1/v_0$
- $x = 1/[S]$
- slope $m = K_M/V_{max}$
- y-intercept $b = 1/V_{max}$
- x-intercept $= -1/K_M$

### Extracting Kinetic Parameters

Plotting $1/v_0$ (y-axis) against $1/[S]$ (x-axis) for a series of initial-rate measurements produces a straight line.

- **$V_{max}$**: Determined from the reciprocal of the y-intercept: $V_{max} = 1/b$
- **$K_M$**: Determined from the reciprocal of the negative x-intercept, or by combining slope and intercept: $K_M = m \times V_{max}$

### Worked Example

Using the same dataset as a standard Michaelis-Menten titration:

| [S] (µM) | v₀ (µM/min) | 1/[S] (µM⁻¹) | 1/v₀ (min/µM) |
| --- | --- | --- | --- |
| 2 | 10 | 0.500 | 0.100 |
| 5 | 20 | 0.200 | 0.050 |
| 10 | 29 | 0.100 | 0.0345 |
| 20 | 36 | 0.050 | 0.0278 |
| 50 | 43 | 0.020 | 0.0233 |

Linear regression of $1/v_0$ vs. $1/[S]$ yields approximately: slope $\approx 0.16$, y-intercept $\approx 0.020$.

- $V_{max} = 1/0.020 = 50\ \mu M/min$
- $K_M = 0.16 \times 50 = 8\ \mu M$

These values match the nonlinear-fit estimates obtained directly from the hyperbolic Michaelis-Menten curve, confirming internal consistency.

### Diagnosing Inhibition Type from Plot Shifts

The Lineweaver-Burk plot's principal historical value is distinguishing inhibition mechanisms by how lines for different inhibitor concentrations shift relative to the uninhibited (control) line:

| Inhibition Type | Slope ($K_M/V_{max}$) | Y-intercept ($1/V_{max}$) | X-intercept ($-1/K_M$) | Interpretation |
| --- | --- | --- | --- | --- |
| Competitive | Increases | Unchanged | Moves toward zero (less negative) | Apparent $K_M$ increases; $V_{max}$ unchanged |
| Noncompetitive (pure) | Increases | Increases | Unchanged | $V_{max}$ decreases; $K_M$ unchanged |
| Uncompetitive | Unchanged | Increases | Moves away from zero (more negative) | Both $K_M$ and $V_{max}$ decrease proportionally |
| Mixed | Increases | Increases | Shifts | Both $K_M$ and $V_{max}$ affected, non-proportionally |

Lines for competitive inhibitors intersect the control line at the same y-intercept (shared $V_{max}$); lines for noncompetitive inhibitors intersect at the same x-intercept (shared $K_M$); uncompetitive inhibitors produce parallel lines.

### Mermaid: Inhibition Pattern Recognition Workflow

```mermaid
flowchart TD
    A[Generate Lineweaver-Burk plots +/- inhibitor] --> B{Where do lines intersect?}
    B -->|Same Y-intercept| C[Competitive Inhibition]
    B -->|Same X-intercept| D[Noncompetitive Inhibition]
    B -->|Lines are parallel| E[Uncompetitive Inhibition]
    B -->|No shared intercept| F[Mixed Inhibition]
    C --> G[Vmax unchanged, Km increases]
    D --> H[Km unchanged, Vmax decreases]
    E --> I[Km and Vmax both decrease proportionally]
    F --> J[Km and Vmax both change non-proportionally]
```

<svg_diagram_placeholder>

<svg width="650" height="400" viewBox="0 0 650 400" xmlns="http://www.w3.org/2000/svg" font-family="sans-serif">
<text x="325" y="22" text-anchor="middle" font-size="15" font-weight="bold">Lineweaver-Burk Plot: Competitive Inhibition (svg_diagram)</text>
<line x1="330" y1="360" x2="330" y2="40" stroke="#333" stroke-width="2"/>
<line x1="60" y1="200" x2="600" y2="200" stroke="#333" stroke-width="2"/>
<text x="605" y="204" font-size="13">1/[S]</text>
<text x="335" y="50" font-size="13">1/v0</text>
<line x1="60" y1="330" x2="600" y2="100" stroke="#4285f4" stroke-width="2.5"/>
<text x="500" y="130" font-size="12" fill="#4285f4">No inhibitor</text>
<line x1="150" y1="330" x2="600" y2="60" stroke="#ea4335" stroke-width="2.5"/>
<text x="480" y="85" font-size="12" fill="#ea4335">+ Competitive inhibitor</text>
<circle cx="330" cy="200" r="4" fill="#333"/>
<text x="340" y="195" font-size="11">Shared y-intercept (1/Vmax)</text>
<line x1="140" y1="200" x2="140" y2="330" stroke="#4285f4" stroke-dasharray="3,3"/>
<line x1="215" y1="200" x2="215" y2="330" stroke="#ea4335" stroke-dasharray="3,3"/>
<text x="140" y="345" text-anchor="middle" font-size="10" fill="#4285f4">-1/Km</text>
<text x="215" y="345" text-anchor="middle" font-size="10" fill="#ea4335">-1/Km(app)</text>
</svg>

### Limitations and Modern Practice

- **Error distortion**: The reciprocal transformation compresses high-[S] data points (which are the most reliable, high-precision measurements) toward the origin while expanding low-[S], high-error data points, disproportionately influencing the fitted line via standard least-squares regression.
- **Sensitivity to outliers**: A single low-concentration data point can substantially distort the regression line and resulting parameter estimates.
- **Modern recommendation**: Direct nonlinear regression of the untransformed Michaelis-Menten equation (e.g., via software using iterative least-squares algorithms) is now standard for parameter estimation, since it weights all data points according to their actual experimental variance rather than a distorted transformed scale.
- The Lineweaver-Burk plot retains value primarily as a qualitative, visual tool for teaching and for quickly categorizing inhibition type from a shape of shift, rather than for precise quantitative parameter extraction.

### Related Topics

- Michaelis-Menten Kinetics
- Enzyme Inhibition (Competitive, Noncompetitive, Uncompetitive, Mixed)
- Eadie-Hofstee and Hanes-Woolf Plots
- Nonlinear Regression in Enzyme Kinetics
- Allosteric Enzymes and the Hill Equation