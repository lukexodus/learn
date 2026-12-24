## Fuzzy Logic Control

Fuzzy Logic Control (FLC) is a rule-based nonlinear control technique built on fuzzy set theory, introduced by Zadeh in 1965. It encodes operator or expert knowledge as linguistic IF–THEN rules such as "IF the error is large and positive AND the error is not changing THEN increase the valve opening a lot". Overlapping membership functions turn these rules into a smooth, deterministic nonlinear mapping from measurements to control actions. FLC is attractive for plants that are hard to model precisely but well understood by operators, and in CPS it also appears as a supervisory layer (gain adaptation, mode selection, health assessment) on top of conventional loops.

### Overview and Motivation

Classical controllers need a model or a tuning procedure that assumes near-linear behavior. Many industrial processes have nonlinearities, dead time, and operating-point variation, and their experts hold qualitative control knowledge. FLC provides a systematic way to turn that knowledge into an executable, inspectable control law.

**Key Points**

- A fuzzy controller is a **static nonlinear function** (for error-based structures such as PD or incremental PI) whose shape is defined by membership functions, a rule base, and scaling gains.
- The four stages are **fuzzification**, **rule evaluation (inference)**, **aggregation**, and **defuzzification**, usually wrapped in input and output scaling gains.
- Two main inference styles exist: **Mamdani** (fuzzy consequents, intuitive) and **Takagi–Sugeno (TS)** (functional consequents, suited to analysis and synthesis).
- Fuzzy controllers carry no built-in stability or performance guarantee. Stability needs separate analysis (sector bounds, circle criterion, or LMIs for TS models).
- The scaling gains act like conventional controller gains and are typically the most sensitive tuning parameters.
- The number of rules grows exponentially with the number of inputs ($m^n$ for $m$ labels and $n$ inputs).
- Typical uses: HVAC, kilns and furnaces, wastewater and chemical process loops, cranes, elevators, AGV steering and obstacle avoidance, photovoltaic maximum power point tracking, and fuzzy supervisors that adapt PID gains.

### Fuzzy Set Foundations

#### Fuzzy Sets and Linguistic Variables

A **fuzzy set** $A$ on a universe of discourse $X$ is defined by a membership function $\mu_A : X \to [0,1]$. In contrast with a crisp set, an element can belong partially. A **linguistic variable** takes values that are words ("Negative Big", "Zero", "Positive Small"), each represented by a fuzzy set over the underlying numeric variable.

Common membership function shapes:

| Shape | Definition | Use |
| --- | --- | --- |
| Triangular | $\mu(x)=\max\!\Big(\min\!\Big(\dfrac{x-a}{b-a},\dfrac{c-x}{c-b}\Big),0\Big)$ | Most common, cheap to compute |
| Trapezoidal | Triangular with a flat top between $b$ and $c$ | Saturating regions, shoulders |
| Gaussian | $\mu(x)=\exp\!\Big(-\dfrac{(x-c)^2}{2\sigma^2}\Big)$ | Smooth surfaces, differentiable for learning |
| Sigmoidal | $\mu(x)=\dfrac{1}{1+e^{-a(x-c)}}$ | Open-ended "large" or "small" sets |
| Singleton | $\mu(x)=1$ at one point, 0 elsewhere | Output constants for embedded use |

#### Fuzzy Operators

| Operation | Typical choices |
| --- | --- |
| AND (t-norm) | $\min(\mu_A,\mu_B)$ or product $\mu_A\mu_B$ |
| OR (s-norm) | $\max(\mu_A,\mu_B)$ or probabilistic sum $\mu_A+\mu_B-\mu_A\mu_B$ |
| NOT | $1-\mu_A$ |

A **partition of unity** over an input (memberships that sum to 1 at every point, as in overlapping triangles whose neighbors meet at the peaks) guarantees smooth interpolation between rules and avoids gaps where no rule fires.

### Architecture of a Fuzzy Controller

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 270" width="740" height="270" role="img">
<title>Fuzzy logic controller loop (svg_diagram)</title>
<text x="370" y="18" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Fuzzy Logic Controller Loop (svg_diagram)</text>
<rect x="270" y="40" width="95" height="40" rx="6" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="317" y="58" text-anchor="middle" font-size="12" fill="currentColor">Rule base</text>
<text x="317" y="73" text-anchor="middle" font-size="10" fill="currentColor">IF … THEN …</text>
<line x1="317" y1="80" x2="317" y2="108" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<circle cx="35" cy="140" r="11" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="29" y="144" font-size="12" fill="currentColor">+</text>
<text x="40" y="160" font-size="12" fill="currentColor">−</text>
<line x1="5" y1="140" x2="23" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<text x="5" y="130" font-size="11" fill="currentColor">r</text>
<line x1="46" y1="140" x2="73" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<text x="42" y="128" font-size="10" fill="currentColor">e, Δe</text>
<rect x="75" y="110" width="85" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="117" y="136" text-anchor="middle" font-size="12" fill="currentColor">Scaling</text>
<text x="117" y="152" text-anchor="middle" font-size="10" fill="currentColor">e/Ge, Δe/Gde</text>
<line x1="160" y1="140" x2="173" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<rect x="175" y="110" width="85" height="60" rx="6" fill="none" stroke="#2a7ae2" stroke-width="2" />
<text x="217" y="144" text-anchor="middle" font-size="12" fill="currentColor">Fuzzifier</text>
<line x1="260" y1="140" x2="273" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<rect x="275" y="110" width="85" height="60" rx="6" fill="none" stroke="#2a7ae2" stroke-width="2" />
<text x="317" y="136" text-anchor="middle" font-size="12" fill="currentColor">Inference</text>
<text x="317" y="152" text-anchor="middle" font-size="10" fill="currentColor">firing strengths</text>
<line x1="360" y1="140" x2="373" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<rect x="375" y="110" width="90" height="60" rx="6" fill="none" stroke="#2a7ae2" stroke-width="2" />
<text x="420" y="144" text-anchor="middle" font-size="12" fill="currentColor">Defuzzifier</text>
<line x1="465" y1="140" x2="478" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<rect x="480" y="110" width="90" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="525" y="136" text-anchor="middle" font-size="12" fill="currentColor">Gu · Σ</text>
<text x="525" y="152" text-anchor="middle" font-size="10" fill="currentColor">output gain + integrate</text>
<line x1="570" y1="140" x2="583" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<rect x="585" y="110" width="80" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="625" y="144" text-anchor="middle" font-size="12" fill="currentColor">Plant</text>
<line x1="665" y1="140" x2="725" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<text x="710" y="130" font-size="11" fill="currentColor">y</text>
<path d="M695,140 L695,230 L35,230 L35,153" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#flcarr)" />
<text x="370" y="250" text-anchor="middle" font-size="11" fill="currentColor">The fuzzy block maps (e, Δe) to an incremental control action; scaling gains set the effective loop gain</text>
</svg>

#### Stages

1. **Fuzzification**: each crisp input (normalized to a standard range such as $[-1,1]$) is converted to a vector of membership degrees in the input fuzzy sets.
2. **Rule evaluation**: for each rule, the antecedent memberships are combined with the AND operator into a **firing strength** $w_k$.
3. **Aggregation / implication**: the rule consequents are weighted by $w_k$ and combined.
4. **Defuzzification**: the aggregated fuzzy output is converted to a crisp control value.
5. **Output scaling**: the result is multiplied by an output gain and, for incremental structures, integrated.

```mermaid
flowchart TD
    A["Define inputs, output, and operating ranges"] --> B["Choose controller structure: PD, incremental PI, supervisor, or TS"]
    B --> C["Select number and shape of membership functions"]
    C --> D["Build rule base from expert knowledge or data"]
    D --> E["Choose inference method and defuzzification"]
    E --> F["Set scaling gains: Ge, Gde, Gu"]
    F --> G["Inspect control surface: monotonic, smooth, complete"]
    G --> H["Simulate with delay, saturation, noise, sampling"]
    H --> I{"Specs met?"}
    I -- "No" --> J["Adjust scaling, MFs, rule consequents"]
    J --> G
    I -- "Yes" --> K["Implement as lookup table or embedded inference, test on hardware"]
```

### Inference Methods

#### Mamdani Inference

A Mamdani rule has the form: IF $e$ is $A_i$ AND $\dot e$ is $B_j$ THEN $u$ is $C_{ij}$. For rule $k$ the firing strength is

$$w_k = \min\big(\mu_{A_i}(e),\ \mu_{B_j}(\dot e)\big)$$

The consequent set is clipped at $w_k$ (min implication), and the clipped sets are aggregated by union (max):

$$\mu_C(u) = \max_k \min\big(w_k,\ \mu_{C_k}(u)\big)$$

**Centroid (center of gravity) defuzzification**:

$$u^* = \frac{\int u\,\mu_C(u)\,du}{\int \mu_C(u)\,du}$$

When the consequents are **singletons** $c_k$, the centroid reduces to a weighted average, which is cheap and embedded-friendly:

$$u^* = \frac{\sum_k w_k\,c_k}{\sum_k w_k}$$

#### Takagi–Sugeno (TS) Inference

TS rules have functional consequents (Takagi and Sugeno, 1985). For an input vector $\mathbf{x}$,

$$\text{IF } x_1 \text{ is } A_1^k \text{ AND } \dots \text{ AND } x_n \text{ is } A_n^k \ \text{THEN}\ u_k = \mathbf{a}_k^T\mathbf{x} + b_k$$

and the output is the firing-strength-weighted average $u = \sum_k w_k u_k \big/ \sum_k w_k$. A zero-order TS model ($u_k = b_k$) coincides with Mamdani using singleton consequents.

| Aspect | Mamdani | Takagi–Sugeno |
| --- | --- | --- |
| Consequent | Fuzzy set | Constant or linear function |
| Interpretability | High, linguistic outputs | Moderate, local linear models |
| Computation | Higher (aggregation, centroid) unless singletons | Low (weighted average) |
| Analysis and synthesis | Mostly simulation-based | Amenable to Lyapunov/LMI methods |
| Typical use | Expert-knowledge controllers, supervisors | Model-based fuzzy control, identification, ANFIS |

#### Other Defuzzifiers

| Method | Description | Notes |
| --- | --- | --- |
| Centroid | Area-weighted mean | Smooth but costly |
| Bisector | Point splitting area in half | Similar to centroid |
| Mean / smallest / largest of maximum | Based on the highest membership plateau | Discontinuous, can cause jitter |
| Weighted average (singletons) | $\sum w_kc_k/\sum w_k$ | Cheap, widely used in embedded code |

### Fuzzy Controller Structures

| Structure | Inputs | Output | Remarks |
| --- | --- | --- | --- |
| Fuzzy P | $e$ | $u$ | Steady-state error remains |
| Fuzzy PD | $e,\dot e$ | $u$ | Good damping; no integral action |
| Incremental fuzzy PI | $e,\Delta e$ | $\Delta u$, then $u_k=u_{k-1}+\Delta u_k$ | Integral action by construction, inherent anti-windup when $u$ is clamped |
| Fuzzy PID | $e,\Delta e,\Delta^2 e$ | $\Delta u$ | 3-D rule base, rule explosion; often split into parallel PI and PD |
| Fuzzy supervisor | Performance indicators | PID gains or setpoint | Preserves a known-good base loop |
| TS state feedback | State or scheduling variables | $u=-\sum h_jF_jx$ | Model-based, LMI synthesis |

#### Incremental Fuzzy PI

With sampling period $T_s$, error $e_k = r_k - y_k$, and $\Delta e_k = e_k - e_{k-1}$:

$$\Delta u_k = G_u\,F\!\left(\frac{e_k}{G_e},\ \frac{\Delta e_k}{G_{\Delta e}}\right), \qquad u_k = \mathrm{clip}\big(u_{k-1}+\Delta u_k,\ u_{min},\ u_{max}\big)$$

where $F$ is the normalized fuzzy mapping (inputs clipped to $[-1,1]$), and $G_e$, $G_{\Delta e}$, $G_u$ are the scaling gains. In the central region where $F$ is approximately additive with slope $s_0$ along each input,

$$\Delta u_k \approx G_u s_0\left(\frac{e_k}{G_e} + \frac{\Delta e_k}{G_{\Delta e}}\right) \ \Rightarrow\ K_p \approx \frac{G_u s_0}{G_{\Delta e}},\quad K_i T_s \approx \frac{G_u s_0}{G_e}$$

This gives a starting point by matching a linear PI. Away from the center the mapping becomes nonlinear and saturates.

#### Rule Table Example

A common symmetric 7×7 rule base for an error-based controller uses the "sum" rule, where the output label index is the clipped sum of the input label indices (labels NB, NM, NS, ZE, PS, PM, PB map to $-3,\dots,3$):

| $e$ \ $\Delta e$ | NB | NM | NS | ZE | PS | PM | PB |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **NB** | NB | NB | NB | NB | NM | NS | ZE |
| **NM** | NB | NB | NB | NM | NS | ZE | PS |
| **NS** | NB | NB | NM | NS | ZE | PS | PM |
| **ZE** | NB | NM | NS | ZE | PS | PM | PB |
| **PS** | NM | NS | ZE | PS | PM | PB | PB |
| **PM** | NS | ZE | PS | PM | PB | PB | PB |
| **PB** | ZE | PS | PM | PB | PB | PB | PB |

If the output singletons are placed at the same relative positions as the input centers, this table reproduces a saturated linear PI law. The controller is nonlinear only if the output singleton spacing, the input membership spacing, or the rule table departs from that symmetric linear pattern. This is the lever for designing genuinely nonlinear surfaces, for example lower gain near the setpoint and higher gain for large errors.

#### Fuzzy Supervisory Tuning

A fuzzy supervisor adjusts the gains of a conventional PID according to the loop state. A widely used heuristic rule is "IF $e$ is large AND $\Delta e$ is small THEN increase $K_p$, decrease $K_i$", reflecting the intent to act strongly on large errors while limiting integral windup. Such heuristics are starting points and require validation on the specific loop. The base controller remains in charge, which eases commissioning and safety review.

### Takagi–Sugeno Model-Based Design

A TS fuzzy model represents a nonlinear plant as a membership-weighted blend of local linear systems:

$$\dot x = \sum_{i=1}^{r} h_i(z)\,\big(A_i x + B_i u\big), \qquad h_i(z) \ge 0,\ \ \sum_i h_i(z) = 1$$

where $z$ is a vector of measurable premise variables. This is a **polytopic Linear Parameter Varying (LPV) model**, that is, a linear system whose matrices are convex combinations of vertex matrices with time-varying weights. **Parallel Distributed Compensation (PDC)** assigns one linear feedback gain per rule and blends them with the same weights:

$$u = -\sum_{j=1}^{r} h_j(z)\,F_j\,x \quad\Rightarrow\quad \dot x = \sum_{i=1}^{r}\sum_{j=1}^{r} h_i h_j\,(A_i - B_iF_j)\,x$$

Let $G_{ij} = A_i - B_iF_j$. A standard sufficient condition (Tanaka and Wang) for quadratic stability is the existence of a single $P = P^T > 0$ with

$$G_{ii}^TP + PG_{ii} < 0, \qquad \Big(\tfrac{G_{ij}+G_{ji}}{2}\Big)^TP + P\,\tfrac{G_{ij}+G_{ji}}{2} < 0\ \ (i<j)$$

With the change of variables $X = P^{-1}$, $M_j = F_jX$ the conditions become LMIs. A common $P$ for all rules can be conservative, so the feasibility of the LMIs depends on the model and the number of rules.

### Design Procedure

1. **Define variables and ranges.** Select inputs (error, change of error, possibly the process variable) and the output (control or control increment). Set the physical ranges that define the scaling gains.
2. **Choose the number of labels.** Odd counts (3, 5, 7) with a ZE label centered on the setpoint are common. More labels give finer shaping but more parameters.
3. **Shape the membership functions.** Use about 50% overlap between neighbors (partition of unity). Finer spacing near zero increases resolution around the setpoint.
4. **Build the rule base.** Use expert knowledge, a phase-plane reasoning argument (rules drive the state toward the origin), or data. Ensure completeness (every input combination fires at least one rule) and consistency (no contradicting rules).
5. **Select inference and defuzzification.** Singleton consequents with weighted-average output are the usual embedded choice.
6. **Tune the scaling gains.** Match to a linear PI/PD in the central region, then adjust nonlinear shaping. The output gain $G_u$ acts like the overall loop gain.
7. **Inspect the control surface.** It should be smooth and monotone in the intended directions, with no flat regions inside the operating range unless intended.
8. **Validate in simulation** with delay, actuator limits, noise, and sampling effects before commissioning.

**Data-driven tuning.** ANFIS (Adaptive Neuro-Fuzzy Inference System, Jang) fits a TS model to data by combining least-squares estimation of the linear consequent parameters with gradient-based adaptation of the membership function parameters. Clustering and evolutionary algorithms are also used to generate and tune rule bases.

### Stability and Analysis

- **Error-based structures as static nonlinearities.** For a fuzzy PD with a linear plant, the controller is a static nonlinear map. If it lies in a sector $[\alpha,\beta]$ (that is, $\alpha\sigma^2 \le \sigma\phi(\sigma)\le \beta\sigma^2$), absolute stability can be assessed with the **circle criterion**: the Nyquist locus of the linear part must avoid a critical disk determined by $\alpha$ and $\beta$.
- **Describing function analysis** can predict limit cycles caused by saturation or coarse partitions.
- **TS and PDC designs** have Lyapunov/LMI certificates as above, within the validity of the TS model.
- **Rule-base reasoning alone offers no guarantee.** Good practice combines rule-based design with sector or Lyapunov arguments, and with extensive simulation.
- A **uniform triangular partition** with singleton consequents interpolates between the rule-table nodes. With product AND the interpolation is multilinear between grid nodes.

### Worked Example: Fuzzy PI Level Control

**Example**

A tank with a square-law valve and 1.5 s transport delay:

$$A\,\dot h = c\,u^2 - k\sqrt{h}, \qquad A=2,\ c=4,\ k=2,\ u\in[0,1]$$

The controller runs at $T_s = 0.1$ s. Four setpoint steps are applied in sequence (0.25 → 1 → 4 → 1 → 0.25), 40 s each, starting from equilibrium. The equilibrium valve opening is $u_{eq}(h) = \sqrt{k\sqrt h/c}$, so reaching $h = 4$ requires $u = 1$ (fully open). Three incremental controllers are compared:

- **PI (cost-optimal)**: $K_p = 0.30$, $K_i = 0.09$, selected by a coarse grid search over $K_p\in\{0.05,0.08,0.12,0.16,0.2,0.3\}$ and $K_i\in\{0.02,0.04,0.06,0.09,0.12,0.18\}$ minimizing total IAE (integral of absolute error) plus 0.2 times the maximum overshoot. The optimum lies on the grid edge, so a wider search might improve it.
- **PI (conservative)**: $K_p = 0.12$, $K_i = 0.04$, a hand-picked lower-overshoot point from the same grid.
- **Fuzzy PI**: 7×7 rule base from the table above, triangular memberships, min-AND, singleton consequents at $[-1,-0.6,-0.25,0,0.25,0.6,1]$, and $G_e = 2.0$, $G_{\Delta e} = 0.1$, $G_u = 0.02$, selected by a coarse grid search with the same cost over $G_e\in\{1,1.5,2,3\}$, $G_{\Delta e}\in\{0.05,0.1,0.2,0.4\}$, $G_u\in\{0.01,0.02,0.04,0.08\}$.

```python
import numpy as np

# ---------------- Plant: nonlinear tank, square-law valve, 1.5 s transport delay ----------------
A_t, c_v, k_o = 2.0, 4.0, 2.0          # A*h' = c*u^2 - k*sqrt(h)
Ts, sub, delay_n = 0.1, 10, 15         # controller period, plant substeps, delay in samples
seg_T = 40.0                           # seconds per setpoint segment
levels = [0.25, 1.0, 4.0, 1.0, 0.25]   # four setpoint steps

def u_eq(h): return np.sqrt(k_o*np.sqrt(h)/c_v)

# ---------------- Fuzzy PI: 7x7 rule base, triangular MFs, min-AND, singleton consequents ----------------
IN_C  = np.array([-1, -2/3, -1/3, 0, 1/3, 2/3, 1])                  # NB NM NS ZE PS PM PB
OUT_C = np.array([-1.0, -0.6, -0.25, 0.0, 0.25, 0.6, 1.0])          # output singletons
IDX = np.arange(-3, 4)
RULES = np.clip(IDX[:, None] + IDX[None, :], -3, 3) + 3             # output label = clip(i + j)

def memberships(x, centers):
    c = np.asarray(centers, float); x = float(np.clip(x, c[0], c[-1]))
    mu = np.zeros(len(c)); j = int(np.searchsorted(c, x, side="right")) - 1
    j = min(max(j, 0), len(c) - 2)
    t = (x - c[j])/(c[j+1] - c[j]); mu[j] = 1 - t; mu[j+1] = t
    return mu

def fuzzy_surface(en, den):
    w = np.minimum.outer(memberships(en, IN_C), memberships(den, IN_C))
    return (w*OUT_C[RULES]).sum()/w.sum()

CTRL = {
    "PI (cost-optimal)": dict(kind="pi",    Kp=0.30, Ki=0.09),
    "PI (conservative)": dict(kind="pi",    Kp=0.12, Ki=0.04),
    "Fuzzy PI":          dict(kind="fuzzy", Ge=2.0, Gde=0.1, Gu=0.02),
}

def run(p):
    n_seg = len(levels) - 1; n = int(n_seg*seg_T/Ts)
    h = levels[0]; u = u_eq(h); buf = [u]*delay_n; e_prev = 0.0
    hist = np.zeros((n, 3))
    for k in range(n):
        t = k*Ts; r = levels[1 + min(int(t//seg_T), n_seg - 1)]
        e = r - h; de = e - e_prev; e_prev = e
        if p["kind"] == "pi":
            du = p["Kp"]*de + p["Ki"]*Ts*e                           # incremental PI
        else:
            du = p["Gu"]*fuzzy_surface(np.clip(e/p["Ge"], -1, 1), np.clip(de/p["Gde"], -1, 1))
        u = float(np.clip(u + du, 0.0, 1.0))                         # clamped state = anti-windup
        buf.append(u); ua = buf.pop(0)                               # transport delay
        dt = Ts/sub
        for _ in range(sub):
            f = lambda hh: (c_v*ua**2 - k_o*np.sqrt(max(hh, 0.0)))/A_t
            k1 = f(h); k2 = f(h + 0.5*dt*k1); k3 = f(h + 0.5*dt*k2); k4 = f(h + dt*k3)
            h += dt/6*(k1 + 2*k2 + 2*k3 + k4)
        hist[k] = [t, h, r]
    return hist

def seg_metrics(hist):
    rows = []
    for s in range(len(levels) - 1):
        m = (hist[:,0] >= s*seg_T) & (hist[:,0] < (s+1)*seg_T)
        t, y, r = hist[m,0] - s*seg_T, hist[m,1], hist[m,2][0]
        step = r - levels[s]
        os_ = (y.max() - r)/abs(step)*100 if step > 0 else (r - y.min())/abs(step)*100
        outside = np.where(np.abs(y - r) > 0.02*abs(step))[0]
        ts = t[outside[-1]] if len(outside) else 0.0
        rows.append((os_ if os_ > 0 else 0.0, ts, np.sum(np.abs(y - r))*Ts))
    return rows

print("%-18s %-12s %12s %12s %9s" % ("controller", "step", "overshoot %", "settle [s]", "IAE"))
for name, p in CTRL.items():
    rows = seg_metrics(run(p))
    for s, (os_, ts, iae) in enumerate(rows):
        print("%-18s %4.2f -> %4.2f %12.2f %12.1f %9.3f" % (name, levels[s], levels[s+1], os_, ts, iae))
    print("%-18s %-12s %12.2f %12s %9.3f" % (name, "total/max", max(r[0] for r in rows), "", sum(r[2] for r in rows)))

print("\nFuzzy PI control surface F(e_n, de_n) at selected points:")
for en in (0.0, 0.25, 0.5, 1.0):
    print("  e_n = %4.2f:" % en, "  ".join("de_n=%5.2f -> %6.3f" % (d, fuzzy_surface(en, d)) for d in (-0.5, 0.0, 0.5)))
```

**Output**

Each cell shows overshoot (%) / 2% settling time (s) / IAE:

| Step | PI (cost-optimal) | PI (conservative) | Fuzzy PI |
| --- | --- | --- | --- |
| 0.25 → 1.00 | 19.04 / 20.1 / 2.957 | 0.00 / 22.5 / 5.100 | 0.00 / 13.1 / 4.140 |
| 1.00 → 4.00 | 0.00 / 16.4 / 15.374 | 0.00 / 16.2 / 15.019 | 0.00 / 16.9 / 17.228 |
| 4.00 → 1.00 | 19.36 / 20.0 / 10.414 | 8.99 / 11.4 / 9.797 | 6.73 / 12.3 / 12.240 |
| 1.00 → 0.25 | 6.09 / 15.8 / 2.308 | 0.00 / 35.8 / 4.958 | 0.00 / 20.2 / 4.052 |
| Max overshoot / total IAE | 19.36 % / 31.054 | 8.99 % / 34.874 | 6.73 % / 37.660 |

Fuzzy PI control surface $F(e_n,\Delta e_n)$ at selected points:

| $e_n$ | $\Delta e_n=-0.5$ | $\Delta e_n=0$ | $\Delta e_n=0.5$ |
| --- | --- | --- | --- |
| 0.00 | −0.425 | 0.000 | 0.425 |
| 0.25 | −0.225 | 0.188 | 0.675 |
| 0.50 | 0.000 | 0.425 | 0.900 |
| 1.00 | 0.425 | 1.000 | 1.000 |

**Interpretation**

- No controller dominates. The cost-optimal PI has the lowest total IAE but 19% overshoot. The conservative PI cuts overshoot to 9% but becomes slow on the low-level steps (22.5 s and 35.8 s). The fuzzy PI keeps overshoot at 6.7% and settles the low-level steps in 13.1 s and 20.2 s, at the price of higher total IAE.
- [Inference] The fuzzy result is consistent with its nonlinear gain shaping: the surface slope along the axes is 0.75 near the origin (for example $F(0.25,0)=0.188$) and larger toward the edges, so the controller is gentler near the setpoint and stronger for large errors. This is a hypothesis drawn from the surface, not a separately tested result.
- Using the small-signal relation with $s_0 \approx 0.75$, the fuzzy controller's central gains are roughly $K_p \approx 0.15$ and $K_i \approx 0.075$, in the same range as the PI gains. This estimate is approximate because the surface is not exactly additive off the axes.
- The 1 → 4 step behaves similarly for all controllers (about 16 s). The target $h=4$ needs $u_{eq}=1$ (fully open), so the valve saturates and the final approach follows the plant's own time constant of about 4 s near full opening (a 2% settling time of about 15.6 s). Differences in IAE there come from how fast $u$ reaches its limit.
- The fuzzy controller is not a free improvement: it trades IAE for reduced overshoot with a different shape of response. Results depend on the coarse tuning grids, the delay, the sampling period, and the plant, so they should not be generalized.

### Implementation in CPS and Industry 4.0

- **Lookup-table implementation.** Precompute $F$ on a grid and use bilinear interpolation online. Execution time is then constant and independent of rule count, which suits PLC scan cycles and microcontrollers. The grid resolution must be fine enough to represent the membership breakpoints.
- **Standards and tools.** IEC 61131-7 defines a Fuzzy Control Language (FCL) for PLC programming, and some PLC platforms support it. Common design tools include the MATLAB Fuzzy Logic Toolbox, the Python package scikit-fuzzy, and the FuzzyLite C++ library. Verify the exact capabilities of the target platform.
- **Fixed-point arithmetic.** Triangular memberships and singleton consequents map well to integer arithmetic. Check quantization of the scaling gains.
- **Supervisory use.** Fuzzy inference can estimate a machine health index from vibration, temperature, and current features, and can schedule PID gains or select operating modes. These roles keep a conventional loop as the safety baseline.
- **Interpretability and review.** Rule bases are readable by operators and reviewers, which helps commissioning and audit. Interpretability does not replace formal verification.
- **Operating-point coverage.** Fuzzy partitions are defined over normalized ranges. Clamp inputs, and decide explicitly what happens when sensor values leave the range.

### Comparison with Related Approaches

| Aspect | Fuzzy control | PID | Gain scheduling | Model predictive control |
| --- | --- | --- | --- | --- |
| Model needed | Optional (knowledge or data) | Optional | Linearized model family | Explicit model |
| Nonlinearity handling | Built into the control surface | Limited | Via scheduling variable | Model-based |
| Constraint handling | Indirect (clamping) | Indirect | Indirect | Explicit |
| Guarantees | Need separate analysis (TS/LMI possible) | Linear analysis | Local, slow variation | Recursive feasibility possible |
| Computation | Low with lookup | Very low | Low | High |
| Tuning effort | Many parameters, scaling gains sensitive | Few | Moderate | Moderate to high |

### Common Pitfalls

- **Rule explosion**: $m^n$ rules for $n$ inputs. Prefer two-input structures or hierarchical/parallel decomposition.
- **Too little overlap** between membership functions creates plateaus or jumps in the control surface and limit cycles near the setpoint.
- **No integral action** in a fuzzy PD leaves steady-state error. Use an incremental PI structure or an explicit integrator.
- **Scaling gains treated as an afterthought**: clipping at the universe edges can silently saturate the controller.
- **Contradictory or incomplete rules** in hand-built tables.
- **Ignoring delay and sampling** when matching to a linear design. The worked example shows how dead time forces conservative gains.
- **Assuming stability from the rule base alone**. Check with simulation, sector or Lyapunov methods, or switch to a TS/LMI design.
- **Overfitting data-driven rule bases** (for example ANFIS) to a narrow operating region.

**Conclusion**

Fuzzy logic control turns linguistic knowledge into a smooth nonlinear control law whose behavior is determined by membership functions, rule consequents, and scaling gains. Mamdani-style controllers are intuitive and well suited to error-based loops and supervisory roles, while Takagi–Sugeno models connect fuzzy control to LPV and LMI-based synthesis with formal guarantees. The simulation shows the practical character of the technique: a fuzzy PI can reshape the overshoot-versus-speed trade-off of a linear PI, but it does not automatically outperform a well-tuned linear controller, and its tuning requires deliberate attention to scaling gains, surface shape, and stability checks. In CPS deployments, lookup-table implementations and supervisory architectures keep execution deterministic and safety-reviewable.

**Related Topics**

- Takagi–Sugeno Fuzzy Model-Based Control and LMI Synthesis
- ANFIS and Neuro-Fuzzy Systems
- Type-2 and Interval Fuzzy Logic Systems
- Fuzzy Supervisory and Adaptive PID Tuning
- Fuzzy Identification and Clustering Methods
- Evolutionary and Swarm Optimization of Fuzzy Rule Bases
- Gain Scheduling and Linear Parameter Varying Control
- Stability Analysis of Nonlinear Systems via the Circle Criterion and Describing Functions
- Fuzzy Fault Diagnosis and Health Indexing for Condition Monitoring
- PLC Implementation of Fuzzy Controllers (IEC 61131-7)