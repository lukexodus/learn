## Near Net Shape Strategy and Machining Allowance


### Overview

A **near net shape (NNS)** strategy produces a part whose as-built geometry is close to the final geometry, so only a limited amount of finishing (usually machining) is needed to reach final dimensions, tolerances, and surface quality. In hybrid additive-subtractive process chains, additive manufacturing (AM) builds the complex bulk geometry and conventional subtractive processes (milling, turning, grinding, EDM, polishing) finish the functional surfaces.

The **machining allowance** (also called machining stock or finishing stock) is the layer of extra material deliberately added to selected surfaces of the as-built part. It is sized to absorb the AM process's geometric error, surface roughness, subsurface defects, and distortion, plus the machining setup error, so the finishing step can reliably reach final size.

The core design problem is a trade-off:

- Too little allowance risks scrap, because the cutter breaks out of the part or leaves un-cleaned as-built surface.
- Too much allowance wastes powder or wire, build time, and machining time, and erodes the benefit of AM.

### Net Shape, Near Net Shape, and Beyond Net Shape

| Term | Meaning | Typical AM situation |
| --- | --- | --- |
| Net shape | Part meets final specification directly from the process | Non-critical surfaces, internal lattices, cosmetic faces, many polymer parts |
| Near net shape | Part needs finishing on selected surfaces only | Most metal powder bed fusion (PBF) and directed energy deposition (DED) parts with mating faces or bores |
| Preform / semi-finished shape | Rough geometry with substantial stock, much of the volume removed later | Wire arc additive manufacturing (WAAM) preforms, DED cladding on forged blanks |

### Motivation for Near Net Shape in Additive Manufacturing

#### Buy-to-fly ratio and material utilization

The **buy-to-fly (BTF) ratio** compares the mass of raw material purchased with the mass of the finished part:

$$BTF = \frac{m_{raw}}{m_{final}}, \qquad \eta_{material} = \frac{1}{BTF}$$

Indicative literature ranges for titanium and nickel aerospace components (they vary by part and supplier):

| Route | Indicative BTF | Material utilization $\eta$ |
| --- | --- | --- |
| Machining from forged or billet stock | 8:1 to 20:1 | 5% to 12% |
| WAAM / DED preform + machining | 1.5:1 to 5:1 | 20% to 65% |
| Powder bed fusion + local machining | 1.1:1 to 2:1 | 50% to 90% |

#### Other drivers

- **Hard-to-machine alloys:** removing a small allowance from titanium, Inconel, or tool steel is far cheaper than roughing a full billet.
- **Lead time and tooling:** AM removes the need for forging dies or castings.
- **Geometry freedom:** internal channels, lattices, and topology-optimized forms are built in, while precision interfaces are finished subtractively.
- **Cost of build time:** every extra 0.1 mm of allowance adds volume to scan and melt, so excess stock directly raises AM cost.

### Process Chain Architecture

```mermaid
flowchart TD
    A["Finished part CAD"] --> B["Classify surfaces: functional vs non-functional"]
    B --> C["Add allowance offsets, datums, fixture tabs"]
    C --> D["Apply distortion compensation and orientation plan"]
    D --> E["AM build"]
    E --> F["Stress relief on build plate"]
    F --> G["Plate removal and support removal"]
    G --> H{"HIP or heat treatment required?"}
    H -->|Yes| I["HIP / solution / aging"]
    H -->|No| J["Scan as-built geometry"]
    I --> J
    J --> K["Best-fit alignment and allowance check"]
    K --> L{"Margin >= Zmin everywhere?"}
    L -->|Yes| M["Rough and finish machining"]
    L -->|No| N["Rework plan: adjust datums or scrap"]
    M --> O["Surface finishing and inspection"]
```

**Key sequencing rules:**

- **Stress relief before cut-off:** residual stresses are relieved while the part is still rigidly bonded to the build plate, which limits distortion when the part is separated.
- **HIP before finish machining:** hot isostatic pressing (HIP) closes internal porosity. Machining first could expose pores that HIP would otherwise have closed. HIP does not close pores that are open to the surface.
- **Scan before machining:** a measured as-built model reveals where the actual stock is thin, so the part can be aligned to maximize stock margin.

### Sources of Error That Define the Allowance

#### Surface texture and the staircase effect

Layer-wise building approximates inclined and curved surfaces with steps. Let $t$ be the layer thickness and $\alpha$ the surface inclination from the horizontal ($\alpha = 90^\circ$ for a vertical wall). Each step has a riser of height $t$ and a tread of width $t\cot\alpha$. The cusp height, measured perpendicular to the nominal surface, is:

$$c = t\cos\alpha$$

For a roughly triangular profile, a first-order estimate of the arithmetic roughness is:

$$R_a \approx \frac{c}{4}$$

[Inference] This geometric model ignores partially fused powder adhesion, melt pool balling, and spatter. Measured $R_a$ on powder bed fusion side walls is typically higher than the model predicts.

Practical consequences:

- Shallow slopes (small $\alpha$) show the strongest staircase error.
- Vertical walls have little staircase error but still carry adhered powder roughness.
- Down-facing surfaces ("down-skin") are usually the roughest because of dross and support interaction.

#### Defective subsurface layer

The outermost region of an as-built part can contain features that must be removed, not left in the finished surface:

- Partially sintered particles and a recast layer
- Near-surface lack-of-fusion pores and gas pores
- An oxygen-enriched **alpha case** on titanium after heat treatment in a contaminated atmosphere
- Surface-connected pores that act as fatigue initiators

The allowance must exceed the depth $T$ of this layer on any fatigue-critical or sealing surface.

#### Geometric deviation and distortion

- **Residual-stress distortion:** thermal gradients cause warping, curling at corners, and bending after plate removal.
- **Shrinkage:** global scale error from solidification, and sintering shrinkage in binder jetting and metal material extrusion.
- **Support-related deviation:** support scars and local sagging of overhangs.
- **Machine calibration and beam offset errors:** small beam compensation errors shift wall thickness.

#### Machining-side error

- Setup (datum location) error from fixturing and probing uncertainty
- Tool deflection and thermal growth during machining

### Machining Allowance Theory

#### Allowance stack

Classical machining allowance theory sums the independent material layers that the next operation must remove. For one surface, with the previous process being AM:

$$Z_{min} = R_z + T + \rho + \varepsilon$$

where:

- $R_z$: peak-to-valley roughness of the as-built surface (mm)
- $T$: depth of the defective subsurface layer (mm)
- $\rho$: spatial deviation, meaning residual distortion, waviness, and form error (mm)
- $\varepsilon$: setup (locating and clamping) error of the machining operation (mm)

The arithmetic sum is the worst case. If $\rho$ and $\varepsilon$ are independent and act in random directions, a common statistical alternative is the vector sum:

$$Z_{min} = R_z + T + \sqrt{\rho^2 + \varepsilon^2}$$

The **nominal allowance** to model into the CAD geometry must also cover the as-built size variation:

$$Z_{nom} = Z_{min} + e_{AM}$$

where $e_{AM}$ is the half-width of the AM dimensional tolerance band for that feature, assuming a symmetric band.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Machining allowance stack cross-section">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Machining Allowance Stack (svg_diagram)</text>
<text x="90" y="56" font-family="sans-serif" font-size="12" fill="#222222">As-built surface profile (outer)</text>
<rect x="90" y="70" width="510" height="40" fill="#ffe0b2" />
<rect x="90" y="110" width="510" height="50" fill="#ffcdd2" />
<rect x="90" y="160" width="510" height="50" fill="#fff9c4" />
<rect x="90" y="210" width="510" height="70" fill="#cfd8dc" />
<path d="M90,70 q10,-8 20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0 t20,0" fill="none" stroke="#e65100" stroke-width="2" />
<line x1="90" y1="210" x2="600" y2="210" stroke="#1b5e20" stroke-width="2" stroke-dasharray="8,5" />
<text x="345" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Roughness Rz + adhered powder</text>
<text x="345" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Defective subsurface layer T</text>
<text x="345" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Distortion ρ + setup error ε + AM tolerance</text>
<text x="345" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Finished part material</text>
<text x="600" y="228" text-anchor="end" font-family="sans-serif" font-size="12" fill="#1b5e20">Finished nominal surface</text>
<line x1="70" y1="70" x2="70" y2="210" stroke="#222222" stroke-width="2" />
<line x1="62" y1="70" x2="78" y2="70" stroke="#222222" stroke-width="2" />
<line x1="62" y1="210" x2="78" y2="210" stroke="#222222" stroke-width="2" />
<text x="58" y="145" text-anchor="end" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Znom</text>
<text x="320" y="308" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Material between the as-built profile and the dashed line is removed by finishing</text>
</svg>

#### Worked numerical example

For a laser powder bed fusion (L-PBF) Ti-6Al-4V vertical side wall, assume:

| Term | Value (mm) |
| --- | --- |
| $R_z$ | 0.05 |
| $T$ | 0.10 |
| $\rho$ (residual distortion after compensation) | 0.15 |
| $\varepsilon$ | 0.05 |
| $e_{AM}$ | 0.10 |

- Worst case: $Z_{min} = 0.05 + 0.10 + 0.15 + 0.05 = 0.35$ mm, so $Z_{nom} = 0.45$ mm.
- Statistical: $Z_{min} = 0.05 + 0.10 + \sqrt{0.15^2 + 0.05^2} \approx 0.308$ mm, so $Z_{nom} \approx 0.408$ mm.
- Rounding up to 0.1 mm steps gives a recommended **0.5 mm** per surface.

```python
import math

def allowance(rz, defect, rho, eps, am_half_tol, step=0.1):
    """Return allowance values in mm for a single surface."""
    z_worst = rz + defect + rho + eps
    z_stat = rz + defect + math.hypot(rho, eps)
    nom_worst = z_worst + am_half_tol
    nom_stat = z_stat + am_half_tol
    recommended = math.ceil(nom_worst / step - 1e-9) * step
    return z_worst, z_stat, nom_worst, nom_stat, recommended

zw, zs, nw, ns, rec = allowance(0.05, 0.10, 0.15, 0.05, 0.10)
print(f"Z_min worst-case : {zw:.3f} mm")
print(f"Z_min statistical: {zs:.3f} mm")
print(f"Z_nom worst-case : {nw:.3f} mm")
print(f"Z_nom statistical: {ns:.3f} mm")
print(f"Recommended (round up to 0.1 mm): {rec:.2f} mm")
```

**Output** (floating-point formatting may differ slightly by platform):

```plaintext
Z_min worst-case : 0.350 mm
Z_min statistical: 0.308 mm
Z_nom worst-case : 0.450 mm
Z_nom statistical: 0.408 mm
Recommended (round up to 0.1 mm): 0.50 mm
```

### Indicative Allowance by Process

The values below are indicative ranges drawn from typical practice. [Unverified] for any specific machine, alloy, or parameter set, so qualify allowances through build-and-measure trials on your own process.

| Process | Typical layer thickness | Typical as-built $R_a$ | Typical dimensional accuracy | Indicative allowance per finished surface |
| --- | --- | --- | --- | --- |
| L-PBF (metal) | 20 to 60 µm | 6 to 15 µm (side/up-skin); down-skin can reach 25 to 30 µm | ±0.05 to ±0.2 mm | 0.3 to 1.0 mm; 1.0 to 1.5 mm on down-skin or support contact |
| Electron beam melting (EBM) | 50 to 100 µm | 20 to 35 µm | ±0.2 to ±0.5 mm | 0.8 to 1.5 mm |
| DED (powder, laser) | 0.2 to 1 mm | 15 to 50 µm | ±0.2 to ±1.0 mm | 1.0 to 3.0 mm |
| WAAM | 1 to 3 mm bead height | Waviness of 0.5 to 2 mm | ±0.5 to ±2 mm | 2 to 5 mm (about 3 mm common) |
| Binder jetting (sintered metal) | 30 to 100 µm | 5 to 10 µm | ±0.5% to ±2% after shrink compensation | 0.3 to 0.8 mm |
| Metal material extrusion (sintered) | 50 to 200 µm | 5 to 15 µm | ±1% to ±2% after shrink compensation | 0.5 to 1.0 mm |

Binder jetting and sintered extrusion shrink by roughly 15% to 20% linearly during sintering. The printed ("green") part is therefore scaled up in CAD, and the allowance is applied on the sintered geometry.

### Allowance by Feature Type

| Feature | Guidance |
| --- | --- |
| Mating or sealing planar face (up-skin or vertical) | Baseline allowance (for example 0.4 to 0.6 mm in L-PBF) |
| Down-skin face | Larger allowance (0.8 to 1.5 mm), or reorient to avoid the support-contact surface |
| Support-contact face | Allowance must cover support stubs and scars; plan removal and facing in the same setup |
| Bores and holes | Build undersized by $2Z$ on diameter, then drill and ream. Example: build Ø9.0, drill Ø9.8, ream Ø10 H7 |
| Threads | Build a solid or undersized core, then tap or thread-mill after machining |
| Bearing seats and press fits | Baseline allowance plus a datum on a machined axis for concentricity |
| Thin walls | Add sacrificial stiffeners and split into roughing and finishing passes, because machining forces cause chatter and deflection |
| Internal channels | Not reachable by cutting tools. Specify as-built tolerance, or use abrasive flow machining (AFM), chemical polishing, or electropolishing |
| Non-functional surfaces | Leave as-built with no allowance |

### Surface Allowance Decision Logic

```mermaid
flowchart TD
    S["Surface"] --> Q1{"Tolerance or Ra tighter than as-built capability?"}
    Q1 -->|No| R1["Leave as-built, no allowance"]
    Q1 -->|Yes| Q2{"Reachable by cutting tool?"}
    Q2 -->|No| R2["Use AFM, chemical or electropolishing; design to as-built tolerance"]
    Q2 -->|Yes| Q3{"Down-skin or support contact?"}
    Q3 -->|Yes| R3["Apply increased allowance"]
    Q3 -->|No| R4["Apply baseline allowance"]
    R3 --> Q4{"Thin wall or low stiffness?"}
    R4 --> Q4
    Q4 -->|Yes| R5["Add sacrificial stiffeners, split roughing and finishing"]
    Q4 -->|No| R6["Standard rough-finish strategy"]
```

### Statistical Allowance Setting and Cost Trade-off

#### Scrap probability

Let the actual stock on a surface be $S = Z_{nom} + \delta$, where $\delta$ is the net random deviation. The part is scrapped locally if $S < Z_{fix}$, where $Z_{fix} = R_z + T$ is the layer that must always be removed. [Inference] If $\delta$ is approximately normal with zero mean and standard deviation $\sigma_{tot}$, with independent error sources:

$$\sigma_{tot} = \sqrt{\sigma_{AM}^2 + \sigma_{dist}^2 + \sigma_{setup}^2}$$



$$Z_{nom} = Z_{fix} + k\,\sigma_{tot}, \qquad P_{scrap} = \Phi(-k)$$

| $k$ | $P_{scrap}$ per surface point |
| --- | --- |
| 2 | 2.28% |
| 3 | 0.135% |
| 4 | 0.0032% |

For example, with $Z_{fix} = 0.15$ mm, $\sigma_{AM} = 0.04$ mm, $\sigma_{dist} = 0.05$ mm, $\sigma_{setup} = 0.02$ mm:

$$\sigma_{tot} = \sqrt{0.0016 + 0.0025 + 0.0004} \approx 0.067\ \text{mm}$$



$$Z_{nom} = 0.15 + 3 \times 0.067 \approx 0.35\ \text{mm}$$

The statistical approach assumes the variances are known from process capability data. Heavy-tailed events such as support failure or recoater crashes are not captured by a normal model.

#### Cost-optimal allowance

Total cost per part as a function of allowance $Z$:

$$C(Z) = C_{AM}(Z) + C_{mach}(Z) + P_{scrap}(Z)\,C_{part}$$

- $C_{AM}(Z)$ grows with $Z$ (more powder or wire, more build time).
- $C_{mach}(Z)$ grows with the removed volume $V_r \approx A_s Z$, where $A_s$ is the machined area.
- $P_{scrap}(Z)$ falls as $Z$ grows.

The optimum satisfies:

$$\frac{d\,(C_{AM} + C_{mach})}{dZ} = -C_{part}\,\frac{dP_{scrap}}{dZ}$$

High-value parts (large $C_{part}$) justify larger allowances. Cheap parts justify tighter ones.

### Build Orientation, Supports, and Design for AM

Orientation changes which surfaces become down-skin, how much support is needed, and how large the distortion is. All of these change the required allowance per surface.

- **Place critical machined faces vertically or facing up.** These surfaces have the best as-built finish and need the least stock.
- **Avoid supports on finished surfaces.** Where unavoidable, add allowance equal to the support-scar depth.
- **Respect the overhang limit.** Overhangs below roughly 45° from horizontal typically need supports in L-PBF, though the limit depends on material and machine.
- **Reduce large flat cross-sections in the build plane.** They raise thermal stress and warping.
- **Add sacrificial features:** tabs for clamping, datum bosses, probing targets, and lifting or hold-down lugs that are removed later.

### Distortion Compensation and Stress Relief

#### Inverse compensation

A thermo-mechanical or inherent-strain simulation predicts the nodal displacement field $\mathbf{u}$ of the as-built part. The CAD geometry sent to the machine is pre-deformed in the opposite direction:

$$\mathbf{x}_c = \mathbf{x}_0 - \beta\,\mathbf{u}, \qquad 0 < \beta \le 1$$

where $\mathbf{x}_0$ is the nominal geometry and $\beta$ is a damping factor. It is typically applied iteratively, rescanning or resimulating until the residual displacement is acceptable. The residual $\rho_{res} = \max\|\mathbf{u}_{res}\|$ becomes the $\rho$ term of the allowance stack. Simulation accuracy varies with material model, support model, and calibration, so validate against measured builds.

#### Stress-relief sequence

1. **Stress relieve on the build plate** (alloy-specific temperature and time) so the plate constrains the part during the thermal cycle.
2. **Cut off from the plate** by wire EDM or band saw, leaving an offset above the plate surface.
3. **Remove supports** by machining or cutting, and face the base.
4. **HIP or further heat treatment** if the specification requires it. Heat treatment and HIP may cause small dimensional changes that vary with alloy and geometry, so measure after treatment instead of assuming none.

### Datum Strategy, Fixturing, and Scan-Based Alignment

A frequent cause of failure is not too little average allowance but poor **registration** of the as-built part in the machine. Common approaches:

- **Built-in datum features:** machined first, with a defined locating scheme (for example 3-2-1).
- **Clamping tabs and bosses:** extra stock that is removed in a later operation.
- **In-process probing:** touch-probe a set of reference points and compute the work offset.
- **Scan-to-CAD alignment:** a structured-light or CT scan of the as-built part is aligned to the finished nominal model so that stock margin is maximized everywhere.

#### Max-min stock alignment

Let point $i$ lie on a functional surface, with as-built stock thickness $s_i$ measured along the outward finished-surface normal $\mathbf{n}_i$. Translating the finished model by $\mathbf{t}$ relative to the as-built part changes the stock to $s_i - \mathbf{n}_i \cdot \mathbf{t}$. The alignment that maximizes the worst-case margin is:

$$\max_{\mathbf{t},\,m}\; m \quad \text{subject to} \quad s_i - \mathbf{n}_i \cdot \mathbf{t} - Z_{min,i} \ge m \;\;\forall i$$

For small translations this is a linear program (LP). Full rigid alignment adds small rotations, which can be linearized around an initial best-fit (for example from a Kabsch or ICP step).

```python
import numpy as np
from scipy.optimize import linprog

# Outward normals of six functional faces of a prismatic feature
normals = np.array([
    [ 1, 0, 0], [-1, 0, 0],
    [ 0, 1, 0], [ 0,-1, 0],
    [ 0, 0, 1], [ 0, 0,-1],
], dtype=float)

stock = np.array([0.80, 0.50, 0.70, 0.62, 0.90, 0.60])  # measured stock s_i (mm)
z_min = np.full(6, 0.50)                                 # required Z_min (mm)

margin_before = (stock - z_min).min()

# Variables: [tx, ty, tz, m]; maximize m  ->  minimize -m
c = np.array([0.0, 0.0, 0.0, -1.0])
A_ub = np.hstack([normals, np.ones((len(normals), 1))])  # n_i . t + m <= s_i - Zmin_i
b_ub = stock - z_min
bounds = [(-1.0, 1.0)] * 3 + [(None, None)]              # keep t within a physical range (mm)

res = linprog(c, A_ub=A_ub, b_ub=b_ub, bounds=bounds, method="highs")

print(f"margin before alignment: {margin_before:.2f} mm")
print(f"margin after alignment : {res.x[3]:.2f} mm")
print(f"tx shift               : {res.x[0]:.2f} mm")
```

**Output** (solver details may vary; the translations along y and z are not unique at the optimum, so only the margin and $t_x$ are printed):

```plaintext
margin before alignment: 0.00 mm
margin after alignment : 0.15 mm
tx shift               : 0.15 mm
```

The $x$ axis binds the solution: the two $x$ faces have 0.80 and 0.50 mm of stock against a 0.50 mm requirement, so centering gives a margin of $(0.80 + 0.50)/2 - 0.50 = 0.15$ mm. If the optimal margin is negative, no rigid alignment can save the part, and a rework or scrap decision is required.

### Material-Specific Post-Processing Notes

| Material | Considerations |
| --- | --- |
| Ti-6Al-4V | Low thermal conductivity concentrates heat at the cutting edge. Remove any alpha case. Use sharp tools and flood coolant |
| Inconel 718 | Work-hardening and abrasive. Decide whether to finish machine before or after aging based on tolerance and distortion; aging causes small dimensional change |
| 17-4 PH stainless | Typically machined in the solution-treated condition; age hardening causes a small contraction, so allow for it (magnitude depends on condition and process) |
| 316L | Work-hardens and is gummy. Use sharp tools and avoid rubbing passes |
| AlSi10Mg | Soft and gummy, with abrasive silicon particles. Coated carbide or polycrystalline diamond (PCD) tooling is common |
| CuCrZr / copper alloys | Tendency for built-up edge. Use positive-rake tooling and good chip evacuation |

### CAD Workflow for Allowance Modeling

1. Start from the **finished part** model with tolerances and surface finish callouts.
2. **Classify surfaces:** functional (to be machined), non-functional (leave as-built), and unreachable (post-process alternative).
3. **Offset functional surfaces outward** by $Z_{nom}$. For holes and internal bores, offset inward, which reduces the hole diameter by $2Z_{nom}$.
4. **Add process features:** datum bosses, clamping tabs, probing targets, and sacrificial stiffeners.
5. **Apply distortion compensation** from simulation or measured trial builds.
6. **Check manufacturability:** minimum wall thickness after machining, support access, overhang angles, powder removal paths, and tool access.
7. **Keep the finished-part model linked** to the preform model so the machining toolpaths reference the final geometry.

### Inspection and Verification

- **Pre-machining scan:** structured-light or CT scan of the as-built part, with a color-deviation map showing local stock thickness against $Z_{min}$.
- **Acceptance criterion:** stock margin $\ge 0$ everywhere after best-fit alignment, with extra margin on fatigue-critical or sealing surfaces.
- **In-process probing:** verify work offsets and sample stock before the finish pass.
- **Post-machining checks:** coordinate measuring machine (CMM) for dimensions, surface roughness measurement, and non-destructive testing (such as CT or dye penetrant) for subsurface defects exposed by machining.

### Common Failure Modes

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Un-cleaned as-built surface after machining | Allowance smaller than local distortion or down-skin deviation | Scan before machining; use max-min alignment; increase allowance on down-skin |
| Datum drift after plate removal | Stress relief performed after cut-off | Stress relieve on plate; re-establish datums after release |
| Thin-wall chatter or deformation | Insufficient stiffness during machining | Sacrificial stiffeners; split rough and finish passes |
| Pores exposed by machining | Subsurface porosity not closed by HIP | HIP before machining; machine deeper if surface-connected pores are found |
| Hole undersize or out-of-round | Allowance not applied to hole diameter, or support residue inside hole | Build undersized by $2Z$; drill and ream; design bores to be self-supporting |
| Over-machining and wasted cost | Allowance padded uniformly "to be safe" | Allowance per feature type; statistical sizing; cost model |

**Key Points**

- Near net shape means finishing only the surfaces that need it, so AM supplies geometry and subtractive processes supply precision.
- Machining allowance covers roughness, defective subsurface layer, distortion, setup error, and AM tolerance: $Z_{min} = R_z + T + \rho + \varepsilon$ and $Z_{nom} = Z_{min} + e_{AM}$.
- Allowance depends on process, orientation, and feature type. Down-skin and support-contact faces need more, and unreachable surfaces cannot be machined at all.
- Stress relieve on the plate, HIP before machining, and scan before cutting.
- Registration matters as much as stock: use datum features, probing, and max-min scan-based alignment.
- Size allowances statistically using $Z_{nom} = Z_{fix} + k\sigma_{tot}$ and balance extra stock against scrap risk.

**Related Topics**

- Design for Additive Manufacturing and subtractive-aware design rules
- Residual stress modeling and inherent-strain distortion simulation
- Adaptive machining and in-process probing workflows
- Hot isostatic pressing parameters and dimensional effects
- Surface finishing alternatives: abrasive flow machining, electropolishing, shot peening
- Datum and fixture design for hybrid manufacturing
- Hybrid machines that combine DED with CNC milling in one setup
- Tolerance analysis and geometric dimensioning and tolerancing (GD&T) for AM parts
- Cost modeling for hybrid process chains