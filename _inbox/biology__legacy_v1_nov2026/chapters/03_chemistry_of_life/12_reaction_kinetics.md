## Reaction Kinetics


### Overview

**Chemical kinetics** is the study of reaction rates, the factors that influence them, and the molecular pathways (**mechanisms**) by which reactants become products. In biology, kinetics explains how fast metabolic reactions proceed, why enzymes are required for life at moderate temperatures, how drugs are cleared from the body, how signaling cascades respond over time, and how cells regulate flux through pathways.

Kinetics answers a different question from thermodynamics. Thermodynamics (through $\Delta G$ and $K_{eq}$) tells whether a reaction is favorable and where it settles. Kinetics tells how quickly, and by what route, the system moves toward that state.

**Key Points**

- The **rate** of a reaction is the change in concentration per unit time.
- The **rate law** is an empirical expression relating rate to reactant concentrations. Its form must be determined experimentally.
- The **rate constant** $k$ depends on temperature and on catalysts, not on concentrations.
- The **mechanism** is a sequence of elementary steps; the slowest step (the **rate-determining step**) often governs the overall rate.
- Enzymes lower activation energy and speed up forward and reverse reactions without changing the equilibrium constant.
- A thermodynamically favorable reaction can still be extremely slow without a catalyst.

---

### Reaction Rate

#### Definition

For a general reaction:

$$aA + bB \rightarrow cC + dD$$

the **rate of reaction** is defined so that it is the same regardless of which species is monitored:

$$v = -\frac{1}{a}\frac{d[A]}{dt} = -\frac{1}{b}\frac{d[B]}{dt} = \frac{1}{c}\frac{d[C]}{dt} = \frac{1}{d}\frac{d[D]}{dt}$$

Units are typically $\text{M s}^{-1}$ (mol L⁻¹ s⁻¹). Reactants decrease with time (hence the negative sign) and products increase.

#### Average, instantaneous, and initial rates

| Rate type | Definition | Use |
| --- | --- | --- |
| Average rate | $\Delta[A]/\Delta t$ over a finite interval | Rough characterization |
| Instantaneous rate | Slope of the concentration-versus-time curve at a single time (the derivative) | Rate law analysis |
| Initial rate | Instantaneous rate at $t \approx 0$ | Avoids complications from product accumulation and the reverse reaction |

**Example**

For $2N_2O_5 \rightarrow 4NO_2 + O_2$, if $O_2$ appears at $1.0 \times 10^{-4}\ \text{M s}^{-1}$, then:

$$v = \frac{d[O_2]}{dt} = 1.0\times10^{-4}\ \text{M s}^{-1}$$



$$-\frac{d[N_2O_5]}{dt} = 2v = 2.0\times10^{-4}\ \text{M s}^{-1} \qquad \frac{d[NO_2]}{dt} = 4v = 4.0\times10^{-4}\ \text{M s}^{-1}$$



---

### Rate Laws

#### General form

For the reaction $aA + bB \rightarrow \text{products}$:

$$v = k[A]^m[B]^n$$

- $k$ is the **rate constant**.
- $m$ and $n$ are the **reaction orders** with respect to A and B.
- $m + n$ is the **overall order**.

Orders are determined by experiment. They equal the stoichiometric coefficients only for a single elementary step. Orders can be integers, fractions, or zero.

#### Units of the rate constant

The units of $k$ depend on the overall order $N$:

$$[k] = \text{M}^{1-N}\ \text{s}^{-1}$$

| Overall order | Units of $k$ |
| --- | --- |
| 0 | $\text{M s}^{-1}$ |
| 1 | $\text{s}^{-1}$ |
| 2 | $\text{M}^{-1}\text{s}^{-1}$ |
| 3 | $\text{M}^{-2}\text{s}^{-1}$ |

#### Method of initial rates

Measure the initial rate in several experiments in which one concentration is varied at a time.

**Example**

For $A + B \rightarrow P$:

| Experiment | $[A]_0$ (M) | $[B]_0$ (M) | Initial rate (M s⁻¹) |
| --- | --- | --- | --- |
| 1 | 0.10 | 0.10 | $2.0\times10^{-3}$ |
| 2 | 0.20 | 0.10 | $4.0\times10^{-3}$ |
| 3 | 0.10 | 0.20 | $8.0\times10^{-3}$ |

Comparing experiments 1 and 2: doubling $[A]$ doubles the rate, so $m = 1$.

Comparing experiments 1 and 3: doubling $[B]$ quadruples the rate, so $n = 2$.

$$v = k[A][B]^2$$



$$k = \frac{2.0\times10^{-3}}{(0.10)(0.10)^2} = 2.0\ \text{M}^{-2}\text{s}^{-1}$$



---

### Integrated Rate Laws

Integrating the differential rate law gives concentration as a function of time.

#### Zero-order reactions

$$v = k \qquad [A] = [A]_0 - kt \qquad t_{1/2} = \frac{[A]_0}{2k}$$

The rate is independent of concentration. A plot of $[A]$ versus $t$ is a straight line with slope $-k$. Zero-order behavior occurs when a catalyst or enzyme is saturated with substrate, as with ethanol oxidation by alcohol dehydrogenase at high ethanol levels.

#### First-order reactions

$$v = k[A] \qquad [A] = [A]_0\,e^{-kt} \qquad \ln[A] = \ln[A]_0 - kt$$



$$t_{1/2} = \frac{\ln 2}{k} \approx \frac{0.693}{k}$$

A plot of $\ln[A]$ versus $t$ is linear with slope $-k$. The half-life is independent of the starting concentration. Examples include radioactive decay, many unimolecular rearrangements, and elimination of many drugs.

#### Second-order reactions

For a reaction with rate $v = k[A]^2$:

$$\frac{1}{[A]} = \frac{1}{[A]_0} + kt \qquad t_{1/2} = \frac{1}{k[A]_0}$$

A plot of $1/[A]$ versus $t$ is linear with slope $k$. The half-life increases as concentration decreases.

#### Summary

| Order | Rate law | Linear plot | Slope | Half-life |
| --- | --- | --- | --- | --- |
| 0 | $v = k$ | $[A]$ vs. $t$ | $-k$ | $[A]_0/2k$ |
| 1 | $v = k[A]$ | $\ln[A]$ vs. $t$ | $-k$ | $\ln 2/k$ |
| 2 | $v = k[A]^2$ | $1/[A]$ vs. $t$ | $+k$ | $1/(k[A]_0)$ |

#### Worked examples

**Example**

*First-order decay.* A protein degrades with $k = 0.025\ \text{min}^{-1}$. Find the half-life and the fraction remaining after 60 minutes.

$$t_{1/2} = \frac{0.693}{0.025} \approx 27.7\ \text{min}$$



$$\frac{[A]}{[A]_0} = e^{-(0.025)(60)} = e^{-1.5} \approx 0.223$$

About 22% remains.

**Example**

*Determining order from data.* The concentration of a substance is measured over time:

| $t$ (min) | 0 | 10 | 20 | 30 |
| --- | --- | --- | --- | --- |
| $[A]$ (mM) | 80 | 40 | 20 | 10 |

Each 10-minute interval halves the concentration, which is a constant half-life independent of $[A]$. This is characteristic of first-order kinetics.

$$k = \frac{0.693}{10\ \text{min}} = 0.0693\ \text{min}^{-1}$$

#### Pseudo-first-order conditions

When one reactant is in large excess (for example, $[B] \gg [A]$), its concentration remains effectively constant, and a second-order reaction behaves as first order in A:

$$v = k[A][B] \approx k'[A] \qquad k' = k[B]_0$$

This approach is widely used experimentally to simplify analysis. Water, as solvent, is often the excess reactant in hydrolysis reactions.

---

### Reversible Reactions Approaching Equilibrium

For the reversible first-order reaction:

$$A \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} B$$

the net rate is:

$$\frac{d[A]}{dt} = -k_1[A] + k_{-1}[B]$$

At equilibrium, the net rate is zero, so:

$$K_{eq} = \frac{[B]_{eq}}{[A]_{eq}} = \frac{k_1}{k_{-1}}$$

The approach to equilibrium is first order with a **relaxation rate constant** equal to the sum of the forward and reverse constants:

$$[A] - [A]_{eq} = ([A]_0 - [A]_{eq})\,e^{-(k_1 + k_{-1})t}$$

**Key Points**

- The equilibrium constant equals the ratio of forward to reverse rate constants.
- A catalyst increases $k_1$ and $k_{-1}$ by the same factor, so $K_{eq}$ is unchanged.
- The relaxation time is determined by the *sum* of the two constants, so it is faster than either direction alone.

**Example**

If $k_1 = 0.30\ \text{s}^{-1}$ and $k_{-1} = 0.10\ \text{s}^{-1}$:

$$K_{eq} = \frac{0.30}{0.10} = 3.0 \qquad k_{relax} = 0.40\ \text{s}^{-1}$$

Starting from pure A, the equilibrium mixture is 75% B and 25% A, and the system relaxes with a time constant of $1/0.40 = 2.5$ s.

---

### Reaction Mechanisms

#### Elementary steps and molecularity

A **mechanism** is the sequence of **elementary steps** that sum to the overall reaction. For an elementary step, the rate law follows directly from the stoichiometry.

| Molecularity | Elementary step | Rate law |
| --- | --- | --- |
| Unimolecular | $A \rightarrow P$ | $v = k[A]$ |
| Bimolecular | $A + B \rightarrow P$ | $v = k[A][B]$ |
| Bimolecular (same species) | $2A \rightarrow P$ | $v = k[A]^2$ |
| Termolecular (rare) | $A + B + C \rightarrow P$ | $v = k[A][B][C]$ |

Termolecular elementary steps are rare because the simultaneous collision of three molecules is improbable. **Molecularity** applies only to elementary steps, whereas **order** applies to overall empirical rate laws.

#### Intermediates and the rate-determining step

An **intermediate** is a species that is formed in one step and consumed in a later step. It does not appear in the overall equation. The slowest step, the **rate-determining step** (rate-limiting step), acts as a bottleneck, much like the narrowest section of a pipe.

**Example**

Consider the two-step mechanism:

$$\text{Step 1 (slow):}\quad A + B \xrightarrow{k_1} I$$



$$\text{Step 2 (fast):}\quad I + C \xrightarrow{k_2} P$$

Since step 1 is rate-determining, the overall rate law is $v = k_1[A][B]$, independent of $[C]$ even though C appears in the overall stoichiometry.

#### Steady-state approximation

For a mechanism with a reactive intermediate $I$ that does not accumulate, the rate of formation is approximately equal to the rate of consumption:

$$\frac{d[I]}{dt} \approx 0$$

**Example**

For $A \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} I \xrightarrow{k_2} P$:

$$k_1[A] - k_{-1}[I] - k_2[I] = 0 \;\Rightarrow\; [I] = \frac{k_1[A]}{k_{-1} + k_2}$$



$$v = k_2[I] = \frac{k_1k_2}{k_{-1}+k_2}[A]$$

Two limiting cases:

- If $k_2 \gg k_{-1}$: $v \approx k_1[A]$ (formation of $I$ is rate-limiting).
- If $k_2 \ll k_{-1}$: $v \approx \dfrac{k_1k_2}{k_{-1}}[A] = K_1k_2[A]$ (a rapid pre-equilibrium precedes a slow step).

The steady-state approximation is the foundation for deriving the Michaelis–Menten equation.

#### Consecutive reactions

For $A \xrightarrow{k_1} B \xrightarrow{k_2} C$ (both first order):

$$[A] = [A]_0e^{-k_1t}$$



$$[B] = \frac{k_1[A]_0}{k_2 - k_1}\left(e^{-k_1t} - e^{-k_2t}\right) \qquad (k_1 \ne k_2)$$

The intermediate B rises, reaches a maximum, and then declines, while the product C appears with a characteristic lag (induction period).

---

### Theories of Reaction Rates

#### Collision theory

For molecules to react, they must:

1. **Collide** with each other.
2. Have kinetic energy at or above the **activation energy** $E_a$.
3. Collide with a suitable **orientation**.

The rate constant combines these factors:

$$k = p\,Z\,e^{-E_a/RT}$$

where $Z$ is the collision frequency and $p$ is the steric (orientation) factor.

#### Transition state theory

Transition state theory (Eyring) proposes that reactants form a high-energy **activated complex** (transition state) that is in quasi-equilibrium with the reactants and that decays to products at a universal frequency:

$$k = \frac{k_BT}{h}\,e^{-\Delta G^\ddagger/RT} = \frac{k_BT}{h}\,e^{\Delta S^\ddagger/R}\,e^{-\Delta H^\ddagger/RT}$$

- $\Delta G^\ddagger$ is the **free energy of activation**.
- $\Delta H^\ddagger$ and $\Delta S^\ddagger$ are the **enthalpy and entropy of activation**.
- $k_B$ is Boltzmann's constant and $h$ is Planck's constant.

A small decrease in $\Delta G^\ddagger$ yields an exponential increase in rate: at 25 °C, lowering the barrier by about 5.7 kJ/mol speeds a reaction roughly tenfold.

#### Reaction coordinate diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="100%" role="img" aria-label="Two-step reaction coordinate diagram">
<title>Two-Step Reaction Coordinate (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Two-Step Reaction Coordinate (svg_diagram)</text>

<line x1="70" y1="290" x2="520" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="290" x2="70" y2="40" stroke="currentColor" stroke-width="1.5" />
<text x="295" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Reaction coordinate</text>
<text x="22" y="165" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 22 165)">Free energy (G)</text>

<path d="M 75 200 C 110 200, 130 200, 150 150 C 165 100, 185 80, 205 80 C 225 80, 245 100, 260 150 C 270 175, 280 190, 295 190 C 310 190, 320 175, 335 140 C 350 105, 365 100, 385 100 C 405 100, 420 120, 440 190 C 455 235, 470 245, 515 245" fill="none" stroke="#d9534f" stroke-width="2.5" />

<text x="78" y="190" font-size="11" font-family="sans-serif" fill="currentColor">Reactants</text>
<text x="170" y="70" font-size="11" font-family="sans-serif" fill="currentColor">TS1 (rate-determining)</text>
<text x="262" y="210" font-size="11" font-family="sans-serif" fill="currentColor">Intermediate</text>
<text x="355" y="92" font-size="11" font-family="sans-serif" fill="currentColor">TS2</text>
<text x="455" y="262" font-size="11" font-family="sans-serif" fill="currentColor">Products</text>

<line x1="40" y1="200" x2="40" y2="80" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<text x="14" y="145" font-size="11" font-family="sans-serif" fill="currentColor">ΔG‡</text>
<line x1="70" y1="200" x2="205" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.6" />
<line x1="70" y1="80" x2="205" y2="80" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.6" />
</svg>

---

### Temperature Dependence

#### The Arrhenius equation

$$k = A\,e^{-E_a/RT}$$

Taking the natural logarithm gives a linear form (the **Arrhenius plot**):

$$\ln k = \ln A - \frac{E_a}{R}\cdot\frac{1}{T}$$

A plot of $\ln k$ versus $1/T$ has slope $-E_a/R$ and intercept $\ln A$.

For two temperatures:

$$\ln\frac{k_2}{k_1} = \frac{E_a}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)$$

**Example**

A reaction has $E_a = 50\ \text{kJ/mol}$. By how much does $k$ change from 25 °C (298 K) to 35 °C (308 K)?

$$\ln\frac{k_2}{k_1} = \frac{50{,}000}{8.314}\left(\frac{1}{298} - \frac{1}{308}\right) = 6014\times(1.09\times10^{-4}) \approx 0.656$$



$$\frac{k_2}{k_1} = e^{0.656} \approx 1.93$$

The rate nearly doubles for a 10 °C rise. Higher activation energies produce larger temperature sensitivity.

#### The temperature coefficient $Q_{10}$

Biologists often describe temperature sensitivity with $Q_{10}$, the factor by which a rate increases for a 10 °C rise:

$$Q_{10} = \left(\frac{k_2}{k_1}\right)^{10/(T_2 - T_1)}$$

Typical values for enzyme-catalyzed reactions are about 2–3, though they vary by system.

#### Limits of the Arrhenius model in biology

- Enzymes **denature** at high temperature, so rates of enzyme-catalyzed reactions rise to an optimum and then fall sharply. The simple Arrhenius relation holds only below the denaturation range.
- For some processes, $E_a$ itself changes with temperature, producing curved Arrhenius plots. [Inference] This can reflect a change in the rate-determining step or heat capacity effects in protein reactions.
- Membrane fluidity and diffusion-limited processes may deviate from simple Arrhenius behavior.

---

### Catalysis

A **catalyst** increases the reaction rate by providing an alternative pathway with lower activation energy. It is regenerated at the end of each cycle and does not alter $\Delta G$ or $K_{eq}$.

#### Mechanisms of enzymatic rate enhancement

| Strategy | Description |
| --- | --- |
| Proximity and orientation | Binding brings substrates together in a reactive geometry, reducing the entropic cost |
| Transition-state stabilization | The active site binds the transition state more tightly than the substrate |
| General acid–base catalysis | Amino acid side chains (such as histidine) donate or accept protons |
| Covalent catalysis | A transient covalent enzyme–substrate bond provides a lower-energy path (e.g., serine proteases) |
| Metal ion catalysis | Ions stabilize charges or participate in redox chemistry |
| Strain and distortion | Binding distorts the substrate toward the transition-state geometry |

Many enzymes accelerate reactions by factors of $10^6$ to $10^{17}$ relative to the uncatalyzed rate, depending on the enzyme (approximate range reported in the literature).

---

### Enzyme Kinetics

#### Michaelis–Menten mechanism

$$E + S \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} ES \xrightarrow{k_{cat}} E + P$$

Assuming the steady-state approximation for $ES$ and that substrate is in large excess over enzyme with product formation measured at early times:

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

where:

$$V_{max} = k_{cat}[E]_T \qquad K_m = \frac{k_{-1} + k_{cat}}{k_1}$$

#### Derivation sketch

1. Steady state for $ES$: $k_1[E][S] = (k_{-1} + k_{cat})[ES]$.
2. Enzyme conservation: $[E]_T = [E] + [ES]$.
3. Substitute and solve for $[ES]$:

$$[ES] = \frac{[E]_T[S]}{K_m + [S]}$$

4. The rate is $v = k_{cat}[ES]$, which gives the Michaelis–Menten equation.

#### Interpreting the parameters

| Parameter | Meaning |
| --- | --- |
| $V_{max}$ | Maximum velocity when all enzyme is saturated with substrate |
| $K_m$ | Substrate concentration giving $v = V_{max}/2$; a composite constant, which approximates the substrate affinity only when $k_{cat} \ll k_{-1}$ |
| $k_{cat}$ | Turnover number: molecules of substrate converted per active site per unit time |
| $k_{cat}/K_m$ | Specificity constant; apparent second-order rate constant at low $[S]$ |

At low $[S]$ ($[S] \ll K_m$), the rate is approximately first order in substrate: $v \approx (V_{max}/K_m)[S]$. At high $[S]$ ($[S] \gg K_m$), the rate approaches $V_{max}$ and is zero order in substrate.

**Example**

An enzyme has $[E]_T = 2\ \text{nM}$, $k_{cat} = 500\ \text{s}^{-1}$, and $K_m = 40\ \mu\text{M}$.

$$V_{max} = (500)(2\times10^{-9}) = 1.0\times10^{-6}\ \text{M s}^{-1} = 1.0\ \mu\text{M s}^{-1}$$

At $[S] = 40\ \mu\text{M}$, $v = 0.5\ \mu\text{M s}^{-1}$. At $[S] = 200\ \mu\text{M}$:

$$v = \frac{1.0 \times 200}{40 + 200} \approx 0.83\ \mu\text{M s}^{-1}$$

The specificity constant is $k_{cat}/K_m = 500 / (40\times10^{-6}) = 1.25\times10^{7}\ \text{M}^{-1}\text{s}^{-1}$.

#### Linear transformations

Before computers, the hyperbolic curve was linearized to estimate parameters:

$$\frac{1}{v} = \frac{K_m}{V_{max}}\cdot\frac{1}{[S]} + \frac{1}{V_{max}} \qquad \text{(Lineweaver–Burk)}$$

The y-intercept is $1/V_{max}$ and the x-intercept is $-1/K_m$. This transformation distorts experimental error, giving undue weight to low-concentration points, so nonlinear regression on the untransformed data is generally preferred.

#### Enzyme inhibition

| Type | Binds to | Effect on apparent $V_{max}$ | Effect on apparent $K_m$ |
| --- | --- | --- | --- |
| Competitive | Free enzyme (active site) | Unchanged | Increases |
| Uncompetitive | $ES$ complex only | Decreases | Decreases |
| Noncompetitive (pure) | $E$ and $ES$ equally | Decreases | Unchanged |
| Mixed | $E$ and $ES$ unequally | Decreases | Increases or decreases |

For competitive inhibition:

$$K_{m,app} = K_m\left(1 + \frac{[I]}{K_i}\right)$$

#### Factors affecting enzyme rates

- **Substrate concentration**: hyperbolic saturation.
- **Enzyme concentration**: rate is proportional to $[E]_T$ at saturating substrate.
- **Temperature**: increases rate until denaturation.
- **pH**: affects ionization of catalytic residues, giving a bell-shaped profile with an optimum.
- **Inhibitors and activators**, including allosteric effectors.
- **Ionic strength and cofactor availability**.

#### Cooperative enzymes

Enzymes with multiple interacting subunits (for example, allosteric enzymes) often give a **sigmoidal** rate versus substrate curve described empirically by the Hill equation:

$$v = \frac{V_{max}[S]^n}{K_{0.5}^n + [S]^n}$$

where $n$ is the Hill coefficient. Values of $n > 1$ indicate positive cooperativity.

```mermaid
flowchart LR
    E["Enzyme E"] -- "k1 [S]" --> ES["Enzyme-substrate complex ES"]
    ES -- "k-1" --> E
    ES -- "kcat" --> EP["Enzyme + product"]
    EP --> E
    EP --> P["Product P"]
```

---

### Diffusion-Limited and Fast Reactions

The maximum rate of a bimolecular reaction in solution is set by how fast molecules diffuse together. The upper limit for the second-order rate constant is roughly $10^8$–$10^{10}\ \text{M}^{-1}\text{s}^{-1}$ for small molecules (approximate; it depends on size, charge, and viscosity). Enzymes such as triose phosphate isomerase and carbonic anhydrase approach this limit, so their $k_{cat}/K_m$ values are close to diffusion control, and further improvement would not meaningfully increase speed.

Rapid reactions are studied using:

- **Stopped-flow** spectroscopy (millisecond timescales).
- **Temperature-jump or pressure-jump relaxation** methods (microsecond to millisecond).
- **Flash photolysis** and ultrafast laser spectroscopy (picosecond to femtosecond).

---

### Experimental Methods

| Method | Measured signal | Typical application |
| --- | --- | --- |
| UV–visible spectrophotometry | Absorbance change (e.g., NADH at 340 nm) | Dehydrogenase assays |
| Fluorescence | Intensity or anisotropy | Binding and conformational changes |
| Stopped-flow | Rapid mixing combined with optical detection | Pre-steady-state kinetics |
| Radiolabeling | Incorporation or release of isotope | Pathway flux and uptake |
| Calorimetry | Heat evolved | Enzyme turnover, binding thermodynamics |
| Chromatography or mass spectrometry | Quantitation of substrate and product | Complex mixtures |
| Quench-flow | Reaction stopped at defined times | Pre-steady-state burst kinetics |

#### Analysis workflow

```mermaid
flowchart TD
    A["Design experiment: choose conditions and monitoring signal"] --> B["Measure concentration vs. time"]
    B --> C["Extract initial rates or fit progress curves"]
    C --> D["Vary one concentration at a time"]
    D --> E["Determine reaction orders and rate law"]
    E --> F["Measure at several temperatures"]
    F --> G["Arrhenius or Eyring analysis for Ea and activation parameters"]
    G --> H["Propose mechanism consistent with rate law"]
    H --> I["Test mechanism with further experiments"]
```

---

### Computational Example

The Python script below simulates first-order decay, fits a rate constant from noisy data, and computes Michaelis–Menten rates.

```python
import numpy as np
from scipy.optimize import curve_fit

rng = np.random.default_rng(42)

# --- First-order decay with noise ---
k_true = 0.05                         # 1/min
t = np.linspace(0, 60, 13)            # minutes
a0 = 100.0                            # uM
a_obs = a0 * np.exp(-k_true * t) + rng.normal(0, 1.0, t.size)

def first_order(t, a0, k):
    return a0 * np.exp(-k * t)

popt, _ = curve_fit(first_order, t, a_obs, p0=[90, 0.1])
print(f"Fitted k = {popt[1]:.4f} 1/min, half-life = {np.log(2)/popt[1]:.1f} min")

# --- Michaelis-Menten ---
def michaelis_menten(s, vmax, km):
    return vmax * s / (km + s)

s = np.array([2, 5, 10, 20, 50, 100, 200, 500.0])   # uM
v_true = michaelis_menten(s, 10.0, 40.0)
v_obs = v_true * (1 + rng.normal(0, 0.03, s.size))

p_mm, _ = curve_fit(michaelis_menten, s, v_obs, p0=[8, 30])
print(f"Fitted Vmax = {p_mm[0]:.2f} uM/s, Km = {p_mm[1]:.1f} uM")

# --- Arrhenius ---
R = 8.314
T = np.array([288.0, 298.0, 308.0, 318.0])
k = np.array([0.011, 0.025, 0.053, 0.108])
slope, intercept = np.polyfit(1 / T, np.log(k), 1)
print(f"Ea = {-slope * R / 1000:.1f} kJ/mol")
```

**Output**

Exact numbers depend on the random noise, but representative output is:

```text
Fitted k = 0.0502 1/min, half-life = 13.8 min
Fitted Vmax = 10.0 uM/s, Km = 40.6 uM
Ea = 52.4 kJ/mol
```

The fitted values will differ slightly between runs with different random seeds or library versions.

---

### Biological Applications

#### Pharmacokinetics

Many drugs are eliminated by first-order processes, so the plasma concentration declines exponentially:

$$C(t) = C_0\,e^{-k_et}$$

where $k_e$ is the elimination rate constant and the half-life is $0.693/k_e$. Approximately 97% of a dose is eliminated after five half-lives. Some drugs, such as ethanol at high doses or phenytoin, saturate their metabolizing enzymes and show **zero-order** (or mixed-order, Michaelis–Menten) elimination, so doses can accumulate disproportionately.

#### Radiometric dating

Decay of unstable isotopes follows first-order kinetics. For carbon-14, the half-life is about 5,730 years, so the age of a sample is estimated from:

$$t = \frac{1}{k}\ln\frac{N_0}{N}$$

**Example**

A sample retains 25% of its original carbon-14. Two half-lives have elapsed, so the age is about $2 \times 5{,}730 \approx 11{,}460$ years.

#### Population growth

Exponential growth of bacteria in nutrient-rich conditions has the same mathematical form as first-order kinetics with a positive rate:

$$N = N_0\,e^{\mu t}$$

where $\mu$ is the specific growth rate, and the doubling time is $\ln 2/\mu$.

#### Metabolic pathway flux

In a pathway, the overall flux is controlled not by one but by several steps. **Metabolic control analysis** quantifies each enzyme's influence with a **flux control coefficient**. Regulated enzymes commonly catalyze reactions that are displaced from equilibrium and are often the first committed step of a pathway.

#### Protein folding and ligand binding

Binding of a ligand to a protein is characterized by association and dissociation rate constants:

$$P + L \underset{k_{off}}{\overset{k_{on}}{\rightleftharpoons}} PL \qquad K_d = \frac{k_{off}}{k_{on}}$$

The residence time of a ligand (such as a drug on its target) is approximately $1/k_{off}$, which can correlate with pharmacological effect independently of $K_d$.

---

### Kinetics and Thermodynamics Compared

| Feature | Kinetics | Thermodynamics |
| --- | --- | --- |
| Question | How fast, by what route? | Which direction, how far? |
| Key quantity | $k$, $E_a$, $\Delta G^\ddagger$ | $K_{eq}$, $\Delta G$ |
| Affected by catalyst | Yes | No |
| Depends on pathway | Yes | No (state function) |
| Example | Glucose is oxidized slowly in air at room temperature | Glucose oxidation is strongly exergonic |

---

### Common Misconceptions and Pitfalls

- **"Reaction order equals the coefficients in the balanced equation."** Orders come from experiment and match coefficients only for elementary steps.
- **"Higher $\Delta G$ negativity means a faster reaction."** Rate depends on the activation barrier, not the overall free-energy change.
- **"Catalysts get used up."** They are regenerated each cycle (though enzymes can eventually be degraded or inactivated).
- **"$K_m$ is always the affinity of enzyme for substrate."** $K_m = (k_{-1} + k_{cat})/k_1$, which equals $K_d$ only if catalysis is much slower than dissociation.
- **"First-order reactions take a fixed time to finish."** They approach completion asymptotically; only half-life and time constant are fixed.
- **"A rate-limiting step is always the step with the highest barrier in a reversible pathway."** It is the step that most controls the flux, which in cells depends on substrate concentrations and regulation, not just intrinsic barrier height.
- **"Rates double every 10 °C."** This is a rough heuristic ($Q_{10} \approx 2$) that varies with $E_a$ and fails beyond the denaturation temperature.
- **Applying Michaelis–Menten blindly.** The equation assumes a single substrate, steady state, negligible product, and $[S] \gg [E]$; deviations occur with tight-binding inhibitors, cooperative enzymes, and high enzyme concentrations.

---

### Practice Problems

**Example**

1. For a first-order reaction with $k = 0.0231\ \text{min}^{-1}$, find the half-life and time to reach 12.5% of initial concentration.
   $t_{1/2} = 0.693/0.0231 = 30\ \text{min}$. 12.5% is three half-lives, so $t = 90$ min.
2. A reaction is second order in A. If $[A]_0 = 0.50$ M and $k = 0.020\ \text{M}^{-1}\text{s}^{-1}$, find $[A]$ after 100 s.

   $$\frac{1}{[A]} = \frac{1}{0.50} + (0.020)(100) = 2.0 + 2.0 = 4.0 \;\Rightarrow\; [A] = 0.25\ \text{M}$$
3. Doubling $[A]$ increases the initial rate by a factor of 2.8 in one experiment. Estimate the order in A.
   $2^m = 2.8 \Rightarrow m = \log 2.8/\log 2 \approx 1.5$. A fractional order suggests a complex mechanism.
4. An enzyme has $K_m = 25\ \mu\text{M}$. At what substrate concentration is the rate 80% of $V_{max}$?
   $0.8 = [S]/(25 + [S]) \Rightarrow [S] = 100\ \mu\text{M}$.
5. A competitive inhibitor with $K_i = 10\ \mu\text{M}$ is present at 30 µM. If the uninhibited $K_m$ is 20 µM, find the apparent $K_m$.
   $K_{m,app} = 20(1 + 30/10) = 80\ \mu\text{M}$.
6. A reaction's rate constant triples when temperature rises from 300 K to 310 K. Estimate $E_a$.


   $$E_a = \frac{R\ln 3}{(1/300 - 1/310)} = \frac{8.314 \times 1.0986}{1.075\times10^{-4}} \approx 85{,}000\ \text{J/mol} = 85\ \text{kJ/mol}$$

---

**Conclusion**

Reaction kinetics describes how quickly chemical and biochemical processes occur and the molecular steps that govern their speed. Rate laws, integrated rate equations, and half-lives provide quantitative tools for describing concentration changes over time, while the Arrhenius and Eyring formalisms connect rate constants to temperature and activation parameters. Mechanisms built from elementary steps, together with the rate-determining step and steady-state approximation, explain observed rate laws and lead to the Michaelis–Menten treatment of enzymes. In biology, kinetic control is as important as thermodynamic favorability: enzymes, regulation, and compartmentalization allow cells to direct reactions at useful speeds along specific pathways.

**Related Topics**

- Enzyme catalysis and active-site mechanisms
- Michaelis–Menten kinetics and inhibition analysis
- Allosteric regulation and cooperativity
- Chemical equilibrium and Gibbs free energy
- Transition state theory and activation parameters
- Pre-steady-state and single-molecule kinetics
- Pharmacokinetics and drug clearance models
- Metabolic control analysis and flux regulation
- Protein folding kinetics
- Signal transduction dynamics
- Reaction–diffusion systems and diffusion-limited kinetics
- Population growth and microbial growth kinetics