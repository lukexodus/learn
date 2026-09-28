## Stability Analysis


### Definition and Scope

Stability analysis determines whether a dynamic system's response to bounded inputs or initial conditions remains bounded (and, for asymptotic stability, converges toward an equilibrium) rather than growing without bound. It is the single most fundamental requirement a control system must satisfy — a controller that achieves excellent tracking or disturbance rejection is worthless if the closed-loop system is unstable. Stability analysis spans linear methods (rooted in classical and state-space control) and nonlinear methods (rooted in Lyapunov theory), each suited to different system classes and providing different strengths of guarantee.

**Key Points**

- Stability is a prerequisite property, not a performance optimization target — a control design process must first establish stability before performance criteria (settling time, overshoot, disturbance rejection) are meaningful
- Linear system stability can be determined exactly and algebraically (pole locations, Routh-Hurwitz); nonlinear system stability generally requires constructive proof techniques (Lyapunov functions) rather than closed-form tests
- Different stability definitions (BIBO, Lyapunov, asymptotic, exponential) capture meaningfully different guarantees and are not interchangeable

---

### 1. Stability Definitions

#### 1.1 Bounded-Input Bounded-Output (BIBO) Stability

A system is BIBO stable if every bounded input produces a bounded output. For LTI systems described by a transfer function, BIBO stability is equivalent to all poles of the transfer function lying strictly in the open left-half of the complex plane (continuous-time) or strictly inside the unit circle (discrete-time). This is an input-output (external) stability notion, defined without reference to internal system states.

#### 1.2 Lyapunov Stability (Internal/State Stability)

A more general notion applicable to both linear and nonlinear systems, defined in terms of the system's state trajectory response to initial conditions (with zero input) near an equilibrium point $x_e$:

- **Stable (in the sense of Lyapunov):** For every neighborhood of $x_e$, there exists a smaller neighborhood such that trajectories starting within it remain within the larger neighborhood for all future time — the state does not diverge, but need not converge to $x_e$ either.
- **Asymptotically Stable:** Lyapunov stable, and additionally trajectories starting sufficiently close to $x_e$ converge to $x_e$ as $t \to \infty$.
- **Exponentially Stable:** Asymptotically stable with a guaranteed exponential convergence rate — $\|x(t) - x_e\| \leq \alpha \|x(0) - x_e\|e^{-\beta t}$ for constants $\alpha, \beta > 0$ — a stronger, quantitative guarantee than asymptotic stability alone, which permits arbitrarily slow (non-exponential) convergence.
- **Globally Asymptotically Stable (GAS):** Asymptotic stability holding for *any* initial condition, not just those sufficiently close to $x_e$ — a substantially stronger property that most local linearization-based analyses cannot establish, since they are valid only in a neighborhood of the linearization point.

**Key Points**

- For LTI systems, BIBO stability and asymptotic (Lyapunov) stability of the state coincide under standard controllability/observability assumptions, but the two notions are conceptually distinct and can diverge for systems with unobservable or uncontrollable unstable modes (BIBO stability can hold via pole-zero cancellation while the true internal state is actually unstable)
- Exponential stability is generally the practically relevant guarantee for robotic control, since it provides a concrete convergence rate rather than merely eventual convergence
- Global stability is a substantially stronger and harder-to-establish property than local stability, and is generally only tractable for the full nonlinear system via Lyapunov methods rather than any linearization-based technique

---

### 2. Linear System Stability Analysis

#### 2.1 Pole Location Criterion

For a linear system, stability is fully determined by the location of the system's poles (eigenvalues of $A$ in state-space form, or roots of the characteristic polynomial in transfer-function form):

- **Continuous-time:** Stable if and only if all poles have strictly negative real part (lie in the open left-half complex plane).
- **Discrete-time:** Stable if and only if all poles lie strictly inside the unit circle ($|z| < 1$) — a direct consequence of the mapping $z = e^{sT_s}$ between continuous and discrete pole locations under sampling.

Poles exactly on the stability boundary (imaginary axis for continuous-time, unit circle for discrete-time) correspond to marginal (Lyapunov, but not asymptotic) stability — sustained, non-decaying oscillation or a persistent constant offset, depending on the specific pole.

#### 2.2 Routh-Hurwitz Criterion

An algebraic test determining the number of right-half-plane (unstable) roots of a polynomial directly from its coefficients, without explicitly computing the roots — constructing the Routh array from the characteristic polynomial's coefficients and counting sign changes in the array's first column (each sign change corresponds to one right-half-plane root). Historically significant as a pre-computational-era stability test, and still useful for symbolic stability analysis (e.g., determining the range of a gain parameter for which a system remains stable) where computing roots as a function of a free parameter is otherwise cumbersome.

#### 2.3 Root Locus

Traces how a system's closed-loop pole locations move in the complex plane as a single parameter (typically a feedback gain $K$) varies continuously from zero to infinity, providing a graphical tool for both stability analysis (identifying the range of $K$ for which all poles remain in the stable region) and control design (selecting $K$ to place poles at a desired location along the traced locus).

#### 2.4 Frequency-Domain Stability (Bode/Nyquist)

As covered under classical control, gain margin and phase margin (read from a Bode plot) and the Nyquist stability criterion (based on encirclements of the critical point $-1$) provide frequency-domain-native stability assessment — particularly valuable because they directly quantify not just whether the nominal system is stable, but how much gain or phase perturbation the system can tolerate before losing stability, a robustness margin that pole-location tests alone do not directly convey.

**Example**

A closed-loop characteristic polynomial $s^3 + 3s^2 + 3s + K$ (parameterized by feedback gain $K$) is analyzed via the Routh-Hurwitz criterion without needing to solve the cubic for its roots as a function of $K$: the Routh array construction yields the condition $0 < K < 9$ for closed-loop stability, directly identifying the stable gain range from the polynomial coefficients alone — a result that would require solving a parameterized cubic to obtain via direct root computation.

---

### 3. Nonlinear System Stability Analysis

#### 3.1 Lyapunov's Direct (Second) Method

As introduced under nonlinear control methods, Lyapunov's direct method establishes stability by constructing a positive-definite scalar function $V(x)$ and showing its derivative along system trajectories is negative (semi-)definite, without requiring explicit solution of the nonlinear differential equations — this is the primary general-purpose tool for nonlinear stability analysis, in contrast to linear systems' algebraic pole-location tests.

$$V(x) > 0 \;\forall x \neq x_e, \quad V(x_e) = 0, \quad \dot{V}(x) = \nabla V \cdot f(x) \leq 0$$

#### 3.2 Lyapunov's Indirect (First) Method

States that if the Jacobian linearization of a nonlinear system at an equilibrium point has all eigenvalues with strictly negative real part, the equilibrium is locally asymptotically stable for the true nonlinear system as well (and conversely, any eigenvalue with strictly positive real part implies local instability of the nonlinear system). This connects linear pole-location analysis to local nonlinear stability, but provides *no information* when the linearization has eigenvalues exactly on the imaginary axis (the "critical case"), where the nonlinear terms determine stability and a direct Lyapunov approach (or higher-order analysis) is required.

#### 3.3 LaSalle's Invariance Principle

Extends Lyapunov's direct method to establish asymptotic stability even when only $\dot{V}(x) \leq 0$ (negative semi-definite, not strict) can be shown — a common situation where a natural candidate $V(x)$ (e.g., total system energy) has a derivative that vanishes on some non-trivial set, not just at the equilibrium itself. LaSalle's principle shows that trajectories converge to the largest invariant set contained within $\{x : \dot{V}(x) = 0\}$, which, if that set contains only the equilibrium itself, establishes asymptotic stability despite the non-strict Lyapunov derivative.

#### 3.4 Input-to-State Stability (ISS)

Extends Lyapunov-style analysis to systems with external inputs/disturbances, characterizing stability in terms of a bound relating the state's magnitude to both the initial condition and the magnitude of the input/disturbance over time — a framework particularly relevant to robotic systems subject to persistent external disturbances (contact forces, wind), where the relevant question is not whether the state converges to exactly zero, but whether it remains appropriately bounded in proportion to the disturbance magnitude.

**Key Points**

- Lyapunov's indirect method connects the algebraic simplicity of linear pole-location analysis to local nonlinear stability, but only away from the critical (imaginary-axis-eigenvalue) case
- LaSalle's invariance principle is frequently necessary in practice because natural, physically-motivated Lyapunov function candidates (e.g., total mechanical energy) often yield only negative semi-definite, not strictly negative definite, derivatives
- ISS provides the standard modern framework for reasoning about nonlinear stability under persistent bounded disturbances, generalizing beyond the disturbance-free equilibrium-convergence setting of classical Lyapunov theory

---

### 4. Stability Margins and Robustness

Beyond binary stable/unstable determination, practical control design requires quantifying *how close* a system is to instability, since real systems always contain some model uncertainty:

- **Gain and Phase Margin (Linear/Frequency-Domain):** As covered under classical control — the factor by which loop gain, or the additional phase lag, can increase before instability, read from Bode analysis.
- **Disk Margin:** A more modern, unified robustness metric capturing simultaneous (combined) gain and phase variation tolerance as a single disk-shaped region in the complex plane, addressing a known limitation of classical gain/phase margins considered separately — a system can have seemingly adequate gain and phase margins individually while still being fragile to simultaneous, correlated gain-and-phase perturbation, which disk margin analysis is specifically designed to capture. [Unverified: adoption of disk margin as a standard design metric varies by industry and application domain]
- **Structured Singular Value ($\mu$) (Robust/MIMO):** As covered under robust control, provides margin quantification for structured, multi-parameter uncertainty in MIMO systems, generalizing single-loop gain/phase margin concepts to the multivariable case.

---

### 5. Stability Analysis Method Selection Diagram

```mermaid
flowchart TD
    A[System Under Analysis] --> B{Linear or Nonlinear?}
    B -->|Linear| C{Analysis Goal}
    C -->|Exact Stable/Unstable| D[Pole Location / Routh-Hurwitz]
    C -->|Parameterized Gain Range| E[Root Locus]
    C -->|Robustness Margin| F[Bode Gain/Phase Margin, Nyquist, Disk Margin]
    B -->|Nonlinear| G{Local or Global?}
    G -->|Local, Near Equilibrium| H[Lyapunov Indirect Method: Linearize + Check Eigenvalues]
    G -->|Global or Critical Case| I[Lyapunov Direct Method: Construct V(x)]
    I --> J{Strict Negative Definite?}
    J -->|Yes| K[Asymptotic Stability Established]
    J -->|No, only Semi-Definite| L[Apply LaSalle's Invariance Principle]
    B -->|With Persistent Disturbance| M[Input-to-State Stability Analysis]
```

---

### 6. Stability Regions in the Complex Plane (SVG)

<svg viewBox="0 0 700 320" xmlns="http://www.w3.org/2000/svg">
<title>Continuous vs Discrete Stability Regions in the Complex Plane (svg_diagram)</title>
<rect x="10" y="10" width="680" height="300" fill="#ffffff" stroke="#333333" stroke-width="1"/>
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Stability Regions: Continuous vs Discrete (svg_diagram)</text>

<text x="170" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Continuous-Time (s-plane)</text>

<line x1="60" y1="180" x2="280" y2="180" stroke="`#333333`" stroke-width="1"/>

<line x1="170" y1="90" x2="170" y2="270" stroke="`#333333`" stroke-width="1"/>

<rect x="60" y="90" width="110" height="180" fill="`#dceefb`" opacity="0.6"/>

<text x="105" y="200" font-size="11" text-anchor="middle" font-family="sans-serif">stable region</text>

<text x="105" y="215" font-size="10" text-anchor="middle" font-family="sans-serif">Re(s) < 0</text>

<circle cx="120" cy="150" r="4" fill="`#1f6f9f`"/>

<circle cx="140" cy="200" r="4" fill="`#1f6f9f`"/>

<circle cx="220" cy="170" r="4" fill="`#d9534f`"/>

<text x="220" y="155" font-size="9" text-anchor="middle" font-family="sans-serif" fill="`#d9534f`">unstable</text>

<text x="530" y="60" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Discrete-Time (z-plane)</text>

<circle cx="530" cy="180" r="80" fill="`#dceefb`" opacity="0.6" stroke="`#1f6f9f`" stroke-width="1.5"/>

<line x1="420" y1="180" x2="640" y2="180" stroke="`#333333`" stroke-width="1"/>

<line x1="530" y1="90" x2="530" y2="270" stroke="`#333333`" stroke-width="1"/>

<text x="530" y="220" font-size="11" text-anchor="middle" font-family="sans-serif">stable region</text>

<text x="530" y="235" font-size="10" text-anchor="middle" font-family="sans-serif">|z| < 1</text>

<circle cx="510" cy="160" r="4" fill="`#1f6f9f`"/>

<circle cx="560" cy="200" r="4" fill="`#1f6f9f`"/>

<circle cx="630" cy="150" r="4" fill="`#d9534f`"/>

<text x="630" y="135" font-size="9" text-anchor="middle" font-family="sans-serif" fill="`#d9534f`">unstable</text>

</svg>

---

### 7. Comparative Summary

| Method | Applies To | Type of Guarantee | Key Limitation |
| --- | --- | --- | --- |
| Pole location / Routh-Hurwitz | Linear systems | Exact, algebraic | Not applicable to genuinely nonlinear systems |
| Root locus | Linear, single parameter | Exact, graphical | Limited to one varying parameter at a time |
| Bode/Nyquist margins | Linear, SISO (primarily) | Robustness margin, not just binary stability | Classical margins can understate risk under simultaneous gain+phase variation |
| Lyapunov direct method | Nonlinear (general) | Can be global; no linearization needed | Finding a valid $V(x)$ is not systematic/guaranteed |
| Lyapunov indirect method | Nonlinear, local | Local only; fails at critical eigenvalues | Provides no result when linearized eigenvalues are on imaginary axis |
| Input-to-State Stability | Nonlinear, with disturbance | Bounded-state-under-bounded-disturbance | Requires establishing an appropriate ISS-Lyapunov function |

**Conclusion**

Stability analysis spans a spectrum from the exact, algebraic pole-location and Routh-Hurwitz tests available for linear systems, through frequency-domain margin analysis that quantifies robustness rather than merely binary stability, to the constructive Lyapunov-based techniques (direct method, indirect method, LaSalle's invariance principle, Input-to-State Stability) required for genuinely nonlinear systems and for global or disturbance-robust guarantees that linearization-based analysis cannot provide. Because stability is a prerequisite for any other control performance objective, selecting the analysis method appropriate to a system's linearity, the required scope of the guarantee (local vs. global), and whether persistent disturbances must be explicitly accounted for is a foundational step in any control system design process.

**Related Topics**

- Routh-Hurwitz array construction and parameterized stability range determination
- Lyapunov function construction techniques for mechanical/robotic systems (energy-based candidates)
- LaSalle's invariance principle applications to systems with non-strict Lyapunov derivatives
- Input-to-State Stability (ISS) and its use in cascaded nonlinear system analysis
- Disk margin and simultaneous gain-phase robustness metrics
- Structured singular value ($\mu$) analysis for MIMO robustness margins
- Small-gain theorem for interconnected system stability analysis
- Region of attraction estimation for locally (but not globally) stable nonlinear equilibria