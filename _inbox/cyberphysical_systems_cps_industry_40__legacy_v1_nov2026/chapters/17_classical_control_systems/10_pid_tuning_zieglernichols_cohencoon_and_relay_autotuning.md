## PID Tuning: Ziegler-Nichols, Cohen-Coon, and Relay Autotuning


### Overview

PID tuning is the selection of the proportional gain $K_p$, integral time $T_i$ (or integral gain $K_i$), and derivative time $T_d$ (or derivative gain $K_d$) so that a feedback loop meets performance and robustness goals. This item covers three classical, experiment-driven tuning families:

| Method | Experiment | Model needed | Design target |
| --- | --- | --- | --- |
| Ziegler-Nichols (reaction curve) | Open-loop step test | FOPDT ($K$, $T$, $L$) | Quarter-amplitude decay (load disturbance) |
| Ziegler-Nichols (ultimate cycle) | Closed-loop P-only, push to sustained oscillation | None ($K_u$, $P_u$ only) | Quarter-amplitude decay |
| Cohen-Coon | Open-loop step test | FOPDT ($K$, $T$, $L$) | Quarter-amplitude decay, improved for large dead time |
| Relay autotuning (Åström-Hägglund) | Closed-loop relay feedback, controlled limit cycle | None ($K_u$, $P_u$ only) | Same rules as ultimate-cycle ZN, but safe and automatic |

**Relevance to Cyber-Physical Systems and Industry 4.0:** PID loops are the lowest-level control layer in most CPS, including temperature, flow, pressure, level, motor speed, and position loops on PLCs, drives, and embedded controllers. In Industry 4.0 deployments, hundreds of loops must be commissioned, re-tuned after wear or recipe changes, and monitored remotely. Relay-based autotuning embedded in PLC/DCS function blocks, together with model-based methods run at the edge, makes this scalable. Vendor implementations differ in detail [Unverified], so treat any specific autotune block as a variation of the principles below.

### PID Controller Refresher

**Ideal (ISA standard) form:**

$$u(t)=K_p\left[e(t)+\frac{1}{T_i}\int_0^t e(\tau)\,d\tau+T_d\frac{de(t)}{dt}\right]$$

**Parallel form:** $u(t)=K_p e+K_i\int e\,d\tau+K_d\,\dot e$, with the conversions

$$K_i=\frac{K_p}{T_i},\qquad K_d=K_pT_d$$

**Transfer function with a practical (filtered) derivative:**

$$C(s)=K_p\left(1+\frac{1}{T_is}+\frac{T_ds}{1+T_ds/N}\right)$$

The filter ratio $N$ is typically chosen in the range 5 to 20 [Unverified: rule of thumb; vendor defaults vary].

Tuning rules in the literature are almost always stated for the ideal/ISA form. Always check which form your controller implements before entering values, since many vendor blocks use the parallel form or "series (interacting)" form. Behavior may vary by vendor.

### Process Models for Tuning

#### First-Order Plus Dead Time (FOPDT)

Classical open-loop rules assume the plant can be approximated by the First-Order Plus Dead Time (FOPDT) model, a single time constant plus a pure transport delay:

$$G(s)=\frac{K}{Ts+1}e^{-Ls}$$

- $K$: static (steady-state) gain, $\Delta y_\infty/\Delta u$
- $T$: apparent time constant
- $L$: apparent dead time (delay)
- $\tau = L/T$ (normalized dead time) classifies the process: small values are lag-dominant, values near or above 1 are delay-dominant.

An integrating process (such as tank level) is approximated by $G(s)=\frac{K_v}{s}e^{-Ls}$, where $K_v$ is the ramp rate per unit input. The substitution $K/T \to K_v$ converts the FOPDT open-loop rules below to the integrating case.

#### Identifying K, T, L from a Step Test

Apply a step $\Delta u$ with the loop in manual and the process at steady state, then record $y(t)$.

**Tangent method (original ZN):** Draw the tangent at the inflection point of the S-shaped response. $L$ is the time from the step to where the tangent crosses the initial value. $T$ is the time between that crossing and where the tangent reaches the final value. $K=\Delta y_\infty/\Delta u$.

**Two-point (Smith) method:** Read the times $t_{28}$ and $t_{63}$ at which the response reaches 28.3% and 63.2% of its final change:

$$T=1.5\,(t_{63}-t_{28}),\qquad L=t_{63}-T$$

The 28.3% and 63.2% points are exact for an ideal FOPDT response (since $t_{28.3}=L+T/3$ and $t_{63.2}=L+T$). The method is less sensitive to the exact inflection location than the tangent method, but measurement noise still affects it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) FOPDT Reaction Curve and Tangent Construction</title>
<text x="320" y="26" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) FOPDT Reaction Curve and Tangent Construction</text>
<line x1="60" y1="300" x2="600" y2="300" />
<line x1="60" y1="300" x2="60" y2="50" />
<text x="604" y="304" font-size="13" fill="currentColor" stroke="none">t</text>
<text x="44" y="48" font-size="13" fill="currentColor" stroke="none">y(t)</text>
<line x1="60" y1="100" x2="580" y2="100" stroke-dasharray="6 4" />
<text x="470" y="90" font-size="13" fill="currentColor" stroke="none">final value = K·Δu</text>
<path d="M60,300 L100,300 C140,300 172,244 210,200 C248,156 350,102 560,100" stroke-width="2.5" />
<line x1="123" y1="300" x2="297" y2="100" stroke-dasharray="3 3" />
<circle cx="210" cy="200" r="4" fill="currentColor" />
<text x="222" y="214" font-size="12" fill="currentColor" stroke="none">inflection point</text>
<line x1="123" y1="300" x2="123" y2="335" stroke-dasharray="2 3" />
<line x1="297" y1="100" x2="297" y2="335" stroke-dasharray="2 3" />
<line x1="60" y1="330" x2="123" y2="330" />
<line x1="123" y1="330" x2="297" y2="330" />
<text x="91" y="352" text-anchor="middle" font-size="14" fill="currentColor" stroke="none">L</text>
<text x="210" y="352" text-anchor="middle" font-size="14" fill="currentColor" stroke="none">T</text>
<text x="60" y="318" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">step</text>
</svg>

### Ziegler-Nichols Tuning

Ziegler and Nichols (1942) proposed two empirical procedures. Both aim for roughly a **quarter-amplitude decay ratio (QADR)**, in which each successive peak of the disturbance response is about 1/4 the height of the previous one. The rules were developed with load-disturbance rejection in mind, which explains why setpoint steps often show large overshoot with these settings.

#### Method 1: Open-Loop (Reaction Curve)

**Procedure:**

1. Put the loop in manual at a steady operating point.
2. Apply a step change in controller output and record the process variable.
3. Extract $K$, $T$, $L$ using the tangent or two-point method.
4. Apply the table below.

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{T}{KL}$ | $\infty$ | 0 |
| PI | $0.9\,\dfrac{T}{KL}$ | $\dfrac{L}{0.3}\approx 3.33L$ | 0 |
| PID | $1.2\,\dfrac{T}{KL}$ | $2L$ | $0.5L$ |

In the original paper the reaction rate $R=K/T$ is used, giving $K_p=1.2/(RL)$ for PID. For integrating processes, substitute $R=K_v$.

#### Method 2: Closed-Loop (Ultimate Gain / Ultimate Cycle)

**Procedure:**

1. Disable integral and derivative action (set $T_i=\infty$, $T_d=0$) so the controller is P-only.
2. Increase $K_p$ in small increments, applying a small setpoint or load disturbance each time.
3. Find the **ultimate gain** $K_u$, the smallest gain that produces sustained oscillations of constant amplitude.
4. Measure the **ultimate period** $P_u$ (the oscillation period at $K_u$).
5. Apply the table below.

At the stability boundary the open-loop frequency response satisfies

$$|G(j\omega_u)|=\frac{1}{K_u},\qquad \angle G(j\omega_u)=-\pi,\qquad P_u=\frac{2\pi}{\omega_u}$$

where $\omega_u$ is the phase-crossover frequency of the loop.

| Controller | $K_p$ | $T_i$ | $T_d$ | $K_i=K_p/T_i$ | $K_d=K_pT_d$ |
| --- | --- | --- | --- | --- | --- |
| P | $0.5K_u$ | $\infty$ | 0 | 0 | 0 |
| PI | $0.45K_u$ | $P_u/1.2$ | 0 | $0.54K_u/P_u$ | 0 |
| PID | $0.6K_u$ | $P_u/2$ | $P_u/8$ | $1.2K_u/P_u$ | $0.075K_uP_u$ |

For an FOPDT plant, the phase crossover can be computed analytically. Solve for $\omega_u$:

$$\arctan(\omega_uT)+\omega_uL=\pi$$

then

$$K_u=\frac{\sqrt{1+\omega_u^2T^2}}{K},\qquad P_u=\frac{2\pi}{\omega_u}$$

This ultimate gain exists for any $L>0$ and tends to infinity as $L\to 0$, which is why ZN closed-loop rules are ill-suited to plants with almost no delay [Inference].

#### Variants of the Ultimate-Cycle Rules

These heuristic variants trade speed for reduced overshoot or improved robustness. Published tables differ slightly between sources, so verify against your reference.

| Variant | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| Classic PID | $0.6K_u$ | $P_u/2$ | $P_u/8$ |
| Pessen integral rule | $0.7K_u$ | $0.4P_u$ | $0.15P_u$ |
| "Some overshoot" | $K_u/3$ | $P_u/2$ | $P_u/3$ |
| "No overshoot" | $0.2K_u$ | $P_u/2$ | $P_u/3$ |
| Tyreus-Luyben PID | $K_u/2.2$ | $2.2P_u$ | $P_u/6.3$ |

#### Characteristics and Limitations

- **Aggressive:** QADR is a lightly damped design. Setpoint steps commonly show noticeable overshoot (often cited in the range of 25% to 60% [Unverified: varies strongly with $L/T$ and the setpoint-weighting used]).
- **Reduced robustness:** Gain and phase margins are often modest [Inference]. Plant gain changes or increased delay can push the loop toward instability.
- **Applicable range:** The open-loop table is a reasonable starting point for moderately delayed lag-dominant processes (an often-cited range is roughly $0.1<L/T<0.6$ [Inference: sources differ]).
- **Closed-loop test hazard:** Driving a real process to sustained oscillation can damage equipment, violate safety limits, or upset downstream units. Many CPS loops (boilers, reactors, drives) cannot tolerate this.
- **Time-consuming:** Slow processes can take hours to reach a clean $K_u$ by manual trial.
- **Sampling:** With sample period $T_s$, a discrete controller adds approximately $T_s/2$ of effective delay [Inference: first-order approximation]. Add this to $L$ when using sampled data.

### Cohen-Coon Tuning

The Cohen-Coon rules (1953) are also derived from the FOPDT model and a step test, but they refine the Ziegler-Nichols open-loop formulas by including the normalized dead time $\tau = L/T$ in the expressions. The goal is again quarter-amplitude decay for load disturbance response, with improved behavior when dead time is a significant fraction of the time constant [Unverified: secondary design criteria such as minimum offset vary across textbooks].

Let $r=L/T$. Then:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{1}{K}\dfrac{T}{L}\left(1+\dfrac{r}{3}\right)$ | $\infty$ | 0 |
| PI | $\dfrac{1}{K}\dfrac{T}{L}\left(0.9+\dfrac{r}{12}\right)$ | $L\,\dfrac{30+3r}{9+20r}$ | 0 |
| PD | $\dfrac{1}{K}\dfrac{T}{L}\left(1.25+\dfrac{r}{6}\right)$ | $\infty$ | $L\,\dfrac{6-2r}{22+3r}$ |
| PID | $\dfrac{1}{K}\dfrac{T}{L}\left(\dfrac{4}{3}+\dfrac{r}{4}\right)$ | $L\,\dfrac{32+6r}{13+8r}$ | $\dfrac{4L}{11+2r}$ |

**Consistency check with ZN:** As $r\to 0$, the PI rule gives $T_i\to 30L/9\approx 3.33L$ and $K_p\to 0.9T/(KL)$, matching the ZN open-loop PI settings. The PID rule gives $K_p\to \tfrac{4}{3}\tfrac{T}{KL}$, slightly above ZN's $1.2$.

**Properties:**

- Commonly cited validity range is approximately $0.1\le L/T\le 1$ [Unverified: source-dependent].
- As the dead-time ratio grows, Cohen-Coon increases the proportional gain less aggressively than naive ZN scaling would and adjusts $T_i$ and $T_d$ accordingly.
- Like ZN, it yields oscillatory responses with limited stability margins, and it is sensitive to errors in the identified model, particularly $L$ [Inference].
- It requires a decent FOPDT fit. Apparent $L$ and $T$ can vary with the step size and operating point for nonlinear processes.

#### Worked Example: Ziegler-Nichols and Cohen-Coon from a Step Test

**Example**

Plant (identified from a step test): $K=2$, $T=10\ \text{s}$, $L=2\ \text{s}$, so $r=L/T=0.2$ and $T/(KL)=2.5$.

*Ziegler-Nichols open-loop PID:*

- $K_p=1.2\times 2.5=3.0$
- $T_i=2L=4.0\ \text{s}$
- $T_d=0.5L=1.0\ \text{s}$

*Cohen-Coon PID:*

- $K_p=2.5\,(1.3333+0.05)=3.458$
- $T_i=2\cdot\dfrac{32+1.2}{13+1.6}=4.548\ \text{s}$
- $T_d=\dfrac{8}{11.4}=0.702\ \text{s}$

*Ziegler-Nichols closed-loop PID for the same plant:* Solving $\arctan(10\omega_u)+2\omega_u=\pi$ numerically gives $\omega_u\approx 0.844\ \text{rad/s}$. Then $P_u=2\pi/\omega_u\approx 7.44\ \text{s}$ and $K_u=\sqrt{1+(8.44)^2}/2\approx 4.25$. The resulting settings are:

- $K_p\approx 2.55$
- $T_i\approx 3.72\ \text{s}$
- $T_d\approx 0.93\ \text{s}$

All values are hand-computed and rounded.

### Relay Autotuning

#### Principle

Relay autotuning (Åström and Hägglund, 1984) replaces the manual "push the gain until it oscillates" step of ZN closed-loop tuning with a **relay (on-off) controller** placed in the loop. For many plants with low-pass behavior and sufficient phase lag, relay feedback produces a stable **limit cycle** whose frequency lies near the plant's phase-crossover (ultimate) frequency. The amplitude is automatically bounded by the relay output amplitude $d$, so the experiment is far safer and faster than manually tuning to the edge of instability.

#### Describing Function Analysis

The ideal relay outputs $\pm d$ depending on the sign of the error. A square wave of amplitude $d$ has a Fourier series with only odd harmonics:

$$u(t)=\frac{4d}{\pi}\sum_{k=0}^{\infty}\frac{\sin\big((2k+1)\omega t\big)}{2k+1}$$

The **describing function** $N(a)$ of a nonlinearity approximates it by its response to the fundamental harmonic only. For an ideal relay and sinusoidal input of amplitude $a$:

$$N(a)=\frac{4d}{\pi a}$$

**Harmonic balance** requires the loop to satisfy $1+N(a)\,G(j\omega)=0$ at the limit-cycle frequency, i.e.

$$G(j\omega)=-\frac{1}{N(a)}=-\frac{\pi a}{4d}$$

This point lies on the negative real axis, so the oscillation frequency is the phase-crossover frequency $\omega_u$, and the ultimate gain is

$$K_u=\frac{1}{|G(j\omega_u)|}=\frac{4d}{\pi a},\qquad P_u=T_{\text{osc}}$$

where $a$ is the measured amplitude of the process-output oscillation and $T_{\text{osc}}$ is the measured oscillation period.

The describing function is an approximation. Accuracy depends on how well the plant attenuates the third and higher harmonics [Inference]. For strongly low-pass plants, errors in $K_u$ are typically small, but they can be larger for plants with little lag [Unverified: magnitude depends on the plant].

#### Relay with Hysteresis (Noise Immunity)

Real measurements are noisy, so a hysteresis band $\varepsilon$ is added: the relay switches to $-d$ when $e<-\varepsilon$ and to $+d$ when $e>+\varepsilon$. The describing function becomes

$$N(a)=\frac{4d}{\pi a}\left[\sqrt{1-\left(\frac{\varepsilon}{a}\right)^2}-j\,\frac{\varepsilon}{a}\right]$$

The intersection with the Nyquist curve is then at the point

$$-\frac{1}{N(a)}=-\frac{\pi}{4d}\left(\sqrt{a^2-\varepsilon^2}+j\varepsilon\right)$$

which has phase $-\pi+\arcsin(\varepsilon/a)$, slightly less lagging than $-\pi$. When $\varepsilon\ll a$, the real-axis crossing is commonly used as the ultimate-gain estimate:

$$K_u\approx\frac{4d}{\pi\sqrt{a^2-\varepsilon^2}}$$

Choose $\varepsilon$ slightly larger than the peak measurement noise so that noise does not trigger spurious switching, and small relative to $a$ so the estimate remains accurate.

#### Procedure

```mermaid
flowchart TD
    A["Plant at steady state, controller in manual"] --> B["Choose relay amplitude d and hysteresis eps"]
    B --> C["Switch to relay feedback around setpoint"]
    C --> D["Record y(t) and relay switching instants"]
    D --> E{"Limit cycle converged? Period and amplitude stable"}
    E -- "No" --> D
    E -- "Yes" --> F["Measure amplitude a and period Pu"]
    F --> G["Compute Ku = 4d / (pi * sqrt(a² - eps²))"]
    G --> H["Apply tuning rule: ZN, Tyreus-Luyben, or other"]
    H --> I["Hand over to PID and verify with a setpoint step"]
```

#### Recovering an FOPDT Model from the Relay Test

If the static gain $K$ is known (for example from a separate steady-state measurement), then with $\omega_u=2\pi/P_u$ and $K_u$ from the relay test, FOPDT parameters follow from the phase and magnitude conditions at $\omega_u$:

$$T=\frac{\sqrt{(KK_u)^2-1}}{\omega_u},\qquad L=\frac{\pi-\arctan(\omega_uT)}{\omega_u}$$

This allows model-based rules, such as Cohen-Coon formulas, to be applied after a relay test, although the identified model matches the plant exactly only at the single frequency $\omega_u$ [Inference].

#### Practical Issues

- **Choosing $d$:** Large enough that the output oscillation $a$ is well above noise, small enough to stay within actuator limits and avoid driving the process into a nonlinear region. A common practice is to keep the output oscillation within a few percent of the operating range [Unverified: rule of thumb].
- **Asymmetric oscillation:** Load disturbances or an incorrect bias (steady-state output) cause unequal on/off durations. Use a bias equal to the steady-state controller output, or an asymmetric relay, and discard cycles that are clearly asymmetric.
- **Convergence:** Discard the first one or two cycles as transient, and require consecutive amplitudes and periods to agree within a tolerance (such as a few percent) before accepting the result. Three to five stable cycles are typical [Unverified].
- **Saturation:** Verify that relay output $\pm d$ around the bias stays inside actuator limits throughout the test.
- **Direction of action:** For reverse-acting processes (negative gain), the relay polarity must be inverted.
- **Time delay dominating:** For purely delay-dominated plants the relay output is nearly a delayed square wave, and describing-function estimates of $K_u$ become less accurate [Inference].
- **Safety abort:** Production autotune blocks should limit test duration, output amplitude, and process-variable excursion, and abort on any alarm.

#### Extensions

- **Biased or asymmetric relay:** Different high and low amplitudes allow estimating the static gain $K$ during the same test.
- **Relay with additional dynamics:** Inserting a delay or filter in series with the relay shifts the limit-cycle frequency, allowing identification of other points on the Nyquist curve.
- **Specified margins:** The original Åström-Hägglund formulation designs the PID for specified phase and amplitude margins from the identified point, rather than applying fixed ZN coefficients.

### Reference Implementations

#### Python: Tuning Rules and FOPDT Ultimate Point

```python
import math

def zn_reaction_curve(K, T, L, mode="PID"):
    g = T / (K * L)
    if mode == "P":
        return dict(Kp=g, Ti=math.inf, Td=0.0)
    if mode == "PI":
        return dict(Kp=0.9 * g, Ti=L / 0.3, Td=0.0)
    if mode == "PID":
        return dict(Kp=1.2 * g, Ti=2.0 * L, Td=0.5 * L)
    raise ValueError(mode)

def zn_ultimate(Ku, Pu, mode="PID"):
    if mode == "P":
        return dict(Kp=0.5 * Ku, Ti=math.inf, Td=0.0)
    if mode == "PI":
        return dict(Kp=0.45 * Ku, Ti=Pu / 1.2, Td=0.0)
    if mode == "PID":
        return dict(Kp=0.6 * Ku, Ti=Pu / 2.0, Td=Pu / 8.0)
    raise ValueError(mode)

def cohen_coon(K, T, L, mode="PID"):
    r = L / T
    g = T / (K * L)
    if mode == "P":
        return dict(Kp=g * (1 + r / 3), Ti=math.inf, Td=0.0)
    if mode == "PI":
        return dict(Kp=g * (0.9 + r / 12),
                    Ti=L * (30 + 3 * r) / (9 + 20 * r), Td=0.0)
    if mode == "PD":
        return dict(Kp=g * (1.25 + r / 6), Ti=math.inf,
                    Td=L * (6 - 2 * r) / (22 + 3 * r))
    if mode == "PID":
        return dict(Kp=g * (4 / 3 + r / 4),
                    Ti=L * (32 + 6 * r) / (13 + 8 * r),
                    Td=4 * L / (11 + 2 * r))
    raise ValueError(mode)

def fopdt_ultimate(K, T, L):
    """Ultimate gain/period of K e^{-Ls}/(Ts+1) by bisection on the phase condition."""
    f = lambda w: math.atan(w * T) + w * L - math.pi
    lo, hi = 1e-9, math.pi / L          # f(lo) < 0 < f(hi)
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if f(mid) < 0:
            lo = mid
        else:
            hi = mid
    wu = 0.5 * (lo + hi)
    Ku = math.sqrt(1 + (wu * T) ** 2) / K
    return Ku, 2 * math.pi / wu

if __name__ == "__main__":
    K, T, L = 2.0, 10.0, 2.0
    print("ZN-OL :", zn_reaction_curve(K, T, L))
    print("CC    :", cohen_coon(K, T, L))
    Ku, Pu = fopdt_ultimate(K, T, L)
    print("Ku, Pu:", round(Ku, 3), round(Pu, 3))
    print("ZN-CL :", zn_ultimate(Ku, Pu))
```

**Output**

Expected values (hand-computed and rounded; the script's printed formatting will differ):

```plaintext
ZN-OL : Kp = 3.0,   Ti = 4.0,   Td = 1.0
CC    : Kp = 3.458, Ti = 4.548, Td = 0.702
Ku, Pu: 4.251, 7.442
ZN-CL : Kp = 2.551, Ti = 3.721, Td = 0.930
```

#### Python: Relay Feedback Simulation

```python
import math
from collections import deque
import numpy as np

def relay_feedback_sim(K, T, L, d, eps, dt=0.01, t_end=300.0):
    """Relay feedback on FOPDT in deviation variables (setpoint = 0)."""
    D = max(1, int(round(L / dt)))          # dead time in samples
    buf = deque([0.0] * D, maxlen=D)
    n = int(t_end / dt)
    t = np.arange(n) * dt
    y = np.zeros(n); u = np.zeros(n)
    yk, uk = 0.0, d                         # start with relay high
    for k in range(n):
        e = -yk
        if uk > 0 and e < -eps:
            uk = -d
        elif uk < 0 and e > eps:
            uk = d
        ud = buf[0]                         # input from D samples ago
        buf.append(uk)
        yk += dt * (-yk + K * ud) / T       # forward Euler
        y[k], u[k] = yk, uk
    return t, y, u

def analyze_limit_cycle(t, y, u, d, eps, skip_frac=0.5):
    m = int(len(t) * skip_frac)             # discard transient
    rising = np.where(np.diff(np.sign(u[m:])) > 0)[0] + m + 1
    if len(rising) < 3:
        raise RuntimeError("limit cycle not established")
    Pu = float(np.mean(np.diff(t[rising])))
    a = 0.5 * (y[m:].max() - y[m:].min())
    if a <= eps:
        raise RuntimeError("amplitude below hysteresis band")
    Ku = 4 * d / (math.pi * math.sqrt(a * a - eps * eps))
    return Ku, Pu, a

if __name__ == "__main__":
    t, y, u = relay_feedback_sim(K=2.0, T=10.0, L=2.0, d=1.0, eps=0.02)
    Ku, Pu, a = analyze_limit_cycle(t, y, u, d=1.0, eps=0.02)
    print(f"a={a:.3f}  Ku={Ku:.3f}  Pu={Pu:.3f}")
    # Ziegler-Nichols PID from the relay estimate
    print(f"Kp={0.6*Ku:.3f}  Ti={Pu/2:.3f}  Td={Pu/8:.3f}")
```

For the plant above, the estimated $K_u$ and $P_u$ are expected to land near the analytic values of about 4.25 and 7.4 s, with a difference of a few percent due to the describing-function approximation, the hysteresis band, and Euler integration [Unverified: exact numbers depend on `dt`, `eps`, and run length; run the script to confirm].

#### Python: Discrete PID with Derivative Filter and Anti-Windup

```python
import math

class PID:
    """ISA-form PID: derivative on measurement (filtered), back-calculation anti-windup."""
    def __init__(self, Kp, Ti, Td, Ts, N=10.0, umin=0.0, umax=100.0, b=1.0, Tt=None):
        self.Kp, self.Ti, self.Td, self.Ts, self.N = Kp, Ti, Td, Ts, N
        self.umin, self.umax, self.b = umin, umax, b
        self.Ki = Kp / Ti if math.isfinite(Ti) else 0.0
        self.Tt = Tt if Tt else (math.sqrt(Ti * Td) if math.isfinite(Ti) and Td > 0 else
                                 (Ti if math.isfinite(Ti) else 1.0))
        self.I = 0.0
        self.D = 0.0
        self.y_prev = None

    def update(self, sp, y):
        if self.y_prev is None:
            self.y_prev = y
        P = self.Kp * (self.b * sp - y)
        if self.Td > 0:
            den = self.Td + self.N * self.Ts
            self.D = (self.Td / den) * self.D \
                     - (self.Kp * self.Td * self.N / den) * (y - self.y_prev)
        v = P + self.I + self.D                      # unsaturated output
        u = min(max(v, self.umin), self.umax)        # actuator limits
        self.I += self.Ki * self.Ts * (sp - y) + (self.Ts / self.Tt) * (u - v)
        self.y_prev = y
        return u
```

The derivative term uses a backward-Euler discretization of the filter $T_d/N$. The anti-windup is back-calculation with tracking time $T_t$, where $\sqrt{T_iT_d}$ is a common choice [Inference: rule of thumb].

#### IEC 61131-3 Structured Text: Relay Autotune Fragment

The function block below sketches a relay test for a direct-acting process (positive gain), intended for a cyclic PLC task with a fixed scan period. It is a teaching skeleton. A production block needs saturation checks, timeouts, noise-aware peak detection, and convergence tests.

```plaintext
FUNCTION_BLOCK FB_RelayAutotune
VAR_INPUT
    Execute   : BOOL;
    PV        : REAL;
    SP        : REAL;
    Bias      : REAL;        // steady-state controller output before the test
    d         : REAL;        // relay amplitude (CV engineering units)
    Eps       : REAL;        // hysteresis band, larger than noise
    Ts        : REAL;        // scan period in seconds
    CyclesReq : INT := 6;
END_VAR
VAR_OUTPUT
    CV   : REAL;
    Done : BOOL;
    Ku, Pu, Kp, Ti, Td : REAL;
END_VAR
VAR
    state     : INT;
    relayHi   : BOOL;
    tNow, tLastRise, sumPu, sumAmp, pkMax, pkMin, e, a : REAL;
    nCycles   : INT;
END_VAR

IF NOT Execute THEN
    state := 0;
END_IF;

CASE state OF
0:  // idle
    CV := Bias;
    Done := FALSE;
    IF Execute THEN
        state := 1; relayHi := TRUE; tNow := 0.0; tLastRise := -1.0;
        nCycles := 0; sumPu := 0.0; sumAmp := 0.0;
        pkMax := PV; pkMin := PV;
    END_IF;

1:  // relay running
    tNow := tNow + Ts;
    e := SP - PV;
    IF relayHi AND (e < -Eps) THEN
        relayHi := FALSE;
    ELSIF (NOT relayHi) AND (e > Eps) THEN
        relayHi := TRUE;
        IF tLastRise >= 0.0 THEN                 // first period discarded as transient
            sumPu  := sumPu + (tNow - tLastRise);
            sumAmp := sumAmp + 0.5 * (pkMax - pkMin);
            nCycles := nCycles + 1;
        END_IF;
        tLastRise := tNow;
        pkMax := PV; pkMin := PV;
    END_IF;
    IF PV > pkMax THEN pkMax := PV; END_IF;
    IF PV < pkMin THEN pkMin := PV; END_IF;
    IF relayHi THEN CV := Bias + d; ELSE CV := Bias - d; END_IF;

    IF nCycles >= CyclesReq THEN
        Pu := sumPu / nCycles;
        a  := sumAmp / nCycles;
        IF a > Eps THEN
            Ku := 4.0 * d / (3.14159265 * SQRT(a * a - Eps * Eps));
            Kp := 0.6 * Ku;  Ti := Pu / 2.0;  Td := Pu / 8.0;
            Done := TRUE;
        END_IF;
        CV := Bias;
        state := 2;
    END_IF;

2:  // finished: hold bias, results valid when Done = TRUE
    CV := Bias;
END_CASE;
END_FUNCTION_BLOCK
```

### Method Comparison and Selection

| Aspect | ZN reaction curve | ZN ultimate cycle | Cohen-Coon | Relay autotune |
| --- | --- | --- | --- | --- |
| Needs open loop | Yes | No | Yes | No |
| Needs model | FOPDT | None | FOPDT | None |
| Risk to process | Low | High (sustained oscillation) | Low | Low to moderate (bounded limit cycle) |
| Automatable | Yes | Hard | Yes | Yes (designed for it) |
| Handles large $L/T$ | Poorly | Moderate | Better than ZN-OL | Moderate |
| Typical response | Oscillatory | Oscillatory | Oscillatory | Same as ZN-CL (or modified rule) |
| Sensitive to noise | Step-test noise | Yes | Step-test noise | Handled with hysteresis |

```mermaid
flowchart TD
    S{"Can the loop be opened safely for a step test?"}
    S -- "Yes" --> M["Identify FOPDT: K, T, L"]
    M --> R{"Normalized dead time L/T"}
    R -- "about 0.1 to 1" --> CC["Cohen-Coon or ZN reaction curve"]
    R -- "much below 0.1, lag-dominant" --> LG["Consider model-based rules (IMC, SIMC) instead"]
    R -- "above 1, delay-dominant" --> DD["Consider dead-time compensation"]
    S -- "No" --> Q{"Can the process tolerate a small bounded oscillation?"}
    Q -- "Yes" --> RL["Relay autotune, then ZN ultimate-cycle or modified rule"]
    Q -- "No" --> CL["Closed-loop identification at low excitation, or model-based tuning"]
```

### Practical Considerations in CPS and Industry 4.0

- **Validate after tuning:** Always verify a new tuning with a setpoint step and a load disturbance, and check overshoot, settling time, and actuator effort. Performance indices such as IAE, ISE, and ITAE help compare candidates:

$$\text{IAE}=\int_0^{\infty}|e(t)|\,dt$$

- **Detune when needed:** Classical rules often need a manual reduction in $K_p$ (for example, 20% to 50% [Unverified: heuristic]) or a larger $T_i$ to meet robustness requirements in noisy or uncertain plants.
- **Setpoint weighting (two-degree-of-freedom PID):** ZN-type tunings are load-disturbance oriented, and setpoint weighting $b<1$ can reduce setpoint overshoot without changing disturbance rejection.
- **Actuator constraints:** Valves and drives saturate and have rate limits and backlash. Include anti-windup, and consider stiction effects, which can produce their own limit cycles that mimic a relay test result [Inference].
- **Nonlinear processes:** Gain and dead time often vary with operating point, so retune at (or schedule gains over) the operating regimes that matter.
- **Multi-loop interaction:** In coupled MIMO plants, tune loops sequentially (fastest first) or use decoupling. A relay test on one loop can disturb neighboring loops.
- **Sampling and communication:** Networked CPS adds delay and jitter from fieldbus or industrial Ethernet. Include the scan time and typical network latency in $L$ before tuning [Inference].
- **Edge and cloud orchestration:** A common architecture runs the PID in the PLC or drive, while an edge service triggers autotune requests, stores identified $K_u$, $P_u$, and model parameters via OPC UA or similar, and compares them over time to detect process drift or actuator wear. Specific protocol integration details depend on the platform [Unverified].
- **Safety:** Define test limits (maximum $d$, maximum PV excursion, timeout) and interlocks before enabling any automatic tuning on a live process.

### Common Pitfalls

- Entering ISA-form settings into a controller that expects parallel or series form.
- Using a step size so large that the process is driven nonlinear (the identified $T$ and $L$ then differ from small-signal values).
- Treating $K_u$ from a relay test with large hysteresis as exact when $\varepsilon$ is comparable to $a$.
- Applying ZN closed-loop rules to a plant with very small dead time, where the ultimate gain is very high and unreliable [Inference].
- Forgetting to add sampling delay to $L$ for slow scan rates.
- Accepting a relay result before the limit cycle has converged.
- Misidentifying a stiction-induced oscillation as process dynamics.

**Key Points**

- Ziegler-Nichols offers two rule sets: open-loop (needs $K$, $T$, $L$) and closed-loop (needs $K_u$, $P_u$); both target quarter-amplitude decay.
- Cohen-Coon refines the open-loop FOPDT rules by explicitly including $L/T$, improving behavior when dead time is significant.
- Relay feedback produces a bounded limit cycle that yields $K_u\approx 4d/(\pi a)$ and $P_u$ without driving the loop to instability, which makes it the basis of most commercial autotuners.
- All three methods give aggressive, lightly damped responses that often benefit from detuning.
- Identification quality, noise handling, saturation, and sampling effects determine real-world success more than the choice of table.

**Conclusion**

Classical tuning rules provide fast, experiment-based starting points that need almost no modeling effort. Ziegler-Nichols and Cohen-Coon give closed-form settings from a step test, while relay autotuning automates the ultimate-point experiment safely enough to embed in PLCs and drives. Their aggressive tuning and limited robustness mean the results are best treated as initial values, to be validated and detuned against the specific performance and safety requirements of the cyber-physical system.

**References**

- Ziegler, J.G. and Nichols, N.B., "Optimum Settings for Automatic Controllers," Trans. ASME, 1942.
- Cohen, G.H. and Coon, G.A., "Theoretical Consideration of Retarded Control," Trans. ASME, 1953.
- Åström, K.J. and Hägglund, T., "Automatic Tuning of Simple Regulators with Specifications on Phase and Amplitude Margins," Automatica, 1984.
- Åström, K.J. and Hägglund, T., *PID Controllers: Theory, Design, and Tuning*, ISA, 2nd ed., 1995.
- Åström, K.J. and Hägglund, T., *Advanced PID Control*, ISA, 2006.
- Tyreus, B.D. and Luyben, W.L., "Tuning PI Controllers for Integrator/Dead Time Processes," Ind. Eng. Chem. Res., 1992.

[Unverified] Bibliographic details are given from recall and were not re-checked against the sources; confirm volume, page, and edition information before citing.

**Related Topics**

- Åström-Hägglund AMIGO tuning and the Kappa-Tau method
- Internal Model Control (IMC) and Skogestad SIMC tuning rules
- Lambda (closed-loop time constant) tuning
- Gain margin, phase margin, and maximum sensitivity $M_s$ as robustness measures
- Two-degree-of-freedom PID and setpoint weighting
- Anti-windup strategies (back-calculation, conditional integration)
- Smith predictor and dead-time compensation
- Gain scheduling and adaptive PID
- Control loop performance monitoring (CPM) and stiction detection
- Multi-loop PID tuning and decoupling for MIMO processes
- OPC UA and edge-based autotuning workflows for PLC/DCS loops