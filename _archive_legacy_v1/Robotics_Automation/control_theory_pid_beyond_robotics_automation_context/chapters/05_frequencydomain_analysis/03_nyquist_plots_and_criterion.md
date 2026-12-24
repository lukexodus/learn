## Nyquist Plots and Criterion

### Purpose and Context

The Nyquist stability criterion is a frequency-domain method for determining **closed-loop** stability directly from the **open-loop** frequency response, without needing to compute closed-loop pole locations explicitly. It is the frequency-domain counterpart to the Routh-Hurwitz criterion, and complements Bode plots by providing a complete, rigorous stability determination (including exact counting of unstable closed-loop poles) rather than the more limited margin-based stability robustness picture that Bode plots directly offer.

### The Nyquist Plot: A Different Frequency-Domain Representation

Where a Bode plot presents magnitude and phase as **two separate plots** against frequency, a **Nyquist plot** presents the same frequency response information as a **single curve in the complex plane**: plotting $\text{Im}(G(j\omega))$ against $\text{Re}(G(j\omega))$ as $\omega$ sweeps from $-\infty$ to $+\infty$ (or, by symmetry since real systems have complex-conjugate response at negative frequencies, often shown for $0$ to $+\infty$ with the mirror image implied).

$$G(j\omega) = \text{Re}(G(j\omega)) + j\,\text{Im}(G(j\omega))$$

Each point on the Nyquist plot corresponds to one frequency $\omega$, encoding **both** magnitude ($=$ distance from origin) and phase ($=$ angle from positive real axis) simultaneously in a single polar-style curve — the same information as a Bode plot, but geometrically combined into one diagram.

### The Mathematical Foundation: The Argument Principle

The Nyquist criterion rests on a result from complex analysis called the **argument principle**: for a function $F(s)$ analytic except at a finite number of poles, as $s$ traverses a closed contour in the s-plane, the number of times $F(s)$ encircles the origin equals (zeros enclosed) minus (poles enclosed) by that contour.

Applied to the closed-loop characteristic equation $1+G(s)H(s)=0$, using a specific contour (the **Nyquist contour**) that encloses the entire right half of the s-plane:

$$N = Z - P$$

| Symbol | Meaning |
| --- | --- |
| $N$ | Number of clockwise encirclements of the point $-1+j0$ by the $G(j\omega)H(j\omega)$ plot |
| $Z$ | Number of closed-loop poles (zeros of $1+GH$) in the right half-plane (unstable) |
| $P$ | Number of open-loop poles (poles of $GH$) in the right half-plane |

**The Nyquist criterion**: solving for $Z$ (what is actually needed — the number of unstable closed-loop poles):

$$Z = N + P$$

**The system is closed-loop stable if and only if $Z=0$.**

### The Nyquist Contour

The Nyquist contour is a specific closed path in the s-plane, traversed clockwise, consisting of:

1. The entire imaginary axis, from $s=-j\infty$ to $s=+j\infty$
2. A semicircular arc of infinite radius enclosing the entire right half-plane, connecting back from $+j\infty$ to $-j\infty$

This contour is specifically constructed to enclose the entire right half of the s-plane — the region where poles indicate instability — which is why the encirclement count $N$ directly relates to right-half-plane pole/zero counts via the argument principle.

### Diagram: Nyquist Contour and Mapping

```mermaid
flowchart TD
    A[Define Nyquist contour: imaginary axis plus infinite right-half-plane arc] --> B[Map contour through open-loop G of s H of s]
    B --> C[Resulting Nyquist plot: closed curve in complex plane]
    C --> D[Count clockwise encirclements N of the point -1 + j0]
    E[Count open-loop unstable poles P from known G,H] --> F[Apply Z = N + P]
    D --> F
    F --> G{Z = 0?}
    G -- Yes --> H[Closed-loop system is stable]
    G -- No --> I[Closed-loop system has Z unstable poles]
```

### Why the Point $-1+j0$ Is Critical

The closed-loop characteristic equation is $1+G(s)H(s)=0$, i.e., $G(s)H(s)=-1$. The point $-1+j0$ in the complex plane represents exactly the condition where open-loop gain equals $-1$ (magnitude 1, phase $180°$) — the classical condition for **sustained oscillation** at the boundary of instability. This is why encirclements of specifically this point (rather than the origin, which is used in the raw argument-principle statement on $1+GH$, shifted by one unit to apply directly to the more directly measurable $GH$ plot instead) determine closed-loop stability.

### Worked Example: Stable Open-Loop System, No Encirclement

Consider $G(s)H(s) = \dfrac{K}{(s+1)(s+2)(s+3)}$ with $K$ small and positive.

This open-loop transfer function has all poles in the left half-plane ($P=0$, since $-1,-2,-3$ are all stable). For small $K$, the Nyquist plot is a small curve that does not encircle $-1+j0$ at all, so $N=0$.

$$Z = N+P = 0+0 = 0 \implies \text{closed-loop stable}$$

This matches intuition: a stable open-loop system with modest gain typically remains closed-loop stable, and the Nyquist criterion confirms this rigorously.

### Worked Example: Increasing Gain Until Instability

Using the same $G(s)H(s)$ with increasing $K$: as $K$ increases, the Nyquist plot scales outward (since $|G(j\omega)H(j\omega)|$ scales linearly with $K$ at every frequency). At a sufficiently large critical gain $K_{crit}$, the plot's curve passes exactly through $-1+j0$ — this is precisely the **marginal stability** condition, corresponding to a pair of closed-loop poles sitting exactly on the imaginary axis (sustained oscillation, $\zeta=0$).

For $K>K_{crit}$, the expanded plot now **encircles** $-1+j0$ (typically once, clockwise, for this type of third-order system), giving $N=1$:

$$Z = N+P = 1+0 = 1 \implies \text{one unstable closed-loop pole; system is unstable}$$

**[Inference]** This gain-sweep example is the standard illustrative case connecting Nyquist analysis directly to the more commonly taught root-locus perspective on the same physical phenomenon (a system going unstable as loop gain increases past a critical threshold) — both methods predict the identical critical gain value, since they describe the same underlying physical/mathematical stability transition from two different analytical viewpoints.

### Relationship to Gain and Phase Margins

The Nyquist plot's proximity to the critical point $-1+j0$ directly visualizes stability robustness — the standard frequency-domain margins (introduced and used in Bode-plot-based analysis) have direct Nyquist-plot geometric interpretations:

- **Gain margin**: how much the plot could be scaled outward (increased gain) before it would pass through $-1+j0$ — measured along the negative real axis where the plot crosses it.
- **Phase margin**: the angular distance between the plot's crossing of the unit circle (magnitude $=1$) and the negative real axis — measured as an angle at the origin.

**[Inference]** This geometric correspondence is why Nyquist and Bode-based margin analysis produce identical margin values for the same system — they are two different graphical representations of the exact same underlying frequency response data, and margin quantities computed from either are mathematically equivalent, differing only in how directly they are read off the respective plot type.

### Special Case: Systems with Open-Loop Poles on the Imaginary Axis

When $G(s)H(s)$ has poles exactly on the imaginary axis (e.g., a pole at the origin from an integrator, a very common case for Type 1+ systems, previously established in the steady-state error topic), the standard Nyquist contour must be modified with a small indentation (an infinitesimal semicircular detour) around each such pole, since the contour cannot pass directly through a pole. **[Unverified]** The specific direction of this indentation (typically into the right half-plane, to keep the pole formally excluded from the enclosed region, consistent with the standard convention of counting only strictly right-half-plane poles as unstable) is a standard convention whose precise handling can vary slightly between textbook presentations, and is worth confirming against the specific reference being used when working through a Type 1+ system's Nyquist analysis.

### Advantages of Nyquist Analysis Relative to Root Locus and Routh-Hurwitz

| Method | Provides | Limitation |
| --- | --- | --- |
| Routh-Hurwitz | Yes/no stability, count of RHP poles | No direct stability *margin* (robustness) information |
| Root locus | Exact closed-loop pole trajectory vs. gain | Requires symbolic/graphical pole-tracking; less direct for systems with time delay |
| Bode plot | Gain/phase margins directly, intuitive graphical construction | Margin interpretation can be ambiguous or ill-defined for some non-standard-shaped frequency responses |
| Nyquist | Rigorous encirclement-based stability count; handles time delays and non-minimum-phase systems robustly | More abstract encirclement-counting requires care, especially with RHP open-loop poles or imaginary-axis poles |

**[Inference]** A particular strength of Nyquist analysis, not shared by simple gain/phase margin readings from Bode plots alone, is its ability to rigorously handle systems with pure time delay ($e^{-sTd}$ terms) and certain non-minimum-phase or unstable open-loop configurations, where naive Bode-margin interpretation can become ambiguous or misleading — though the specific complications and required care for these edge cases are typically treated as a more advanced extension beyond the basic criterion presented here.

### Common Pitfalls

- **Confusing encirclements of the origin with encirclements of $-1+j0$**: the raw argument principle is stated in terms of the origin for $1+G(s)H(s)$, but Nyquist plots conventionally plot $G(s)H(s)$ directly, shifting the critical point of interest to $-1+j0$ — mixing up these two equivalent formulations is a common source of error.
- **Miscounting encirclement direction**: clockwise encirclements are conventionally counted as positive $N$ in the standard $Z=N+P$ formulation; counterclockwise encirclements contribute negatively — sign errors here directly invalidate the stability conclusion.
- **Forgetting to account for open-loop unstable poles ($P\neq0$)**: for systems with unstable open-loop poles, $N=0$ (no encirclements) does **not** imply closed-loop stability — the full $Z=N+P$ calculation must be performed, since a nonzero $P$ requires a specific negative $N$ to achieve $Z=0$.
- **Neglecting to indent the contour around imaginary-axis open-loop poles**: omitting this modification for systems with poles at the origin (or elsewhere on the imaginary axis) produces an invalid or undefined Nyquist plot.

**Related Topics**

- Frequency response fundamentals (source of the $G(j\omega)$ data plotted here)
- Bode plots: magnitude and phase (alternative representation of the same frequency response)
- Gain margin and phase margin (geometric interpretation on the Nyquist plot)
- Routh-Hurwitz stability criterion (complementary algebraic stability method)
- Root locus design (alternative graphical stability/design method)
- Systems with time delay (a case where Nyquist analysis offers particular advantages)