## Object Property Analysis for Mass, Shape, Fragility, Surface, and Temperature


Object property analysis is the step that converts what is known or measured about a target object into constraints and parameters for a grasp: which end-effector to use, where to grasp, how hard to squeeze, how fast to move, and which pad material to choose. A grasp that is geometrically valid can still fail if the object is heavier than assumed, too fragile for the commanded force, slipperier than expected, or hot enough to damage the fingertips. This reference covers how each of five property classes (mass, shape, fragility, surface, temperature) is described, measured, and mapped to grasp decisions, with a verified numerical example.

---

### Role in the Grasp Pipeline

Property analysis sits between perception and grasp execution. Estimated properties, together with their uncertainty, bound the feasible grasp parameters, and sensing during the grasp refines the estimates.

```mermaid
flowchart TD
    A["Sense: vision, depth, force-torque, tactile, thermal"] --> B["Estimate properties: mass, shape, fragility, surface, temperature"]
    B --> C["Attach uncertainty or conservative bounds"]
    C --> D["Map properties to constraints"]
    D --> E["Select gripper and pad material"]
    D --> F["Select grasp pose and contact locations"]
    D --> G["Compute grip force window and motion limits"]
    E --> H["Execute grasp and lift"]
    F --> H
    G --> H
    H --> I["Monitor: slip, force, temperature, weight"]
    I --> J{"Estimates consistent?"}
    J -- "Yes" --> K["Continue task"]
    J -- "No" --> L["Update properties and re-plan force, speed, or grasp"]
    L --> D
```

| Property | Typical quantities | Primary measurement sources | Main grasp decisions affected |
| --- | --- | --- | --- |
| Mass and inertia | $m$, center of mass $r_c$, inertia tensor | Force-torque sensor, joint torque, CAD and density | Grip force, payload limit, acceleration limits, grasp location |
| Shape | Dimensions, principal axes, curvature, convexity | Depth sensing, CAD, point clouds | Gripper aperture, contact placement, pad fit, collision clearance |
| Fragility | Critical force, pressure, acceleration | Testing, datasheets, tactile probing | Maximum grip force, speed, pad area |
| Surface | Friction, roughness, compliance, porosity, flatness | Tilt and pull tests, tactile estimation | Required force, pad material, suction suitability |
| Temperature | Object and gripper temperature, thermal properties | Infrared sensing, thermocouples | Pad rating, dwell time, sensor compensation, friction derating |

---

### Property Vector and Uncertainty

A planner can hold the properties in a single structure that records a nominal value and an uncertainty for each field:

$$\mathbf{p} = \left(m,\; r_c,\; \text{shape},\; \mu,\; F_{crit},\; T\right)$$

Common ways to handle uncertainty:

- **Worst-case bounds:** use the pessimistic end of each range (highest mass, lowest friction, lowest damage threshold) when computing the grip force window. This is simple but can make a task infeasible.
- **Probabilistic estimates:** carry a mean and variance, and select grasps that satisfy constraints at a chosen confidence level.
- **Adaptive refinement:** start conservatively, then update estimates during the lift (weight from force sensing, friction from micro-slip, temperature from contact sensing).
- **Defaults by object class:** when a property is unknown, use a conservative class prior (for example, a "fragile, wet, unknown mass" default) and tighten it as data arrives.

---

### Mass and Inertial Properties

Mass sets the load the grasp must carry. The center of mass $r_c$ determines the gravity torque on the grasp, and the inertia tensor matters for dynamic tasks and fast moves.

**Why it matters.** The friction grip requirement for a two-finger pinch is $2\mu f_n \ge SF\, m(g+a)$, where $f_n$ is the normal force per contact, $\mu$ the friction coefficient, $a$ the peak acceleration along the load direction, and $SF$ a safety factor. Mass enters directly, and the center-of-mass offset $d$ from the grasp axis produces a gravity torque $m g d$ that the contacts must resist.

**Context from everyday objects.** An analysis of human grasping found that 92 percent of grasped objects had a mass of 500 g or less, and 96 percent of grasp locations were 7 cm or less in width. This suggests modest payloads dominate many service tasks, but industrial parts can be far heavier, so the estimate should come from the actual object. [isc](https://manuscript.isc.ac/Inventory/49/23447.htm)

#### Estimation Methods

| Method | How it works | Limits |
| --- | --- | --- |
| Static weighing with a force-torque sensor | $m \approx f_z/g$ after lift, with the empty-gripper reading subtracted | Needs a stationary, vertical gravity direction and a calibrated sensor |
| Multi-pose least squares | Reorient the object and fit mass, center of mass, and sensor bias | Needs several poses and reachable orientations |
| Joint torque or motor current | Infer payload from the extra torque at the joints | Affected by friction, calibration, and arm dynamics |
| Dynamic identification | Fit inertial parameters from a moving trajectory using the Newton-Euler regressor | Needs informative excitation and accurate accelerations |
| Priors from CAD and density | $m = \rho V$ from a shape estimate and a material guess | Hollow, composite, or filled objects violate the density assumption |
| Learned or visual estimation | Predict mass from images or object class | Uncertain for unusual objects |

**Multi-pose model.** For tool pose $i$, let $g_i$ be the gravity vector expressed in the sensor frame. A rigidly held object with mass $m$ and center of mass $r_c$ produces

$$f_i = m\, g_i + b_f, \qquad \tau_i = c \times g_i + b_\tau = -[g_i]_\times\, c + b_\tau, \qquad c = m\, r_c$$

where $b_f$ and $b_\tau$ are sensor force and torque biases and $[g]_\times$ is the skew-symmetric matrix of $g$. Stacking all poses gives a linear system $A x = y$ in the unknowns $x = [m,\, c,\, b_f,\, b_\tau]$ (10 unknowns), solved by least squares. The estimate covariance is approximately $\sigma^2 (A^T A)^{-1}$ for equal, independent noise. Including poses with opposite gravity directions separates the bias from the gravity-dependent terms.

**Dynamic identification.** For a moving object, the wrench is linear in the inertial parameter vector $\phi$:

$$w = Y\!\left(\ddot p,\, \omega,\, \dot\omega,\, R\right)\phi, \qquad \phi = \left[m,\; m\, r_c^T,\; I_{xx},\, I_{xy},\, I_{xz},\, I_{yy},\, I_{yz},\, I_{zz}\right]^T$$

where $Y$ is the regressor built from the measured motion. The trajectory must excite all parameters, or some (typically the inertia terms) remain poorly determined.

**Practical considerations:**

- Subtract the gripper's own mass, cables, and tool wrench (tare) from measurements.
- Allow vibration to settle before reading, and filter noise.
- Force-torque sensors drift with temperature and time, so re-zero periodically.
- Containers with liquids can slosh, so mass and center of mass vary during motion.
- The estimate is only valid while the object is rigidly held. Slip changes the apparent center of mass.

---

### Shape and Geometry

Shape determines whether a grasp is physically possible and where the contacts should go.

**Descriptors:**

- **Bounding box and principal axes** (for example, via principal component analysis of the surface points): give overall dimensions and the narrowest direction.
- **Local width and aperture:** the distance between candidate contact points, which must fit within the gripper stroke.
- **Surface normals and curvature:** determine the friction-cone alignment and the contact patch size.
- **Convexity and convex hull:** concave regions may be unreachable by pads but can host hooks or enveloping fingers.
- **Primitives and symmetry:** fitting cylinders, boxes, spheres, or superquadrics gives parameterized grasps and simplifies planning.
- **Topology:** handles, holes, thin walls, and flanges offer alternative grasp features.

**Acquisition:** depth cameras and point clouds, multi-view fusion, CAD models, and shape completion for the hidden side. Occlusion, transparency, reflective surfaces, and sensor noise all degrade the shape estimate, so planners should treat the estimate as uncertain, especially near the contacts.

**Mapping shape to grasp parameters:**

- **Aperture check:** require $w_{max} - w_{obj} \ge \delta$ for a clearance margin $\delta$, where $w_{max}$ is the gripper opening and $w_{obj}$ the object width at the contacts.
- **Antipodal condition for a two-contact grasp:** the line joining the contacts must lie inside both friction cones, that is, the angle $\beta_i$ between each inward normal and that line satisfies $\beta_i \le \arctan\mu$.
- **Narrowest-axis heuristic:** An analysis of human grasps suggests that grasping an object along its smallest axis could be a reliable default behavior for grasp planners. [yale](https://www.eng.yale.edu/grablab/pubs/Feix_TOH2014_1.pdf)
- **Pad fit:** flat pads suit flat faces (large contact area, high torsional capacity), while curved or V-shaped fingers suit cylinders.
- **Center-of-mass offset:** the offset between the grasp axis and the center of mass drives the pivot torque. A mesh centroid assumes uniform density, which may not hold.
- **Clearance:** finger envelopes must avoid neighboring objects and the support surface during approach.

---

### Fragility

Fragility is the object's tolerance to the loads that grasping and handling impose. It is not a single number, because objects fail in different ways.

| Damage mode | Typical load | Fragility measure |
| --- | --- | --- |
| Crushing | Static grip force | Critical force $F_{crit}$ |
| Indentation or bruising | Local contact pressure | Critical pressure $p_{crit}$ |
| Impact or shock | Acceleration, collision at contact | Critical acceleration, critical velocity change |
| Vibration | Repeated motion | Frequency-dependent limits |
| Surface damage | Sliding, abrasion, point contacts | Allowed contact types and forces |
| Deformation | Sustained or plastic loading | Allowable deflection |

**Shock fragility standards.** In the ASTM D3332 test methods, critical acceleration is the acceleration level, for a minimum velocity change, above which product damage occurs, and a product usually has a different critical acceleration for each tested direction. The methods determine the critical velocity change first and the critical acceleration second. The resulting data are used in designing shipping containers and improving product ruggedness. The same orientation-dependent thinking applies to handling: a part may tolerate squeezing along one axis and not another. [ASTM D3332 99 +2](https://cdn.standards.iteh.ai/samples/4629/7ff82f37b4404e33a24b6ab286feb438/ASTM-D3332-99.pdf)

**Constraints on the grasp:**

- **Force ceiling:** $F_{hi} = F_{crit}/SF_d$, where $SF_d$ is a damage safety factor.
- **Pressure ceiling:** $p = f_n/A_c \le p_{crit}/SF_d$, so a larger pad contact area $A_c$ allows more force at the same pressure.
- **Acceleration limit:** peak handling acceleration should stay below the critical acceleration divided by a safety factor for the loading direction.
- **Contact speed limit:** approach velocity at first contact should keep impact loads within the shock tolerance.

**Sources of fragility data:** supplier specifications, standardized or in-house crush and drop tests, material-class priors with conservative defaults, and tactile probing during the grasp. Variability between individual items (for example, ripeness of produce) means estimates should include a margin.

#### Grip Force Window

Slip prevention sets a lower bound and damage prevention an upper bound on the normal force per contact for $n_c$ contacts sharing the load:

$$F_{lo} = \frac{SF_s\, m\,(g + a)}{n_c\, \mu}, \qquad F_{hi} = \frac{F_{crit}}{SF_d}, \qquad F_{lo} \le F \le F_{hi}$$

The *window ratio* $F_{hi}/F_{lo}$ indicates how much control margin exists. If $F_{lo} > F_{hi}$, no force satisfies both constraints.

(SVG diagram of the window:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 250" width="560" height="250" role="img">
<title>Grip Force Window (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Grip Force Window (svg_diagram)</text>
<text x="40" y="52" font-size="12" font-family="sans-serif" fill="currentColor">Feasible case: F_lo &lt; F_hi</text>
<rect x="40" y="70" width="160" height="26" fill="currentColor" fill-opacity="0.08" />
<rect x="200" y="70" width="200" height="26" fill="currentColor" fill-opacity="0.30" />
<rect x="400" y="70" width="120" height="26" fill="currentColor" fill-opacity="0.08" />
<line x1="40" y1="83" x2="530" y2="83" stroke="currentColor" stroke-width="1.5" marker-end="url(#aw)" />
<line x1="200" y1="64" x2="200" y2="102" stroke="currentColor" stroke-width="2" />
<line x1="400" y1="64" x2="400" y2="102" stroke="currentColor" stroke-width="2" />
<text x="120" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">slip</text>
<text x="300" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">window</text>
<text x="460" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">damage</text>
<text x="200" y="118" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">F_lo</text>
<text x="400" y="118" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">F_hi</text>
<text x="40" y="154" font-size="12" font-family="sans-serif" fill="currentColor">Infeasible case: F_lo &gt; F_hi</text>
<rect x="40" y="172" width="290" height="26" fill="currentColor" fill-opacity="0.10" />
<rect x="230" y="172" width="290" height="26" fill="currentColor" fill-opacity="0.10" />
<line x1="40" y1="185" x2="530" y2="185" stroke="currentColor" stroke-width="1.5" marker-end="url(#aw)" />
<line x1="230" y1="166" x2="230" y2="204" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="166" x2="330" y2="204" stroke="currentColor" stroke-width="2" />
<text x="230" y="218" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">F_hi</text>
<text x="330" y="218" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">F_lo</text>
<text x="280" y="238" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Overlapping slip and damage regions: no safe force exists</text>
</svg>

**Remedies when the window is empty:** raise friction (pad material or texture), increase the number of contacts or use a supporting cradle, enlarge pad area to reduce pressure, reduce acceleration, or change the grasp or gripper type.

---

### Surface Properties

Surface properties govern the interface between pad and object.

| Property | Effect on grasping | Measurement or estimate |
| --- | --- | --- |
| Friction coefficient $\mu$ | Sets the force needed to avoid slip, and torsional capacity | Tilt test ($\mu = \tan\theta_{slip}$), pull test, tactile slip onset |
| Roughness and texture | Alters friction, adhesion, and wear | Profilometry, visual or tactile classification |
| Wetness, oil, dust | Can reduce friction substantially | Visual inspection, tactile cues, process knowledge |
| Hardness and compliance | Affects contact area, damage, and pad conformity | Indentation tests, material class |
| Adhesion or tackiness | Can cause sticking and release problems for small parts | Process knowledge, release tests |
| Porosity and permeability | Leakage for vacuum grippers | Flow measurement, material class |
| Flatness and curvature | Seal quality for suction cups, contact area for pads | Depth sensing, flatness measurement |
| Reflectivity and transparency | Perception errors in vision and optical sensing | Sensor choice and cross-checks |
| Electrostatic charge | Attracts dust, can disturb light objects | Process knowledge, ionizers |

**Friction is highly variable.** Coefficients range from low values for wet, smooth surfaces to above 1 for clean elastomer on dry surfaces. Always measure the actual pad-object pair under the real conditions (contamination, temperature, pressure), and use a conservative value.

**Effects in design equations.** The lower force bound $F_{lo}$ is inversely proportional to $\mu$, so halving friction doubles the required grip force. Torsional (pivot) capacity of a soft contact also scales with $\mu$.

**Suction grippers.** The holding force is approximately $F = \Delta P \cdot A_{eff}$ for pressure difference $\Delta P$ and effective cup area $A_{eff}$, with a safety factor on top. Rough, porous, or curved surfaces leak, which reduces $\Delta P$ unless the vacuum source has enough flow. Check seal conditions and use flatness and porosity as primary screening properties for vacuum gripping.

---

### Temperature

Temperature affects the gripper, the object, and the sensors.

**Effects of temperature:**

- **Pad and gripper limits:** elastomers, adhesives, seals, and plastics have maximum (and minimum) service temperatures. Exceeding them degrades or destroys the pad.
- **Friction and stiffness:** elastomer modulus and friction vary with temperature, so the effective $\mu$ and contact area change.
- **Thermal expansion:** changes finger spacing and preload, which matters for tight-tolerance parts.
- **Object properties:** hot metals soften, chilled or frozen items become brittle, and condensation on cold parts lowers friction.
- **Sensor drift:** force-torque and tactile sensors drift with temperature, which biases mass and slip estimates.
- **Human safety:** hot objects and gripper surfaces can burn operators. Under ISO 13732, burn injury thresholds are defined in terms of the measured surface temperatures of hot bodies, because the contact temperature during skin contact is hard to measure. [preprints](https://preprints.org/manuscript/201808.0126/v2/download)

**Contact temperature estimate.** When a hot object touches a cooler pad, the interface temperature is a weighted average controlled by thermal effusivity $e = \sqrt{k \rho c}$ (conductivity $k$, density $\rho$, specific heat $c$). Effusivity is defined as the square root of the product of thermal conductivity and volumetric heat capacity. For two semi-infinite bodies brought into perfect contact, the interface temperature is a weighted mean set by their relative effusivities. [ipfs](https://bafybeiemxf5abjwjbikoz4mc3a3dla6ual3jsgpdr4cjr3oz3evfyavhwq.ipfs.dweb.link/wiki/Thermal_effusivity.html)[Wikipedia](https://www.wikipedia.org/wiki/Thermal_effusivity)

$$T_c = \frac{e_1 T_1 + e_2 T_2}{e_1 + e_2}$$

The relation holds for all times for semi-infinite bodies in perfect contact, and is also a good first guess for the initial contact temperature of finite bodies. It applies in a transient sense, to bodies large enough (or time scales short enough) to be treated as infinite. Contact resistance from roughness, oxidation, or contamination lowers the real interface temperature, so the formula is a conservative first estimate. [cavac](https://cavac.at/cavacopedia/Thermal%20effusivity)[wikiwand](https://www.wikiwand.com/en/articles/Thermal_effusivity)

**Thermal penetration check.** An order-of-magnitude penetration depth during a contact time $t$ is $\sqrt{\alpha t}$, with $\alpha = k/(\rho c)$. For a silicone-like pad ($\alpha \approx 1.4\times10^{-7}$ m²/s) held 10 s, this is about 1.2 mm, so pads several millimetres thick behave roughly as semi-infinite for that duration. [Inference] The exact depth criterion depends on the geometry and the accuracy needed.

**Measuring temperature:**

- **Infrared thermometers and thermal cameras:** non-contact, but low-emissivity surfaces (such as bare polished metal) can read much cooler than they are unless emissivity is corrected.
- **Thermocouples and contact sensors:** accurate but need contact and have response lag.
- **Process knowledge:** known furnace or oven exit temperatures, with time-based cooling models.

**Design responses:** choose pads rated for the contact temperature, limit dwell time, add thermal standoffs between pad and mechanism, use cooling or heat shields, derate friction and force limits at temperature extremes, and use temperature-compensated sensors.

---

### Integrating Properties Into Grasp Decisions

| Property finding | Typical decision |
| --- | --- |
| High mass or large center-of-mass offset | Larger grip force, wider contact spread, grasp nearer center of mass, lower acceleration, stronger gripper |
| Object wider than the stroke or too small for pads | Different gripper, different grasp axis, or tool change |
| Smooth or curved shape | Conformal or V-shaped fingers, enveloping grasp |
| Narrow window ratio (fragile and heavy or slippery) | Higher-friction pads, more contacts, support from below, slower motion, force control |
| Low friction (wet, oily) | Textured or tackier pads, higher force within window, suction if sealable |
| Porous or rough surface | Avoid vacuum, or use high-flow vacuum |
| High temperature | Heat-rated pads, limited dwell, thermal isolation, friction derating |
| Uncertain properties | Conservative defaults, slow lift test, adaptive force with slip and weight monitoring |

---

### Worked Example

**Example:** (A) Estimate the mass and center of mass of a held object from force-torque readings in six tool orientations with unknown sensor bias. (B) Compute the grip force window for several objects. (C) Estimate contact temperature for hot objects against elastomer pads.

**Parameters.** Part A: true mass 0.742 kg, center of mass $(12, -8, 45)$ mm, force bias $(0.15, -0.10, 0.20)$ N, torque bias $(0.005, 0.003, -0.004)$ N·m, noise $\sigma_f = 0.05$ N and $\sigma_\tau = 0.002$ N·m. Part B (illustrative values, to be replaced by tested data): peak acceleration 3 m/s², $SF_s = 2$, $SF_d = 1.5$, two contacts. Part C: approximate handbook-order material properties (check datasheets).

**Code:**

```python
import numpy as np
from dataclasses import dataclass

g = 9.81
rng = np.random.default_rng(7)

# ---------- A. Mass and CoM from F/T readings in several poses (with sensor bias) ----------
def skew(v): return np.array([[0,-v[2],v[1]],[v[2],0,-v[0]],[-v[1],v[0],0]])

m_true = 0.742
rc_true = np.array([0.012, -0.008, 0.045])
bf_true = np.array([0.15, -0.10, 0.20])       # force bias (N)
bt_true = np.array([0.005, 0.003, -0.004])    # torque bias (N m)
sig_f, sig_t = 0.05, 0.002

dirs = [(0,0,-1),(0,0,1),(1,0,0),(-1,0,0),(0,1,0),(0,-1,0)]   # gravity direction in sensor frame
rows, y = [], []
for dvec in dirs:
    gs = g * np.array(dvec, float)
    f = m_true*gs + bf_true + rng.normal(0, sig_f, 3)
    t = np.cross(m_true*rc_true, gs) + bt_true + rng.normal(0, sig_t, 3)
    # unknown x = [m, c(3), bf(3), bt(3)] with c = m*rc
    Af = np.hstack([gs.reshape(3,1), np.zeros((3,3)), np.eye(3), np.zeros((3,3))])
    At = np.hstack([np.zeros((3,1)), -skew(gs), np.zeros((3,3)), np.eye(3)])
    rows += [Af, At]; y += [f, t]
A = np.vstack(rows); y = np.concatenate(y)
x, *_ = np.linalg.lstsq(A, y, rcond=None)
m_est, c_est = x[0], x[1:4]
rc_est = c_est / m_est
print(f"mass: true {m_true:.3f} kg, est {m_est:.3f} kg (err {abs(m_est-m_true)/m_true*100:.2f} %)")
print("CoM est (mm):", np.round(rc_est*1e3,1), " true (mm):", np.round(rc_true*1e3,1),
      f" err norm {np.linalg.norm(rc_est-rc_true)*1e3:.2f} mm")
print("bias est f:", np.round(x[4:7],3), " t:", np.round(x[7:10],4))

# ---------- B. Property-to-grip-force window ----------
@dataclass
class Obj:
    name: str; m: float; mu: float; F_crit: float   # F_crit: damage force from testing (N), illustrative
def window(o, a=3.0, SF_slip=2.0, SF_dmg=1.5, n_contacts=2):
    F_lo = SF_slip * o.m * (g + a) / (n_contacts * o.mu)
    F_hi = o.F_crit / SF_dmg
    a_max = n_contacts * o.mu * F_hi / (SF_slip * o.m) - g     # acceleration allowed at F_hi
    return F_lo, F_hi, a_max
objs = [Obj("steel bracket", 1.2, 0.50, 500.0),
        Obj("soft fruit",    0.15, 0.60, 12.0),
        Obj("wet glass bottle", 0.5, 0.20, 200.0),
        Obj("wet fragile part", 0.15, 0.15, 12.0)]
for o in objs:
    lo, hi, am = window(o)
    verdict = "feasible" if lo <= hi else "INFEASIBLE"
    print(f"{o.name:17s} F_lo={lo:6.1f} N  F_hi={hi:6.1f} N  ratio={hi/lo:5.2f}  a_max@F_hi={am:6.2f} m/s^2  {verdict}")

# ---------- C. Contact temperature (semi-infinite bodies, perfect contact) ----------
def eff(k, rho, c): return np.sqrt(k*rho*c)
mats = {"steel": (45, 7800, 470), "aluminum": (205, 2700, 900),
        "silicone pad": (0.2, 1100, 1300), "polyurethane pad": (0.25, 1200, 1800)}
def Tc(Th, Tcold, a, b):
    ea, eb = eff(*mats[a]), eff(*mats[b])
    return (ea*Th + eb*Tcold)/(ea+eb), ea, eb
for obj_m, Th in [("steel", 200.0), ("aluminum", 80.0)]:
    for pad in ["silicone pad", "polyurethane pad"]:
        T, ea, eb = Tc(Th, 25.0, obj_m, pad)
        print(f"{obj_m:8s} at {Th:5.1f} C vs {pad:16s} at 25 C: e_obj={ea:7.0f}, e_pad={eb:5.0f} -> interface {T:6.1f} C")
```

**Output:**

```text
mass: true 0.742 kg, est 0.744 kg (err 0.24 %)
CoM est (mm): [12.  -7.9 44.9]  true (mm): [12. -8. 45.]  err norm 0.16 mm
bias est f: [ 0.124 -0.11   0.149]  t: [ 0.0042  0.0025 -0.0045]
steel bracket     F_lo=  30.7 N  F_hi= 333.3 N  ratio=10.84  a_max@F_hi=129.08 m/s^2  feasible
soft fruit        F_lo=   3.2 N  F_hi=   8.0 N  ratio= 2.50  a_max@F_hi= 22.19 m/s^2  feasible
wet glass bottle  F_lo=  32.0 N  F_hi= 133.3 N  ratio= 4.16  a_max@F_hi= 43.52 m/s^2  feasible
wet fragile part  F_lo=  12.8 N  F_hi=   8.0 N  ratio= 0.62  a_max@F_hi= -1.81 m/s^2  INFEASIBLE
steel    at 200.0 C vs silicone pad     at 25 C: e_obj=  12844, e_pad=  535 -> interface  193.0 C
steel    at 200.0 C vs polyurethane pad at 25 C: e_obj=  12844, e_pad=  735 -> interface  190.5 C
aluminum at  80.0 C vs silicone pad     at 25 C: e_obj=  22319, e_pad=  535 -> interface   78.7 C
aluminum at  80.0 C vs polyurethane pad at 25 C: e_obj=  22319, e_pad=  735 -> interface   78.2 C
```

The noise realization depends on the random seed, so the estimation errors vary between runs, and the object parameters are illustrative.

**Interpretation:**

1. **Mass and center of mass.** Six orientations (three axes, both directions) give a mass within 0.24 percent and a center of mass within 0.16 mm despite sensor bias and noise. The bias estimates are close but not exact (for example, the force bias z-component is 0.149 N versus the true 0.20 N), showing that bias and noise do not fully cancel, though the mass and center-of-mass estimates remain accurate. Opposing orientations are what allow the bias to be separated from the gravity-dependent terms.
2. **Grip force windows.** The steel bracket has a wide window (ratio about 10.8), so force control is easy. The soft fruit is feasible but narrow (ratio 2.5, with allowed acceleration about 22 m/s² at the damage-limited force), so force control accuracy matters. The wet glass bottle needs about 32 N because friction is low, yet remains feasible because glass tolerates much higher force.
3. **Infeasible case.** The wet fragile part needs at least 12.8 N to avoid slip but must stay below 8.0 N to avoid damage, so no force works. The negative allowed acceleration (about −1.8 m/s²) means the part cannot be held with the required safety factor even at rest. Two remedies from the formulas: raise friction to $\mu = 0.4$, which gives $F_{lo} \approx 4.8$ N (feasible), or use four contacts at $\mu = 0.15$, which gives $F_{lo} = 6.4$ N (feasible, ratio about 1.25). Larger pad area would also permit a higher force limit if pressure is the damage mechanism.
4. **Contact temperature.** The steel part at 200 °C has an effusivity roughly 24 times that of a silicone pad (about 12,800 versus 535), so the pad surface jumps to about 193 °C almost instantly. An insulating pad limits the heat flowing into the gripper body, but its surface still approaches the object temperature, so the pad material must be rated for that temperature. A conductive finger would stay cooler at the interface but would conduct heat into the mechanism. Real contact is cooler than the formula because of contact resistance and finite pad thickness, so use the result as a conservative estimate. For the aluminum part at 80 °C, the interface is about 79 °C.

---

### Sensing and Estimation Summary

| Property | Methods | Limitations |
| --- | --- | --- |
| Mass | Force-torque weighing, multi-pose fit, dynamic identification, joint torque | Bias drift, sloshing contents, slip during measurement |
| Center of mass | Multi-pose torque fit, balance test, CAD with density | Non-uniform density, requires reorientation |
| Shape | Depth cameras, point clouds, CAD, shape completion | Occlusion, transparent or shiny surfaces, noise |
| Fragility | Testing, supplier data, material class, tactile probing | Item-to-item variation, direction dependence |
| Friction | Tilt and pull tests, tactile micro-slip onset, material priors | Varies with contamination, temperature, pressure |
| Surface type | Vision-based material classification, tactile exploration | [Inference] Misclassification when appearance is ambiguous |
| Temperature | Infrared, thermal camera, thermocouple, process models | Emissivity errors, response lag |

---

### Limitations and Pitfalls

- **Stale or nominal properties.** Using catalog values for mass, friction, or fragility can be unsafe, because real items vary and conditions change (wetness, wear, temperature).
- **Coupled properties.** Temperature changes friction and stiffness, moisture changes friction and sometimes fragility, and a hot part may be softer, so properties should not be treated as independent.
- **Hidden mass distribution.** Hollow, composite, or filled objects violate the uniform-density assumption, which affects center-of-mass estimates.
- **Estimation under motion.** Mass estimates taken while accelerating or slipping are biased, so measure under quasi-static conditions or model the dynamics.
- **Shape uncertainty near contacts.** Small errors in surface position or normal can invalidate an antipodal grasp, especially for narrow parts.
- **Damage thresholds are not constants.** Critical force, pressure, and acceleration depend on direction, loading rate, contact area, and the individual item, so keep a margin and test representative samples.
- **Sensor limitations.** Force-torque drift, infrared emissivity errors, and vision failures on transparent or reflective objects can silently corrupt the property estimates.
- **Over-conservative defaults.** Stacking worst-case values can leave no feasible grasp, so use measured data and adaptive refinement where possible.

---

**Key Points**

- Object property analysis turns mass, shape, fragility, surface, and temperature into constraints on gripper choice, grasp pose, grip force, speed, and pad material.
- Mass and center of mass can be estimated from force-torque readings across several poses, with sensor bias included in the fit, and the resulting values set the load and the pivot torque the grasp must resist.
- Shape determines aperture fit, antipodal contact feasibility, pad fit, and clearance, and the narrowest axis is a useful default grasp direction.
- Fragility has several modes (crush, pressure, shock, vibration, surface damage) and is often direction-dependent, as shock-fragility standards that define critical acceleration per direction reflect.
- The grip force window $F_{lo} \le F \le F_{hi}$ combines slip prevention (mass, friction, acceleration) with damage prevention (critical force), and an empty window calls for higher friction, more contacts, larger pads, slower motion, or a different grasp.
- Surface properties, especially friction, are variable and must be measured for the actual pad-object pair, since the required grip force scales inversely with $\mu$.
- Temperature affects pad survival, friction, expansion, sensor drift, and operator safety, and the interface temperature can be estimated from thermal effusivities as a conservative first estimate.
- Carry uncertainty with every property, refine estimates during the lift, and monitor for slip, weight changes, and temperature during the task.

**Related Topics**

- Grasp wrench space and grasp quality metrics
- Friction cone and soft-finger contact models
- Slip detection and grip force control
- Inertial parameter identification for payloads
- Force-torque sensor calibration and drift compensation
- Gripper pad materials and surface treatments
- Vacuum gripper sizing and seal mechanics
- Tactile sensing for material and friction estimation
- Handling delicate and deformable objects
- Thermal management and heat-resistant end-effector design