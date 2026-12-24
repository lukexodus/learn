## Fiber Path Planning and Load Aligned Reinforcement


### Overview and Scope

Continuous fiber additive manufacturing (AM) places an uninterrupted fiber tow (a bundle of thousands of fine filaments) along a programmed path inside a polymer matrix. A fiber carries load efficiently only along its own axis, so the **direction of every fiber path** largely determines how much stiffness and strength a printed part actually delivers. **Fiber path planning** is the process of choosing and generating those paths. **Load-aligned reinforcement** is the design principle that fibers should follow the directions along which loads flow through the part.

Path planning sits between structural analysis and machine instructions. It takes a geometry and a set of loads, determines where and in which direction fiber should go, converts that direction field into continuous, manufacturable curves, and emits toolpaths with fiber feed and cut commands. The task is constrained by hardware: a tow has finite width, cannot bend arbitrarily tightly, must be cut and re-anchored whenever a path ends, and has to be spaced to avoid gaps and overlaps.

This topic covers:

- Why direction matters (anisotropy).
- How to extract load directions from stress analysis.
- Methods that convert direction fields into fiber paths.
- Manufacturing constraints on those paths.
- Design patterns for common load cases.
- Optimization formulations, hybrid strategies, verification, and a worked numerical example.

### Why Load Alignment Matters

A unidirectional ply is strongly anisotropic. Its stiffness at an angle $\theta$ to the fibers follows:

$$\frac{1}{E_x(\theta)} = \frac{\cos^4\theta}{E_1} + \left(\frac{1}{G_{12}} - \frac{2\nu_{12}}{E_1}\right)\sin^2\theta\cos^2\theta + \frac{\sin^4\theta}{E_2}$$

with longitudinal modulus $E_1$, transverse modulus $E_2$, shear modulus $G_{12}$, and Poisson's ratio $\nu_{12}$. For a printed carbon fiber ply with $E_1 = 80$ GPa, $E_2 = 5$ GPa, $G_{12} = 1.4$ GPa (illustrative), a misalignment of only 5° already costs about 30 percent of the stiffness, and 10° costs about 60 percent. Strength is even more sensitive to misalignment than stiffness. Fibers that do not follow the load path contribute little, while the same fiber, correctly placed, can carry many times the load of the matrix.

**Consequences for design**

- Fiber volume is limited, so every fiber should be placed where it carries load.
- Uniform, quasi-isotropic fills (for example 0°/90°/±45° rasters) are robust but waste fiber compared with load-aligned designs.
- Straight, unidirectional reinforcement can be strong in one direction but poor around holes, corners, and load changes.

### Load Path Fundamentals

#### Principal Stresses and Directions

At a point with plane stress components $\sigma_x$, $\sigma_y$, and $\tau_{xy}$, the principal stresses are:

$$\sigma_{1,2} = \frac{\sigma_x+\sigma_y}{2} \pm \sqrt{\left(\frac{\sigma_x-\sigma_y}{2}\right)^2 + \tau_{xy}^2}$$

and the direction of the major principal stress $\sigma_1$ makes an angle with the $x$ axis of:

$$\theta_p = \tfrac{1}{2}\,\mathrm{atan2}\left(2\tau_{xy},\ \sigma_x - \sigma_y\right)$$

The principal directions are those of pure tension and compression with no shear, which makes them natural fiber directions for tension-dominated regions.

#### Stress Trajectories

Connecting principal directions point to point gives **stress trajectories** (also called isostatics). A fiber path that follows a major principal stress trajectory is aligned with the tensile load flow. Mathematically, a trajectory is a curve $\mathbf{x}(s)$ parameterized by arc length $s$ satisfying:

$$\frac{d\mathbf{x}}{ds} = \mathbf{v}(\mathbf{x}),\qquad \mathbf{v} = (\cos\theta_p,\ \sin\theta_p)$$

The two families of trajectories (tension and compression) are orthogonal. Because an orientation has no sign, tracing must keep the heading continuous, so the sign is chosen to maintain a positive dot product with the previous heading.

#### Optimal Orientation for Stiffness

A classical result in optimal design with orthotropic material is that, for a single load case and a minimum-compliance objective, the optimal material axes coincide with the principal stress (and principal strain) directions. With multiple load cases the optimum is a compromise, because different load cases have different principal directions. Strength-based design adds failure criteria, and compression-dominated regions need different treatment (fibers resist compression poorly through buckling and microbuckling, so matrix and geometry matter more).

The key practical point is that the stress field depends on the stiffness field. An orientation chosen from an isotropic analysis changes the stress distribution once the part becomes orthotropic, so the process is iterative.

### Orientation Field Generation Methods

| Method | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Principal-stress direction from isotropic FEA | Run FEA with isotropic material and use $\theta_p$ as the fiber angle | Fast, intuitive, good starting point | Ignores stiffness change due to anisotropy, single load case |
| Iterative principal-direction update | Repeat FEA with updated orthotropic orientation until the field converges | Closer to optimal for single load case | May converge to local optima, noisy fields |
| Continuous fiber angle optimization (CFAO) | Treat the angle at each element as a design variable and minimize compliance | Systematic, handles multiple load cases | Non-convex, mesh dependent, needs smoothing |
| Discrete material optimization (DMO) | Choose among a discrete set of angles per element | Matches manufacturing angle sets | Many variables, combinatorial |
| Topology and fiber angle co-optimization | Optimize material layout and fiber direction together | Best use of material and fiber | Complex, orientation fields can be non-manufacturable |
| Lamination-parameter or free material optimization | Optimize stiffness tensor variables and map to laminates later | Convex or well-behaved formulations | Realization step may be lossy |
| Heuristic patterns | Contour-parallel, ring-around-hole, load-direction rasters | Simple and robust | Not optimal for complex fields |

**Compliance formulation.** Minimizing compliance $C = \mathbf{F}^T\mathbf{u}$ subject to equilibrium $\mathbf{K}(\boldsymbol\theta)\mathbf{u} = \mathbf{F}$ gives sensitivities with respect to element fiber angle $\theta_e$:

$$\frac{\partial C}{\partial \theta_e} = -\mathbf{u}_e^{T}\,\frac{\partial \mathbf{K}_e}{\partial \theta_e}\,\mathbf{u}_e$$

These feed gradient-based updates. Strength-based objectives use a failure index such as the Tsai–Wu criterion:

$$F_1\sigma_1 + F_2\sigma_2 + F_{11}\sigma_1^2 + F_{22}\sigma_2^2 + F_{66}\tau_{12}^2 + 2F_{12}\sigma_1\sigma_2 \ge 1 \Rightarrow \text{failure}$$

where $\sigma_1$, $\sigma_2$, and $\tau_{12}$ are ply-axis stresses and the $F$ terms are strength-derived coefficients. [Inference: stiffness-optimal and strength-optimal fiber fields are generally not identical.]

### From Orientation Field to Fiber Paths

An orientation field gives a direction at each point. A printer needs a finite set of continuous curves with controlled spacing.

#### Streamline Tracing

Integrate $d\mathbf{x}/ds = \mathbf{v}(\mathbf{x})$ from seed points using Euler, midpoint, or Runge–Kutta steps. Evenly spaced streamline algorithms (such as the Jobard–Lefer approach) seed new lines at a separation distance from existing ones and stop lines that approach another line too closely. This keeps spacing near a target and avoids collisions. Common issues:

- **Spacing drift:** streamlines converge or diverge where the field does, creating gaps and overlaps.
- **Singularities:** points where the direction is undefined (for example where the principal stresses are equal) make streamlines ill-defined.
- **Termination:** lines must end at boundaries or when spacing criteria are violated, which creates fiber ends that must be cut or hidden.

#### Stream Function (Level-Set) Method

Represent fiber paths as contour lines of a scalar field $\phi(\mathbf{x})$ chosen so that its gradient is perpendicular to the desired direction:

$$\nabla\phi \cdot \mathbf{v} = 0$$

Fibers are the contours $\phi = c_i$ for equally spaced values $c_i$. The local spacing between neighboring contours is approximately:

$$s \approx \frac{\Delta\phi}{|\nabla\phi|}$$

so spacing is controlled through the gradient magnitude. This yields smooth, non-crossing, evenly spaced paths and is well suited to optimization, because $\phi$ can be a design variable with smoothness and spacing constraints. [Inference: the approach struggles with topology changes and with closed loops that need seeding.]

#### Contour-Parallel and Offset Paths

Offsetting the part boundary inward produces fiber rings that follow the outline, which reinforces edges and holes and is simple and robust. Rings follow the geometry, not the stress field, so they are a good match only where load flows along the boundary (for example around holes, as discussed below).

#### Path Connectivity

Each separate fiber segment needs an anchor and a cut, which adds fiber ends (stress concentrators) and print time. Reducing cuts is a graph problem: connect segments into long continuous paths where fibers travel along the part, through "turnarounds" or over regions where they do not carry load. Formulations resemble Eulerian-path or traveling-salesman variants with curvature constraints. Cut-free paths are best structurally, but they impose geometric constraints on the layout.

### Manufacturing Constraints

#### Curvature (Minimum Radius)

Path curvature is the rate of change of heading $\psi$ with arc length:

$$\kappa = \left|\frac{d\psi}{ds}\right| \le \frac{1}{R_{min}}$$

A tow of width $w$ steered in-plane has edge fibers whose path length differs from the centerline by $\pm w\kappa/2$ per unit length, so if filaments cannot slip, the edge strain is approximately:

$$\varepsilon_{edge} \approx \frac{w\,\kappa}{2}$$

This gives the conservative bound $R_{min} \ge w/(2\varepsilon_{allow})$. In practice filaments slide while the matrix is molten or uncured, so achievable radii are smaller, but wrinkling, gaps, fiber breakage, and bunching still appear when the radius is too tight. [Unverified: practical minimum radii depend strongly on tow size, tension, matrix state, and machine.] Out-of-plane bending of a consolidated bead of thickness $t$ is limited by $\varepsilon = t/(2R)$.

#### Spacing, Coverage, and Fiber Volume Fraction

For a tow of cross-sectional fiber area $A_{tow}$ placed at line spacing $s$ and layer height $h$, the local fiber volume fraction is approximately:

$$V_f = \frac{A_{tow}}{s\,h}$$

If spacing exceeds the bead width, gaps (matrix-rich or void regions) appear. If spacing is smaller, beads overlap and thickness builds up. Spacing must therefore be matched to the as-deposited bead width, and variable spacing in curved paths requires compensating feed or height.

#### Fiber Ends, Cuts, and Anchoring

Every cut creates a fiber end. Ends concentrate stress and need adjacent matrix or overlapping fibers for load transfer. Fibers must be anchored at starts, and the cutter position relative to the nozzle tip means a fiber cannot be placed exactly to the end of a path. Path planners therefore include look-ahead for cut timing and ensure that ends fall in low-stress regions.

#### Crossings and Layer Build-Up

Crossing fibers create local thickness bumps and voids. Planners place crossing fibers in different layers, or avoid crossings by design, and compensate layer heights where crossings occur.

#### Collisions and Reach

The head, fiber guide, and cutter have finite size, so tight pockets, narrow features, and steep walls may be inaccessible. Multi-axis motion needs collision checking with the printed part.

### Planar, 2.5D, and Multi-Axis Paths

- **Planar (2.5D) paths:** fibers lie in flat layers, with direction varying in plane. This matches most extrusion-based systems.
- **Layer-to-layer variation:** different layers have different fiber directions, giving laminate-like behavior (for example, 0°, 90°, ±45° sequences). Symmetric stacking avoids bending-extension coupling and warpage.
- **Non-planar and multi-axis paths:** a robotic arm or tilting head orients the nozzle normal to a curved surface and places fibers on conformal layers. This lets fibers follow load paths on curved shells and reduces the staircase effect.
- **Geodesic paths on surfaces:** a geodesic has zero geodesic curvature, meaning the fiber needs no in-surface steering, so it tends to lie flat without wrinkling or edge strain. Paths with large geodesic curvature $\kappa_g$ face the same limit as in-plane steering. The normal curvature $\kappa_n$ relates to bending out of the surface.

### Design Patterns for Load-Aligned Reinforcement

| Load case | Reinforcement strategy | Reasoning |
| --- | --- | --- |
| Uniaxial tension | Fibers along the load direction, continuous through grips and joints | Fibers carry the tension directly |
| Bending | Fiber concentrated in outer layers (top and bottom), aligned along the span | Bending stiffness grows with distance from the neutral axis |
| Torsion or shear | Fibers at ±45° to the axis (in thin walls) | Principal stresses in pure shear lie at ±45° |
| Closed-end pressure vessel or tube | Helical fibers at about 54.7° to the axis plus hoop layers | Hoop stress is twice axial stress, so $\tan^2\theta = \sigma_h/\sigma_a = 2$ |
| Holes and notches | Fiber rings around the hole plus load-direction fibers flowing around it | Avoids cutting fibers at the stress concentration, and fibers follow stress trajectories |
| Bolted or pinned joints | Quasi-isotropic layers and fiber rings around holes, extra bearing area | Bearing, shear-out, and net-section failures need multi-directional fiber |
| Plates with in-plane loads | Principal stress trajectories | Aligns fiber with local load flow |
| Lattices and trusses | Fiber along each strut, continuous through nodes where possible | Struts are axial members |
| Ribbed or stiffened structures | Fiber in ribs and flanges along their length | Ribs act as beams |

#### Holes

For an infinite orthotropic plate under uniaxial load along the fiber direction (axis 1), the stress concentration factor at a circular hole is:

$$K_t = 1 + \sqrt{2\left(\sqrt{\frac{E_1}{E_2}} - \nu_{12}\right) + \frac{E_1}{G_{12}}}$$

For the illustrative ply above, this gives about 9, compared with about 3 for isotropic or quasi-isotropic material. This is the quantitative reason that simply laying unidirectional fibers across a hole is poor design. Fibers are cut by the hole, the surrounding material is highly stress-concentrated, and matrix-dominated failure initiates at the edge. Better strategies place fibers in rings around the hole and along stress trajectories that flow around it, and use quasi-isotropic layers near the hole.

#### Bending

Moving the reinforcement from the center to the outer faces increases bending stiffness dramatically. For a rectangular section of width $b$ and height $H$ with composite skins of thickness $t$ and modulus $E_c$ over a matrix core of modulus $E_m$:

$$EI = E_c\,\frac{b\left[H^3 - (H-2t)^3\right]}{12} + E_m\,\frac{b\,(H-2t)^3}{12}$$

Placing the same amount of fiber in a central layer instead of the skins yields a much lower $EI$, as shown in the example below.

### Hybrid Strategies

Continuous fiber is expensive in time and material, so many designs reinforce only critical regions:

- **Continuous fiber in load paths, short-fiber or neat polymer elsewhere.** The matrix region provides geometry and transfers load into fibers.
- **Fiber tapers and ply drops.** Gradual termination of fibers, with staggered ends, avoids abrupt stiffness changes and stress concentration. Ends are placed in low-stress regions and overlapped with neighbors.
- **Fiber-free zones for features.** Local matrix areas near holes, threads, and inserts allow machining or fastening.
- **Load introduction regions.** Where load enters the part (grips, joints), fibers need generous overlap length and lateral support so the matrix can transfer shear into them.

### Workflow

1. Define geometry, materials, loads, and boundary conditions.
2. Run baseline structural analysis (often isotropic).
3. Compute the orientation field (principal directions, optimization, or heuristics).
4. Generate paths (streamlines, stream function contours, offsets) with target spacing.
5. Apply manufacturing constraints (curvature, spacing, cut locations, crossing handling).
6. Update the structural model with the as-planned orientation, and iterate if needed.
7. Slice into layers and generate machine code with feed, tension, temperature, and cut commands.
8. Simulate the toolpath (collision, feed synchronization, timing).
9. Print, inspect, and test, and feed results back into the model.

```mermaid
flowchart TD
    A["Geometry, materials, loads"] --> B["Baseline structural analysis"]
    B --> C["Orientation field: principal directions or optimization"]
    C --> D["Path generation: streamlines, stream function, offsets"]
    D --> E{"Constraints satisfied: curvature, spacing, cuts, crossings?"}
    E -- "No" --> F["Adjust field, smooth, reseed or re-route"]
    F --> D
    E -- "Yes" --> G["Orthotropic re-analysis with as-planned fiber angles"]
    G --> H{"Converged and requirements met?"}
    H -- "No" --> C
    H -- "Yes" --> I["Slicing and machine code with fiber feed and cut commands"]
    I --> J["Toolpath simulation and collision check"]
    J --> K["Print"]
    K --> L["Inspect and test: CT, tensile, bending"]
    L --> M["Update models and parameters"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" role="img">
<title>Load-Aligned Fiber Paths Around a Hole (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Load-Aligned Fiber Paths Around a Hole (svg_diagram)</text>
<rect x="80" y="60" width="640" height="240" fill="#eef3f8" stroke="#2b6cb0" stroke-width="3" />
<g fill="none" stroke="#b7791f" stroke-width="3" stroke-linecap="round">
<path d="M 80 100 C 250 100 300 95 400 95 C 500 95 550 100 720 100" />
<path d="M 80 120 C 250 120 310 108 400 108 C 490 108 550 120 720 120" />
<path d="M 80 140 C 250 140 320 125 400 125 C 480 125 550 140 720 140" />
<path d="M 80 260 C 250 260 300 265 400 265 C 500 265 550 260 720 260" />
<path d="M 80 240 C 250 240 310 252 400 252 C 490 252 550 240 720 240" />
<path d="M 80 220 C 250 220 320 235 400 235 C 480 235 550 220 720 220" />
<circle cx="400" cy="180" r="50" />
<circle cx="400" cy="180" r="58" />
</g>
<circle cx="400" cy="180" r="40" fill="#ffffff" stroke="#2b6cb0" stroke-width="3" />
<line x1="80" y1="180" x2="355" y2="180" stroke="#999" stroke-width="2" stroke-dasharray="6 5" />
<line x1="445" y1="180" x2="720" y2="180" stroke="#999" stroke-width="2" stroke-dasharray="6 5" />
<line x1="30" y1="180" x2="76" y2="180" stroke="#444" stroke-width="3" marker-end="url(#a4)" />
<line x1="770" y1="180" x2="724" y2="180" stroke="#444" stroke-width="3" marker-end="url(#a4)" />
<text x="40" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">load</text>
<text x="760" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">load</text>
<text x="400" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Orange: fibers flowing around the hole and rings at the edge. Dashed gray: paths a hole would cut.</text>
</svg>

### Verification and Validation

- **As-planned analysis:** map the actual fiber paths to local orientations in the finite element model (element-by-element angle and fiber volume fraction) so predictions reflect the real layout.
- **Toolpath simulation:** check curvature, spacing, feed synchronization, cuts, and collisions before printing.
- **Coupon testing:** tensile (along and across fibers), flexural, shear (±45°), and open-hole tests to compare with predictions. Local reinforcement designs are validated on features (holes, joints), not just straight bars.
- **Full-field strain measurement:** digital image correlation reveals where strain concentrates and whether fibers carry load as planned.
- **Imaging:** micro-computed tomography reveals actual fiber alignment, waviness, gaps, voids, and cut ends.
- **Model updating:** adjust knockdown factors (alignment, void content, bond quality) from test data.

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Fiber wrinkling or buckling in curves | Radius too small, excess feed | Increase radius, add tension, smooth the path |
| Gaps between adjacent fibers | Spacing larger than bead width, diverging streamlines | Closer seeding, variable spacing control, filler paths |
| Overlaps and thickness bumps | Converging streamlines, crossings | Terminate converging lines, offset layers |
| Fiber ends at high stress | Poor cut placement | Move cuts to low-stress regions, stagger ends |
| Fiber misalignment | Path deviation, tow twist, calibration | Tension control, calibration, path smoothing |
| Pull-out at path start | Weak anchoring | Anchor passes, dwell, adhesion tuning |
| Delamination | Weak interlayer bond, high interlaminar stress | Layer sequencing, bonding parameters, matrix layers |
| Warpage | Asymmetric layup | Symmetric stacking, balanced fiber directions |
| Unreliable prediction | Idealized models | As-planned analysis, calibration with tests |

### Example

**Scenario:** quantify six path planning quantities for a printed carbon fiber part: (1) the hole stress concentration for aligned versus quasi-isotropic reinforcement, (2) stiffness lost to misalignment, (3) the bending benefit of fiber in the skins, (4) the pressure vessel netting angle, (5) the effect of line spacing on fiber volume fraction, and (6) a principal-stress streamline passing over a 10 mm radius hole in a plate under uniaxial tension (Kirsch stress field, unit applied stress). All inputs are illustrative.

```python
import math

# 1) Stress concentration at a circular hole: unidirectional vs quasi-isotropic
E1, E2, G12, nu12 = 80.0, 5.0, 1.4, 0.332
Kt_ud = 1 + math.sqrt(2*(math.sqrt(E1/E2) - nu12) + E1/G12)
print(f"Kt (UD, load along fibers) = {Kt_ud:.2f}; Kt (isotropic / QI approx) = 3.00")

# 2) Stiffness retained versus fiber misalignment
def Ex(th_deg):
    t = math.radians(th_deg); c, s = math.cos(t), math.sin(t)
    inv = c**4/E1 + (1/G12 - 2*nu12/E1)*s*s*c*c + s**4/E2
    return 1/inv
for th in (0, 2, 5, 10, 15):
    print(f"misalignment {th:2d} deg: Ex = {Ex(th):5.1f} GPa ({Ex(th)/E1*100:5.1f}% of aligned)")

# 3) Beam bending: fiber in skins versus fiber in the center
b, H, t = 10.0, 10.0, 1.0           # mm
Ec, Em = 60e3, 2e3                  # N/mm^2
I_skin = b*(H**3 - (H-2*t)**3)/12
I_core = b*(H-2*t)**3/12
EI_skin = Ec*I_skin + Em*I_core
I_mid = b*(2*t)**3/12
I_out = b*(H**3 - (2*t)**3)/12
EI_mid = Ec*I_mid + Em*I_out
print(f"EI skins = {EI_skin:.3e} N.mm^2, EI center = {EI_mid:.3e} N.mm^2, ratio = {EI_skin/EI_mid:.1f}")

# 4) Netting angle for a closed-end pressure vessel
print(f"cylinder netting angle = {math.degrees(math.atan(math.sqrt(2))):.2f} deg from axis")

# 5) Line spacing and fiber volume fraction
A_tow, h = 0.03848, 0.125           # mm^2, mm
for s in (0.8, 0.9, 1.0):
    print(f"spacing {s:.1f} mm: Vf = {A_tow/(s*h):.3f}")

# 6) Principal-stress trajectory around a hole (Kirsch field, uniaxial load along x)
a, sig = 10.0, 1.0
def stress_cart(x, y):
    r = math.hypot(x, y); th = math.atan2(y, x)
    c2, s2 = math.cos(2*th), math.sin(2*th)
    A, B = (a/r)**2, (a/r)**4
    sr = 0.5*sig*(1-A) + 0.5*sig*(1-4*A+3*B)*c2
    st = 0.5*sig*(1+A) - 0.5*sig*(1+3*B)*c2
    trt = -0.5*sig*(1+2*A-3*B)*s2
    c, s = math.cos(th), math.sin(th)
    sx = sr*c*c + st*s*s - 2*trt*s*c
    sy = sr*s*s + st*c*c + 2*trt*s*c
    txy = (sr-st)*s*c + trt*(c*c-s*s)
    return sx, sy, txy
def p1_dir(x, y, prev):
    sx, sy, txy = stress_cart(x, y)
    al = 0.5*math.atan2(2*txy, sx-sy)
    d = (math.cos(al), math.sin(al))
    if d[0]*prev[0] + d[1]*prev[1] < 0:
        d = (-d[0], -d[1])
    return d
x, y = -4*a, 1.2*a
prev = (1.0, 0.0)
ds = 0.1
pts = [(x, y)]
heads = []
while x < 4*a and len(pts) < 5000:
    d1 = p1_dir(x, y, prev)
    xm, ym = x + 0.5*ds*d1[0], y + 0.5*ds*d1[1]
    d2 = p1_dir(xm, ym, d1)
    x, y = x + ds*d2[0], y + ds*d2[1]
    prev = d2
    heads.append(math.atan2(d2[1], d2[0]))
    pts.append((x, y))
    if math.hypot(x, y) < a:
        break
kmax = max(abs(heads[i+1]-heads[i])/ds for i in range(len(heads)-1))
length = ds*(len(pts)-1)
ymax = max(p[1] for p in pts)
ymin = min(p[1] for p in pts)
print(f"streamline length = {length:.1f} mm, peak y = {ymax:.2f} mm, min y = {ymin:.2f} mm")
print(f"max curvature = {kmax:.4f} 1/mm, min radius of curvature = {1/kmax:.1f} mm")
for deg in (0, 30, 60, 90):
    th = math.radians(deg); r = 1.5*a
    sx, sy, txy = stress_cart(r*math.cos(th), r*math.sin(th))
    al = 0.5*math.atan2(2*txy, sx-sy)
    s1 = 0.5*(sx+sy) + math.sqrt((0.5*(sx-sy))**2 + txy**2)
    print(f"r=1.5a, theta={deg:2d} deg: sigma1 = {s1:.3f} sigma, direction = {math.degrees(al):6.1f} deg")
```

**Output**

```plaintext
Kt (UD, load along fibers) = 9.03; Kt (isotropic / QI approx) = 3.00
misalignment  0 deg: Ex =  80.0 GPa (100.0% of aligned)
misalignment  2 deg: Ex =  75.0 GPa ( 93.8% of aligned)
misalignment  5 deg: Ex =  56.7 GPa ( 70.8% of aligned)
misalignment 10 deg: Ex =  30.7 GPa ( 38.4% of aligned)
misalignment 15 deg: Ex =  17.9 GPa ( 22.4% of aligned)
EI skins = 2.525e+07 N.mm^2, EI center = 2.053e+06 N.mm^2, ratio = 12.3
cylinder netting angle = 54.74 deg from axis
spacing 0.8 mm: Vf = 0.385
spacing 0.9 mm: Vf = 0.342
spacing 1.0 mm: Vf = 0.308
streamline length = 80.4 mm, peak y = 15.12 mm, min y = 12.00 mm
max curvature = 0.0152 1/mm, min radius of curvature = 65.9 mm
r=1.5a, theta= 0 deg: sigma1 = 0.185 sigma, direction =    0.0 deg
r=1.5a, theta=30 deg: sigma1 = 0.841 sigma, direction =  -17.4 deg
r=1.5a, theta=60 deg: sigma1 = 1.519...
```

**Interpretation**

- Unidirectional reinforcement loaded along the fibers has a hole stress concentration of about 9, three times the isotropic value of 3, which shows why fibers should flow around holes (rings plus stress trajectories) rather than be cut by them.
- A 5° misalignment retains only about 71 percent of the aligned stiffness, and 10° retains about 38 percent. Alignment tolerance matters.
- With the same amount of composite, placing it in the skins gives about 12 times the bending stiffness of a central layer.
- A closed-end cylinder needs helical fibers at about 54.7° from the axis (plus hoop reinforcement) to balance hoop and axial stress.
- Reducing line spacing from 1.0 to 0.8 mm raises local fiber volume fraction from about 0.31 to 0.38, as long as the bead width keeps up and no overlap occurs.
- The principal stress streamline starting 12 mm above the centerline rises to about 15 mm over the hole and returns, with a minimum radius of curvature of about 66 mm. That is well above typical steering limits (a few millimeters to tens of millimeters), so this path is manufacturable. Tighter paths near the hole edge would need curvature checks.

### Limitations and Open Challenges

- Stiffness-optimal, strength-optimal, and buckling-optimal fiber fields differ, and multiple load cases produce conflicting directions.
- Optimized orientation fields are often not directly manufacturable, because they contain singularities, high curvature, and fields that cannot be covered by evenly spaced non-crossing paths. Smoothing and constraint handling reduce optimality.
- Cuts, fiber ends, anchoring, and turnarounds add weak points and print time.
- As-printed properties depend on void content, bonding, and fiber waviness, so models need calibrated knockdown factors.
- Multi-axis planning needs collision handling and reliable feed control, and software maturity varies. [Inference: commercial tool support for fully automated load-aligned path generation remains limited and often requires custom scripting.]
- Matrix-dominated failure modes (interlaminar, compression, bearing) are not solved by fiber alignment alone.
- Published numbers and recommended parameters differ across machines and materials, so designs need physical validation.

**Key Points**

- Fiber efficiency depends on direction: small misalignments cause large stiffness and strength losses.
- Principal stress directions give natural fiber directions, and following stress trajectories places fiber along load flow. The stress field depends on the fiber layout, so the process is iterative.
- Orientation fields come from principal-stress directions, optimization (CFAO, DMO, topology and angle co-optimization), or design patterns.
- Fiber paths come from streamline tracing, stream-function contours, or offsets, and must satisfy curvature, spacing, cut, and crossing constraints.
- Standard patterns include axial fibers for tension, fibers in the outer layers for bending, ±45° for shear and torsion, approximately 54.7° plus hoop for pressure vessels, and rings around holes.
- Hybrid designs reinforce only critical regions and manage fiber ends and load introduction.
- Verification combines as-planned finite element analysis, toolpath simulation, testing, and imaging.

**Conclusion**

Fiber path planning turns continuous fiber printing from a way of adding fiber into a way of designing material layout. Because composite stiffness and strength depend so strongly on direction, the value of printed reinforcement is largely determined by how well paths follow load flow, and by how many of the manufacturing constraints (curvature, spacing, cuts, crossings) the plan can satisfy. A sound workflow couples structural analysis, orientation field generation, constrained path construction, and testing, and treats hybrid placement of continuous fiber in critical regions as the default strategy rather than the exception.

**Related Topics**

- Topology and fiber angle co-optimization
- Streamline generation and stream function methods
- Multi-axis and robotic fiber placement with non-planar layers
- Classical laminate theory and symmetric stacking
- Open-hole and bearing behavior of printed composites
- Fiber cutting, anchoring, and load introduction regions
- Toolpath simulation and process modeling for fiber placement
- Hybrid short fiber and continuous fiber part design