## Compensator Design Using Root Locus


### Definition and Core Concept

Compensator design using root locus is a classical, s-plane-based design methodology in which a compensator's structure (gain, additional poles, additional zeros) is chosen specifically to reshape the closed-loop root locus so that it passes through a set of desired dominant closed-loop pole locations, thereby achieving specified transient response characteristics directly in the time domain. This is the general design discipline that encompasses the specific angle-condition/magnitude-condition technique introduced under pole placement via classical methods, extended here into a complete, repeatable procedure covering gain-only compensation, lead compensation, lag compensation, and lag-lead compensation, all performed graphically or numerically in the s-plane rather than via the Bode (frequency-domain) approach.

The technique rests on the same two governing conditions as basic root locus analysis: the **angle condition** ($\angle L(s_0) = 180°+k\cdot360°$, which determines whether a point can lie on the locus) and the **magnitude condition** ($K = 1/|G(s_0)H(s_0)|$, which determines the gain required once a point is confirmed to lie on the locus). Compensator design using root locus is the systematic application of these two conditions to *force* the locus through an otherwise unreachable desired point by introducing new open-loop poles and/or zeros.

### Key Points

- **Gain-only compensation** is attempted first: if the desired closed-loop pole location already satisfies the angle condition for the uncompensated (or gain-adjusted) plant, no dynamic compensator is required — a simple gain $K$, computed from the magnitude condition, suffices.
- When gain alone cannot reach the desired location (the angle condition fails for the bare plant at every gain), a **dynamic compensator** — a lead network, lag network, or lag-lead network — must be introduced. The compensator's own zero(s) and pole(s) contribute additional angle at $s_0$, and are chosen specifically to make up the angular deficiency:

$$\phi_{c} = 180° - \angle G(s_0)H(s_0)$$

where $\phi_c$ is the net angle the compensator's dynamics must supply at the desired point $s_0$.

- A **lead compensator** (zero closer to the origin than the pole) contributes a net **positive** angle at points in the upper-left s-plane region typical of underdamped desired poles, and is used when the deficiency $\phi_c$ is positive — i.e., when the desired point lies to the left of where the uncompensated locus currently passes, requiring the locus to be pulled further into the left-half-plane (faster response, more damping) than the bare plant allows.
- A **lag compensator** (pole closer to the origin than the zero) contributes a small **negative** angle when its pole-zero pair is placed close together and near the origin, far from $s_0$ — by design, a lag compensator's pole-zero pair for root-locus design is placed so close together, and so far from the dominant desired poles, that it contributes only a small angle deficit at $s_0$ while still supplying a substantial gain increase (thus improving steady-state error) without significantly disturbing the transient-response pole locations already achieved.

### Step-by-Step Procedure

**Step 1 — Translate time-domain specifications into a desired dominant pole location** $s_0 = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$, using the standard damping-ratio/overshoot and settling-time/natural-frequency relationships.

**Step 2 — Check the angle condition** for the uncompensated (or gain-only) open-loop transfer function at $s_0$. If satisfied (within a small numerical tolerance), proceed to gain-only design via the magnitude condition and stop.

**Step 3 — If the angle condition fails, compute the angular deficiency** $\phi_c$ that a compensator must supply.

**Step 4 — Select compensator type and geometry.**

- If $\phi_c$ is a substantial positive angle (locus needs to be "pulled left" to reach a faster/more-damped $s_0$): design a **lead compensator**. A common technique is the **zero-cancellation method**: place the compensator zero directly beneath $s_0$ (i.e., at $-\text{Re}(s_0)$) or at a pole of the plant to cancel undesirable open-loop dynamics, then geometrically solve for the compensator pole location using the remaining required angle.
- If the primary goal is improved steady-state error with only a small allowable disturbance to the already-acceptable transient pole locations: design a **lag compensator**, placing its pole-zero pair very close together (compared to their distance from $s_0$) and close to the origin, choosing the pole-to-zero ratio to supply the needed steady-state error-constant improvement, exactly as in standalone lag compensator design but validated here by confirming $s_0$ still lies (to acceptable tolerance) on the new, compensated locus.
- If both objectives are needed simultaneously: design a **lag-lead compensator**, applying the lead design first (to establish the desired transient pole location) and the lag design second (to improve steady-state accuracy without materially shifting that pole location).

**Step 5 — Verify via magnitude condition and full locus reconstruction.** Compute $K$ at $s_0$ using the now-compensated $G_c(s)G(s)H(s)$, then reconstruct the full compensated root locus to confirm: (a) the dominant poles do land at or very near $s_0$, (b) no other closed-loop pole or the interaction of additional compensator poles introduces an unacceptable non-dominant response, and (c) the resulting design is stable for the computed $K$.

### Root Locus Reshaping via Lead Compensation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Root Locus Reshaping: Lead Compensator Zero/Pole Addition (svg_diagram)</text>
<line x1="450" y1="60" x2="450" y2="420" stroke="black" stroke-width="1" />
<line x1="80" y1="240" x2="820" y2="240" stroke="black" stroke-width="1" />
<text x="800" y="260" font-size="12">Re</text>
<text x="460" y="75" font-size="12">Im</text>

<path d="M 380 240 C 350 180, 370 140, 420 110" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="6,4" />
<text x="330" y="130" font-size="11" fill="#999">uncompensated locus</text>

<path d="M 380 240 C 330 170, 340 110, 390 90" fill="none" stroke="#1a53ff" stroke-width="2.5" />
<text x="250" y="95" font-size="11" fill="#1a53ff">compensated locus</text>

<circle cx="380" cy="240" r="5" fill="black" />
<text x="365" y="260" font-size="11">plant pole</text>

<circle cx="330" cy="240" r="5" fill="#009933" />
<text x="290" y="260" font-size="11" fill="#009933">comp. zero</text>
<circle cx="220" cy="240" r="5" fill="#cc3300" />
<text x="180" y="260" font-size="11" fill="#cc3300">comp. pole</text>

<circle cx="395" cy="95" r="7" fill="#cc0066" />
<text x="405" y="90" font-size="12" fill="#cc0066">desired s0</text>
</svg>

### Worked Example: Lead Compensator via Root Locus (Zero-Cancellation Method)

Plant: $G(s) = \dfrac{K}{s(s+1)(s+5)}$, unity feedback.

**Specification**: dominant closed-loop poles at $s_0 = -2 + j2\sqrt{3}$ (corresponding to $\zeta = 0.5$, $\omega_n = 4$).

**Step 1–2 — Angle check on uncompensated plant.**

$$\angle(s_0) = \angle(-2+j3.46) = 180°-60° = 120°$$



$$\angle(s_0+1) = \angle(-1+j3.46) = 180°-73.9° = 106.1°$$



$$\angle(s_0+5) = \angle(3+j3.46) = 49.1°$$

Sum of pole angles (each subtracted, since poles are in the denominator): $-(120°+106.1°+49.1°) = -275.2°$, equivalent to $-275.2°+360°=84.8°$, which is far from $180°$ — the angle condition fails substantially; a compensator is required.

**Step 3 — Compute deficiency.** $\phi_c = 180° - 84.8° = 95.2°$ of additional positive angle needed — a strong lead requirement.

**Step 4 — Zero-cancellation lead design.** Place the compensator zero at $s=-1$ to cancel the plant pole at $-1$ (removing its problematic angle contribution entirely). The compensator pole location $-p_c$ must now be found such that its angle contribution alone supplies the remaining deficiency relative to the two *remaining* plant poles ($s=0$ and $s=-5$):

Remaining plant angle sum: $-(120°+49.1°) = -169.1°$. Required total: $-180°$ (mod 360°, taking the principal case). Compensator pole must contribute: $-180° - (-169.1°) = -10.9°$, i.e., the compensator pole's angle $\angle(s_0+p_c)$ must equal $10.9°$ (since a pole subtracts its angle, we need $-\angle(s_0+p_c) = -10.9° \Rightarrow \angle(s_0+p_c)=10.9°$).

Using $\tan(10.9°) = \dfrac{3.46}{p_c - 2}$:

$$p_c - 2 = \dfrac{3.46}{\tan(10.9°)} = \dfrac{3.46}{0.1926} \approx 17.97 \implies p_c \approx 19.97$$

Compensator: $C(s) = K_c\dfrac{s+1}{s+19.97}$ — a lead network with a large pole-zero separation, consistent with the large angle deficiency ($95.2°$) that needed to be supplied. [Inference: this specific zero-cancellation choice (canceling the plant pole at $-1$) is one of several valid design choices; canceling a different pole, or not canceling any pole and instead solving a two-unknown geometric system for both compensator pole and zero, would yield a different but potentially equally valid compensator — the zero-cancellation method is a common simplification, not the only approach.]

**Step 5 — Magnitude condition.** With $G_c(s)G(s) = \dfrac{K_c K (s+1)}{s(s+1)(s+5)(s+19.97)} = \dfrac{K_cK}{s(s+5)(s+19.97)}$ (after cancellation), evaluate at $s_0$:

$$|s_0(s_0+5)(s_0+19.97)| = |{-2+j3.46}|\cdot|3+j3.46|\cdot|17.97+j3.46|$$



$$= 4.0 \times 4.58 \times 18.30 \approx 335.1$$



$$K_cK = 335.1$$

The combined gain $K_cK$ is set to this value; if $K$ (plant gain) is fixed by the physical system, $K_c$ is solved accordingly. Full locus reconstruction (Step 5's verification) would then confirm no other branch of the now-fourth-order (three-pole, one-zero after cancellation reduces to effectively third-order) system introduces an unacceptable non-dominant pole near the dominant pair. [Inference: confirming dominance of $s_0$ relative to the remaining pole at $s=-19.97$ requires checking that this non-dominant pole is sufficiently far into the left-half-plane — a standard rule of thumb requires it to be at least 5-10x further from the imaginary axis than the dominant poles' real part, which $19.97$ vs. $2$ comfortably satisfies, though this is a heuristic rather than a strict guarantee of negligible non-dominant contribution.]

### Common Design Variants

| Compensator Type | Pole/Zero Arrangement (root-locus context) | Primary Root-Locus Effect |
| --- | --- | --- |
| Gain only | No added dynamics | Selects a point already on the existing locus |
| Lead | Added zero closer to origin than added pole | Pulls the locus to the left (faster response, more damping achievable) |
| Lag | Added pole closer to origin than added zero, both near origin, close together | Increases gain at a given dominant-pole location (improves steady-state error) with minimal locus reshaping near $s_0$ |
| Lag-lead | Both an added lead pair (near $s_0$) and an added lag pair (near origin) | Achieves both transient reshaping and steady-state improvement |

### Related Topics

- Pole placement via classical methods (angle/magnitude condition fundamentals)
- Root locus construction rules and Routh-Hurwitz stability criterion
- Lead compensator design and lag compensator design (Bode-based counterpart procedures)
- Dominant pole approximation and non-dominant pole placement guidelines
- Second-order system performance specifications (damping ratio, natural frequency, overshoot)
- Loop shaping in frequency domain (the frequency-domain classical design counterpart)