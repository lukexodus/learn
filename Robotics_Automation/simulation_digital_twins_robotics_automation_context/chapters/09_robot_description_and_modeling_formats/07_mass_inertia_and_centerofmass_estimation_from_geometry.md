## Mass, Inertia, and Center-of-Mass Estimation from Geometry

### Overview

Every dynamically-moving link in a robot simulation requires three inertial properties — mass, center of mass (COM), and the inertia tensor — and, as emphasized repeatedly across the format-specific items (URDF, SDF, MJCF, USD) and the CAD-import pipeline, getting these values right is a precondition for stable, physically meaningful simulation rather than a cosmetic detail. This item consolidates the underlying physics and computational methods for deriving these properties from geometry, ranging from closed-form primitive formulas to full CAD/mesh-based integration.

### Key Points

- **Mass** is the zeroth moment of a body's density distribution, **center of mass** is the first moment (mass-weighted average position), and the **inertia tensor** is the second moment (mass-weighted average of squared distances from a chosen axis) — all three are computed by integrating over the body's volume, and closed-form solutions exist for simple primitive shapes precisely because that integral is analytically tractable for them.
- The inertia tensor is a symmetric $3\times 3$ matrix with six independent components ($I_{xx}, I_{yy}, I_{zz}, I_{xy}, I_{xz}, I_{yz}$); off-diagonal ("products of inertia") terms are zero only when the chosen axes align with the body's **principal axes of inertia** — a common source of error is assuming diagonal inertia (zero products) for an asymmetric shape without actually verifying or computing the alignment.
- The **parallel axis theorem** lets an inertia tensor known about one point (typically the body's own center of mass) be translated to any other reference point (typically the joint frame a simulator expects it expressed relative to) — this translation step is mandatory whenever a body's COM doesn't coincide with the frame the simulation format expects, which is the common case.
- For complex or composite geometry (a CAD-derived mesh, or a link assembled from multiple sub-parts), the practical estimation methods are **volume integration over a mesh** or **combining several known primitives/parts via the parallel axis theorem**, rather than attempting a fresh from-scratch analytical derivation for an arbitrary shape.

### The Underlying Moments

For a rigid body with density $\rho(\mathbf{r})$ over volume $V$:

$$m = \int_V \rho(\mathbf{r}) \, dV$$



$$\mathbf{r}_{\text{com}} = \frac{1}{m} \int_V \rho(\mathbf{r}) \, \mathbf{r} \, dV$$



$$I_{xx} = \int_V \rho(\mathbf{r}) (y^2 + z^2) \, dV, \quad I_{xy} = -\int_V \rho(\mathbf{r}) \, xy \, dV, \quad \text{(and cyclic permutations)}$$

assembled into the full inertia tensor:

$$I = \begin{bmatrix} I_{xx} & I_{xy} & I_{xz} \\ I_{xy} & I_{yy} & I_{yz} \\ I_{xz} & I_{yz} & I_{zz} \end{bmatrix}$$

For a **uniform-density** body (the standard assumption unless a link is explicitly known to have non-uniform material distribution, e.g., an embedded motor or battery), $\rho$ is constant and can be pulled outside the integral, reducing the problem to a purely geometric one: mass becomes $\rho \times \text{volume}$, and the moments become geometric moments of the shape scaled by $\rho$.

### Closed-Form Formulas for Common Primitives

For standard shapes, the above integrals have been solved analytically, giving direct formulas widely tabulated in physics/engineering references and reused across robotics tooling. Assuming uniform density and the shape centered on its own center of mass with axes aligned to its natural symmetry (so products of inertia are zero):

| Shape | Mass (given density $\rho$) | Principal Moments of Inertia (about COM) |
| --- | --- | --- |
| Solid box (dimensions $a, b, c$) | $m = \rho \, abc$ | $I_{xx} = \frac{m}{12}(b^2+c^2)$, $I_{yy} = \frac{m}{12}(a^2+c^2)$, $I_{zz} = \frac{m}{12}(a^2+b^2)$ |
| Solid cylinder (radius $r$, length $l$, axis along $z$) | $m = \rho \, \pi r^2 l$ | $I_{xx} = I_{yy} = \frac{m}{12}(3r^2 + l^2)$, $I_{zz} = \frac{m r^2}{2}$ |
| Solid sphere (radius $r$) | $m = \rho \, \frac{4}{3}\pi r^3$ | $I_{xx} = I_{yy} = I_{zz} = \frac{2}{5} m r^2$ |
| Thin-walled hollow sphere (radius $r$) | $m = \rho \, 4\pi r^2 t$ (thickness $t$) | $I_{xx} = I_{yy} = I_{zz} = \frac{2}{3} m r^2$ |
| Solid capsule (cylinder length $l$, radius $r$, hemispherical caps) | $m = \rho \left(\pi r^2 l + \frac{4}{3}\pi r^3\right)$ | Combination of cylinder and offset hemisphere formulas via parallel axis theorem (no single simple closed form; typically computed by summing cylinder + two hemisphere contributions) |

These formulas are exactly what URDF best practices reference when recommending closed-form calculation for primitive collision shapes rather than guessed values, and they underlie why choosing simple primitives for collision geometry (as emphasized across every format item) has a secondary benefit beyond collision-query speed: their inertial properties are also trivially and exactly computable, unlike an arbitrary mesh's.

```mermaid
flowchart TD
    A["Link geometry is a simple primitive (box, cylinder, sphere)?"] -- Yes --> B["Apply closed-form formula directly"]
    A -- No --> C["Complex/composite/mesh geometry"]
    C --> D["Mesh volume integration (e.g., divergence-theorem-based method)"]
    C --> E["Decompose into known primitives, combine via parallel axis theorem"]
    C --> F["CAD tool's native mass-property computation (if available)"]
    B --> G["Mass, COM, inertia tensor about shape's own natural frame"]
    D --> G
    E --> G
    F --> G
    G --> H["Parallel axis theorem: translate to required reference frame (e.g., joint frame)"]
```

### The Parallel Axis Theorem

Given a body's inertia tensor $I_{\text{com}}$ known about its own center of mass, its inertia tensor about any other point offset by vector $\mathbf{d}$ from the COM is:

$$I_{\text{offset}} = I_{\text{com}} + m \left( \|\mathbf{d}\|^2 \, \mathbf{1} - \mathbf{d}\,\mathbf{d}^T \right)$$

where $\mathbf{1}$ is the $3\times3$ identity matrix and $\mathbf{d}\,\mathbf{d}^T$ is the outer product of the offset vector with itself. This is the same relation used under the CAD-import pipeline for combining multiple sub-parts' inertias into one consolidated link's effective inertia, and it is *always* required whenever:

- The simulation format expects the inertia tensor expressed relative to the link's joint/reference frame rather than its own center of mass (as flagged under URDF best practices' inertial-property guidance), and that frame doesn't coincide with the COM.
- Multiple known-inertia sub-bodies are being combined into one rigid link (as in CAD consolidation), each contributing its own $I_i + m_i(\ldots)$ term about the common combined reference point.

A frequent and consequential authoring mistake is copying a shape's inertia tensor computed about its own COM directly into a format's inertial block without first checking whether that format's convention expects the tensor about the COM (with a separately-specified COM offset, as URDF does via `<inertial><origin>`) or about some other frame — misapplying or skipping the parallel-axis translation produces an inertia tensor that's numerically plausible-looking but physically incorrect for the body's actual mass distribution relative to its joint.

### Principal Axes and Off-Diagonal Terms

The closed-form table above assumes the coordinate axes are aligned with the shape's own natural symmetry axes, which is why the off-diagonal products of inertia ($I_{xy}, I_{xz}, I_{yz}$) vanish in those formulas. For an asymmetric shape, or a primitive shape whose axes are rotated relative to the link's frame, the true inertia tensor generally has **nonzero off-diagonal terms**, and setting them to zero without justification is a common source of subtly-wrong dynamics (the body will not rotate quite as a real object of that shape would, particularly under torques not aligned with a coordinate axis).

Any symmetric inertia tensor can be diagonalized (its principal axes found) via eigendecomposition:

$$I = R \, \Lambda \, R^T$$

where $\Lambda$ is diagonal (the principal moments of inertia) and $R$'s columns are the corresponding principal axis directions — this is the formal justification for why a primitive shape's "natural" axes in the closed-form table are, in fact, its principal axes, and why rotating a primitive's authored orientation relative to those natural axes (without also rotating the reported inertia tensor to match) introduces exactly the kind of off-diagonal-term error described above.

### Mesh-Based Volume Integration

For genuinely irregular geometry (a decomposed CAD mesh, an organically-shaped 3D-scanned part) without a clean primitive or CAD-native mass-property computation available, mass properties can be computed directly from a closed, watertight triangle mesh via a **divergence-theorem-based surface integration** (converting the volume integral into a sum over the mesh's triangular faces, a standard computational-geometry technique implemented in numerous open-source libraries and CAD kernels):

1. For each triangle face of the mesh, compute its contribution to a signed volume (treating the mesh as bounding a solid via the divergence theorem, summing signed tetrahedral volumes from an arbitrary reference point to each face).
2. Similarly accumulate each face's contribution to the first-moment (COM numerator) and second-moment (inertia tensor) integrals, using the same divergence-theorem reduction to per-face analytic formulas.
3. Sum across all faces and normalize by total volume to obtain mass (via density), COM, and the inertia tensor.

This is conceptually the mesh-based generalization of the primitive closed-form formulas above — the same underlying volume integrals, but evaluated numerically over an arbitrary triangulated boundary rather than analytically for a known simple shape. **A prerequisite for correctness**: the mesh must be closed/watertight (no holes, no non-manifold edges) and have consistent outward-facing normals, since the divergence-theorem reduction assumes a well-defined enclosed volume — a mesh with holes or inconsistent winding will produce silently incorrect (not obviously-erroneous) mass property results, which is a practical trap when using arbitrary CAD-exported or scanned meshes without first validating mesh integrity.

[Inference] Given mesh-integrity prerequisites are easy to violate unknowingly (a mesh can look visually correct while having non-manifold geometry), validating mesh watertightness before relying on mesh-based mass-property computation is good practice, though the specific validation tooling available depends on the mesh-processing library or CAD tool in use.

### Composite/Consolidated Bodies

When a simulated link represents a consolidation of multiple known sub-parts (as discussed under CAD-to-simulation conversion) — each with its own known mass $m_i$, its own center of mass $\mathbf{r}_i$, and its own inertia tensor $I_i$ about its own COM — the combined body's properties are:

$$m_{\text{total}} = \sum_i m_i$$



$$\mathbf{r}_{\text{com,total}} = \frac{1}{m_{\text{total}}} \sum_i m_i \, \mathbf{r}_i$$



$$I_{\text{total}} = \sum_i \left( I_i + m_i \left( \|\mathbf{d}_i\|^2 \mathbf{1} - \mathbf{d}_i \mathbf{d}_i^T \right) \right), \quad \mathbf{d}_i = \mathbf{r}_i - \mathbf{r}_{\text{com,total}}$$

This is the standard pattern for combining several primitives approximating a complex link (e.g., a robot forearm modeled as a cylinder for the main tube plus a small box for an attached sensor bracket) when a full mesh-integration approach isn't necessary or available — decompose the link into a handful of simple primitives, compute each one's properties via the closed-form table, then combine via the formulas above.

### Estimation When Geometry Alone Is Insufficient

Uniform-density geometric estimation is an approximation that breaks down when a link's actual mass distribution is significantly non-uniform relative to its visible/collision geometry — a common case for links containing embedded motors, batteries, counterweights, or dense electronics concentrated in one region of an otherwise larger structural housing. In such cases:

- **Weighted sub-part decomposition** (treating the dense internal component and the surrounding structural shell as separate sub-parts with different effective densities, combined via the composite-body formulas above) is more accurate than assuming uniform density across the link's full outer geometry.
- **Direct physical measurement** (weighing the actual part, and if feasible, measuring its COM via a balance-point method or its inertia via a bifilar pendulum or similar experimental technique) is the most accurate source of truth when available, and is standard practice for safety- or performance-critical links (e.g., an end-effector whose actual dynamics significantly affect control performance) rather than relying purely on geometric estimation.
- **System identification from motion data**: for cases where neither detailed CAD sub-part decomposition nor direct measurement is practical, inertial parameters can in principle be estimated by fitting a dynamics model to observed motion/torque data from the physical robot — a substantially more involved technique belonging to the broader system identification domain rather than pure geometric estimation, and generally reserved for cases where geometric/measurement approaches are insufficient or unavailable.

[Inference] The choice between geometric estimation, sub-part decomposition, direct measurement, and system identification is a cost/accuracy trade-off that depends on how sensitive the specific simulation's purpose is to inertial-parameter accuracy — a rough locomotion-training simulation may tolerate uniform-density geometric estimates that a precision manipulation-control simulation would not; this should be assessed against the specific application rather than defaulting to the most or least rigorous method universally.

### Comparison of Estimation Methods

| Method | Accuracy | Effort | Best Fit |
| --- | --- | --- | --- |
| Closed-form primitive formulas | Exact (for the idealized primitive) | Very low | Simple collision-primitive-shaped links |
| Mesh volume integration | High (limited by mesh fidelity/watertightness) | Low-moderate (automatable) | Complex single-part geometry with a valid mesh |
| Composite/parallel-axis combination | High (limited by sub-part decomposition accuracy) | Moderate | CAD-consolidated links, multi-primitive approximations |
| CAD tool native computation | High (exact for as-modeled geometry and assigned density) | Low (if extracted correctly) | Any link still available in its original CAD context |
| Direct physical measurement | Highest (ground truth for the actual physical part) | High | Safety/performance-critical links, final validation |
| System identification | Variable (model- and data-dependent) | Highest | Cases where geometric/measurement approaches are unavailable or insufficient |

### Related Topics

- URDF structure and best practices (target format's inertial property conventions)
- Importing CAD assemblies into simulation-ready models (upstream source of geometry and often native mass-property data)
- Contact simulation failure modes (instability symptoms of incorrect inertial properties)
- Convex decomposition techniques (V-HACD) for collision geometry generation
- System identification for robot dynamics parameter estimation
- Rigid body dynamics and the Newton-Euler equations of motion