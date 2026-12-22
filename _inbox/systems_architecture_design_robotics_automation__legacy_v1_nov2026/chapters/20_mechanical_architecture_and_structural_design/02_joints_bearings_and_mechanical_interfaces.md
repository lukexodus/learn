## Joints, Bearings and Mechanical Interfaces


### Overview

A robot is a set of rigid bodies connected through joints and attached to its environment through interfaces. Three layers of design decisions determine how closely the real machine matches its kinematic model:

1. **Joints (kinematic pairs)** define which relative motions between two links are allowed: rotation, translation, or a combination.
2. **Bearings and guides** are the physical components that realize those joints. They support loads in the directions the joint must resist while leaving the intended motion free.
3. **Mechanical interfaces** transfer load, torque, and position between components: flanges, bolted joints, dowel pins, shaft-hub connections, couplings, tool changers, kinematic couplings, and the seals and cable passages that surround them.

A joint is only as good as the weakest element in its load path. Bearing play, flange compliance, bolt preload loss, and a worn coupling all appear as tip error, vibration, or lost controllability, even when the gearbox and motor are excellent.

**Key Points**

- A bearing should constrain every degree of freedom except the intended one, and do so with enough stiffness that the remaining constraints behave as rigid in the kinematic model.
- Rolling-bearing life scales with the cube (balls) or the 10/3 power (rollers) of the load ratio $C/P$, so modest load increases shorten life sharply.
- Robot joints mostly oscillate rather than rotate continuously, which breaks the assumptions behind standard life calculations and introduces lubrication and false-brinelling risks.
- Preload buys stiffness and removes play at the cost of friction, heat, and life. The stiffness gain is sublinear (roughly the cube root of preload for ball contacts).
- Location and clamping are different jobs: dowel pins or machined registers locate parts, and preloaded fasteners clamp them.
- Exact-constraint design avoids tolerance-induced stress. Overconstrained designs work only when tolerances, flexures, or compliance absorb the error.
- Interfaces are sized by the cumulative stiffness, strength, and repeatability requirement of the whole load path, not by the nominal strength of any single part.

---

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Kinematic pair (joint) | Connection of two links that permits a defined relative motion: revolute (R), prismatic (P), cylindrical (C), universal (U), spherical (S), planar, helical |
| Bearing | Machine element that supports a load while permitting relative motion between two parts |
| Dynamic load rating $C$ | Constant load under which a bearing reaches a rating life of one million revolutions (ISO 281 basis) |
| Static load rating $C_0$ | Load corresponding to a defined contact stress, beyond which permanent raceway deformation becomes significant |
| Equivalent dynamic load $P$ | Single load, combining radial, axial, and moment components, used in life calculations |
| $L_{10}$ life | Life reached or exceeded by 90% of a large group of identical bearings under identical conditions |
| Preload | Internal load set in a bearing or bearing pair so that no rolling element is unloaded under working loads |
| Clearance / play / backlash | Free relative movement before the load path engages; radial or axial play in bearings, angular lost motion in transmissions |
| Runout (TIR) | Total indicator reading of axis or surface wander during rotation |
| Hysteresis / lost motion | Difference in output position when the same input is approached from opposite directions |
| Exact constraint | A design in which the number of independent constraints equals the degrees of freedom to be removed |
| Datum | Reference feature from which dimensions and tolerances are established |
| Fit | Relationship between mating dimensions: clearance, transition, or interference |
| Fretting / false brinelling | Wear and raceway damage from micro-motion without full rolling, often from vibration or small oscillations |

---

### Joints and Constraint Design

#### Joint Types and How They Are Realized

| Joint | Motion allowed | Typical realization in robots | Main design concern |
| --- | --- | --- | --- |
| Revolute (R) | 1 rotation | Paired angular contact bearings, crossed roller bearing, deep groove pair, plain bushing | Moment stiffness, runout, friction, sealing |
| Prismatic (P) | 1 translation | Profiled rail, crossed roller slide, round rail with bushings, air bearing | Parallelism, stiffness, straightness, contamination |
| Cylindrical (C) | Rotation and translation along one axis | Bushing on a shaft, ball spline | Tilting clearance, wear |
| Universal (U) | 2 rotations with intersecting axes | Cross-and-yoke with needle bearings, gimbal | Bearing preload, backlash |
| Spherical (S) | 3 rotations | Rod-end or ball-and-socket with liner, preloaded ball joint | Clearance, wear, friction variation |
| Flexure hinge | Small rotation or translation by elastic deformation | Notch or leaf-spring hinges in monolithic material | Limited travel, fatigue stress, parasitic shift |
| Cable or tendon joint | Rotation actuated remotely | Pulley on bearing, tendon routing | Friction, stretch, slack |

A realistic joint is never a perfect pair. It has finite stiffness in the constrained directions, finite friction in the free direction, and small parasitic motions. The kinematic model works only while those imperfections stay small compared with the accuracy budget.

#### Exact Constraint

A free rigid body has six degrees of freedom, and each independent contact or rigid constraint removes one. In an exactly constrained design, the constraints are sufficient and independent, so dimensional errors produce small shifts in position rather than internal stress.

- A ball in a cone removes three translations, a ball in a V-groove removes two, and a ball on a flat removes one.
- The classic 3-2-1 pattern gives six constraints: three contacts for one plane, two for a second, and one for the third.
- Overconstraint is common in practice: two parallel rails under one carriage, three or more bearings on one shaft, or multiple bolted flanges. It is acceptable when one of the constraints is compliant (a floating bearing, a flexure, an elastic mount) or when tolerances are tight enough that the resulting stresses stay safe.

**Key Points**

- Two linear rails sharing a carriage are a typical overconstraint. Parallelism error between the rails produces binding force, so one rail is commonly the datum rail (fixed) and the other is allowed to float, or the carriage mounts through a flexure.
- Two bearings on a shaft are nearly always overconstrained axially, so one is a locating bearing and the other a non-locating ("floating") bearing, or the pair is preloaded to a defined level.

#### Flexure Joints

A flexure hinge replaces a bearing with an intentionally thin section that bends. It has no friction, no backlash, no wear, and no lubricant, at the cost of limited travel and a restoring torque. For a circular notch hinge of radius $R$, minimum thickness $t$, and width $b$, a widely used estimate of the rotational stiffness is

$$k_\theta\approx\frac{2\,E\,b\,t^{5/2}}{9\pi\,R^{1/2}}$$

The hinge is limited by peak bending stress at the notch, which bounds the allowed rotation for a chosen material and fatigue life. Flexures suit precision stages, compliant grippers, and micro-positioning, and they are usually unsuitable for large-angle, high-torque robot joints.

---

### Rotary Bearings

#### Bearing Types

| Type | Loads carried | Moment capacity | Friction and speed | Typical robot use |
| --- | --- | --- | --- | --- |
| Deep groove ball | Radial, light axial | Low (single) | Low friction, high speed | Motor shafts, light-duty joints |
| Angular contact ball (15°, 25°, 40° contact angles) | Radial plus axial in one direction | Good when paired | Low friction, high speed | Spindles, preloaded pairs in joint shafts |
| Four-point contact ball | Axial both ways, radial, moderate moment | Moderate | Higher friction than deep groove | Compact joint stages |
| Cylindrical roller | High radial | None to low | Low friction | Heavy radial supports |
| Tapered roller | Radial plus axial in one direction | Good when paired | Higher friction | Heavy-duty joints, wheels |
| Crossed roller | Radial, axial, and moment in one bearing | High | Moderate friction, slow to medium speed | Output bearings of harmonic-drive and other compact joints, rotary tables |
| Thin-section (constant cross-section) ball | Radial, axial, moment in light service | Moderate | Low friction | Hollow-bore light joints, gimbals |
| Needle roller | High radial in a small envelope | None | Moderate | U-joints, planet gear pins |
| Plain (sleeve) bearing, polymer or bronze | Radial, with limited speed | Depends on geometry | Higher friction, no rolling fatigue | Low-speed pivots, contaminated or washdown environments |
| Spherical plain / rod end | Misalignment-tolerant radial | None | Higher friction, wear | Linkages, tie rods |
| Slewing ring | All loads, large diameters | Very high | Low speed | Base joints of large manipulators, turntables |

Air and magnetic bearings offer near-zero friction and very high precision, but need supply systems or controllers and are niche in robotics.

```mermaid
flowchart TD
    A["Identify loads: radial, axial, moment, shock"] --> B{"Motion type"}
    B -- "Continuous rotation" --> C{"Significant moment load?"}
    B -- "Small-angle oscillation" --> D["Check lubricant redistribution and false brinelling risk; consider crossed roller, preloaded pair, or plain bearing"]
    B -- "Linear" --> L["Profiled rail, crossed roller slide, or plain guide"]
    C -- "Yes" --> E{"Compact axial length required?"}
    C -- "No" --> F{"High speed with light load?"}
    E -- "Yes" --> G["Crossed roller or four-point contact bearing"]
    E -- "No" --> H["Duplex angular contact pair, back-to-back"]
    F -- "Yes" --> I["Deep groove ball bearing"]
    F -- "No" --> J["Angular contact or roller bearing"]
```

#### Load Ratings and Life

The basic rating life, in millions of revolutions, follows ISO 281:

$$L_{10}=\left(\frac{C}{P}\right)^{p},\qquad p=3\ \text{(ball)},\quad p=\tfrac{10}{3}\ \text{(roller)}$$

A modified form adds a reliability factor $a_1$ and a life-modification factor $a_{ISO}$ for lubrication and contamination: $L_{nm}=a_1\,a_{ISO}\,(C/P)^p$. The equivalent load for combined loading is

$$P=X\,F_r+Y\,F_a$$

where $X$ and $Y$ come from the bearing catalog. A moment load $M$ on a bearing with pitch circle diameter $d_p$ is often converted to an equivalent radial load $F_{eq}\approx 2M/d_p$, but crossed roller and four-point contact bearings have manufacturer-specific formulas, and those should be used.

For a varying duty cycle, the cubic-mean (more generally $p$-th power mean) load, with $q_i$ the fraction of **revolutions** spent at load $P_i$, is

$$P_m=\left(\sum_i q_i\,P_i^{\,p}\right)^{1/p}$$

**Static safety.** The static safety factor is $s_0=C_0/P_0$. Static ratings correspond to a contact stress on the order of 4 GPa, so collision loads and overloads in robots must be compared against $C_0$ with a margin rather than against $C$. Acceptable $s_0$ depends on the application; manufacturers recommend higher values for shock loading.

**Minimum load.** Rolling bearings need a minimum load (typically a small percentage of $C$) to keep the rolling elements rolling instead of skidding. Lightly loaded, fast-accelerating joints can violate this.

**Oscillating motion.** Most robot joints swing through limited angles. A rough way to convert oscillation to equivalent revolutions is to count the ring travel: a swing of total angle $\beta$ out and back gives $2\beta/360^\circ$ revolutions per cycle. This is an approximation [Inference]. For small $\beta$, the rolling elements shuttle over the same small arc, lubricant may not be redistributed, and fretting-type damage can dominate before fatigue does. Catalogs supply correction methods for oscillation, and life tests should confirm the result.

**Example**

A roller-type output bearing with an assumed dynamic rating of 18 kN sees three load phases (3 kN for 50% of revolutions, 6 kN for 40%, 10 kN for 10%). The joint oscillates through a 60° swing at 20 cycles per minute.

```python
C_KN, P_EXP = 18.0, 10.0 / 3.0          # dynamic rating (kN, assumed) and roller exponent

# (equivalent load kN, fraction of total revolutions) per duty phase
phases = [(3.0, 0.50), (6.0, 0.40), (10.0, 0.10)]
assert abs(sum(q for _, q in phases) - 1.0) < 1e-12

pm = sum(q * p**P_EXP for p, q in phases) ** (1.0 / P_EXP)
l10_mrev = (C_KN / pm) ** P_EXP

swing_deg, cycles_per_min = 60.0, 20.0   # total swing per half-cycle, cycle rate
rev_per_cycle = 2.0 * swing_deg / 360.0  # out and back
rev_per_hour = rev_per_cycle * cycles_per_min * 60.0
hours = l10_mrev * 1e6 / rev_per_hour

print(f"Cubic-mean equivalent load Pm = {pm:.2f} kN  (C/Pm = {C_KN/pm:.2f})")
print(f"L10 = {l10_mrev:,.0f} million revolutions")
print(f"Equivalent revolutions: {rev_per_cycle:.3f} rev/cycle, {rev_per_hour:,.0f} rev/h")
print(f"L10 = {hours:,.0f} h  (= {hours/4000:.1f} years at 4000 h/year)")
```

**Output**



```
Cubic-mean equivalent load Pm = 6.00 kN  (C/Pm = 3.00)
L10 = 39 million revolutions
Equivalent revolutions: 0.333 rev/cycle, 400 rev/h
L10 = 97,497 h  (= 24.4 years at 4000 h/year)
```

The 10 kN phase uses only 10% of the revolutions but dominates the mean load because of the high exponent. The long computed life is misleading for small oscillations: it is an upper bound on fatigue life, and lubrication starvation, false brinelling, seal wear, or contamination will more likely limit the real bearing. Treat it as a sizing screen, not a life prediction.

#### Preload and Stiffness

Preload removes internal clearance, so the bearing responds to small loads with no free play, and it raises stiffness. Methods include:

- **Fixed (rigid) preload:** spacers or shims of controlled length set a constant axial displacement. High stiffness, but preload varies with thermal expansion.
- **Spring (constant-force) preload:** a spring or wave washer applies nearly constant force. Preload is stable against temperature and wear, with lower stiffness.
- **Matched duplex sets:** ground pairs supplied with a defined preload class (light, medium, heavy).

| Duplex arrangement | Description | Effect |
| --- | --- | --- |
| DB (back-to-back, "O") | Contact lines diverge toward the bearing axis | Wide effective spread, highest moment stiffness, less tolerant of misalignment |
| DF (face-to-face, "X") | Contact lines converge | Lower moment stiffness, more tolerant of housing misalignment |
| DT (tandem) | Same orientation | Shares axial load in one direction |

Hertz contact theory gives a sublinear stiffness gain with preload. For point (ball) contact, the approach $\delta\propto Q^{2/3}$ for contact force $Q$, so the stiffness $k=dQ/d\delta\propto Q^{1/3}$. Doubling the preload raises the contact stiffness by about $2^{1/3}\approx1.26$, and quadrupling it gives about 1.59. For line (roller) contact, the exponent is closer to 0.9, so stiffness depends even more weakly on preload [Inference: empirical exponent]. The cost of preload is friction torque, heat, and life, since the preload adds to every rolling element's load. A common strategy is to use the lowest preload that keeps the joint free of play under the operating loads.

**Friction torque.** A simplified estimate is

$$M_f\approx\mu_b\,P\,\frac{d_m}{2}$$

where $d_m$ is the mean diameter and $\mu_b$ an equivalent friction coefficient, in the range of roughly 0.001 to 0.0025 depending on bearing type (lowest for cylindrical rollers, higher for four-point contact balls). Seals, grease drag, and preload add to this; catalog methods should be used for final values.

#### Bearing Arrangements

- **Locating / non-locating:** one bearing fixes the shaft axially, the other slides in its housing to absorb thermal growth.
- **Preloaded pair:** two angular contact or tapered bearings adjusted against each other, so both axial directions are controlled. Thermal growth must be accommodated in the preload design.
- **Single crossed roller bearing:** one component provides radial, axial, and moment support in a compact envelope, which is why it is common for joint outputs. It requires flat, stiff mounting surfaces because housing distortion transfers directly to the raceways.

**Thermal effects.** Differential expansion changes preload. For a 100 mm span, a 30 K rise expands aluminum by about 69 µm and steel by about 34.5 µm, a 34.5 µm difference that can be larger than the elastic preload displacement of the bearing. Mixed-material joints (aluminum housing, steel shaft) therefore need either a spring preload, a floating arrangement, or a thermal analysis across the operating range.

#### Shaft and Housing Fits

Bearing rings need a correct fit so that they neither creep on their seats nor lose clearance.

| Condition | Typical fit guidance (verify with the bearing manufacturer) |
| --- | --- |
| Rotating inner ring with normal load | Transition to light interference on the shaft (for example k5, m5) |
| Stationary outer ring | Transition or light clearance in the housing (for example H7, J7) |
| Floating (non-locating) ring | Clearance fit so it can slide axially |
| Thin-section and crossed roller bearings | Tight geometric tolerances on flatness, perpendicularity, and roundness of seats, since thin rings conform to the seat shape |

Too much interference reduces radial clearance and increases preload; too little allows the ring to creep and fret the seat.

---

### Linear Guides and Prismatic Joints

| Guide type | Characteristics | Typical robot use |
| --- | --- | --- |
| Profiled rail, recirculating ball | High load in several directions, moment capacity, widely available | Gantries, linear axes, pick-and-place |
| Profiled rail, recirculating roller | Higher stiffness and load, more sensitive to mounting accuracy | Machining and heavy axes |
| Crossed roller slide | Very smooth, high precision, limited travel, no recirculation | Precision stages, small axes |
| Round shaft with linear bushings | Low cost, tolerates some misalignment, lower stiffness | Light duty |
| Plain / polymer liner | Low noise, works unlubricated, tolerates contamination | Washdown and dusty environments |
| Air bearing | Near-frictionless, very smooth, needs clean air | Precision and semiconductor |
| Flexure stage | No friction, limited travel | Micro-positioning |

**Life and loading.** The same exponent law applies: $L=L_{ref}(C/P)^p$, with $p=3$ for ball guides and $p=10/3$ for roller guides. The reference distance is 50 km in many catalogs and 100 km in ISO 14728-based ones, so the basis must be checked. Combined loading is evaluated by a utilization sum such as

$$\frac{|F_y|}{C_y}+\frac{|F_z|}{C_z}+\frac{|M_x|}{M_{x,R}}+\frac{|M_y|}{M_{y,R}}+\frac{|M_z|}{M_{z,R}}\le\text{limit}$$

for which the manufacturer's combined-load formula and its static and dynamic limits should be used.

**Mounting.** Rail life and accuracy depend on the flatness and stiffness of the mounting surface. Bolted rails copy the shape of the base, so base flatness errors become straightness errors of the axis. The rail's datum edge, fastener torque sequence, and preload class (light, medium, heavy) all need specification. Heavier preload raises stiffness and friction while shortening life. Axis stiffness is the series combination of carriage, rail, fastener, and base compliances.

---

### Anatomy of a Robot Joint Module

A typical compact joint combines actuator, reducer, output bearing, brake or encoder, and a hollow bore for cables. The output bearing carries the link's moment load so that the reducer sees mostly torque.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="sans-serif" font-size="12">
<title>Robot Joint Module Cross-Section Schematic (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Robot Joint Module Cross-Section Schematic (svg_diagram)</text>
<rect x="585" y="130" width="160" height="140" fill="#ececec" stroke="#333333" />
<text x="665" y="165" text-anchor="middle">Next link</text>
<rect x="30" y="142" width="40" height="116" fill="#fff9c4" stroke="#333333" />
<text x="50" y="134" text-anchor="middle">Encoder / brake</text>
<rect x="70" y="100" width="250" height="30" fill="#e8f1fb" stroke="#333333" />
<rect x="70" y="270" width="250" height="30" fill="#e8f1fb" stroke="#333333" />
<text x="195" y="92" text-anchor="middle">Stator and housing</text>
<rect x="90" y="134" width="210" height="24" fill="#fdf1d8" stroke="#333333" />
<rect x="90" y="242" width="210" height="24" fill="#fdf1d8" stroke="#333333" />
<text x="195" y="151" text-anchor="middle" font-size="11">Rotor</text>
<rect x="70" y="162" width="515" height="13" fill="#dddddd" stroke="#333333" />
<rect x="70" y="225" width="515" height="13" fill="#dddddd" stroke="#333333" />
<rect x="320" y="100" width="150" height="75" fill="#e6f4e6" stroke="#333333" />
<rect x="320" y="225" width="150" height="75" fill="#e6f4e6" stroke="#333333" />
<text x="395" y="92" text-anchor="middle">Reducer</text>
<rect x="470" y="90" width="70" height="85" fill="#f3e8fb" stroke="#333333" />
<rect x="470" y="225" width="70" height="85" fill="#f3e8fb" stroke="#333333" />
<text x="535" y="82" text-anchor="end">Output bearing</text>
<rect x="540" y="80" width="45" height="95" fill="#fbe6e6" stroke="#333333" />
<rect x="540" y="225" width="45" height="95" fill="#fbe6e6" stroke="#333333" />
<rect x="556" y="68" width="12" height="12" fill="#333333" />
<rect x="556" y="320" width="12" height="12" fill="#333333" />
<text x="562" y="58" text-anchor="middle">Output flange and bolt circle</text>
<line x1="40" y1="200" x2="750" y2="200" stroke="#999999" stroke-dasharray="8,4" />
<line x1="75" y1="200" x2="640" y2="200" stroke="#b8860b" stroke-width="3" stroke-dasharray="2,4" />
<text x="330" y="192" text-anchor="middle">Rotation axis and cable path through hollow bore</text>
<text x="390" y="352" text-anchor="middle" font-size="11">Schematic only, not to scale. The output bearing carries the link moment; the reducer carries torque.</text>
</svg>

```mermaid
flowchart LR
    MOT["Motor rotor"] --> CPL["Coupling or direct connection"] --> RED["Reducer"] --> OFL["Output flange"] --> LNK["Link structure"] --> TIF["Tool interface"] --> PAY["Payload"]
    OFL -. "moment and radial load" .-> BRG["Output bearing"]
    BRG -.-> HSG["Joint housing"]
    HSG -.-> PRV["Previous link or base"]
```

Two load paths exist: the **torque path** through the reducer, and the **structural path** through the output bearing to the housing. Keeping them separate protects the reducer from bending moments and keeps the joint's moment stiffness in the bearing, where it can be specified and preloaded.

---

### Mechanical Interfaces

#### Bolted Joints

A bolted joint behaves as two springs in parallel: the bolt (stiffness $k_b$) in tension and the clamped members (stiffness $k_m$) in compression. The fraction of an external axial load carried by the bolt is the joint constant

$$C=\frac{k_b}{k_b+k_m}$$

For a bolt preload $F_i$ and external axial load $P$ per bolt:

- Bolt load: $F_b=F_i+C\,P$
- Remaining clamp force: $F_c=F_i-(1-C)\,P$
- Separation load (clamp force reaches zero): $P_0=F_i/(1-C)$
- Stress amplitude for loading cycling between 0 and $P$: $\sigma_a=C\,P/(2A_s)$, where $A_s$ is the tensile stress area

Fatigue life improves as $C$ decreases (softer bolt, stiffer clamped members) and as preload rises. Tightening is typically specified by torque, related to preload approximately by

$$T=K\,d\,F_i$$

where $K$ is the nut factor (about 0.2 for dry steel, lower with lubrication) and $d$ the nominal diameter. Nut factor scatter of roughly ±25% means torque-controlled tightening gives a wide preload range, so critical joints use torque-angle, ultrasonic, or tension-control methods. VDI 2230 gives a systematic method for high-duty bolted joints, and ISO 898-1 defines fastener property classes.

**Friction-grip transmission.** Torque transmitted by clamp friction across a bolt circle of $n$ bolts at radius $r$ with friction coefficient $\mu$:

$$T_{grip}=\mu\,n\,F_i\,r$$

Bolts should not be relied on for shear location, because the hole clearance allows slip before the bolt bears. Shear load and position are carried by dowel pins, registers, or friction with a safety margin.

**Interface Stiffness.** Flange joints contribute compliance through contact flatness, surface roughness, and bolt spacing. Adequate bolt count, bolt spacing, flange thickness, and surface finish keep them from dominating the stiffness budget.

**Example**

An M8 class 8.8 bolt (tensile stress area 36.6 mm², proof strength 600 MPa) is tightened to 75% of proof. The joint constant is assumed to be 0.25. A six-bolt circle of 40 mm radius and an interference-fit hub (20 mm bore, 25 mm length, 40 MPa contact pressure) are also checked.

```python
import math

# --- Bolted joint: M8, class 8.8 ---
d, As, Sp = 8e-3, 36.6e-6, 600e6            # m, m^2, Pa
Fi = 0.75 * Sp * As                          # preload, 75 % of proof load
proof = Sp * As
K = 0.20                                     # nut factor (dry, varies +/- 25 %)
T = K * d * Fi
C = 0.25                                     # joint constant kb/(kb+km) (assumed)
P = 8000.0                                   # external axial load per bolt (N)

bolt_load = Fi + C * P
clamp = Fi - (1 - C) * P
P0 = Fi / (1 - C)
sig_a = C * P / (2 * As)                     # amplitude for load cycling 0..P

print(f"Preload Fi = {Fi/1e3:.2f} kN (proof load {proof/1e3:.2f} kN)")
print(f"Tightening torque T = {T:.1f} N*m (nut factor {K})")
print(f"Bolt load under P = {bolt_load/1e3:.2f} kN ({100*bolt_load/proof:.0f} % of proof)")
print(f"Clamp force left = {clamp/1e3:.2f} kN; separation load P0 = {P0/1e3:.2f} kN")
print(f"Fatigue stress amplitude = {sig_a/1e6:.1f} MPa")

# --- Friction-grip torque of a 6-bolt circle ---
mu, n, r = 0.15, 6, 0.040
T_grip = mu * n * Fi * r
print(f"Friction-grip capacity = {T_grip:.0f} N*m (usable with SF 2: {T_grip/2:.0f} N*m)")

# --- Interference-fit hub ---
dh, L, p, mu_h = 0.020, 0.025, 40e6, 0.12
Fn = p * math.pi * dh * L
T_hub = mu_h * Fn * dh / 2
print(f"Hub: normal force {Fn/1e3:.1f} kN, torque capacity {T_hub:.1f} N*m")
```

**Output**



```
Preload Fi = 16.47 kN (proof load 21.96 kN)
Tightening torque T = 26.4 N*m (nut factor 0.2)
Bolt load under P = 18.47 kN (84 % of proof)
Clamp force left = 10.47 kN; separation load P0 = 21.96 kN
Fatigue stress amplitude = 27.3 MPa
Friction-grip capacity = 593 N*m (usable with SF 2: 296 N*m)
Hub: normal force 62.8 kN, torque capacity 75.4 N*m
```

Under an 8 kN external load, the bolt carries 2 kN of it and the clamp force falls from 16.5 kN to 10.5 kN, well short of separation at 22 kN. The fatigue stress amplitude of 27 MPa should be compared with the fatigue limit of the bolt (rolled threads) from a handbook, including stress concentration at the thread root and head fillet. The hub capacity shows how interference fits can carry large torque in a compact space, but only with correct machining and assembly.

#### Location, Datums, and Tolerance Stack-Up

- **Two-pin location:** one round pin and one relieved (diamond) pin position a flange without overconstraint. Bolts then clamp the parts together.
- **Registers and spigots:** a machined diameter-and-face pair locates coaxial parts (for example a motor into a gearbox). Keep the face as the axial datum and the diameter as the radial datum, with clearance in the other directions.
- **Datum schemes:** choose a primary, secondary, and tertiary datum that match how the part is located in use.
- **Tolerance stack-up:** for $n$ independent contributors with tolerances $t_i$, worst-case is $\sum t_i$ and a statistical (root-sum-square) estimate is $\sqrt{\sum t_i^2}$. Four ±0.05 mm contributors give ±0.20 mm worst-case and about ±0.10 mm statistically. Worst-case is used where every unit must fit and function, and statistical where occasional out-of-tolerance assemblies can be rejected or adjusted.

#### Shaft-Hub Connections

| Connection | Torque capacity | Backlash | Notes |
| --- | --- | --- | --- |
| Key and keyway | Moderate | Some, wears under reversing load | Stress concentration, imbalance, poor for servo reversals |
| Spline | High | Low with tight fit | Axial sliding possible, costly to machine |
| Press / shrink fit | High | None | Needs tight tolerance, difficult to disassemble |
| Split clamping hub | Moderate | None | Common for servo shafts, repeatable, removable |
| Keyless locking assembly (taper or expanding) | High | None | Needs axial space, good repeatability |
| Set screw on flat | Low | Some, damages shaft | Unsuitable for reversing servo loads |

Friction connections depend on the contact pressure $p$: torque capacity is $T=\mu\,p\,\pi d L\,\frac{d}{2}$ for a cylindrical interface, with margin for scatter in $\mu$ and $p$.

#### Couplings

| Coupling | Torsional stiffness | Misalignment tolerance | Backlash | Notes |
| --- | --- | --- | --- | --- |
| Rigid | Highest | None | None | Requires accurate alignment |
| Bellows (metal) | High | Low to moderate | None | Good for servos, fatigue-limited under misalignment |
| Disc pack | High | Angular, limited parallel | None | High speed, torque-dense |
| Oldham | Moderate | High parallel | Low, wears | Compact, plastic insert wear |
| Jaw / spider (elastomer) | Low to moderate | Moderate | Possible, depends on preload | Damping, useful for cost-sensitive drives |
| Beam / helical | Low | High | None | Low torque, compact |

The coupling's torsional stiffness $k_t$ creates a two-mass resonance between motor inertia $J_m$ and load inertia $J_L$:

$$f_r=\frac{1}{2\pi}\sqrt{k_t\,\frac{J_m+J_L}{J_m\,J_L}}$$

A low resonance restricts the servo bandwidth. Directly coupling or integrating the motor with the reducer removes this element, which is one reason integrated joint modules are common.

#### Robot Flanges and Tool Interfaces

- **ISO 9409-1** defines mechanical interface plates for manipulating industrial robots, specified by pitch circle diameter, hole count, and thread (for example designations of the form 50-4-M6). Standard patterns let tools from different suppliers fit different robots. The current edition should be checked for exact dimensions.
- **Tool changers** provide repeatable, automatic mating with a locking mechanism (commonly ball-lock or piston-and-cam) and pass-through ports for electrical and pneumatic utilities. Key specifications are moment and axial load ratings, repeatability (vendor-specific, often in the tens of micrometers), locking failsafe (the tool must stay locked on loss of air), and the stiffness and added mass at the wrist.
- **Quick-disconnect and modular joints:** standardized bolt patterns and connectors let modules be swapped in the field. The design must guarantee alignment and torque repeatability after reassembly, and it should support polarity and keying to avoid mis-mating.
- **Overload protection:** shear pins, torque-limiting clutches, and breakaway collision mounts protect the robot or the tool. They need a defined trip threshold, repeatability, and a sensor signal so the controller stops safely.

#### Kinematic Couplings

A kinematic coupling uses six point contacts (three balls in three grooves, or the 3-2-1 pattern) to locate one body on another with high repeatability, typically at the micrometer level when surfaces are hard, smooth, and preloaded [Inference: depends strongly on contact geometry, finish, and preload]. The preload force should act within the triangle formed by the contact points, and Hertz stress must stay below the allowable for the material.

For a sphere of radius $R$ pressed with force $F$ onto a flat, with effective modulus $1/E^*=(1-\nu_1^2)/E_1+(1-\nu_2^2)/E_2$:

$$a=\left(\frac{3FR}{4E^*}\right)^{1/3},\qquad \delta=\frac{a^2}{R},\qquad p_{max}=\frac{3F}{2\pi a^2}$$

**Example**

A 12.7 mm hardened steel ball ($E=210$ GPa, $\nu=0.3$) on a steel flat at three loads.

```python
import math

E, nu = 210e9, 0.30
R = 6.35e-3                                   # 12.7 mm ball
Estar = 1.0 / (2 * (1 - nu**2) / E)           # identical materials
for F in (100.0, 500.0, 2000.0):
    a = (3 * F * R / (4 * Estar)) ** (1 / 3)
    delta = a * a / R
    pmax = 3 * F / (2 * math.pi * a * a)
    k = 1.5 * F / delta                       # tangent stiffness of the F ~ delta^1.5 law
    print(f"F={F:6.0f} N  a={a*1e3:.3f} mm  approach={delta*1e6:5.1f} um  "
          f"p_max={pmax/1e9:.2f} GPa  k={k/1e6:6.1f} N/um")
```

**Output**



```
F=   100 N  a=0.160 mm  approach=  4.1 um  p_max=1.86 GPa  k=  37.0 N/um
F=   500 N  a=0.274 mm  approach= 11.8 um  p_max=3.17 GPa  k=  63.3 N/um
F=  2000 N  a=0.435 mm  approach= 29.9 um  p_max=5.04 GPa  k=  100.5 N/um
```

Stiffness grows with the cube root of force (37 to 100 N/µm while the force rises twentyfold), and the peak pressure at 2 kN exceeds typical allowable values for hardened steel, so that load would need larger balls, line-contact geometry, or more contacts. A V-groove gives two contact points per ball, and these calculations apply to each point.

#### Cable Passages, Seals, and Lubrication

- **Hollow bore:** routing cables through the joint axis limits torsion in the cables and protects them. The bore diameter trades against bearing size, reducer choice, and stiffness. Cable twist per degree of joint rotation must stay within the cable's rated torsion, and flexing cable minimum bend radius (commonly specified as a multiple of cable diameter) must be respected.
- **Slip rings:** pass power and signals across continuously rotating joints, at the cost of contact wear, noise, and limited current or data rate.
- **Seals:** contact lip seals give good ingress protection but add friction torque and heat. Labyrinth and non-contact seals add little friction and less protection. IP ratings (IEC 60529) describe protection against solids and liquids. Sealed cavities need a breather or pressure-equalizing element, otherwise thermal cycling can draw contaminants past the seals.
- **Lubrication:** grease-lubricated bearings are standard in joints, and the grease selection depends on temperature, speed, load, and the allowed outgassing or contamination. Periodic relubrication or lifetime-filled designs should be specified, and the lubricant must be compatible with seal materials.

---

### Error Budget, Stiffness, and Friction

#### Sources of Joint Error

| Source | Effect at the joint | How it reaches the tip |
| --- | --- | --- |
| Bearing radial and tilt play | Axis wander, tilt | Tilt angle multiplied by reach |
| Bearing runout | Periodic positioning error | Geometric error with rotation period |
| Flange and bolted interface compliance | Tilt and shift under load | Moment divided by interface stiffness, times reach |
| Structural link bending | Deflection of link | Direct tip deflection |
| Coupling or shaft torsion | Angular windup | Angle multiplied by reach |
| Thermal growth | Preload change, position drift | Dimension change across the structure |
| Friction and stiction | Dead zone, stick-slip | Positioning error and limit cycling |

Independent random contributors combine by root-sum-square, $\epsilon_{tot}=\sqrt{\sum\epsilon_i^2}$, while systematic contributors add linearly.

**Example**

A joint loaded by a 100 N tip force at 0.8 m reach. The output bearing tilt stiffness is assumed at 4×10⁵ N·m/rad and the flange interface at 1.5×10⁶ N·m/rad. The link is an aluminum tube with $EI$ from $E=70$ GPa and $I=2.77\times10^{-7}\ \text{m}^4$. Also computed: the tip error from 10 µm bearing play over a 60 mm bearing spacing at 0.6 m reach, the coupling resonance, and the differential thermal growth.

```python
import math

# Tip deflection budget of one joint + link
F, L = 100.0, 0.80                            # tip load (N), reach (m)
M = F * L
K_brg, K_fl = 4.0e5, 1.5e6                    # tilt stiffness (N*m/rad), assumed
E, I = 70e9, 2.77e-7                          # aluminum tube
th_b, th_f = M / K_brg, M / K_fl
d_joint = (th_b + th_f) * L
d_link = F * L**3 / (3 * E * I)
print(f"Moment at joint {M:.0f} N*m")
print(f"Bearing tilt {th_b*1e6:.0f} urad, flange tilt {th_f*1e6:.0f} urad -> tip {d_joint*1e3:.3f} mm")
print(f"Link bending -> tip {d_link*1e3:.3f} mm; total {(d_joint+d_link)*1e3:.3f} mm")

# Bearing play to tip error
play, spacing = 10e-6, 0.060
tilt = play / spacing
print(f"Play tilt {tilt*1e6:.0f} urad -> {tilt*0.6*1e3:.3f} mm at 0.6 m")

# Coupling-induced resonance
kt, Jm, JL = 1500.0, 3.0e-5, 1.2e-4
f = math.sqrt(kt * (Jm + JL) / (Jm * JL)) / (2 * math.pi)
print(f"Motor-coupling-load resonance = {f:.0f} Hz")

# Differential thermal growth
dT, Lh = 30.0, 0.100
al, st = 23e-6 * Lh * dT, 11.5e-6 * Lh * dT
print(f"Aluminum {al*1e6:.1f} um, steel {st*1e6:.1f} um, difference {(al-st)*1e6:.1f} um")

# Ball contact stiffness scaling with preload
print(f"Ball contact stiffness gain for 2x preload: {2**(1/3):.2f}x; for 4x: {4**(1/3):.2f}x")
```

**Output**



```
Moment at joint 80 N*m
Bearing tilt 200 urad, flange tilt 53 urad -> tip 0.203 mm
Link bending -> tip 0.880 mm; total 1.083 mm
Play tilt 167 urad -> 0.100 mm at 0.6 m
Motor-coupling-load resonance = 1258 Hz
Differential thermal growth: Aluminum 69.0 um, steel 34.5 um, difference 34.5 um
Ball contact stiffness gain for 2x preload: 1.26x; for 4x: 1.59x
```

In this example, joint tilt contributes about 0.2 mm and link bending about 0.9 mm at the tip, so stiffening the link would gain more than upgrading the bearing. Ten micrometers of bearing play, however, already produces 0.1 mm of tip error at 0.6 m, which can exceed an accuracy target and motivates preload or a wider bearing spread. (The thermal line in the output reads "Aluminum ... difference" after a prefix in the printed text; the values are the point.)

#### Friction, Backlash, and Control

- **Friction model:** a common approximation is $\tau_f=\tau_c\,\mathrm{sgn}(\omega)+b\,\omega$ (Coulomb plus viscous), extended by a Stribeck term for the drop in friction at low speed.
- **Stick-slip:** a static friction higher than kinetic friction combined with a compliant drive train can produce jerky low-speed motion and limit cycles under integral control.
- **Preload trade-off:** higher preload removes play but raises friction, which degrades back-drivability and force-control transparency.
- **Backlash and lost motion:** play in the joint or transmission produces dead zones that limit position loop gain and cause limit cycles. Dual-encoder (motor and output) feedback and preload or anti-backlash designs reduce their effect.
- **Identification:** joint friction torque should be measured across speed, temperature, and position, as it varies with grease temperature, running-in, and preload.

---

### Materials, Surfaces, and Environment

- **Bearing materials:** through-hardened bearing steel (52100 / 100Cr6) is standard; stainless steels such as 440C offer corrosion resistance with lower load capacity; hybrid bearings with silicon-nitride balls are lighter, allow higher speed, and provide electrical insulation, at higher cost.
- **Housing materials:** aluminum saves mass but expands about twice as much as steel and is softer at bearing seats. Steel inserts or steel sleeves can be used in aluminum housings for bearing seats.
- **Plain bearing materials:** PTFE-lined, polymer, and bronze liners tolerate contamination and unlubricated operation but creep, wear, and absorb moisture; clearance must account for thermal and moisture dimension change.
- **Corrosion and galvanic effects:** dissimilar metals in wet environments need isolation or coatings.
- **Fretting and false brinelling:** both occur when micro-motion (vibration, small oscillation, transport vibration of a stationary robot) wears contact surfaces. Mitigation includes adequate preload, suitable grease, periodic larger-angle motion to redistribute lubricant, shipping locks, and avoiding stationary bearings under vibration.
- **Contamination:** particles are a leading cause of early bearing failure. Sealing, filtered breathers, and clean assembly are more effective than oversizing the bearing.
- **Temperature:** grease life and viscosity depend strongly on temperature, and preload and clearance shift with it. Cold starts raise friction torque and can saturate current limits.

---

### Failure Modes and Mitigation

| Failure mode | Cause | Consequence | Mitigation |
| --- | --- | --- | --- |
| Rolling contact fatigue (spalling) | Overload, contamination, insufficient lubrication | Noise, vibration, eventual seizure | Correct sizing with life margin, clean assembly, filtered sealing |
| Brinelling | Shock load above static capacity | Permanent raceway dents, noise, play | Size against collision loads, use mechanical stops and overload limiters |
| False brinelling | Small oscillation or vibration at standstill | Wear marks, noise, friction | Periodic motion, grease selection, shipping locks |
| Fretting at interfaces | Micro-slip at flange faces, fits | Fit loosening, debris, corrosion | Adequate preload and friction, surface treatment, dowel location |
| Skidding / smearing | Load below minimum, fast acceleration | Surface damage, heat | Maintain minimum load, suitable preload |
| Thermal preload runaway | Differential expansion, excess preload | Overheating, seizure | Spring preload, thermal analysis, preload limits |
| Seal failure | Wear, pressure cycling, contamination | Ingress, lubricant loss | Breather, seal material choice, inspection interval |
| Bolt loosening | Vibration, embedment, insufficient preload | Loss of clamp, slip, fatigue failure | High preload, locking methods, torque audits |
| Bolt fatigue | Load cycling with low preload | Bolt fracture | Higher preload, lower joint constant, larger bolt |
| Key or spline wear | Reversing torque with clearance | Backlash, eventual shear | Friction or keyless clamp connection |
| Coupling fatigue | Misalignment, cyclic torque | Fracture, backlash | Alignment, proper coupling choice, inspection |
| Tool changer wear or lock failure | Contamination, worn lock | Drop, loss of repeatability | Cleaning, failsafe lock, scheduled inspection |
| Flexure fatigue | Stress above endurance limit | Cracking | Restrict range, stress-relieved design |
| Cable fatigue in hollow bore | Excess twist or bend | Conductor breakage, signal loss | Cable selection, twist management, service loop |

---

### Validation and Testing

- **Runout and play:** measure total indicator reading at multiple axial and radial positions, and measure radial, axial, and tilt play under small reversing loads.
- **Friction torque:** record breakaway and running torque versus speed and temperature on a test rig. Compare with calculations and check for torque ripple with position.
- **Stiffness:** apply known moments and forces and measure the resulting angular or linear deflection. Plot the load-deflection curve to identify hysteresis and preload behavior.
- **Bearing condition monitoring:** vibration spectra reveal defect frequencies. For a bearing with $n$ rolling elements, rolling element diameter $d$, pitch diameter $D_p$, contact angle $\phi$, and ring rotation frequency $f_r$ (outer ring stationary), the outer-race defect frequency is

$$f_{BPFO}=\frac{n}{2}\,f_r\left(1-\frac{d}{D_p}\cos\phi\right)$$

and the inner-race defect frequency is $f_{BPFI}=\frac{n}{2}f_r\left(1+\frac{d}{D_p}\cos\phi\right)$.

- **Thermal testing:** run worst-case duty cycles and ambient extremes, monitoring temperature rise, friction torque, and play.
- **Life and accelerated testing:** oscillation tests at realistic swing angles, load spectra, and contamination, recognizing that accelerating by load or speed can change failure mechanisms.
- **Bolt and interface checks:** verify installed preload (torque audit, ultrasonic elongation), re-torque checks after settling, and repeat mate-unmate cycles with a probe to quantify interface repeatability.
- **Environmental:** ingress protection tests, washdown, salt fog, vibration and shock (including transport), and thermal cycling.
- **Overload:** confirm that collision and emergency stop loads stay below static ratings, and that overload devices trip at their setting and reset correctly.

Relevant standards families (verify current editions and applicability): ISO 281 (rolling bearing dynamic load ratings and life), ISO 76 (static load ratings), ISO 14728 (linear rolling bearings), ISO 286 (tolerance and fit system), ISO 898-1 (fastener mechanical properties), VDI 2230 (bolted joint calculation), ISO 9409-1 (robot mechanical interfaces), ISO 9283 (manipulator performance testing), ISO 15243 (bearing damage classification), and IEC 60529 (ingress protection).

---

### Design Checklist

1. List the loads at each joint: radial, axial, moment, torque, and shock or collision peaks, plus the duty cycle with revolutions or oscillation swing per load phase.
2. Select the bearing type by load direction, moment capacity, stiffness, friction, speed, and envelope, and confirm with life and static safety calculations.
3. Decide how oscillation affects life, lubrication, and false-brinelling risk, and plan for periodic large-angle motion if needed.
4. Choose the preload method and level to remove play without excessive friction, heat, or life loss, and evaluate thermal effects across the operating range, including mixed-material housings.
5. Define fits, seat tolerances, and flatness or roundness requirements, particularly for thin-section and crossed roller bearings.
6. Avoid overconstraint by using a locating and a floating bearing, a datum rail and floating rail, or flexures. Where overconstraint is unavoidable, set tolerances accordingly.
7. Separate location from clamping (dowels or registers for position, preloaded fasteners for clamping) and compute preload, separation margin, and fatigue for critical bolts.
8. Size shaft-hub connections and couplings for peak torque and reversing duty, and check the torsional resonance against the control bandwidth.
9. Build a joint stiffness and error budget covering bearings, interfaces, links, and transmissions, and allocate stiffness where it has the most effect at the tip.
10. Specify the tool interface (ISO 9409-1 pattern, tool changer ratings, utilities) and the overload protection strategy.
11. Design seals, breathers, lubrication, and cable passages for the environment and service life.
12. Plan the validation tests and maintenance intervals, including inspection of preload, play, friction, and lubricant condition.

**Conclusion**

Joints, bearings, and mechanical interfaces convert an abstract kinematic chain into a real machine. The bearing selection, preload, and mounting decide whether a revolute or prismatic joint behaves like its ideal model; the interfaces decide whether loads and positions transfer cleanly between parts. Good designs treat the whole load path as a series of springs with friction and tolerance, size it against both fatigue and peak collision loads, and avoid overconstraint. The analysis above shows that the dominant errors frequently sit where they are easiest to overlook: oscillation-specific lubrication problems, small amounts of bearing play magnified by reach, flange compliance, and preload loss in bolted joints.

**Related Topics**

- Hertzian contact mechanics and elastohydrodynamic lubrication in rolling bearings
- Strain-wave and cycloidal reducer integration with output bearings
- Flexure design, compliant mechanisms, and precision stage architecture
- Tolerance analysis methods (geometric dimensioning and tolerancing, Monte Carlo stack-up)
- Bearing condition monitoring and predictive maintenance for robot joints
- Series elastic and variable-stiffness joints
- Sealing, lubrication, and materials for cleanroom, vacuum, food, and washdown robots
- Quick-change tooling, modular reconfigurable robot joints, and standardized interfaces