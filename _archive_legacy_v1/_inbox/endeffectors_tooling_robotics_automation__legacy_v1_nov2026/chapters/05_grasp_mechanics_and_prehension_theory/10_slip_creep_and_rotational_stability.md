## Slip, Creep, and Rotational Stability


Slip, creep, and rotational instability are the main ways a force-closure grasp fails at the contact level. A grasp can satisfy the geometric conditions for holding an object and still lose it because friction is exceeded (slip), because a compliant pad or drive train slowly drifts under sustained load (creep), or because the contact cannot resist a torque about its normal or about the line joining the contacts (rotation). This reference covers the definitions, contact mechanics, models, sensing, control, and design rules for each, with a verified numerical example.

---

### Scope and Terminology

| Term | Definition | Typical cause |
| --- | --- | --- |
| Stick | No relative motion between finger and object at the contact | Tangential load within friction capacity |
| Partial slip (incipient slip, micro-slip) | Slip in part of the contact patch while the rest still sticks | Tangential load approaching the friction limit |
| Gross slip | Relative sliding across the whole contact patch | Tangential load exceeds friction capacity |
| Stick-slip | Alternating stick and slide, often with vibration | Friction that falls with velocity, plus compliance |
| Creep | Slow, time-dependent drift of position or force under sustained load, without gross slip | Viscoelastic pads, friction aging, tendon or fluid-path drift |
| Rotational (torsional) slip | Object rotating about a contact normal | Torque exceeds torsional friction capacity |
| Pivoting | Object rotating about the line joining two contacts | Gravity or external torque about that axis exceeds the torsional capacity of the contacts |

**Prerequisites.** A *friction cone* limits the tangential force a contact can transmit to $\lVert f_t \rVert \le \mu f_n$ with $f_n \ge 0$. A *soft-finger contact* also transmits a torsional moment $m_n$ about the contact normal, limited by $\lvert m_n \rvert \le \gamma f_n$ for a torsional friction coefficient $\gamma$ with length units. *Force closure* means the contact forces can balance any external wrench within these limits.

---

### Friction Foundations

**Slip margin and safety factor.** For a contact carrying normal force $f_n$ and tangential force $f_t$:

$$\sigma_s = \mu f_n - \lVert f_t \rVert, \qquad u = \frac{\lVert f_t \rVert}{\mu f_n}, \qquad SF = \frac{1}{u}$$

Slip is predicted when $u \ge 1$ ($SF \le 1$). For a two-finger pinch carrying a load $m(g+a)$ tangential to the pads, the requirement is

$$2\mu f_n \ge SF \cdot m(g + a)$$

**Friction models.** The simplest model, Coulomb friction, assumes a constant coefficient. More detailed models describe behavior that matters for slip and creep:

- **Stribeck friction** captures the drop from static to kinetic friction with sliding speed:

$$F_f(v) = F_c + (F_s - F_c)\,e^{-(v/v_s)^2} + \sigma_2 v$$

where $F_c$ is Coulomb, $F_s$ static, $v_s$ the Stribeck velocity, and $\sigma_2$ viscous friction. A falling friction curve combined with compliance can cause stick-slip.

- **LuGre model** represents the contact as bristles with average deflection $z$, which reproduces pre-sliding displacement (small motion before gross slip):

$$\dot z = v - \sigma_0 \frac{\lvert v \rvert}{h(v)} z, \qquad F = \sigma_0 z + \sigma_1 \dot z + \sigma_2 v, \qquad h(v) = F_c + (F_s - F_c)e^{-(v/v_s)^2}$$

- **Friction aging.** Empirically, static friction between many material pairs rises with hold time. A common form is $\mu_s(t_h) = \mu_0 + b\ln(1 + t_h/t_0)$ with material-specific constants. [Inference] Elastomer pads may show a different or stronger dependence than hard materials, so measure the pad and object pair of interest.

**Friction is not a constant.** Coefficients depend on material pair, surface roughness, contamination (oil, dust, moisture), temperature, normal pressure, speed, and wear. Grasp design should use a conservative measured $\mu$, not a handbook value.

---

### Translational Slip

Translational slip occurs when the tangential load at a contact exceeds $\mu f_n$. The tangential load includes weight, inertial loads during acceleration, external forces (insertion, pushing, tool reaction), and vibration or impact.

**Design relationships:**

- Per-contact check: $f_n \ge SF \cdot \lVert f_t \rVert / \mu$.
- Multi-contact friction grasp (load tangent to all contacts): $\mu\sum_i f_{n,i} \ge SF \cdot m(g+a)$.
- Dynamic margin: peak acceleration, not static weight, sets the required grip force, so the transport trajectory affects the grip force needed.

**Human reference.** Humans lifting small objects with a precision grip adapt the grip-to-load force ratio to the friction at the skin-object interface, keeping a relatively small safety margin, so slippery objects receive higher grip force at a given load. The safety margin is reported to be generally some 20 to 50 percent of the employed grip force in healthy adults. Robotic grip force selection can borrow this idea: use margins that are deliberately sized, not arbitrarily large. [typeset](https://typeset.io/authors/g-westling-148d0kbcsg)[nih](https://pmc.ncbi.nlm.nih.gov/articles/PMC4574045)

---

### Incipient (Partial) Slip

Gross slip is preceded by partial slip. For a spherical (Hertzian) contact held at constant normal load $N$ and loaded by a monotonically increasing tangential force $Q$ (Cattaneo-Mindlin theory), a central circular stick region shrinks inside an annular slip region:

$$\frac{c}{a} = \left(1 - \frac{Q}{\mu N}\right)^{1/3}$$

where $a$ is the contact radius and $c$ the stick-region radius. Gross slip begins when $c \to 0$ at $Q = \mu N$.

(SVG diagram of the contact regimes:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 240" width="600" height="240" role="img">
<title>Contact Regimes Versus Tangential Load (svg_diagram)</title>
<text x="300" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Contact Regimes Versus Tangential Load (svg_diagram)</text>
<text x="140" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">c/a = 0.93</text>
<circle cx="140" cy="90" r="22" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="140" cy="90" r="20.4" fill="currentColor" fill-opacity="0.35" />
<text x="340" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">c/a = 0.67</text>
<circle cx="340" cy="90" r="22" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="340" cy="90" r="14.7" fill="currentColor" fill-opacity="0.35" />
<text x="448" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">c/a = 0.22</text>
<circle cx="448" cy="90" r="22" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="448" cy="90" r="4.7" fill="currentColor" fill-opacity="0.35" />
<text x="510" y="52" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">gross slip</text>
<circle cx="510" cy="90" r="22" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="60" y="140" width="400" height="22" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<rect x="460" y="140" width="80" height="22" fill="currentColor" fill-opacity="0.28" stroke="currentColor" stroke-width="1.5" />
<text x="260" y="156" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">partial slip: slip annulus grows inward</text>
<text x="500" y="156" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">sliding</text>
<text x="60" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0</text>
<text x="260" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0.5</text>
<text x="460" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">1</text>
<text x="300" y="208" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Tangential load ratio Q / (μN); filled disc = stick region</text>
</svg>

| $Q/(\mu N)$ | Stick radius $c/a$ |
| --- | --- |
| 0.50 | 0.794 |
| 0.80 | 0.585 |
| 0.90 | 0.464 |
| 0.99 | 0.215 |

The table shows that the stick region shrinks substantially well before gross slip, which is why partial slip is usable as an early warning. The relationship holds for the idealized Hertz geometry. Real elastomer fingertips are nonlinear and viscoelastic, so the exact values differ.

**Sensing implication.** A review of tactile sensors for friction estimation and incipient slip detection frames three sensing goals: detecting gross slip to adjust grip force, detecting incipient slip as an indication of grip security, and measuring friction at the interface. It also recommends sensor mechanics that encourage incipient slip, letting parts of the sensor slip while other parts remain stuck. [bris](https://research-information.bris.ac.uk/en/publications/35328b07-1188-4b25-ba28-2f6800d51240)

---

### Creep

"Creep" describes slow drift under sustained load. Three mechanisms matter for end-effectors.

#### Viscoelastic Pad Creep and Stress Relaxation

Elastomer and foam fingertips are viscoelastic. A standard linear solid (spring $k_\infty$ in parallel with a Maxwell branch of spring $k_1$ and damper $\eta$) captures both effects. Define $k_0 = k_\infty + k_1$, $\tau_\sigma = \eta/k_1$, and $\tau_\epsilon = \eta k_0/(k_\infty k_1)$.

- **Stress relaxation** (displacement held at $x_0$): force decays from $k_0 x_0$ toward $k_\infty x_0$:

$$F(t) = k_\infty x_0 + k_1 x_0\, e^{-t/\tau_\sigma}$$

- **Creep** (force held at $F$): displacement grows from $F/k_0$ toward $F/k_\infty$:

$$x(t) = \frac{F}{k_\infty}\left[1 - \frac{k_1}{k_0}e^{-t/\tau_\epsilon}\right]$$

**Control mode matters.** A position-controlled or stiff drive (fixed pad compression) experiences stress relaxation, so grip force falls and the slip margin shrinks over time. A force-controlled grip maintains force but lets the pad compress further, so the object position drifts and contact area changes.

#### Frictional Creep and Aging

Below the gross-slip limit, contacts can show pre-sliding displacement (modeled by the LuGre bristle state) and time-dependent changes in static friction (aging). These effects are small compared with pad creep but matter for precision placement and long holds.

#### Actuation-Path Creep

- **Tendon-driven hands:** polymer cables and sheaths can stretch or settle under sustained tension, reducing grip force over time. [Inference] Magnitude depends strongly on the cable material and preload history.
- **Pneumatic and soft grippers:** leakage or material relaxation reduces pressure, and with it grip force.
- **Series elastic and compliant transmissions:** relaxation of elastomer elements shifts force output.

**Mitigations:** preload and pre-condition cables and pads, use force or pressure feedback instead of open-loop position, add a force margin sized for the expected relaxation, and re-tension or re-grip during long holds.

---

### Rotational Stability

A grasp must resist rotation about three kinds of axes.

1. **Rotation about a contact normal** (torsional slip): resisted by torsional friction at that contact.
2. **Pivoting about the line joining two contacts:** a pinch with the center of mass offset from the pinch axis experiences gravity torque about that axis. Each contact resists it only by torsional friction.
3. **Tilting about axes transverse to the contact line:** resisted largely by the moment arms of normal forces at spatially separated contacts, so it benefits from a wide contact spread.

Pivoting is the most common failure of fingertip pinches, because two point contacts have almost no torsional capacity unless the pad contact area is finite.

#### Torsional Friction of Soft Contacts

For a Hertzian soft fingertip of radius $R$ pressed with normal force $f_n$, the contact radius is

$$a = \left(\frac{3 f_n R}{4 E^*}\right)^{1/3}, \qquad \frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$

With Coulomb friction and Hertz pressure, the maximum pure torsional moment is $M_{max} = \frac{3\pi}{16}\mu a f_n$ (uniform pressure over a flat patch gives $\frac{2}{3}\mu a f_n$). Substituting the Hertz radius shows that capacity grows faster than linearly with normal force:

$$M_{max} = \frac{3\pi}{16}\,\mu\, f_n^{4/3}\left(\frac{3R}{4E^*}\right)^{1/3}$$

So the torsional friction coefficient $\gamma = \frac{3\pi}{16}\mu a$ increases with grip force for a curved elastic tip. The ideal Hertz assumptions (linear elasticity, small deformation) are approximate for real nonlinear pads.

#### Coupling of Force and Torque: Limit Surface

The limit surface, introduced by Goyal, is the boundary of the force-torque combinations a finite-area contact can provide, and Howe and Cutkosky showed it can be approximated by an ellipsoid. This ellipsoidal approximation has also been confirmed for soft-finger models. For a planar contact the ellipsoid check is [arxiv](https://arxiv.org/pdf/1809.08522)[arxiv](https://arxiv.org/pdf/1904.06677)

$$\left(\frac{\lVert f_t \rVert}{\mu f_n}\right)^2 + \left(\frac{m_n}{\gamma f_n}\right)^2 \le 1$$

Howe and Cutkosky also report experiments showing that the limit surface only approximates the actual force-motion relationship, and that elastomer friction can violate the theory's assumptions. Treat the ellipsoid as a convenient engineering model with a margin. [bohrium](https://www.bohrium.com/paper-details/practical-force-motion-models-for-sliding-manipulation/812010272293126144-2563)

#### Human Evidence for Coupling

Kinoshita and colleagues found that tangential torque strongly influences the normal force needed for grasp stability, that a model predicts slip force from torque, tangential force, and the static friction coefficient, and that the extra slip force required per unit of torque falls as tangential force rises. In a related study, subjects scaled grip force with torque load and kept a safety margin against rotational slips of roughly 20 to 40 percent of grip force. Grip force also scaled with the curvature of the grasped surfaces, in line with the minimum force needed to prevent rotational slip. [Tangential torque effects on the control of grip forces when holding objects with a precision grip +2](https://data.zhenzhi.com/details/1/895093050)

#### Pivot Stability Condition

For an object of mass $m$ whose center of mass is offset by $d$ from the pinch axis, the gravity torque about that axis is $\tau_g = m g d$. Pivot stability requires the summed torsional capacity of the contacts to exceed it:

$$\sum_i M_{i,max} \ge SF \cdot \tau_g$$

#### Design Levers for Rotational Stability

- Grasp closer to the center of mass (reduces $d$ and hence $\tau_g$).
- Use larger or flatter contact patches (raises $a$ and torsional capacity).
- Use higher-friction, compliant pad materials.
- Add contacts away from the pinch axis, so normal forces create a restoring moment.
- Use geometric constraint (V-grooves, shaped fingers, enveloping contact) so rotation is blocked by shape.
- For suction grippers, [Inference] a single cup resists torque about its axis mainly through seal friction, so offset loads are better handled by multiple cups spread around the center of mass.

---

### Detecting and Preventing Slip

#### Sensing Approaches

| Approach | Principle | Notes |
| --- | --- | --- |
| Force-ratio monitoring | Compare $\lVert f_t\rVert/f_n$ to an estimated $\mu$ | Needs a good friction estimate |
| Vibration or acoustic sensing | Slip generates high-frequency micro-vibrations | Sensitive, but may confuse slip with external vibration |
| Distributed tactile arrays | Shear and pressure field changes, shrinking stick region | Can reveal incipient slip |
| Vision-based tactile sensors | Marker or texture displacement in the pad | Rich information, higher compute |
| Displacement and deformation sensing | Pad shear displacement | Complements force sensing |

A survey of slip detection methods in robotics notes that, despite the need for robust slip-prevention algorithms, artificial manipulators have not yet matched the capability and are confined to structured environments, with limited industrial market impact. [sdu](https://opact.sdu.edu.tr/vufind/SummonRecord/FETCH-LOGICAL-c458t-e2be716b1dd6ebbf429af57796e5bab4f11208708661f71d7cfc4c2a9fda6f343)

#### Control Strategies

- **Feed-forward grip law.** Choose grip force from predicted loads and an estimated friction:

$$f_n^{cmd} = \max\left(f_{n,min},\; SF\cdot\frac{\lVert f_t\rVert}{\hat\mu}\right)$$

with an added term from the torsional condition when torque is present.

- **Reactive slip response.** On detecting slip, increase grip force by a factor and update the friction estimate (at slip onset the ratio $\lVert f_t\rVert/f_n$ approximates $\mu$). In humans, a slip response raises the grip-to-load ratio to a higher stable value after a latency of about 74 ms. Robotic controllers should be fast relative to the load dynamics, or rely on feed-forward margins. [typeset](https://typeset.io/authors/g-westling-148d0kbcsg)
- **Friction estimation.** Use a small test (a gentle tangential perturbation, or the force ratio at a prior slip) to refine $\hat\mu$ for the current object.
- **Rate limiting and ceiling.** Limit grip force to avoid crushing fragile objects.

```mermaid
flowchart TD
    A["Estimate loads (weight, acceleration, tool forces)"] --> B["Estimate friction mu-hat"]
    B --> C["Compute grip force: SF x load / mu-hat, plus torsion term"]
    C --> D["Apply grip, monitor tactile and force signals"]
    D --> E{"Slip or incipient slip detected?"}
    E -- "No" --> F{"Hold long or pad relaxing?"}
    F -- "Yes" --> G["Compensate creep: re-regulate force or re-grip"]
    F -- "No" --> D
    G --> D
    E -- "Yes" --> H["Raise grip force by factor, update mu-hat"]
    H --> I{"Force below limit?"}
    I -- "Yes" --> D
    I -- "No" --> J["Reduce acceleration, regrasp, or abort"]
```

---

### Worked Example

**Example:** Evaluate a two-finger pinch holding a 0.3 kg object whose center of mass is 40 mm from the pinch axis. Fingertips are elastomer hemispheres ($R = 15$ mm, $E^* = 1.5$ MPa, $\mu = 0.8$). Compare translational and rotational requirements with $SF = 1.5$, compute the effect of a flat pad, and then evaluate pad creep for a 0.5 kg object with a displacement-controlled grip ($\mu = 0.5$).

**Code:**

```python
import numpy as np
from scipy.optimize import brentq

g = 9.81
# ---- Part 1: torsional capacity of a Hertzian soft fingertip vs a flat pad ----
R, Estar, mu = 0.015, 1.5e6, 0.8
m, d, SF = 0.3, 0.04, 1.5
tau_g = m * g * d
def a_hertz(fn): return (3 * fn * R / (4 * Estar)) ** (1/3)
def M_hertz(fn): return (3*np.pi/16) * mu * a_hertz(fn) * fn
a_flat = 0.010
def M_flat(fn):  return (2/3) * mu * a_flat * fn

print(f"gravity torque about pinch axis: {tau_g*1e3:.1f} N mm")
for fn in [2, 5, 10, 20]:
    print(f"fn={fn:>2} N  a={a_hertz(fn)*1e3:.2f} mm  2*M_hertz={2*M_hertz(fn)*1e3:6.1f} N mm  "
          f"2*M_flat={2*M_flat(fn)*1e3:6.1f} N mm  trans. friction cap 2*mu*fn={2*mu*fn:5.1f} N (load {m*g:.2f} N)")
fn_h = brentq(lambda f: 2*M_hertz(f) - SF*tau_g, 0.1, 500)
fn_f = brentq(lambda f: 2*M_flat(f) - SF*tau_g, 0.1, 500)
print(f"required fn per finger for SF={SF}: Hertz tip {fn_h:.1f} N, flat pad (a=10 mm) {fn_f:.1f} N")

# combined limit-surface (ellipsoid) check, per-finger loads
ft, mn = m*g/2, tau_g/2
def util(fn, ft, mn):
    return (ft/(mu*fn))**2 + (mn/M_hertz(fn))**2
for label, (f_t, m_n) in {"tangential only": (ft, 0), "torsion only": (0, mn), "combined": (ft, mn)}.items():
    fr = brentq(lambda f: SF**2 * util(f, f_t, m_n) - 1, 0.05, 1000)
    print(f"required fn ({label:15s}) = {fr:6.2f} N per finger")

# ---- Part 2: Cattaneo-Mindlin stick radius ----
for r in [0.5, 0.8, 0.9, 0.99]:
    print(f"Q/(mu N)={r:4.2f}  stick radius c/a = {(1-r)**(1/3):.3f}")

# ---- Part 3: standard linear solid pad ----
kinf, k1, eta = 6000.0, 4000.0, 4000.0
k0 = kinf + k1
tau_sig = eta / k1
tau_eps = eta * k0 / (kinf * k1)
print(f"k0={k0:.0f} N/m  tau_sigma={tau_sig:.2f} s  tau_epsilon={tau_eps:.2f} s  retained fraction={kinf/k0:.2f}")
W = 0.5 * g; mu2 = 0.5
for x0 in [1.5e-3, 1.0e-3]:
    F = lambda t: kinf*x0 + k1*x0*np.exp(-t/tau_sig)
    sf = lambda t: 2*mu2*F(t)/W
    t_cross = brentq(lambda t: sf(t) - 1.3, 0, 1e3) if sf(1e3) < 1.3 else None
    print(f"x0={x0*1e3:.1f} mm: F0={F(0):.1f} N  F(1s)={F(1):.2f}  F(5s)={F(5):.2f}  Finf={F(1e3):.2f} N | "
          f"SF0={sf(0):.2f} SFinf={sf(1e3):.2f}  time to SF<1.3: {t_cross if t_cross is None else round(t_cross,2)}")
for t in [0, 1, 3, 10]:
    x = 10.0/kinf*(1 - (k1/k0)*np.exp(-t/tau_eps))
    print(f"constant F=10 N: t={t:>2} s displacement={x*1e3:.3f} mm")
```

**Output:**

```text
gravity torque about pinch axis: 117.7 N mm
fn= 2 N  a=2.47 mm  2*M_hertz=   4.6 N mm  2*M_flat=  21.3 N mm  trans. friction cap 2*mu*fn=  3.2 N (load 2.94 N)
fn= 5 N  a=3.35 mm  2*M_hertz=  15.8 N mm  2*M_flat=  53.3 N mm  trans. friction cap 2*mu*fn=  8.0 N (load 2.94 N)
fn=10 N  a=4.22 mm  2*M_hertz=  39.7 N mm  2*M_flat= 106.7 N mm  trans. friction cap 2*mu*fn= 16.0 N (load 2.94 N)
fn=20 N  a=5.31 mm  2*M_hertz= 100.2 N mm  2*M_flat= 213.3 N mm  trans. friction cap 2*mu*fn= 32.0 N (load 2.94 N)
required fn per finger for SF=1.5: Hertz tip 30.6 N, flat pad (a=10 mm) 16.6 N
required fn (tangential only) =   2.76 N per finger
required fn (torsion only   ) =  30.60 N per finger
required fn (combined       ) =  30.69 N per finger
Q/(mu N)=0.50  stick radius c/a = 0.794
Q/(mu N)=0.80  stick radius c/a = 0.585
Q/(mu N)=0.90  stick radius c/a = 0.464
Q/(mu N)=0.99  stick radius c/a = 0.215
k0=10000 N/m  tau_sigma=1.00 s  tau_epsilon=1.67 s  retained fraction=0.60
x0=1.5 mm: F0=15.0 N  F(1s)=11.21  F(5s)=9.04  Finf=9.00 N | SF0=3.06 SFinf=1.83  time to SF<1.3: None
x0=1.0 mm: F0=10.0 N  F(1s)=7.47  F(5s)=6.03  Finf=6.00 N | SF0=2.04 SFinf=1.22  time to SF<1.3: 2.36
constant F=10 N: t= 0 s displacement=1.000 mm
constant F=10 N: t= 1 s displacement=1.301 mm
constant F=10 N: t= 3 s displacement=1.556 mm
constant F=10 N: t=10 s displacement=1.665 mm
```

These values come from idealized Hertz and linear viscoelastic models, so real pads will differ and the parameters (modulus, friction, relaxation constants) should be measured.

**Interpretation:**

1. **Translational slip is easy, pivoting is hard.** At $f_n = 5$ N the translational friction capacity (8.0 N) is well above the 2.94 N weight, but the two-finger torsional capacity (15.8 N·mm) is far below the 117.7 N·mm gravity torque, so the object would pivot about the pinch axis. A grasp that passes a translational check can still fail rotationally.
2. **Required force is set by torsion.** Tangential load alone needs only about 2.8 N per finger, while the torsion requirement is about 30.6 N, about 11 times larger. Combining the two loads through the limit-surface check barely changes the answer (30.7 N), because torsion dominates here.
3. **Torsional capacity grows faster than linear.** Doubling $f_n$ from 5 to 10 N raises the Hertz torsional capacity from 15.8 to 39.7 N·mm (a factor of about 2.5, consistent with $f_n^{4/3}$).
4. **Contact patch size is a strong lever.** A flat pad with a 10 mm patch radius reduces the required force from 30.6 N to 16.6 N. Reducing the offset $d$ also helps: the torsional requirement scales with $d$, so for the Hertz tip it scales as $d^{3/4}$ and for the flat pad linearly, so a 10 mm offset would need roughly 10.8 N and 4.2 N respectively (by scaling, not simulated).
5. **Stick radius shrinks early.** At $Q/(\mu N) = 0.9$ only 46 percent of the contact radius remains stuck, supporting incipient-slip detection as an early warning.
6. **Pad relaxation erodes the margin in position-controlled grips.** With the pad retaining only 60 percent of its initial force, a 10 N initial grip falls to 6 N, so the slip safety factor drops from 2.04 to 1.22 and crosses 1.3 after about 2.4 s. A 15 N initial grip keeps the safety factor above 1.8. A force-controlled grip would avoid the force decay, but the pad would creep (displacement of 1.0 mm growing to about 1.67 mm under a constant 10 N).

---

### Failure Modes and Mitigations

| Failure | Typical cause | Mitigations |
| --- | --- | --- |
| Translational slip | Load or acceleration above $\mu f_n$, contamination | Higher normal force, higher-friction pads, smoother trajectories, friction estimation |
| Slip at transients | Impact, vibration, abrupt starts and stops | Add dynamic margin, limit jerk, use fast reflexive response |
| Pivoting or twist | Center-of-mass offset, torque from tools | Grasp near center of mass, larger pads, more contacts, shape-based constraint |
| Pad creep or relaxation | Viscoelastic pad under position control | Force or pressure control, preloaded pads, margin for relaxation |
| Tendon or pneumatic drift | Cable settling, leakage | Pre-tension, re-regulate, monitor force or pressure |
| Stick-slip chatter | Falling friction curve with compliance | Adjust pad material, add damping, avoid slow sliding |
| Undetected incipient slip | No tactile feedback | Add tactile sensing or conservative margins |

---

### Limitations and Pitfalls

- **Friction variability.** Coefficients change with contamination, temperature, humidity, wear, and pressure, so a single nominal $\mu$ may be unsafe.
- **Idealized contact models.** Hertz theory assumes linear elasticity and smooth, small deformation, so real fingertips (nonlinear, layered, textured) deviate. Verify torsional capacity experimentally.
- **Limit surface approximation.** The ellipsoid is an engineering approximation, and the force-torque coupling can differ for specific materials.
- **Sensor latency and false alarms.** Reactive slip responses may be too slow for rapid loads, and vibration-based detectors can trigger on external vibration.
- **Quasi-static assumption.** Most of the above analysis is quasi-static. Fast motions introduce inertial and impact loads that require dynamic analysis.
- **Over-gripping.** Using excessive force avoids slip but risks damaging fragile objects and fingertips and shortens pad life.
- **Time dependence.** A grip that passes at the moment of closing can fail seconds later from relaxation or creep, so long holds should be verified over time.

---

**Key Points**

- Slip, creep, and rotational instability are contact-level failures that can occur even when a grasp has geometric force closure.
- Translational slip is governed by $\lVert f_t \rVert \le \mu f_n$, and the safety factor is the ratio of friction capacity to tangential load.
- Partial (incipient) slip appears before gross slip, with the stick region shrinking as $c/a = (1 - Q/\mu N)^{1/3}$ for an ideal Hertz contact, which makes it a useful early-warning signal.
- Creep arises from viscoelastic pads, friction aging, and drift in tendons or pneumatics. Position-controlled grips lose force through relaxation, and force-controlled grips let the pad and object drift.
- Rotational stability depends on torsional friction, which grows with contact patch size and (for curved elastic tips) faster than linearly with normal force.
- A grasp can pass a translational friction check and still pivot about the pinch axis, so evaluate torsional capacity against the gravity torque from the center-of-mass offset.
- Slip control combines feed-forward grip force from load and friction estimates with a reactive response to detected slip, bounded by a crush limit.
- Always verify friction, relaxation constants, and torsional capacity experimentally, and test grasps over realistic hold times.

**Related Topics**

- Friction cone and soft-finger contact models
- Limit surface and sliding manipulation
- Grasp quality metrics and grasp wrench space
- Tactile sensing for slip detection and friction estimation
- Grip force control and safety margins
- Viscoelastic fingertip and pad materials
- Pivoting grasps and in-hand reorientation
- Tendon-driven hand modeling and cable creep
- Suction cup moment capacity and seal mechanics
- Dynamic grasp stability under acceleration and impact