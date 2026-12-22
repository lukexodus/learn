## Finite Element Analysis


### Overview

**Finite Element Analysis (FEA)** is a numerical method that approximates the behavior of a continuous structure or field by dividing it into many small, simple pieces called **elements**, connected at **nodes**. Within each element the unknown field (for example, displacement) is approximated by simple polynomial **shape functions**, and the element equations are assembled into a global system of algebraic equations that a computer solves. For linear structural statics the system is

$$\mathbf{K}\,\mathbf{u} = \mathbf{f}$$

where $\mathbf{K}$ is the global stiffness matrix, $\mathbf{u}$ is the vector of nodal displacements, and $\mathbf{f}$ is the vector of nodal loads.

**Why this matters in robotics and automation systems architecture**

- Link, housing, gantry, and base geometries are too complex for closed-form beam formulas; FEA predicts **stiffness, deflection, stress, natural frequencies, buckling, fatigue hot spots, and thermal distortion** before hardware exists.
- It supports **lightweighting**: topology optimization, section tuning, and rib placement rely on repeated FE solutions.
- It produces **reduced-order flexible-body models** (superelements) used in multibody dynamics and control design.
- It lets architects evaluate **worst-case poses, load combinations, and design variants** quickly and cheaply, and prioritizes what to test physically.

**Key Points**

- FEA gives an *approximate* answer whose quality depends on the mathematical model (geometry idealization, material model, boundary conditions, connections, loads), the discretization (mesh, element type), and the solver settings.
- A converged mesh does not guarantee a correct answer; a precisely solved wrong model is still wrong. Verification (solving the equations right) and validation (solving the right equations) are separate activities.
- Treat FEA results as engineering evidence to be sanity-checked with hand calculations and, where possible, tests.

### The FEA Workflow

```mermaid
flowchart TD
    A[Define objective: stiffness, stress, frequency, buckling, fatigue, thermal] --> B[Idealize geometry: defeature, midsurface, beams, symmetry]
    B --> C[Assign materials and section properties]
    C --> D[Define connections: bolts, welds, bearings, contacts, joint springs]
    D --> E[Apply boundary conditions and load cases]
    E --> F[Mesh: element type, size, refinement at hot spots]
    F --> G[Solve: static, modal, buckling, transient, nonlinear]
    G --> H[Post-process: displacement, stress, reactions, mode shapes]
    H --> I[Verify: equilibrium, reaction check, hand calc, mesh convergence]
    I --> J{Converged and plausible?}
    J -- No --> K[Refine mesh or correct model]
    K --> F
    J -- Yes --> L[Validate against test data and document margins]
```

#### Step 1: Define the Question

State the engineering decision the analysis supports (for example, "tip deflection of the forearm at full payload and full extension must stay below 0.3 mm" or "first bending mode must exceed 150 Hz"). This determines the analysis type, the fidelity required, and the acceptance criteria.

#### Step 2: Idealize the Geometry

- **Defeaturing**: remove small fillets, cosmetic chamfers, tiny holes, and logos that do not affect the result but multiply element count. Retain features at stress concentrations if local stress is the objective.
- **Dimensional reduction**: use **beam** elements for slender members, **shell** elements for thin-walled parts (thickness much smaller than the other dimensions), and **solid** elements for thick or geometrically complex parts.
- **Symmetry**: exploit planar or cyclic symmetry to reduce model size when both geometry and loading are symmetric.
- **Submodeling**: analyze a coarse global model, then apply its displacements as boundary conditions to a refined local model around a detail.

#### Step 3: Materials and Sections

Define Young's modulus $E$, Poisson's ratio $\nu$, density $\rho$ (needed for modal and inertial loads), and, as required, yield strength, thermal expansion, conductivity, and fatigue data. Anisotropic materials (composites, additively manufactured parts, rolled sheet) need orthotropic or laminate definitions. For shells, define thickness and layup; for beams, define the cross-section properties $A$, $I_y$, $I_z$, $J$.

#### Step 4: Connections and Contacts

Real stiffness often comes from joints. Common modeling choices:

| Connection | Typical FE representation | Remarks |
| --- | --- | --- |
| Welded joint | Shared nodes or tied (bonded) contact | Overestimates stiffness slightly if weld flexibility matters; fatigue needs special weld methods |
| Bolted joint | Bolt as beam element with preload, plus frictional contact between flanges | Captures load-dependent stiffness and separation; simplified versions use rigid or tied regions |
| Bearing | Spring elements (radial, axial, tilting) or a nonlinear bearing element | Stiffness depends on preload and load |
| Gearbox, harmonic drive | Torsional spring-damper between rotor and output | Stiffness from datasheet; often nonlinear at low torque |
| Rigid attachment of a mass (motor, payload) | Multi-point constraint: RBE2 (rigid) or RBE3 (load-distributing) with a point mass | RBE2 stiffens the underlying region; RBE3 avoids artificial stiffening |
| Adhesive bond | Cohesive elements or thin solid layer | Needs adhesive properties |

#### Step 5: Boundary Conditions and Loads

Boundary conditions define how the model is supported and are among the most common error sources. A fully fixed support at the root of a link assumes an infinitely stiff joint, which understates real deflection; model joint compliance with springs when it matters.

Typical robotics load cases:

- Gravity at several worst-case poses (full extension, singular-adjacent configurations)
- Payload at its center of gravity with its inertia (use a point mass connected via a constraint)
- **Inertial loads** from peak acceleration, applied as equivalent body accelerations
- Process forces (insertion, pressing, machining, gripper reaction)
- Collision or emergency-stop loads
- Thermal loads (temperature gradients, motor heating)
- Preloads (bolts, bearings, belts)

Load combinations should be defined explicitly, and each case should be checked for rigid-body equilibrium via reaction forces.

#### Step 6: Meshing

Mesh choices depend on the analysis goal; displacement and frequency need coarser meshes than local stress.

#### Step 7: Solve, Post-Process, and Verify

Run the solver, inspect displacement and stress contours, sum reaction forces against applied loads, and verify through convergence and hand calculation (see the verification section).

### Mathematical Foundations

#### Governing Equations (Linear Elasticity)

Equilibrium, strain-displacement, and constitutive relations:

$$\nabla \cdot \boldsymbol{\sigma} + \mathbf{b} = \mathbf{0}, \qquad \boldsymbol{\varepsilon} = \tfrac{1}{2}\left(\nabla \mathbf{u} + \nabla \mathbf{u}^T\right), \qquad \boldsymbol{\sigma} = \mathbf{D}\,\boldsymbol{\varepsilon}$$

where $\boldsymbol{\sigma}$ is stress, $\boldsymbol{\varepsilon}$ is strain, $\mathbf{b}$ is the body force per volume, and $\mathbf{D}$ is the material constitutive matrix.

#### Weak (Variational) Form

Multiplying the equilibrium equation by a virtual displacement $\delta\mathbf{u}$ and integrating gives the principle of virtual work:

$$\int_{\Omega} \delta\boldsymbol{\varepsilon}^T \boldsymbol{\sigma}\, d\Omega = \int_{\Omega} \delta\mathbf{u}^T \mathbf{b}\, d\Omega + \int_{\Gamma_t} \delta\mathbf{u}^T \mathbf{t}\, d\Gamma$$

Equivalently, the true displacement field minimizes the total potential energy $\Pi = U - W$ among kinematically admissible fields.

#### Discretization

Within an element, the displacement field is interpolated from nodal values with shape functions $\mathbf{N}$:

$$\mathbf{u}(\mathbf{x}) \approx \mathbf{N}(\mathbf{x})\,\mathbf{u}_e, \qquad \boldsymbol{\varepsilon} = \mathbf{B}\,\mathbf{u}_e$$

where $\mathbf{B}$ contains derivatives of the shape functions. Substituting into the weak form yields the **element stiffness matrix**

$$\mathbf{k}_e = \int_{\Omega_e} \mathbf{B}^T \mathbf{D}\, \mathbf{B}\, d\Omega$$

and the **consistent element mass matrix**

$$\mathbf{m}_e = \int_{\Omega_e} \rho\, \mathbf{N}^T \mathbf{N}\, d\Omega$$

Elements are usually formulated on a reference (natural) coordinate system and mapped to physical space (**isoparametric mapping**), with integrals evaluated by Gauss quadrature using the Jacobian determinant $\det \mathbf{J}$.

#### Simple Example: 1D Bar Element

For a two-node bar of length $L$, area $A$, and modulus $E$, with linear shape functions $N_1 = 1 - \xi$, $N_2 = \xi$ ($\xi = x/L$):

$$\mathbf{k}_e = \frac{EA}{L}\begin{bmatrix} 1 & -1 \\ -1 & 1 \end{bmatrix}$$

#### Euler-Bernoulli Beam Element

With two degrees of freedom per node (transverse displacement $w$ and rotation $\theta$) and cubic Hermite shape functions:

$$\mathbf{k}_e = \frac{EI}{L^3}\begin{bmatrix} 12 & 6L & -12 & 6L \\ 6L & 4L^2 & -6L & 2L^2 \\ -12 & -6L & 12 & -6L \\ 6L & 2L^2 & -6L & 4L^2 \end{bmatrix}$$



$$\mathbf{m}_e = \frac{\rho A L}{420}\begin{bmatrix} 156 & 22L & 54 & -13L \\ 22L & 4L^2 & 13L & -3L^2 \\ 54 & 13L & 156 & -22L \\ -13L & -3L^2 & -22L & 4L^2 \end{bmatrix}$$

#### Assembly, Constraints, and Solution

Element matrices are scattered into the global matrix according to connectivity. Prescribed displacements are applied by eliminating constrained degrees of freedom (or by penalty or Lagrange multiplier methods). The resulting symmetric, positive definite sparse system is solved by a **direct sparse solver** (robust, memory-hungry) or an **iterative solver** such as preconditioned conjugate gradient (less memory, sensitive to conditioning, suited to very large models).

Without sufficient constraints, $\mathbf{K}$ is singular (rigid-body modes), which appears as a "singular matrix" or "insufficient constraints" error.

#### Stress Recovery

Stresses are computed from strains at integration points,

$$\boldsymbol{\sigma} = \mathbf{D}\,\mathbf{B}\,\mathbf{u}_e$$

and then extrapolated or averaged at nodes for plotting. Nodal averaging smooths the field; element-wise (unaveraged) stresses reveal discontinuities that indicate mesh insufficiency. The **von Mises equivalent stress** for ductile materials:

$$\sigma_{vm} = \sqrt{\tfrac{1}{2}\left[(\sigma_1-\sigma_2)^2 + (\sigma_2-\sigma_3)^2 + (\sigma_3-\sigma_1)^2\right]}$$

### Element Types and Selection

| Element family | Use | Notes |
| --- | --- | --- |
| Truss / bar (1D) | Axial-only members, cables | No bending stiffness |
| Beam (1D) | Slender links, frames, shafts | Euler-Bernoulli (neglects shear) or Timoshenko (includes shear, better for stocky beams) |
| Shell (2D) | Thin-walled housings, sheet metal, composite laminates | Thickness much smaller than other dimensions; supports layered composites |
| Plane stress / plane strain (2D) | Planar approximations | Thin plate (plane stress) or long prismatic body (plane strain) |
| Solid (3D): tetrahedron, hexahedron, wedge | Thick or complex parts | Hex elements generally more accurate per degree of freedom; tets mesh complex geometry automatically |
| Spring / damper / mass | Joints, bearings, lumped masses | Zero or low-dimensional elements |
| Rigid / MPC (RBE2, RBE3) | Load distribution and rigid links | RBE2 adds artificial stiffness |
| Contact elements | Interfaces with separation and friction | Introduces nonlinearity |

**Element order**

- **Linear** (first-order) elements: cheaper, but a single layer can be too stiff in bending.
- **Quadratic** (second-order) elements: capture bending and curved geometry much better and are the usual default for solid structural analyses of thin-walled or bending-dominated parts.

#### Common Element Pathologies

- **Shear locking**: low-order solid or beam elements in bending overestimate stiffness (displacements too small). Mitigated by quadratic elements, reduced or selective integration, or enhanced strain formulations.
- **Volumetric locking**: nearly incompressible materials (rubber, elastomers, plasticity) cause artificially stiff response; use hybrid (mixed) formulations.
- **Hourglassing**: zero-energy deformation modes in reduced-integration elements; controlled with hourglass stabilization.
- **Distorted elements**: high aspect ratio, skewness, or warping degrades accuracy; monitor element quality metrics.
- **Thin-solid problem**: a single layer of linear solids across a thin section gives poor bending response; prefer shells or multiple layers of quadratic solids.

### Mesh Quality and Convergence

#### Convergence Behavior

For conforming elements of polynomial degree $p$ and characteristic element size $h$, standard a priori estimates for smooth solutions give

$$\|\mathbf{u} - \mathbf{u}_h\|_{E} \le C\, h^{p}, \qquad \|\mathbf{u} - \mathbf{u}_h\|_{L^2} \le C\, h^{p+1}$$

so refining the mesh (**h-refinement**) or raising element degree (**p-refinement**) improves accuracy. Displacements converge faster than stresses (stresses are derivatives, so their convergence is one order lower). Exact constants and rates depend on solution smoothness.

#### Practical Convergence Study

1. Solve with a baseline mesh and record the target quantity (tip deflection, peak stress at a smooth location, first frequency).
2. Refine globally (or locally in the region of interest) by a factor of about 1.5 to 2 in element size.
3. Repeat at least three levels and plot the quantity against element size or degrees of freedom.
4. Accept when the change between successive refinements falls below a tolerance (for example, 1 to 5 percent, depending on the decision).
5. Optionally apply Richardson extrapolation to estimate the limit value.

#### Stress Singularities

At geometric singularities (sharp re-entrant corners, point loads, point constraints, rigid-constraint edges), linear-elastic stress theoretically tends to infinity, so peak stress keeps growing under mesh refinement and never converges.

- Model realistic fillets, apply loads over finite areas, or evaluate stress at a defined distance from the singularity.
- Use submodels with realistic geometry for hot-spot assessment.
- Use nominal or structural stress methods defined by the applicable standard for welds and notches.
- Do not read peak stress at a point-load or a rigid-connection edge as a real stress.

#### Mesh Guidelines

- Use at least two to three quadratic solid elements through the thickness of a part loaded in bending, or use shell elements.
- Refine where stress gradients are high: fillets, holes, load introduction areas, contacts, joints.
- Keep transitions between fine and coarse regions gradual.
- Check element quality metrics (aspect ratio, Jacobian ratio, skewness, warpage, minimum angle).
- Use structured (hex-dominant) meshes where practical for accuracy and efficiency.

### Analysis Types

| Analysis | Equation | Typical robotics use |
| --- | --- | --- |
| Linear static | $\mathbf{K}\mathbf{u} = \mathbf{f}$ | Deflection and stress of links and frames under payload and gravity |
| Modal (eigenvalue) | $(\mathbf{K} - \omega^2 \mathbf{M})\boldsymbol{\phi} = \mathbf{0}$ | Natural frequencies and mode shapes; servo bandwidth limits |
| Linear buckling | $(\mathbf{K} + \lambda \mathbf{K}_G)\boldsymbol{\phi} = \mathbf{0}$ | Compression members, thin-wall tubes, gantry columns |
| Harmonic (frequency response) | $(\mathbf{K} + i\omega\mathbf{C} - \omega^2\mathbf{M})\mathbf{u} = \mathbf{f}(\omega)$ | Response to periodic excitation, motor torque ripple, transfer functions |
| Random vibration / PSD | Statistical response to PSD input | Transport and vehicle-mounted robots |
| Transient dynamic | $\mathbf{M}\ddot{\mathbf{u}} + \mathbf{C}\dot{\mathbf{u}} + \mathbf{K}\mathbf{u} = \mathbf{f}(t)$ | Impact, emergency stops, fast moves |
| Thermal and thermo-mechanical | $\mathbf{K}_T \mathbf{T} = \mathbf{q}$, then thermal strains in the structural solve | Thermal drift, motor heating, welding distortion |
| Nonlinear static | $\mathbf{R}(\mathbf{u}) = \mathbf{f}_{ext} - \mathbf{f}_{int}(\mathbf{u}) = \mathbf{0}$ | Contact, large deflection, plasticity, preload |
| Fatigue | S-N or strain-life post-processing of stress ranges | Duty-cycle life of links, welds, brackets |
| Topology / shape optimization | Minimize compliance or mass under constraints | Lightweight link layout |
| Coupled or multiphysics | Structural-thermal-electromagnetic | Motor-housing heating, piezoelectric stages |

#### Modal Analysis

Natural frequencies $f_i = \omega_i/2\pi$ and mode shapes $\boldsymbol{\phi}_i$ from the generalized eigenproblem above. Key practices:

- Request enough modes to capture the frequency range of interest and check **effective modal mass** participation (a common criterion is capturing a large majority, often 80 to 90 percent, of the mass in each direction; the threshold depends on the standard or project).
- Inspect mode shapes to identify what is moving (link bending, joint torsion, base rocking).
- Include joint, bearing, and gearbox stiffness; fixing the model at the joint exaggerates frequencies.
- Eigenvalues from conforming elements with consistent mass converge from above as the mesh is refined.
- Free-free (unconstrained) modal analyses return six rigid-body modes at zero frequency.

#### Damping

Damping is rarely derived from geometry; it is assigned from experience or test data:

- **Modal damping ratio** $\zeta_i$ assigned per mode (for lightly damped metal structures, values on the order of a few tenths of a percent to a few percent are typical; [Inference] bolted and jointed assemblies often show higher damping than monolithic parts, and actual values require measurement).
- **Rayleigh damping**: $\mathbf{C} = \alpha \mathbf{M} + \beta \mathbf{K}$, which gives modal damping $\zeta_i = \tfrac{1}{2}\left(\alpha/\omega_i + \beta\,\omega_i\right)$; the coefficients are fit to two target frequencies.

#### Nonlinear Analysis

Nonlinearities arise from contact and friction (geometry-changing interfaces), large deflection or rotation (geometric nonlinearity), material plasticity or hyperelasticity, and follower loads. The Newton-Raphson iteration solves

$$\mathbf{K}_T(\mathbf{u}_i)\,\Delta\mathbf{u} = \mathbf{R}(\mathbf{u}_i), \qquad \mathbf{u}_{i+1} = \mathbf{u}_i + \Delta\mathbf{u}$$

until the residual $\mathbf{R}$ and the displacement correction fall below tolerances. Load is applied in increments, and arc-length methods help trace snap-through or post-buckling paths. Time-domain dynamics use implicit integration (for example, Newmark-beta, generalized-alpha) for structural dynamics or explicit integration for very fast, highly nonlinear events such as impact.

### Worked Example: Cantilever Link Model in Python

The following self-contained script builds an Euler-Bernoulli beam FE model of the aluminum tube link ($L = 0.5$ m, $D = 50$ mm, $d = 44$ mm, $E = 69$ GPa, $\rho = 2700$ kg/m³) with a 50 N tip load, solves the static deflection, and computes the first natural frequencies for several mesh sizes. It compares the results with the closed-form values $\delta = FL^3/(3EI)$ and $f_1 = \tfrac{1}{2\pi}(1.875)^2\sqrt{EI/(\rho A L^4)}$.

```python
import numpy as np
from scipy.linalg import eigh

# ---------- Section and material ----------
E, rho = 69e9, 2700.0
D, d = 0.050, 0.044
L, F = 0.5, 50.0
I = np.pi * (D**4 - d**4) / 64.0
A = np.pi * (D**2 - d**2) / 4.0

def beam_element(Le):
    k = (E * I / Le**3) * np.array([
        [ 12,    6*Le,   -12,    6*Le],
        [ 6*Le,  4*Le**2, -6*Le, 2*Le**2],
        [-12,   -6*Le,    12,   -6*Le],
        [ 6*Le,  2*Le**2, -6*Le, 4*Le**2]])
    m = (rho * A * Le / 420.0) * np.array([
        [ 156,    22*Le,    54,   -13*Le],
        [ 22*Le,  4*Le**2,  13*Le, -3*Le**2],
        [ 54,     13*Le,    156,  -22*Le],
        [-13*Le, -3*Le**2, -22*Le, 4*Le**2]])
    return k, m

def assemble(n_el):
    ndof = 2 * (n_el + 1)
    K = np.zeros((ndof, ndof))
    M = np.zeros((ndof, ndof))
    Le = L / n_el
    ke, me = beam_element(Le)
    for e in range(n_el):
        idx = slice(2 * e, 2 * e + 4)         # DOFs: [w_i, th_i, w_j, th_j]
        K[idx, idx] += ke
        M[idx, idx] += me
    return K, M

def solve(n_el):
    K, M = assemble(n_el)
    free = np.arange(2, K.shape[0])           # fix node 0 (w = theta = 0)
    Kf, Mf = K[np.ix_(free, free)], M[np.ix_(free, free)]
    f = np.zeros(Kf.shape[0])
    f[-2] = F                                  # tip transverse load
    u = np.linalg.solve(Kf, f)
    tip_defl = u[-2]
    w2 = eigh(Kf, Mf, eigvals_only=True)
    freqs = np.sqrt(w2[:3]) / (2 * np.pi)
    return tip_defl, freqs

# ---------- Analytic references ----------
delta_exact = F * L**3 / (3 * E * I)
f1_exact = (1.875104**2) * np.sqrt(E * I / (rho * A * L**4)) / (2 * np.pi)

print(f"Analytic: tip deflection = {delta_exact*1e3:.4f} mm, f1 = {f1_exact:.2f} Hz")
for n in (1, 2, 4, 8, 16):
    delta, freqs = solve(n)
    print(f"n_el = {n:2d}: tip = {delta*1e3:.4f} mm, "
          f"f1..f3 = {freqs[0]:.2f}, {freqs[1]:.1f}, {freqs[2]:.1f} Hz")
```

**Output** (approximate, illustrating expected behavior):

- Analytic tip deflection of about 0.246 mm and first bending frequency of about 188 Hz for the unloaded tube.
- The FE tip deflection matches the analytic value to numerical precision for every mesh, because the cubic Hermite element reproduces the exact deflection curve for an end load on a prismatic beam.
- The first frequency converges from above toward the analytic value as the element count increases, and higher modes need finer meshes to converge. Exact numbers depend on floating-point details and material inputs.

**Conclusion of the example**: displacement of this simple case converges immediately, while frequency (a more demanding quantity) needs several elements; stresses and higher modes need further refinement. The same behavior, in more complex form, guides mesh decisions on 3D models.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 210" width="640" height="210" role="img">
<title>Beam Discretization with Boundary Conditions (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Beam Discretization with Boundary Conditions (svg_diagram)</text>
<line x1="80" y1="30" x2="80" y2="150" stroke="#333" stroke-width="3" />
<line x1="80" y1="45" x2="62" y2="57" stroke="#333" />
<line x1="80" y1="65" x2="62" y2="77" stroke="#333" />
<line x1="80" y1="85" x2="62" y2="97" stroke="#333" />
<line x1="80" y1="105" x2="62" y2="117" stroke="#333" />
<line x1="80" y1="125" x2="62" y2="137" stroke="#333" />
<line x1="80" y1="90" x2="560" y2="90" stroke="#2c6fbb" stroke-width="6" />
<circle cx="80" cy="90" r="5" fill="#fff" stroke="#333" />
<circle cx="200" cy="90" r="5" fill="#fff" stroke="#333" />
<circle cx="320" cy="90" r="5" fill="#fff" stroke="#333" />
<circle cx="440" cy="90" r="5" fill="#fff" stroke="#333" />
<circle cx="560" cy="90" r="5" fill="#fff" stroke="#333" />
<text x="140" y="78" text-anchor="middle" font-family="sans-serif" font-size="11">element 1</text>
<text x="260" y="78" text-anchor="middle" font-family="sans-serif" font-size="11">element 2</text>
<text x="380" y="78" text-anchor="middle" font-family="sans-serif" font-size="11">element 3</text>
<text x="500" y="78" text-anchor="middle" font-family="sans-serif" font-size="11">element 4</text>
<text x="80" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">node 0</text>
<text x="200" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">node 1</text>
<text x="320" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">node 2</text>
<text x="440" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">node 3</text>
<text x="560" y="115" text-anchor="middle" font-family="sans-serif" font-size="11">node 4</text>
<line x1="560" y1="40" x2="560" y2="84" stroke="#c0392b" stroke-width="2" marker-end="url(#fa)" />
<text x="575" y="52" font-family="sans-serif" font-size="12" fill="#c0392b">F (tip load)</text>
<text x="80" y="170" text-anchor="middle" font-family="sans-serif" font-size="11">fixed: w = 0, theta = 0</text>
<text x="320" y="190" text-anchor="middle" font-family="sans-serif" font-size="11">DOFs per node: w (transverse), theta (rotation); K u = f assembled from 4 element matrices</text>
</svg>

### Using FEA to Extract Joint-Level Stiffness for Robot Design

A common architectural use is to turn a detailed 3D FE model of a link into stiffness numbers for system-level models:

1. Constrain the proximal joint interface (using a joint spring or an RBE-type connection to a reference node).
2. Apply a unit force or moment at the distal reference node (the next joint or tool flange), in each direction.
3. Read the resulting displacement and rotation at that node to form a **6 by 6 compliance matrix** $\mathbf{C}$, and invert it to obtain the stiffness matrix $\mathbf{K}_6$.
4. Use the result in serial-chain stiffness models, where the end-effector Cartesian compliance accumulates through the Jacobian (the Jacobian relates joint rates to end-effector twist).
5. For dynamic simulation, export a **superelement** or **flexible body** using component mode synthesis (for example, Craig-Bampton): the model is reduced to interface degrees of freedom plus a small set of fixed-interface normal modes and constraint modes, which keeps accuracy at the interfaces while shrinking the model to tens of degrees of freedom.

```python
import numpy as np

def interface_stiffness(K, interface_dofs, interior_dofs):
    """Static condensation (Guyan reduction) of K onto interface DOFs:
       K_red = K_bb - K_bi K_ii^{-1} K_ib
       K is the free-free (unconstrained) global stiffness matrix.
    """
    b, i = interface_dofs, interior_dofs
    Kbb = K[np.ix_(b, b)]
    Kbi = K[np.ix_(b, i)]
    Kii = K[np.ix_(i, i)]
    return Kbb - Kbi @ np.linalg.solve(Kii, Kbi.T)
```

Static condensation captures stiffness exactly but ignores inertia of the interior; Craig-Bampton adds interior vibration modes so dynamics are retained.

### Software Landscape

| Tool | Type | Notes |
| --- | --- | --- |
| Ansys Mechanical | Commercial | Broad structural, thermal, and multiphysics; workbench workflow |
| Abaqus (Dassault) | Commercial | Strong nonlinear, contact, and explicit capabilities |
| MSC Nastran / NX Nastran | Commercial | Industry standard for linear static, modal, and dynamic; widely used in aerospace |
| Altair OptiStruct / HyperWorks | Commercial | Topology and structural optimization |
| COMSOL Multiphysics | Commercial | Coupled multiphysics |
| SolidWorks Simulation, Fusion, Onshape tools | CAD-integrated | Convenient design-stage studies; check feature limits |
| CalculiX | Open source | Abaqus-like input format, static, modal, thermal, nonlinear |
| Code_Aster | Open source | Extensive structural mechanics capabilities |
| FEniCS / FEniCSx, deal.II, MFEM | Open-source libraries | Research, custom PDE and multiphysics workflows |
| Elmer FEM | Open source | Multiphysics |
| OpenRadioss | Open source | Explicit dynamics |

[Unverified] Feature sets and licensing change between versions; consult current documentation before selecting a tool.

**Example**: a minimal CalculiX-style input deck structure (syntax abbreviated; verify against the current manual):

```plaintext
*NODE
 1, 0.0, 0.0, 0.0
 ...
*ELEMENT, TYPE=C3D10, ELSET=LINK
 1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
 ...
*MATERIAL, NAME=AL6061
*ELASTIC
 69000., 0.33
*DENSITY
 2.7E-9
*SOLID SECTION, ELSET=LINK, MATERIAL=AL6061
*BOUNDARY
 FIXED_NSET, 1, 3
*STEP
*STATIC
*CLOAD
 TIP_NODE, 2, -50.
*NODE FILE
 U
*EL FILE
 S
*END STEP
```

Units must be consistent (the example above uses millimeters, newtons, megapascals, and tonnes per cubic millimeter).

### Verification and Validation

#### Verification (Is the Model Solved Correctly?)

- **Reaction check**: the sum of reactions equals the sum of applied loads in each direction, and moments balance.
- **Hand calculation**: compare with beam formulas, plate formulas, or Roark-type solutions for a simplified version of the problem; expect agreement within reasonable engineering tolerance.
- **Mesh convergence**: confirm target quantities stabilize under refinement.
- **Energy check**: strain energy equals half of the external work for linear static problems; large artificial (hourglass) energy in nonlinear or explicit runs indicates trouble.
- **Unit-load and patch tests**: confirm the model reproduces constant-strain states and known limit cases.
- **Free-free modal check**: six zero-frequency rigid-body modes in an unconstrained model indicate correct connectivity and no unintended constraints.
- **Sanity checks**: displacements in the right direction and order of magnitude, stress contours smooth away from singularities, no unexpected rigid-body motion.

#### Validation (Is It the Right Model?)

- **Static stiffness tests** at the link or arm tip: apply known loads and measure displacement with dial indicators or displacement sensors, comparing with the predicted stiffness.
- **Modal testing**: impact hammer or shaker tests with accelerometers to compare natural frequencies and mode shapes; use the **Modal Assurance Criterion (MAC)** to correlate modes:

$$\mathrm{MAC}_{ij} = \frac{\left|\boldsymbol{\phi}_{test,i}^T \boldsymbol{\phi}_{FE,j}\right|^2}{\left(\boldsymbol{\phi}_{test,i}^T \boldsymbol{\phi}_{test,i}\right)\left(\boldsymbol{\phi}_{FE,j}^T \boldsymbol{\phi}_{FE,j}\right)}$$

with values near 1 for matching modes.

- **Strain gauge tests** at critical locations to validate stress predictions.
- **Model updating**: adjust uncertain parameters (joint stiffness, boundary conditions, density of attached components) to correlate with measurements; avoid tuning so many parameters that the model loses predictive meaning.

### Fatigue and Durability Assessment

FE stress results feed fatigue analysis:

1. Compute stress or strain at critical locations for each load case of the duty cycle (using linear superposition of unit load cases where linear).
2. Extract stress amplitude and mean stress, apply a mean-stress correction (for example, Goodman or Gerber), and count cycles (for example, rainflow counting for variable amplitude).
3. Compare with S-N (stress-life) or strain-life data adjusted for surface finish, size, notch, and reliability.
4. Accumulate damage with Miner's rule:

$$D = \sum_i \frac{n_i}{N_i}$$

where $n_i$ is the applied cycles at stress level $i$ and $N_i$ is the allowable cycles; failure is predicted when $D$ approaches 1 (design usually targets a value well below 1).

Welds and notches typically use dedicated approaches (hot-spot stress, effective notch stress, or standard-defined nominal stress methods). Results are sensitive to mesh size at the hot spot, so follow the mesh-size rules specified by the chosen method.

### Topology Optimization in the FE Framework

Density-based topology optimization (SIMP) treats each element's pseudo-density $x_e$ as a design variable and interpolates stiffness as $E_e = E_{min} + x_e^{\,p}(E_0 - E_{min})$ with penalization exponent $p$ (commonly 3). The problem:

$$\min_{\mathbf{x}}\; c(\mathbf{x}) = \mathbf{f}^T \mathbf{u} \quad \text{s.t.} \quad \mathbf{K}(\mathbf{x})\mathbf{u} = \mathbf{f},\;\; \sum_e v_e x_e \le V^*,\;\; 0 < x_{min} \le x_e \le 1$$

Sensitivities are computed by the adjoint method, filters impose minimum feature size and prevent checkerboarding, and results are interpreted into manufacturable geometry (machined, cast, or additive). Always re-verify the interpreted design with a full FE analysis, including fatigue, buckling, and manufacturing effects.

### Practical Best Practices

- Start simple: a beam or shell model validates the concept and bounds the answer before a detailed 3D model.
- Clarify the quantity of interest (global stiffness, frequency, or peak stress) because it dictates mesh effort.
- Keep units consistent throughout (mass-length-time system) and double-check material density units in modal analyses.
- Model mass accurately: motors, gearboxes, cables, payloads, and tooling influence frequencies and inertial loads.
- Represent joints, bearings, and gearboxes with realistic stiffness instead of rigid constraints, at least in sensitivity studies.
- Run worst-case configurations (for example, full extension, payload at maximum, gravity direction producing highest moment) and a few intermediate poses.
- Document assumptions, material data sources, boundary conditions, mesh statistics, convergence evidence, and result margins so analyses are reproducible and reviewable.
- Use parametric models and scripting (Python APIs, APDL, Abaqus scripting, batch decks) to run design studies and keep results traceable under version control.
- Combine FEA with test: use early tests to calibrate joint stiffness and damping, then reuse the calibrated model for design variants.

### Common Pitfalls

- Over-constraining the model (fixed supports that are stiffer than real joints) and underpredicting deflection.
- Under-constraining and getting rigid-body motion or singular matrices.
- Trusting peak stress at singularities (sharp corners, point loads, rigid-connection edges).
- Using one layer of linear solid elements across a bending thickness, which locks and overestimates stiffness.
- Applying rigid RBE2 connections over large areas, which artificially stiffens the structure.
- Ignoring contact nonlinearity and bolt preload where gap opening, sliding, or load-dependent stiffness matters.
- Mixing units or entering density incorrectly, which corrupts frequencies.
- Evaluating only one load case or pose, missing the critical configuration.
- Accepting results without a reaction check, equilibrium check, or hand calculation.
- Assuming linear results remain valid when deformations are large, materials yield, or buckling is near.
- Treating a converged mesh as validation without comparing to measurements.
- Neglecting damping assumptions in dynamic response, leading to large errors in resonant amplitude.

**Conclusion**

Finite Element Analysis converts geometry, materials, connections, and loads into a solvable matrix model that predicts how robotic and automated structures deflect, vibrate, buckle, heat, and wear. Reliable use depends on a disciplined workflow: define the engineering question, idealize the model, represent joints and boundary conditions realistically, mesh and verify convergence, check against hand calculations, and validate with test data. Within system architecture, FEA is the engine behind stiffness budgeting, resonance management, lightweighting through topology optimization, flexible-body dynamics, and fatigue life prediction, provided its limits (singularities, assumptions, parameter uncertainty) are respected.

**Related Topics**

- Link design, stiffness, and deflection analysis
- Material selection and lightweighting
- Modal testing, model correlation, and model updating
- Component mode synthesis and flexible multibody dynamics
- Contact mechanics and bolted joint modeling
- Fatigue analysis and damage tolerance
- Topology optimization and design for additive manufacturing
- Thermal analysis and thermo-mechanical distortion
- Composite laminate modeling and failure criteria
- Uncertainty quantification and robust design