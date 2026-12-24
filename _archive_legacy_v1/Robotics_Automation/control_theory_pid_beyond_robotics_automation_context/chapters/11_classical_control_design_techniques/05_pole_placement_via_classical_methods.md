## Pole Placement via Classical Methods


### Definition and Core Concept

Pole placement via classical methods refers to the design of a compensator such that the closed-loop transfer function's poles are located at specific, pre-selected locations in the s-plane, chosen to achieve a desired transient response (rise time, overshoot, settling time) and stability. In the classical (as opposed to state-space) context, this is accomplished primarily through **root locus techniques**, where the compensator's gain and/or pole-zero locations are chosen so that the closed-loop root locus passes through the desired pole locations, rather than through the state-feedback gain matrix computation used in modern state-space pole placement (Ackermann's formula, etc.), which is a separate topic.

The foundation of the technique is the root locus: for an open-loop transfer function $L(s) = KG(s)H(s)$, the closed-loop poles are the roots of $1 + KG(s)H(s) = 0$, and as the scalar gain $K$ varies from $0$ to $\infty$, these roots trace continuous paths in the s-plane. Classical pole placement exploits this by either (a) selecting $K$ directly if the locus happens to pass through the desired location, or (b) adding compensator dynamics (a lead or lag network, or a specific pole-zero pair) specifically to reshape the locus so that it passes through the desired location for some achievable gain.

### Key Points

- A point $s_0$ lies on the root locus of $L(s)$ if and only if it satisfies the **angle condition**:

$$\angle L(s_0) = \angle KG(s_0)H(s_0) = 180° + k \cdot 360°, \quad k \in \mathbb{Z}$$

This condition is independent of $K$ and is used purely to determine *whether a given point can be reached* by the locus at all (with appropriate compensator dynamics) — checking it is the first step before attempting to force the locus through a desired pole location.

- Once a point satisfies the angle condition (lies on the locus), the required gain $K$ to place the closed-loop pole exactly there is found from the **magnitude condition**:

$$K = \dfrac{1}{|G(s_0)H(s_0)|}$$

- If the desired closed-loop pole location does **not** satisfy the angle condition for the uncompensated plant, a compensator (typically a lead or lag network, per the lead/lag compensator design procedures) must be introduced specifically to add or remove enough angle at $s_0$ so that the *compensated* open-loop transfer function's angle at $s_0$ totals $180° + k\cdot360°$ — this is the core technique of **root-locus-based compensator design**, distinct from the frequency-domain (Bode-based) lead/lag design procedures covered elsewhere in this chapter, though both can produce a lead or lag compensator as the end result.
- Desired pole locations are typically derived from standard second-order system performance specifications (damping ratio $\zeta$ for a target percent overshoot, natural frequency $\omega_n$ for a target settling time or rise time), translated into a specific complex-plane location via:

$$s_0 = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$$

with $\zeta$ related to percent overshoot $PO$ by $\zeta = \dfrac{-\ln(PO/100)}{\sqrt{\pi^2+\ln^2(PO/100)}}$, and settling time (2% criterion) approximated by $T_s \approx \dfrac{4}{\zeta\omega_n}$.

### Root Locus Construction Rules (Summary)

Standard classical rules used to sketch the root locus of $L(s) = KG(s)H(s)$ with $n$ poles and $m$ zeros ($n \ge m$):

1. **Real-axis segments**: a point on the real axis is part of the locus if the number of real poles and zeros to its right is odd.
2. **Number of branches**: equal to $n$ (the number of open-loop poles); each branch starts at an open-loop pole ($K=0$) and terminates at an open-loop zero or at infinity ($K\to\infty$).
3. **Asymptotes**: $n-m$ branches go to infinity along asymptotes centered at $\sigma_a = \dfrac{\sum p_i - \sum z_i}{n-m}$, at angles $\theta_a = \dfrac{(2k+1)180°}{n-m}$.
4. **Breakaway/break-in points**: found by solving $\dfrac{dK}{ds}=0$ where $K$ is expressed as a function of $s$ from the characteristic equation.
5. **Imaginary-axis crossings**: found via the Routh-Hurwitz criterion applied to the closed-loop characteristic polynomial, identifying the gain $K$ at which a pole pair crosses into the right-half plane (marginal stability boundary).

### Root Locus with Desired Pole Location (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Root Locus Pole Placement (svg_diagram)</text>

<line x1="450" y1="60" x2="450" y2="420" stroke="black" stroke-width="1" />
<line x1="80" y1="240" x2="820" y2="240" stroke="black" stroke-width="1" />
<text x="800" y="260" font-size="12">Re</text>
<text x="460" y="75" font-size="12">Im</text>

<circle cx="450" cy="240" r="5" fill="black" />
<text x="440" y="260" font-size="12">0</text>
<circle cx="330" cy="240" r="5" fill="black" />
<text x="310" y="260" font-size="12">-p1</text>
<circle cx="230" cy="240" r="5" fill="black" />
<text x="205" y="260" font-size="12">-p2</text>

<path d="M 330 240 C 300 180, 320 130, 400 100" fill="none" stroke="#1a53ff" stroke-width="2" />
<path d="M 330 240 C 300 300, 320 350, 400 380" fill="none" stroke="#1a53ff" stroke-width="2" />
<path d="M 230 240 L 100 240" fill="none" stroke="#1a53ff" stroke-width="2" stroke-dasharray="5,3" />

<circle cx="380" cy="140" r="7" fill="#cc3300" />
<text x="390" y="135" font-size="12" fill="#cc3300">Desired s0 (zeta, wn spec)</text>
<line x1="450" y1="240" x2="380" y2="140" stroke="#999" stroke-dasharray="3,3" />
<text x="405" y="200" font-size="11">theta (angle condition check)</text>

<line x1="330" y1="240" x2="380" y2="140" stroke="#009933" stroke-dasharray="2,2" />
<line x1="230" y1="240" x2="380" y2="140" stroke="#009933" stroke-dasharray="2,2" />
</svg>

### Worked Example: Root-Locus Gain Selection for Target Overshoot

Consider the plant $G(s) = \dfrac{1}{s(s+4)}$ under unity feedback, with $L(s) = \dfrac{K}{s(s+4)}$.

**Specification**: percent overshoot $\le 16\%$, settling time $\le 2\ \text{s}$ (2% criterion).

**Step 1 — Translate specs to $\zeta$ and $\omega_n$.**

$$\zeta = \dfrac{-\ln(0.16)}{\sqrt{\pi^2+\ln^2(0.16)}} = \dfrac{1.833}{\sqrt{9.87+3.36}} = \dfrac{1.833}{3.63} \approx 0.504$$



$$T_s = \dfrac{4}{\zeta\omega_n} \le 2 \implies \omega_n \ge \dfrac{4}{0.504 \times 2} \approx 3.97\ \text{rad/s}$$

Take $\omega_n = 4\ \text{rad/s}$ as the design target.

**Step 2 — Compute desired pole location.**

$$s_0 = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2} = -(0.504)(4) \pm j(4)\sqrt{1-0.254} = -2.02 \pm j3.46$$

**Step 3 — Check the angle condition.** With open-loop poles at $s=0$ and $s=-4$:

$$\angle(s_0 - 0) = \angle(-2.02+j3.46) = 180° - \tan^{-1}(3.46/2.02) = 180° - 59.7° = 120.3°$$



$$\angle(s_0-(-4)) = \angle(1.98+j3.46) = \tan^{-1}(3.46/1.98) = 60.3°$$

Total angle contribution from the two open-loop poles (each contributes $-\angle$ since they are poles in the denominator): $-(120.3°) - (60.3°) = -180.6°$, which is within numerical rounding of $-180°$ — the angle condition is satisfied, confirming $s_0$ lies (essentially) on the uncompensated root locus, so no additional lead/lag compensator dynamics are needed; a simple gain $K$ suffices.

**Step 4 — Compute required gain via the magnitude condition.**

$$|G(s_0)| = \dfrac{1}{|s_0|\,|s_0+4|} = \dfrac{1}{\sqrt{2.02^2+3.46^2}\,\sqrt{1.98^2+3.46^2}} = \dfrac{1}{4.00 \times 3.99} \approx 0.0627$$



$$K = \dfrac{1}{0.0627} \approx 15.95$$

Setting $K \approx 15.95$ places the dominant closed-loop poles at (approximately) the desired location, meeting both the overshoot and settling-time specifications. [Inference: because this example places $s_0$ almost exactly on the existing locus by construction, no compensator was required; in the general case, if the angle condition check in Step 3 fails to sum to $180°+k\cdot360°$, a lead or lag network's pole-zero pair must be introduced specifically to supply the angular deficiency, following the same lead/lag design logic described elsewhere in this chapter but solved for angle contribution at $s_0$ rather than at a Bode-plot frequency.]

### When the Angle Condition Fails: Compensator Angle Contribution

If the desired $s_0$ does not satisfy the angle condition for the bare plant, a compensator zero and/or pole are added specifically to contribute the missing angle $\phi_{deficiency}$:

$$\phi_{deficiency} = 180° - \angle G(s_0)H(s_0)$$

A single real compensator zero at $-z_c$ contributes angle $\angle(s_0+z_c)$ (positive, i.e., lead-like), while a single real compensator pole at $-p_c$ contributes $-\angle(s_0+p_c)$ (negative, i.e., lag-like) to the total. The classical **angle-contribution method** for lead compensator placement via root locus fixes one of the two (commonly the zero, placed near the desired pole's real part or beneath the desired pole to cancel an undesirable open-loop pole) and geometrically solves for the other's location such that the total angle contribution exactly equals $\phi_{deficiency}$. This root-locus-based lead/lag design is functionally equivalent in purpose to the Bode-based procedures described elsewhere in this chapter, but the design freedom is exercised in the s-plane (geometric angle/distance) rather than in the frequency-response (Bode magnitude/phase) domain — both are classical (non-state-space) techniques and generally converge to comparable compensators for the same specification, though the exact numerical pole-zero locations obtained from the two methods are not guaranteed to be identical. [Inference: the degree of numerical agreement between root-locus and Bode-based designs for the same nominal specification depends on how closely each method's approximations and safety margins are applied.]

### Classical Pole Placement vs. State-Space Pole Placement

| Aspect | Classical (Root Locus) Pole Placement | State-Space Pole Placement |
| --- | --- | --- |
| Design variable | Compensator gain and/or pole-zero location in a single-input/single-output loop | Full state-feedback gain vector $K$ (requires full state measurement or an observer) |
| Applicable systems | Primarily SISO systems | Naturally extends to MIMO systems |
| Typical tool | Angle/magnitude conditions, graphical or software-assisted root locus | Ackermann's formula, matrix pole-placement algorithms |
| Achievable pole locations | Limited to locations reachable given the fixed compensator structure (e.g., single lead/lag stage) unless compensator order is increased | Arbitrary pole placement for any controllable system, given full state feedback |

### Related Topics

- Lead compensator design and lag compensator design (root-locus-based angle-contribution variants)
- Root locus construction rules and Routh-Hurwitz stability criterion
- Second-order system performance specifications (damping ratio, natural frequency, overshoot, settling time)
- State-space pole placement (Ackermann's formula) as the modern/MIMO extension
- Dominant pole approximation and its validity conditions
- Loop shaping in frequency domain (the Bode-based classical design counterpart)