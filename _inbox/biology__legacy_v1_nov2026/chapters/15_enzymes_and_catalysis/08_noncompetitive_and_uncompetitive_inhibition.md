## Noncompetitive and Uncompetitive Inhibition

### Overview

**Noncompetitive inhibition** and **uncompetitive inhibition** are two modes of reversible enzyme inhibition in which the inhibitor does **not** compete with the substrate for the free enzyme. Both reduce the apparent maximum velocity ($V_{max}$), and, unlike competitive inhibition, neither can be fully overcome by raising substrate concentration.

- **Noncompetitive inhibition (pure form)**: the inhibitor binds with **equal affinity** to the free enzyme ($E$) and the enzyme-substrate complex ($ES$), usually at a site distinct from the active site (an **allosteric site**, meaning a regulatory binding site away from the active site). The apparent $V_{max}$ falls, and $K_M$ is unchanged.
- **Uncompetitive inhibition**: the inhibitor binds **only to the $ES$ complex**, often at a site that is created or exposed after substrate binds. Both the apparent $V_{max}$ and the apparent $K_M$ fall by the same factor.
- **Mixed inhibition** is the general case, in which the inhibitor binds both $E$ and $ES$ with **different** affinities. Pure noncompetitive inhibition is the special case in which the two affinities are equal.

The **Michaelis-Menten equation** (the standard rate law relating initial velocity $v_0$ to substrate concentration $[S]$ through $V_{max}$ and the Michaelis constant $K_M$, the substrate concentration giving half-maximal rate) is the reference point:

$$v_0=\frac{V_{max}[S]}{K_M+[S]}$$

**Key Points**

- Pure noncompetitive: apparent $V_{max}$ decreases, $K_M$ unchanged; lines intersect on the x-axis of a Lineweaver-Burk plot.
- Uncompetitive: apparent $V_{max}$ and $K_M$ both decrease by the same factor; lines are parallel.
- Neither mode is relieved by increasing $[S]$. Uncompetitive inhibition is in fact **more effective** at high $[S]$, because more $ES$ is available to bind the inhibitor.
- Terminology varies. Some texts use "noncompetitive" for any inhibitor that lowers $V_{max}$ and binds $E$ and $ES$ (including mixed), whereas the strict definition used here requires $K_i = K_i'$.
- True uncompetitive inhibition is uncommon for single-substrate enzymes but is relatively common in multi-substrate reactions.

### Kinetic Schemes

The complete scheme includes binding of the inhibitor to both enzyme forms:

```mermaid
flowchart LR
    E["E"] -->|"+ S (k1)"| ES["ES"]
    ES -->|"kcat"| EP["E + P"]
    E -->|"+ I (Ki)"| EI["EI"]
    ES -->|"+ I (Ki')"| ESI["ESI (dead end)"]
    EI -->|"+ S (alpha-modified)"| ESI
```

Two inhibition constants are defined:

$$K_i=\frac{[E][I]}{[EI]},\qquad K_i'=\frac{[ES][I]}{[ESI]}$$

and two dimensionless factors:

$$\alpha=1+\frac{[I]}{K_i},\qquad \alpha'=1+\frac{[I]}{K_i'}$$

The $ESI$ complex is a **dead-end complex** that does not form product (in the strict treatment).

| Mode | $EI$ forms? | $ESI$ forms? | Relationship |
| --- | --- | --- | --- |
| Competitive | Yes | No | $\alpha>1,\ \alpha'=1$ |
| Uncompetitive | No | Yes | $\alpha=1,\ \alpha'>1$ |
| Pure noncompetitive | Yes | Yes | $K_i=K_i'$, so $\alpha=\alpha'>1$ |
| Mixed | Yes | Yes | $K_i\ne K_i'$ |

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" role="img" aria-label="Noncompetitive and uncompetitive inhibitor binding">
<title>Noncompetitive vs Uncompetitive Binding (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Noncompetitive vs Uncompetitive Binding (svg_diagram)</text>
<text x="215" y="62" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Pure noncompetitive</text>
<rect x="60" y="85" width="110" height="100" rx="24" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<path d="M95 85 L95 115 Q115 138 135 115 L135 85 Z" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 4" />
<rect x="158" y="150" width="30" height="24" rx="5" fill="#d9534f" fill-opacity="0.85" stroke="#b52b27" stroke-width="2" />
<text x="115" y="210" text-anchor="middle" font-size="12" fill="currentColor">EI (inhibitor at</text>
<text x="115" y="226" text-anchor="middle" font-size="12" fill="currentColor">allosteric site)</text>
<rect x="260" y="85" width="110" height="100" rx="24" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<polygon points="315,125 308,137 294,137 287,125 294,113 308,113" fill="#3cb371" fill-opacity="0.85" stroke="#2e8b57" stroke-width="2" />
<rect x="358" y="150" width="30" height="24" rx="5" fill="#d9534f" fill-opacity="0.85" stroke="#b52b27" stroke-width="2" />
<text x="315" y="210" text-anchor="middle" font-size="12" fill="currentColor">ESI (both bound)</text>
<text x="215" y="260" text-anchor="middle" font-size="12" fill="currentColor">I binds E and ES with equal affinity</text>
<text x="215" y="278" text-anchor="middle" font-size="12" fill="currentColor">Vmax lowered, KM unchanged</text>
<text x="670" y="62" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Uncompetitive</text>
<rect x="500" y="85" width="110" height="100" rx="24" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<path d="M535 85 L535 115 Q555 138 575 115 L575 85 Z" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="5 4" />
<text x="555" y="210" text-anchor="middle" font-size="12" fill="currentColor">E (no inhibitor site)</text>
<rect x="700" y="85" width="110" height="100" rx="24" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<polygon points="755,125 748,137 734,137 727,125 734,113 748,113" fill="#3cb371" fill-opacity="0.85" stroke="#2e8b57" stroke-width="2" />
<rect x="798" y="150" width="30" height="24" rx="5" fill="#d9534f" fill-opacity="0.85" stroke="#b52b27" stroke-width="2" />
<text x="755" y="210" text-anchor="middle" font-size="12" fill="currentColor">ESI (I binds only after S)</text>
<text x="655" y="260" text-anchor="middle" font-size="12" fill="currentColor">I binds ES only</text>
<text x="655" y="278" text-anchor="middle" font-size="12" fill="currentColor">Vmax and KM both lowered</text>
<polygon points="90,335 83,347 69,347 62,335 69,323 83,323" fill="#3cb371" fill-opacity="0.85" stroke="#2e8b57" stroke-width="2" />
<text x="102" y="339" font-size="12" fill="currentColor">substrate (S)</text>
<rect x="220" y="324" width="28" height="22" rx="5" fill="#d9534f" fill-opacity="0.85" stroke="#b52b27" stroke-width="2" />
<text x="258" y="339" font-size="12" fill="currentColor">inhibitor (I)</text>
</svg>

The schematic is not to scale. The dashed outline marks the catalytic site.

### Kinetic Derivation

#### General Reversible Inhibition Model

Assume rapid-equilibrium binding of $I$ to $E$ and $ES$, and a steady state for $ES$. Conservation of enzyme gives:

$$[E]_T=[E]+[ES]+[EI]+[ESI]$$

Using the inhibitor equilibria $[EI]=[E][I]/K_i$ and $[ESI]=[ES][I]/K_i'$, together with $[E]=K_M[ES]/[S]$:

$$[E]_T=[ES]\left(\frac{K_M}{[S]}\alpha+\alpha'\right)$$

Solving for $[ES]$ and multiplying by $k_{cat}$ (with $V_{max}=k_{cat}[E]_T$):

$$v_0=\frac{V_{max}[S]}{\alpha K_M+\alpha'[S]}$$

This single expression covers all reversible inhibition modes. Dividing through by $\alpha'$ gives the Michaelis-Menten form with apparent parameters:

$$v_0=\frac{\left(V_{max}/\alpha'\right)[S]}{\left(\alpha K_M/\alpha'\right)+[S]}$$



$$V_{max}^{app}=\frac{V_{max}}{\alpha'},\qquad K_M^{app}=\frac{\alpha K_M}{\alpha'}$$

#### Pure Noncompetitive Case ($K_i=K_i'$, $\alpha=\alpha'$)

$$v_0=\frac{V_{max}[S]}{\alpha\,(K_M+[S])},\qquad V_{max}^{app}=\frac{V_{max}}{\alpha},\quad K_M^{app}=K_M$$

The inhibitor effectively removes a fraction of the enzyme from the catalytic pool regardless of $[S]$, so it behaves like a **lowering of the enzyme concentration**.

#### Uncompetitive Case ($\alpha=1$)

$$v_0=\frac{V_{max}[S]}{K_M+\alpha'[S]},\qquad V_{max}^{app}=\frac{V_{max}}{\alpha'},\quad K_M^{app}=\frac{K_M}{\alpha'}$$

Because the inhibitor binds and stabilizes $ES$, the effective affinity for substrate rises (lower apparent $K_M$) while the turnover capacity falls (lower apparent $V_{max}$). The ratio $V_{max}^{app}/K_M^{app}=V_{max}/K_M$ stays constant.

```mermaid
flowchart TD
    A["Reversible inhibitor binds E and/or ES"] --> B{"Which forms bind I?"}
    B -->|"E only"| C["Competitive: alpha' = 1"]
    B -->|"ES only"| D["Uncompetitive: alpha = 1"]
    B -->|"Both, Ki = Ki'"| E["Pure noncompetitive: alpha = alpha'"]
    B -->|"Both, Ki != Ki'"| F["Mixed: alpha != alpha'"]
```

### Summary of Apparent Parameters

| Mode | $V_{max}^{app}$ | $K_M^{app}$ | $(V_{max}/K_M)^{app}$ |
| --- | --- | --- | --- |
| Competitive | $V_{max}$ | $\alpha K_M$ | Decreases |
| Uncompetitive | $V_{max}/\alpha'$ | $K_M/\alpha'$ | Unchanged |
| Pure noncompetitive | $V_{max}/\alpha$ | $K_M$ | Decreases by $\alpha$ |
| Mixed | $V_{max}/\alpha'$ | $\alpha K_M/\alpha'$ | Decreases by $\alpha$ |

### Double-Reciprocal (Lineweaver-Burk) Analysis

The **Lineweaver-Burk plot** (a linearization graphing $1/v_0$ against $1/[S]$) of the general inhibited equation is:

$$\frac{1}{v_0}=\frac{\alpha K_M}{V_{max}}\cdot\frac{1}{[S]}+\frac{\alpha'}{V_{max}}$$

| Feature | Pure Noncompetitive | Uncompetitive |
| --- | --- | --- |
| Slope | $\alpha K_M/V_{max}$ (increases) | $K_M/V_{max}$ (unchanged) |
| y-intercept | $\alpha/V_{max}$ (increases) | $\alpha'/V_{max}$ (increases) |
| x-intercept | $-1/K_M$ (unchanged) | $-\alpha'/K_M$ (more negative) |
| Line family | Intersect on the x-axis | Parallel |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="100%" role="img" aria-label="Lineweaver-Burk plots for noncompetitive and uncompetitive inhibition">
<title>Lineweaver-Burk Patterns (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Lineweaver-Burk Patterns (svg_diagram)</text>
<line x1="30" y1="250" x2="370" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="200" y1="70" x2="200" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="330" x2="360" y2="150" stroke="#4a90d9" stroke-width="2.5" />
<line x1="60" y1="345" x2="360" y2="85" stroke="#f28c28" stroke-width="2.5" />
<circle cx="110" cy="250" r="4" fill="currentColor" />
<text x="110" y="270" text-anchor="middle" font-size="11" fill="currentColor">-1/KM (shared)</text>
<text x="200" y="62" text-anchor="middle" font-size="11" fill="currentColor">1/v0</text>
<text x="350" y="268" text-anchor="middle" font-size="11" fill="currentColor">1/[S]</text>
<text x="200" y="372" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Noncompetitive</text>
<line x1="430" y1="250" x2="770" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="600" y1="70" x2="600" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="450" y1="320" x2="760" y2="170" stroke="#4a90d9" stroke-width="2.5" />
<line x1="450" y1="280" x2="760" y2="130" stroke="#f28c28" stroke-width="2.5" />
<text x="600" y="62" text-anchor="middle" font-size="11" fill="currentColor">1/v0</text>
<text x="750" y="268" text-anchor="middle" font-size="11" fill="currentColor">1/[S]</text>
<text x="600" y="372" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Uncompetitive (parallel)</text>
</svg>

In each panel the blue line is the lower-inhibitor condition and the orange line is the higher-inhibitor condition. The panels are schematic only.

### Determining the Inhibition Constants

#### Secondary (Replot) Analysis

| Replot | Equation | x-intercept |
| --- | --- | --- |
| Slope vs $[I]$ | $\dfrac{K_M}{V_{max}}\left(1+\dfrac{[I]}{K_i}\right)$ | $-K_i$ |
| y-intercept vs $[I]$ | $\dfrac{1}{V_{max}}\left(1+\dfrac{[I]}{K_i'}\right)$ | $-K_i'$ |

For **uncompetitive** inhibition only the y-intercept replot is informative, giving $K_i'$. For **pure noncompetitive** inhibition both replots give the same value ($K_i=K_i'$). For **mixed** inhibition the two values differ.

#### Dixon and Cornish-Bowden Plots

- A **Dixon plot** ($1/v_0$ vs $[I]$ at several $[S]$) gives lines that intersect on the x-axis at $-K_i$ for pure noncompetitive inhibition, and parallel lines for uncompetitive inhibition.
- A **Cornish-Bowden plot** ($[S]/v_0$ vs $[I]$ at several $[S]$) gives parallel lines for competitive inhibition and an intersection at $[I]=-K_i'$ for uncompetitive inhibition. Combined with the Dixon plot, it helps distinguish modes unambiguously.

#### Global Nonlinear Regression

The preferred approach fits all $(S, I, v_0)$ data simultaneously to the general rate law and compares models statistically.

**Example**

```python
import numpy as np
from scipy.optimize import curve_fit

def mixed(X, Vmax, Km, Ki, Kip):
    S, I = X
    a, ap = 1 + I / Ki, 1 + I / Kip
    return Vmax * S / (a * Km + ap * S)

# Synthetic uncompetitive data: Vmax=100, Km=20, Ki' = 10 (uM)
S = np.tile([5, 10, 20, 40, 80, 160], 3).astype(float)
I = np.repeat([0.0, 10.0, 30.0], 6)
rng = np.random.default_rng(7)
true = 100 * S / (20 + (1 + I / 10) * S)
v = true * (1 + 0.03 * rng.standard_normal(true.size))

# Large Ki bound approximates "no binding to free enzyme"
popt, pcov = curve_fit(mixed, (S, I), v, p0=[80, 15, 500, 8],
                       bounds=([1, 1, 0.1, 0.1], [1e3, 1e3, 1e6, 1e3]))
for n, val in zip(["Vmax", "Km", "Ki", "Ki'"], popt):
    print(f"{n} = {val:.2f}")
```

**Output**

The fit should return $V_{max}\approx100$, $K_M\approx20$, and $K_i'\approx10$, with $K_i$ driven toward the upper bound because the data contain no binding to free enzyme. Exact values depend on the random noise [Inference: expect modest run-to-run variation].

### Worked Examples

All values are illustrative.

#### Example 1: Pure Noncompetitive Inhibition

An enzyme has $V_{max}=100\ \mu M\,min^{-1}$ and $K_M=20\ \mu M$. A pure noncompetitive inhibitor at $[I]=15\ \mu M$ has $K_i=K_i'=5\ \mu M$.

$$\alpha=\alpha'=1+\frac{15}{5}=4$$



$$V_{max}^{app}=\frac{100}{4}=25\ \mu M\,min^{-1},\qquad K_M^{app}=20\ \mu M$$

At $[S]=20\ \mu M$:

- Uninhibited: $v_0=\dfrac{100\times20}{20+20}=50\ \mu M\,min^{-1}$
- Inhibited: $v_i=\dfrac{25\times20}{20+20}=12.5\ \mu M\,min^{-1}$

The fractional inhibition is $75\%$ at every $[S]$ because $v_i/v_0=1/\alpha=0.25$ for all substrate concentrations.

#### Example 2: Uncompetitive Inhibition

The same enzyme is inhibited by an uncompetitive inhibitor at $[I]=15\ \mu M$ with $K_i'=5\ \mu M$, so $\alpha'=4$.

$$V_{max}^{app}=25\ \mu M\,min^{-1},\qquad K_M^{app}=\frac{20}{4}=5\ \mu M$$

Compute the inhibited rate at two substrate concentrations, using $v_i=\dfrac{V_{max}[S]}{K_M+\alpha'[S]}$:

| $[S]$ ($\mu M$) | $v_0$ (no inhibitor) | $v_i$ (inhibited) | Fractional inhibition |
| --- | --- | --- | --- |
| 5 | $\dfrac{100\times5}{25}=20.0$ | $\dfrac{100\times5}{20+20}=12.5$ | 37.5% |
| 20 | $50.0$ | $\dfrac{100\times20}{20+80}=20.0$ | 60% |
| 200 | $\dfrac{100\times200}{220}=90.9$ | $\dfrac{100\times200}{20+800}=24.4$ | 73.2% |

In contrast to the noncompetitive case, fractional inhibition **rises** with $[S]$ and approaches $1-1/\alpha'=75\%$ at saturation.

#### Example 3: General Fractional Inhibition

The velocity ratio for the general model is:

$$\frac{v_i}{v_0}=\frac{K_M+[S]}{\alpha K_M+\alpha'[S]}$$

For pure noncompetitive inhibition this reduces to $1/\alpha$, independent of $[S]$. For uncompetitive inhibition it is $\dfrac{K_M+[S]}{K_M+\alpha'[S]}$, which decreases as $[S]$ grows.

#### Example 4: Distinguishing Modes From Apparent Parameters

Measurements at $[I]=10\ \mu M$ give $V_{max}^{app}=50$ and $K_M^{app}=10\ \mu M$, versus $V_{max}=100$ and $K_M=20\ \mu M$ without inhibitor.

- $V_{max}/V_{max}^{app}=2=\alpha'$, so $K_i'=10/(2-1)=10\ \mu M$.
- $K_M/K_M^{app}=2=\alpha'/\alpha$, so $\alpha=1$.

Because $\alpha=1$, the pattern is **uncompetitive** with $K_i'=10\ \mu M$.

### Fractional Inhibition as a Function of Substrate

| Mode | Dependence of $v_i/v_0$ on $[S]$ |
| --- | --- |
| Competitive | Approaches 1 as $[S]\to\infty$ (inhibition fully relieved) |
| Pure noncompetitive | Constant at $1/\alpha$ |
| Uncompetitive | Falls toward $1/\alpha'$ as $[S]\to\infty$ (inhibition grows) |
| Mixed | Moves from $1/\alpha$ at low $[S]$ toward $1/\alpha'$ at high $[S]$ |

This behavior is a useful experimental test. If inhibition **strengthens** as substrate rises, binding to $ES$ is favored.

### Relationship to $IC_{50}$ and the Cheng-Prusoff Equation

The **half-maximal inhibitory concentration** ($IC_{50}$) is the inhibitor concentration that reduces the rate by half under specified assay conditions. Its relation to $K_i$ depends on the mode:

| Mode | Relationship |
| --- | --- |
| Competitive | $IC_{50}=K_i\left(1+\dfrac{[S]}{K_M}\right)$ |
| Pure noncompetitive | $IC_{50}=K_i$ (independent of $[S]$) |
| Uncompetitive | $IC_{50}=K_i'\left(1+\dfrac{K_M}{[S]}\right)$ |

The relationships hold under the simple rapid-equilibrium assumptions and negligible inhibitor depletion. For pure noncompetitive inhibition, $IC_{50}$ does not depend on substrate concentration, which makes it a practical diagnostic.

**Example**

An uncompetitive inhibitor with $K_i'=10\ nM$ is assayed at $[S]=K_M$.

$$IC_{50}=10\times(1+1)=20\ nM$$

At $[S]=10K_M$, $IC_{50}=10\times1.1=11\ nM$, so the apparent potency increases with substrate concentration, which is the opposite of the competitive trend.

### Structural and Mechanistic Basis

#### Noncompetitive Inhibition

- The inhibitor binds at an **allosteric** site distinct from the substrate site. Binding changes the conformation or dynamics of the enzyme so that catalysis is impaired without blocking substrate binding.
- Other mechanisms include removal of an essential **cofactor** or metal ion, and binding that distorts the catalytic site geometry.
- Heavy-metal ions that bind essential thiol groups (for example $Hg^{2+}$ or $Pb^{2+}$) can reduce activity in a way that resembles noncompetitive kinetics, though many such effects are irreversible and need separate treatment.

#### Uncompetitive Inhibition

- The inhibitor binds a site that appears only after substrate binding, for instance one created by a **conformational change** (lid or loop closure).
- In **multi-substrate** enzymes, a product-like inhibitor can bind only the enzyme form that carries the first substrate.
- Binding to $ES$ is thermodynamically coupled to substrate binding, so the inhibitor also pulls the equilibrium toward $ES$ and lowers the apparent $K_M$ (a **mass-action** effect).

### Examples in Biochemistry and Medicine

| Enzyme | Inhibitor | Mode (as commonly described) | Notes |
| --- | --- | --- | --- |
| Alkaline phosphatase (placental and intestinal isozymes) | L-Phenylalanine and related amino acids | Uncompetitive | Classic textbook example; used to distinguish isozymes |
| Human immunodeficiency virus reverse transcriptase | Nevirapine, efavirenz (NNRTIs) | Noncompetitive or mixed | Bind an allosteric pocket near the active site; drug resistance arises from mutations at that pocket |
| Lithium and inositol monophosphatase | Lithium ($Li^+$) | Uncompetitive | Often cited to explain lithium's effect on phosphoinositide signaling |
| Glutamate-activated and related enzymes | Various | Uncompetitive | Frequently cited for illustrating the principle |
| Glycogen phosphorylase | Caffeine, glucose (allosteric inhibition) | Allosteric, noncompetitive-like | Stabilizes the inactive conformation |
| Acetylcholinesterase | Certain peripheral-site ligands | Mixed or noncompetitive | Bind the peripheral anionic site |
| Cytochrome c oxidase | Cyanide (binds heme iron) | Noncompetitive with respect to cytochrome c | Blocks electron transfer and oxygen reduction |
| Carbonic anhydrase | Heavy metals, anions | Noncompetitive or mixed | Depends on conditions |

The classification of specific inhibitors depends on the assay and on which substrate is varied, so literature descriptions can differ.

#### Multi-Substrate Reactions

In a two-substrate enzyme, an inhibitor that is competitive with respect to substrate $A$ is frequently **noncompetitive** or **uncompetitive** with respect to substrate $B$, depending on the order of binding. For example, in an **ordered sequential** mechanism where $A$ binds first, an inhibitor that competes with $A$ appears:

| Substrate Varied | Observed Pattern |
| --- | --- |
| $A$ (first substrate) | Competitive |
| $B$ (second substrate) | Noncompetitive or uncompetitive, depending on whether saturating $A$ is present |

Product inhibition patterns in multi-substrate kinetics are used to deduce the order of substrate binding and product release.

### Comparison With Competitive and Mixed Inhibition

| Feature | Competitive | Uncompetitive | Pure Noncompetitive | Mixed |
| --- | --- | --- | --- | --- |
| Binds | $E$ | $ES$ | $E$ and $ES$ equally | $E$ and $ES$ unequally |
| $V_{max}^{app}$ | Same | Lower | Lower | Lower |
| $K_M^{app}$ | Higher | Lower | Same | Higher or lower |
| Overcome by high $[S]$ | Yes | No (worsens) | No | Partially |
| Lineweaver-Burk | Intersect on y-axis | Parallel | Intersect on x-axis | Intersect off-axis |
| Dixon plot | Intersect above x-axis | Parallel | Intersect on x-axis | Intersect off-axis |
| Cornish-Bowden plot | Parallel | Intersect | Intersect | Intersect |

### Experimental Design

1. **Establish the uninhibited baseline** at several substrate concentrations spanning about $0.2K_M$ to $5K_M$ or higher.
2. **Choose inhibitor concentrations** (at least three nonzero values) around the estimated $K_i$ or $IC_{50}$.
3. **Extend the substrate range upward**, because the difference between competitive, mixed, and uncompetitive modes is most visible at high $[S]$.
4. **Measure true initial rates**, keeping substrate depletion low (about 5 to 10%).
5. **Include controls** for background, solvent (for example DMSO), and inhibitor interference with detection.
6. **Pre-incubate** the enzyme with the inhibitor to check for slow-binding behavior.
7. **Fit globally** to all four models and compare using AIC or an F-test, then confirm with orthogonal experiments.

**Common Pitfalls**

- Using $[S]$ only below $K_M$, which cannot separate competitive from mixed inhibition.
- Reporting an inhibitor as "noncompetitive" when $K_i$ and $K_i'$ are merely similar, without a statistical test of equality.
- Ignoring **inhibitor depletion** when $K_i$ is comparable to $[E]_T$, which requires the Morrison equation.
- **Aggregation-based** nonspecific inhibition that mimics noncompetitive kinetics. Adding a nonionic detergent and checking for sensitivity to enzyme concentration are common controls.
- Irreversible or **time-dependent** inhibition misinterpreted as reversible noncompetitive inhibition. Dialysis or dilution experiments check reversibility.

### Applications

- **Drug discovery**: allosteric and uncompetitive inhibitors can offer **selectivity** because allosteric sites are often less conserved than active sites. Uncompetitive inhibitors can remain potent in cells with **high substrate levels**, whereas competitive inhibitors lose potency in that setting.
- **Metabolic regulation**: feedback inhibition frequently acts through allosteric sites and can produce noncompetitive or mixed kinetics.
- **Toxicology**: some poisons act on essential groups or cofactors with noncompetitive kinetics.
- **Enzyme analysis**: patterns of inhibition serve as a diagnostic for kinetic mechanism and for identifying isozymes.

### Common Misconceptions

- **"Noncompetitive and uncompetitive mean the same thing."** They differ. Noncompetitive inhibitors bind $E$ and $ES$ equally, and uncompetitive inhibitors bind only $ES$.
- **"A noncompetitive inhibitor always binds an allosteric site."** Often true, but the kinetic definition depends on binding to both $E$ and $ES$ with equal affinity, not on structural location.
- **"Noncompetitive inhibition changes $K_M$."** In the pure case, $K_M$ is unchanged. Mixed inhibition changes it.
- **"Uncompetitive inhibition lowers $K_M$, so the enzyme becomes better."** The lower apparent $K_M$ is accompanied by a proportional fall in $V_{max}$, and the efficiency ratio $V_{max}/K_M$ is unchanged.
- **"Parallel lines always mean uncompetitive inhibition."** In single-substrate inhibition studies, yes, but in two-substrate analysis parallel lines are the pattern for a **ping-pong** mechanism.
- **"High substrate always overcomes inhibition."** Only for competitive inhibition.
- **"Pure noncompetitive inhibition is common."** Truly equal $K_i$ and $K_i'$ are uncommon, and many reported cases are mixed inhibition.

### Limitations and Caveats

- The equations assume rapid-equilibrium inhibitor binding, a single inhibitor site, a dead-end $ESI$ complex, and initial-rate conditions. Behavior may vary with enzyme, temperature, pH, and ionic strength.
- If the $ESI$ complex retains partial activity, the rate law changes (**partial inhibition**) and the velocity does not reach zero even at saturating inhibitor.
- Kinetic patterns alone cannot determine the physical binding site, and structural or biophysical data are needed for confirmation.
- Numerical values in this reference are illustrative and do not correspond to a specific enzyme.

### Self-Check Questions

1. **How does pure noncompetitive inhibition change $V_{max}$ and $K_M$?** $V_{max}^{app}=V_{max}/\alpha$ decreases and $K_M$ is unchanged.
2. **How does uncompetitive inhibition change them?** Both decrease by the same factor, $\alpha'=1+[I]/K_i'$.
3. **What Lineweaver-Burk pattern identifies uncompetitive inhibition?** Parallel lines, because the slope $K_M/V_{max}$ is unchanged.
4. **Why does uncompetitive inhibition become stronger at high $[S]$?** The inhibitor binds only $ES$, and a higher substrate concentration increases the proportion of enzyme in the $ES$ form.
5. **An inhibitor at $[I]=20\ \mu M$ lowers $V_{max}$ from 80 to 20 and leaves $K_M$ unchanged. Which type and what $K_i$?** Pure noncompetitive with $\alpha=4$, so $[I]/K_i=3$ and $K_i\approx6.7\ \mu M$.
6. **In a Lineweaver-Burk experiment, where do the lines meet for pure noncompetitive inhibition?** On the x-axis at $-1/K_M$.
7. **What distinguishes mixed from pure noncompetitive inhibition?** In mixed inhibition $K_i\ne K_i'$, so the lines intersect off the x-axis and $K_M^{app}$ differs from $K_M$.
8. **How does $IC_{50}$ vary with substrate concentration for a pure noncompetitive inhibitor?** It does not, since $IC_{50}=K_i$.

**Conclusion**

Noncompetitive and uncompetitive inhibition describe inhibitors that bind outside the substrate-competition framework, with noncompetitive inhibitors binding free enzyme and the enzyme-substrate complex equally, and uncompetitive inhibitors binding only the enzyme-substrate complex. Both lower the apparent $V_{max}$ and cannot be overcome by adding substrate, but they differ in their effect on $K_M$, on the shape of double-reciprocal plots, and on how inhibition varies with substrate concentration. The general rate law with the factors $\alpha$ and $\alpha'$ unifies these modes with competitive and mixed inhibition, and global fitting with statistical model comparison provides the most reliable assignment of mechanism.

**Related Topics**

- Competitive inhibition and the Cheng-Prusoff relationship
- Mixed inhibition and partial inhibition models
- Dixon and Cornish-Bowden plots
- Allosteric regulation and feedback inhibition
- Multi-substrate kinetics and product inhibition patterns
- Tight-binding inhibition and the Morrison equation
- Irreversible and time-dependent inhibition
- Allosteric drug design and non-nucleoside inhibitors
- Model discrimination using AIC and F-tests
- Enzyme kinetics in cellular environments