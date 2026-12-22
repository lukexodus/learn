## Grip Force Calculation and Safety Factors

### Overview

**Grip force calculation** determines the force a gripper must apply to hold a part against every load it will see during handling. **Safety factors** are the margins applied to that calculation to cover uncertainty in friction, loads, delivered force, and the consequences of failure. A grip that is correct on paper but has no margin will fail in service, because friction varies, accelerations exceed nominal values, and grippers deliver less force than their datasheet maximum.

A complete sizing treats grip force as a **window**, not a single number. The force must be large enough to resist slip and torsion with margin, and small enough to avoid crushing the part, exceeding the gripper rating, or overloading the pad.

**Key Points**

- For a friction grip, required force per contact scales as $S\,F_t/(n\mu)$: safety factor times tangential load, divided by the number of friction contacts times the friction coefficient.
- Loads include weight, inertial loads from peak acceleration (including emergency stops), centripetal and rotational terms, process forces, and moments from center-of-mass offset.
- Torsion about the grip axis and axial loads (along the closing direction) need their own checks and often govern.
- A safety factor can be built from **partial factors** (friction scatter, load uncertainty, consequence) or derived from a **target failure probability** using assumed statistical spread.
- Datasheet grip force is not delivered force: pressure tolerance, mechanism efficiency, finger length, and offset all reduce it, so check the minimum delivered force against the requirement.
- Check an upper bound too: pad pressure, part strength, and gripper rating limit the usable grip force.
- Validate calculations by testing with the real part, pads, and contamination.

### Symbols and Terminology

| Symbol | Meaning | Unit |
| --- | --- | --- |
| $m$ | Part mass | kg |
| $g$ | Gravitational acceleration ($9.81$) | m/s² |
| $\vec a$ | Acceleration of the grip center (gripper frame) | m/s² |
| $F_t$ | Load component perpendicular to the grip axis (carried by friction) | N |
| $F_{ax}$ | Load component along the grip axis | N |
| $M$ | Moment about the grip axis (torsion at the contacts) | N·m |
| $\mu$ | Friction coefficient at the contact (static) | – |
| $n$ | Number of friction contacts sharing the load | – |
| $S$ | Safety factor | – |
| $F_g$ | Grip (normal) force per contact | N |
| $a_p$ | Contact patch radius of a pad | m |
| $\kappa$ | Torsion shape factor ($2/3$ uniform pressure, $3\pi/16$ Hertzian) | – |

**Friction grip** (force-fit) means the part is held by friction produced by the normal grip force. **Form-fit** (positive lock) means jaw geometry blocks part motion. **Hybrid** grips use both.

### Determining the Loads

#### Gravity and Linear Acceleration

In the gripper frame (with $z$ up), the force the jaws must apply to the part is

$$\vec F=m\,(\vec a-\vec g),\qquad \vec g=[0,\,0,\,-g]$$

For upward acceleration $a_z$ this gives a vertical component $m(g+a_z)$. Lateral acceleration components add vectorially.

#### Rotational Contributions

If the gripper rotates with angular velocity $\vec\omega$ and angular acceleration $\vec\alpha$, and the part's center of mass is at $\vec r$ from the reference point, the center-of-mass acceleration is

$$\vec a_{com}=\vec a+\vec\alpha\times\vec r+\vec\omega\times(\vec\omega\times\vec r)$$

The last term is the centripetal term with magnitude $\omega^2r$. These terms matter for long parts, fast wrist rotations, and rotating or swinging motions.

#### Peak and Worst-Case Acceleration

Use the worst credible acceleration, not the average:

- Peak acceleration from the planned trajectory (including jerk-limited profiles).
- Reversal points where acceleration changes sign while the part is held.
- **Emergency stop or collision deceleration.** If a robot at speed $v$ stops within distance $s$, the average deceleration is $a=v^2/(2s)$. For $v=1.5\ \text{m/s}$ and $s=0.1\ \text{m}$ this is $11.25\ \text{m/s}^2$, which exceeds $g$. Actual stopping behavior depends on the robot and payload, so use manufacturer stopping data.
- Handling of heavier-than-expected parts and unexpected contact (for example, a part snagging during extraction).

#### Process Forces and Moments

Add forces from the task itself: insertion and press-fit forces, screw-driving torque, deburring or machining reaction forces, pulling cables or hoses, and contact with fixtures. Express them as forces and moments at the part's grip location.

#### Moment About the Grip Axis

A load $\vec F$ acting at the center of mass, offset by $\vec r$ from the grip center, creates a torsional moment about the grip axis (unit vector $\hat e$):

$$M=\big|\hat e\cdot(\vec r\times\vec F)\big|$$

The pad contacts must resist this moment through torsional friction. Moments about axes perpendicular to the grip axis are resisted by the patch extent or form-fit features and need a separate check.

### Friction Grip Force Models

#### Basic Two-Jaw Model

For two opposed jaws, a load perpendicular to the grip axis must be carried by friction at both contacts:

$$n\mu F_g\ge S\,F_t\quad\Rightarrow\quad F_g=\frac{S\,F_t}{n\mu}$$

For a horizontal grip axis and a vertical load with vertical acceleration $a$:

$$F_g=\frac{S\,m\,(g+a)}{2\mu}$$

#### Orientation Cases

| Configuration | What governs | Required grip force (per contact) |
| --- | --- | --- |
| Load perpendicular to grip axis | Friction at $n$ contacts | $S\,F_t/(n\mu)$ |
| Load along the grip axis (one jaw is unloaded by the load) | Normal contact must stay engaged | $F_g\ge S\,F_{ax}$ |
| Mixed loads | Check both friction and axial conditions | Larger of the two |
| Part supported on a ledge or in a pocket (form-fit carries gravity) | Lateral and inertial loads only | $S\,m\,a_{lat}/(n\mu)$ |
| V-groove, load along the groove axis | Friction on both V-faces | $S\,F_t/(2\mu_{eff})$ with $\mu_{eff}=\mu/\cos\beta$ |
| Load offset from grip axis | Torsional friction at the pads | Combined formula (below) |
| Three or more fingers | Load shared by contacts at different angles | Solve with contact-force optimization |

For the axial case, a load $F_{ax}$ pushing the part toward one jaw reduces the normal force at the opposite jaw to $F_g-F_{ax}$, so that normal force must remain positive with margin.

#### V-Groove Effective Friction

For a cylindrical part pressed into a V-groove by a closing force $F_g$ along the bisector, with each face normal inclined by $\beta$ to that bisector, each face carries $N=F_g/(2\cos\beta)$. For a load along the groove axis the friction capacity is

$$F_{axial,max}=2\mu N=\frac{\mu}{\cos\beta}F_g$$

so $\mu_{eff}=\mu/\cos\beta$. The wedging action raises capacity, but also raises the contact pressure on each face.

#### Multi-Finger and Redundant Grasps

With three or more fingers or with non-collinear contacts, the load does not split equally in general. The exact requirement is the solution of a convex problem:

$$\min_{f_c}\ \max_i f_{n,i}\quad\text{s.t.}\quad Gf_c=-S\,w_{ext},\ \ \lVert f_{t,i}\rVert\le\mu f_{n,i},\ \ f_{n,i}\ge0$$

Here $G$ is the grasp map (it maps contact forces to the net object wrench) and $w_{ext}$ is the external wrench (force and moment) the grasp must resist. The problem is a linear program with a polyhedral friction cone or a second-order cone program with exact cones.

#### Quick-Reference Table

Grip force per jaw per kilogram of payload for a horizontal grip axis, vertical load, two jaws, and $S=2$, from $F_g/m=S(g+a)/(2\mu)$:

| Friction $\mu$ | $a=0$ | $a=5\ \text{m/s}^2$ | $a=10\ \text{m/s}^2$ |
| --- | --- | --- | --- |
| 0.2 | 49.1 N/kg | 74.1 N/kg | 99.1 N/kg |
| 0.3 | 32.7 N/kg | 49.4 N/kg | 66.0 N/kg |
| 0.5 | 19.6 N/kg | 29.6 N/kg | 39.6 N/kg |

Use such tables only for a first estimate. They ignore torsion, axial loads, finger mass, and delivery losses.

### Torsion and Combined Tangential–Torsional Loads

A pad with contact patch radius $a_p$ and normal force $N$ resists a pure torsional moment up to $M_{max}=\kappa\mu Na_p$. Tangential force and torsion share the same friction budget. With an elliptical limit-surface approximation, the combined condition per contact, with a safety factor $S$ on the loads and the load shared over $n$ contacts, is

$$\Big(\frac{F_t/n}{\mu N}\Big)^2+\Big(\frac{M/n}{\kappa\mu Na_p}\Big)^2\le\frac1{S^2}$$

which gives the closed-form requirement

$$N_{req}=\frac{S}{n\mu}\sqrt{F_t^2+\Big(\frac{M}{\kappa a_p}\Big)^2}$$

The elliptical limit surface is an approximation, and real combined limits depend on pad geometry and pressure distribution. The result shows that a modest center-of-mass offset can multiply the grip force requirement, because the torsional term is divided by the small length $\kappa a_p$.

Remedies when torsion governs:

- Grip closer to the center of mass.
- Enlarge the contact patch (larger or softer pads).
- Add a form-fit feature or a third contact.
- Reduce the load by lowering acceleration.

### Form-Fit and Hybrid Grips

With form-fit jaws (nests, steps, pockets, V-blocks), geometry carries part of the load without relying on friction. The grip force then serves to preload the contacts, take up tolerances, and hold against loads that geometry does not block. Size the grip force for the loads not blocked by geometry (usually lateral and inertial loads), and check the contact stresses on the locating surfaces. Where the load direction can reverse, ensure that the blocking geometry acts in both directions.

### Attractive Grippers: Holding Force Sizing

| Gripper | Vertical or axial hold | Shear (horizontal) hold |
| --- | --- | --- |
| Vacuum cup | $F_{vac}=\Delta p\,A_{eff}\ge S\,m(g+a)$ | $\mu F_{vac}\ge S\,m\,a_{h}$ |
| Magnetic | Rated pull force at the actual air gap and material $\ge S\,m(g+a)$ | $\mu F_{pull}\ge S\,m\,a_h$ |

Here $A_{eff}$ is the effective sealed area and $a_h$ the horizontal acceleration. Real capacity depends on surface roughness, porosity, leakage, part thickness (for magnets), and orientation, so use manufacturer data and larger margins for dynamic and horizontal loads [Inference: manufacturers commonly recommend larger factors for horizontal and dynamic loading than for static vertical lifting].

### Safety Factors

#### What the Safety Factor Covers

| Uncertainty source | Example |
| --- | --- |
| Friction coefficient | Scatter between parts, contamination, pad wear, temperature, humidity |
| Load | Underestimated acceleration, unplanned stops, process force variation, mass tolerance |
| Delivered grip force | Supply pressure tolerance, mechanism efficiency, finger length and offset, spring relaxation |
| Model error | Simplified contact model, load sharing assumptions, ignored compliance |
| Consequence of failure | Cost of a dropped part, hazard to people, downstream damage |

#### Two Ways to Apply Margin

1. **On the friction coefficient.** Use a conservative design value $\mu_d$ (a lower percentile of measured data) in the formula with a smaller $S$.
2. **On the force.** Use the median or typical $\mu$ with a larger $S$.

Do not apply both for the same uncertainty, because that double counts it and oversizes the grip.

#### Partial-Factor Approach

Break the total factor into factors for separate uncertainties and multiply them:

$$S=S_\mu\,S_{load}\,S_{c}$$

where $S_\mu$ covers friction scatter and degradation (ratio of nominal to design friction), $S_{load}$ covers load uncertainty (ratio of design to nominal peak load), and $S_c$ covers the consequence of failure. Delivered-force uncertainty is best handled separately by checking the minimum delivered force (see the window check below).

```mermaid
flowchart LR
    A["S_mu: friction scatter and wear, nominal mu / design mu"] --> D["S = S_mu x S_load x S_c"]
    B["S_load: peak acceleration and process-force uncertainty"] --> D
    C["S_c: consequence of failure, hazard and cost"] --> D
    D --> E["Required grip force = S x load / (n x mu_nominal)"]
    E --> F["Check minimum delivered force against requirement"]
```

For example, $S_\mu=1.3$ (nominal $\mu=0.40$ versus a measured lower-bound design value near $0.31$), $S_{load}=1.2$, and $S_c=1.25$ give $S=1.3\times1.2\times1.25=1.95$.

#### Typical Practitioner Ranges

| Situation | Typical factor | Remarks |
| --- | --- | --- |
| Slow, well-characterized, clean, low consequence | about 1.5 to 2 | Verified friction, low accelerations |
| General industrial pick-and-place | about 2 | Common default in manufacturer sizing guidance |
| High acceleration, shock, uncertain or contaminated friction | about 3 or more | Oily parts, coolant, dust |
| Hazardous parts, people nearby, expensive parts | about 3 to 4 or more | Combine with mechanical fail-safes |

[Inference: these ranges reflect common practice and manufacturer recommendations, not universal requirements. Use the gripper manufacturer's sizing guidance for the specific product, and validate with testing.]

#### Reliability-Based Safety Factor

Treating capacity $C$ (friction-limited grip capacity) and load $L$ as lognormal with log-standard-deviations $\sigma_C$ and $\sigma_L$, the probability of slip for a median safety factor $S_{med}=\tilde C/\tilde L$ is

$$P_f=\Phi\!\left(-\frac{\ln S_{med}}{\sqrt{\sigma_C^2+\sigma_L^2}}\right)\quad\Rightarrow\quad S_{med}=\exp\!\Big(\beta\sqrt{\sigma_C^2+\sigma_L^2}\Big),\ \ \beta=\Phi^{-1}(1-P_f)$$

Here $\Phi$ is the standard normal cumulative distribution function. This relates the factor to a target failure probability. The lognormal assumption and the values of $\sigma_C$ and $\sigma_L$ must come from measured data, because friction and load scatter differ between applications.

| Spread | $P_f=10^{-2}$ | $P_f=10^{-3}$ | $P_f=10^{-4}$ |
| --- | --- | --- | --- |
| $\sigma_C=0.25$, $\sigma_L=0.15$ | 1.97 | 2.46 | 2.96 |
| $\sigma_C=0.35$, $\sigma_L=0.20$ | 2.55 | 3.48 | 4.48 |

A factor of 2 corresponds to roughly a 1% slip probability in the first row. It falls short of a one-in-a-thousand target, and it is clearly insufficient in the second row where friction spread is larger.

#### Standards and Regulatory Context

- **ISO 14539** gives vocabulary and characteristics for grasp-type grippers used with manipulating industrial robots.
- **VDI 2740** (German guideline) addresses gripper design and gripping force calculation, and many manufacturer catalogs follow similar force formulas. Check the current edition for scope.
- **ISO 10218** and **ISO/TS 15066** cover safety of industrial and collaborative robot systems, including pinch hazards and permissible contact forces for collaborative operation.
- **ISO 12100** (risk assessment) and **ISO 13849-1** (safety-related parts of control systems) apply to holding functions that protect people, such as retaining a part after power or air loss.

Standards are updated periodically. Confirm current versions and their applicability for the machine and jurisdiction.

### Delivered Grip Force

#### Pneumatic Grippers

Grip force scales with air pressure and piston area:

$$F_{grip}=\eta\,p\,A=\eta\,p\,\frac{\pi D^2}{4}$$

with efficiency $\eta<1$ covering friction and mechanism losses, and a possible leverage factor from the finger kinematics. For a bore of $25\ \text{mm}$, $\eta=0.85$:

| Supply pressure | Delivered force |
| --- | --- |
| 5.4 bar | about 225 N |
| 6.0 bar | about 250 N |
| 6.6 bar | about 275 N |

Use the lowest credible supply pressure for the requirement check and the highest for the crush-limit check.

#### Electric Grippers

For a lead-screw drive with motor torque $T$ and lead $\ell$ (travel per revolution), the thrust is $F=2\pi\eta T/\ell$. Current-limited motors deliver force that depends on calibration and friction in the drive, so check the force repeatability specified by the manufacturer. Many electric grippers allow force to be commanded, which gives a direct way to limit grip force on fragile parts.

#### Spring-Closed and Self-Locking Grippers

Spring force varies with stroke and relaxes with age. Check the minimum force at the largest part size and end of life. Self-locking drives hold position on power loss, but the holding force depends on friction and can drop under vibration. Behavior varies by gripper design, so rely on manufacturer data.

#### Derating for Finger Length and Offset

Datasheet forces apply at a reference finger length and offset. Longer fingers and offset contacts reduce the force that the guide and mechanism can sustain, because the finger exerts a moment on the guide. Use the manufacturer's force-versus-length (or offset) curves. Finger mass adds to the moving mass and to the load on the robot flange, so include it in the dynamic load.

### The Grip Force Window

Grip force must lie between a lower bound set by slip and torsion and an upper bound set by damage and equipment limits:

$$F_{req}\ \le\ F_{delivered}\ \le\ F_{max}$$

where $F_{max}$ is the smallest of: the crush limit from the allowable contact pressure ($F_{crush}=p_{allow}A_{contact}$), the structural limit of the part (buckling or yielding of thin walls), the gripper's rated maximum, and the pad's load limit. The check uses the **minimum delivered force** against $F_{req}$, and the **maximum delivered force** against $F_{max}$. If no window exists, change the strategy: increase friction, move the grip, add form-fit, add contacts, or reduce acceleration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Grip Force Window (svg_diagram)</title>
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Grip Force Window (svg_diagram)</text>
<rect x="60" y="120" width="150" height="50" fill="#f5b7b1" stroke="#7b241c" stroke-width="1" />
<rect x="210" y="120" width="150" height="50" fill="#fcf3cf" stroke="#7d6608" stroke-width="1" />
<rect x="360" y="120" width="200" height="50" fill="#d5f5e3" stroke="#1e8449" stroke-width="1" />
<rect x="560" y="120" width="30" height="50" fill="#f5b7b1" stroke="#7b241c" stroke-width="1" />
<text x="135" y="150" text-anchor="middle" font-size="12" fill="#222222">Slip</text>
<text x="285" y="150" text-anchor="middle" font-size="12" fill="#222222">Safety margin</text>
<text x="460" y="150" text-anchor="middle" font-size="12" fill="#222222">Operating window</text>
<line x1="210" y1="108" x2="210" y2="172" stroke="#222222" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="360" y1="108" x2="360" y2="172" stroke="#222222" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="560" y1="108" x2="560" y2="172" stroke="#222222" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="210" y="100" text-anchor="middle" font-size="12" fill="#222222">F_slip</text>
<text x="360" y="100" text-anchor="middle" font-size="12" fill="#222222">F_design = S·F_slip</text>
<text x="560" y="100" text-anchor="middle" font-size="12" fill="#222222">F_crush</text>
<line x1="60" y1="178" x2="590" y2="178" stroke="#222222" stroke-width="1.5" />
<line x1="60" y1="174" x2="60" y2="182" stroke="#222222" stroke-width="1.5" />
<line x1="185" y1="174" x2="185" y2="182" stroke="#222222" stroke-width="1.5" />
<line x1="310" y1="174" x2="310" y2="182" stroke="#222222" stroke-width="1.5" />
<line x1="435" y1="174" x2="435" y2="182" stroke="#222222" stroke-width="1.5" />
<line x1="560" y1="174" x2="560" y2="182" stroke="#222222" stroke-width="1.5" />
<text x="60" y="196" text-anchor="middle" font-size="12" fill="#222222">0</text>
<text x="185" y="196" text-anchor="middle" font-size="12" fill="#222222">50</text>
<text x="310" y="196" text-anchor="middle" font-size="12" fill="#222222">100</text>
<text x="435" y="196" text-anchor="middle" font-size="12" fill="#222222">150</text>
<text x="560" y="196" text-anchor="middle" font-size="12" fill="#222222">200</text>
<text x="320" y="214" text-anchor="middle" font-size="12" fill="#222222">Grip force per jaw (N), illustrative</text>
<line x1="398" y1="240" x2="485" y2="240" stroke="#1f618d" stroke-width="3" />
<line x1="398" y1="232" x2="398" y2="248" stroke="#1f618d" stroke-width="3" />
<line x1="485" y1="232" x2="485" y2="248" stroke="#1f618d" stroke-width="3" />
<text x="441" y="266" text-anchor="middle" font-size="12" fill="#1f618d">Delivered force range (pressure, efficiency, offset tolerances)</text>
<text x="320" y="296" text-anchor="middle" font-size="12" fill="#222222">Illustrative values: F_slip = 60 N, S = 2, F_crush = 200 N. The delivered range must lie inside the operating window.</text>
<text x="320" y="314" text-anchor="middle" font-size="12" fill="#222222">F_slip is the grip force at which slip begins under the nominal load and nominal friction.</text>
</svg>

### Calculation Workflow

```mermaid
flowchart TD
    A["Collect inputs: mass, center of mass, geometry, surfaces, motion profile"] --> B["Determine worst-case loads: gravity, peak and e-stop acceleration, rotation, process forces"]
    B --> C["Choose grip strategy: friction, form-fit, hybrid, attractive"]
    C --> D["Set contacts: number n, pad radius, effective friction"]
    D --> E["Compute Ft, axial load Fax, and moment M about grip axis"]
    E --> F["Compute required force: friction with torsion, and axial check"]
    F --> G["Apply safety factor S from partial factors or target failure probability"]
    G --> H["Convert to gripper requirement: pressure, efficiency, finger length, offset, finger mass"]
    H --> I{"Window exists: F_req <= delivered <= F_max?"}
    I -->|"No"| J["Change pad, grip location, strategy, motion profile, or gripper size"]
    J --> C
    I -->|"Yes"| K["Select gripper, define fail-safe behavior, and validate with tests"]
```

### Worked Example

**Example**

A $3.2\ \text{kg}$ steel housing is lifted by a two-jaw gripper with horizontal grip axis. The pads are polyurethane, with nominal friction $\mu=0.40$ from tests. Peak accelerations are $6\ \text{m/s}^2$ upward and $4\ \text{m/s}^2$ laterally (perpendicular to the grip axis). The pad contact radius is about $8\ \text{mm}$ (Hertzian, $\kappa=3\pi/16$). The safety factor from partial factors is $S=1.3\times1.2\times1.25=1.95$.

Load perpendicular to the grip axis:

$$F_t=m\sqrt{(g+a_z)^2+a_y^2}=3.2\times\sqrt{15.81^2+4^2}\approx52.2\ \text{N}$$

Friction-only requirement:

$$F_g=\frac{S\,F_t}{2\mu}=\frac{1.95\times52.2}{0.8}\approx127\ \text{N per jaw}$$

Torsion check with the center of mass $5\ \text{mm}$ from the grip axis: $M\approx0.253\ \text{N·m}$. The combined requirement is

$$N_{req}=\frac{S}{2\mu}\sqrt{F_t^2+\Big(\frac{M}{\kappa a_p}\Big)^2}\approx182\ \text{N per jaw}$$

If the center-of-mass offset were $20\ \text{mm}$, the moment rises to about $1.01\ \text{N·m}$ and the requirement to about $539\ \text{N per jaw}$.

Window check for a pneumatic gripper (bore $25\ \text{mm}$, $\eta=0.85$, supply $5.4$ to $6.6\ \text{bar}$): delivered force ranges from about $225\ \text{N}$ to $275\ \text{N}$. With an allowable pad pressure of $2\ \text{MPa}$ over $150\ \text{mm}^2$, the pad limit is $300\ \text{N}$. The window $182\ \text{N}\le F\le300\ \text{N}$ contains the delivered range, so the grip is acceptable under these assumptions.

**Conclusion of the example**: the torsional term governs the design, since moving the grip $15\ \text{mm}$ farther from the center of mass triples the requirement. Choosing the grip location is often more effective than increasing force.

### Computational Example

This Python example computes the part load (including rotational terms), the required grip force with torsion and axial checks, a reliability-based safety factor, and a pneumatic window check. It uses NumPy and the standard library.

**Example**

```python
import math
import numpy as np
from statistics import NormalDist

G = 9.81


def unit(v):
    v = np.asarray(v, dtype=float)
    return v / np.linalg.norm(v)


def part_load(m, a_lin, r_com=(0, 0, 0), omega=(0, 0, 0), alpha=(0, 0, 0),
              grip_axis=(1, 0, 0)):
    """Inertial and gravity load on the part, gripper frame (z up).
    r_com: part CoM relative to the grip centre (also the reference point of a_lin)."""
    a_lin, r = np.asarray(a_lin, float), np.asarray(r_com, float)
    w, al = np.asarray(omega, float), np.asarray(alpha, float)
    a_com = a_lin + np.cross(al, r) + np.cross(w, np.cross(w, r))
    F = m * (a_com - np.array([0.0, 0.0, -G]))      # force the jaws must apply
    ax = unit(grip_axis)
    F_t = F - np.dot(F, ax) * ax
    return dict(F_t=float(np.linalg.norm(F_t)),
                F_ax=float(abs(np.dot(F, ax))),
                M_axis=float(abs(np.dot(ax, np.cross(r, F)))))


def required_grip_force(load, mu, S, n=2, a_pad=None, kappa=3 * math.pi / 16):
    """Per-contact normal force: friction (tangential + torsion, elliptical limit)
    and axial-unloading checks."""
    tors = 0.0 if a_pad is None else load["M_axis"] / (kappa * a_pad)
    n_fric = S / (n * mu) * math.hypot(load["F_t"], tors)
    n_axial = S * load["F_ax"]
    return max(n_fric, n_axial), n_fric, n_axial


def reliability_safety_factor(p_fail, sigma_c, sigma_l):
    """Median capacity / median load for lognormal capacity and load."""
    beta = NormalDist().inv_cdf(1.0 - p_fail)
    return math.exp(beta * math.hypot(sigma_c, sigma_l))


def pneumatic_force(p_bar, bore_mm, eta):
    A = math.pi * (bore_mm * 1e-3 / 2.0) ** 2
    return eta * p_bar * 1e5 * A


if __name__ == "__main__":
    m, mu = 3.2, 0.40
    S = 1.3 * 1.2 * 1.25                 # friction scatter x load uncertainty x consequence
    print(f"Partial factors 1.3 x 1.2 x 1.25 -> S = {S:.2f}")

    for off in (0.005, 0.020):
        L = part_load(m, (0, 4.0, 6.0), r_com=(0, off, 0))
        Nreq, nf, na = required_grip_force(L, mu, S, n=2, a_pad=0.008)
        N_nt, _, _ = required_grip_force(L, mu, S, n=2, a_pad=None)
        print(f"CoM offset {off*1000:4.0f} mm | F_t = {L['F_t']:5.1f} N | M = {L['M_axis']:.3f} N*m | "
              f"no torsion: {N_nt:6.1f} N | with torsion: {Nreq:6.1f} N per jaw")

    L = part_load(m, (0, 4.0, 6.0), r_com=(0, 0.005, 0))
    Nreq, _, _ = required_grip_force(L, mu, S, n=2, a_pad=0.008)

    print()
    print("Pneumatic gripper, bore 25 mm, eta 0.85")
    for p in (5.4, 6.0, 6.6):
        print(f"  p = {p:.1f} bar -> F = {pneumatic_force(p, 25, 0.85):6.1f} N")
    F_min = pneumatic_force(5.4, 25, 0.85)
    F_max = pneumatic_force(6.6, 25, 0.85)
    p_allow, A_pad = 2.0e6, 150e-6
    F_crush = p_allow * A_pad
    print(f"Required {Nreq:.1f} N | delivered {F_min:.1f} to {F_max:.1f} N | "
          f"pad-pressure limit {F_crush:.1f} N")
    print(f"Window satisfied: {F_min >= Nreq and F_max <= F_crush}")

    print()
    print("Lognormal reliability-based safety factor (median capacity / median load)")
    for sc, sl in ((0.25, 0.15), (0.35, 0.20)):
        row = "  ".join(f"Pf={pf:g}: {reliability_safety_factor(pf, sc, sl):4.2f}"
                        for pf in (1e-2, 1e-3, 1e-4))
        print(f"  sigma_C={sc}, sigma_L={sl} | {row}")
```

**Output**



```
Partial factors 1.3 x 1.2 x 1.25 -> S = 1.95
CoM offset    5 mm | F_t =  52.2 N | M = 0.253 N*m | no torsion:  127.2 N | with torsion:  182.5 N per jaw
CoM offset   20 mm | F_t =  52.2 N | M = 1.012 N*m | no torsion:  127.2 N | with torsion:  538.6 N per jaw

Pneumatic gripper, bore 25 mm, eta 0.85
  p = 5.4 bar -> F =  225.3 N
  p = 6.0 bar -> F =  250.3 N
  p = 6.6 bar -> F =  275.4 N
Required 182.5 N | delivered 225.3 to 275.4 N | pad-pressure limit 300.0 N
Window satisfied: True

Lognormal reliability-based safety factor (median capacity / median load)
  sigma_C=0.25, sigma_L=0.15 | Pf=0.01: 1.97  Pf=0.001: 2.46  Pf=0.0001: 2.96
  sigma_C=0.35, sigma_L=0.2 | Pf=0.01: 2.55  Pf=0.001: 3.48  Pf=0.0001: 4.48
```

**Key Points of the Example**

- The friction-only requirement is about $127\ \text{N}$ per jaw, and adding torsion from a $5\ \text{mm}$ offset raises it to about $183\ \text{N}$. A $20\ \text{mm}$ offset raises it to about $539\ \text{N}$.
- The window check uses the minimum delivered force ($5.4\ \text{bar}$) against the requirement and the maximum delivered force ($6.6\ \text{bar}$) against the crush limit.
- The reliability-based factors assume lognormal capacity and load with the given spreads. Replace those values with measured data, and note that results change strongly with the friction spread.
- The elliptical torsion model is an approximation, and exact numbers also depend on the pad contact model. Treat computed forces as design estimates to confirm by testing.

### Verification and Validation

1. **Slip test.** Reduce the grip force slowly while holding the real part and record the force at which slip begins. The ratio of the design grip force to this slip force is the effective safety factor.
2. **Dynamic test.** Run the worst-case motion profile, including stops and reversals, with the actual part and pads.
3. **Contamination test.** Repeat with representative oil, coolant, dust, or moisture.
4. **Pressure and supply tests.** Measure delivered grip force at minimum and maximum supply conditions, using a force-measuring fixture or instrumented fingers.
5. **Aging test.** Repeat after pad wear-in and after wear or aging, since friction usually declines.
6. **Fail-safe test.** Verify behavior on loss of power or air, including part retention.
7. **Part inspection.** Check for marking, deformation, or damage at the maximum delivered force.

### Common Failure Modes

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Slip during acceleration | Load underestimated, friction lower than assumed | Re-measure $\mu$, include e-stop deceleration, raise $S$ |
| Part rotation in the grip | Torsion from center-of-mass offset | Grip near the center of mass, larger pads, form-fit, third contact |
| Jaw unloading under axial load | Load along the closing direction | Increase grip force, add stop or form-fit in the axial direction |
| Under-delivered force | Low supply pressure, efficiency loss, long fingers | Size for minimum delivered force and use derating curves |
| Part crushing or marking | Grip force too high for pad or part | Force limiting, softer pads, larger contact area, enveloping grip |
| Fingers too heavy | Finger mass not in dynamic load | Include finger mass, use lighter fingers |
| Spring relaxation | Spring-closed gripper force falls over life | Size using end-of-life force |
| Contaminated pads | Oil, dust, coolant | Cleaning, textured pads, covers, increase $S$ |
| Overly large safety factor stacking | Same uncertainty counted twice | Use design $\mu$ or $S$, not both, and apply partial factors once |
| Drop on power or air loss | No hold-on-failure design | Spring-closed or self-locking drive, mechanical lock |

### Practical Checklist

1. Define mass, center of mass, geometry, tolerances, surface, and fragility.
2. Define the worst-case motion, including peaks, reversals, and e-stop deceleration.
3. Add rotational and process loads.
4. Identify the friction value from measurements on real pad and part pairs, with contamination and wear.
5. Compute $F_t$, $F_{ax}$, and $M$ about the grip axis.
6. Compute the required force with torsion and axial checks.
7. Choose $S$ by partial factors or a reliability target, without double counting.
8. Convert to gripper terms: delivered force at minimum supply, derated for finger length and offset, including finger mass.
9. Check the upper limits: pad pressure, part strength, gripper rating.
10. Confirm that a window exists, otherwise change strategy.
11. Define fail-safe behavior and review safety standards for the application.
12. Validate by testing and schedule pad inspection and replacement.

**Conclusion**

Grip force calculation turns loads, friction, and geometry into a number, and safety factors turn that number into a reliable design. The core relation $F_g=S\,F_t/(n\mu)$ must be extended with rotational and impact loads, axial and torsional checks, and attention to where the grip is placed relative to the center of mass. The safety factor should reflect specific uncertainties (friction scatter, load uncertainty, consequences), either through partial factors or through a failure-probability target, rather than a single habitual value. Finally, the gripper must deliver the force across its tolerance band without exceeding the damage limit, so the result is a window to be verified with tests, not a single value to be trusted from calculation.

**Related Topics**

- Friction and coefficient of friction measurement for gripper pads
- Contact models: point contact, soft-finger, and surface contact
- Torsional friction and limit surfaces
- Form closure, force closure, and grasp quality metrics
- Grasp force optimization with convex programming
- Gripper selection, finger design, and force derating
- Vacuum gripper and magnetic gripper sizing
- Trajectory planning for payload-limited acceleration
- Force and slip sensing for adaptive grip force control
- Collaborative robot gripper safety (ISO/TS 15066) and fail-safe holding design