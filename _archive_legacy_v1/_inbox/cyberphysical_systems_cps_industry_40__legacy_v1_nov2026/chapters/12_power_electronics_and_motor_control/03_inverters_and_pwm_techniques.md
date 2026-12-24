## Inverters and PWM Techniques


### Overview and Role in CPS and Industry 4.0

An **inverter** converts DC power into AC power with controllable amplitude, frequency, and phase. In Cyber-Physical Systems (CPS) and Industry 4.0 plants, inverters are the actuation layer that turns digital control decisions into physical energy flows:

- **Variable-frequency drives (VFDs) and servo drives** for conveyors, pumps, fans, CNC axes, and robots.
- **Grid-tied and microgrid converters** for PV, storage, and EV charging in smart factories.
- **Uninterruptible power supplies (UPS)** and auxiliary power for critical process equipment.

**Pulse Width Modulation (PWM)** is the technique by which a fixed DC-link voltage is switched at high frequency so that the *local average* of the output voltage tracks a commanded reference. The switching devices operate only in the fully on or fully off state, which keeps conduction and switching losses low.

A modern inverter is a smart, networked node. It runs a real-time control loop (microseconds), exposes diagnostics (DC-link voltage, heat-sink temperature, current, estimated torque), and reports to higher-level systems over industrial Ethernet.

```mermaid
flowchart LR
    REF["Torque / speed / position reference"] --> CC["Current controllers (d-q frame)"]
    CC --> IP["Inverse Park + inverse Clarke"]
    IP --> MOD["PWM modulator (SPWM / SVPWM / DPWM)"]
    MOD --> DT["Dead-time insertion + interlock"]
    DT --> GD["Isolated gate drivers"]
    GD --> INV["Three-phase two-level VSI"]
    DCL["DC link (capacitor bank)"] --> INV
    INV --> LOAD["Motor / grid / load"]
    LOAD -.-> SENS["Current, voltage, position sensors"]
    SENS --> ADC["ADC (synchronized to PWM carrier)"]
    ADC --> CC
    INV -.-> DIAG["Temperature, Vce, DC-link telemetry"]
    DIAG --> NET["Industrial Ethernet / edge gateway"]
```

### Inverter Fundamentals

#### Classification

| Criterion | Types | Notes |
| --- | --- | --- |
| Source type | **Voltage Source Inverter (VSI)**, **Current Source Inverter (CSI)**, Z-source/quasi-Z-source | VSI (stiff DC-link capacitor) dominates drives and grid-tied converters. CSI (DC-link inductor) appears in some medium-voltage drives. |
| Phases | Single-phase (half/full bridge), three-phase (three-wire or four-wire) |  |
| Levels | Two-level, three-level (NPC, T-type, ANPC), flying-capacitor, cascaded H-bridge, Modular Multilevel Converter (MMC) | More levels give lower harmonics and lower dv/dt per step at the cost of complexity. |
| Commutation | Self-commutated (IGBT, MOSFET, SiC, GaN) vs. line-commutated (thyristor) | PWM inverters are self-commutated. |
| Energy flow | Unidirectional or bidirectional (regenerative) | Regeneration is common in servo and traction systems. |

#### Power Semiconductor Devices

| Device | Typical role | Characteristics |
| --- | --- | --- |
| Si IGBT | 400 V to 6.5 kV drives | Low conduction loss at high current, tail current limits switching speed, typically 2 to 20 kHz. |
| Si MOSFET | Low voltage (below about 200 V), high frequency | Resistive $R_{DS(on)}$ conduction, fast switching, body diode. |
| SiC MOSFET | 650 V to 3.3 kV | Low switching loss, high dv/dt, allows 20 to 100+ kHz, higher gate-drive and layout demands. |
| GaN HEMT | Up to about 650 V | Very fast switching, very low output charge, sensitive to layout parasitics. |

Practical device behavior (switching times, gate-drive requirements, allowable dv/dt) varies by manufacturer, package, and layout. Always verify against the datasheet.

#### Single-Phase Inverters

**Half-bridge:** one leg produces a pole voltage of $+V_{dc}/2$ or $-V_{dc}/2$ relative to the DC-link midpoint (requires a split capacitor).

**Full-bridge (H-bridge):** two legs produce an output of $+V_{dc}$, $0$, or $-V_{dc}$.

- **Bipolar PWM:** diagonal switches are driven together, and the output alternates between $+V_{dc}$ and $-V_{dc}$.
- **Unipolar PWM:** the two legs use carriers (or references) shifted by 180°, so the output is three-level. The effective output ripple frequency doubles to $2f_c$, and the output ripple is lower for the same device switching frequency.

Maximum linear fundamental peak for the full bridge is $\hat{V}_1 = m_a V_{dc}$, with $m_a \le 1$.

#### Three-Phase Two-Level Voltage Source Inverter

The three-phase two-level VSI has six switches in three legs. Let $S_x \in \{0,1\}$ denote the state of the upper switch of leg $x \in \{a,b,c\}$ (the lower switch is complementary). Pole voltages relative to the DC-link midpoint $0$ are:

$$v_{x0} = \left(S_x - \tfrac{1}{2}\right)V_{dc}$$

For a balanced, isolated-neutral star load, the load-neutral voltage $v_{n0}=\frac{v_{a0}+v_{b0}+v_{c0}}{3}$ (the common-mode voltage) gives:

$$v_{an} = \frac{V_{dc}}{3}\left(2S_a - S_b - S_c\right), \qquad v_{ab} = V_{dc}\left(S_a - S_b\right)$$

The **space vector** of the three-phase voltages is defined using $a = e^{j2\pi/3}$:

$$\vec{v}_{\alpha\beta} = \frac{2}{3}\left(v_{an} + a\,v_{bn} + a^{2}v_{cn}\right)$$

The eight switching states produce six active vectors and two zero vectors:

| State $(S_aS_bS_c)$ | Vector | Angle | $v_{an}$ | $v_{bn}$ | $v_{cn}$ | $v_{cm}=v_{n0}$ |
| --- | --- | --- | --- | --- | --- | --- |
| 000 | $V_0$ | zero | 0 | 0 | 0 | $-V_{dc}/2$ |
| 100 | $V_1$ | 0° | $+2V_{dc}/3$ | $-V_{dc}/3$ | $-V_{dc}/3$ | $-V_{dc}/6$ |
| 110 | $V_2$ | 60° | $+V_{dc}/3$ | $+V_{dc}/3$ | $-2V_{dc}/3$ | $+V_{dc}/6$ |
| 010 | $V_3$ | 120° | $-V_{dc}/3$ | $+2V_{dc}/3$ | $-V_{dc}/3$ | $-V_{dc}/6$ |
| 011 | $V_4$ | 180° | $-2V_{dc}/3$ | $+V_{dc}/3$ | $+V_{dc}/3$ | $+V_{dc}/6$ |
| 001 | $V_5$ | 240° | $-V_{dc}/3$ | $-V_{dc}/3$ | $+2V_{dc}/3$ | $-V_{dc}/6$ |
| 101 | $V_6$ | 300° | $+V_{dc}/3$ | $-2V_{dc}/3$ | $+V_{dc}/3$ | $+V_{dc}/6$ |
| 111 | $V_7$ | zero | 0 | 0 | 0 | $+V_{dc}/2$ |

Active vectors have magnitude $2V_{dc}/3$. The zero vectors produce zero differential voltage but the largest common-mode voltage, $\pm V_{dc}/2$.

**Key Points**

- Never turn on both switches of a leg simultaneously (shoot-through). A dead-time interval is always required.
- The switching state is binary per leg, so any intermediate output voltage is synthesized *on average* over a switching period $T_s$.
- The DC-link capacitor decouples the inverter from the source and supplies the pulsating current drawn by the switching legs.

#### Six-Step (Square-Wave) Operation

In six-step mode each switch conducts for 180°, and the output has no PWM. The fundamental phase-voltage peak is:

$$\hat{V}_{ph,1} = \frac{2}{\pi}V_{dc} \approx 0.637\,V_{dc}$$

This is the maximum fundamental voltage available from the two-level VSI. It also has the maximum low-order harmonic content (5th, 7th, 11th, 13th, ...), so it is used only at the extreme of the speed range.

### PWM Fundamentals

#### Volt-Second Balance and Averaging

Over one switching period $T_s = 1/f_{sw}$, the average pole voltage equals the duty ratio times the DC-link voltage. For pole voltage referenced to the DC-link midpoint:

$$\bar{v}_{x0} = \left(d_x - \tfrac{1}{2}\right)V_{dc}, \qquad d_x = \frac{t_{on,x}}{T_s}$$

The load's inductance low-pass filters the switched voltage, so the current follows the average voltage plus a small switching ripple.

#### Modulation Indices and Terminology

| Quantity | Definition | Meaning |
| --- | --- | --- |
| Amplitude modulation index $m_a$ | $\hat{V}_{ref}/(V_{dc}/2)$ | Ratio of reference peak to half the DC-link voltage. Linear for $m_a \le 1$ in plain SPWM. |
| Frequency modulation ratio $m_f$ | $f_c/f_1$ | Carrier-to-fundamental ratio. Synchronous PWM uses an integer, ideally odd (and a multiple of 3 for three-phase). |
| Duty ratio $d_x$ | $t_{on,x}/T_s$ | Fraction of the period the upper switch is on. |
| Switching frequency $f_{sw}$ | $1/T_s$ | Device commutation rate per leg (equals $f_c$ for carrier-based PWM). |

#### Linear Range and Voltage Utilization

| Method | Max linear $m_a$ | Max phase fundamental peak | Max line-to-line fundamental peak | Utilization vs. six-step |
| --- | --- | --- | --- | --- |
| Plain SPWM | 1 | $V_{dc}/2$ | $\frac{\sqrt{3}}{2}V_{dc}\approx 0.866V_{dc}$ | $\pi/4 \approx 78.5\%$ |
| SPWM + third harmonic (1/6), SVPWM, min-max injection, DPWM | $2/\sqrt{3}\approx 1.155$ | $V_{dc}/\sqrt{3}\approx 0.577V_{dc}$ | $V_{dc}$ | $\pi/(2\sqrt{3})\approx 90.7\%$ |
| Six-step | not applicable | $2V_{dc}/\pi \approx 0.637V_{dc}$ | $\frac{2\sqrt{3}}{\pi}V_{dc}\approx 1.103V_{dc}$ | 100% |

For line-to-line RMS in the linear range with plain SPWM:

$$V_{LL,rms} = \frac{\sqrt{3}}{2\sqrt{2}}\,m_a V_{dc} \approx 0.612\,m_a V_{dc}$$

```mermaid
flowchart TD
    PWM["PWM Techniques"] --> CB["Carrier-based"]
    PWM --> SV["Space vector"]
    PWM --> OFF["Offline-optimized"]
    PWM --> FB["Feedback / predictive"]
    PWM --> RND["Randomized"]
    CB --> SPWM["SPWM (bipolar / unipolar)"]
    CB --> ZS["Zero-sequence injection: THI, min-max, DPWM"]
    CB --> ML["Multilevel: level-shifted, phase-shifted carriers"]
    SV --> CSV["Conventional 7-segment (continuous)"]
    SV --> DSV["5-segment (discontinuous)"]
    SV --> ASV["Active-zero-state / near-state (CMV reduction)"]
    OFF --> SHE["Selective Harmonic Elimination"]
    OFF --> OPP["Optimal Pulse Patterns"]
    FB --> HYS["Hysteresis current control"]
    FB --> DELTA["Delta modulation"]
    FB --> MPC["Finite-control-set MPC"]
    RND --> RPWM["Random carrier frequency / pulse position"]
```

### Carrier-Based PWM

#### Sinusoidal PWM (SPWM)

In **naturally sampled SPWM**, a sinusoidal reference $v_{ref,x}(t)$ is compared to a high-frequency triangular carrier of unit amplitude:

- If $m_a\cos(\omega_1 t) > v_{carrier}$, the upper switch of the leg is on.
- Otherwise, the lower switch is on.

For three phases, the references are 120° apart:

$$v^*_{a,b,c} = m_a\cos\!\left(\omega_1 t,\; \omega_1 t - \tfrac{2\pi}{3},\; \omega_1 t + \tfrac{2\pi}{3}\right)$$

**Harmonic spectrum.** For a two-level leg with naturally sampled triangular carrier and $m_a \le 1$, the pole voltage has this double Fourier series (with $J_n$ the Bessel function of the first kind, $\omega_c = 2\pi f_c$):

$$v_{a0}(t)=\frac{m_a V_{dc}}{2}\cos(\omega_1 t)+\frac{2V_{dc}}{\pi}\sum_{m=1}^{\infty}\sum_{n=-\infty}^{\infty}\frac{1}{m}J_n\!\left(m\frac{\pi}{2}m_a\right)\sin\!\left((m+n)\frac{\pi}{2}\right)\cos(m\omega_c t+n\omega_1 t)$$

Interpretation:

- The fundamental is exactly $m_a V_{dc}/2$ (linear modulation).
- Harmonics cluster as sidebands around integer multiples of the carrier: $m f_c \pm n f_1$.
- $\sin((m+n)\pi/2)$ is nonzero only when $m+n$ is odd. Around the carrier ($m=1$) only even sidebands appear ($f_c \pm 2f_1$, $f_c \pm 4f_1$, ...). Around $2f_c$ only odd sidebands appear.
- In **three-phase line-to-line voltage** with $m_f$ an odd multiple of 3, components with sideband index $n$ divisible by 3 (including the carrier harmonic itself at $m_f$) cancel between phases. The dominant remaining harmonics are near $m_f \pm 2$, $m_f \pm 4$, $2m_f \pm 1$, and $2m_f \pm 5$ (in units of the fundamental frequency).

**Synchronous vs. asynchronous PWM.** Synchronous PWM (integer $m_f$, odd) avoids subharmonics but must change $m_f$ as $f_1$ varies (a "switching-pattern changeover"). At high $m_f$ (about 20 or more), asynchronous PWM with a fixed carrier is normally acceptable.

#### Overmodulation

When $m_a > 1$ in plain SPWM, the reference crosses outside the carrier range, so pulses drop out and the output voltage saturates. The relationship between $m_a$ and the fundamental becomes nonlinear, and low-order harmonics (5th, 7th, 11th, 13th) appear.

- **Overmodulation Mode I:** the reference vector is clipped at the hexagon boundary over part of the fundamental cycle.
- **Overmodulation Mode II:** the vector is held at the hexagon vertices for part of the cycle, approaching six-step as the index approaches its maximum.

Overmodulation is used to extract maximum voltage in the field-weakening region but increases torque ripple and current distortion. Specific overmodulation algorithms are variants of the hexagon-limiting method and vary by implementation.

#### Zero-Sequence (Common-Mode) Injection

Adding the *same* signal $v_0(t)$ to all three references does not change line-to-line voltages, since the differences cancel, but it changes the pole-voltage headroom. This is used to extend the linear range and to shape switching patterns.

**Third harmonic injection (THI).** With the reference $\hat{V}[\cos\theta - \tfrac{1}{6}\cos 3\theta]$ the peak of the reference becomes $\frac{\sqrt{3}}{2}\hat{V}\approx 0.866\hat{V}$ (at $\theta=30°$). The linear range therefore extends to $\hat{V}_{max} = V_{dc}/\sqrt{3}$, a 15.5% gain, i.e. $m_a \le 2/\sqrt{3}$.

**Min-max (triangular) injection:**

$$v_0 = -\tfrac{1}{2}\left(\max(v_a,v_b,v_c)+\min(v_a,v_b,v_c)\right)$$

This is **exactly equivalent** to conventional centered (7-segment) SVPWM. It centers the active-vector sequence in each period and requires no sector detection, which is why it is the most popular implementation on microcontrollers.

**Discontinuous PWM (DPWM).** The injection is chosen so that one phase is clamped to a DC rail during part of the cycle, and no switching occurs in that leg during the clamp interval.

- **DPWMMAX / DPWMMIN:** $v_0 = \frac{V_{dc}}{2} - \max(v_a,v_b,v_c)$ or $v_0 = -\frac{V_{dc}}{2} - \min(v_a,v_b,v_c)$ clamps the highest (or lowest) phase to the positive (or negative) rail.
- **Peak-clamped variants** (the phase with the largest absolute value is clamped, often called DPWM3 in the literature; naming varies by author) place the non-switching interval around the phase-current peak.

Each leg is clamped for about 120° per fundamental cycle, so commutations are reduced by roughly one third at the same carrier frequency. Aligning the clamp with the current peak lowers switching loss further [Inference: reported reductions in the literature range roughly from 30% to 50% depending on power factor and device characteristics]. The trade-off is higher current ripple in some intervals and a different harmonic distribution.

**Key Points**

- Common-mode injection alters only pole voltages. Load line-to-line voltages, and hence motor currents, are unchanged.
- Min-max injection = centered SVPWM = THI-like 15.5% gain.
- Discontinuous schemes reduce switching loss but increase harmonic distortion at the same $f_{sw}$. They can allow a higher $f_{sw}$ at equal loss.

### Space Vector PWM (SVPWM)

Space vector PWM treats the inverter as a source of the eight vectors in the table above and synthesizes a reference vector $\vec{V}_{ref}$ by time-averaging two adjacent active vectors and the zero vectors within each period $T_s$.

(Diagram below: hexagon of active vectors, sector numbering, and the linear-modulation circle.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 460" width="500" height="460" role="img" aria-label="Space Vector Hexagon of the Two-Level VSI (svg_diagram)">
<title>Space Vector Hexagon of the Two-Level VSI (svg_diagram)</title>
<rect width="500" height="460" fill="#ffffff" />
<text x="250" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Space Vector Hexagon of the Two-Level VSI (svg_diagram)</text>
<polygon points="410,240 330,101 170,101 90,240 170,379 330,379" fill="#eaf2fb" stroke="#1f4e79" stroke-width="2" />
<line x1="250" y1="240" x2="410" y2="240" stroke="#1f4e79" stroke-width="1.5" />
<line x1="250" y1="240" x2="330" y2="101" stroke="#1f4e79" stroke-width="1.5" />
<line x1="250" y1="240" x2="170" y2="101" stroke="#1f4e79" stroke-width="1.5" />
<line x1="250" y1="240" x2="90" y2="240" stroke="#1f4e79" stroke-width="1.5" />
<line x1="250" y1="240" x2="170" y2="379" stroke="#1f4e79" stroke-width="1.5" />
<line x1="250" y1="240" x2="330" y2="379" stroke="#1f4e79" stroke-width="1.5" />
<circle cx="250" cy="240" r="139" fill="none" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="250" cy="240" r="4" fill="#111111" />
<line x1="250" y1="240" x2="344" y2="206" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrRef)" />
<text x="352" y="206" font-family="sans-serif" font-size="13" font-weight="bold" fill="#c0392b">Vref</text>
<g font-family="sans-serif" font-size="13" fill="#111111">
<text x="416" y="244">V1 (100)</text>
<text x="335" y="92">V2 (110)</text>
<text x="165" y="92" text-anchor="end">V3 (010)</text>
<text x="84" y="244" text-anchor="end">V4 (011)</text>
<text x="165" y="399" text-anchor="end">V5 (001)</text>
<text x="335" y="399">V6 (101)</text>
<text x="250" y="262" text-anchor="middle" font-size="11">V0 (000), V7 (111)</text>
</g>
<g font-family="sans-serif" font-size="16" font-weight="bold" fill="#1f4e79" text-anchor="middle">
<text x="324" y="203">I</text>
<text x="250" y="160">II</text>
<text x="176" y="203">III</text>
<text x="176" y="287">IV</text>
<text x="250" y="330">V</text>
<text x="324" y="287">VI</text>
</g>
<text x="250" y="433" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Vertices: |V| = 2Vdc/3. Dashed circle: linear limit |Vref| = Vdc/√3.</text>
</svg>

#### Dwell-Time Calculation

For $\vec{V}_{ref}$ of magnitude $|V_{ref}|$ at angle $\theta$ measured from the start of the current sector ($0 \le \theta < 60°$), the volt-second balance is:

$$\vec{V}_{ref}T_s = \vec{V}_k T_1 + \vec{V}_{k+1}T_2 + \vec{V}_{0,7}T_0$$

Solving gives:

$$T_1 = \sqrt{3}\,T_s\frac{|V_{ref}|}{V_{dc}}\sin\!\left(\frac{\pi}{3}-\theta\right),\quad T_2 = \sqrt{3}\,T_s\frac{|V_{ref}|}{V_{dc}}\sin\theta,\quad T_0 = T_s - T_1 - T_2$$

The linear range requires $T_0 \ge 0$, which yields the inscribed-circle limit $|V_{ref}| \le V_{dc}/\sqrt{3}$.

#### Switching Sequence

The conventional **7-segment symmetric sequence** in sector I is $V_0 \to V_1 \to V_2 \to V_7 \to V_7 \to V_2 \to V_1 \to V_0$, with $T_0$ split equally between $V_0$ and $V_7$ (the *centered* distribution). Only one leg switches at each transition, and the pattern is symmetric about the middle of the period, which minimizes harmonic distortion.

In sector I, the duty ratios of the upper switches (with $T_0/2$ assigned to each zero vector) are:

$$d_a = \frac{T_1+T_2+T_0/2}{T_s},\quad d_b = \frac{T_2 + T_0/2}{T_s},\quad d_c = \frac{T_0/2}{T_s}$$

Other sectors follow by permutation. Alternative sequences:

| Sequence | Zero-vector use | Effect |
| --- | --- | --- |
| 7-segment (centered) | $V_0$ and $V_7$ equally | Lowest current ripple among standard schemes. Identical to min-max injection. |
| 5-segment (DPWM-like) | Only $V_0$ or only $V_7$ | Fewer switchings, about 1/3 lower switching loss, higher ripple. |
| Active-zero-state (AZSPWM) / near-state PWM | Replaces zero vectors with opposing active vectors | Lower common-mode voltage (peak reduced from $V_{dc}/2$ to $V_{dc}/6$), at the cost of reduced maximum voltage and higher ripple. |

#### Hysteresis, Delta Modulation, and Predictive Techniques

**Hysteresis current control.** A per-phase comparator switches when the current error exceeds a band $\pm h/2$.

- Advantages: very fast dynamic response, no modulator, robust to parameter variation.
- Disadvantages: variable switching frequency (depends on load inductance, back-EMF, and $V_{dc}$), broad noise spectrum, phase interaction in three-wire systems. Fixed-frequency variants exist (adaptive band, or a clocked "sampled hysteresis").

**Finite-Control-Set Model Predictive Control (FCS-MPC).** Uses a discrete-time load model to predict the current for each admissible switching state and picks the state that minimizes a cost function. For an RL load with back-EMF $e$, with forward-Euler discretization:

$$i(k+1) = \left(1 - \frac{R T_s}{L}\right)i(k) + \frac{T_s}{L}\left(v(k) - e(k)\right), \qquad J = \left\|i^*(k+1) - i(k+1)\right\|^2 + \lambda\,\Delta n_{sw}$$

- Evaluates 7 distinct voltage vectors (8 states, two of which are the same vector).
- Handles constraints (current limit, neutral-point balance, common-mode voltage) naturally.
- Produces a variable switching frequency and a spread spectrum. A one-step computation-delay compensation is normally required.

**Selective Harmonic Elimination (SHE).** Switching angles $\alpha_1 < \alpha_2 < \dots < \alpha_N < \pi/2$ are computed offline over a quarter-wave-symmetric two-level waveform. Fourier coefficients for odd $n$ are:

$$b_n = \frac{4V}{n\pi}\left[1 + 2\sum_{k=1}^{N}(-1)^k\cos(n\alpha_k)\right]$$

where $V$ is the level amplitude ($V = V_{dc}/2$ for a pole voltage). Setting the $n=1$ bracket to $\frac{\pi}{4}m_a$ and the brackets for chosen harmonics (e.g., $n = 5, 7$) to zero gives a nonlinear system with $N$ unknowns.

- Suitable at low switching-to-fundamental ratios (high-power drives, medium-voltage converters).
- Solutions exist only over limited ranges of $m_a$, may have multiple branches, and are stored as lookup tables.
- Triplen harmonics need not be eliminated in three-phase, three-wire systems.

**Randomized PWM.** Random variation of carrier frequency or pulse position spreads the tonal energy into a broadband spectrum. It reduces audible whine and peak conducted-EMI spectral lines, at the cost of a higher noise floor and less predictable current ripple.

### Multilevel Inverters

Multilevel inverters synthesize the output from several voltage levels, so each switching step is smaller.

| Topology | Levels per phase | Key features | Main issue |
| --- | --- | --- | --- |
| Neutral-Point-Clamped (NPC) | 3 (+$V_{dc}/2$, 0, $-V_{dc}/2$) | Devices block $V_{dc}/2$ each; clamping diodes. | Neutral-point (DC-link midpoint) voltage balancing. |
| T-type | 3 | Fewer conduction losses at low-to-medium voltage, common in PV and UPS. | Outer devices see full $V_{dc}$. |
| Flying capacitor | 3+ | No clamping diodes, redundant switching states. | Capacitor pre-charge and voltage balancing. |
| Cascaded H-bridge (CHB) | $2N+1$ for $N$ cells | Modular, high-quality waveform, no dv/dt stress on the motor. | Requires isolated DC sources per cell (transformer). |
| Modular Multilevel Converter (MMC) | Many | HVDC and high-voltage grid applications. | Complex control (circulating current, capacitor balancing). |

**Multilevel PWM.**

- **Level-shifted carriers** (in-phase disposition, phase opposition, alternate phase opposition) use $L-1$ vertically stacked carriers for $L$ levels.
- **Phase-shifted carriers** offset the carriers of $N$ cascaded cells by $T_c/(2N)$ or $180°/N$. With $N$ cells, the effective output frequency is $2N f_c$ for CHB, greatly reducing filter requirements.
- **Multilevel SVPWM** decomposes the space vector hexagon into more, smaller triangles and exploits redundant states for balancing.

### Practical Implementation

#### Digital PWM Generation

Microcontroller and DSP PWM peripherals (and FPGA modules) implement center-aligned (up-down) counters, which naturally realize a triangular carrier with a symmetric pulse.

- **Timer resolution.** With counter clock $f_{clk}$ and up-down counting, the period register value is $N_{max} = f_{clk}/(2f_{pwm})$. For $f_{clk} = 200$ MHz and $f_{pwm}=20$ kHz, $N_{max} = 5000$ counts (about 12.3 bits of duty resolution). Resolution falls as $f_{pwm}$ rises. High-resolution PWM units or FPGAs are used at high switching frequencies.
- **Update mode.** Compare registers are *shadowed* and updated at the counter peak or valley so that the pulse train never has a glitch mid-period. "Double update" (peak and valley) halves the control delay at the cost of computation.
- **Control delay.** A typical single-update digital current loop has about 1.5 samples of delay: one sample of computation delay plus half a sample of PWM zero-order-hold. This limits the achievable current-loop bandwidth (typically a fraction of $f_{sw}$).

#### Synchronized Current Sampling

Center-aligned PWM allows the current to be sampled at the counter's valley (or peak), in the middle of a zero-vector interval. At that instant the instantaneous current equals its *average* over the period (for a load with negligible ripple asymmetry), and it is minimally affected by switching noise. ADC triggering by the PWM timer is standard. Behavior depends on device timing and layout, so measure the switching-noise blanking on the real hardware.

#### Dead Time and Its Compensation

A **dead time** $t_d$ (both devices off) is inserted between complementary gate signals. Typical values are on the order of a microsecond for Si IGBTs and tens to hundreds of nanoseconds for SiC/GaN [Inference: depends on gate driver, device, and layout, and must be verified by measurement].

**Effect:** during dead time the leg voltage is determined by the *sign of the phase current* (the freewheeling diode conducts), not by the command. The average voltage error per leg is approximately:

$$\Delta v_{x} \approx -\,\mathrm{sgn}(i_x)\,\frac{t_d}{T_s}\,V_{dc}$$

(ignoring device turn-on/turn-off delays and forward drops, which add further terms).

This causes fundamental-voltage loss, current zero-crossing distortion, and 5th/7th-order voltage harmonics ($6k \pm 1$). In the rotating d-q frame these become **6th-harmonic torque ripple**.

**Compensation methods:**

- Feed-forward correction $\pm t_d V_{dc}/T_s$ based on the measured or estimated current polarity, with a smooth transition near zero crossing to avoid chatter.
- Adaptive or disturbance-observer-based correction in the current loop.
- Faster devices (SiC/GaN) that permit shorter dead time.

#### Minimum Pulse Width and Blanking

Very narrow pulses (below the gate-driver minimum on-time, or shorter than the current-sensor settling time) must be suppressed or extended. This is called **minimum pulse elimination** or pulse dropping. It is essential near the zero-crossing of duty (near $d = 0$ or $1$) in DPWM and in high-index operation.

#### Example: C Implementation of Min-Max SVPWM

**Example**

```c
#include <math.h>
#include <stdint.h>

#define SQRT3_2  0.8660254f

typedef struct { float a, b, c; } abc_f;
typedef struct { float alpha, beta; } ab_f;

/* Inverse Clarke: alpha-beta (volts) -> phase references (volts) */
static inline abc_f inv_clarke(ab_f v)
{
    abc_f o;
    o.a = v.alpha;
    o.b = -0.5f * v.alpha + SQRT3_2 * v.beta;
    o.c = -0.5f * v.alpha - SQRT3_2 * v.beta;
    return o;
}

static inline float clampf(float x, float lo, float hi)
{
    return (x < lo) ? lo : ((x > hi) ? hi : x);
}

/* Min-max injection (equivalent to centered SVPWM).
   v: phase reference voltages [V]; vdc: measured DC-link voltage [V]
   period_counts: timer period (counts of half-carrier for up-down mode)
   cmp: compare values for the three legs */
void svpwm_minmax(abc_f v, float vdc, uint16_t period_counts, uint16_t cmp[3])
{
    float vmax = fmaxf(v.a, fmaxf(v.b, v.c));
    float vmin = fminf(v.a, fminf(v.b, v.c));
    float v0   = -0.5f * (vmax + vmin);       /* zero-sequence injection */
    float k    = 1.0f / vdc;

    float d[3];
    d[0] = 0.5f + (v.a + v0) * k;              /* duty of upper switch */
    d[1] = 0.5f + (v.b + v0) * k;
    d[2] = 0.5f + (v.c + v0) * k;

    for (int i = 0; i < 3; ++i) {
        d[i]   = clampf(d[i], 0.0f, 1.0f);     /* saturate at overmodulation */
        cmp[i] = (uint16_t)(d[i] * (float)period_counts);
    }
}
```

Notes:

- The scheme uses the measured $V_{dc}$ in the denominator, so DC-link ripple is compensated (feed-forward).
- The mapping of "compare value" to on-time depends on the timer's output polarity and count direction. Verify with the target MCU's reference manual.
- A production implementation adds dead-time compensation, minimum-pulse handling, and a proper overmodulation strategy instead of simple clamping.

#### Example: Simulation of Carrier-Based PWM in Python

**Example**

```python
import numpy as np

Vdc, f1, fc = 600.0, 50.0, 1050.0        # mf = fc/f1 = 21 (odd, multiple of 3)
fs_sim  = 4_000_000                      # simulation rate [Hz]
cycles  = 10
t = np.arange(0, cycles / f1, 1 / fs_sim)

def triangle(t, f):
    x = (t * f) % 1.0
    return 4.0 * np.abs(x - 0.5) - 1.0   # unit triangle in [-1, 1]

def references(t, ma, inject=None):
    th = 2 * np.pi * f1 * t
    r = ma * np.stack([np.cos(th),
                       np.cos(th - 2 * np.pi / 3),
                       np.cos(th + 2 * np.pi / 3)])
    if inject == "third":                # 1/6 third-harmonic injection
        r = r - (ma / 6.0) * np.cos(3 * th)
    elif inject == "minmax":             # centered SVPWM equivalent
        r = r - 0.5 * (r.max(axis=0) + r.min(axis=0))
    return r

def pole_voltages(ref, carrier):
    return np.where(ref > carrier, 0.5, -0.5) * Vdc     # +/- Vdc/2

def spectrum(x):
    X = np.abs(np.fft.rfft(x)) / len(x) * 2
    f = np.fft.rfftfreq(len(x), 1 / fs_sim)
    return f, X

def metrics(x, hmax=100):
    f, X = spectrum(x)
    df = f[1]
    h = lambda n: X[int(round(n * f1 / df))]
    v1 = h(1)
    harm = np.array([h(n) for n in range(2, hmax + 1)])
    thd  = np.sqrt(np.sum(harm ** 2)) / v1
    wthd = np.sqrt(np.sum((harm / np.arange(2, hmax + 1)) ** 2)) / v1
    return v1, thd, wthd

carrier = triangle(t, fc)
for label, ma, inj in [("SPWM", 0.8, None),
                       ("SPWM + min-max", 0.8, "minmax"),
                       ("SPWM + min-max", 1.10, "minmax")]:
    ref = references(t, ma, inj)
    assert np.abs(ref).max() <= 1.0, "overmodulation"
    pole = pole_voltages(ref, carrier)
    vab = pole[0] - pole[1]                              # line-to-line
    v1, thd, wthd = metrics(vab)
    print(f"{label:16s} ma={ma:4.2f}  V_LL fundamental peak={v1:7.1f} V  "
          f"THD(<=100th)={thd*100:6.1f} %  WTHD={wthd*100:6.2f} %")
```

**Output**

The following values are analytical expectations for the fundamental. THD and WTHD values depend on $m_f$, the harmonic order limit, and the sampling resolution, so run the script to obtain them:

- `SPWM`, $m_a=0.8$: line-to-line fundamental peak $\approx \sqrt{3}\cdot 0.8\cdot 300 \approx 415.7$ V.
- `SPWM + min-max`, $m_a=0.8$: the **same** line-to-line fundamental ($\approx 415.7$ V), since zero-sequence injection does not change line-to-line voltage. Differences appear in the harmonic distribution.
- `SPWM + min-max`, $m_a=1.10$: fundamental peak $\approx \sqrt{3}\cdot 1.10\cdot 300 \approx 571.6$ V ($\approx 0.953\,V_{dc}$). Plain SPWM would be overmodulated at this index, so the assertion in the script passes only for the injected reference.

#### Example: DC-Link Voltage Headroom

**Example**

A 400 V (line-to-line RMS) motor is fed from a three-phase 400 V mains through a diode rectifier. The ideal no-load DC-link is approximately $\sqrt{2}\cdot 400 \approx 566$ V, with about 540 V typical under load ($1.35 \times 400$).

- With min-max/SVPWM the maximum linear line-to-line RMS is $V_{dc}/\sqrt{2}$: at 540 V this is about 382 V; at 566 V this is about 400 V.
- Consequently the drive cannot deliver the full rated 400 V at the motor terminals in linear modulation under load. Overmodulation or six-step (with more harmonics) is used to reach rated voltage, or the motor is operated slightly below its rated voltage. Losses in the inverter and cabling reduce the available voltage further.

#### Current Ripple Estimate

For a single half-bridge leg driving an inductor $L$ against a fixed midpoint (a single-phase approximation), the peak-to-peak ripple is:

$$\Delta I_{pp} = \frac{V_{dc}\,D(1-D)}{L f_{sw}}, \qquad \Delta I_{pp,max} = \frac{V_{dc}}{4 L f_{sw}} \quad (D = 0.5)$$

For $V_{dc} = 540$ V, $L = 2$ mH, $f_{sw} = 10$ kHz: $\Delta I_{pp,max} \approx 6.75$ A. In a three-phase drive with a star-connected load, each phase sees the phase voltage $v_{xn}$ rather than the pole voltage, so the exact ripple differs. Use this only as a first-order sizing estimate.

### Performance Metrics and Design Trade-offs

| Metric | Definition | Use |
| --- | --- | --- |
| Total Harmonic Distortion (THD) | $\sqrt{\sum_{h\ge2} V_h^2}/V_1$ | Overall waveform quality, but insensitive to load filtering. |
| Weighted THD (WTHD) | $\sqrt{\sum_{h\ge2} (V_h/h)^2}/V_1$ | Approximates current distortion for an inductive load. |
| Harmonic Distortion Factor (HDF) of current ripple | RMS ripple / rated current | Directly related to motor losses and torque ripple. |
| Voltage utilization | Fundamental / six-step fundamental | Reflects DC-link usage. |
| Efficiency | Output power / input power | Includes conduction, switching, gate-drive, and magnetic losses. |

**Switching frequency trade-offs:**

| Higher $f_{sw}$ | Lower $f_{sw}$ |
| --- | --- |
| Lower current ripple, smaller filters, faster current loop | Lower switching loss, cooler devices |
| Higher switching loss and thermal stress | Larger ripple, more audible noise (below about 16 kHz) |
| Greater EMI and bearing-current risk | Better EMI margin, longer cable tolerance |
| Dead-time and minimum-pulse effects proportionally larger | Lower control bandwidth ceiling |

**Loss approximation.** Conduction loss for an IGBT is roughly $V_{CE0}I + r_{ce}I^2$, and for a MOSFET $R_{DS(on)}I^2$. A common first-order switching-loss model, assuming linear scaling of datasheet switching energies with voltage and current, for a sinusoidal current of peak $\hat{I}$ is:

$$P_{sw} \approx \frac{1}{\pi}\,f_{sw}\,(E_{on}+E_{off})_{ref}\,\frac{V_{dc}}{V_{ref}}\,\frac{\hat{I}}{I_{ref}}$$

This is per device, with $(E_{on}+E_{off})_{ref}$ taken from the datasheet at reference voltage and current. Real losses depend on gate resistance, temperature, and diode recovery, so use manufacturer simulation tools for design work.

**DC-link capacitor.** The capacitor supplies the high-frequency (switching) current. For continuous modulation (SPWM/SVM-like) the RMS capacitor current is approximated in the literature by:

$$I_{C,rms} \approx I_{ph,rms}\sqrt{2M\left[\frac{\sqrt{3}}{4\pi} + \cos^2\varphi\left(\frac{\sqrt{3}}{\pi} - \frac{9M}{16}\right)\right]}$$

where $M$ is the modulation index (relative to $V_{dc}/2$) and $\varphi$ the load power-factor angle. This is a standard first-order result for ideal conditions; verify with simulation for a specific design. Film capacitors are commonly chosen for long life and ripple-current capability, while electrolytic capacitors have a limited lifetime that is strongly temperature dependent.

### EMC, Common-Mode Voltage, and Motor Interaction

**Common-mode voltage (CMV).** From the table of switching states, the CMV $v_{cm}=(v_{a0}+v_{b0}+v_{c0})/3$ jumps by $\pm V_{dc}/3$ at each single-leg commutation, and reaches $\pm V_{dc}/2$ when a zero vector is applied. This drives:

- **Bearing currents** through the parasitic capacitance between windings, rotor, and frame (leading to electrical discharge machining (EDM) damage of bearings over time).
- **Leakage currents** to earth, which can trip residual-current devices.
- **Conducted and radiated EMI** in the 150 kHz to 30 MHz range.

**Mitigation techniques:**

- PWM strategies that avoid zero vectors (AZSPWM, near-state PWM, remote-state PWM).
- Common-mode chokes, dv/dt filters, sine filters, and shielded motor cables with proper 360° terminations.
- Insulated bearings or shaft grounding rings.
- Slower gate drive (a trade-off against switching loss).

**dv/dt and reflected wave.** Fast edges (particularly with SiC/GaN) traveling on long motor cables reflect at the motor terminals. Terminal overvoltage may reach up to twice the DC-link voltage when the cable length exceeds a critical value related to the rise time. Insulation stress and premature winding failure result. Output dv/dt filters or sine filters are used for long cable runs, and inverter-duty motors have reinforced insulation. Verify with the motor manufacturer's specification.

**Standards (context):** IEC 61800-3 (EMC for adjustable-speed drives), IEC 61800-5-1 (electrical, thermal, and energy safety), IEC 61800-5-2 (functional safety, including Safe Torque Off), and IEC 61800-9 (energy efficiency classification of drive systems).

### Thermal Management and Reliability

- **Junction temperature estimation.** Thermal networks (Foster or Cauer models) with real-time loss calculation estimate junction temperature $T_j = T_{hs} + \sum P\,Z_{th}$, enabling derating before thermal limits are reached.
- **Failure mechanisms.** Power cycling causes bond-wire lift-off and solder fatigue. Elevated temperature ages capacitors. Gate-oxide degradation matters for SiC MOSFETs.
- **Protection.** Desaturation detection ($V_{CE}$ monitoring), overcurrent shunts, short-circuit soft turn-off, active Miller clamps, undervoltage lockout, overtemperature, and DC-link overvoltage protection (with braking chopper for regenerative energy).

### Industry 4.0 Integration

- **Smart drive as a network node.** Drives exchange setpoints and diagnostics over EtherCAT (commonly with the CiA 402 drive profile), PROFINET (PROFIdrive), CANopen, or Ethernet/IP. Real-time cyclic data carries commands (torque, velocity, position) and feedback (actual current, DC-link voltage, temperature, fault codes).
- **Condition monitoring and predictive maintenance.** Measured quantities available inside the inverter (on-state voltage, gate-drive timing, capacitor ripple, thermal impedance drift) feed edge or cloud analytics that estimate remaining useful life. The reliability of such estimators must be validated per device and application.
- **Digital twin and testing.** Models range from switching-level (device-accurate, small time step), through averaged models (fast, for system studies), to Hardware-in-the-Loop (HIL) with FPGA-based real-time solvers, which allow controller firmware validation against a virtual inverter and motor.
- **Functional safety and cybersecurity.** STO removes gate-drive energy via a redundant hardware path independent of software. Drive parameters (limits, dead time, PWM settings) are safety- and security-relevant, so authenticated firmware, access control, and network segmentation are treated according to IEC 62443 principles.
- **Energy efficiency.** Drive selection and control (switching frequency, DPWM, flux optimization) contribute to system efficiency, categorized by IEC 61800-9.

### Grid-Connected Inverters (Brief)

For PV, storage, and EV chargers, the inverter is connected to the grid through an L or LCL filter:

- **Grid-following control:** a Phase-Locked Loop (PLL) estimates grid angle, and a current controller (in the synchronous d-q frame with PI, or in the stationary frame with Proportional-Resonant (PR) control) injects power.
- **Grid-forming control:** the inverter establishes voltage and frequency (droop, virtual synchronous machine), essential for islanded microgrids.
- **LCL filter resonance** (ignoring grid impedance) at:

$$f_{res}=\frac{1}{2\pi}\sqrt{\frac{L_1+L_2}{L_1L_2C_f}}$$

requires passive or active damping. The modulator (SPWM/SVPWM) is the same as in motor drives, but the harmonic limits come from grid codes such as IEEE 1547 and IEC 61000-3-2/-12 (verify the applicable edition and region).

### Comparison of Major PWM Techniques

| Technique | Max linear $m_a$ | Switching loss | Current ripple | Implementation complexity | Typical use |
| --- | --- | --- | --- | --- | --- |
| SPWM | 1.0 | Baseline | Baseline | Very low | Simple drives, UPS |
| SPWM + THI | 1.155 | Baseline | Slightly lower than SPWM | Low | General drives |
| Centered SVPWM (min-max) | 1.155 | Baseline | Lowest of standard schemes | Low to medium | Servo, high-performance drives |
| DPWM (various) | 1.155 | About 1/3 lower or more | Higher in some intervals | Medium | High-power, thermally limited, high $f_{sw}$ |
| AZSPWM / near-state | Reduced | Higher | Higher | Medium | CMV-sensitive applications |
| SHE | Depends on solution | Very low ($f_{sw}/f_1$ small) | Load-filter dependent | High (offline solution, lookup) | Medium-voltage, high-power |
| Hysteresis | Full | Variable | Bounded by band | Low | Fast current control, fault-tolerant |
| FCS-MPC | Full | Variable | Controllable via cost function | High (computation) | Research, constraint-heavy control |
| Random PWM | Same as base | Same as base | Similar | Low to medium | Acoustic/EMI spreading |

### Common Pitfalls and Troubleshooting

- **Shoot-through** from insufficient dead time or gate-driver ringing: check gate waveforms, Miller-induced turn-on, and driver propagation delay mismatch.
- **Current-loop instability** at high bandwidth: caused by unmodeled delay (about 1.5 $T_s$), unfiltered sensor noise, or wrong ADC sampling instant.
- **Distorted currents near zero crossing**: uncompensated dead time or an unstable polarity detector.
- **DC-link ripple coupling** into the current loop: use $V_{dc}$ feed-forward in the modulator.
- **Unexpected torque ripple at 6× fundamental** (in d-q): dead-time, current-sensor gain and offset errors, or inverter nonlinearity.
- **Neutral-point drift** in three-level inverters: use redundant vectors or zero-sequence injection for balancing.
- **EMI failures**: check layout inductance, dv/dt, cable shielding, common-mode filter placement, and PWM strategy CMV.

**Conclusion**

The inverter, driven by an appropriate PWM strategy, is the bridge between the digital control layer of a CPS and the physical energy flow of motors, grids, and loads. The two-level three-phase VSI synthesizes any voltage vector within the hexagon by time-averaging switching states. Carrier-based PWM with zero-sequence injection and space vector PWM are equivalent in the linear range and deliver about 90.7% of the six-step voltage. Design choices among SPWM, SVPWM, DPWM, SHE, and predictive methods trade off harmonics, switching loss, common-mode voltage, computational cost, and EMI. Practical performance depends equally on digital implementation details (timer resolution, synchronized sampling, dead-time handling, control delay), on semiconductor technology, and on integration with the plant's industrial network, safety, and diagnostic infrastructure.

**Related Topics**

- Field-Oriented Control (FOC) and Direct Torque Control (DTC) for AC machines
- Permanent Magnet Synchronous Motor (PMSM) and induction motor modeling in the d-q frame
- Sensorless control and observers (back-EMF, high-frequency injection)
- Gate driver design, isolation, and protection
- Wide-bandgap (SiC/GaN) inverter design and layout
- Multilevel inverter balancing strategies (NPC neutral point, flying capacitor)
- Modular Multilevel Converters and HVDC
- Grid-following and grid-forming inverter control, PLL design
- LCL filter design and active damping
- EMC filtering and common-mode current mitigation
- Thermal modeling and power-cycling reliability
- Condition monitoring and predictive maintenance for power converters
- Real-time simulation and Hardware-in-the-Loop (HIL) testing
- Functional safety for drives (STO, SS1, SLS) per IEC 61800-5-2
- Industrial fieldbus integration (EtherCAT CiA 402, PROFIdrive, OPC UA)