## Root Locus Analysis

### Overview

The **root locus** is a graphical method, introduced by Walter R. Evans in 1948, that plots the closed-loop poles of a feedback system in the complex $s$-plane as a single parameter (usually a loop gain $K$) varies from $0$ to $\infty$. Closed-loop pole locations determine stability, transient response (overshoot, settling time, oscillation frequency), and the effect of adding compensator poles and zeros. The method therefore lets an engineer see how a gain change moves every closed-loop pole at once.

**Key Points**

- The locus is the set of all $s$ satisfying $1+KL(s)=0$.
- Each branch starts at an open-loop pole ($K=0$) and ends at an open-loop zero or at infinity ($K\to\infty$).
- A locus branch in the left half-plane means stability. Crossing the imaginary axis marks the critical gain.
- Adding zeros pulls branches left and toward stability. Adding poles pushes them right.
- The method assumes a linear time-invariant (LTI) model with one varying parameter.

### Mathematical Foundation

For a unity-feedback loop with controller gain $K$ and open-loop transfer function $L(s)$, the closed-loop poles are the roots of the characteristic equation:

$$1+KL(s)=0,\qquad L(s)=\frac{N(s)}{D(s)}=\frac{\prod_{i=1}^{m}(s-z_i)}{\prod_{j=1}^{n}(s-p_j)}$$

Equivalently, the characteristic polynomial is $D(s)+KN(s)=0$. A point $s$ lies on the locus for $K>0$ if and only if it satisfies both conditions below.

**Angle condition** (decides whether $s$ is on the locus):

$$\angle L(s)=\sum_{i=1}^{m}\angle(s-z_i)-\sum_{j=1}^{n}\angle(s-p_j)=(2k+1)\cdot180^\circ,\quad k\in\mathbb{Z}$$

**Magnitude condition** (gives the gain at that point):

$$K=\frac{1}{|L(s)|}=\frac{\prod_{j=1}^{n}|s-p_j|}{\prod_{i=1}^{m}|s-z_i|}$$

### Construction Rules

For $K\ge0$, with $n$ open-loop poles and $m$ open-loop zeros ($n\ge m$):

| # | Rule | Statement |
| --- | --- | --- |
| 1 | Branches | The locus has $n$ branches. |
| 2 | Endpoints | Branches start at the poles ($K=0$). $m$ of them end at the zeros, and $n-m$ go to infinity along asymptotes. |
| 3 | Symmetry | The locus is symmetric about the real axis (real-coefficient polynomials). |
| 4 | Real-axis segments | A real-axis point is on the locus if the total number of real poles and zeros to its right is odd. |
| 5 | Asymptote angles | $\theta_k=\dfrac{(2k+1)\,180^\circ}{n-m}$, for $k=0,\dots,n-m-1$ |
| 6 | Asymptote centroid | $\sigma_a=\dfrac{\sum p_j-\sum z_i}{n-m}$ |
| 7 | Breakaway / break-in points | Solutions of $D'(s)N(s)-D(s)N'(s)=0$ that lie on the locus |
| 8 | Departure / arrival angles | See the dedicated section below. |
| 9 | Imaginary-axis crossings | Substitute $s=j\omega$ into $D(s)+KN(s)=0$, or use the Routh array. |
| 10 | Pole-sum invariance | If $n-m\ge2$, the sum of the closed-loop poles equals $\sum p_j$ for all $K$. |

Rule 7 comes from writing $K(s)=-D(s)/N(s)$. Breakaway points are the stationary points of $K(s)$ along the real axis, where $dK/ds=0$. Roots of the equation that are not on the locus are discarded.

### Worked Example: Third-Order Plant

Consider $L(s)=\dfrac{1}{s(s+2)(s+4)}$ with proportional gain $K$, so $n=3$ and $m=0$.

**Step 1: Poles and zeros.** The open-loop poles are $0$, $-2$, $-4$. There are no finite zeros.

**Step 2: Real-axis segments.** The locus lies on $[-2,0]$ and on $(-\infty,-4]$.

**Step 3: Asymptotes.** There are $n-m=3$ asymptotes, at $60^\circ$, $180^\circ$ and $300^\circ$. The centroid is:

$$\sigma_a=\frac{0-2-4}{3}=-2$$

**Step 4: Breakaway point.** With $D(s)=s^3+6s^2+8s$ and $N(s)=1$, $K(s)=-(s^3+6s^2+8s)$. Setting $dK/ds=0$:

$$3s^2+12s+8=0\;\Rightarrow\; s=-2\pm\frac{2}{\sqrt{3}}\approx-0.845\ \text{or}\ -3.155$$

Only $s\approx-0.845$ lies on the locus (inside $[-2,0]$). The gain there is:

$$K=|s||s+2||s+4|=\frac{16}{3\sqrt{3}}\approx3.08$$

**Step 5: Imaginary-axis crossing.** The characteristic polynomial is $s^3+6s^2+8s+K$. The Routh array is:

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $s^3$ | $1$ | $8$ |
| $s^2$ | $6$ | $K$ |
| $s^1$ | $\dfrac{48-K}{6}$ | $0$ |
| $s^0$ | $K$ |  |

The $s^1$ row vanishes at $K_{crit}=48$. The auxiliary polynomial $6s^2+48=0$ gives crossings at $s=\pm j\sqrt{8}\approx\pm j2.83$. The closed loop is stable for $0<K<48$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 450" width="520" height="450" font-family="sans-serif" font-size="11">
<title>Root Locus of L(s) = 1/(s(s+2)(s+4)) (svg_diagram)</title>
<text x="260" y="14" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Root Locus of L(s) = 1/(s(s+2)(s+4)) (svg_diagram)</text>
<line x1="40" y1="230" x2="490" y2="230" stroke="currentColor" stroke-width="1" />
<line x1="360" y1="28" x2="360" y2="434" stroke="currentColor" stroke-width="1" />
<text x="484" y="222" fill="currentColor">Re</text>
<text x="368" y="30" fill="currentColor">Im</text>
<line x1="60" y1="226" x2="60" y2="234" stroke="currentColor" />
<line x1="160" y1="226" x2="160" y2="234" stroke="currentColor" />
<line x1="260" y1="226" x2="260" y2="234" stroke="currentColor" />
<line x1="460" y1="226" x2="460" y2="234" stroke="currentColor" />
<text x="60" y="248" text-anchor="middle" fill="currentColor">-6</text>
<text x="160" y="248" text-anchor="middle" fill="currentColor">-4</text>
<text x="260" y="248" text-anchor="middle" fill="currentColor">-2</text>
<text x="352" y="248" text-anchor="middle" fill="currentColor">0</text>
<text x="460" y="248" text-anchor="middle" fill="currentColor">2</text>
<line x1="260" y1="230" x2="372.6" y2="35" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="260" y1="230" x2="372.6" y2="425" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="360" y1="230" x2="305" y2="134.7" stroke="#f59e0b" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="360" y1="230" x2="305" y2="325.3" stroke="#f59e0b" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="260" y1="230" x2="317.7" y2="230" stroke="#2563eb" stroke-width="3" />
<line x1="58" y1="230" x2="160" y2="230" stroke="#2563eb" stroke-width="3" />
<polygon points="46,230 58,224 58,236" fill="#2563eb" />
<polyline fill="none" stroke="#2563eb" stroke-width="3" stroke-linejoin="round" points="317.7,230 320,201.7 325,178.3 330,161.5 335,147.1 340,134.1 345,121.9 350,110.4 355,99.4 360,88.6 370,67.9 382.5,42.9 386.5,35" />
<polyline fill="none" stroke="#2563eb" stroke-width="3" stroke-linejoin="round" points="317.7,230 320,258.3 325,281.7 330,298.5 335,312.9 340,325.9 345,338.1 350,349.6 355,360.6 360,371.4 370,392.1 382.5,417.1 386.5,425" />
<g stroke="#e11d48" stroke-width="2">
<line x1="354" y1="224" x2="366" y2="236" /><line x1="354" y1="236" x2="366" y2="224" />
<line x1="254" y1="224" x2="266" y2="236" /><line x1="254" y1="236" x2="266" y2="224" />
<line x1="154" y1="224" x2="166" y2="236" /><line x1="154" y1="236" x2="166" y2="224" />
</g>
<circle cx="317.7" cy="230" r="4" fill="#7c3aed" />
<line x1="308" y1="266" x2="317" y2="236" stroke="currentColor" stroke-width="0.8" />
<text x="306" y="278" text-anchor="end" fill="currentColor">breakaway s = -0.845 (K = 3.08)</text>
<circle cx="360" cy="88.6" r="4" fill="#16a34a" />
<circle cx="360" cy="371.4" r="4" fill="#16a34a" />
<text x="396" y="92" fill="currentColor">K = 48, s = +/- j2.83</text>
<circle cx="326.7" cy="172.3" r="4" fill="#f59e0b" />
<circle cx="326.7" cy="287.7" r="4" fill="#f59e0b" />
<line x1="240" y1="143" x2="322" y2="170" stroke="currentColor" stroke-width="0.8" />
<text x="70" y="140" fill="currentColor">design point: K = 8.30, zeta = 0.5</text>
<g stroke="#e11d48" stroke-width="2"><line x1="64" y1="366" x2="74" y2="376" /><line x1="64" y1="376" x2="74" y2="366" /></g>
<text x="86" y="375" fill="currentColor">open-loop pole (K = 0)</text>
<line x1="62" y1="391" x2="76" y2="391" stroke="#2563eb" stroke-width="3" />
<text x="86" y="395" fill="currentColor">root locus branches</text>
<line x1="62" y1="407" x2="76" y2="407" stroke="#6b7280" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="86" y="411" fill="currentColor">asymptotes (60, 180, 300 deg)</text>
<line x1="62" y1="423" x2="76" y2="423" stroke="#f59e0b" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="86" y="427" fill="currentColor">zeta = 0.5 rays</text>
</svg>

**Step 6: Gain for a target damping ratio.** To place the dominant pair at $s=-\sigma\pm j\sqrt{3}\,\sigma$ (that is, $\zeta=0.5$), use rule 10. The third pole is $2\sigma-6$, and the sum of pairwise root products must equal $8$:

$$4\sigma^2+(2\sigma-6)(-2\sigma)=12\sigma=8\;\Rightarrow\;\sigma=\tfrac{2}{3}$$

The dominant poles are therefore $-0.667\pm j1.155$, and the third pole is $-4.667$. The product of the roots gives:

$$K=\frac{224}{27}\approx8.30$$

The third pole is about seven times farther from the imaginary axis than the dominant pair, so a second-order dominant-pole approximation is reasonable here.

**Output** (summary of results)

| Quantity | Value |
| --- | --- |
| Breakaway point / gain | $s\approx-0.845$ / $K\approx3.08$ |
| Critical gain / crossing frequency | $K=48$ / $\omega\approx2.83$ rad/s |
| Gain for $\zeta=0.5$ | $K\approx8.30$ |
| Gain margin at $K=8.30$ | $48/8.30\approx5.79$ (about $15.3$ dB) |
| Velocity constant $K_v=K/8$ | $\approx1.04$ |

### Departure and Arrival Angles

For a complex pole $p_k$, the angle at which the locus departs is found by applying the angle condition to a point infinitesimally close to $p_k$:

$$\phi_d=180^\circ+\sum_{i}\angle(p_k-z_i)-\sum_{j\ne k}\angle(p_k-p_j)$$

For a complex zero $z_k$, the arrival angle is:

$$\phi_a=180^\circ-\sum_{i\ne k}\angle(z_k-z_i)+\sum_{j}\angle(z_k-p_j)$$

**Example**

Let $L(s)=\dfrac{1}{s(s^2+2s+2)}$, with poles at $0$ and $-1\pm j$. For $p=-1+j$:

- Angle from the pole at $0$: $\angle(-1+j)=135^\circ$
- Angle from the pole at $-1-j$: $\angle(2j)=90^\circ$
- $\phi_d=180^\circ-135^\circ-90^\circ=-45^\circ$

The branch leaves $-1+j$ heading down and to the right, then bends toward its $60^\circ$ asymptote. The Routh array of $s^3+2s^2+2s+K$ gives $K_{crit}=4$ and a crossing at $\omega=\sqrt{2}$.

### Mapping Specifications to the s-Plane

For a dominant second-order pair $s=-\zeta\omega_n\pm j\omega_n\sqrt{1-\zeta^2}$ (an approximation that holds when other poles are much faster or cancelled by nearby zeros):

$$\%OS=100\,e^{-\pi\zeta/\sqrt{1-\zeta^2}},\qquad \zeta=\frac{-\ln(\%OS/100)}{\sqrt{\pi^2+\ln^2(\%OS/100)}}$$



$$t_s^{(2\%)}\approx\frac{4}{\zeta\omega_n},\qquad t_p=\frac{\pi}{\omega_n\sqrt{1-\zeta^2}}$$

| Specification | s-plane region |
| --- | --- |
| Settling time $t_s\le T$ | $\text{Re}(s)\le-4/T$ (vertical line) |
| Overshoot $\le\%OS$ | Wedge with half-angle $\cos^{-1}\zeta$ about the negative real axis |
| Natural frequency $\omega_n\ge\omega_0$ | Outside the circle $|s|=\omega_0$ |
| Peak time $t_p\le T$ | $|\text{Im}(s)|\ge\pi/T$ (horizontal lines) |

The intersection of the locus with the permitted region gives the allowable gain range. If the locus never enters that region, a compensator is required.

### Compensator Design

| Modification | Effect on locus | Typical use |
| --- | --- | --- |
| Add a zero (PD, lead) | Pulls branches left and increases the stable gain range | Faster response, more damping |
| Add a pole | Pushes branches right and may reduce $K_{crit}$ | Sensor filtering, derivative roll-off |
| Add an integrator (PI, lag) | Adds a pole at the origin and a nearby zero; the locus changes little away from the origin | Zero steady-state error |
| Pole-zero cancellation | Removes a branch | Simplifies the loop (see caveat below) |

**Example**

Add a PD-type compensator $C(s)=K(s+2)$ to the plant above. The zero cancels the pole at $-2$:

$$L_c(s)=\frac{K(s+2)}{s(s+2)(s+4)}=\frac{K}{s(s+4)}$$

For $K>4$ the poles are $s=-2\pm j\sqrt{K-4}$, a vertical line at $\text{Re}(s)=-2$. For $\zeta=0.5$ we need $\sqrt{K-4}=2\sqrt{3}$, so $K=16$. The poles are $-2\pm j3.46$, giving $t_s\approx2$ s versus about $6$ s before. The velocity constant improves to $K_v=16/4=4$.

**Key Points**

- Cancellation relies on an exact plant model. If the plant pole drifts, a nearby pole-zero doublet remains in the closed loop.
- A pure derivative term is improper, so real implementations use a filtered derivative, $K_d s/(\tau s+1)$, which adds a high-frequency pole.
- Design iteration is typically: choose compensator structure, plot the locus, select $K$ by the magnitude condition, then verify with time-domain simulation.

```mermaid
flowchart TD
    A["Plant model G(s) and controller structure C(s)"] --> B["Form L(s) = C(s)G(s) and isolate gain K"]
    B --> C["Plot root locus"]
    C --> D{"Specs met for some K?"}
    D -- "Yes" --> E["Select K with magnitude condition"]
    D -- "No" --> F["Add compensator poles or zeros"]
    F --> B
    E --> G["Verify: step response, gain and phase margins"]
    G --> H{"Robust to model uncertainty?"}
    H -- "Yes" --> I["Implement and deploy"]
    H -- "No" --> F
```

### Extensions

**Negative gain (complementary locus).** For $K<0$ the angle condition becomes $\angle L(s)=k\cdot360^\circ$. Real-axis segments lie to the left of an even number of poles and zeros. Asymptote angles become $\theta_k=\dfrac{k\cdot360^\circ}{n-m}$.

**Parameter locus.** Any parameter $\alpha$ that enters the characteristic polynomial linearly can be plotted. Rearrange the characteristic equation into the form $1+\alpha\,\dfrac{P(s)}{Q(s)}=0$ and apply the same rules to $P(s)/Q(s)$. Varying two parameters gives a family of loci called a root contour.

**Time delay.** A delay $e^{-sT_d}$ is not rational. A first-order Padé approximation replaces it with:

$$e^{-sT_d}\approx\frac{1-sT_d/2}{1+sT_d/2}$$

This introduces a right-half-plane zero at $s=2/T_d$ that attracts a branch into the unstable region and limits the maximum stable gain. Higher-order Padé approximations improve fidelity at the cost of more poles and zeros.

**Discrete-time systems.** For a sampled loop with $z=e^{sT}$, the same construction rules apply to $1+KL(z)=0$, but stability requires all closed-loop poles inside the unit circle $|z|=1$. Constant-$\zeta$ curves become logarithmic spirals in the $z$-plane. Each added sample of delay contributes a pole at $z=0$, which tends to lower the maximum stable gain.

### Software Implementation

**Python (NumPy, SciPy, Matplotlib):** a version-independent computation that sweeps the gain and finds roots directly.

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import brentq

# L(s) = 1 / (s (s + 2)(s + 4))  ->  D(s) = s^3 + 6 s^2 + 8 s
num = np.array([1.0])
den = np.poly([0.0, -2.0, -4.0])

def closed_loop_poles(K):
    return np.roots(np.polyadd(den, K * num))

gains = np.concatenate([np.linspace(0, 10, 400), np.linspace(10, 120, 1200)])
branches = np.array([closed_loop_poles(K) for K in gains])

# Critical gain from the Routh condition for s^3 + a2 s^2 + a1 s + K
K_crit = den[1] * den[2]  # 6 * 8 = 48

# Gain at which the complex pair has zeta = 0.5
def zeta_dominant(K):
    r = closed_loop_poles(K)
    c = r[r.imag > 1e-9]
    return float((-c.real / np.abs(c))[0])

K_zeta = brentq(lambda K: zeta_dominant(K) - 0.5, 3.2, 47.0)

print(f"K_crit = {K_crit:.1f}")
print(f"K (zeta = 0.5) = {K_zeta:.3f}")
print("Poles at that gain:", np.round(closed_loop_poles(K_zeta), 3))

fig, ax = plt.subplots(figsize=(7, 6))
ax.plot(branches.real, branches.imag, ".", markersize=2)
poles = np.roots(den)
ax.plot(poles.real, poles.imag, "kx", markersize=9)
ax.axhline(0, color="gray", lw=0.5)
ax.axvline(0, color="gray", lw=0.5)
ax.set_xlabel("Real axis")
ax.set_ylabel("Imaginary axis")
ax.set_title("Root locus of 1/(s(s+2)(s+4))")
ax.grid(True, alpha=0.3)
plt.show()
```

**Output**



```
K_crit = 48.0
K (zeta = 0.5) = 8.296
Poles at that gain: [-4.667+0.j    -0.667+1.155j -0.667-1.155j]
```

(Root ordering and complex-number formatting may vary by NumPy version.)

**python-control:** a higher-level interface. Function names differ across releases, so check the installed version's documentation.

```python
import control as ct

L = ct.tf([1], [1, 6, 8, 0])
ct.root_locus_plot(L)   # python-control 0.10 and later; older releases use ct.root_locus(L)
```

**MATLAB (Control System Toolbox):**

```matlab
L = tf(1, [1 6 8 0]);
rlocus(L);              % plot the locus
sgrid(0.5, []);         % overlay the zeta = 0.5 line
[K, p] = rlocfind(L);   % interactive: click a point to get K and the poles
```

### Application to CPS & Industry 4.0

Root locus analysis is used in cyber-physical systems wherever a physical process is regulated by a digital controller whose gain must be chosen against a model of the plant.

- **Servo and motion control:** Axis position loops in CNC machines, robots and pick-and-place cells are often modeled as an integrator or a first- or second-order lag. The locus shows how far the position-loop gain can be raised before drive and mechanical dynamics destabilize the axis.
- **Process control:** Thermal loops (injection-molding barrels, ovens, reactors) are typically first-order-plus-dead-time plants. A Padé-approximated locus shows how transport delay limits achievable bandwidth.
- **Networked and sampled control:** Fieldbus and network latency, scan-cycle time in PLCs, and sampling period all add delay. In the $z$-plane, this additional delay shifts the locus toward the unit circle and reduces the stable gain range, so locus analysis helps set cycle-time budgets for a control task.
- **Digital twins and model-based tuning:** A twin that identifies updated plant parameters can recompute the locus as a parameter locus, showing how wear, payload changes or fluid properties move the poles and shrink the gain margin.
- **Gain scheduling:** For plants whose dynamics change with operating point, the locus is computed at each linearization point to verify that the scheduled gains stay within a safe margin across the range.

### Limitations and Pitfalls

- The method applies to LTI models, so nonlinearities such as saturation, backlash and stiction require separate analysis.
- Only one parameter varies at a time. Multi-parameter studies need root contours or other methods.
- The locus gives no direct view of gain and phase margin or of sensitivity to unmodeled high-frequency dynamics. Frequency-domain checks are normally paired with it.
- Dominant-pole approximations can mislead when closed-loop zeros or slow non-dominant poles significantly shape the step response.
- [Inference] For very high-order models, numerical root computation can become ill-conditioned, so results should be cross-checked with a reduced-order model or time-domain simulation.
- Behavior of plotting functions and defaults varies between software versions and toolboxes.

**Conclusion**

Root locus analysis connects a single tunable gain to the full set of closed-loop pole locations. A small set of geometric rules (endpoints, asymptotes, real-axis segments, breakaway points, angles of departure, and imaginary-axis crossings) yields a reliable sketch of the locus. The magnitude condition then converts a chosen pole location into a gain. Combined with the mapping from time-domain specifications to $s$-plane regions, this supports direct compensator design and gives a clear picture of how delay, sampling and added dynamics reduce stability margins in digitally controlled industrial systems.

### Related Topics

**Related Topics**

- Routh–Hurwitz stability criterion
- Bode plots, gain margin and phase margin
- Nyquist stability criterion
- PID tuning (Ziegler–Nichols, pole placement)
- Lead and lag compensator design
- Discrete-time control and z-plane design
- Time-delay systems and Padé approximation
- Sensitivity functions and robustness
- Gain scheduling and digital-twin-based tuning
- State-space pole placement and observers