## Datum Transfer and Fixturing for Additive Parts


### Overview

A **datum** is a theoretically exact reference (plane, axis, point, or sphere center) that defines where a part is located and measured. **Datum transfer** is the act of carrying that reference from one process state to the next: from the additive build, to the first machining setup, to later setups, to final inspection. **Fixturing** is the work-holding hardware and strategy that physically locates and restrains the part at each step.

Additive manufacturing (AM) parts make this harder than it is for forged or billet stock:

- The as-built surfaces are rough, wavy, and slightly distorted, so they are poor reference surfaces.
- The part is attached to a build plate and may be bonded to supports, so its geometry changes when it is released.
- Heat treatment, hot isostatic pressing (HIP), and residual-stress release can move features after the datums are set.
- Complex freeform shapes and internal channels often have no obvious clamping or locating surfaces.

This topic covers how to define datums, add sacrificial datum features, move the reference through the process chain without losing accuracy, and hold the part during machining and inspection without distorting it.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Datum reference frame (DRF) | A set of up to three mutually perpendicular datum planes (primary, secondary, tertiary) that constrain all six degrees of freedom (DOF) of a part for tolerancing and inspection |
| Degrees of freedom | Three translations and three rotations that a rigid body can have; a deterministic fixture constrains all six without redundancy |
| Work coordinate system (WCS) | The machine-controller origin and orientation (for example G54 to G59 offsets) that relates programmed toolpaths to the physical part |
| Machining allowance | Extra stock deliberately added to surfaces that will be finished by cutting, sized to absorb roughness, defective subsurface layers, distortion, and setup error |
| Fiducial | A feature (often a sphere or precision hole) used only for registration between a measuring system and the part |
| Build plate | The base plate on which a powder bed fusion part is built; it is both a process substrate and, if retained, a natural fixture |

### Why Additive Parts Complicate Datum Transfer

#### Surface condition

Locating a rigid fixture element against an as-built surface is unreliable because contact occurs at asperity peaks and partially fused particles. [Inference] As a planning figure, the position uncertainty of an as-built contact is of the order of the surface peak-to-valley roughness $R_z$ plus local waviness, which is large compared with machined-surface locating (typically a few micrometers).

#### Distortion and shrinkage

Residual stresses cause warping, particularly after the part is separated from the build plate. Processes that shrink, such as binder jetting and metal material extrusion during sintering, shift all features relative to their nominal positions. Any datum established before such an event may no longer match the part afterward.

#### Geometry

Topology-optimized shapes, lattices, and thin walls offer few flat, stiff surfaces. Internal channels are not reachable by tools or probes, so they can only be located indirectly, for example by computed tomography (CT).

#### Process-chain length

A typical metal AM chain has many setups: build, stress relief, plate removal, support removal, heat treatment or HIP, rough machining, finish machining, and inspection. Each re-fixturing adds error.

### Datum Strategy

#### Functional versus manufacturing datums

- **Functional datums** are the references the part uses in service (mounting faces, bearing bores, assembly pins). The drawing's tolerances are written relative to these.
- **Manufacturing datums** are the references used to hold and machine the part.

When the manufacturing datums equal the functional datums, no transfer error exists between them. When they differ, the tolerance on features related to the functional datums must absorb the transfer error, so it must be budgeted (see the error budget section below).

**Datum persistence:** if a manufacturing datum feature is sacrificial (a tab or boss), it disappears when removed, and later operations lose their reference. Where possible, machine a *permanent* feature early (for example two reamed holes in a functional flange) and use it as the datum for all later operations.

#### The 3-2-1 locating principle

A rigid part has six DOF. The 3-2-1 scheme constrains them with six points:

- **Primary datum plane (3 points):** constrains one translation and two rotations. The three points must be non-collinear and as widely spread as practical.
- **Secondary datum (2 points):** constrains one translation and one rotation about the primary normal. The two points define a line.
- **Tertiary datum (1 point):** constrains the last translation.

In drawing practice, **datum targets** (points, lines, or areas, as defined in ASME Y14.5) designate the small contact patches that realize a datum on an irregular surface. This is directly applicable to AM, where only small machined pads are flat enough to serve as datum surfaces.

Adding extra locators beyond six makes the fixture over-constrained, which forces the part to deform to touch all of them. Avoid redundancy on compliant AM parts.

#### Locator spread and leverage

For two independent contact points a distance $L$ apart, each with position uncertainty $\delta$, the angular uncertainty of the line they define is approximately:

$$\theta \approx \frac{\sqrt{2}\,\delta}{L}$$

The positional error at a lever arm $\ell$ from the datum is then $\ell\,\theta$.

| Span $L$ (mm) | $\theta$ (rad) | $\theta$ (deg) | Error at 100 mm lever (mm) |
| --- | --- | --- | --- |
| 20 | 0.00354 | 0.203 | 0.354 |
| 50 | 0.00141 | 0.081 | 0.141 |
| 100 | 0.00071 | 0.041 | 0.071 |

(Computed for $\delta = 0.05$ mm.) Widening the spread by five times cuts the orientation error by five times. Place datum pads near the extremes of the part, not clustered at the center.

#### Locator type versus surface condition

| Surface | Preferred locator | Reason |
| --- | --- | --- |
| As-built (rough) | Spherical or pointed locator at a defined spot | Defined, repeatable contact point, but still uncertain by about $R_z$ |
| Machined (flat) | Flat pad or flat-faced locator | Stable area contact with low contact pressure |
| Machined bore | Expanding mandrel or dowel pin | Self-centers on the bore axis |

### Designing Datum Features for Additive Parts

Datum features are added to the CAD model of the *as-built* preform (finished geometry plus allowance). They are not part of the finished part and are normally removed or machined to size.

- **Oversize pads:** raised bosses with extra stock (at least the full machining allowance) so the first machining operation produces flat, parallel datum faces.
- **Datum holes:** built undersized with allowance, then drilled and reamed in the first operation to form a precise pin or bore datum.
- **Fiducial spheres or tooling-ball seats:** features for scanner and probe registration. Spheres are preferred because the center can be computed from many surface points, which averages out noise.
- **Clamping tabs or lugs:** sacrificial stock that the clamp bears on, so the clamp does not touch functional surfaces.
- **Sacrificial stiffeners:** ribs that stiffen thin walls during machining and are cut away at the end.
- **Alignment marks and part ID:** support traceability across setups.

Placement rules:

- Place datum features on up-facing or vertical surfaces. Down-facing surfaces are rougher and are often tied to supports.
- Keep datum features clear of support contact and away from thermal hot spots that distort.
- Spread the primary datum pads to maximize area (see the leverage table).
- Make sure the machining tool can reach every datum feature in one setup.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-label="Datum features on a plate-mounted additive part">
<rect width="700" height="380" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Datum Features on a Plate-Mounted Additive Part (svg_diagram)</text>
<rect x="110" y="314" width="480" height="26" fill="#cfd8dc" stroke="#455a64" />
<text x="350" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Zero-point clamping interface to machine table</text>
<rect x="110" y="290" width="480" height="24" fill="#90a4ae" stroke="#455a64" />
<text x="350" y="306" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Build plate (stress relieved with the part attached)</text>
<rect x="200" y="270" width="300" height="20" fill="none" stroke="#78909c" />
<line x1="220" y1="270" x2="220" y2="290" stroke="#78909c" />
<line x1="250" y1="270" x2="250" y2="290" stroke="#78909c" />
<line x1="280" y1="270" x2="280" y2="290" stroke="#78909c" />
<line x1="310" y1="270" x2="310" y2="290" stroke="#78909c" />
<line x1="340" y1="270" x2="340" y2="290" stroke="#78909c" />
<line x1="370" y1="270" x2="370" y2="290" stroke="#78909c" />
<line x1="400" y1="270" x2="400" y2="290" stroke="#78909c" />
<line x1="430" y1="270" x2="430" y2="290" stroke="#78909c" />
<line x1="460" y1="270" x2="460" y2="290" stroke="#78909c" />
<line x1="490" y1="270" x2="490" y2="290" stroke="#78909c" />
<rect x="200" y="140" width="300" height="130" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="260" y="185" width="180" height="32" fill="#e3f2fd" stroke="#1565c0" stroke-dasharray="6,4" />
<text x="350" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Internal channel (not tool-reachable)</text>
<text x="350" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Part body with supports below (removed after cut-off)</text>
<rect x="225" y="124" width="50" height="16" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<rect x="425" y="124" width="50" height="16" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="350" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">A: primary pads (3 non-collinear points)</text>
<rect x="500" y="160" width="30" height="40" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="540" y="176" font-family="sans-serif" font-size="12" fill="#222222">B: secondary</text>
<text x="540" y="192" font-family="sans-serif" font-size="12" fill="#222222">(2 points)</text>
<rect x="170" y="195" width="30" height="30" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="162" y="206" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">C: tertiary</text>
<text x="162" y="222" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">(1 point)</text>
<rect x="500" y="236" width="50" height="22" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<text x="558" y="251" font-family="sans-serif" font-size="12" fill="#222222">Clamp tab</text>
<circle cx="150" cy="283" r="7" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="138" y="262" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">Fiducial</text>
<text x="138" y="276" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">sphere</text>
<line x1="675" y1="290" x2="675" y2="150" stroke="#222222" stroke-width="2" marker-end="url(#arrow)" />
<text x="675" y="140" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">Build +Z</text>
<text x="350" y="366" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Machine datums A, B, C and measure fiducials while the part is still on the plate; cut off afterward.</text>
</svg>

### Datum Lifecycle Across the Process Chain

The reference passes through several states, and the critical transfers are marked below:

- **D0:** the build coordinate system and plate, tied to the machine frame. Standards such as ISO/ASTM 52921 define AM machine coordinate systems and part orientation conventions.
- **D1:** as-built surfaces (rough, with stock). This state is measured, not trusted.
- **D2:** machined datum features (flat pads, reamed holes). This state is trusted and becomes the manufacturing datum.
- **D3:** final functional datums and features, machined relative to D2.

The **D1 to D2 step (datum establishment)** and the **D2 to D3 step (machining relative to datums)** are the two transfers that most affect final accuracy.

```mermaid
flowchart TD
    A["D0: Build coordinate system, plate and machine frame"] --> B["Add datum features and fiducials to preform CAD, with extra stock"]
    B --> C["AM build on plate"]
    C --> D["Stress relief on plate"]
    D --> E["Scan or probe as-built part, align to CAD for stock margin"]
    E --> F["Op 10: machine datum features A, B, C while on plate"]
    F --> G["Cut off plate, remove supports"]
    G --> H{"HIP or heat treatment required?"}
    H -->|Yes| I["Heat treat, then re-measure datum features"]
    H -->|No| J["Op 20: re-fixture on machined datums"]
    I --> J
    J --> K["Machine remaining functional surfaces"]
    K --> L["CMM inspection against functional datum reference frame"]
```

### Plate-On versus Plate-Off Machining

| Aspect | Plate-on first operation | Cut off first |
| --- | --- | --- |
| Datum reference | Plate is mounted to a repeatable zero-point interface, so the part is already registered | Part must be re-registered from scratch |
| Distortion risk | Low while attached; the plate restrains the part | High; stress release can warp the part before datums exist |
| Accessible faces | Top and sides, not the plate-side face | All faces, but only after separation |
| Typical use | Machine datum pads, holes, and fiducials first | Small or low-stress parts, or parts with stress relief already done and generous allowance |

**Recommended default:** stress relieve on the plate, mount the plate on a zero-point interface, machine the datum features and as many accessible faces as practical, then cut off. Plate-side faces are finished in a second setup that locates from the datum features machined in the first.

### Error Budget for Datum Transfer

For a chain of $n$ independent setup or transfer errors $\varepsilon_j$:

$$\varepsilon_{total}^{worst} = \sum_{j=1}^{n}|\varepsilon_j|, \qquad \varepsilon_{total}^{RSS} = \sqrt{\sum_{j=1}^{n}\varepsilon_j^2}$$

Worst-case stacking is conservative. The root-sum-square (RSS) form assumes independent random errors. [Inference] Fixturing errors of AM parts are often not fully independent, because distortion and thermal effects are correlated across steps, so RSS may under-predict; validate with measurement.

Illustrative budget (magnitudes are examples, not data for any specific machine or alloy):

| Contributor | Illustrative magnitude (mm) |
| --- | --- |
| Zero-point pallet re-clamp repeatability | 0.005 |
| Probing or fiducial localization | 0.005 |
| Datum feature machining accuracy | 0.010 |
| Scan-to-CAD alignment residual | 0.030 |
| Residual-stress release movement | 0.050 |
| **RSS total** | **about 0.060** |

The budget is dominated by alignment and stress-release terms, not by pallet repeatability. Spending effort on a higher-precision clamping interface does little unless the larger terms are reduced first. Fewer setups, stress relief before cut-off, and machining datum features after stress release address the dominant terms.

### Fixturing Methods

| Method | How it holds | Strengths | Limits for AM parts |
| --- | --- | --- | --- |
| Zero-point pallet on build plate | Plate bolted or pinned to a repeatable interface | Fast, repeatable re-registration (repeatability typically a few micrometers [Unverified: system-specific]) | Only accessible faces can be machined |
| Vise with soft jaws | Friction between jaws and machined faces | Flexible, low cost | High clamp force can distort thin walls; as-built faces grip poorly |
| Conformal or printed fixture | Cradle shaped to the machined datum surfaces | Distributes load; good for freeform parts | CAD-based nests may not fit as-built geometry; polymer fixtures can creep |
| Vacuum | Atmospheric pressure on a sealing face | Even, low-distortion holding for flat parts | Needs a flat sealing surface; rough or porous surfaces leak |
| Magnetic | Magnetic field | Unobstructed top face | Only ferromagnetic materials (martensitic and precipitation-hardening steels, not austenitic 316L, titanium, aluminum, or nickel alloys) |
| Expanding mandrel or dowel locating | Radial expansion in a machined bore | Excellent concentricity | Requires a machined bore datum first |
| Low-melt alloy or potting | Encapsulates the part in a solid that is later removed | Supports thin walls, lattices, and freeform parts | Thermal expansion and cure shrinkage; contamination and removal steps (bismuth-based alloys typically melt below about 100 °C [Unverified: grade-specific]) |
| Sacrificial clamping tabs | Clamp bears on added stock | Protects functional surfaces | Adds material and a removal step |
| Retained supports as work-holding | Leave support stubs or a base web | No extra clamp feature | Stubs deviate; datum stays on rough geometry |

```mermaid
flowchart TD
    S["Part ready for work-holding"] --> Q1{"Machined datum surfaces available?"}
    Q1 -->|No| R1["Keep part on build plate, or locate on as-built surfaces with point locators"]
    Q1 -->|Yes| Q2{"Thin walls or lattice regions at clamp sites?"}
    Q2 -->|Yes| R2["Clamp on sacrificial tabs, or use potting, conformal support, or low clamp force"]
    Q2 -->|No| Q3{"Ferromagnetic material and a flat face?"}
    Q3 -->|Yes| R3["Consider magnetic work-holding or a vise"]
    Q3 -->|No| R4["Vise with soft jaws, zero-point plate, or vacuum on a machined sealing face"]
```

### Fixture Design Principles for Rough and Compliant Parts

1. **Locate first, clamp second.** Locators fix position; clamps only hold the part against them. Clamps should push the part toward the locators, not away.
2. **Constrain deterministically.** Use exactly six constraints (3-2-1). Extra supports force the part to conform and distort.
3. **Direct cutting forces into locators.** The dominant cutting force should press the part against a rigid locator, not rely on friction from clamps.
4. **Clamp over stiff, supported regions.** Place clamps over ribs, bosses, or tabs directly backed by a locator, so clamp force does not bend an unsupported span.
5. **Never clamp on functional finished surfaces.** Use sacrificial tabs or pads.
6. **Match locator to surface.** Point locators for as-built surfaces, flat pads for machined surfaces.
7. **Provide chip and coolant clearance.** AM geometries with internal cavities trap chips and powder residue.
8. **Control clamp sequence.** Tighten clamps in a defined order and torque, and release and re-clamp lightly before finish passes, so clamp-induced distortion does not spring back after unclamping.
9. **Design for repeat setups.** Use dowel pins or a locating nest so re-fixturing returns the part to the same position.

### Clamp Force and Part Deformation

#### Required clamping force

When friction alone holds the part against a cutting force $F_{cut}$ (the component along the direction of possible slip), the condition is:

$$\sum_i \mu_i N_i \ge S_f\,F_{cut}$$

where $\mu_i$ is the friction coefficient at contact $i$, $N_i$ is the normal clamp force at that contact, and $S_f$ is a safety factor (commonly 2 to 3 by rule of thumb). For a vise with two equal contact faces:

$$N \ge \frac{S_f\,F_{cut}}{2\mu}$$

Friction coefficients between soft jaws and metals vary widely with surface condition, so measure or conservatively assume them. Positive stops that take the cutting force directly are preferable to friction wherever geometry allows.

#### Thin-wall deflection under load

Treating a thin wall as a cantilever of height $L$, width $b$, and thickness $t$, loaded by a force $F$ at the tip:

$$I = \frac{b\,t^3}{12}, \qquad \delta = \frac{F\,L^3}{3\,E\,I}$$

This is a static, small-deflection estimate. It ignores chatter, damping, and local stiffening by fillets, so treat it as a first screen.

```python
def clamp_force(f_cut, mu, safety, faces=2):
    """Normal force per jaw (N) so friction on all faces resists f_cut."""
    return safety * f_cut / (faces * mu)

def cantilever_deflection(force, length, width, thickness, e_mpa):
    """Tip deflection (mm). Units: N, mm, MPa (N/mm^2)."""
    i = width * thickness**3 / 12.0
    delta = force * length**3 / (3.0 * e_mpa * i)
    return i, delta

n = clamp_force(f_cut=150.0, mu=0.25, safety=2.5)
i, delta = cantilever_deflection(force=20.0, length=20.0, width=30.0,
                                 thickness=1.5, e_mpa=114000.0)

print(f"Required clamp force per jaw: {n:.0f} N")
print(f"Second moment of area I: {i:.4f} mm^4")
print(f"Tip deflection: {delta:.4f} mm")
```

**Output** (floating-point formatting may vary slightly by platform):

```plaintext
Required clamp force per jaw: 750 N
Second moment of area I: 8.4375 mm^4
Tip deflection: 0.0554 mm
```

A deflection of about 0.055 mm under a 20 N load already consumes a large share of a typical finishing tolerance. Thin features need added stiffeners, support from a conformal fixture, or lighter cuts.

### Scan-Based and Probe-Based Datum Transfer

When as-built surfaces cannot serve as datums, the datum is transferred by *measurement*: the machine or a scanner measures a set of reference points and a rigid transform is computed that maps the part's nominal coordinates to its actual position.

#### Methods

| Method | Principle | Typical use |
| --- | --- | --- |
| Probe fiducial spheres or holes | Touch-probe several points on each sphere or bore, compute centers, derive the WCS | In-machine datum setup on machined features |
| Structured-light scan to CAD | Optical scan registered to the nominal model by best-fit or datum-based alignment | Pre-machining stock verification on the as-built part |
| CT scan to CAD | X-ray volume reconstruction, which reveals internal features | Aligning to internal channels; wall-thickness assurance |
| Reference point system (RPS) alignment | A small set of defined points fixes all six DOF | Repeatable alignment between measurement and fixture |

#### Alignment objectives

Different objectives suit different purposes:

- **Best-fit alignment** minimizes overall deviation between scan and CAD. It does not honor the functional DRF.
- **Max-min stock alignment** maximizes the smallest remaining machining stock over all surfaces to be finished, so no surface is left uncleaned.
- **Datum-based alignment** reproduces the functional DRF from physical datum features, as an inspection routine would.

Use max-min stock alignment to choose the machining offset on the as-built part, and datum-based alignment for final inspection.

#### Rigid registration by the Kabsch method

Given paired nominal points $\mathbf{p}_i$ and measured points $\mathbf{q}_i$, the rotation $R$ and translation $\mathbf{t}$ that minimize $\sum\|R\mathbf{p}_i+\mathbf{t}-\mathbf{q}_i\|^2$ are found from the singular value decomposition (SVD) of the cross-covariance matrix of the centered points:

$$H = \sum_i (\mathbf{p}_i-\bar{\mathbf{p}})(\mathbf{q}_i-\bar{\mathbf{q}})^T = U\Sigma V^T$$



$$R = V\,\mathrm{diag}(1,1,d)\,U^T,\quad d=\mathrm{sign}\big(\det(VU^T)\big),\quad \mathbf{t}=\bar{\mathbf{q}}-R\bar{\mathbf{p}}$$

```python
import numpy as np

def kabsch(P, Q):
    """Rigid transform (R, t) minimizing ||R p + t - q|| over paired points."""
    p_bar, q_bar = P.mean(axis=0), Q.mean(axis=0)
    H = (P - p_bar).T @ (Q - q_bar)
    U, _, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))
    D = np.diag([1.0, 1.0, d])
    R = Vt.T @ D @ U.T
    t = q_bar - R @ p_bar
    return R, t

# Nominal fiducial positions in CAD (mm): non-coplanar, widely spread
P = np.array([[0, 0, 0], [100, 0, 0], [0, 60, 0],
              [0, 0, 40], [100, 60, 40]], dtype=float)

# Simulated "measured" positions: 2 deg rotation about Z plus a shift
theta = np.radians(2.0)
R_true = np.array([[np.cos(theta), -np.sin(theta), 0],
                   [np.sin(theta),  np.cos(theta), 0],
                   [0, 0, 1]])
t_true = np.array([0.30, -0.20, 0.10])
Q = P @ R_true.T + t_true

R, t = kabsch(P, Q)
angle = np.degrees(np.arctan2(R[1, 0], R[0, 0]))
fre = np.sqrt(np.mean(np.sum((P @ R.T + t - Q) ** 2, axis=1)))

print(f"Recovered rotation about Z: {angle:.4f} deg")
print(f"Recovered translation (mm): {t[0]:.3f}, {t[1]:.3f}, {t[2]:.3f}")
print(f"Fiducial registration error: {fre:.4f} mm")
```

**Output** (noise-free input, so the transform is recovered exactly; formatting may vary slightly by platform):

```plaintext
Recovered rotation about Z: 2.0000 deg
Recovered translation (mm): 0.300, -0.200, 0.100
Fiducial registration error: 0.0000 mm
```

The recovered $R$ and $\mathbf{t}$ are loaded into the controller as a work-offset correction. Many controllers support rotated work planes or dynamic work offsets for this, but the function names and syntax are vendor-specific, so consult the controller manual.

#### Registration accuracy at the target

The fiducial registration error (FRE) measures how well the *fiducials* agree after registration. It does not measure the error at the *feature being machined*, called the target registration error (TRE). For independent, isotropic, zero-mean fiducial localization error (FLE) and $N$ fiducials, a widely used approximation is:

$$TRE^2(\mathbf{r}) \approx \frac{FLE^2}{N}\left(1+\frac{1}{3}\sum_{k=1}^{3}\frac{d_k^2}{f_k^2}\right)$$

where $d_k$ is the distance of the target from the $k$-th principal axis of the fiducial configuration and $f_k$ is the RMS distance of the fiducials from that axis. This result was derived for image-guided surgery, but the statistics apply to any point-based rigid registration meeting those assumptions. Real fixtures may violate them.

Design consequences:

- Use more fiducials ($N$ up), since TRE falls roughly as $1/\sqrt{N}$.
- Spread fiducials around the target region so $d_k/f_k$ stays small.
- Place fiducials near the features being machined. TRE grows as the target moves outside the fiducial cluster.
- A low FRE does not guarantee a low TRE. Fiducials clustered in a corner can give a tiny FRE and a large TRE at the far side of the part.

### Effects of Heat Treatment and Stress Release

| Event | Effect on datums | Mitigation |
| --- | --- | --- |
| Stress relief on plate | Small movement; the plate restrains the part | Perform before cut-off and before final datum machining |
| Cut-off from plate | Release of residual stress; warping | Leave stock; re-measure; re-establish datums afterward |
| HIP or solution and aging treatment | Dimensional change that varies with alloy and geometry [Unverified: magnitude is part-specific] | Machine finishing datums after heat treatment, or re-measure datum features and update offsets |
| Roughing cuts | Material removal releases stress and unbalances the part | Rough symmetrically, leave finishing stock, release clamps, re-clamp lightly, then finish |
| Sintering (binder jetting, metal extrusion) | Global shrinkage and possible sag on supports | Scale the preform; support on ceramic setters; establish datums after sintering |

A **semi-finish then re-datum** sequence is common: machine rough datum features before heat treatment (with extra stock), heat treat, then re-machine fresh datum features from the heat-treated state for the finishing operations.

### Process-Specific Notes

| Process | Datum and fixturing notes |
| --- | --- |
| Laser powder bed fusion | Part rides on a build plate; use plate-on datum machining and wire EDM cut-off; build fiducials and datum pads into the preform |
| Electron beam melting | Elevated bed temperature typically gives lower residual stress, so release distortion is generally smaller; the part sits in a partially sintered powder cake that is removed before fixturing |
| Directed energy deposition and WAAM | Large parts on thick substrates; substrate may be clamped as the fixture or retained as part of the component; for repair, scan the worn component and align the deposition path to its actual geometry |
| Binder jetting and metal material extrusion | Green parts are fragile; datums are established after sintering; scale CAD for shrinkage; apply allowance on the sintered geometry |
| Polymer powder bed fusion and extrusion | Low stiffness, creep, and heat sensitivity; use vacuum or conformal soft jaws with very low clamp force |
| Hybrid additive-subtractive machine | AM and CNC share one machine frame, so the datum remains in the machine and no transfer between systems occurs; mid-build machining of datum features can reference later layers [Inference: benefit depends on machine and process stability] |

### Worked Sequence: L-PBF Titanium Bracket

| Op | Setup and work-holding | Datum used | What is done |
| --- | --- | --- | --- |
| 05 | Furnace, part on plate | None | Stress relief |
| 10 | Plate on zero-point pallet in a 5-axis mill | Fiducial spheres (probed), plate interface | Machine primary pads A, reamed holes B and a stop C; probe results update the work offset |
| 20 | Wire EDM | Plate | Cut off with offset above the plate surface |
| 30 | Furnace or HIP vessel | None | Heat treatment or HIP |
| 40 | Vacuum or clamp on pads A with dowel pins in B | A, B, C | Re-measure datum features; finish base face and bores |
| 50 | Flip; locate on the finished base and pinned holes | Machined base, pin holes | Finish top features; remove clamping tabs last |
| 60 | CMM | Functional DRF | Inspect functional features against the drawing |

Operation 10 must machine datum features to final size while the part is rigidly held by the plate, so subsequent setups can locate from clean, flat references. Tabs are removed only in the last machining operation, because removing them earlier would delete the reference.

### Verification

- **After each setup:** probe or measure the datum features and compare them with the previous setup to detect datum shift.
- **Before finishing:** confirm remaining stock on all functional surfaces is above the minimum margin.
- **Final inspection:** use a coordinate measuring machine (CMM) aligned to the functional DRF, not to the manufacturing datums.
- **Process capability:** track setup-to-setup datum shift over repeated builds to determine the real transfer error instead of relying on assumed values.
- **Internal features:** use CT to confirm wall thickness and channel position relative to machined datums.

### Common Failure Modes

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Datum drift after plate removal | Stress relief performed after cut-off, or datums machined before release | Stress relieve on plate; re-establish datums after release |
| Un-cleaned as-built surface after machining | Part located by as-built contact; allowance and registration did not cover local deviation | Scan before machining; max-min stock alignment; machined datum pads |
| Feature position error at far end of part | Datum pads clustered; small span amplifies angular error | Spread pads to part extremes |
| Low FRE but part out of position | Fiducials clustered or coplanar; high TRE at target | More fiducials, non-coplanar and surrounding the target |
| Thin-wall deflection or chatter | Insufficient support or excessive clamp force | Sacrificial stiffeners; conformal support; split rough and finish passes |
| Part springs after unclamping | Clamp-induced distortion locked into the finish cut | Release and re-clamp lightly before finish pass |
| Lost datum | Sacrificial datum feature removed before later operations | Machine permanent datum features early; remove tabs last |
| Vacuum or magnetic hold fails | Rough or porous surface, or non-ferromagnetic material | Machine a flat sealing face, or change method |
| Over-constrained fixture | More than six locators or redundant supports | Reduce to 3-2-1; add compliance where extra support is needed |

**Key Points**

- Datum transfer carries a reference through the AM chain: build, stress relief, cut-off, heat treatment, machining, and inspection. Every re-fixturing adds error, so minimize the number of setups.
- As-built surfaces are poor datums. Add sacrificial datum features (oversized pads, undersized holes, fiducial spheres, clamping tabs) and machine them first, preferably while the part is still on the build plate.
- Use the 3-2-1 principle with widely spread locators. Orientation error scales as $\theta \approx \sqrt{2}\,\delta/L$, so span matters.
- Budget transfer errors by RSS or worst-case stacking. The dominant terms are usually alignment and stress-release movement, not clamp repeatability.
- Match the fixturing method to the part: zero-point pallets for plate-on work, conformal or potted support for fragile geometry, and sacrificial tabs to protect functional surfaces.
- Check clamp force and wall deflection. Low clamp force with positive stops protects thin walls.
- Scan or probe registration needs well-distributed, non-coplanar fiducials. Low FRE does not guarantee low TRE.
- Re-establish datums after heat treatment, HIP, or sintering, and use persistent datum features so later operations keep a reference.

**Related Topics**

- Near net shape strategy and machining allowance sizing
- Geometric dimensioning and tolerancing for additive parts
- Residual stress and inherent-strain distortion simulation
- Adaptive machining and in-process probing
- Structured-light and CT inspection for as-built geometry
- Design of additively manufactured fixtures and soft jaws
- Hybrid additive-subtractive machine setup and calibration
- Sintering shrinkage compensation for binder jetting and metal extrusion
- Tolerance stack-up analysis across multi-step process chains