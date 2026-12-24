## Rise Time, Settling Time, Overshoot, Peak Time

### Purpose and Context

This topic consolidates the four standard transient-response performance metrics that have been derived individually and used piecemeal throughout previous topics (second-order response, pole-location geometry, system identification) into a single unified reference. These four metrics are the standard vocabulary used to specify control system performance requirements in essentially every practical design context — a controller design task is very often stated directly as "achieve %OS ≤ X, $t_s$ ≤ Y" rather than in terms of raw pole locations or transfer function coefficients.

### The Four Metrics: Definitions

| Metric | Symbol | Definition |
| --- | --- | --- |
| Rise time | $t_r$ | Time for response to rise from a low threshold to a high threshold of final value |
| Peak time | $t_p$ | Time to reach the first (maximum) overshoot peak |
| Percent overshoot | $\%OS$ | Amount by which peak value exceeds final value, as a percentage |
| Settling time | $t_s$ | Time for response to remain within a specified tolerance band of final value |

### Rise Time — Convention Differences

Rise time has **two different standard conventions** depending on system type, a frequent source of confusion when comparing metrics across system classes:

**For underdamped second-order systems** (standard convention): 0% to 100% of final value.

$$t_r \approx \frac{1.8}{\omega_n} \quad \text{(empirical approximation, valid roughly for } 0.3\lesssim\zeta\lesssim0.8\text{)}$$

**For overdamped or first-order systems** (standard convention, since these responses approach final value asymptotically and never exactly reach 100% in finite time): 10% to 90% of final value.

$$t_r = \tau\ln(9) \approx 2.2\tau \quad \text{(first-order, exact closed form)}$$

**[Inference]** The differing conventions exist for a practical reason: an underdamped response actually crosses 100% (during overshoot), making the 0–100% definition well-defined and meaningful, whereas a monotonic first-order/overdamped response approaches but never reaches 100% in finite time, making the 0–100% definition ill-suited and the 10–90% convention the practical necessity.

### Peak Time

Defined only for underdamped ($0<\zeta<1$) systems — overdamped and critically damped responses have no peak (they rise monotonically to the final value without exceeding it):

$$t_p = \frac{\pi}{\omega_d} = \frac{\pi}{\omega_n\sqrt{1-\zeta^2}}$$

Derived by differentiating the full step response $c(t)$ and finding the first time $\dot c(t)=0$ — this occurs precisely at $\omega_dt=\pi$, the first half-cycle of the damped oscillation.

### Percent Overshoot

Also defined only for underdamped systems:

$$\%OS = e^{-\zeta\pi/\sqrt{1-\zeta^2}}\times100\%$$



$$\zeta = \frac{-\ln(\%OS/100)}{\sqrt{\pi^2+\ln^2(\%OS/100)}} \quad \text{(inverse form, for design specification)}$$

**Key property**: $\%OS$ depends **only** on $\zeta$, not on $\omega_n$ — a frequently tested conceptual point, since it means overshoot can be adjusted independently of response speed by holding $\zeta$ fixed while varying $\omega_n$ (e.g., via proportional gain adjustments that scale $\omega_n$ without changing $\zeta$, or vice versa depending on the specific compensator structure).

### Settling Time

Defined for all damping regimes, based on when the response envelope enters and stays within a tolerance band around the final value:

$$t_s \approx \frac{4}{\zeta\omega_n} \quad \text{(2\% criterion, most common convention)}$$



$$t_s \approx \frac{3}{\zeta\omega_n} \quad \text{(5\% criterion, less commonly used)}$$

**[Inference]** The 2% criterion is by far the most widely adopted default in control textbooks and design practice, though the 5% (and occasionally other percentage) criteria appear in specific application contexts or older references — the specific tolerance band should always be stated explicitly when reporting $t_s$, since a "settling time" value is meaningless without its associated tolerance percentage.

For first-order systems, the identical structural relationship holds with $\sigma=\zeta\omega_n$ replaced by $1/\tau$:

$$t_s \approx 4\tau \quad \text{(first-order, 2\% criterion)}$$

### Summary Table: Formulas by System Type

| Metric | First-order | Underdamped 2nd-order | Overdamped 2nd-order |
| --- | --- | --- | --- |
| Rise time | $\tau\ln9\approx2.2\tau$ (10–90%) | $\approx1.8/\omega_n$ (0–100%) | No simple closed form; use two dominant time constants |
| Peak time | N/A (no overshoot) | $\pi/\omega_d$ | N/A (no overshoot) |
| %Overshoot | 0% (never overshoots) | $e^{-\zeta\pi/\sqrt{1-\zeta^2}}\times100\%$ | 0% (never overshoots) |
| Settling time | $\approx4\tau$ | $\approx4/(\zeta\omega_n)$ | Governed by slower (dominant) real pole |

### Diagram: Annotated Step Response (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300">
<text x="80" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Underdamped Step Response Metrics (svg_diagram)</text>
<line x1="50" y1="250" x2="490" y2="250" stroke="black" stroke-width="2" />
<line x1="50" y1="250" x2="50" y2="40" stroke="black" stroke-width="2" />
<text x="495" y="265" font-size="12">t</text>
<text x="25" y="45" font-size="12">c(t)</text>
<line x1="50" y1="150" x2="490" y2="150" stroke="gray" stroke-width="1" stroke-dasharray="4" />
<text x="495" y="153" font-size="11">final value</text>
<line x1="50" y1="140" x2="490" y2="140" stroke="orange" stroke-width="1" stroke-dasharray="2" />
<line x1="50" y1="160" x2="490" y2="160" stroke="orange" stroke-width="1" stroke-dasharray="2" />
<text x="495" y="143" font-size="10" fill="orange">+2%</text>
<path d="M50,250 Q90,90 150,80 Q190,73 210,90 Q240,110 260,150 Q275,175 290,150 Q300,138 310,150 L490,150" stroke="blue" stroke-width="2" fill="none" />
<circle cx="150" cy="80" r="3" fill="red" />
<line x1="150" y1="80" x2="150" y2="250" stroke="red" stroke-width="1" stroke-dasharray="3" />
<text x="130" y="265" font-size="11" fill="red">t_p</text>
<line x1="310" y1="160" x2="310" y2="250" stroke="green" stroke-width="1" stroke-dasharray="3" />
<text x="290" y="265" font-size="11" fill="green">t_s</text>
<line x1="150" y1="80" x2="200" y2="80" stroke="purple" stroke-width="1" />
<text x="205" y="75" font-size="10" fill="purple">peak = final*(1+%OS/100)</text>
</svg>

### Worked Example: Full Metric Suite from a Single Specification

Design requirement: closed-loop system with $\%OS = 10\%$ and $t_p = 0.4\ \text{s}$.

**Step 1 — Solve for $\zeta$:**

$$\zeta = \frac{-\ln(0.10)}{\sqrt{\pi^2+\ln^2(0.10)}} = \frac{2.303}{\sqrt{9.87+5.30}} = \frac{2.303}{3.90} \approx 0.591$$

**Step 2 — Solve for $\omega_n$ from $t_p$:**

$$\omega_d = \frac{\pi}{t_p} = \frac{\pi}{0.4} = 7.85\ \text{rad/s}$$



$$\omega_n = \frac{\omega_d}{\sqrt{1-\zeta^2}} = \frac{7.85}{\sqrt{1-0.349}} = \frac{7.85}{0.807} \approx 9.73\ \text{rad/s}$$

**Step 3 — Derive remaining metrics:**

$$t_s \approx \frac{4}{\zeta\omega_n} = \frac{4}{(0.591)(9.73)} \approx 0.696\ \text{s}$$



$$t_r \approx \frac{1.8}{\omega_n} = \frac{1.8}{9.73} \approx 0.185\ \text{s}$$

**Step 4 — Resulting pole locations** (using the geometric relationship $\sigma=\zeta\omega_n$, previously established):

$$\sigma = 0.591\times9.73 \approx 5.75, \qquad s_{1,2} = -5.75 \pm j7.85$$

This complete worked flow — from two design specifications to a fully specified target pole location — is the standard procedure underlying pole-placement and root locus controller design.

### Diagram: Specification-to-Pole Workflow

```mermaid
flowchart TD
    A[Percent overshoot spec] --> B[Solve for zeta]
    C[Peak time OR settling time OR rise time spec] --> D[Solve for omega_n or sigma]
    B --> E[Combine: full pole location s = -sigma plusminus j*omega_d]
    D --> E
    E --> F[Target closed-loop pole for controller design]
    F --> G[Root locus gain selection or direct pole placement]
```

### Interdependence and Trade-offs

These four metrics are not independent design knobs — they are all functions of just two underlying parameters ($\zeta$, $\omega_n$), which creates inherent trade-offs:

- **Reducing settling time** (increasing $\zeta\omega_n$) while **holding $\zeta$ fixed** requires increasing $\omega_n$, which simultaneously **reduces both peak time and rise time** — faster response, same overshoot percentage.
- **Reducing overshoot** (increasing $\zeta$) while **holding $\omega_n$ fixed** simultaneously **increases** both peak time (via $\omega_d$ decreasing) and rise time — less overshoot generally costs response speed, the classic overshoot-versus-speed trade-off central to PID gain tuning intuition.

### Common Pitfalls

- **Applying peak time or overshoot formulas to overdamped systems**: these are strictly underdamped-only metrics; for overdamped systems, "peak time" and "overshoot" are not meaningful concepts (the response never exceeds the final value).
- **Mixing rise-time conventions when comparing systems**: reporting a 10–90% rise time for one system against a 0–100% rise time for another produces a misleading comparison.
- **Omitting the tolerance percentage when stating settling time**: "$t_s = 2$ seconds" is ambiguous without specifying 2% vs. 5% (or another) criterion.
- **Treating the four metrics as fully independent tunable parameters**: since all four derive from just $\zeta$ and $\omega_n$, at most two independent specifications can typically be satisfied simultaneously via direct pole placement in a simple second-order approximation — a third or fourth specification may require higher-order compensator design (e.g., adding a zero or additional pole) to satisfy.

**Related Topics**

- Second-order system response (source derivation of all four metrics)
- Damping ratio, natural frequency, and pole location (geometric interpretation)
- First-order system response and time constants (first-order-specific formulas)
- Root locus design and pole-placement techniques
- PID controller tuning and the overshoot-speed trade-off
- Dominant pole approximation for higher-order systems