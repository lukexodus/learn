## Lateral, Angular, and Axial Compliance Design


### Overview

**Compliance design** for end-effectors means deciding, for each degree of freedom (DOF) of a compliant mount, how much the tool may move under contact load (travel) and how strongly it resists (stiffness). The mount sits between the robot flange and the tool, or between a part and its fixture. Its motions fall into three groups:

- **Lateral compliance** (X and Y translation in the plane perpendicular to the tool axis) absorbs positional offset between the tool and the mating feature.
- **Angular compliance** (tilt about X and Y, sometimes rotation about the tool axis Z) absorbs orientation error between the tool and the mating feature.
- **Axial compliance** (Z translation along the tool axis) absorbs height variation, limits contact force, and cushions touchdown.

A well-designed mount is deliberately **anisotropic**: soft in the DOFs that must absorb error and stiff in the DOFs that must transmit push, torque, or accuracy.

**Key Points**

- Each compliant DOF is specified by **travel**, **stiffness**, **centering or preload behavior**, and **stiffness in the unwanted directions** (cross-axis stiffness).
- Stiffness has a two-sided constraint: it must be low enough that available contact forces can deflect the unit, and high enough to limit gravity sag, inertial drift, and ringing.
- Lateral and tilt compliance are **coupled through the lever arm** between the tilt pivot and the contact point. This coupling is the main reason a lateral-only unit binds on deep insertions.
- Compliances in series add, so the softest element dominates the response.

### Terminology

| Term | Definition |
| --- | --- |
| **Compliance $c$** | Displacement per unit load, the inverse of stiffness $k$ |
| **Travel** | Maximum displacement or angle from neutral before a hard stop is reached |
| **Preload $F_0$** | Force (or moment) at which a centered unit begins to move |
| **Cross-axis stiffness** | Stiffness in a DOF that is meant to be rigid, for example axial stiffness of a lateral flexure |
| **Parasitic motion** | Unwanted motion in a stiff DOF caused by deflection in a compliant one |
| **Fixed-guided beam** | Beam clamped at one end whose other end translates without rotating, the basic element of a parallel-leaf flexure |
| **Notch (flexure) hinge** | Thinned section of material that acts as a rotational pivot |
| **Shape factor $S$** | For an elastomer pad, loaded area divided by force-free (bulge) area, which governs compression stiffness |
| **Stroke $z_s$** | Usable axial travel of a Z-compliance unit |
| **Lever arm $L$** | Distance along the tool axis from a compliant pivot or plane to the contact point |
| **Tip compliance** | Displacement per unit force measured at the tool tip, including all series contributions |
| **Chamfer** | Angled lead-in at a hole entrance or peg tip that converts axial push into lateral guidance |
| **Remote Center Compliance (RCC)** | Passive device whose elastic structure places the center of compliance near the mating point, so lateral force gives pure translation and moment gives pure rotation |
| **Floating unit** | Compliant mechanism, typically on balls or flexures, that lets the tool translate laterally under contact load and re-centers afterwards |

### Design Framework

#### Target Stiffness Pattern

For small displacements the tool tip responds to a wrench through the compliance matrix $\mathbf{C}$, with stiffness $\mathbf{K}=\mathbf{C}^{-1}$. A design target for an assembly-type unit is approximately diagonal:

$$\mathbf{K}_{target}\approx\operatorname{diag}\left(k_x,\;k_y,\;k_z,\;k_{\theta x},\;k_{\theta y},\;k_{\theta z}\right)$$

with $k_x,k_y$ and the tilt terms $k_{\theta x},k_{\theta y}$ chosen soft, $k_z$ chosen by task, and $k_{\theta z}$ (torsion about the tool axis) normally high.

| DOF | Typical design intent | Stiffness driver |
| --- | --- | --- |
| **Lateral X, Y** | Absorb offset, re-center after release | Upper bound from available insertion force, lower bound from sag and drift |
| **Tilt about X, Y** | Align part faces or a peg axis with the hole axis | Pivot location, moment available from contact, tilt sag from tool center-of-gravity offset |
| **Axial Z** | Stiff to transmit insertion push, or soft or force-regulated for surface following | Force variation over stroke, stroke versus height error |
| **Torsion about Z** | Usually stiff to transmit assembly torque, soft only for connector or bolt-pattern rotation | Process torque and allowable twist |

#### Travel Requirements from the Error Budget

Independent position errors $e_i$ along an axis combine as a worst-case sum or a root-sum-square (RSS) estimate:

$$e_{wc}=\sum_i|e_i|,\qquad e_{rss}=\sqrt{\sum_i e_i^2}$$

RSS assumes independent random errors and underestimates when errors are biased or correlated. Travel in each DOF must exceed the design error plus margin:

$$\delta_{max}\geq e_{des}+m_{lat},\qquad \theta_{max}\geq\theta_{des}+m_{ang},\qquad z_s\geq\Delta h+e_z+m_{ax}$$

Here $\Delta h$ is the part height variation and $e_z$ is the robot's vertical positioning error. A compliant unit only transfers the correction into its own DOF. It does not enlarge the **capture range** of the tip, which for a peg of clearance $c$ and radial chamfer width $w$ is approximately

$$e_{max}\approx\frac{c}{2}+w$$

#### Series and Parallel Combination

Elastic elements carrying the same load add compliances, and elements sharing displacement add stiffnesses:

$$c_{series}=\sum_i c_i,\qquad k_{parallel}=\sum_i k_i$$

The softest element in series dominates the response, and a stack of separate lateral, tilt, and axial units has cross-coupling through its lever arms (see Coupling, Stacking, and Tip Compliance).

#### Design Sequence

1. Define the mating task and the error budget per DOF.
2. Set travel per DOF from the error budget.
3. Bound stiffness per DOF from insertion force, sag, inertial load, and dynamics.
4. Select a mechanism per DOF and size its geometry.
5. Check stress or strain at full travel, cross-axis stiffness, and parasitic motion.
6. Check the stacked tip compliance and pivot placement.
7. Add stops, centering, locking, and sensing as required.
8. Measure force-deflection curves on the real unit and iterate.

### Compliance Mechanisms

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" role="img" aria-label="Lateral, angular, and axial compliance mechanisms (svg_diagram)">
<rect x="0" y="0" width="720" height="340" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Lateral, Angular, and Axial Compliance Mechanisms (svg_diagram)</text>
<line x1="240" y1="34" x2="240" y2="330" stroke="#bbbbbb" stroke-dasharray="4 3" />
<line x1="480" y1="34" x2="480" y2="330" stroke="#bbbbbb" stroke-dasharray="4 3" />

<text x="120" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Lateral (X): parallel leaf flexure</text>
<rect x="50" y="96" width="140" height="14" fill="none" stroke="#666666" stroke-dasharray="4 3" />
<rect x="68" y="96" width="140" height="14" fill="#999999" stroke="#333333" />
<text x="138" y="88" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Moving block (tool side)</text>
<line x1="75" y1="250" x2="93" y2="110" stroke="#e0a060" stroke-width="4" />
<line x1="165" y1="250" x2="183" y2="110" stroke="#e0a060" stroke-width="4" />
<text x="120" y="182" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Leaf flexures</text>
<rect x="50" y="250" width="140" height="14" fill="#bbbbbb" stroke="#333333" />
<text x="120" y="278" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Fixed base</text>
<line x1="16" y1="103" x2="64" y2="103" stroke="#222222" stroke-width="2" marker-end="url(#lcArrow)" />
<text x="14" y="126" font-family="sans-serif" font-size="11" fill="#111111">F</text>
<text x="120" y="300" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">k = 2Ebt^3/L^3 for two leaves</text>
<text x="120" y="314" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Very stiff axially and out of plane</text>
<text x="120" y="328" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Parasitic axial shift 3x^2/(5L)</text>

<text x="360" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Angular (tilt): sprung plate</text>
<rect x="270" y="250" width="180" height="14" fill="#bbbbbb" stroke="#333333" />
<polygon points="350,250 370,250 360,221" fill="#888888" stroke="#333333" />
<rect x="270" y="210" width="180" height="10" fill="none" stroke="#666666" stroke-dasharray="4 3" />
<rect x="270" y="210" width="180" height="10" fill="#999999" stroke="#333333" transform="rotate(-8 360 215)" />
<polyline points="290,250 290,246 284,242 296,238 284,234 296,230 290,229" fill="none" stroke="#e0a060" stroke-width="3" />
<polyline points="430,250 430,246 424,242 436,236 424,230 436,224 424,218 436,214 430,210" fill="none" stroke="#e0a060" stroke-width="3" />
<text x="360" y="176" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Tilting tool plate</text>
<text x="360" y="240" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Pivot</text>
<path d="M 452 182 Q 474 198 468 226" fill="none" stroke="#222222" stroke-width="2" marker-end="url(#lcArrow)" />
<text x="440" y="178" font-family="sans-serif" font-size="11" fill="#111111">M</text>
<text x="360" y="300" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">k_theta = n k_a r^2 / 2, n of 3 or more</text>
<text x="360" y="314" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Pivot should lie at the mating plane</text>
<text x="360" y="328" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Tip shift = L x theta for lever arm L</text>

<text x="600" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Axial (Z): spring plunger</text>
<rect x="560" y="64" width="80" height="90" fill="#ffffff" stroke="#333333" />
<polyline points="600,64 600,72 590,80 610,90 590,100 610,110 600,118" fill="none" stroke="#e0a060" stroke-width="3" />
<rect x="578" y="118" width="44" height="8" fill="#999999" stroke="#333333" />
<rect x="594" y="126" width="12" height="84" fill="#c9d6ea" stroke="#333333" />
<rect x="540" y="210" width="120" height="22" fill="#d9c7a3" stroke="#333333" />
<text x="600" y="224" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Part surface</text>
<text x="600" y="58" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111"> </text>
<line x1="668" y1="164" x2="668" y2="206" stroke="#222222" stroke-width="1.5" marker-end="url(#lcArrow)" />
<text x="676" y="190" font-family="sans-serif" font-size="11" fill="#111111">z</text>
<line x1="530" y1="264" x2="530" y2="238" stroke="#222222" stroke-width="2" marker-end="url(#lcArrow)" />
<text x="518" y="268" font-family="sans-serif" font-size="11" fill="#111111">F</text>
<text x="600" y="300" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">F = F0 + k z, or F = p A pneumatic</text>
<text x="600" y="314" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Stroke covers height error plus margin</text>
<text x="600" y="328" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">Spring force varies across the stroke</text>
</svg>

### Lateral Compliance Design

#### Mechanisms

| Mechanism | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Parallel-leaf flexure** | Two or more leaves in bending guide the moving block in one axis | No friction or backlash, repeatable, very stiff cross-axis | Single axis (XY needs two stacked stages), parasitic axial shift, strain-limited travel |
| **Wire or rod flexure** | Slender rods in bending give near-isotropic XY compliance | Compact, XY from one element | Low axial stiffness if slender, buckling under axial load |
| **Ball-plate floating stage** | Hardened plates on a ball layer with spring or pin centering | Large travel, low friction, XY in one stage | Friction and stick-slip at low force, centering repeatability depends on stop design |
| **Elastomer shear pad** | Rubber layer loaded in shear | Damping, compact, high load capacity in compression | Creep, temperature and aging drift |
| **Coil-spring cage** | Springs arranged around a floating member | Simple, adjustable rate | Lateral stiffness of coil springs is geometry-dependent and nonlinear at large deflection |

#### Flexure Sizing

For a fixed-guided leaf of length $L$, width $b$, thickness $t$, and modulus $E$, with $I=bt^3/12$, the lateral stiffness of one leaf is

$$k_1=\frac{12EI}{L^3}=\frac{Ebt^3}{L^3}$$

For $n$ leaves in parallel,

$$k_{lat}=\frac{nEbt^3}{L^3}$$

Two ratios describe how stiff the flexure is in the directions it should not move. The out-of-plane stiffness (along the leaf width) and the axial stiffness (along the leaf length) are

$$k_{out}=\frac{nEtb^3}{L^3},\qquad \frac{k_{out}}{k_{lat}}=\left(\frac{b}{t}\right)^2,\qquad k_{ax}=\frac{nEbt}{L}$$

The peak bending stress in each leaf at lateral deflection $x$ occurs at the clamped ends:

$$\sigma_{max}=\frac{3Etx}{L^2}$$

so the travel allowed by a stress limit $\sigma_{allow}$ is

$$x_{max}=\frac{\sigma_{allow}L^2}{3Et}$$

The allowable stress for cyclic loading depends on material, surface finish, and required life, so it should be taken from fatigue data for the actual material [Unverified: no universal value].

For small deflections, an axially unconstrained parallel-leaf stage shortens along the leaf direction by approximately

$$\delta_{par}\approx\frac{3x^2}{5L}$$

This **parasitic motion** grows with the square of lateral travel. Where it matters, symmetric double-parallelogram (compound) flexures cancel it to first order.

#### Elastomer Shear Pads

For an elastomer pad of loaded area $A$ and thickness $t$ with shear modulus $G_s$:

$$k_s=\frac{G_sA}{t}$$

Compression stiffness is much higher and depends on the **shape factor** $S=A/(P\,t)$, where $P$ is the perimeter of the loaded area. A common approximation for the effective compression modulus is

$$E_c\approx3G_s\left(1+2S^2\right),\qquad \frac{k_c}{k_s}=\frac{E_c}{G_s}\approx3\left(1+2S^2\right)$$

The constant in this expression varies with rubber hardness, so it is a first estimate only [Inference]. Thin layers bonded to rigid shims give a high $S$, which raises axial stiffness while leaving shear stiffness unchanged. Shear moduli of common rubbers span roughly 0.4 to 1 MPa, and dynamic shear strains are usually limited to a fraction of 100 percent to control heating and fatigue [Unverified: compound-specific].

#### Two-Sided Stiffness Bound

The lateral stiffness must satisfy an upper bound from the force available to move the unit and a lower bound from gravity sag. When a chamfer inclined at half-angle $\alpha$ from the peg axis, with friction coefficient $\mu$, converts an axial push $F_z$ into lateral force,

$$F_x=F_z\,\frac{1-\mu\tan\alpha}{\tan\alpha+\mu},\qquad \mu\tan\alpha<1$$

Deflecting the unit by the design error $e_{des}$ requires $k\,e_{des}\leq F_x$. With a horizontal tool axis, gravity acts in the compliant plane and the sag is $\delta_g=mg/k$. If the sag limit is $\delta_{g,allow}$, then

$$\frac{m\,g}{\delta_{g,allow}}\;\leq\;k_{lat}\;\leq\;\frac{F_x}{e_{des}}$$

When the lower bound exceeds the upper bound, no passive stiffness satisfies both. Remedies are a vertical tool axis, a lockable or preloaded unit, or a part-side float.

#### Dynamics

The lateral natural frequency, ignoring damping and coupling with tilt, is

$$f_n\approx\frac{1}{2\pi}\sqrt{\frac{k_{lat}}{m}}$$

Motion profiles with significant content near $f_n$ excite ringing after stops. Higher $f_n$, damping (elastomer or friction), or a locked state during transport avoid this.

### Angular Compliance Design

#### Mechanisms

| Mechanism | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Axial springs on a circle** | Three or more axial springs support a plate, which tilts by differential compression | Simple, adjustable, tilt and axial compliance in one element | Tilt and axial stiffness coupled, no defined pivot point |
| **Spherical seat with restoring spring** | Ball-and-socket pivot with preload spring | Defined pivot, low friction with good surfaces | Backlash and friction can limit centering |
| **Leaf or notch flexure pivot** | Bending of a thin section gives rotation | No friction, no backlash | Small angle range, some parasitic translation |
| **Gimbal** | Two orthogonal pivots | Independent tilt axes | Larger stack height, more friction |
| **Elastomer element** | Tilting of a rubber block or annulus | Damping, high load capacity | Creep and temperature drift |

#### Tilt Stiffness Formulas

For $n\geq3$ identical axial springs of rate $k_a$ evenly spaced on a circle of radius $r$, tilting the plate by $\theta$ about a diameter compresses each spring by $r\cos\varphi_i\,\theta$, and the restoring moment gives

$$k_\theta=\frac{n\,k_a\,r^2}{2}$$

The axial stiffness of the same set is $k_z=n\,k_a$, so tilt and axial stiffness scale together and are only independently adjustable by changing $r$ and $k_a$.

For a leaf spring of length $L$ used as a pivot (one end clamped, the free end loaded by a moment),

$$k_\theta=\frac{EI}{L}=\frac{Ebt^3}{12L}$$

For a circular notch hinge of minimum thickness $t_h$, width $b$, and notch radius $R$, a widely used approximation is

$$k_\theta\approx\frac{2Ebt_h^{5/2}}{9\pi R^{1/2}}$$

which is accurate only within the geometric range for which it was derived, so measured stiffness should be used for final design [Inference].

#### Tilt Sag and Center-of-Gravity Offset

A tool whose center of gravity is offset by $e_{cg}$ from the unit axis produces a static moment that tilts the unit:

$$\theta_g=\frac{m\,g\,e_{cg}}{k_\theta}$$

Tilt travel must exceed the tilt to be corrected plus $\theta_g$, and $\theta_g$ should be small compared with the tilt tolerance of the mating features.

#### Pivot Location and Wedging

A peg inserted to depth $l$ into a hole of clearance $c$ fits without two-point contact only if the tilt is below approximately

$$\theta_{wedge}\approx\frac{c}{l}$$

which shrinks with insertion depth. Tilt compliance can correct this, but only if its pivot is close to the contact. A tilt error $\theta$ about a pivot at lever arm $L$ from the peg tip displaces the tip laterally by $L\theta$, and a lateral force on the tip creates a moment $F L$ about the pivot. The RCC concept exploits this by placing the pivot effectively at the mating point.

In a planar stiffness model with lateral stiffness $k_{xx}$, coupling $k_{x\theta}$, and rotational stiffness $k_{\theta\theta}$ at a reference plane, coupling vanishes at a distance

$$h=\frac{k_{x\theta}}{k_{xx}}$$

from that plane, and the decoupled rotational stiffness there is $k_{\theta\theta}-k_{x\theta}^2/k_{xx}$.

#### Rotation About the Tool Axis

Rotation about Z is normally kept stiff so that assembly torque passes through the unit. The torsional stiffness needed to limit twist to $\theta_{allow}$ under process torque $T$ is

$$k_{\theta z}\geq\frac{T}{\theta_{allow}}$$

Where a bolt circle or connector must self-orient, a controlled amount of rotational float is added. For a feature circle of radius $R_p$ and a lateral capture tolerance $\delta$, the allowable angular error is approximately $\Delta\theta_{max}\approx\delta/R_p$.

### Axial Compliance Design

#### Mechanisms

| Mechanism | Force behavior | Strengths | Limitations |
| --- | --- | --- | --- |
| **Coil-spring plunger** | $F=F_0+kz$ | Simple, cheap, adjustable preload | Force rises linearly with stroke |
| **Disc (Belleville) spring stack** | Nonlinear, can be nearly flat over part of the stroke | Compact, high force in small space | Curve depends on cone height to thickness ratio, friction between discs adds hysteresis [Unverified: manufacturer-specific] |
| **Elastomer or bellows** | Progressive rate | Sealed, damping, tolerant of contamination | Creep, temperature drift, limited stroke |
| **Pneumatic constant-force unit** | $F\approx pA_{eff}$ nearly independent of stroke | Force set by regulator pressure, small variation with stroke | Seal friction, hysteresis, needs regulated air, orientation-dependent weight term |
| **Flexure (vertical leaves)** | Linear, frictionless | Low hysteresis | Small stroke, limited force |

#### Spring Units

The contact force at compression $z$ is

$$F_z=F_0+k_z\,z$$

Across a stroke $z_s$ the force changes by $\Delta F=k_z z_s$. If the force must stay within $\pm\Delta F_{allow}$ of nominal, the spring rate is bounded by

$$k_z\leq\frac{2\Delta F_{allow}}{z_s}$$

The stroke itself is set by the height budget, $z_s\geq\Delta h+e_z+m_{ax}$.

#### Pneumatic Constant-Force Units

A pneumatic cylinder of effective piston diameter $d$ at gauge pressure $p$ provides

$$F\approx p\,A_{eff}\pm m\,g\pm F_f,\qquad A_{eff}=\frac{\pi d^2}{4}$$

The weight term $m g$ adds or subtracts depending on unit orientation, and seal friction $F_f$ opposes motion so it produces a hysteresis band of about $\pm F_f$ around the mean force. The relative uncertainty is therefore $F_f/F_{target}$, which grows as the target force falls. Low-friction designs (rolling diaphragms, close-fit graphite pistons) reduce $F_f$, and pressure regulator resolution and response add further uncertainty [Inference].

#### Axial Stiffness Needs for Insertion

When the unit must transmit insertion push, its axial stiffness should be large compared with the lateral stiffness so that the axial deflection under push is small:

$$\frac{k_z}{k_{lat}}\gg1$$

A leaf flexure gives ratios in the thousands (see the worked example), while spring plungers usually give ratios near or below one. A common design intent is to place the compliant axial element in a separate, lockable or optional unit, so that insertion tools keep a stiff axis [Inference].

### Coupling, Stacking, and Tip Compliance

Separate lateral and tilt units mounted in series interact through the lever arm between them and the contact. Consider a lateral flexure of stiffness $k_{lat}$ in series with a tilt unit of stiffness $k_\theta$ whose pivot lies a distance $L$ from the tool tip. A lateral force $F$ at the tip causes a moment $F L$ on the tilt unit, so the tip displacement per unit force (tip compliance) is

$$c_{tip}=\frac{1}{k_{lat}}+\frac{L^2}{k_\theta},\qquad k_{tip}=\frac{1}{c_{tip}}$$

This assumes the lateral unit's own tilt stiffness is high, so it does not add a further tilt contribution. Two consequences follow:

- Tilt compliance softens the tool tip laterally in proportion to $L^2$. A tilt unit with a pivot far from the contact can dominate the tip compliance even when its own stiffness looks large.
- Placing the tilt pivot at the mating plane ($L\to0$) removes this contribution, which is the reason for the remote center in an RCC.

The share of the tip compliance due to tilt is $\dfrac{L^2/k_\theta}{c_{tip}}$. The same reasoning applies to any stacked pair: compliances add after being referred to a common point through the lever arms, and each added unit lengthens the stack and raises $L$.

### Worked Example

**Example**

A tool with total moving mass $m=1.0\ \text{kg}$ and a center of gravity offset $e_{cg}=10\ \text{mm}$ from the unit axis is fitted to a compliant unit stack. The error budget requires $\pm1.0\ \text{mm}$ lateral travel, $\pm2^\circ$ tilt travel, and a 5 mm axial stroke, with a contact force target of 20 N. The tool tip is $L=100\ \text{mm}$ from the tilt pivot. The mating chamfer has $\alpha=45^\circ$ and $\mu=0.15$, and the robot can push with $F_z=20\ \text{N}$.

Lateral flexure (two steel leaves, $E=200\ \text{GPa}$, $b=20\ \text{mm}$, $t=0.30\ \text{mm}$, $L_f=25\ \text{mm}$):

$$k_{lat}=\frac{2Ebt^3}{L_f^3}=\frac{2\times2\times10^{11}\times0.020\times(3\times10^{-4})^3}{(0.025)^3}\approx13{,}824\ \text{N/m}$$



$$\frac{k_{out}}{k_{lat}}=\left(\frac{20}{0.30}\right)^2\approx4444,\qquad k_{ax}=\frac{2Ebt}{L_f}=9.6\times10^{7}\ \text{N/m}$$



$$\sigma_{max}=\frac{3Etx}{L_f^2}=\frac{3\times2\times10^{11}\times3\times10^{-4}\times10^{-3}}{0.025^2}\approx288\ \text{MPa},\qquad \delta_{par}=\frac{3x^2}{5L_f}=0.024\ \text{mm}$$

Chamfer force and stiffness window for a horizontal tool axis with 0.5 mm allowable sag:

$$F_x=20\times\frac{1-0.15}{1+0.15}\approx14.78\ \text{N},\qquad k_{max}=\frac{14.78}{1.0\ \text{mm}}=14.78\ \text{N/mm},\qquad k_{min}=\frac{1.0\times9.81}{0.5\ \text{mm}}=19.62\ \text{N/mm}$$

Tilt unit (three axial springs of 20 N/mm on a 25 mm radius):

$$k_\theta=\frac{3\times20{,}000\times0.025^2}{2}=18.75\ \text{N·m/rad},\qquad \theta_g=\frac{1.0\times9.81\times0.010}{18.75}\approx0.0052\ \text{rad}\approx0.30^\circ$$

Tip compliance of the stack:

$$c_{tip}=\frac{1}{13{,}824}+\frac{0.100^2}{18.75}=7.23\times10^{-5}+5.33\times10^{-4}\approx6.06\times10^{-4}\ \text{m/N}$$

Axial unit options for 20 N contact force over 5 mm stroke:

- **Spring:** $F_0=15\ \text{N}$, $k_z=2\ \text{N/mm}$, giving 15 N to 25 N across the stroke.
- **Pneumatic:** a 16 mm piston, vertical, tool weight adds to the pressure force, so $pA_{eff}=20-9.81=10.19\ \text{N}$ and $p\approx50.7\ \text{kPa}$, with an assumed seal friction of 3 N.

**Output**

- The flexure gives 13.8 N/mm laterally and is roughly 4400 times stiffer out of plane and 7000 times stiffer axially. Its 288 MPa stress at full travel must be checked against the fatigue limit of the chosen steel and finish.
- With a horizontal tool axis, the required stiffness window is closed ($k_{min}=19.6$ N/mm, $k_{max}=14.8$ N/mm), so a lockable unit, a preloaded unit, or a vertical tool axis is required. With a vertical axis, only the upper bound applies, and the 13.8 N/mm flexure needs about 18.7 N of axial push to deflect 1.0 mm, which the 20 N robot push provides with little margin.
- Tilt sag from the 10 mm CG offset is about 0.30°, which is small next to the ±2° travel. At a 2° tilt the moment is about 0.65 N·m and each edge spring carries about 17.5 N.
- The tilt unit dominates the tip compliance (about 88 percent of 0.606 mm/N), so the tip stiffness drops to about 1.65 N/mm despite the 13.8 N/mm flexure. Moving the pivot closer to the mating plane is far more effective than stiffening the flexure.
- The spring axial unit varies contact force by ±25 percent about the 20 N nominal, while the pneumatic unit has a friction-limited uncertainty of about ±15 percent (3 N of 20 N), so the pneumatic unit is preferable when the force accuracy requirement is tighter than about ±20 percent.

### Design Flow

```mermaid
flowchart TD
    A[Define mating task and error budget per DOF] --> B[Set travel: lateral, tilt, axial stroke]
    B --> C[Bound stiffness per DOF: force available, sag, inertia, frequency]
    C --> D{Stiffness window open?}
    D -- No --> E[Add lock, preload, vertical axis, or part-side float]
    D -- Yes --> F[Select mechanism per DOF]
    E --> F
    F --> G[Size geometry: stiffness, stress or strain, cross-axis stiffness]
    G --> H[Check parasitic motion and stack tip compliance]
    H --> I{Tilt pivot near mating plane?}
    I -- No --> J[Shorten lever arm or use an RCC]
    I -- Yes --> K[Check torsion and axial stiffness for transmitted loads]
    J --> K
    K --> L[Add stops, centering, lock state, and sensing]
    L --> M[Measure force-deflection curves on the real unit]
    M --> N{Meets travel, force, and repeatability targets?}
    N -- No --> C
    N -- Yes --> O[Release and schedule wear and drift checks]
```

### Example Code: Compliance Sizing

The sketch reproduces the calculations above. Real units show nonlinear stiffness, friction, hysteresis, and temperature drift, so results should be validated by measurement.

```python
import math

G = 9.81  # m/s^2

# ---------- Lateral ----------
def leaf_lateral_stiffness(E, b, t, L, n_leaves=2):
    """Fixed-guided leaves: k = n * 12EI/L^3, I = b t^3 / 12."""
    return n_leaves * E * b * t**3 / L**3

def leaf_out_of_plane_stiffness(E, b, t, L, n_leaves=2):
    return n_leaves * E * t * b**3 / L**3

def leaf_axial_stiffness(E, b, t, L, n_leaves=2):
    return n_leaves * E * b * t / L

def leaf_peak_stress(E, t, x, L):
    return 3.0 * E * t * x / L**2

def leaf_parasitic_shift(x, L):
    return 3.0 * x**2 / (5.0 * L)

def natural_freq(k, m):
    return math.sqrt(k / m) / (2.0 * math.pi)

def chamfer_ratio(alpha_deg, mu):
    t = math.tan(math.radians(alpha_deg))
    if mu * t >= 1.0:
        raise ValueError("Chamfer self-locks: mu * tan(alpha) >= 1")
    return (1.0 - mu * t) / (t + mu)

def stiffness_window(mass, sag_allow, fz_avail, e_des, alpha_deg, mu):
    k_min = mass * G / sag_allow
    k_max = fz_avail * chamfer_ratio(alpha_deg, mu) / e_des
    return k_min, k_max

# ---------- Angular ----------
def tilt_stiffness_springs(n, k_axial, r):
    return n * k_axial * r**2 / 2.0

def tilt_sag(mass, cg_offset, k_theta):
    return mass * G * cg_offset / k_theta

def tip_compliance(k_lat, k_theta, lever):
    c_lat = 1.0 / k_lat
    c_tilt = lever**2 / k_theta
    return c_lat, c_tilt, 1.0 / (c_lat + c_tilt)

def torsion_required(torque, theta_allow_deg):
    return torque / math.radians(theta_allow_deg)

# ---------- Axial ----------
def spring_force(f0, k, z):
    return f0 + k * z

def pneumatic_pressure(f_target, mass, d):
    area = math.pi * d**2 / 4.0
    return (f_target - mass * G) / area

# ---------- Elastomer ----------
def elastomer_shear_stiffness(G_s, area, thickness):
    return G_s * area / thickness

def shape_factor(area, perimeter, thickness):
    return area / (perimeter * thickness)

def compression_to_shear_ratio(S):
    return 3.0 * (1.0 + 2.0 * S**2)

# ----- Lateral example -----
E, b, t, L = 200e9, 0.020, 0.30e-3, 0.025
m, x = 1.0, 1.0e-3
k_lat = leaf_lateral_stiffness(E, b, t, L)
k_out = leaf_out_of_plane_stiffness(E, b, t, L)
k_ax = leaf_axial_stiffness(E, b, t, L)
print(f"Lateral stiffness: {k_lat/1e3:.2f} N/mm")
print(f"Out-of-plane stiffness: {k_out/1e3:.0f} N/mm (ratio {k_out/k_lat:.0f})")
print(f"Leaf axial stiffness: {k_ax/1e3:.0f} N/mm")
print(f"Peak stress at 1.0 mm: {leaf_peak_stress(E, t, x, L)/1e6:.1f} MPa")
print(f"Parasitic axial shift at 1.0 mm: {leaf_parasitic_shift(x, L)*1e3:.3f} mm")
print(f"Restoring force at 1.0 mm: {k_lat*x:.2f} N")
print(f"Lateral natural frequency (1.0 kg): {natural_freq(k_lat, m):.2f} Hz")
print(f"Sag, horizontal tool axis: {m*G/k_lat*1e3:.3f} mm")
k_min, k_max = stiffness_window(m, 0.5e-3, 20.0, x, 45.0, 0.15)
print(f"Stiffness window: k_min = {k_min/1e3:.2f} N/mm, k_max = {k_max/1e3:.2f} N/mm")
print("Window open" if k_min <= k_max else "Window closed: use a lock, preload, or vertical tool axis")
print(f"Axial push to deflect 1.0 mm: {k_lat*x/chamfer_ratio(45.0, 0.15):.2f} N")

# ----- Angular example -----
n, k_a, r = 3, 20e3, 0.025
k_th = tilt_stiffness_springs(n, k_a, r)
print(f"Tilt stiffness: {k_th:.2f} N*m/rad ({k_th*math.pi/180:.3f} N*m/deg)")
print(f"Tilt sag from 10 mm CG offset: {math.degrees(tilt_sag(m, 0.010, k_th)):.2f} deg")
theta = math.radians(2.0)
print(f"Moment at 2 deg tilt: {k_th*theta:.3f} N*m")
print(f"Edge spring force at 2 deg tilt: {k_a*r*theta:.2f} N")
c_lat, c_tilt, k_tip = tip_compliance(k_lat, k_th, 0.100)
print(f"Tip compliance: lateral {c_lat*1e3:.4f} mm/N, tilt {c_tilt*1e3:.4f} mm/N, total {(c_lat+c_tilt)*1e3:.4f} mm/N")
print(f"Tilt share: {100*c_tilt/(c_lat+c_tilt):.1f} %")
print(f"Tip stiffness: {k_tip/1e3:.3f} N/mm")
print(f"Torsional stiffness needed: {torsion_required(2.0, 0.5):.1f} N*m/rad")

# ----- Axial example -----
f0, k_z, stroke = 15.0, 2000.0, 5.0e-3
print(f"Spring force: {f0:.1f} N at contact, {spring_force(f0, k_z, stroke):.1f} N at full stroke")
print(f"Pneumatic pressure for 20 N (16 mm bore): {pneumatic_pressure(20.0, m, 0.016)/1e3:.1f} kPa")
print(f"Pneumatic force uncertainty: +/-{3.0:.1f} N = {100*3.0/20.0:.1f} % of target")
print(f"Axial spring natural frequency: {natural_freq(k_z, m):.2f} Hz")

# ----- Elastomer example -----
G_s, A, P, tt = 0.7e6, 400e-6, 80e-3, 5e-3
k_s = elastomer_shear_stiffness(G_s, A, tt)
S = shape_factor(A, P, tt)
ratio = compression_to_shear_ratio(S)
print(f"Elastomer shear stiffness: {k_s/1e3:.1f} N/mm")
print(f"Shape factor S = {S:.2f}; compression/shear ratio = {ratio:.1f}")
print(f"Compression stiffness: {k_s*ratio/1e3:.1f} N/mm")
```

**Output**

```plaintext
Lateral stiffness: 13.82 N/mm
Out-of-plane stiffness: 61440 N/mm (ratio 4444)
Leaf axial stiffness: 96000 N/mm
Peak stress at 1.0 mm: 288.0 MPa
Parasitic axial shift at 1.0 mm: 0.024 mm
Restoring force at 1.0 mm: 13.82 N
Lateral natural frequency (1.0 kg): 18.71 Hz
Sag, horizontal tool axis: 0.710 mm
Stiffness window: k_min = 19.62 N/mm, k_max = 14.78 N/mm
Window closed: use a lock, preload, or vertical tool axis
Axial push to deflect 1.0 mm: 18.70 N
Tilt stiffness: 18.75 N*m/rad (0.327 N*m/deg)
Tilt sag from 10 mm CG offset: 0.30 deg
Moment at 2 deg tilt: 0.654 N*m
Edge spring force at 2 deg tilt: 17.45 N
Tip compliance: lateral 0.0723 mm/N, tilt 0.5333 mm/N, total 0.6057 mm/N
Tilt share: 88.1 %
Tip stiffness: 1.651 N/mm
Torsional stiffness needed: 229.2 N*m/rad
Spring force: 15.0 N at contact, 25.0 N at full stroke
Pneumatic pressure for 20 N (16 mm bore): 50.7 kPa
Pneumatic force uncertainty: +/-3.0 N = 15.0 % of target
Axial spring natural frequency: 7.12 Hz
Elastomer shear stiffness: 56.0 N/mm
Shape factor S = 1.00; compression/shear ratio = 9.0
Compression stiffness: 504.0 N/mm
```

### Stops, Centering, and Overload Protection

- **Hard stops** at the end of each travel range prevent flexure over-stress and elastomer over-strain. Stops should engage before the material reaches its fatigue or yield limit, and the unit should be rigid at the stop so that overload passes to the stop and not the elements.
- **Centering** returns the unit to a defined neutral pose. Springs alone leave a residual offset when friction equals spring force, so cone pins or preloaded hard stops are used where centering repeatability matters. **Lockable** variants hold the unit centered during fast moves and release it before contact.
- **Preload** sets the force below which the unit stays put. It must exceed the inertial and gravity loads during transport, yet remain below the force the chamfer or contact can supply.
- **Breakaway or overload protection** is a separate function: a preloaded detent releases above a threshold and trips a switch, and is not a substitute for a compliance unit.

### Validation and Measurement

- **Force-deflection curves**: load the unit slowly in each DOF with a force gauge or F/T sensor and displacement sensor. Record stiffness, hysteresis, preload, and travel, and compare with design values.
- **Cross-axis coupling**: apply a force in one DOF and measure motion in the others. Parasitic motion and coupling reveal pivot or lever-arm errors.
- **Centering repeatability**: displace the unit, release, and measure the return position over many cycles and in different orientations.
- **Dynamic response**: tap or step test to find natural frequencies and damping, then compare with motion-profile content.
- **Environmental checks**: repeat at temperature extremes and after wear, since elastomer stiffness and friction drift with temperature and age.

### Failure Modes and Remedies

| Failure mode | Typical cause | Remedy |
| --- | --- | --- |
| Wedging or jamming on insertion | Tilt error with insufficient tilt compliance, or pivot far from the mating plane | Add tilt compliance with pivot near the contact, or use an RCC, and improve chamfers |
| Unit does not deflect under contact | Stiffness above the chamfer force available | Lower stiffness, steeper chamfer, more axial push within limits |
| Tool sags with horizontal axis | Stiffness below $mg/\delta_{g,allow}$ | Preload, lock, stiffer element, or vertical axis |
| Tilt sag from CG offset | Low $k_\theta$ relative to $m\,g\,e_{cg}$ | Reduce CG offset, raise $k_\theta$, or preload the pivot |
| Tip too soft laterally | Long lever arm between tilt pivot and contact | Shorten the lever arm, or place the pivot at the mating plane |
| Ringing after fast stops | $f_n$ near motion-profile content | Lock during transport, add damping, smooth the profile |
| Flexure fatigue crack | Stress at full travel above endurance limit | Longer or thinner leaves, reduce travel, add hard stops |
| Parasitic axial shift | Large lateral travel in a simple parallel-leaf stage | Compound (double-parallelogram) flexure or reduce travel |
| Elastomer creep or stiffness drift | Sustained load, temperature, aging | Reduce sustained strain, choose a suitable compound, inspect on schedule |
| Constant-force unit error | Seal friction, regulator resolution, orientation change | Low-friction cylinder, higher target force, calibrate in the installed orientation |
| Bottoming out | Error larger than travel | Improve fixturing or vision, or use a larger-travel unit |

### Selection Workflow

1. **Characterise the mating task**: clearance, chamfer, insertion depth, part mass, friction, and orientation of the tool axis relative to gravity.
2. **Build the error budget** for lateral, tilt, and axial DOFs from robot repeatability, fixture and part tolerances, part pose in the gripper, and calibration errors.
3. **Set travel** per DOF from the error budget plus margin, and check the lateral travel against the capture range.
4. **Bound stiffness** per DOF using the force available, sag, inertial drift, and dynamic requirements.
5. **Select mechanisms**: flexure, ball-plate, elastomer, springs, or pneumatic, according to travel, force, environment, and friction tolerance.
6. **Size and check stress** at full travel, cross-axis stiffness, and parasitic motion.
7. **Check the stack**: tip compliance, pivot location, added height, and payload.
8. **Add stops, centering, locking, and sensing**, and verify torsion and axial stiffness for transmitted loads.
9. **Test on production parts** at cycle speed, over the full tolerance range and temperature range.

**Conclusion**

Lateral, angular, and axial compliance each solve a different part of the error budget. Lateral units absorb offset, tilt units absorb orientation error, and axial units absorb height variation and set contact force. The design task is to place travel and stiffness where they are needed, keep the other directions stiff, and control how the compliant DOFs couple. Stiffness is bounded from above by the forces available to deflect the unit and from below by sag, inertial drift, and ringing. The lever arm between a tilt pivot and the contact dominates the tip response, so pivot placement matters as much as stiffness values. Flexures give repeatable, frictionless motion with strain-limited travel, ball-plate stages give large travel with friction, elastomers give damping with drift, and pneumatic units give near-constant force with friction-limited accuracy. Measured force-deflection data on the assembled stack is the final check.

**Related Topics**

- Remote Center Compliance (RCC) device design and center-distance matching
- Floating and compensation units with lockable centering
- Flexure hinge design, compound flexures, and fatigue limits
- Elastomer selection for shear and compression elements
- Constant-force pneumatic units and low-friction cylinders
- Chamfer and lead-in design for peg-in-hole assembly
- Jamming and wedging analysis for rigid and compliant parts
- Active compliance, impedance and admittance control
- Overload and breakaway protection devices with trip sensing
- Force-deflection testing and compliance-unit calibration