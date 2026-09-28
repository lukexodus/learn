## Resonance and Bandwidth

### Purpose and Context

Resonance and bandwidth are the two remaining standard scalar descriptors of frequency response not yet formally defined, completing the frequency-domain characterization toolkit alongside gain margin, phase margin, and the Bode/Nyquist graphical methods already established. Where margins describe *stability robustness*, resonance and bandwidth describe *performance* — how much a system amplifies signals near a particular frequency, and how fast a system can respond to changing commands — making these the standard frequency-domain analogs of the time-domain overshoot and rise-time metrics developed earlier.

### Resonant Peak and Resonant Frequency — Formal Definition

Recall from the frequency response fundamentals topic that the standard second-order magnitude response is:

$$|G(j\omega)| = \frac{K\omega_n^2}{\sqrt{(\omega_n^2-\omega^2)^2+(2\zeta\omega_n\omega)^2}}$$

The **resonant frequency** $\omega_r$ is found by differentiating $|G(j\omega)|$ with respect to $\omega$ and setting the result to zero (a standard maximization procedure):

$$\omega_r = \omega_n\sqrt{1-2\zeta^2} \qquad (\text{exists only for } 0\leq\zeta<1/\sqrt2\approx0.707)$$

The **resonant peak magnitude** $M_r$ (the value of $|G(j\omega)|$ at $\omega=\omega_r$, normalized so $K=1$):

$$M_r = \frac{1}{2\zeta\sqrt{1-\zeta^2}}$$

**Key structural result**: $M_r$ depends **only** on $\zeta$ — exactly analogous to the earlier time-domain result that percent overshoot depends only on $\zeta$, not $\omega_n$. This parallel is not coincidental: both quantities measure the same underlying "peakiness" of the second-order response, one in the time domain (overshoot above final value) and one in the frequency domain (magnitude peak above DC gain).

### Table: $M_r$ and $\omega_r$ vs. $\zeta$

| $\zeta$ | $\omega_r/\omega_n$ | $M_r$ (linear) | $M_r$ (dB) |
| --- | --- | --- | --- |
| $0$ | $1.0$ | $\infty$ | $\infty$ |
| $0.2$ | $0.917$ | $2.55$ | $8.1$ |
| $0.4$ | $0.663$ | $1.36$ | $2.7$ |
| $0.707$ | $0$ | $1.0$ | $0$ |
| $>0.707$ | N/A (no peak) | N/A | N/A |

At $\zeta=1/\sqrt2\approx0.707$ exactly, $\omega_r=0$ and $M_r=1$ (0 dB) — this is the precise boundary condition where the resonant peak disappears entirely, and the magnitude response becomes **monotonically decreasing** from DC for all $\zeta\geq0.707$, i.e., no local maximum exists above the DC gain anywhere in the response.

### Physical Interpretation: Resonance as Frequency-Selective Amplification

A resonant peak means the system **amplifies** sinusoidal inputs near $\omega_r$ more than it amplifies DC (constant) or very-high-frequency inputs. Physically, this corresponds to the well-known phenomenon of mechanical or electrical resonance: a lightly damped mass-spring-damper or RLC circuit (small $\zeta$, previously established) driven at a frequency near its natural frequency $\omega_n$ exhibits large-amplitude oscillation — the same physical phenomenon responsible for effects like a bridge oscillating dangerously in wind, or a poorly damped robot arm vibrating audibly when driven near a structural resonance.

**[Inference]** In robotics specifically, resonance is a practically significant concern for lightly damped structural modes (e.g., flexible links, gear backlash-induced compliance) that were not captured in the idealized rigid-body dynamics established in earlier modeling topics — exciting such an unmodeled resonance with a poorly designed controller can produce unwanted vibration or, in severe cases, mechanical damage, which is why bandwidth-limiting compensator design (discussed below) is a standard practical safeguard.

### Bandwidth — Formal Definition

The **bandwidth** $\omega_{BW}$ of a system is the frequency range over which the magnitude response remains within $3\ \text{dB}$ (a factor of $1/\sqrt2\approx0.707$) of its DC (zero-frequency) value:

$$|G(j\omega_{BW})| = \frac{|G(j0)|}{\sqrt2} \quad \text{i.e.,} \quad |G(j\omega_{BW})|_{dB} = |G(j0)|_{dB} - 3\ \text{dB}$$

For a system whose DC gain is normalized to $0\ \text{dB}$, bandwidth is simply the frequency at which the magnitude first drops to $-3\ \text{dB}$.

### Bandwidth for First-Order Systems

For $G(s)=K/(\tau s+1)$ (established previously), recall the corner frequency $\omega_c=1/\tau$ is exactly the point where $|G(j\omega)|=K/\sqrt2$ — this **is** the bandwidth by definition:

$$\omega_{BW} = \frac{1}{\tau} \quad (\text{first-order systems: bandwidth equals the corner frequency})$$

This directly reconfirms the earlier observation (frequency response fundamentals topic) that $\tau$ simultaneously governs both time-domain response speed and frequency-domain bandwidth for a first-order system — a faster (smaller $\tau$) system has proportionally higher bandwidth.

### Bandwidth for Second-Order Systems

For the standard second-order form, bandwidth is found by solving $|G(j\omega_{BW})|=1/\sqrt2$ (with $K=1$ normalized DC gain), yielding the standard closed-form result:

$$\omega_{BW} = \omega_n\sqrt{(1-2\zeta^2)+\sqrt{4\zeta^4-4\zeta^2+2}}$$

**[Inference]** This exact formula, while derivable directly from the magnitude equation, is rarely memorized in practice; the more commonly used and cited practical rule of thumb connects bandwidth directly to standard time-domain performance metrics instead (see below), which is generally more useful for control design purposes than working with this closed-form expression directly.

### The Bandwidth–Rise Time Relationship (Design Rule of Thumb)

A widely used approximate relationship connects closed-loop bandwidth directly to time-domain rise time, bridging frequency-domain design specifications back to the time-domain performance metrics established earlier:

$$\omega_{BW}\, t_r \approx 1.8 \text{ to } 2.2 \quad \text{(commonly cited approximate range)}$$

or, more simply stated as a rough proportionality:

$$t_r \approx \frac{2.2}{\omega_{BW}}$$

**[Unverified]** The precise numeric constant in this relationship varies somewhat across different textbook presentations and depends on the specific damping ratio and rise-time convention (0–100% vs. 10–90%) being used; it should be treated as a design-stage approximation for estimating required bandwidth from a rise-time specification (or vice versa), with the exact relationship verified via direct computation or simulation for any specific $\zeta$ value when precision matters. The core qualitative takeaway — **higher bandwidth means faster time-domain response** — is a robust and general result even where the precise numeric constant is approximate.

### Diagram: Bandwidth and Resonance on a Magnitude Plot (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="70" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Resonance and Bandwidth (svg_diagram)</text>
<line x1="50" y1="220" x2="450" y2="220" stroke="black" stroke-width="2" />
<line x1="50" y1="220" x2="50" y2="40" stroke="black" stroke-width="2" />
<text x="440" y="235" font-size="11">log(ω)</text>
<text x="20" y="45" font-size="11">dB</text>
<line x1="50" y1="100" x2="450" y2="100" stroke="gray" stroke-width="1" stroke-dasharray="4" />
<text x="455" y="103" font-size="10">0 dB (DC gain)</text>
<line x1="50" y1="118" x2="450" y2="118" stroke="orange" stroke-width="1" stroke-dasharray="3" />
<text x="455" y="121" font-size="10" fill="orange">-3 dB</text>
<path d="M50,100 Q120,60 160,70 Q200,80 240,118 Q280,150 330,190 Q380,215 450,220" stroke="blue" stroke-width="2" fill="none" />
<circle cx="160" cy="70" r="3" fill="red" />
<line x1="160" y1="70" x2="160" y2="220" stroke="red" stroke-width="1" stroke-dasharray="2" />
<text x="140" y="235" font-size="10" fill="red">ω_r</text>
<line x1="240" y1="220" x2="240" y2="118" stroke="green" stroke-width="1" stroke-dasharray="2" />
<text x="220" y="235" font-size="10" fill="green">ω_BW</text>
<line x1="50" y1="70" x2="160" y2="70" stroke="purple" stroke-width="1" />
<text x="60" y="63" font-size="10" fill="purple">M_r</text>
</svg>

### Worked Example: Full Resonance and Bandwidth Calculation

Given a second-order system with $\omega_n=10\ \text{rad/s}$, $\zeta=0.3$ (underdamped, since $0.3<0.707$):

**Resonant frequency**:

$$\omega_r = 10\sqrt{1-2(0.09)} = 10\sqrt{0.82} \approx 9.06\ \text{rad/s}$$

**Resonant peak**:

$$M_r = \frac{1}{2(0.3)\sqrt{1-0.09}} = \frac{1}{0.6(0.954)} \approx 1.75 \ (\text{linear}), \qquad M_{r,dB} = 20\log_{10}(1.75) \approx 4.85\ \text{dB}$$

**Approximate bandwidth** (using the exact formula):

$$\omega_{BW} = 10\sqrt{(1-0.18)+\sqrt{4(0.0081)-4(0.09)+2}} = 10\sqrt{0.82+\sqrt{1.6524}} = 10\sqrt{0.82+1.286} \approx 10\sqrt{2.106} \approx 14.5\ \text{rad/s}$$

**Cross-check with rise-time relationship**: from the earlier second-order rise-time approximation, $t_r\approx1.8/\omega_n = 1.8/10=0.18\ \text{s}$; applying the bandwidth-rise-time rule of thumb in reverse, $\omega_{BW}\approx2.2/t_r = 2.2/0.18\approx12.2\ \text{rad/s}$ — reasonably consistent with the exact $14.5\ \text{rad/s}$ result given that both are approximate relationships, illustrating the expected qualitative (if not precisely numerically identical) agreement between the two independent estimation routes.

### Diagram: Resonance/Bandwidth Design Workflow

```mermaid
flowchart TD
    A[Time-domain spec: desired rise time] --> B[Estimate required bandwidth via omega_BW approx 2.2/t_r]
    C[Frequency-domain concern: avoid exciting structural resonance] --> D[Ensure omega_BW stays below known unmodeled resonant frequency]
    B --> E[Target closed-loop omega_n, zeta selection]
    D --> E
    E --> F[Controller design: root locus, Bode-based compensation, or pole placement]
    F --> G[Verify resulting Mr, omega_r, omega_BW meet both specs]
```

### Practical Trade-off: Bandwidth vs. Noise Sensitivity and Resonance Avoidance

Higher bandwidth generally means faster time-domain response (as established above) — but two important practical countervailing considerations limit how high bandwidth can be pushed:

1. **Noise amplification**: sensor noise typically occupies a broad frequency range including higher frequencies; a higher-bandwidth closed-loop system passes more of this noise through to the output/control effort, since it does not attenuate high-frequency content as aggressively.
2. **Unmodeled resonance excitation**: if a physical system (e.g., a robot arm) has an unmodeled structural resonance at some frequency $\omega_{struct}$, pushing closed-loop bandwidth too close to or beyond $\omega_{struct}$ risks exciting that resonance, potentially causing instability or unwanted vibration not predicted by the idealized rigid-body model used for controller design.

**[Inference]** This trade-off — faster response (higher bandwidth) versus noise immunity and structural resonance avoidance (lower bandwidth) — is a standard and recurring practical design tension in control system design, and is one of the primary reasons control engineers do not simply maximize achievable bandwidth without bound, even when doing so is nominally achievable via aggressive gain selection.

### Common Pitfalls

- **Assuming a resonant peak always exists**: for $\zeta\geq0.707$, no resonant peak exists at all — attempting to apply the $M_r$, $\omega_r$ formulas in this regime produces meaningless (or non-real) results.
- **Confusing resonant frequency $\omega_r$ with natural frequency $\omega_n$ or bandwidth $\omega_{BW}$**: these are three distinct frequencies for an underdamped system, related but not interchangeable — $\omega_r<\omega_n<\omega_{BW}$ is the typical ordering for lightly-to-moderately damped systems.
- **Treating the bandwidth-rise-time rule of thumb as exact**: as with other approximate design formulas established throughout this curriculum, the specific numeric constant should be verified against exact calculation or simulation when precision matters.
- **Maximizing bandwidth without considering noise or unmodeled dynamics**: a controller designed purely to maximize closed-loop bandwidth, without regard for sensor noise characteristics or known/suspected structural resonances, risks practical performance problems not captured by the idealized rigid-body/noise-free design model.

**Related Topics**

- Frequency response fundamentals (source derivation of $M_r$, $\omega_r$)
- Second-order system response (time-domain overshoot parallel to $M_r$)
- Gain margin and phase margin (complementary stability-robustness frequency-domain metrics)
- Bode plots: magnitude and phase (graphical tool for reading resonance and bandwidth)
- Mechanical rotational systems and moments of inertia (source of physical structural resonance concerns)
- Compensator design (lead/lag) for shaping bandwidth and avoiding resonance excitation