## Prismatic, V-Shaped, and Form-Fitting Contact Surfaces


### Overview

The **contact surface** of a gripper finger is the region that actually touches the workpiece. Its shape decides four things at once: how the part is located, how the closing force is converted into holding force, how the load is distributed over the part, and how sensitive the grasp is to dimensional variation. Three families of contact geometry dominate industrial gripping:

1. **Prismatic (flat and planar) contacts**: plane faces, ledges, and stepped or box-shaped pockets that engage prismatic (block-like) parts.
2. **V-shaped contacts**: two inclined planes forming a V-groove (or a V-block) that engage cylindrical, spherical, or polygonal parts and self-center them.
3. **Form-fitting (conformal) contacts**: surfaces machined, molded, or printed to match the part contour, providing large contact area and partial or full form closure.

Each geometry trades off **location accuracy**, **holding force per unit of clamp force**, **contact stress**, **tolerance sensitivity**, and **flexibility across part variants**. This item covers the mechanics, design equations, tolerance behavior, and selection logic for each family.

**Key Points**

- Force closure (friction) and form closure (geometry) are complementary. A good contact surface uses geometry to carry the dominant load and friction to cover the rest.
- A V-groove multiplies the effective friction coefficient by $1/\sin\alpha$ but converts diameter variation into center-height shift by $1/(2\sin\alpha)$.
- Conforming contacts lower peak pressure by orders of magnitude but demand tight tolerance control and accurate presentation.
- Over-constraint, edge loading, and release problems (wedging, sticking) are the classic failure modes across all three families.
- All numeric ranges here are indicative; verify friction, pressure limits, and geometry choices by testing with production parts.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Included angle ($2\alpha$) | Full angle between the two faces of a V |
| Half-angle ($\alpha$) | Angle of each V face from the V centerline |
| V-block | Rigid V-shaped locating element |
| Prismatic part | Part bounded mainly by planar faces (blocks, plates, housings) |
| Form closure | Constraint by geometry alone, independent of friction |
| Force closure | Constraint by normal forces plus friction |
| Conformity | Degree to which the jaw radius or profile matches the part radius or profile |
| Wedge effect | Amplification of normal force (and thus friction) by inclined faces |
| Self-locking | Condition where a wedged part does not release when the closing force is removed |
| Lead-in | Chamfer or funnel that guides the part into the contact geometry |
| Center shift | Movement of a part's center as its size varies within a V or wedge |
| Edge loading | Concentration of pressure at the boundary of a contact patch due to misalignment or over-conformity |
| Capture range | Presentation error the contact geometry can accept while still achieving the grasp |

---

### Contact Mechanics Foundations

#### Normal Force, Friction, and Grasp Capacity

For a contact with normal force $N$ and coefficient of friction $\mu$, the maximum tangential (friction) force before slip is:

$$F_t \le \mu N$$

The friction cone half-angle is $\phi = \arctan \mu$. A contact force transmitted through a contact stays inside the friction cone when its direction deviates from the surface normal by less than $\phi$. For $\mu = 0.2$, $\phi \approx 11.3°$; for $\mu = 0.5$, $\phi \approx 26.6°$.

The grasp capacity for a set of contacts is the vector sum of the contact forces that stay inside their friction cones. A geometry that places contacts on inclined faces changes both the normal force per unit closing force and the direction of the constraint, which is the source of the wedge effect.

#### Hertzian Contact Between Curved Bodies

Curved contacts (a cylinder on a flat face, a ball in a cup) deform elastically into a finite patch. For a cylinder of radius $R$ pressed against a flat surface with a load $N$ over length $\ell$:

$$b = \sqrt{\frac{4 N R}{\pi \ell E^*}}, \qquad p_{max} = \frac{2N}{\pi b \ell}$$

with the effective modulus:

$$\frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}$$

For two parallel cylinders (a convex part in a concave jaw), the relative curvature replaces $R$:

$$\frac{1}{R_{eff}} = \frac{1}{R_1} \pm \frac{1}{R_2}$$

with the minus sign for a convex-in-concave (conforming) contact. As $R_2 \to R_1$, $R_{eff} \to \infty$ and the contact approaches a flat-on-flat condition, so peak pressure falls but alignment sensitivity rises.

For a sphere of radius $R$ on a flat, the contact radius and peak pressure under load $N$ are:

$$a = \left(\frac{3 N R}{4 E^*}\right)^{1/3}, \qquad p_{max} = \frac{3N}{2\pi a^2}$$

These relations underpin the pressure checks in each geometry family.

---

### Prismatic Contact Surfaces

#### Definition and Use Cases

Prismatic contacts use planar faces, parallel or inclined, to grip parts bounded by planes: castings, machined blocks, plates, housings, trays, pallets, and cartons. Variants:

- **Parallel flat pads**: two opposed planar faces, clamped like a vise.
- **Stepped or ledge contacts**: a horizontal shelf under a flange or rim that carries the weight.
- **Pocket (nest) contacts**: a recess with side walls and a floor, surrounding the part.
- **Corner or edge locators**: two or three perpendicular faces that locate a part against a datum corner.
- **Angled (chamfered) faces**: inclined planes that guide entry or push the part against a datum.

#### Parallel Flat Pads

A pair of flat pads on opposite faces is the simplest geometry. Holding capacity from friction:

$$F_{hold} = 2\,\mu\,F_G$$

The required grip force for a load $F_{load}$ and safety factor $S$:

$$F_G \ge \frac{F_{load}\, S}{2\mu}$$

Pads locate the part in only one direction (perpendicular to the pad faces). Location in the other directions depends on friction, presentation, and the part resting on a surface. **Tilt tolerance** is a practical concern: if the part faces are not parallel to the pads, contact reduces to an edge or corner, concentrating pressure. Floating (spherical or pivoting) pads or compliant backing allow the pad to align to a slightly non-parallel face, restoring full contact.

For a rigid pad meeting a face tilted by angle $\theta$ over pad width $w$, the gap at the far edge is:

$$g \approx w \tan\theta$$

**Example**: For $w = 20\,\text{mm}$ and $\theta = 0.5°$ ($\tan\theta = 0.00873$), $g = 0.175\,\text{mm}$. With a hard steel pad this makes the contact an edge, and pressure rises sharply; an elastomer pad of thickness 3 mm and modulus about 10 MPa can absorb a 0.175 mm gap with a strain of about 6%, restoring full-width contact at a moderate pressure.

#### Ledge and Shelf Contacts (Partial Form Closure)

A ledge under a flange or shoulder supports the part's weight through geometry. The clamping force then only needs to resist lateral inertia and process forces. The required clamp force reduces to:

$$F_{G} \ge \frac{m\, a_{lat}\, S}{2\mu}$$

compared with the friction-only requirement:

$$F_{G} \ge \frac{m (g + a_{z}) S}{2\mu}$$

For a gravity-dominated load ($g \gg a_{lat}$), the ledge cuts the required clamp force by a large factor, and reduces sensitivity to contamination and friction variation.

**Design points**:

- Provide a **relief or chamfer** at the inside corner of the ledge to prevent the part's edge radius from riding on the fillet.
- Keep the ledge **thick enough** to avoid bending: model as a cantilever with load $mg$ at the lip, $\delta = W\ell_s^3 / (3EI)$.
- Add a **lead-in** so the flange enters the ledge with tolerance for presentation error.
- Consider that the part is supported only while the jaws are closed; a controlled release must not let the part fall unexpectedly (for example onto an unsupported chuck).

#### Pocket (Nest) Contacts

A pocket surrounds the part on several sides with walls and a floor, giving form closure in several degrees of freedom. Features:

- **Clearance** around the part sets positional freedom: with diametral or width clearance $c$, the part can shift by $\pm c/2$ until the jaws close. Minimizing $c$ increases location accuracy but requires better presentation.
- **Draft or lead-in** on the pocket walls improves capture.
- **Floor or datum pads** locate the part axially.
- **Clamping** with a spring-loaded, pneumatic, or jaw-driven wall preloads the part against fixed datums to remove the clearance.

A pocket combined with a clamping wall is essentially a **fixture**: fixed datums locate, the moving jaw clamps. This is the most repeatable prismatic strategy when part surfaces are machined and consistent.

#### 3-2-1 Locating With Prismatic Contacts

Six degrees of freedom of a rigid part are constrained by 3-2-1 point contacts: three on a primary plane, two on a secondary plane, one on a tertiary plane. Jaw implementation:

| Datum | Points | Typical jaw feature | DOF constrained |
| --- | --- | --- | --- |
| Primary | 3 | Three raised pads or a ledge | 1 translation, 2 rotations |
| Secondary | 2 | Two pads on a perpendicular wall | 1 translation, 1 rotation |
| Tertiary | 1 | Single stop pad | 1 translation |

Use **small raised pads** (a few millimeters across) instead of full flat faces where the part face has form error, cast roughness, or flash: three points define a plane; a large flat pad would rock on a non-flat surface. On machined datum surfaces, larger pads spread load and reduce marking.

#### Prismatic Contact: Advantages and Limits

| Aspect | Assessment |
| --- | --- |
| Simplicity and cost | Excellent; easy to machine and inspect |
| Location accuracy | Good against machined datums; poor if relying on friction alone |
| Tolerance sensitivity | Low for parallel pads on a width dimension; high for pockets with tight clearance |
| Contact stress | Low with full-face contact; high if tilted (edge contact) |
| Flexibility | Low: geometry tied to specific part faces |
| Typical failure modes | Tilt-induced edge loading, friction loss with oil, part shift in oversize pocket |

---

### V-Shaped Contact Surfaces

#### Why V-Grooves Dominate for Round Parts

A V-groove (V-block) contacts a cylinder along two lines (or narrow strips) and locates its axis in the plane perpendicular to the cylinder axis. Two opposed V-jaws (or a V-jaw against a flat) close on the cylinder and **self-center** it: the part axis is driven to the V's centerline as the jaws close. This makes V-jaws the default solution for shafts, tubes, bars, pins, bottles, and other cylindrical or nearly cylindrical parts.

#### Geometry Relationships

Let the V have half-angle $\alpha$ from its centerline, and let a cylinder of diameter $D$ seat in it.

- **Center height above the V apex** (apex being the intersection line of the two faces):

$$h = \frac{D}{2\sin\alpha}$$

- **Center shift per diameter change**:

$$\frac{dh}{dD} = \frac{1}{2\sin\alpha}$$

- **Normal force on each face** for a force $F_V$ along the V centerline (pressing the part into the V):

$$N = \frac{F_V}{2\sin\alpha}$$

- **Effective friction coefficient** against motion along the cylinder axis (each face contributes $\mu N$):

$$\mu_{eff} = \frac{2\mu N}{F_V} = \frac{\mu}{\sin\alpha}$$

- **Effective friction cone**: Because the two faces oppose each other, the V accommodates a larger range of force directions inside its cone of constraint than a single flat contact does.

**Tabulated values for common V angles**:

| Included angle $2\alpha$ | $\alpha$ | $\sin\alpha$ | $\mu_{eff}/\mu$ | Center shift per unit diameter change |
| --- | --- | --- | --- | --- |
| 60° | 30° | 0.500 | 2.00 | 1.00 |
| 90° | 45° | 0.707 | 1.41 | 0.707 |
| 100° | 50° | 0.766 | 1.31 | 0.653 |
| 120° | 60° | 0.866 | 1.15 | 0.577 |
| 180° | 90° | 1.000 | 1.00 | 0.500 |

The table shows the central trade-off: narrower V gives more friction and stiffer location perpendicular to the V's axis, but larger center shift with diameter variation and a higher risk of jamming.

**Example**: A shaft of nominal diameter 30 mm with tolerance ±0.05 mm ($\Delta D = 0.10\,\text{mm}$), gripped in a 90° V-jaw against a second 90° V-jaw. Center shift in the V-axis direction:

$$\Delta h = 0.707 \times 0.10 = 0.071\,\text{mm}$$

With two opposed, symmetric V-jaws closing along the same axis, the shift of the part center perpendicular to the closing axis is largely cancelled by symmetry (both V's shift equally), so the center stays on the gripper centerline while the position along the closing axis depends on jaw symmetry, which the gripper's synchronization provides. In a V-against-flat arrangement, the center height changes with diameter, giving asymmetric error.

#### V-Jaw Arrangements

| Arrangement | Description | Location behavior |
| --- | --- | --- |
| V against V (two opposed V-jaws) | Both jaws V-shaped, closing symmetrically | Center constrained in the plane; diameter shifts cancel by symmetry |
| V against flat | One V-jaw, one flat jaw | Center moves with diameter along the V axis |
| Double V (two V-blocks spaced along the part axis) | Two V-contacts separated axially | Constrains axis angle (tilt) as well as position |
| Three-jaw (120° apart) concentric | Each jaw with a small V or flat | Self-centering to the axis of rotation; typical for chucks |
| V with flat sides (truncated V) | Flat-bottomed V, avoids apex contact | Prevents contact at the apex, accepts variable diameters |

**Double V (axially spaced)**: Two V-blocks separated by a distance $s$ constrain both the axis position and its tilt. For a tilt tolerance, the angular error from a differential centering error $\Delta e$ between the two blocks is:

$$\theta \approx \frac{\Delta e}{s}$$

Use a wide axial span to reduce angular sensitivity.

#### Self-Locking and Release

A part wedged between inclined faces can stick. Consider the release condition for a cylinder in a V of half-angle $\alpha$. When the closing force is removed, the part rests against the faces with only residual contact force. If the part is pushed into the V by a force (for example, residual preload or stored elastic energy), the friction on each face may exceed the force needed to push the part out. The wedging self-locks when:

$$\tan\alpha \le \mu$$

(for the wedge acting along the V axis, in the simple wedge model where $\alpha$ is measured from the V centerline, so a narrow V has small $\alpha$). For a metal V with $\mu = 0.3$, $\arctan(0.3) = 16.7°$, so V half-angles smaller than about 17° tend to self-lock; typical design values of $\alpha$ from 30° to 60° are well outside this range [Inference: simplified static wedge model; sticking can also arise from adhesion, elastomer tack, oil films, and elastic preload, so test release explicitly].

#### Contact Pressure in V-Grooves

A cylinder in a V contacts each face along a line (in an ideal rigid case); in practice the contact is a narrow strip governed by Hertz theory.

**Example**: A steel shaft of radius $R = 15\,\text{mm}$ in a steel V with $N = 100\,\text{N}$ per face over length $\ell = 20\,\text{mm}$. Steel: $E^* = 115\,\text{GPa}$ (steel on steel).

$$b = \sqrt{\frac{4 \times 100 \times 0.015}{\pi \times 0.020 \times 1.15\times10^{11}}} = \sqrt{\frac{6.0}{7.23\times10^{9}}} = 2.88\times10^{-5}\,\text{m}$$



$$p_{max} = \frac{2 \times 100}{\pi \times 2.88\times10^{-5} \times 0.020} = \frac{200}{1.81\times10^{-6}} = 1.11\times10^{8}\,\text{Pa} \approx 110\,\text{MPa}$$

A peak pressure near 110 MPa is acceptable for hardened steel but may indent aluminum (yield often 100 to 300 MPa depending on alloy) and would mark plastics. Replacing the metal V faces with inserts of a softer material (bronze, polyurethane) lowers $E^*$ and spreads the contact: for the same load with POM ($E \approx 3\,\text{GPa}$) the contact half-width increases about five- to six-fold, and peak pressure falls by the same factor [Inference: estimated from the $E^{*-1/2}$ dependence].

#### V-Jaw Tolerance and Diameter Range

A single V-jaw accommodates a range of diameters, but the accuracy of the axis location depends on the jaw's own accuracy. With diameter range $D_{min}$ to $D_{max}$, the center travels along the V axis by:

$$\Delta h_{range} = \frac{D_{max} - D_{min}}{2\sin\alpha}$$

For a **multi-diameter** requirement (for example 20 to 40 mm), a wide V handles the range, but the center shift is large (14.1 mm for a 90° V), which the robot program or fixture must compensate for, or which requires a **self-adjusting or floating** arrangement. Alternatively, use **stepped V** jaws with separate V seats for size ranges.

#### Non-Cylindrical Parts in V-Jaws

- **Hexagonal or square bar**: a V of matching included angle locates the corner; a 90° V engages a square bar's corner or a 120° V engages a hexagon's corner, with different contact mechanics (face contacts vs. line contacts). Face contact spreads load but is sensitive to angular misalignment.
- **Round parts with flats or keyways**: check that the V contact does not fall on a discontinuity.
- **Threaded or knurled parts**: the V may sit on the crests; verify pitch and contact; use inserts that avoid damaging threads.
- **Tubes**: thin wall tubes can ovalize under V clamping. Estimate deformation with the thin-ring formula: for a tube with mean radius $R$, wall $t$, and axial contact width $w$, diametral change under pinch load $F$ is approximately $\delta \approx 0.149 F R^3/(E I)$ with $I = w t^3/12$ [Inference: idealized]. Use larger V angles, longer contact, or internal support for thin tubes.

#### V-Jaw Advantages and Limits

| Aspect | Assessment |
| --- | --- |
| Self-centering | Excellent for cylinders |
| Effective friction | Raised by $1/\sin\alpha$ |
| Load distribution | Two lines or strips; moderate to high contact stress |
| Tolerance sensitivity | Center shift $= \Delta D/(2\sin\alpha)$ when single-sided; largely cancelled in symmetric opposed V pairs |
| Variant flexibility | Good across a diameter range |
| Failure modes | Jamming at small angles, thin-wall distortion, marking on soft parts, uneven contact from angular misalignment |

---

### Form-Fitting (Conformal) Contact Surfaces

#### Definition

Form-fitting contacts replicate the shape of the part's grip zone (a cylinder of known radius, a contoured housing, a gear tooth profile, a bottle neck, a ball, a complex curved casting). The contact area is large, load is distributed, and the jaw shape provides geometric constraint in several directions. Manufacturing methods include CNC machining and wire EDM of the profile, casting or molding of elastomer or urethane inserts, and additive manufacturing of custom shapes.

#### Degree of Conformity and Its Effects

Define the **conformity ratio** $\kappa = R_j / R_p$ for a concave jaw radius $R_j$ and convex part radius $R_p$. Contact regimes:

| Conformity | Contact | Pressure | Sensitivity |
| --- | --- | --- | --- |
| $\kappa \gg 1$ (jaw much flatter/larger) | Near line contact | High | Low |
| $\kappa$ slightly above 1 (for example 1.01 to 1.05) | Wide strip or patch | Low | Moderate: sensitive to diameter tolerance and tilt |
| $\kappa = 1$ (exact match) | Full-area contact if perfectly aligned | Lowest nominal | Very high: edge loading and jamming risk |
| $\kappa < 1$ (jaw smaller than part) | Two-edge contact (part sits on the jaw's edges) | High at the edges | Not recommended |

**Practical guidance**: Specify the jaw profile slightly larger than the maximum part size (positive clearance of a few hundredths to a few tenths of a millimeter, depending on part size and accuracy), so that contact starts near the center of the arc and grows as force increases. When more accuracy is required, use a **compliant conforming pad** (elastomer or polymer) that takes up the tolerance elastically rather than through clearance.

#### Contact Angle (Wrap Angle)

The **wrap angle** $\gamma$ is the arc over which the jaw envelops the part. For a cylinder held by two symmetric conforming jaws, each subtending an arc $\gamma$, the normal force distribution under a uniform-pressure assumption gives an effective radial force component. For a contact arc of half-angle $\gamma/2$ with uniform pressure $p$, radius $R$, width $w$, the resultant force along the closing axis is:

$$F_G = \int_{-\gamma/2}^{\gamma/2} p\, w R \cos\varphi \, d\varphi = 2 p w R \sin\frac{\gamma}{2}$$

so the mean contact pressure for a given clamp force is:

$$p = \frac{F_G}{2 w R \sin(\gamma/2)}$$

**Example**: $F_G = 100\,\text{N}$, $w = 15\,\text{mm}$, $R = 20\,\text{mm}$, $\gamma = 120°$ ($\sin 60° = 0.866$):

$$p = \frac{100}{2 \times 0.015 \times 0.020 \times 0.866} = \frac{100}{5.2\times10^{-4}} = 1.92\times10^{5}\,\text{Pa} = 0.19\,\text{MPa}$$

Compared with the Hertz line contact result of about 110 MPa for a steel V (above, with a comparable load), a conforming cradle reduces average pressure by nearly three orders of magnitude. The uniform-pressure assumption is idealized; real distributions concentrate near the edges or the center depending on clearance and stiffness [Inference: order-of-magnitude comparison].

The **friction capacity** of a wrapped contact for axial load is the integral of friction over the contact. With uniform pressure, the normal force integrates to the total radial force $\int p w R\, d\varphi = p w R \gamma$, larger than $F_G$ by the factor $\dfrac{\gamma/2}{\sin(\gamma/2)}$:

$$F_{hold} = \mu\, p\, w R\, \gamma = \mu F_G \frac{\gamma/2}{\sin(\gamma/2)}$$

For $\gamma = 120°$ ($\gamma/2 = 1.047\,\text{rad}$), the factor is $1.047/0.866 = 1.21$, so wrap adds about 21% friction capacity per contact relative to a single flat contact with the same clamp force. For the wedge-like behavior at large wrap angles, the effective multiplication approaches that of a V with comparable angle.

#### Form Closure Through Undercuts, Pockets, and Features

Form-fitting jaws can provide positive geometric constraint beyond friction:

- **Hook and lip contours** engage undercuts, flanges, and grooves.
- **Locating pins and bosses** enter holes or recesses in the part.
- **Tooth-profile or gear-shaped inserts** mesh with gear or spline features.
- **Threaded or knurled matching profiles** for screw-shaped parts.
- **Shaped pockets** that match the outline of prismatic parts with contoured perimeters.

Form closure is verified by checking that the part cannot move in any direction along or against the constraint set without penetrating the jaw. For a robust assessment, evaluate the **grasp matrix** rank and the direction of constraint normals: the wrench space must be spanned by the contact wrenches with positive coefficients (in the frictionless case), which requires at least 7 unilateral contacts in 3D (or 4 in the plane) for rigid form closure [Inference: standard result from grasp theory for rigid bodies; practical designs rely on friction and compliance in addition].

#### Compliant Form-Fitting Surfaces

Elastomer or soft polymer surfaces conform passively to shape variation:

- **Solid elastomer inserts** (polyurethane, silicone, NBR): conform to surface irregularities and moderate size variation.
- **Foam or gel pads**: very compliant for fragile items.
- **Fin-ray and compliant-lattice fingers**: structures that deform around the part to wrap it.
- **Pneumatic bladders or membranes**: variable conformity actuated by pressure.
- **Granular (jamming) contacts**: membranes filled with granular material that conform when soft and lock when vacuum is applied.

Effective stiffness of a layered pad depends on thickness and modulus; a pad of thickness $t_p$, area $A$, and effective modulus $E_p$ has stiffness:

$$k_p \approx \frac{E_p A}{t_p} \times \text{(shape factor correction)}$$

For thin, bonded elastomer layers, the apparent compressive stiffness increases with the shape factor $S_f = A_{loaded}/A_{free}$ (loaded area divided by the free lateral surface area), so a thin, wide pad is far stiffer than a thick, narrow pad of the same material [Inference: standard rubber-mechanics result; verify with supplier data].

**Compliance versus location accuracy**: compliance improves load distribution and tolerance to variation, but permits part shift under load. Use compliant materials for holding, and rigid datums for location.

#### Form-Fitting Contact: Advantages and Limits

| Aspect | Assessment |
| --- | --- |
| Contact stress | Very low, ideal for delicate or soft parts |
| Location accuracy | High if rigid and well-toleranced; degraded by compliance or clearance |
| Holding capacity | High, often partial form closure |
| Tolerance sensitivity | High for rigid, tightly matched profiles; lower for compliant inserts |
| Variant flexibility | Low: usually part-specific |
| Cost | Higher: custom manufacturing and validation |
| Failure modes | Edge loading from misalignment, jamming, insufficient capture range, wear that changes fit |

---

### Comparison and Selection

| Criterion | Prismatic | V-Shaped | Form-Fitting |
| --- | --- | --- | --- |
| Typical parts | Blocks, plates, housings, flanged parts | Shafts, tubes, bars, bottles, pins | Complex or delicate contoured parts |
| Self-centering | No (unless symmetric jaws close on a symmetric part) | Yes (in the V plane) | Yes, if symmetric and conforming |
| Friction amplification | None (1×) | $1/\sin\alpha$ | Moderate ($\gamma/2\,/\sin(\gamma/2)$) |
| Contact stress | Low if flat and aligned | Moderate to high (line contact) | Lowest |
| Tolerance sensitivity | Low for width; high for pocket fit | Center shift $\Delta D/(2\sin\alpha)$ | Highest for rigid fits |
| Capture range | Depends on lead-in | Good (V funnels the part) | Needs lead-in and clearance |
| Flexibility across variants | Low to moderate | Good across diameters | Low |
| Cost | Low | Low to moderate | Moderate to high |
| Release risk | Low | Sticking if $\alpha$ small | Sticking with tight fits or elastomers |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="100%" role="img" aria-label="Prismatic, V-shaped, and form-fitting contacts (svg_diagram)">
<title>Prismatic, V-Shaped, and Form-Fitting Contacts (svg_diagram)</title>
<rect x="0" y="0" width="900" height="460" fill="#ffffff" stroke="#999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial" font-size="18" font-weight="bold">Three Contact Families (svg_diagram)</text>


<text x="150" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Prismatic: flat pads + ledge</text>

<rect x="60" y="90" width="26" height="130" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="214" y="90" width="26" height="130" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="60" y="200" width="45" height="20" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="195" y="200" width="45" height="20" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<rect x="90" y="120" width="120" height="80" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<line x1="35" y1="150" x2="58" y2="150" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<line x1="265" y1="150" x2="242" y2="150" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<text x="150" y="245" text-anchor="middle" font-family="Arial" font-size="11">friction + weight on ledge</text>



<text x="450" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">V-shaped: self-centering</text>

<polygon points="360,90 415,90 450,160 415,225 360,225" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" transform="translate(0,0)" />

<polygon points="540,90 485,90 450,160 485,225 540,225" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<circle cx="450" cy="160" r="26" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<line x1="330" y1="160" x2="358" y2="160" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<line x1="570" y1="160" x2="542" y2="160" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<text x="450" y="245" text-anchor="middle" font-family="Arial" font-size="11">friction x 1/sin(alpha); center shift = dD / (2 sin(alpha))</text>



<text x="750" y="62" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Form-fitting: conformal cradle</text>

<path d="M660,90 L700,90 Q712,160 700,225 L660,225 Z" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<path d="M840,90 L800,90 Q788,160 800,225 L840,225 Z" fill="`#c9d6e8`" stroke="`#1f4e9c`" stroke-width="2" />

<circle cx="750" cy="160" r="40" fill="`#f2e2c4`" stroke="`#8a5a00`" stroke-width="2" />

<line x1="630" y1="160" x2="658" y2="160" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<line x1="870" y1="160" x2="842" y2="160" stroke="#c00" stroke-width="3" marker-end="url(#pv)" />

<text x="750" y="245" text-anchor="middle" font-family="Arial" font-size="11">large contact arc, low pressure</text>



<text x="450" y="290" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">V angle trade-off</text>

<polyline points="120,360 180,320 240,360" fill="none" stroke="`#1f4e9c`" stroke-width="3" />

<text x="180" y="385" text-anchor="middle" font-family="Arial" font-size="11">60°: mu_eff = 2.0 mu</text>

<text x="180" y="400" text-anchor="middle" font-family="Arial" font-size="11">shift = 1.00 dD</text>

<polyline points="380,340 450,320 520,340" fill="none" stroke="`#1f4e9c`" stroke-width="3" />

<polyline points="380,340 450,370 520,340" fill="none" stroke="none" />

<text x="450" y="385" text-anchor="middle" font-family="Arial" font-size="11">90°: mu_eff = 1.41 mu</text>

<text x="450" y="400" text-anchor="middle" font-family="Arial" font-size="11">shift = 0.71 dD</text>

<polyline points="660,335 720,325 780,335" fill="none" stroke="`#1f4e9c`" stroke-width="3" />

<text x="720" y="385" text-anchor="middle" font-family="Arial" font-size="11">120°: mu_eff = 1.15 mu</text>

<text x="720" y="400" text-anchor="middle" font-family="Arial" font-size="11">shift = 0.58 dD</text>

<text x="450" y="435" text-anchor="middle" font-family="Arial" font-size="11">Narrower V: more friction and stiffness, but more center shift and jamming risk</text>

</svg>

---

### Selection Workflow

```mermaid
flowchart TD
    A[Part shape at grip zone] --> B{Mostly planar faces?}
    B -- Yes --> C[Prismatic: flat pads, ledge, pocket, 3-2-1 pads]
    B -- No --> D{Cylindrical or round section?}
    D -- Yes --> E{Diameter range wide or tolerance loose?}
    E -- Yes --> F[V-jaw: choose alpha for friction vs center shift]
    E -- No --> G{Delicate or high accuracy needed?}
    G -- Yes --> H[Form-fitting cradle with clearance or compliant insert]
    G -- No --> F
    D -- No --> I{Complex contour or delicate?}
    I -- Yes --> H
    I -- No --> J[Multi-point floating pads or compliant fingers]
    C --> K[Check load case, form closure, contact pressure]
    F --> K
    H --> K
    J --> K
    K --> L{Release, capture, and tolerance OK?}
    L -- No --> A
    L -- Yes --> M[Prototype, test with production parts, finalize]
```

#### Decision Guidelines

1. **Start with what the part offers**: machined flats, cylindrical journals, flanges, holes, and undercuts each suggest a contact type.
2. **Prefer geometry over friction for the dominant load**: ledges, pockets, hooks, and pins remove dependence on friction for weight or process force.
3. **Match geometry to accuracy needs**: rigid datum contacts (prismatic pads, V-blocks) for location; compliant or conforming elements for load spreading.
4. **Match V angle to the job**: 90° to 120° for general use with self-release; 60° to 90° for slippery or heavy round parts where extra friction is required and the diameter tolerance is tight.
5. **Evaluate contact pressure** against part material and surface requirements, and change insert material or conformity if the pressure is too high.
6. **Check release and capture** explicitly: does the part enter with the expected presentation error, and does it leave cleanly?

---

### Worked Example: Comparing Three Contact Options for a Ground Shaft

**Part**: Ground steel shaft, diameter 25 mm ± 0.02 mm, length 200 mm, mass 0.77 kg (steel density about 7850 kg/m³ giving $\pi \times 0.0125^2 \times 0.2 \times 7850 = 0.771\,\text{kg}$). Gripped near the center by a parallel gripper. Robot acceleration: vertical 5 m/s², lateral 3 m/s². Surface: lightly oiled. Requirement: no marks on the ground surface, and shaft axis located within ±0.05 mm relative to the gripper centerline.

**Load case**: Vertical acceleration term $g + a_z = 14.81\,\text{m/s}^2$; lateral $3\,\text{m/s}^2$. Resultant $=\sqrt{14.81^2 + 3^2} = 15.11\,\text{m/s}^2$. Load $= 0.771 \times 15.11 = 11.65\,\text{N}$. Safety factor $S = 3$. Friction (oiled bronze on ground steel) $\mu = 0.10$.

**Option A: Flat pads (prismatic) on the cylinder.** Contact is a line on each side; the shaft can roll or slip vertically. Friction-only:

$$F_G = \frac{11.65 \times 3}{2 \times 0.10} = 175\,\text{N}$$

Location: no self-centering perpendicular to the closing axis; the shaft sits wherever it lies relative to the pads. Pressure: Hertz line contact on bronze pads with $N = 175\,\text{N}$, $\ell = 20\,\text{mm}$, $R = 12.5\,\text{mm}$, using $E^*$ for bronze-on-steel of about $70\,\text{GPa}$ (bronze $E = 105\,\text{GPa}$, $\nu = 0.34$; steel $E = 210\,\text{GPa}$, $\nu = 0.3$; computed $1/E^* = 0.8858/105\times10^{9} + 0.91/210\times10^{9} = 8.44\times10^{-12} + 4.33\times10^{-12} = 1.277\times10^{-11}$, so $E^* = 78.3\,\text{GPa}$):

$$b = \sqrt{\frac{4 \times 175 \times 0.0125}{\pi \times 0.020 \times 7.83\times10^{10}}} = \sqrt{\frac{8.75}{4.92\times10^{9}}} = 4.22\times10^{-5}\,\text{m}$$



$$p_{max} = \frac{2 \times 175}{\pi \times 4.22\times10^{-5} \times 0.020} = \frac{350}{2.65\times10^{-6}} = 1.32\times10^{8}\,\text{Pa} \approx 132\,\text{MPa}$$

Bronze pad pressure of 132 MPa is high for a soft insert and can mark or deform it over time. Assessment: poor location, high force, high local pressure.

**Option B: 90° V-jaws (opposed, bronze inserts).** $\alpha = 45°$, $\sin\alpha = 0.707$, $\mu_{eff} = 0.10/0.707 = 0.141$. The load is carried partly by geometry (the shaft sits in the lower V), but design for friction-only for the axial-slip case:

$$F_G = \frac{11.65 \times 3}{2 \times 0.141} = 124\,\text{N}$$

Normal force per face: $N = F_G/(2\sin\alpha) = 124 / 1.414 = 87.7\,\text{N}$. Hertz line contact (same $E^*$, $R$, $\ell$):

$$b = \sqrt{\frac{4 \times 87.7 \times 0.0125}{\pi \times 0.020 \times 7.83\times10^{10}}} = \sqrt{\frac{4.385}{4.92\times10^{9}}} = 2.99\times10^{-5}\,\text{m}$$



$$p_{max} = \frac{2 \times 87.7}{\pi \times 2.99\times10^{-5} \times 0.020} = \frac{175.4}{1.88\times10^{-6}} = 9.33\times10^{7}\,\text{Pa} \approx 93\,\text{MPa}$$

Location: the opposed V pair self-centers the axis; diameter tolerance ±0.02 mm ($\Delta D = 0.04\,\text{mm}$) gives a center shift of $0.707 \times 0.04 = 0.028\,\text{mm}$ per V, largely cancelled by symmetry, leaving a residual dominated by gripper repeatability and jaw symmetry. Assessment: good location, moderate force, pressure still high for a soft insert but lower than Option A.

**Option C: Form-fitting cradle (conforming bronze or POM inserts).** Jaw radius $R_j = 12.55\,\text{mm}$ (diameter 25.10 mm) against $R_p = 12.5\,\text{mm}$ nominal (maximum $R_p = 12.51\,\text{mm}$), wrap angle $\gamma = 100°$ per jaw ($\sin 50° = 0.766$; $\gamma/2 = 0.873\,\text{rad}$), axial width $w = 20\,\text{mm}$.

Friction multiplication from wrap: $0.873/0.766 = 1.14$ so $\mu_{wrap} = 0.10 \times 1.14 = 0.114$ against axial or tangential slip.

$$F_G = \frac{11.65 \times 3}{2 \times 0.114} = 153\,\text{N}$$

Mean pressure:

$$p = \frac{F_G}{2 w R \sin(\gamma/2)} = \frac{153}{2 \times 0.020 \times 0.0125 \times 0.766} = \frac{153}{3.83\times10^{-4}} = 4.0\times10^{5}\,\text{Pa} = 0.40\,\text{MPa}$$

A mean pressure of 0.4 MPa is far below any marking threshold. The clearance (25.10 mm jaw vs 25.02 mm maximum shaft) means the shaft is held at the jaws' closing position with 0.04 mm to 0.08 mm of diametral clearance in each jaw; when both jaws close symmetrically the location is set by the jaws, but the clearance allows tilt between contacts. Assessment: excellent for marking, higher force than V (friction gain smaller), location depends on clearance and jaw symmetry, so add a compliant liner to remove clearance, or increase clamp force slightly.

**Summary of options**:

| Option | Required $F_G$ per jaw | Peak pressure | Location behavior | Marking risk |
| --- | --- | --- | --- | --- |
| A: Flat pads | 175 N | ~132 MPa | Poor: no centering | High |
| B: 90° V-jaws | 124 N | ~93 MPa | Good: self-centering | Moderate (soft inserts) |
| C: Conformal cradle | 153 N | ~0.4 MPa (mean) | Good if symmetric and clearance controlled | Very low |

**Selection**: For a no-mark requirement on a ground shaft, choose Option C with a thin polyurethane or POM liner in the cradle, or a **hybrid**: V-jaws with wide, conforming polymer inserts. A hybrid keeps V self-centering, reduces the contact pressure, and accommodates tolerance through the liner's compliance. If the shaft rests on a ledge at the process station, weight need not be carried by friction, and the clamp force can be reduced substantially [Inference: design judgment; validate by testing].

**Conclusion**: The V geometry gives the best force efficiency and centering, the conformal cradle gives the lowest contact stress, and the flat pad is the simplest but the weakest on a round part. Contact geometry should be chosen from the dominant requirement (location, marking, force, variant range) and confirmed on production parts.

---

### Design Details and Best Practices

#### V-Jaw Details

- **Truncate the V apex** with a relief groove so the part never bottoms in the apex, since apex contact is ill-defined and traps debris.
- **Use a sufficiently long contact length** to control tilt; typical guidance is a contact length of at least about one third to one half of the part diameter [Inference: rule of thumb].
- **Add a lead-in** at the V's mouth, with a flared entry angle larger than the V angle.
- **Match left and right V-jaws** in geometry and mass for symmetric centering.
- **Inserts**: replaceable V inserts in bronze, POM, or polyurethane protect the jaw body and the part.
- **Angular alignment**: ensure the V axis is parallel to the part axis; misalignment causes edge contact at one end of each strip.

#### Prismatic Contact Details

- **Use three small pads for primary datum**; large flats on cast or rough surfaces rock.
- **Relieve corners** to avoid contact on part edge radii or burrs.
- **Floating or spherical-seat pads** on faces with parallelism error.
- **Add hardened wear plates** on datum pads, with adjustable shims or screws for calibration.
- **Provide chip and debris clearance** with channels, or air blow-off at datum pads.

#### Form-Fitting Contact Details

- **Base the profile on the maximum material condition** of the part plus a defined clearance; verify on gauge parts at both tolerance extremes.
- **Break sharp edges** on the jaw contour; add relief at the profile ends to avoid edge loading.
- **Use compliant liners** where the part is delicate or tolerance is wide.
- **Check thermal effects**: differential expansion between jaw and part changes clearance ($\Delta L = \alpha_{th} L \Delta T$); hot parts can grow onto the jaw.
- **Verify wrap angle vs. release**: large wrap angles improve holding but risk trapping the part if the opening stroke is insufficient. The opening must clear the widest part dimension across the wrap:

$$s_{open} \ge D_{max} + 2 c_a$$

with per-side clearance $c_a$ larger than presentation and thermal error.

#### Material Pairing

| Jaw contact material | Typical use | Notes |
| --- | --- | --- |
| Bronze, brass | Ground or finished steel | Soft, protects the part; wears and deforms at high pressure |
| POM, nylon, PEEK, UHMW | Non-marring, hygienic, low-stick | Creep under sustained load; temperature limits |
| Polyurethane (Shore A 70 to 95) | High friction, conformable | Compression set, wear, temperature limits |
| Silicone / NBR | Very fragile or irregular parts | Low positional stiffness |
| Hardened steel, carbide | Rough forged/cast parts, abrasive | Marks soft or finished parts |

---

### Common Pitfalls

- Selecting an overly narrow V for a wide diameter range, causing large center shifts or jamming.
- Ignoring release: parts wedged in a V or a snug cradle failing to drop cleanly.
- Using a rigid, exact-radius cradle with tolerances too loose, producing edge loading and uneven pressure.
- Using large flat pads on non-flat cast surfaces instead of three raised pads.
- Neglecting axial alignment of the V with the part axis, giving one-sided contact.
- Relying on friction alone for gravity loads when a ledge or shoulder is available.
- Choosing soft inserts without checking contact pressure and creep.
- Overlooking thin-wall deformation under V or pinch loading.
- Forgetting thermal growth on hot parts, changing clearance or seating.
- Mixing rigid contacts in ways that over-constrain the part (for example V plus extra flat locators), causing indeterminate location.
- Skipping tests at tolerance extremes and with contaminated surfaces.

---

### Emerging Directions

- **Compliant and lattice-based conforming contacts** produced by additive manufacturing, with tuned stiffness in different directions.
- **Adaptive V and conformal jaws** with self-adjusting or motorized angle, changing $\alpha$ for different part sizes.
- **Variable-conformity systems** (jamming membranes, inflatable liners) that conform when soft and lock rigidly for holding.
- **Simulation-driven contact design**, using finite element contact analysis to optimize profiles for pressure and location before prototyping [Inference: accuracy depends on friction and material models].
- **Integrated sensing** in V and cradle inserts (tactile, strain, or proximity sensing) to verify seating and detect slip.
- **Micro-structured and dry-adhesive surfaces** to raise friction without raising clamp force [Inference: maturity varies; mainly specialized use].

---

**Related Topics**

- Finger design principles and grasp geometry
- Custom jaw design for part-specific grasping
- Grip force calculation and safety factors
- Contact pad materials, coatings, and friction characterization
- Hertzian contact stress and part protection
- Form closure and force closure grasp theory
- Compliant, soft, and adaptive finger designs
- Quick-change jaw and insert systems
- Tolerance analysis and locating strategies (3-2-1, datum schemes)
- Three-jaw concentric grippers and chuck-style contact design