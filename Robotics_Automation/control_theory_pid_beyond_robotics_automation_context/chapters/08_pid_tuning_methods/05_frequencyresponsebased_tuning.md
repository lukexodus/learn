## Frequency-Response-Based Tuning

### Overview

Frequency-response-based tuning designs PID gains directly from the plant's frequency response — typically obtained via a Bode plot, either from an analytical model or from empirical frequency sweep measurements — by explicitly targeting specified gain and phase margins (see Stability Margins from Frequency Response). Unlike Ziegler-Nichols or Cohen-Coon, which characterize the plant with a small number of scalar parameters ($K_u$/$P_u$ or $L$/$\tau$/$K$) and apply fixed formulas, frequency-response tuning works directly with the full frequency-domain picture, allowing more precise and flexible control over the resulting stability margins and closed-loop bandwidth.

### Core Design Objective

Given a plant frequency response $G(j\omega)$, the goal is to select PID gains such that the open-loop transfer function $L(j\omega)=C(j\omega)G(j\omega)$ achieves:

- A desired **gain crossover frequency** $\omega_{gc}$ (where $|L(j\omega_{gc})|=1$), which directly sets the closed-loop bandwidth and hence response speed.
- A desired **phase margin** $PM$ at that crossover frequency, which governs damping/overshoot and robustness to model uncertainty.
- Adequate **gain margin**, providing robustness against loop gain increases.

**Key Points**

- This is fundamentally an inverse design problem: rather than measuring $K_u$/$P_u$ and plugging into a fixed formula, the practitioner directly reasons about where the crossover should sit and how much phase margin is needed, then solves for the gains that achieve it.
- This approach generalizes naturally to compensators beyond PID (lead-lag networks, notch filters) and is the standard paradigm in classical frequency-domain control design taught alongside Bode/Nyquist methods.

### PID as a Lag-Lead Compensator (Frequency-Domain View)

Recall the PID frequency response (see The Complete PID Control Law):

$$C(j\omega)=K_p+\frac{K_i}{j\omega}+K_dj\omega$$

**Key Points**

- At low frequency, the integral term dominates, contributing $-90°$ phase (a **lag** effect) that boosts low-frequency gain for steady-state accuracy.
- At high frequency, the derivative term dominates, contributing $+90°$ phase (a **lead** effect) that can be used to shape phase margin at the desired crossover.
- The **PI zero** (at $\omega=K_i/K_p$) and the **PD zero** (effectively contributing lead starting well below the derivative filter cutoff) can be placed relative to the plant's own pole/zero locations to shape the composite open-loop response as needed.

### Design Procedure: Direct Bode Shaping

**Procedure**

1. Obtain the plant's Bode plot (magnitude and phase vs. frequency), either analytically from a known transfer function or empirically via a frequency sweep / swept-sine test on the physical system.
2. Choose a **target gain crossover frequency** $\omega_{gc}$, generally based on the desired closed-loop bandwidth/response speed, while respecting practical upper limits (actuator bandwidth, sensor noise floor, unmodeled high-frequency dynamics such as structural resonances).
3. At $\omega_{gc}$, determine the **phase deficit**: how much additional phase lead is needed to achieve the target phase margin, given the plant's own phase at that frequency plus whatever lag the integral term contributes.
4. Select $K_d$ (and the associated derivative filter) to supply the needed phase lead at $\omega_{gc}$, without pushing the filter's own phase contribution too far below $\omega_{gc}$ (which would reduce the effective lead where it's needed).
5. Select $K_p$ to set the actual gain crossover to occur at the chosen $\omega_{gc}$ (i.e., $|C(j\omega_{gc})G(j\omega_{gc})|=1$).
6. Select $K_i$ conservatively — large enough to give adequate low-frequency/steady-state performance, but small enough that its added phase lag at $\omega_{gc}$ does not erode the phase margin achieved in steps 3–4 (a common guideline is to place the PI zero at roughly $\omega_{gc}/10$ or lower, so its phase contribution near crossover is small) [Inference — this placement guideline is a commonly cited rule of thumb in classical loop-shaping practice, not a strict requirement, and the appropriate separation depends on the specific plant's phase characteristics near crossover].
7. Verify the resulting design against both target margins (gain and phase) using the full $C(j\omega)G(j\omega)$ response, iterating steps 3–6 as needed since the terms interact.

```mermaid
flowchart TD
    A["Obtain plant Bode plot G(jw)"] --> B["Choose target gain crossover frequency wgc"]
    B --> C["Determine phase deficit at wgc vs target phase margin"]
    C --> D["Select Kd and derivative filter to supply needed phase lead"]
    D --> E["Select Kp so |C(jwgc)*G(jwgc)| = 1"]
    E --> F["Select Ki conservatively; place PI zero well below wgc"]
    F --> G["Verify full C(jw)*G(jw) meets gain and phase margin targets"]
    G -->|"Not met"| C
    G -->|"Met"| H["Design complete"]
```

### Worked Example

Consider a plant $G(s)=\frac{10}{(s+1)(s+10)}$, and suppose the design target is $\omega_{gc}=3\,\text{rad/s}$ with $PM\geq45°$.

**Example**

1. Plant phase at $\omega=3$: $\angle G(j3)=-\tan^{-1}(3/1)-\tan^{-1}(3/10)=-71.6°-16.7°=-88.3°$.
2. Without any controller phase contribution, phase margin would be $180°-88.3°=91.7°$ — already comfortably above 45°, suggesting a PD/lead term may not even be strictly necessary at this crossover, though a small amount of derivative action can still be used to improve high-frequency roll-off/noise rejection margin if desired.
3. Set $K_p$ so that $|K_pG(j3)|=1$: $|G(j3)|=\frac{10}{\sqrt{1+9}\sqrt{100+9}}=\frac{10}{\sqrt{10}\sqrt{109}}\approx\frac{10}{33.0}\approx0.303$, so $K_p\approx1/0.303\approx3.30$.
4. Add a conservative $K_i$ with the PI zero placed at $\omega_{gc}/10=0.3\,\text{rad/s}$: $K_i=K_p\times0.3\approx0.99$.
5. Verify: the added PI phase lag at $\omega=3$ is $-\tan^{-1}(0.3/3)=-\tan^{-1}(0.1)\approx-5.7°$, reducing phase margin from 91.7° to approximately 86°, still well above the 45° target.

**Output**: This yields $K_p\approx3.30$, $K_i\approx0.99$, with derivative action optional/minimal given the already-ample phase margin at the chosen crossover — illustrating how frequency-response tuning allows an explicit, quantitative check of margin adequacy at each design decision, rather than relying on an empirical formula's implicit assumptions.

### Advantages Over Empirical Formula-Based Methods

**Key Points**

- **Explicit margin control**: the practitioner directly specifies and verifies the achieved phase and gain margins, rather than accepting whatever margins result implicitly from a fixed formula (as in Ziegler-Nichols or Cohen-Coon).
- **Direct bandwidth control**: the crossover frequency, and hence closed-loop bandwidth/response speed, is chosen directly rather than emerging indirectly from the tuning formula.
- **Applicable with only a linear model or empirical frequency response**: does not require driving the physical system to an oscillation boundary (unlike direct ultimate-gain search) or performing a step test (unlike reaction-curve methods), provided a sufficiently accurate model or frequency-response measurement is available.
- **Naturally extends to more general compensators**: the same design logic extends directly to lead-lag networks, notch filters (for structural resonance suppression), and other frequency-shaping elements beyond the basic PID structure.

### Known Limitations

**Key Points**

- **Requires an accurate plant frequency response**: whether analytical or empirically measured, the quality of the resulting design depends directly on how accurately the model/measurement represents the true plant — significant model-plant mismatch can produce a design that fails to achieve its target margins on the actual hardware.
- **More design effort than formula-based methods**: frequency-response tuning generally requires more manual iteration and control-theory background than looking up a Ziegler-Nichols or Cohen-Coon coefficient table, making it less suited to rapid field commissioning without appropriate tools/expertise.
- **Empirical frequency-sweep measurement can be time-consuming**: obtaining an accurate empirical Bode plot via swept-sine testing requires exciting the plant across its relevant frequency range, which can be more time-consuming than a single step test or relay feedback trial, particularly for slow processes.
- **Nonlinear plants**: as with essentially all classical linear frequency-response methods, the approach assumes the plant is adequately linear (or linearized) around the operating point of interest; strongly nonlinear plants may require gain-scheduling or re-design across the operating range.

### Practical Considerations for Robotics

**Key Points**

- Frequency-response tuning is particularly valuable in robotics when **structural resonances** are present (common in lightweight, compliant robotic arms or long-reach manipulators) — direct Bode-plot inspection reveals resonant peaks that a scalar tuning method (Ziegler-Nichols, Cohen-Coon) would not explicitly surface, allowing the crossover frequency to be deliberately placed below a problematic resonance or combined with a notch filter to suppress it.
- Empirical frequency-response measurement of a robotic joint (via swept-sine or chirp excitation of the actuator with vibration/position sensing) is a standard system identification step preceding advanced controller design in precision motion control and can reveal unmodeled dynamics not captured in a simplified rigid-body model.
- Because frequency-response tuning provides explicit, quantitative margin verification, it is often preferred over empirical formula-based tuning for safety-critical or high-precision robotic applications where the consequences of inadequate margins (unexpected oscillation, instability under load variation) are more costly than the additional design effort required.

**Conclusion**: Frequency-response-based tuning trades the simplicity of formula-based methods (Ziegler-Nichols, Cohen-Coon) for direct, explicit control over the resulting stability margins and closed-loop bandwidth, at the cost of requiring an accurate plant frequency response and more hands-on design iteration. It is the natural bridge between empirical PID tuning heuristics and more advanced frequency-domain compensator design, and is particularly valuable in robotics applications where structural dynamics or precise margin guarantees matter more than rapid formula-based commissioning.

**Related Topics**

- Stability Margins from Frequency Response
- Lead-Lag Compensator Design via Loop Shaping
- Notch Filter Design for Structural Resonance Suppression
- System Identification via Swept-Sine and Chirp Excitation
- Ziegler-Nichols and Cohen-Coon Tuning Methods (Comparison)