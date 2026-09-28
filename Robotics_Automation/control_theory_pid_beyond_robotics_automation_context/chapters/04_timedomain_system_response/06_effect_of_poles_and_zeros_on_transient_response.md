## Effect of Poles and Zeros on Transient Response

### Purpose and Context

This topic addresses two refinements to the pure second-order model relied upon throughout previous topics: how **additional poles** (beyond the two dominant ones) and **zeros** in a transfer function modify the idealized $\zeta$/$\omega_n$-based step response predictions. Real systems — especially the third-order DC motor model (with armature inductance retained) and any compensated closed-loop system with a PID controller's inherent zero — routinely have more than two poles or possess zeros, making this topic essential for connecting the idealized second-order theory to realistic multi-pole, pole-zero systems.

### Effect of Additional Poles: The Dominant Pole Approximation

Consider a third-order system formed by adding a real pole at $s=-p_3$ to a standard underdamped second-order pair:

$$G(s) = \frac{K\omega_n^2 p_3}{(s^2+2\zeta\omega_n s+\omega_n^2)(s+p_3)}$$

**Case 1 — Additional pole far to the left** ($p_3 \gg \zeta\omega_n$): the associated time-domain mode $e^{-p_3t}$ decays much faster than the dominant complex-pole modes, contributing negligibly to the response after a very brief initial interval. The two-pole (second-order) approximation remains accurate — this is the formal justification for the **dominant pole approximation** used throughout classical design.

**Case 2 — Additional pole comparable to or slower than the dominant poles** ($p_3 \lesssim \zeta\omega_n$): the third pole's mode decays at a comparable or slower rate, meaningfully altering the response — increasing rise time and settling time, and generally **reducing** peak overshoot relative to the pure second-order prediction, since the extra pole adds phase lag that smooths the response.

**Standard rule of thumb** (a widely used, though approximate, design guideline): the dominant pole approximation is considered acceptable when the additional real pole is at least **5 to 10 times farther** from the imaginary axis than the real part of the dominant poles:

$$p_3 \geq (5\text{ to }10)\times\zeta\omega_n$$

**[Inference]** This 5–10x threshold is a commonly cited engineering guideline rather than a rigorously derived universal bound; the acceptable margin in any specific case depends on the required accuracy of the approximation and the relative residue magnitudes contributed by each pole, which is why more conservative designs sometimes use a 10x (or higher) margin while others accept 5x.

### Diagram: Dominant Pole Validity

```mermaid
flowchart TD
    A[System has 3+ poles] --> B{Extra pole distance from origin vs dominant pole real part}
    B -- Extra pole 5-10x farther left --> C[Dominant pole approximation valid]
    C --> D[Use standard 2nd-order zeta/omega_n formulas directly]
    B -- Extra pole comparable or closer --> E[Dominant pole approximation invalid]
    E --> F[Full higher-order response required: numerical simulation or full partial fraction expansion]
```

### Worked Example: Residue-Based Justification

Consider $G(s) = \dfrac{50}{(s^2+2s+5)(s+10)}$ (dominant poles at $s=-1\pm j2$, extra pole at $s=-10$).

Ratio of extra pole to dominant pole real part: $10/1 = 10\times$ — satisfies the conservative end of the rule-of-thumb threshold.

Partial fraction expansion (following the standard complex-conjugate-plus-real-pole methodology established previously) would show the residue associated with the $s=-10$ pole is small relative to the dominant-pole residues, and its contribution $\propto e^{-10t}$ decays to negligible levels within approximately $0.4$–$0.5\ \text{s}$ (roughly $4$–$5$ time constants of $1/10=0.1\ \text{s}$), well before the dominant response (with time constant $1/1=1\ \text{s}$) has significantly progressed — quantitatively confirming the dominant pole approximation's validity in this case.

### Effect of Zeros: Overview

A zero at $s=-z$ modifies the transfer function's numerator without changing pole locations, and therefore does **not** change the natural frequencies of the response modes (which are determined by poles) — but it **does** change the relative weighting (residues) of each mode in the partial fraction expansion, which can significantly alter the shape of the response, particularly its **initial** behavior and overshoot.

$$G(s) = \frac{K\omega_n^2(s+z)}{z(s^2+2\zeta\omega_n s+\omega_n^2)}$$

(normalized so DC gain remains $K$ regardless of $z$)

### Case: Zero Far from the Dominant Poles

If $|z| \gg \zeta\omega_n$ (zero far to the left, relative to the poles), its effect on the transient response is minimal — analogous to the far-left extra-pole case, a zero far from the dominant poles contributes negligibly to the overall response shape.

### Case: Zero Near the Dominant Poles — Increased Overshoot

If the zero is **comparable in magnitude to or smaller than** $\zeta\omega_n$ (i.e., relatively close to the imaginary axis, near the dominant poles), it **increases percent overshoot** relative to the pure two-pole prediction, and can also **decrease rise time** (faster initial response) — the opposite qualitative effect of an additional pole.

**[Inference]** A commonly cited approximate design rule states that overshoot increases meaningfully when the zero is within roughly a factor of 4 of the dominant pole's real part magnitude ($|z| < 4\zeta\omega_n$), though this threshold, like the pole dominance rule, is an engineering approximation rather than an exact universal boundary, and the actual degree of overshoot increase should be verified via direct computation or simulation for any specific design.

### Case: Right-Half-Plane (Non-Minimum-Phase) Zero

A zero in the right half-plane ($z<0$ in the $s+z$ convention, i.e., $s=+|z|$) produces **non-minimum-phase** behavior: the step response initially moves in the **opposite direction** from its eventual steady-state direction before recovering and settling correctly (an "undershoot" at the very start of the response).

$$G(s) = \frac{K(s-a)}{(s^2+2\zeta\omega_ns+\omega_n^2)}, \quad a>0 \ (\text{RHP zero at } s=+a)$$

**[Inference]** Non-minimum-phase behavior has significant practical implications for control design beyond just transient-response shape — it fundamentally limits achievable closed-loop bandwidth and is a well-known challenge in feedback control of systems exhibiting this characteristic (e.g., certain flexible-link robotic manipulators or aircraft pitch dynamics), though the full stability/bandwidth-limitation treatment is typically addressed as a distinct, more advanced topic from basic transient-response shape analysis.

### Diagram: Zero Location Effects Summary

```mermaid
flowchart TD
    A[Zero location relative to dominant poles] --> B{Zero far to the left, LHP}
    B -- Yes --> C[Negligible effect on response shape]
    A --> D{Zero near dominant poles, LHP}
    D -- Yes --> E[Increased overshoot, faster rise time]
    A --> F{Zero in right-half-plane}
    F -- Yes --> G[Non-minimum-phase: initial undershoot before correct-direction response]
```

### Connection to PID Control: The Inherent Zero of PI/PD Control

This topic directly explains an important practical phenomenon in PID tuning: a **PD controller** ($G_c(s) = K_p+K_ds = K_d(s+K_p/K_d)$) introduces a zero at $s=-K_p/K_d$ into the open-loop transfer function. Similarly, a **PI controller** ($G_c(s)=K_p+K_i/s$) introduces a zero at $s=-K_i/K_p$.

When this controller-introduced zero lands near the plant's dominant closed-loop poles (a common occurrence depending on gain selection), the closed-loop step response can exhibit **more overshoot than the "pure" second-order $\zeta,\omega_n$ prediction from root-locus pole placement alone would suggest** — a frequently observed discrepancy between idealized root-locus design (which considers only pole locations) and actual simulated/measured step response (which is also shaped by the controller's zero). This is a standard, well-documented reason why PID-compensated closed-loop step responses are typically verified via direct simulation rather than relying solely on the dominant-pole $\zeta,\omega_n$ prediction from root locus design alone.

### Worked Example: Quantifying Overshoot Change from a Nearby Zero

Base system (no zero): $\zeta=0.5$, $\omega_n=4\ \text{rad/s}$ → pure second-order prediction: $\%OS \approx 16.3\%$

Adding a zero at $s=-1$ (compare to $\zeta\omega_n = 0.5\times4=2$; the zero at $-1$ is closer to the origin than the dominant pole's real part, i.e., $|z|<\zeta\omega_n$, placing it well within the "significant effect" region):

**[Inference]** In this configuration, actual overshoot is expected to increase measurably above the pure-pole prediction of 16.3%, potentially into the 25–35% range depending on exact residue weighting — the precise value requires either full partial fraction expansion with the zero included or direct numerical/simulated step response, since no simple closed-form correction formula analogous to the pure-pole %OS formula exists for the general zero-modified case.

### Common Pitfalls

- **Applying pure second-order $\zeta,\omega_n$ formulas to systems with a nearby zero or additional pole without verification**: these formulas assume exactly two dominant poles and no significant zero effects; their accuracy should always be checked against simulation when a design has known additional poles/zeros close to the dominant pair.
- **Confusing the qualitative direction of pole vs. zero effects**: additional poles tend to slow the response and reduce overshoot; nearby zeros tend to speed the initial response and increase overshoot — these are opposite-direction effects and are a common source of confusion.
- **Overlooking RHP zeros entirely**: unlike LHP zero effects (overshoot increase), RHP zeros produce a qualitatively different phenomenon (initial wrong-direction motion) that a standard overshoot-only mental model will miss.
- **Assuming controller-introduced zeros (from PD/PI action) have no effect on transient shape**: this is a common oversight when relying solely on root-locus pole placement without accounting for the compensator's own zero.

**Related Topics**

- Second-order system response (baseline pure two-pole prediction)
- Damping ratio, natural frequency, and pole location (dominant pole geometric framework)
- PID controller structure and the zeros introduced by PD/PI action
- Root locus design (typically considers pole movement; zero effects require separate verification)
- Non-minimum-phase systems and bandwidth limitations
- Partial fraction expansion for system response (full-order response computation when dominant approximation fails)