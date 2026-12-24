## Shape and Size Optimization


### Overview

Structural optimization is usually divided into three classes according to what the design variables control. **Topology optimization** decides where material exists, including how many holes or members there are. **Size optimization** adjusts dimensional quantities of a fixed layout, such as bar cross-sections, plate thicknesses, strut diameters, or wall thicknesses. **Shape optimization** moves the boundary of a fixed-topology design, for example the outline of a hole, the contour of a fillet, or the node positions of a truss, without adding or removing holes.

In additive manufacturing (AM) these classes are normally combined. Topology optimization finds a load-carrying layout. Shape optimization smooths and tunes that layout, for example to reduce stress concentrations at junctions or to make surfaces self-supporting. Size optimization sets final member thicknesses, lattice strut diameters, and wall thicknesses within printable limits. Shape and size optimization also stand on their own for parametric parts (brackets, heat-exchanger channels, lattice unit cells, airfoil-like profiles) where the layout is already known.

The common thread is a **parametrized design**. The geometry is described by a modest number of variables $\mathbf{x}$, and an optimizer changes those variables to improve a response computed by simulation.

### Taxonomy of Structural Optimization

| Aspect | Size | Shape | Topology |
| --- | --- | --- | --- |
| What changes | Dimensions (area, thickness, diameter, radius) | Boundary position or node coordinates | Material distribution and connectivity |
| Layout / connectivity | Fixed | Fixed | Free to change |
| Typical variables | 10 to a few hundred | Tens to thousands (control points, mesh nodes) | Thousands to millions (element densities) |
| Typical formulation | Nonlinear program with bounds | Nonlinear program with mesh or CAD parametrization | Density, level-set, or evolutionary |
| Typical sensitivity method | Analytic or adjoint | Adjoint or shape derivative | Adjoint |
| Main difficulty | Discrete catalogs, buckling and stress constraints | Mesh distortion, parametrization quality | Interpretation and reconstruction |
| Role in AM workflow | Final dimensioning, lattice grading, wall thickness | Fillet/hole/surface tuning, distortion compensation, overhang control | Concept layout |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img">
<title>Size, Shape, and Topology Design Changes (svg_diagram)</title>
<rect x="0" y="0" width="760" height="260" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Size, Shape, and Topology Design Changes (svg_diagram)</text>
<text x="130" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">Size</text>
<rect x="25" y="90" width="90" height="40" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="70" y="82" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">before: thickness t1</text>
<rect x="145" y="80" width="90" height="60" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="190" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">after: thickness t2</text>
<text x="130" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">same layout, new dimensions</text>
<text x="380" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Shape</text>
<rect x="285" y="80" width="90" height="70" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<circle cx="330" cy="115" r="14" fill="#ffffff" stroke="#2e7d32" stroke-width="2" />
<text x="330" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">before: round hole</text>
<rect x="405" y="80" width="90" height="70" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<ellipse cx="450" cy="115" rx="26" ry="12" fill="#ffffff" stroke="#2e7d32" stroke-width="2" />
<text x="450" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">after: reshaped hole</text>
<text x="390" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">same connectivity, boundary moves</text>
<text x="630" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#b71c1c">Topology</text>
<rect x="545" y="80" width="80" height="70" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="585" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">before: solid</text>
<rect x="655" y="80" width="80" height="70" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<circle cx="680" cy="102" r="8" fill="#ffffff" stroke="#c62828" stroke-width="2" />
<circle cx="710" cy="128" r="8" fill="#ffffff" stroke="#c62828" stroke-width="2" />
<circle cx="680" cy="132" r="5" fill="#ffffff" stroke="#c62828" stroke-width="2" />
<text x="695" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">after: new holes</text>
<text x="640" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">connectivity changes</text>
<text x="380" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">typical AM order: topology for layout, then shape for boundary tuning, then size for final dimensions</text>
</svg>

### General Formulation

A shape or size optimization problem is a constrained nonlinear program:

$$\min_{\mathbf{x}} \; f(\mathbf{x}) \quad \text{subject to} \quad g_i(\mathbf{x}) \le 0,\; i=1,\dots,m, \quad h_j(\mathbf{x}) = 0,\; j=1,\dots,p, \quad \mathbf{x}_L \le \mathbf{x} \le \mathbf{x}_U$$

The state variables (displacements, temperatures) come from an equilibrium or field equation that depends on the design. For linear statics:

$$\mathbf{K}(\mathbf{x})\,\mathbf{u}(\mathbf{x}) = \mathbf{F}(\mathbf{x})$$

Typical choices:

| Role | Examples |
| --- | --- |
| Objective $f$ | Mass or volume, compliance, peak stress, first natural frequency (maximize), peak temperature, thermal resistance, pressure drop, cost or build time |
| Constraints $g$ | Allowable stress or safety factor, displacement limit, buckling load factor, frequency window, fatigue life, minimum member size, build envelope, overhang angle |
| Variables $\mathbf{x}$ | Thicknesses, bar areas, diameters, radii, control-point positions, node coordinates, lattice parameters |
| Bounds | Printable minimum and maximum sizes, geometric envelope, interface positions |

Multi-objective problems (for example mass versus stiffness versus build cost) are solved either by weighting the objectives into one scalar or by computing a Pareto set.

### Size Optimization

#### Typical Size Variables

- **Truss and frame members:** cross-sectional area, tube diameter and wall thickness, beam section height and width.
- **Plates and shells:** thickness fields, either by zone or as a continuous field.
- **Lattices:** strut radius per strut group or per unit cell, cell size, relative density, and gradient parameters.
- **Hollow or thin-walled AM parts:** wall thickness, rib thickness, skin thickness over an infill structure.
- **Fasteners and interfaces:** boss diameters, washer-face sizes.
- **Process-linked dimensions:** machining allowance, compensation offsets.

#### Continuous and Discrete Sizes

Continuous optimization gives a theoretical lower bound, but production parts often need standard or printable values. Typical options:

1. **Round to the nearest allowed size**, then re-check constraints. Rounding up usually keeps strength constraints satisfied, but it can add mass.
2. **Discrete optimization** (branch-and-bound, genetic algorithms, simulated annealing) over a catalog of allowable sizes.
3. **Continuous relaxation followed by snapping**, with a final local search over neighboring sizes.

For AM, "catalog" values can be defined by what the machine can resolve reliably, for example a set of strut diameters that survive the process.

#### Lattice Size Optimization

For a strut-based lattice, the relative density $\bar{\rho}$ is the strut volume divided by the cell volume. For slender struts with negligible node overlap, it scales approximately with the square of strut radius over cell size $a$:

$$\bar{\rho} \approx k\left(\frac{r}{a}\right)^{2}$$

Where $k$ depends on the lattice topology (strut count and length). The effective stiffness of a cellular material follows an approximate scaling law (the Gibson–Ashby relation):

$$\frac{E^{*}}{E_s} \approx C\left(\frac{\rho^{*}}{\rho_s}\right)^{n}$$

Where $E^{*}$ is the effective modulus, $E_s$ the solid-material modulus, $\rho^{*}/\rho_s$ the relative density, and $C$ a constant near unity. The exponent is $n\approx 1$ for stretch-dominated lattices and $n\approx 2$ for bending-dominated lattices. [Inference] Real AM lattices deviate from these ideal scalings because of node effects, as-built strut-diameter variation, surface roughness, and defects, so calibrate with test data when accuracy matters.

Grading strut radius according to local stress or strain energy puts material where it is needed, which is a size optimization at lattice scale. Typical approaches:

- Group struts into a small number of size classes to limit the number of variables.
- Link strut size to a scalar field (for example local strain energy density) through a mapping with printable lower and upper bounds.
- Constrain neighboring cells to change gradually so that transitions remain printable and avoid stress jumps.

#### Strut and Member Buckling

Slender compression members can buckle before they yield. For a pinned–pinned solid round bar of diameter $d$ and length $L$, the Euler critical load is:

$$P_{cr} = \frac{\pi^{2} E I}{L^{2}}, \qquad I = \frac{\pi d^{4}}{64}$$

Buckling constraints often dominate size optimization of slender AM struts and shift the optimal layout, as the worked example below shows.

### Shape Optimization

#### Parametrization Approaches

The parametrization decides which shapes the optimizer can reach, and it strongly affects robustness.

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| CAD-parameter driven | Optimizer drives named CAD dimensions (radii, offsets, angles) | Output remains parametric CAD; easy to interpret | Few variables; limited shape freedom; CAD regeneration may fail for extreme values |
| Free-form deformation (FFD) | Embed geometry in a control lattice and move control points | Smooth, low-dimensional, works on mesh or CAD | Control-lattice design needed; deformation is global within a cell |
| Mesh morphing (for example radial basis functions) | Displace selected handles and interpolate to the mesh | Keeps mesh quality high; no CAD regeneration | Result must be converted back to CAD |
| Node-based (vertex) shape variables | Every boundary node is a variable | Maximum freedom; fine control | Rough boundaries and mesh distortion unless regularized |
| Spline / NURBS control points | Boundary defined by CAD-native splines | CAD-compatible and smooth | Control-point count and continuity management |
| Level-set | Boundary is a contour of an evolving field | Handles topology change if enabled | Needs contour extraction and reinitialization |

**Free-form deformation** maps a point with local parameters $(s,t,u)$ in a control box with control points $\mathbf{P}_{ijk}$:

$$\mathbf{x}(s,t,u) = \sum_{i=0}^{l}\sum_{j=0}^{m}\sum_{k=0}^{n} B_i^{l}(s)\,B_j^{m}(t)\,B_k^{n}(u)\,\mathbf{P}_{ijk}, \qquad B_i^{l}(s)=\binom{l}{i}s^{i}(1-s)^{l-i}$$

Moving a control point $\mathbf{P}_{ijk}$ deforms the embedded geometry smoothly, and the optimizer works with the control-point displacements as design variables.

**Radial basis function (RBF) morphing** interpolates a displacement field from a set of handle points $\mathbf{x}_i$:

$$\mathbf{d}(\mathbf{x}) = \sum_{i=1}^{N}\mathbf{w}_i\,\phi\big(\lVert \mathbf{x}-\mathbf{x}_i\rVert\big)$$

Where $\phi$ is a radial kernel and the weights $\mathbf{w}_i$ are solved so that the displacement matches the prescribed handle motion (often with an added low-order polynomial term).

#### Shape Sensitivities

The sensitivity of a response to a design variable drives gradient-based optimizers. For the equilibrium equation above, with a response $f(\mathbf{u},\mathbf{x})$, the **adjoint method** avoids differentiating the state with respect to every variable. Solve one adjoint system per response:

$$\mathbf{K}\,\boldsymbol{\lambda} = \left(\frac{\partial f}{\partial \mathbf{u}}\right)^{T}$$

Then the total derivative with respect to any variable $x_k$ is:

$$\frac{df}{dx_k} = \frac{\partial f}{\partial x_k} + \boldsymbol{\lambda}^{T}\left(\frac{\partial \mathbf{F}}{\partial x_k} - \frac{\partial \mathbf{K}}{\partial x_k}\,\mathbf{u}\right)$$

The cost is one extra solve per response regardless of the number of variables, so the adjoint approach is preferred when there are many variables and few responses (the typical shape optimization case). Alternatives are finite differences (simple, but cost grows with the number of variables and results depend on step size), semi-analytic methods (analytic derivative of the loads, finite difference of the stiffness matrix), and automatic differentiation.

For the continuous boundary view, the **shape derivative** (Hadamard formula) expresses the change of a response as a boundary integral of a normal velocity $\theta_n$. For minimum compliance with a volume penalty, with no body forces and no loads on the moving boundary $\Gamma$, and with $\theta_n$ positive in the outward normal direction, it takes the form:

$$\delta C = \int_{\Gamma}\big(\lambda_v - \boldsymbol{\sigma}(\mathbf{u}):\boldsymbol{\varepsilon}(\mathbf{u})\big)\,\theta_n\,d\Gamma$$

Where $\lambda_v$ is the multiplier of the volume constraint. [Inference] Sign conventions vary between references. The physical reading is that the boundary should move outward where strain energy density exceeds the volume "price" $\lambda_v$ and inward where it is lower, which drives the design toward uniform strain energy density on the free boundary.

#### Regularization and Mesh Quality

Raw boundary sensitivities are noisy and, if applied directly, produce wavy surfaces and tangled meshes. Common remedies:

- **Smoothing of the gradient** (Sobolev or Laplacian smoothing, or the traction method), so that the boundary velocity field is smooth.
- **Low-dimensional parametrization** (FFD or CAD parameters) that limits the reachable shapes.
- **Mesh update by morphing** after each design step, or remeshing when quality degrades.
- **Move limits** on step size, with line search.
- **Minimum radius or curvature constraints** so that smoothness and printability are preserved.

#### Typical Shape Optimization Targets

- **Fillet and notch shape** to flatten stress peaks (a "stress-shaped" fillet is typically non-circular).
- **Hole shape** (for example elliptical, teardrop, or diamond holes) to reduce stress concentration while staying self-supporting.
- **Rib and web profiles** of brackets.
- **Internal channels:** conformal cooling channels, manifolds, and heat-exchanger passages, optimized for pressure drop and heat transfer.
- **Outer contours** such as aerodynamic surfaces.
- **Truss node coordinates**, as in the two-bar example below.

### Constraints and Response Handling

| Response | Challenge | Common Treatment |
| --- | --- | --- |
| Local stress | Many locally active constraints; singularities | Aggregate with a p-norm or KS function; remove singular points; use stress-averaging or refined mesh |
| Buckling | Eigenvalue problem; mode switching | Constrain the lowest buckling load factors; use several modes |
| Displacement | Usually smooth | Direct constraints at selected nodes |
| Natural frequency | Repeated eigenvalues, mode switching | Constrain a bound; use bound formulation |
| Fatigue | Depends on surface, orientation, and treatment | Use conservative knockdown factors and fatigue-based allowables |
| Thermal / flow | Possibly nonlinear and noisy | Adjoint or surrogate-based optimization |
| Manufacturing limits | Geometric, not state-based | Variable bounds, geometric constraints, filters |

Stress aggregation replaces many local constraints by a few smooth ones. The p-norm of element von Mises stresses is:

$$\sigma_{PN} = \left(\sum_{e}\sigma_{vm,e}^{\,p}\right)^{1/p}$$

And the Kreisselmeier–Steinhauser (KS) function over constraint values $g_i$ is:

$$KS(\mathbf{g}) = \frac{1}{\kappa}\ln\left(\sum_{i} e^{\kappa g_i}\right)$$

Both approximate the maximum from above. Larger exponents $p$ or $\kappa$ approximate the maximum more closely but make the problem harder to solve numerically.

### Optimization Algorithms

| Algorithm Family | Examples | Best For | Notes |
| --- | --- | --- | --- |
| Gradient-based, constrained | SQP (for example SLSQP), interior point, MMA (Method of Moving Asymptotes), feasible-direction methods | Smooth problems with available or cheap gradients; many variables | Fast convergence; local optimum; needs scaling |
| Gradient-free, local | Nelder–Mead, pattern search | Few variables, noisy or non-smooth responses | Slow with many variables |
| Evolutionary and swarm | Genetic algorithms, NSGA-II, particle swarm | Discrete variables, multi-objective, multi-modal | Many function evaluations |
| Surrogate-based | Response surfaces, Kriging/Gaussian processes, neural networks, Bayesian optimization | Expensive simulations with few variables | Needs design of experiments and model validation |
| Multi-fidelity | Coarse model for search, fine model for confirmation | Large 3D or nonlinear models | Needs correlation between fidelities |
| Hybrid | Global exploration followed by local gradient refinement | Rugged landscapes | Common practical strategy |

Practical advice:

- **Scale** variables, objective, and constraints to similar magnitudes (order one). Poorly scaled problems frequently stall in SQP-type methods.
- **Multi-start** gradient-based runs where multiple local optima are plausible.
- **Normalize constraints** (for example $g/g_{allow}-1$) so they have comparable weight.
- **Verify the optimum** with an independent analysis, and check which constraints are active.
- **Count function evaluations.** If each evaluation is a long nonlinear simulation, prefer gradient-based or surrogate-based methods.

### Workflow

```mermaid
flowchart TD
    A["Baseline design and requirements"] --> B["Select responses: objective and constraints"]
    B --> C["Choose parametrization: size, shape, or both"]
    C --> D["Define variables, bounds, and AM limits"]
    D --> E["Verify the analysis model: mesh, loads, material"]
    E --> F["Sensitivity study: which variables matter?"]
    F --> G["Choose algorithm: gradient, surrogate, or evolutionary"]
    G --> H["Run optimization with scaling and move limits"]
    H --> I{"Converged and feasible?"}
    I -- "No" --> J["Adjust bounds, scaling, parametrization, or algorithm"]
    J --> G
    I -- "Yes" --> K["Verify: refined mesh, independent analysis, active constraints"]
    K --> L["AM checks: thickness, overhang, orientation, distortion"]
    L --> M{"Printable and acceptable?"}
    M -- "No" --> D
    M -- "Yes" --> N["Update CAD, build preparation, and documentation"]
```

#### Sequential and Simultaneous Strategies

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Topology, then shape, then size | Layout first, then tune boundary, then dimension | Matches typical AM practice; each stage is smaller | Early stages can lock in suboptimal layout |
| Simultaneous shape and size | Optimize node positions and member sizes together | Captures coupling (see two-bar example) | Larger, more nonlinear problem |
| Multi-level | Coarse global search followed by local refinement | Efficient for rugged problems | More setup |
| Design-of-experiments plus surrogate | Sample, fit, optimize on the surrogate, verify | Good for expensive models and few variables | Surrogate error; curse of dimensionality |

### AM-Specific Considerations

#### Printable Bounds as Variable Limits

Printable size limits translate directly into variable bounds:

- **Minimum wall, strut, and rib size** become lower bounds on thickness and diameter variables. [Inference] Typical values depend strongly on process, material, and machine, so take them from the machine's design guide and your own qualification builds.
- **Maximum thickness limits** may be set to control heat accumulation and distortion.
- **Minimum gaps** between features (for example between a pin and a bore) become geometric constraints.
- **Hole diameters** have minimum values below which holes close up or cannot be cleaned.

#### Overhang and Self-Supporting Shape

Let $\mathbf{n}$ be the outward surface normal and $\mathbf{b}$ the unit build direction (pointing up, away from the plate). A downward-facing surface has $\mathbf{n}\cdot\mathbf{b}<0$. With a critical self-supporting angle $\theta_{crit}$ measured from the build plate, a surface is self-supporting when:

$$-\,\mathbf{n}\cdot\mathbf{b} \le \cos\theta_{crit}$$

For example, $\theta_{crit}=45^{\circ}$ gives $-\mathbf{n}\cdot\mathbf{b}\le 0.707$. Shape optimization can include this as a constraint on boundary normals, and common design responses are teardrop or diamond-shaped holes and chamfers in place of horizontal overhangs. [Inference] The usable critical angle depends on material, process, and surface-quality requirements.

#### Build Orientation as a Variable

Orientation affects support volume, surface quality on critical faces, anisotropic strength, and distortion. It is typically treated as a small discrete set of candidate orientations, evaluated for each shape or size candidate, or optimized in an outer loop.

#### As-Built Versus Nominal Dimensions

Printed parts differ from the nominal CAD geometry because of process shrinkage, stair-stepping, laser or beam offset, and surface roughness. Optimization should use the **as-built** geometry where it matters:

- Apply **dimensional compensation** (offsets) on critical features.
- For thin struts, use effective as-built strut diameters in the analysis, calibrated from measurement.
- Include a **surface-roughness knockdown** in fatigue-critical regions unless those surfaces are finished.

#### Distortion Compensation as Shape Optimization

Process-induced distortion can be treated as an inverse shape problem: find a pre-deformed shape $\mathbf{x}_0$ such that the built shape matches the target. A common fixed-point iteration, using a process simulation to predict the built shape $\mathbf{x}_{built}(\mathbf{x}_0)$, is:

$$\mathbf{x}_0^{(k+1)} = \mathbf{x}_0^{(k)} - \alpha\left(\mathbf{x}_{built}^{(k)} - \mathbf{x}_{target}\right)$$

Where $\alpha\in(0,1]$ is a relaxation factor. Iterate until the deviation between predicted built shape and target is below tolerance. [Inference] Convergence depends on how linear the distortion response is, and compensation from simulation should be verified with test builds.

#### Lattice and Graded Structures

Size optimization of lattices combines stiffness targets with printability: strut diameters must stay within printable bounds, powder must be removable from cells, and transitions between graded regions should be smooth.

### Worked Example 1: Shape and Size Together (Two-Bar Truss)

A symmetric two-bar truss spans half-width $B$, with apex height $H$ (a **shape** variable) and bar diameter $d$ (a **size** variable). A vertical load $P$ acts at the apex. Each bar has length $L=\sqrt{B^2+H^2}$ and carries axial compression:

$$F = \frac{P\,L}{2H}$$

For stress-only sizing with allowable stress $\sigma_{allow}$, the required area is $A=F/\sigma_{allow}$, so the total volume is:

$$V = 2AL = \frac{P\,(B^{2}+H^{2})}{H\,\sigma_{allow}}$$

Setting $dV/dH=0$ gives the analytic optimum $H=B$ (bars at $45^{\circ}$), with $V=2PB/\sigma_{allow}$.

If an Euler buckling constraint (pinned–pinned, solid round bars) controls instead, the required diameter satisfies $d^{4}\propto F L^{2}$, which gives $d^{2}\propto\sqrt{L^{3}/H}$ and $V\propto L^{5/2}H^{-1/2}$. Minimizing this gives $H=B/2$. The optimal shape changes from $45^{\circ}$ to about $26.6^{\circ}$ simply because the active constraint changed, which shows why shape and size should be optimized together.

The script below solves both cases numerically with SLSQP, using scaled variables and multi-start.

```python
import numpy as np
from scipy.optimize import minimize

# Symmetric two-bar apex truss: half-span B, apex height H (shape variable),
# solid round bars of diameter d (size variable), vertical apex load P.
B, P = 1000.0, 10_000.0          # mm, N
sig_allow, E = 150.0, 110_000.0  # MPa

def bar(H):
    L = np.hypot(B, H)
    F = P * L / (2.0 * H)        # axial compression per bar (equilibrium at apex)
    return L, F

def volume(x):
    H, d = x
    L, _ = bar(H)
    return 2.0 * (np.pi * d**2 / 4.0) * L

def g_stress(x):                 # >= 0 when feasible
    H, d = x
    _, F = bar(H)
    return sig_allow - F / (np.pi * d**2 / 4.0)

def g_buckle(x):                 # Euler, pinned-pinned
    H, d = x
    L, F = bar(H)
    return np.pi**2 * E * (np.pi * d**4 / 64.0) / L**2 - F

# Scale variables so the optimizer sees O(1) numbers: x = [H/1000 mm, d/10 mm]
SC = np.array([1000.0, 10.0])
def solve(use_buckling):
    f = lambda z: volume(z * SC) / 1e5
    cons = [{"type": "ineq", "fun": lambda z: g_stress(z * SC) / sig_allow}]
    if use_buckling:
        cons.append({"type": "ineq", "fun": lambda z: g_buckle(z * SC) / bar(z[0] * SC[0])[1]})  # Pcr/F - 1
    best = None
    for H0 in (0.3, 0.8, 1.5, 2.5):                     # multi-start
        r = minimize(f, x0=[H0, 4.0], method="SLSQP",
                     bounds=[(0.1, 3.0), (0.2, 10.0)], constraints=cons,
                     options={"ftol": 1e-14, "maxiter": 500})
        if r.success and (best is None or r.fun < best.fun):
            best = r
    best.x = best.x * SC
    best.fun = volume(best.x)
    return best

# Analytic optimum for the stress-only problem: H = B, V = 2*P*B/sig_allow
print(f"analytic (stress only): H = {B:.1f} mm, V = {2*P*B/sig_allow:.1f} mm^3")
for flag, name in ((False, "stress only"), (True, "stress + Euler buckling")):
    r = solve(flag)
    H, d = r.x
    L, F = bar(H)
    print(f"{name:24s}: H = {H:8.2f} mm, d = {d:6.3f} mm, V = {r.fun:10.1f} mm^3, "
          f"angle = {np.degrees(np.arctan2(H, B)):5.2f} deg, stress = {F/(np.pi*d**2/4):6.1f} MPa")
```

**Output**

This output came from one run with SciPy's SLSQP implementation. Exact digits may vary slightly across versions and platforms.

```text
analytic (stress only): H = 1000.0 mm, V = 133333.3 mm^3
stress only             : H =  1000.00 mm, d =  7.747 mm, V =   133333.3 mm^3, angle = 45.00 deg, stress =  150.0 MPa
stress + Euler buckling : H =   500.00 mm, d = 22.630 mm, V =   899344.8 mm^3, angle = 26.57 deg, stress =   27.8 MPa
```

**Reading the output**

- The stress-only result reproduces the analytic optimum ($H=B$, $45^{\circ}$, $V=2PB/\sigma_{allow}$), which validates the setup.
- With buckling, the optimizer moves to $H=B/2$, again matching the analytic result, and the bars become thick and lightly stressed (about 28 MPa against a 150 MPa limit). The volume rises by almost a factor of seven, so buckling, not strength, governs this slender design.
- This is the typical motivation for replacing long slender compression members by shorter, stockier, or braced members in AM designs.

### Worked Example 2: Size Optimization of the 10-Bar Truss

The classic 10-bar planar truss is a standard benchmark. Geometry: two 360 in bays, 360 in tall, two vertical loads of 100 kip at the lower free nodes, steel-like properties ($E=10^{4}$ ksi, density 0.1 lb/in³), stress limits of $\pm 25$ ksi, displacement limit of 2 in at every free degree of freedom, and a minimum bar area of 0.1 in². The design variables are the ten bar areas.

```python
import numpy as np
from scipy.optimize import minimize

# Classic 10-bar planar truss (US units: in, kip, ksi, lb)
E, rho, Lc, P = 1.0e4, 0.1, 360.0, 100.0
nodes = np.array([[720, 360], [720, 0], [360, 360], [360, 0], [0, 360], [0, 0]], float)
elems = np.array([[3,5],[1,3],[4,6],[2,4],[3,4],[1,2],[4,5],[3,6],[2,3],[1,4]]) - 1
fixed = np.array([8, 9, 10, 11])                    # nodes 5 and 6 fully fixed
ndof = 2 * len(nodes)
free = np.setdiff1d(np.arange(ndof), fixed)
F = np.zeros(ndof); F[2*1 + 1] = -P; F[2*3 + 1] = -P   # nodes 2 and 4, vertical

geo = []
for a, b in elems:
    d = nodes[b] - nodes[a]; L = np.hypot(*d); c, s = d / L
    dofs = np.array([2*a, 2*a+1, 2*b, 2*b+1])
    geo.append((L, c, s, dofs))

def analyse(A):
    K = np.zeros((ndof, ndof))
    for Ai, (L, c, s, dofs) in zip(A, geo):
        t = np.array([-c, -s, c, s])
        K[np.ix_(dofs, dofs)] += E * Ai / L * np.outer(t, t)
    U = np.zeros(ndof)
    U[free] = np.linalg.solve(K[free][:, free], F[free])
    sigma = np.array([E / L * np.array([-c, -s, c, s]) @ U[dofs] for (L, c, s, dofs) in geo])
    return U, sigma

weight = lambda A: rho * sum(Ai * g[0] for Ai, g in zip(A, geo))
cons = [
    {"type": "ineq", "fun": lambda A: 1.0 - analyse(A)[1] / 25.0},          # |stress| <= 25 ksi
    {"type": "ineq", "fun": lambda A: 1.0 + analyse(A)[1] / 25.0},
    {"type": "ineq", "fun": lambda A: 1.0 - analyse(A)[0][free] / 2.0},     # |disp| <= 2 in
    {"type": "ineq", "fun": lambda A: 1.0 + analyse(A)[0][free] / 2.0},
]
A0 = np.full(10, 10.0)
print(f"initial: weight = {weight(A0):8.1f} lb")
r = minimize(lambda A: weight(A) / 1000.0, A0, method="SLSQP", bounds=[(0.1, 35.0)] * 10,
             constraints=cons, options={"ftol": 1e-12, "maxiter": 500})
A = r.x
U, sg = analyse(A)
print(f"optimum: weight = {weight(A):8.1f} lb  (success={r.success}, iterations={r.nit})")
print("areas [in^2]:", np.round(A, 3).tolist())
print(f"max |stress| = {np.abs(sg).max():.2f} ksi, max |disp| = {np.abs(U).max():.3f} in")
```

**Output**

```text
initial: weight =   4196.5 lb
optimum: weight =   5060.9 lb  (success=True, iterations=74)
areas [in^2]: [30.522, 0.1, 23.2, 15.223, 0.1, 0.551, 7.457, 21.036, 21.528, 0.1]
max |stress| = 25.00 ksi, max |disp| = 2.000 in
```

**Reading the output**

- The result (about 5061 lb) agrees with commonly published continuous-variable optima for this benchmark (about 5060.9 lb).
- The starting design (every bar at 10 in²) weighs less but is **infeasible**: its peak displacement is about 3.94 in against a 2 in limit. The optimizer therefore adds weight to reach feasibility and then removes it everywhere else.
- Three bars sit at the lower bound of 0.1 in², so the optimum is partly a topology decision (those bars are effectively removed). Both the stress limit and the displacement limit are active at the optimum.
- Reaching a "minimum-area" bar suggests where a topology or layout change could help. A shape optimization of the node coordinates would typically lower the weight further.

### Tool Landscape

Feature sets and module names change between releases, so confirm capabilities in the documentation of your version.

| Tool Family | Examples | Typical Capabilities |
| --- | --- | --- |
| Solver-integrated structural optimization | Nastran-family solvers (design-optimization solution sequences), OptiStruct-class solvers | Size, shape, and often topography/topology optimization inside the FE solver with adjoint-based sensitivities |
| Morphing and parametric study environments | HyperMorph/HyperStudy-class tools, mesh-morphing modules in commercial CAE suites | Shape variables via morphing; design of experiments, surrogate fitting, and optimization |
| Multidisciplinary optimization frameworks | Isight, HEEDS, modeFRONTIER, optiSLang-class tools | Process integration across CAD, meshing, and solver; many algorithms |
| CAD-driven parametric optimization | Parametric CAD with design-table or API-driven loops | Drive CAD dimensions directly; limited by CAD regeneration robustness |
| Implicit/computational design platforms | Implicit-modeling tools with parametric workflows | Parameterized lattices and thickness fields that external optimizers can drive |
| Open-source | SciPy, OpenMDAO, Dakota, pymoo, Optuna, Gmsh, FreeCAD with CalculiX | Transparent, scriptable pipelines for research and automation |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Poor scaling of variables and constraints | Optimizer stalls or reports failure | Normalize to order one; use bounds and constraint normalization |
| Starting from an infeasible design without noticing | Misleading comparison of initial and final designs | Report feasibility of the baseline |
| Single start with gradient methods | Poor local optimum | Multi-start or hybrid global/local approach |
| Ignoring buckling and local failure modes | Optimized part fails below predicted load | Include buckling and, where relevant, local-stability constraints |
| Mesh distortion during shape changes | Inaccurate responses or solver failure | Morphing with quality checks, remeshing, move limits |
| Noisy boundaries from node-based variables | Unprintable, rough surfaces | Regularization, smoothing, low-dimensional parametrization |
| Sharp stress peaks and singularities | False constraint activity | Realistic load introduction, aggregation, local mesh refinement |
| Optimizing to nominal CAD dimensions only | As-built parts miss targets | Calibrate with as-built dimensions and compensation |
| Variable bounds that ignore printable limits | Unprintable optimum | Set bounds from verified machine and material limits |
| Snapping to catalog sizes without re-checking | Constraint violations | Re-analyze after rounding |
| Over-reliance on surrogates outside the sampled region | Wrong optimum | Verify with the full model; add infill samples |
| No verification on an independent or refined model | Overfitting to model errors | Refined-mesh and independent-solver checks |

**Key Points**

- Size optimization changes dimensions of a fixed layout, shape optimization moves the boundary of a fixed-topology design, and topology optimization changes connectivity. AM workflows usually chain them.
- Every problem is a constrained nonlinear program, so scaling, bounds, constraint normalization, and multi-start strongly influence success.
- Adjoint sensitivities make gradient-based shape optimization practical for many variables, while surrogate and evolutionary methods suit few variables, expensive or noisy models, and discrete choices.
- The parametrization (CAD parameters, FFD, RBF morphing, node-based) fixes which shapes are reachable, and regularization and mesh-quality control keep shapes smooth and solvable.
- Shape and size interact. In the two-bar example, switching from a stress constraint to a buckling constraint moved the optimal apex angle from $45^{\circ}$ to about $26.6^{\circ}$ and raised volume almost sevenfold.
- AM limits belong in the formulation: printable lower bounds on thickness and diameter, overhang constraints on boundary normals, orientation choices, and as-built dimensional compensation.
- Distortion compensation is an inverse shape problem, solved by iteratively pre-deforming the geometry using a process simulation.
- Always verify optimized designs with a refined or independent analysis and record which constraints are active.

**Conclusion**

Shape and size optimization turn a concept layout into a tuned, printable design. Size variables set member dimensions within printable limits, and shape variables tune boundaries to flatten stress and control overhangs. Success depends on a well-posed formulation (scaled variables, realistic constraints including buckling and manufacturing limits), a suitable parametrization, a matching algorithm, and verification against as-built reality. Used together with topology optimization, they form the refinement stage that makes optimized AM parts both efficient and manufacturable.

**Related Topics**

- Adjoint sensitivity analysis and automatic differentiation for structural problems
- Free-form deformation and mesh-morphing techniques in detail
- Stress aggregation, KS and p-norm constraints, and fatigue-constrained design
- Linear and nonlinear buckling constraints in optimization
- Lattice design: unit cell selection, homogenization, and graded lattices
- Surrogate modeling, Kriging, and Bayesian optimization for expensive simulations
- Multi-objective optimization and Pareto front analysis
- Robust and reliability-based optimization under manufacturing uncertainty
- Overhang-aware shape design and support minimization
- Process simulation and distortion compensation workflows
- Conformal cooling channel and heat-exchanger shape optimization
- Combined topology, shape, and size optimization pipelines