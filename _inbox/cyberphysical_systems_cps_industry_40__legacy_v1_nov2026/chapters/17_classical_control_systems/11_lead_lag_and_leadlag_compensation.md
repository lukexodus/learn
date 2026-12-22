## Lead, Lag, and Lead-Lag Compensation


### Overview

A **compensator** is a dynamic element added to a feedback loop to reshape its open-loop frequency response or root locus so that the closed loop meets specifications on transient response, steady-state accuracy, and robustness. Unlike a pure gain adjustment, a compensator adds poles and zeros that move the loop's phase and magnitude where they are needed.

Three classical first-order compensators are covered:

| Compensator | Primary effect | Typical use |
| --- | --- | --- |
| Lead | Adds positive phase near crossover; raises bandwidth | Improve phase margin, speed up transient response |
| Lag | Boosts low-frequency gain; leaves crossover phase nearly unchanged | Reduce steady-state error |
| Lead-Lag | Combines both | Improve transient response and steady-state accuracy simultaneously |

**Relevance to Cyber-Physical Systems and Industry 4.0:** Servo drives, motion-control axes, robotic joints, active vibration suppression, power-converter loops, and thermal loops commonly use lead, lag, or lead-lag elements, often implemented as digital filters in PLCs, drives, or embedded controllers. A PID controller is itself a special case: the PD part behaves as a lead element and the PI part as a lag element. Specific vendor implementations vary [Unverified].

### Preliminaries

#### Specifications Addressed

- **Steady-state error:** Governed by the static error constants. For a unity-feedback loop with open-loop transfer function $L(s)$:

$$K_p=\lim_{s\to0}L(s),\qquad K_v=\lim_{s\to0}sL(s),\qquad K_a=\lim_{s\to0}s^2L(s)$$

- **Transient response:** Related to damping ratio $\zeta$, natural frequency $\omega_n$, and (in the frequency domain) phase margin $\mathrm{PM}$ and gain crossover frequency $\omega_c$.
- **Robustness:** Gain margin $\mathrm{GM}$, phase margin, and peak sensitivity.

A commonly used second-order rule of thumb relates phase margin and damping ratio [Inference: accurate for the standard second-order prototype, only approximate for other loops]:

$$\zeta\approx\frac{\mathrm{PM}}{100}\quad(\text{for }\mathrm{PM}\text{ in degrees, roughly }\mathrm{PM}\le 60^\circ)$$

and the percent overshoot for the standard second-order system is

$$\%\mathrm{OS}=100\,\exp\!\left(\frac{-\pi\zeta}{\sqrt{1-\zeta^2}}\right)$$

#### Standard Compensator Form

Both lead and lag compensators share the first-order structure:

$$C(s)=K_c\,\frac{s+z}{s+p}\qquad\text{(pole-zero form)}$$

or, in time-constant (Bode) form:

$$C(s)=K_c\,\alpha\,\frac{Ts+1}{\alpha Ts+1}\quad\text{(lead, } \alpha<1\text{)},\qquad C(s)=K_c\,\frac{Ts+1}{\beta Ts+1}\quad\text{(lag, } \beta>1\text{)}$$

Conventions for the parameterization differ between textbooks (for example, Ogata uses $\alpha<1$ with $\alpha$ multiplying the DC gain, while other texts use $a>1$). Always check which convention a source uses before substituting numbers.

### Lead Compensation

#### Transfer Function

Using the convention of a lead ratio $a>1$ (zero closer to the origin than the pole):

$$C_{\text{lead}}(s)=K_c\,\frac{1+aTs}{1+Ts}=K_c\,a\,\frac{s+\frac{1}{aT}}{s+\frac{1}{T}},\qquad a>1$$

- Zero at $s=-\dfrac{1}{aT}$, pole at $s=-\dfrac{1}{T}$, and the zero lies to the right of the pole.
- DC gain: $K_c$. High-frequency gain: $K_c\,a$.

#### Frequency Response and Maximum Phase Lead

The phase contributed by the compensator is

$$\phi(\omega)=\arctan(aT\omega)-\arctan(T\omega)$$

The maximum phase lead occurs at the geometric mean of the corner frequencies:

$$\omega_m=\frac{1}{T\sqrt{a}}$$

with

$$\phi_m=\arcsin\!\left(\frac{a-1}{a+1}\right),\qquad a=\frac{1+\sin\phi_m}{1-\sin\phi_m}$$

The compensator gain magnitude at $\omega_m$ is

$$|C_{\text{lead}}(j\omega_m)|=K_c\sqrt{a}$$

| Lead ratio $a$ | Maximum phase lead $\phi_m$ |
| --- | --- |
| 2 | $19.5^\circ$ |
| 3 | $30.0^\circ$ |
| 4 | $36.9^\circ$ |
| 5 | $41.8^\circ$ |
| 10 | $54.9^\circ$ |
| 15 | $61.0^\circ$ |
| 20 | $64.8^\circ$ |

A single stage is usually limited to roughly $60^\circ$ of lead in practice, because large $a$ amplifies high-frequency noise by the factor $a$ and may saturate actuators [Inference: practical rule of thumb]. When more phase is needed, use two cascaded lead stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Lead Compensator Bode Sketch</title>
<text x="320" y="24" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Lead Compensator Bode Sketch</text>
<line x1="70" y1="50" x2="70" y2="170" />
<line x1="70" y1="170" x2="600" y2="170" />
<text x="42" y="60" font-size="12" fill="currentColor" stroke="none">|C| dB</text>
<path d="M70,150 L230,150 L400,80 L600,80" stroke-width="2.5" />
<line x1="230" y1="170" x2="230" y2="150" stroke-dasharray="3 3" />
<line x1="400" y1="170" x2="400" y2="80" stroke-dasharray="3 3" />
<text x="230" y="186" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">1/(aT)</text>
<text x="400" y="186" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">1/T</text>
<text x="150" y="140" font-size="11" fill="currentColor" stroke="none">20log(Kc)</text>
<text x="470" y="70" font-size="11" fill="currentColor" stroke="none">20log(a·Kc)</text>
<line x1="70" y1="230" x2="70" y2="370" />
<line x1="70" y1="370" x2="600" y2="370" />
<text x="38" y="244" font-size="12" fill="currentColor" stroke="none">phase</text>
<path d="M70,370 C150,370 200,365 230,350 C270,320 300,270 315,262 C330,270 360,320 400,350 C440,365 500,370 600,370" stroke-width="2.5" />
<line x1="315" y1="262" x2="315" y2="370" stroke-dasharray="3 3" />
<text x="315" y="388" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">ωm = 1/(T√a)</text>
<text x="330" y="255" font-size="12" fill="currentColor" stroke="none">φm</text>
</svg>

#### Effects of Lead Compensation

- **Phase margin increases** near the new crossover, improving damping and reducing overshoot.
- **Bandwidth and crossover frequency increase**, giving faster rise and settling times.
- **High-frequency gain increases** by the factor $a$, which increases noise sensitivity and control effort.
- **Steady-state error** is not improved by itself (DC gain is unchanged unless $K_c$ is raised to restore it).
- **Root locus view:** The lead zero attracts branches to the left, moving the dominant closed-loop poles into a more damped, faster region.

#### Frequency-Response Design Procedure (Bode Method)

1. Set $K_c$ to satisfy the steady-state error requirement (for example, the required $K_v$).
2. Plot the Bode diagram of $K_cG(s)$ and measure the uncompensated phase margin $\mathrm{PM}_0$.
3. Compute the required additional phase:

$$\phi_m=\mathrm{PM}_{\text{desired}}-\mathrm{PM}_0+\epsilon$$

where $\epsilon$ (commonly $5^\circ$ to $12^\circ$) compensates for the shift of the gain crossover frequency to a higher value [Inference: heuristic safety margin].

4. Compute $a=\dfrac{1+\sin\phi_m}{1-\sin\phi_m}$.
5. Because the compensator adds $10\log_{10}a$ dB at $\omega_m$, find the frequency where the uncompensated magnitude is $-10\log_{10}a$ dB. Select this as the new crossover and set $\omega_m$ equal to it.
6. Compute $T=\dfrac{1}{\omega_m\sqrt{a}}$.
7. Check phase margin, gain margin, and bandwidth. Iterate if the specifications are not met.

#### Root-Locus Design Procedure

1. Translate the transient specifications into a desired dominant pole location $s_d=-\zeta\omega_n\pm j\omega_n\sqrt{1-\zeta^2}$.
2. Compute the angle deficiency $\theta$ at $s_d$:

$$\theta=180^\circ-\angle L(s_d)$$

3. Place the lead zero and pole so that the compensator contributes $+\theta$ at $s_d$. A common geometric construction draws lines from $s_d$ so that the angle between them equals $\theta$ and the bisector is chosen between the horizontal line and the line to the origin.
4. Select $K_c$ using the magnitude condition $|C(s_d)L(s_d)|=1$.
5. Check the static error constants and the remaining closed-loop poles.

#### Worked Example: Lead Design for a Servo Plant

**Example**

Plant (type-1 position servo): $G(s)=\dfrac{4}{s(s+2)}$ with unity feedback. Requirements: $K_v\ge 20\ \text{s}^{-1}$ and $\mathrm{PM}\ge 50^\circ$.

*Step 1: Gain.* $K_v=\lim_{s\to0}sK_cG(s)=K_c\cdot\dfrac{4}{2}=2K_c$. To get $K_v=20$, $K_c=10$.

*Step 2: Uncompensated phase margin.* With $K_cG(s)=\dfrac{40}{s(s+2)}$, the crossover satisfies $|K_cG(j\omega)|=1$:

$$\frac{40}{\omega\sqrt{\omega^2+4}}=1\ \Rightarrow\ \omega^4+4\omega^2-1600=0\ \Rightarrow\ \omega_{c0}\approx 6.17\ \text{rad/s}$$

The phase at this frequency is $-90^\circ-\arctan(\omega_{c0}/2)=-90^\circ-72.0^\circ=-162.0^\circ$, so $\mathrm{PM}_0\approx 18.0^\circ$.

*Step 3: Required lead.* $\phi_m=50^\circ-18^\circ+10^\circ=42^\circ$ (including $\epsilon=10^\circ$).

*Step 4: Lead ratio.* $a=\dfrac{1+\sin42^\circ}{1-\sin42^\circ}=\dfrac{1.669}{0.331}\approx5.04$.

*Step 5: New crossover.* The compensator adds $10\log_{10}5.04\approx7.0$ dB at $\omega_m$, so find $\omega$ where $|K_cG(j\omega)|=-7.0$ dB, i.e. $0.447$:

$$\frac{40}{\omega\sqrt{\omega^2+4}}=\frac{1}{\sqrt{5.04}}=0.4454\ \Rightarrow\ \omega^2\sqrt{1+4/\omega^2}\approx 89.8$$

Solving $\omega^4+4\omega^2-8064=0$ gives $\omega\approx 9.4\ \text{rad/s}$. Take $\omega_m=9.4\ \text{rad/s}$.

*Step 6: Time constant.* $T=\dfrac{1}{9.4\sqrt{5.04}}=\dfrac{1}{21.1}=0.0474\ \text{s}$, so the zero is at $1/(aT)=4.19\ \text{rad/s}$ and the pole at $1/T=21.1\ \text{rad/s}$.

*Result:*

$$C(s)=10\,\frac{1+0.239s}{1+0.0474s}$$

*Check:* At $\omega=9.4$, the plant phase is $-90^\circ-\arctan(4.7)=-90^\circ-78.0^\circ=-168.0^\circ$, and the compensator adds approximately $+42^\circ$, giving $\mathrm{PM}\approx 54^\circ$. The DC gain of the compensator is $K_c=10$ (a high-frequency gain of $10a\approx 50$), so $K_v=20$ is retained. All values are hand-computed and rounded, and verification in software is recommended.

### Lag Compensation

#### Transfer Function

Lag compensator with ratio $\beta>1$ (pole closer to the origin than the zero):

$$C_{\text{lag}}(s)=K_c\,\frac{1+Ts}{1+\beta Ts}=\frac{K_c}{\beta}\,\frac{s+\frac{1}{T}}{s+\frac{1}{\beta T}},\qquad \beta>1$$

- Zero at $s=-\dfrac{1}{T}$, pole at $s=-\dfrac{1}{\beta T}$, and the pole lies closer to the origin.
- DC gain: $K_c$. High-frequency gain: $K_c/\beta$. If the compensator is written with unit DC gain, then the loop DC gain can be raised by $\beta$ relative to a design that keeps the crossover unchanged.

The phase of a lag compensator is negative:

$$\phi(\omega)=\arctan(T\omega)-\arctan(\beta T\omega)\le0$$

with maximum phase lag magnitude $\arcsin\!\left(\dfrac{\beta-1}{\beta+1}\right)$ at $\omega=\dfrac{1}{T\sqrt{\beta}}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Lag Compensator Bode Sketch</title>
<text x="320" y="24" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Lag Compensator Bode Sketch</text>
<line x1="70" y1="50" x2="70" y2="170" />
<line x1="70" y1="170" x2="600" y2="170" />
<text x="42" y="60" font-size="12" fill="currentColor" stroke="none">|C| dB</text>
<path d="M70,70 L230,70 L400,140 L600,140" stroke-width="2.5" />
<line x1="230" y1="170" x2="230" y2="70" stroke-dasharray="3 3" />
<line x1="400" y1="170" x2="400" y2="140" stroke-dasharray="3 3" />
<text x="230" y="186" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">1/(βT)</text>
<text x="400" y="186" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">1/T</text>
<text x="100" y="62" font-size="11" fill="currentColor" stroke="none">20log(Kc)</text>
<text x="470" y="132" font-size="11" fill="currentColor" stroke="none">20log(Kc/β)</text>
<line x1="70" y1="230" x2="70" y2="370" />
<line x1="70" y1="230" x2="600" y2="230" />
<text x="38" y="244" font-size="12" fill="currentColor" stroke="none">phase</text>
<path d="M70,230 C150,230 200,235 230,250 C270,280 300,332 315,340 C330,332 360,280 400,250 C440,235 500,230 600,230" stroke-width="2.5" />
<line x1="315" y1="230" x2="315" y2="340" stroke-dasharray="3 3" />
<text x="315" y="362" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">ωm = 1/(T√β)</text>
</svg>

#### Effects of Lag Compensation

- **Increases low-frequency loop gain** by approximately $\beta$ (when the compensator is designed to leave the high-frequency gain at the original level), which reduces steady-state error by the same factor.
- **Leaves the crossover region nearly unchanged** when the corner frequencies are placed well below the crossover frequency.
- **Reduces the high-frequency gain** relative to DC, which can allow a higher overall loop gain for the same crossover frequency.
- **Adds phase lag** that must be kept small at crossover, typically by placing the zero corner at least a decade below the new crossover (leaving roughly $5^\circ$ lag or less) [Inference: rule of thumb].
- **Slows the closed-loop response:** The slow pole-zero pair near the origin produces a long-tail "creep" component in the step response. This is the usual cost of lag compensation.
- **Root locus view:** The pole and zero are placed close together near the origin, so the dominant root locus branches are barely affected, but the static error constant increases by approximately the ratio of zero to pole magnitude.

#### Frequency-Response Design Procedure (Bode Method)

1. Choose $K_c$ to meet the steady-state requirement, so that the compensated loop satisfies the error constant specification, using $\beta$ as the DC boost.
2. Plot the Bode diagram of the gain-adjusted plant and find the frequency $\omega_{c,new}$ where the phase equals $-180^\circ+\mathrm{PM}_{\text{desired}}+\epsilon$, with $\epsilon$ of about $5^\circ$ to $12^\circ$ to account for the lag compensator's remaining phase contribution.
3. Read the magnitude of the gain-adjusted plant at $\omega_{c,new}$ (in dB). To place the crossover there, the compensator must attenuate by that amount at high frequency:

$$20\log_{10}\beta=\left|G_{dB}(\omega_{c,new})\right|$$

4. Place the zero corner one decade below the new crossover: $\dfrac{1}{T}=\dfrac{\omega_{c,new}}{10}$.
5. Place the pole corner at $\dfrac{1}{\beta T}$.
6. Verify phase margin, gain margin, and the steady-state error constant. Iterate as needed.

#### Worked Example: Lag Design for a Type-1 Plant

**Example**

Plant: $G(s)=\dfrac{K}{s(s+1)(0.2s+1)}$ with unity feedback. Requirements: $K_v=10\ \text{s}^{-1}$ and $\mathrm{PM}\ge 40^\circ$.

*Step 1: Gain.* $K_v=K=10$ so $K=10$.

*Step 2: Find the frequency at which the phase is $-180^\circ+40^\circ+\epsilon$.* Take $\epsilon=5^\circ$ for a target of $-135^\circ$. The phase is $-90^\circ-\arctan\omega-\arctan(0.2\omega)$. Setting this equal to $-135^\circ$ requires $\arctan\omega+\arctan(0.2\omega)=45^\circ$. At $\omega=0.7$: $\arctan(0.7)=35.0^\circ$ and $\arctan(0.14)=8.0^\circ$, sum $43.0^\circ$. At $\omega=0.75$: $36.9^\circ+8.5^\circ=45.4^\circ$. Therefore $\omega_{c,new}\approx 0.74\ \text{rad/s}$.

*Step 3: Magnitude at that frequency.*

$$|G(j0.74)|=\frac{10}{0.74\sqrt{1+0.74^2}\sqrt{1+(0.148)^2}}=\frac{10}{0.74\times1.244\times1.011}=10.75\ \ (\approx 20.6\ \text{dB})$$

So $\beta=10.75\approx 11$.

*Step 4: Zero corner.* $\dfrac{1}{T}=\dfrac{0.74}{10}=0.074\ \text{rad/s}$, so $T=13.5\ \text{s}$.

*Step 5: Pole corner.* $\dfrac{1}{\beta T}=\dfrac{0.074}{11}=0.0067\ \text{rad/s}$.

*Result:*

$$C(s)=\frac{1+13.5s}{1+148.5s}$$

with the gain $K=10$ retained in the plant gain. *Check:* At the new crossover the compensator contributes $\arctan(0.74\cdot13.5)-\arctan(0.74\cdot148.5)=84.3^\circ-89.5^\circ=-5.2^\circ$, consistent with the allowance $\epsilon=5^\circ$. The expected phase margin is therefore about $40^\circ$. These are hand-computed approximate values. The closed-loop step response will be slow due to the compensator pole at $0.0067\ \text{rad/s}$ (a time constant of roughly 150 s) [Inference: slow tail expected from the compensator pole-zero pair].

### Lead-Lag Compensation

#### Transfer Function

A lead-lag compensator cascades a lag section and a lead section so that both transient and steady-state requirements are addressed:

$$C_{\text{LL}}(s)=K_c\left(\frac{1+aT_1s}{1+T_1s}\right)\left(\frac{1+T_2s}{1+\beta T_2s}\right),\qquad a>1,\ \beta>1$$

The lead section (with ratio $a$) shapes the phase near crossover. The lag section (with ratio $\beta$) raises the low-frequency gain. A frequently used special case, when the same ratio is applied to each ($a=\beta$ with a single-structure design), allows the combined network to be built from a single passive circuit. In that case the product of lag and lead DC gains is $K_c$ and the high-frequency gain returns to $K_c$ [Inference: applies to the single-network realization with the constraint noted].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Lead-Lag Compensator Magnitude Sketch</title>
<text x="320" y="24" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Lead-Lag Compensator Magnitude Sketch</text>
<line x1="70" y1="50" x2="70" y2="210" />
<line x1="70" y1="150" x2="600" y2="150" />
<text x="38" y="64" font-size="12" fill="currentColor" stroke="none">|C| dB</text>
<path d="M70,90 L150,90 L230,150 L420,150 L500,100 L600,100" stroke-width="2.5" />
<text x="150" y="230" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">lag section</text>
<text x="460" y="230" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">lead section</text>
<text x="100" y="80" font-size="11" fill="currentColor" stroke="none">DC boost</text>
<text x="520" y="90" font-size="11" fill="currentColor" stroke="none">HF boost</text>
</svg>

#### Design Procedure

1. Set the overall gain from the steady-state error specification.
2. Design the **lead section first** to achieve the required phase margin and crossover frequency, using the gain-adjusted plant to find the required $\phi_m$.
3. Design the **lag section** to supply the remaining static gain increase $\beta$, with its zero placed well below the new crossover (about a decade below) so the lag's phase penalty at crossover is small.
4. Check the combined response: confirm phase margin, gain margin, bandwidth, and error constants.
5. Iterate, adjusting $\epsilon$ and the corner placement as needed.

The ordering lead then lag is a common convention. The reverse ordering (lag first) is possible and produces the same transfer function because the product is commutative, but the design reasoning differs.

#### Worked Example: Lead-Lag Design

**Example**

Plant: $G(s)=\dfrac{1}{s(s+1)(s+5)}$ with unity feedback. Requirements: $K_v=50\ \text{s}^{-1}$, $\mathrm{PM}\ge45^\circ$.

*Step 1: Gain.* $K_v=K_c/5$, so a loop gain of $K_c=250$ gives $K_v=50$, but raising the gain to this level makes the loop unstable on its own (the gain margin of $G(s)$ is only about 30 at $K_c=30$ [Inference: computed from $\omega_{180}=\sqrt5$ rad/s]). Therefore, the lead-lag approach assigns a moderate gain $K_c=25$ to the lead section and obtains the remaining factor of 10 as the lag boost $\beta=10$.

*Step 2: Lead design at the moderate gain.* With $K=25$, the open-loop transfer function $\dfrac{25}{s(s+1)(s+5)}$ has a gain crossover near $\omega\approx 2.2\ \text{rad/s}$ and phase $-90^\circ-\arctan(2.2)-\arctan(0.44)=-90^\circ-65.6^\circ-23.7^\circ=-179.3^\circ$, so $\mathrm{PM}_0\approx 1^\circ$ [Inference: values approximate]. Required lead: $\phi_m=45^\circ-1^\circ+10^\circ=54^\circ$, giving $a=\dfrac{1+\sin54^\circ}{1-\sin54^\circ}=\dfrac{1.809}{0.191}\approx9.5$.

*Step 3: Lead placement.* The lead adds $10\log_{10}9.5=9.8$ dB at $\omega_m$. Choose $\omega_m$ at the frequency where the uncompensated magnitude is $-9.8$ dB (about $0.32$), which for this plant is near $\omega\approx3.1\ \text{rad/s}$ [Inference: approximate by Bode reading; verify numerically]. Then $T_1=\dfrac{1}{3.1\sqrt{9.5}}=0.105\ \text{s}$, giving lead zero near $3.1/\sqrt{9.5}=1.0$ rad/s and lead pole near $3.1\sqrt{9.5}=9.5$ rad/s.

*Step 4: Lag section.* With $\beta=10$, place the lag zero a decade below the crossover: $1/T_2=0.31\ \text{rad/s}$, so $T_2=3.2\ \text{s}$, and the lag pole at $1/(\beta T_2)=0.031\ \text{rad/s}$.

*Result (approximate):*

$$C_{\text{LL}}(s)=\left(\frac{1+1.0s}{1+0.105s}\right)\left(\frac{1+3.2s}{1+32s}\right)$$

with a compensator-adjusted gain consistent with $K_v=50$. This example is illustrative, and the numbers must be verified with a numerical tool such as MATLAB, Python Control, or Octave, because reading the Bode plot by hand introduces significant error for a high-order design [Unverified: final margins not computed here].

### Comparison of Compensators

| Property | Lead | Lag | Lead-Lag |
| --- | --- | --- | --- |
| Pole/zero order | Zero closer to origin than pole... no: zero left of pole origin-side (zero nearer origin) | Pole nearer origin than zero | Both |
| Phase at crossover | Positive | Slightly negative | Net positive |
| Bandwidth | Increases | Roughly unchanged (or decreases) | Increases |
| Steady-state error | Unchanged | Decreases | Decreases |
| High-frequency noise | Amplified | Slightly attenuated | Amplified (lead part) |
| Transient speed | Faster | Slower tail | Faster, with a slow tail |
| PID analogue | PD (with filter) | PI | PID |
| Design focus | Phase margin | Low-frequency gain | Both |

The first row of the table above is better stated plainly: for a lead compensator the zero is nearer the origin than the pole, for a lag compensator the pole is nearer the origin than the zero, and a lead-lag contains one pair of each.

**Equivalence to PID:**

- Ideal PD: $K_p(1+T_ds)$ corresponds to a lead network with the pole moved to infinity. The practical version $K_p\dfrac{1+T_ds}{1+T_ds/N}$ is a lead compensator with $a=N$.
- Ideal PI: $K_p\dfrac{1+T_is}{T_is}$ corresponds to a lag network with the pole at the origin ($\beta\to\infty$).

### Digital Implementation

#### Discretization

For a sampling period $T_s$, a continuous compensator $C(s)$ is commonly discretized by the **Tustin (bilinear) transform**:

$$s\leftarrow\frac{2}{T_s}\,\frac{1-z^{-1}}{1+z^{-1}}$$

For the lead network $C(s)=K_c\dfrac{1+aTs}{1+Ts}$, Tustin gives

$$C(z)=K_c\,\frac{(T_s+2aT)+(T_s-2aT)z^{-1}}{(T_s+2T)+(T_s-2T)z^{-1}}$$

so the difference equation is

$$u[k]=\frac{(2T-T_s)}{(2T+T_s)}\,u[k-1]+K_c\,\frac{(2aT+T_s)\,e[k]+(T_s-2aT)\,e[k-1]}{(2T+T_s)}$$

Considerations:

- Choose $T_s$ at least 10 to 20 times faster than the compensator's highest relevant corner or the closed-loop crossover [Unverified: common rule of thumb; requirements vary].
- Tustin warps frequency, so use **prewarping** at the frequency of interest (such as $\omega_m$) when the corner frequency approaches a significant fraction of the Nyquist frequency.
- Sampling and computation delay behave like additional dead time, reducing phase margin by approximately $\omega_c T_s/2$ (in radians) for a zero-order hold, plus any computation delay [Inference: first-order approximation].

#### Python Reference Implementation

```python
import numpy as np
from scipy import signal

def lead_params(phi_m_deg, wm):
    """Lead ratio a and time constant T from max phase and its frequency."""
    s = np.sin(np.radians(phi_m_deg))
    a = (1 + s) / (1 - s)
    T = 1.0 / (wm * np.sqrt(a))
    return a, T

def lead_tf(Kc, a, T):
    """C(s) = Kc (a T s + 1) / (T s + 1)."""
    return signal.TransferFunction([Kc * a * T, Kc], [T, 1])

def lag_tf(Kc, beta, T):
    """C(s) = Kc (T s + 1) / (beta T s + 1)."""
    return signal.TransferFunction([Kc * T, Kc], [beta * T, 1])

def series(*tfs):
    num, den = np.array([1.0]), np.array([1.0])
    for tf in tfs:
        num = np.polymul(num, tf.num)
        den = np.polymul(den, tf.den)
    return signal.TransferFunction(num, den)

def margins(L, w=np.logspace(-3, 3, 20000)):
    """Gain crossover, phase margin, phase crossover, gain margin (dB)."""
    w, mag, ph = signal.bode(L, w)
    ph = np.unwrap(np.radians(ph)) * 180 / np.pi
    # gain crossover: |L| = 0 dB
    idx = np.where(np.diff(np.sign(mag)))[0]
    wc = w[idx[0]] if len(idx) else None
    pm = 180 + np.interp(wc, w, ph) if wc is not None else None
    # phase crossover: phase = -180
    idx2 = np.where(np.diff(np.sign(ph + 180)))[0]
    wpc = w[idx2[0]] if len(idx2) else None
    gm = -np.interp(wpc, w, mag) if wpc is not None else None
    return wc, pm, wpc, gm

def tustin_lead(Kc, a, T, Ts):
    """Return (b0, b1, a1) for u[k] = a1*u[k-1] + b0*e[k] + b1*e[k-1]."""
    den = 2 * T + Ts
    b0 = Kc * (2 * a * T + Ts) / den
    b1 = Kc * (Ts - 2 * a * T) / den
    a1 = (2 * T - Ts) / den
    return b0, b1, a1

if __name__ == "__main__":
    # Servo example: G = 4/(s(s+2)), Kc = 10, lead design for ~42 deg at wm = 9.4 rad/s
    G = signal.TransferFunction([4], [1, 2, 0])
    a, T = lead_params(42.0, 9.4)
    C = lead_tf(10.0, a, T)
    L = series(C, G)
    wc, pm, wpc, gm = margins(L)
    print(f"a={a:.2f}  T={T:.4f}  wc={wc:.2f} rad/s  PM={pm:.1f} deg")
```

Expected output (approximate, hand-estimated; run to confirm): $a\approx5.04$, $T\approx0.0474$, a crossover somewhat above $9\ \text{rad/s}$, and a phase margin in the low-to-mid $50^\circ$ range [Unverified: exact printed values depend on the grid and unwrap handling].

#### MATLAB Control System Toolbox Equivalent

```plaintext
G  = tf(4, [1 2 0]);
Kc = 10;
a  = (1 + sind(42)) / (1 - sind(42));
wm = 9.4;
T  = 1 / (wm * sqrt(a));
C  = Kc * tf([a*T 1], [T 1]);
L  = C * G;
[Gm, Pm, Wcg, Wcp] = margin(L);
bode(L); grid on;
Cd = c2d(C, 0.001, 'tustin');      % digital version, Ts = 1 ms
```

#### Embedded C Fragment (Lead, Tustin)

```c
typedef struct {
    float b0, b1, a1;     // coefficients from Tustin discretization
    float e_prev, u_prev; // states
    float umin, umax;     // actuator limits
} LeadFilter;

float lead_update(LeadFilter *f, float e) {
    float u = f->a1 * f->u_prev + f->b0 * e + f->b1 * f->e_prev;
    if (u > f->umax) u = f->umax;      // output saturation
    if (u < f->umin) u = f->umin;
    f->e_prev = e;
    f->u_prev = u;
    return u;
}
```

Saturating the filter state this way is a simple clamp. Integrator-style anti-windup is not needed for a strictly proper lead or lag network with a stable pole, but a lag network with a very slow pole can still exhibit windup-like behavior when the actuator saturates for long periods [Inference]. Add back-calculation or output-tracking logic when that matters.

### Design Selection Guide

```mermaid
flowchart TD
    A["Compensation need"] --> B{"Phase margin or transient too poor?"}
    B -- "Yes" --> C{"Steady-state error also too large?"}
    B -- "No" --> D{"Steady-state error too large?"}
    C -- "Yes" --> E["Lead-lag compensator"]
    C -- "No" --> F["Lead compensator"]
    D -- "Yes" --> G["Lag compensator"]
    D -- "No" --> H["No compensation needed, or adjust gain only"]
    F --> I["Check noise amplification (a) and actuator saturation"]
    G --> J["Check slow closed-loop tail and zero placement vs crossover"]
    E --> K["Design lead for PM, then lag for DC gain; verify both"]
```

### Practical Considerations in CPS and Industry 4.0

- **Noise and actuator limits:** The lead ratio $a$ directly multiplies high-frequency measurement noise. Add a roll-off filter beyond the lead pole and verify actuator rate limits.
- **Plant uncertainty:** Lead design places the crossover in a frequency range where unmodeled dynamics (flexible modes, sensor lags, network delay) become significant. Verify the margins against the neglected dynamics.
- **Time delay and networked loops:** Fieldbus latency and jitter reduce phase margin by approximately $\omega_c\,\tau_d$ (radians) for a delay $\tau_d$ [Inference: linear approximation]. Lead compensation can recover some of this margin, but it cannot fix a delay that is large compared to the desired closed-loop time scale.
- **Nonlinearities:** Backlash, friction, and saturation reduce the effectiveness of linear compensators. Describing-function analysis or simulation is recommended for such systems.
- **Notch filters:** Mechanical resonances in servo systems are commonly handled with a notch, which can be viewed as a lead-lag pair with complex poles and zeros. It is often used alongside a lead compensator.
- **Gain scheduling:** When plant parameters change with operating point, store compensator parameters per regime and interpolate. Switching between compensators requires bumpless transfer.
- **Edge deployment:** Compensator coefficients can be stored and updated remotely (for example, via OPC UA parameters), but every change in a live loop should pass through stability checks and safe limits [Unverified: platform-dependent].
- **Verification:** Validate in simulation first (Simulink, Python Control, Modelica), then on hardware-in-the-loop, then on the live system with conservative limits.

### Common Pitfalls

- Mixing conventions for $\alpha$, $\beta$, and $a$ between textbooks, which causes inverted lead or lag ratios.
- Forgetting that the crossover frequency shifts after adding a lead network, which leaves the achieved phase margin below the target if no safety margin $\epsilon$ is included.
- Placing the lag zero too close to the crossover, which erodes phase margin.
- Using a single lead stage for more than roughly $60^\circ$ of phase, causing excessive high-frequency gain.
- Neglecting the slow closed-loop pole introduced by a lag network, which can produce long settling tails even when the margins look good.
- Ignoring sampling delay and computational delay in digital implementations.
- Applying lead compensation to a conditionally stable loop or to a plant whose phase falls off rapidly with frequency (the achievable phase margin may not improve as expected) [Inference].
- Designing at a single operating point for a nonlinear or time-varying plant.

**Key Points**

- A lead compensator adds positive phase near crossover, with $\phi_m=\arcsin\dfrac{a-1}{a+1}$ at $\omega_m=\dfrac{1}{T\sqrt a}$, improving transient response and phase margin at the cost of high-frequency noise gain.
- A lag compensator boosts low-frequency gain by approximately $\beta$ to reduce steady-state error while leaving the crossover region nearly unchanged, at the cost of a slow response tail.
- A lead-lag compensator combines both and is used when transient and steady-state specifications must be improved together.
- PD, PI, and PID controllers are special cases: PD acts as lead, PI acts as lag, and PID as lead-lag.
- Digital implementations need discretization (Tustin with optional prewarping), sufficient sampling rate, and delay accounting.

**Conclusion**

Lead, lag, and lead-lag compensators are the foundational tools of classical loop shaping. Lead networks supply phase where it is needed, lag networks supply low-frequency gain where accuracy is needed, and their combination covers designs that require both. Hand calculations give good starting values, but final designs should be verified numerically against the actual plant, including delay, noise, saturation, and unmodeled dynamics, before deployment on a cyber-physical system.

**Related Topics**

- Root locus compensator design and angle-deficiency methods
- Nyquist stability criterion and Bode gain-phase relationships
- Sensitivity functions ($S$, $T$) and the Bode integral theorem
- Notch and resonant filters for mechanical resonance
- PID controller structures and their lead/lag equivalence
- Loop shaping and $H_\infty$ loop-shaping design
- Digital control design: Tustin, matched pole-zero, and direct digital design
- Time-delay compensation and Smith predictor
- Gain scheduling and bumpless transfer
- Hardware-in-the-loop validation of compensators on PLCs and drives