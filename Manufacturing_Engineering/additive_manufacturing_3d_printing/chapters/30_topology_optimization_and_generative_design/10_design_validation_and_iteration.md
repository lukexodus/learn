## Design Validation and Iteration


### Overview

An optimized design is a proposal. A topology optimization (TO) solver or generative design tool produces geometry that is best under the simplified model it was given, which usually means linear statics, idealized loads, smooth continuum geometry, and handbook material properties. **Design validation** is the structured process of testing that proposal against more realistic models, manufacturing reality, and physical evidence. **Iteration** is the controlled loop that feeds the findings back into the design until every requirement is met.

For additive manufacturing (AM) the loop has more stages than for conventional parts, because three things can all be wrong independently:

1. **The numerical model** (mesh, boundary conditions, material card, solver settings).
2. **The geometry** (reconstruction error, features below the printable limit, unsupported overhangs, trapped powder).
3. **The as-built part** (porosity, residual stress, distortion, surface roughness, orientation-dependent properties).

A design is validated only when evidence exists at each of these levels and the evidence is documented in a way that someone else can audit.

### Verification, Validation, and Qualification

These terms are often mixed up, and mixing them hides gaps.

| Term | Question It Answers | Typical Evidence |
| --- | --- | --- |
| **Verification** | Are the equations being solved correctly? | Mesh convergence, reaction-force balance, benchmark problems, code checks |
| **Validation** | Are the right equations and inputs being used for the real part? | Correlation with tests, calibrated material data, process-simulation agreement |
| **Qualification / certification** | Is the part and process approved for its intended use? | Statistical allowables, process control, inspection plans, regulatory acceptance |
| **Iteration** | What must change when evidence shows a shortfall? | Root-cause analysis, change records, re-verification |

### Why Optimized Designs Need Independent Validation

| Assumption in the Optimizer | What Can Go Wrong in the Real Part |
| --- | --- |
| Linear elastic, small displacements | Yielding, contact, large deformation, plastic redistribution |
| Compliance or volume-fraction objective | Peak stress, buckling, or fatigue governs instead |
| Coarse, density-based mesh | Stress concentrations at junctions are under-resolved |
| Idealized, single or combined load cases | Missing load cases, misuse loads, assembly preload |
| Isotropic handbook material | Orientation-dependent, process-dependent properties |
| Smooth continuum geometry | Reconstruction changes stiffness; as-built surface is rough and dimensionally offset |
| No process effects | Distortion, residual stress, support scars, powder trapping |
| Deterministic inputs | Real loads, materials, and dimensions vary |

### Validation Workflow

```mermaid
flowchart TD
    A["Reconstructed design candidate"] --> B["Level 1: Model and numerical verification"]
    B --> C{"Mesh converged and checks pass?"}
    C -- "No" --> B2["Fix mesh, loads, constraints, contact"] --> B
    C -- "Yes" --> D["Level 2: High-fidelity structural re-analysis"]
    D --> E{"Strength, stability, fatigue, dynamics OK?"}
    E -- "No" --> R1["Iterate geometry: fillets, thickness, bracing, shape and size changes"] --> A
    E -- "Yes" --> F["Level 3: Geometry and manufacturability checks"]
    F --> G{"Printable and inspectable?"}
    G -- "No" --> R2["Iterate: orientation, min feature size, overhangs, drain holes"] --> A
    G -- "Yes" --> H["Level 4: Process and material validation"]
    H --> I{"Distortion, defects, properties acceptable?"}
    I -- "No" --> R3["Iterate: compensation, supports, parameters, heat treatment"] --> A
    I -- "Yes" --> J["Level 5: Physical test and correlation"]
    J --> K{"Test matches prediction within limits?"}
    K -- "No" --> R4["Update model or design from test findings"] --> D
    K -- "Yes" --> L["Qualification, release, and production monitoring"]
```

The validation levels follow a **building-block approach**. Many inexpensive tests at the bottom characterize materials and details, and a few expensive tests at the top confirm the full part.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img">
<title>Building-Block Validation Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="760" height="290" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222222">Building-Block Validation Pyramid (svg_diagram)</text>
<polygon points="330,50 370,50 418,90 282,90" fill="#ffcdd2" stroke="#c62828" stroke-width="1.5" />
<polygon points="282,90 418,90 466,130 234,130" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<polygon points="234,130 466,130 514,170 186,170" fill="#fff9c4" stroke="#f9a825" stroke-width="1.5" />
<polygon points="186,170 514,170 562,210 138,210" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<polygon points="138,210 562,210 610,250 90,250" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="350" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">System</text>
<text x="350" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Full-scale component</text>
<text x="350" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Subcomponent / feature</text>
<text x="350" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Element / joint / lattice cell</text>
<text x="350" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Material coupons and witness specimens</text>
<text x="630" y="75" font-family="sans-serif" font-size="11" fill="#555555">fewest tests, highest cost</text>
<text x="630" y="235" font-family="sans-serif" font-size="11" fill="#555555">most tests, lowest cost</text>
<text x="380" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">lower levels supply data to models; upper levels confirm the model predicts the real part</text>
</svg>

### Level 1: Model and Numerical Verification

Before trusting any stress or stiffness number, confirm that the model itself is sound.

#### Basic Model Checks

- **Units and scaling:** consistent unit system across geometry, material, and loads.
- **Reaction forces:** the sum of reactions must equal the applied loads in every load case.
- **Rigid-body modes:** a free-free modal run should show the expected number of near-zero modes, and none in a constrained model.
- **Material cards:** modulus, Poisson ratio, density, and yield values correspond to the correct material, heat-treatment state, and orientation.
- **Contact and connections:** bolted joints, preloads, and interfaces represented realistically instead of as rigid tie constraints that hide local loads.
- **Load introduction:** distributed or remote-force connections instead of point loads on single nodes.
- **Energy and residual checks:** no excessive hourglass energy, and solver residuals within tolerance.

#### Mesh Convergence

Peak stress and stiffness depend on mesh density, and organic geometry from optimization often needs local refinement at junctions. Run at least three systematically refined meshes with a constant refinement ratio $r$ and compute the response $f$ (for example tip deflection or peak stress away from singularities) on the fine ($f_1$), medium ($f_2$), and coarse ($f_3$) grids.

The observed order of convergence is:

$$p = \frac{\ln\left(\dfrac{f_3 - f_2}{f_2 - f_1}\right)}{\ln r}$$

The Richardson-extrapolated estimate of the mesh-independent value is:

$$f_{ext} = f_1 + \frac{f_1 - f_2}{r^{p} - 1}$$

And the Grid Convergence Index (GCI) on the fine mesh, with safety factor $F_s$ (commonly 1.25 for three-grid studies), is:

$$GCI_{fine} = F_s \, \frac{\left|\dfrac{f_1 - f_2}{f_1}\right|}{r^{p} - 1}$$

The GCI is an error band on the fine-mesh result. A small GCI means the answer no longer depends strongly on the mesh.

**Stress singularities:** at sharp re-entrant corners, point loads, and rigid-constraint edges, computed stress increases without bound as the mesh is refined. Do not use peak values from such locations for strength checks. Remove the singularity (add a realistic fillet or load distribution), or evaluate stress at a stated distance from the singularity (hot-spot or stress-linearization methods).

#### Example: Mesh Convergence and GCI for a Cantilever

The script below solves a plane-stress cantilever (length 4, height 1, unit thickness, $E=1$, $\nu=0.3$) with square four-node elements under a unit end shear force. It refines the mesh five times and applies the formulas above.

```python
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import spsolve

def ke(E=1.0, nu=0.3):
    k = np.array([1/2 - nu/6, 1/8 + nu/8, -1/4 - nu/12, -1/8 + 3*nu/8,
                  -1/4 + nu/12, -1/8 - nu/8, nu/6, 1/8 - 3*nu/8])
    idx = np.array([[0,1,2,3,4,5,6,7],[1,0,7,6,5,4,3,2],[2,7,0,5,6,3,4,1],[3,6,5,0,7,2,1,4],
                    [4,5,6,7,0,1,2,3],[5,4,3,2,1,0,7,6],[6,3,4,1,2,7,0,5],[7,2,1,4,3,6,5,0]])
    return E / (1 - nu**2) * k[idx]

def cantilever_tip(nely, L=4.0, H=1.0, P=1.0):
    """Plane-stress Q4 cantilever, square elements, unit thickness, E=1, nu=0.3."""
    nelx = int(round(L / H)) * nely
    KE = ke()
    nod = np.arange((nelx + 1) * (nely + 1)).reshape(nely + 1, nelx + 1, order="F")
    edof = (2 * nod[:-1, :-1] + 2).flatten(order="F")[:, None] + \
           np.array([0, 1, 2*nely + 2, 2*nely + 3, 2*nely, 2*nely + 1, -2, -1])[None, :]
    iK = np.repeat(edof, 8, axis=1).ravel(); jK = np.tile(edof, (1, 8)).ravel()
    sK = np.tile(KE.ravel(), edof.shape[0])
    ndof = 2 * (nelx + 1) * (nely + 1)
    K = coo_matrix((sK, (iK, jK)), shape=(ndof, ndof)).tocsc()
    left = nod[:, 0]
    fixed = np.concatenate([2 * left, 2 * left + 1])                    # clamp x = 0
    right = nod[:, -1]
    F = np.zeros(ndof)
    w = np.full(nely + 1, 1.0 / nely); w[[0, -1]] *= 0.5                  # consistent end shear
    F[2 * right + 1] = -P * w
    free = np.setdiff1d(np.arange(ndof), fixed)
    U = np.zeros(ndof); U[free] = spsolve(K[free][:, free], F[free])
    return -np.mean(U[2 * right + 1]), nelx * nely, H / nely

res = [cantilever_tip(n) for n in (2, 4, 8, 16, 32)]
print("elements   h        tip deflection")
for d, ne, h in res:
    print(f"{ne:7d}  {h:7.4f}  {d:12.4f}")

# Grid convergence on the three finest meshes (constant refinement ratio r = 2)
f1, f2, f3 = res[4][0], res[3][0], res[2][0]       # fine, medium, coarse
r = 2.0
p = np.log(abs((f3 - f2) / (f2 - f1))) / np.log(r)
f_ext = f1 + (f1 - f2) / (r**p - 1)
Fs = 1.25
gci_fine = Fs * abs((f1 - f2) / f1) / (r**p - 1)
print(f"observed order p = {p:.3f}")
print(f"Richardson extrapolated value = {f_ext:.4f}")
print(f"GCI (fine mesh, Fs=1.25) = {100*gci_fine:.3f} %")
print(f"Euler-Bernoulli: {1.0*4.0**3/(3*1.0*(1.0/12)):.2f}; Timoshenko (kappa=5/6): "
      f"{256 + 4.0/((5/6)*(1/(2*1.3))*1.0):.2f}")
```

**Output**

This output came from one run (NumPy and SciPy sparse solvers). Last digits can vary slightly across versions and platforms.

```text
elements   h        tip deflection
     16   0.5000      236.1536
     64   0.2500      258.2557
    256   0.1250      264.8094
   1024   0.0625      266.6021
   4096   0.0312      267.0887
observed order p = 1.881
Richardson extrapolated value = 267.2699
GCI (fine mesh, Fs=1.25) = 0.085 %
Euler-Bernoulli: 256.00; Timoshenko (kappa=5/6): 268.48
```

**Reading the output**

- The coarsest mesh underestimates tip deflection by about 12 percent relative to the extrapolated value, which shows how stiff coarse low-order meshes are. The finest mesh is within about 0.1 percent.
- The observed order of 1.88 is close to the theoretical order of 2 for displacement with bilinear elements, which supports the claim that the solutions are in the asymptotic range.
- The extrapolated value (267.27) lies between Euler–Bernoulli beam theory (256) and the Timoshenko estimate (268.48). Beam theories are approximations of the 2D elasticity problem, so agreement within a few tenths of a percent with the shear-corrected beam is a reasonable sanity check, not an exact match.

### Level 2: High-Fidelity Structural Re-Analysis

Re-run the reconstructed geometry in a more realistic model than the optimizer used.

| Check | What It Captures | AM-Specific Points |
| --- | --- | --- |
| Linear static, refined mesh | Peak stress, deflection, load paths | Use quadratic elements; refine at junctions and fillets |
| Nonlinear static | Plasticity, large deformation, contact, preload | Some AM alloys show strong anisotropy and different as-built versus heat-treated yield |
| Linear buckling | Slender member and thin-wall stability | Optimized struts and thin webs can be buckling-critical |
| Nonlinear buckling | Imperfection sensitivity | As-built waviness and dimensional offsets act as imperfections |
| Modal and dynamic | Natural frequencies, harmonic or random response | Mass distribution changes with as-built density and lattice effective properties |
| Fatigue | Life under cyclic load | Surface roughness, subsurface defects, residual stress, and orientation dominate |
| Thermal and thermo-mechanical | Temperature, expansion mismatch | Thermal conductivity can be lower and anisotropic in as-built material |
| Impact and crash | Energy absorption | Strain-rate effects and defect sensitivity |
| Creep and relaxation | High-temperature service | Material data must match the process route |

#### Safety Factor and Margin of Safety

The safety factor against yield is:

$$SF = \frac{\sigma_y}{\sigma_{vm,\max}}$$

The **margin of safety**, which accounts for a required design factor $FS$ (for example from a standard or customer), is:

$$MS = \frac{S_{allow}}{FS \cdot S_{applied}} - 1$$

A non-negative margin means the requirement is met. Report the margin for every failure mode and load case, and identify the governing combination.

#### Fatigue Screening

Common screening relations (confirm applicability to your material and standard):

The Basquin stress-life relation describes the high-cycle regime:

$$\sigma_a = \sigma_f' \,(2N_f)^{b}$$

Where $\sigma_a$ is stress amplitude, $N_f$ cycles to failure, $\sigma_f'$ the fatigue strength coefficient, and $b$ the fatigue strength exponent. The Goodman mean-stress correction with factor of safety $n$ is:

$$\frac{\sigma_a}{S_e} + \frac{\sigma_m}{S_{ut}} = \frac{1}{n}$$

Where $S_e$ is the endurance limit, $S_{ut}$ the ultimate strength, and $\sigma_m$ the mean stress. For AM parts, a defect-based estimate such as the Murakami $\sqrt{\text{area}}$ model is often used to bound the fatigue limit from the largest defect size:

$$\sigma_w \approx \frac{C\,(HV + 120)}{\left(\sqrt{\text{area}}\right)^{1/6}}$$

Where $HV$ is Vickers hardness (kgf/mm²), $\sqrt{\text{area}}$ is in micrometers, and $C$ depends on defect location (about 1.43 for surface, 1.56 for internal, and 1.41 for near-surface defects). [Inference] Treat this relation as a screening estimate. Real AM fatigue life is dominated by surface condition, defect population, and residual stress, so use test data for the actual process, material, orientation, and surface finish.

#### Typical Findings That Trigger Iteration

- Peak stress at junctions or fillets above the allowable (add fillets, shape optimization, or local thickening).
- Slender compression members with buckling factors below the requirement (shorten, brace, thicken, or re-run with a buckling constraint).
- Loss of stiffness after reconstruction compared with the optimizer's predicted compliance (re-thicken, reduce smoothing, or adjust the threshold).
- Missing load case results in a failure at an unmodeled load direction (add the load case and re-optimize).

### Level 3: Geometry and Manufacturability Validation

Check that the reconstructed shape can be printed, post-processed, and inspected.

| Check | Method | Corrective Actions |
| --- | --- | --- |
| Minimum wall, strut, and rib thickness | Distance-transform thickness analysis; build-preparation wall checker | Thicken, merge, raise minimum member size in the optimizer |
| Overhang angle versus build direction | Face-normal analysis | Reorient, add chamfers or teardrop holes, add supports |
| Trapped powder or resin | Void connectivity analysis | Add drain or vent holes, open cavities |
| Gaps and clearances | Minimum-distance analysis | Increase clearance, plan post-machining |
| Build volume and nesting | Bounding box, packing check | Reorient, split, redesign |
| Surface quality on critical faces | Orientation study | Put critical faces vertical or up-facing; add machining stock |
| Dimensional accuracy | As-built compensation model | Offsets, scaling, post-machining |
| Reconstruction deviation | Surface-to-surface comparison | Reduce smoothing, add mesh resolution, refit |

#### Orientation Dependence

For a given orientation, the build direction affects supports, surface roughness, anisotropic strength and ductility, and distortion. Evaluate a short list of candidate orientations for each design iteration, and treat orientation as part of the design record.

### Level 4: Process and Material Validation

#### Process Simulation

Thermo-mechanical process simulation predicts distortion, residual stress, support loads, and recoater-collision risk. Typical findings and actions:

| Finding | Typical Action |
| --- | --- |
| Large warpage on thin, wide features | Change orientation, add or modify supports, add ribs, apply compensation |
| High residual stress at thick-thin transitions | Smooth transitions, change scan or support strategy, plan stress relief |
| Support failure or detachment | Redesign supports, add contact points |
| Part rises into the recoater | Reorient, add support, reduce overhang area |

Distortion compensation applies an inverse shape correction, iterating until the predicted built shape meets the tolerance. [Inference] Predictions depend on calibration, so confirm them with a test build before relying on them.

#### Material and Defect Validation

- **Witness coupons and build-plate coupons:** tensile, fatigue, and hardness specimens built alongside the part in the same build (including multiple locations and orientations), because properties vary across the build plate.
- **Defect characterization:** computed tomography (CT), metallography, and density measurement to quantify porosity, lack-of-fusion, and cracking.
- **Heat treatment and hot isostatic pressing (HIP):** validate that the post-process route produces the assumed properties, and that distortion from heat treatment is acceptable.
- **Surface condition:** roughness measurement on functional surfaces, and the effect of finishing steps.
- **Powder and process control:** powder lot traceability, machine parameters, and in-situ monitoring where available.

#### Statistical Allowables

Design strengths for critical parts should be derived from a statistically meaningful data set. A one-sided tolerance limit has the form:

$$x_{basis} = \bar{x} - k\,s$$

Where $\bar{x}$ is the sample mean, $s$ the sample standard deviation, and $k$ a factor that depends on sample size, distribution assumption, and the required basis. By common convention, **B-basis** is the value exceeded by 90 percent of the population with 95 percent confidence, and **A-basis** is the value exceeded by 99 percent of the population with 95 percent confidence. [Unverified] Exact definitions, required sample sizes, and accepted statistical methods depend on the governing standard or certifying authority, so confirm them for your industry.

### Level 5: Physical Testing and Correlation

#### Test Planning

Use the building-block hierarchy (see the pyramid above). A typical plan:

1. **Material characterization:** tensile and fatigue coupons in the relevant orientations and post-processing states.
2. **Detail tests:** joints, lattice cells, notched specimens, thin-wall features.
3. **Subcomponent tests:** the highest-risk region under realistic loading.
4. **Full-scale test:** limit and ultimate loads, and fatigue where required.

Measurement methods include strain gauges at predicted hot spots, digital image correlation (DIC) for full-field strain, modal testing for frequencies and mode shapes, thermal imaging, and CT or 3D scanning before and after loading.

#### Correlation Metrics

The percentage difference between test and prediction is:

$$\varepsilon = \frac{y_{test} - y_{pred}}{y_{test}} \times 100\%$$

For mode shapes, the **Modal Assurance Criterion (MAC)** compares an analytical mode $\boldsymbol{\phi}$ with a measured mode $\boldsymbol{\psi}$:

$$MAC = \frac{\left|\boldsymbol{\phi}^{T}\boldsymbol{\psi}\right|^{2}}{\left(\boldsymbol{\phi}^{T}\boldsymbol{\phi}\right)\left(\boldsymbol{\psi}^{T}\boldsymbol{\psi}\right)}$$

A MAC near 1 means the shapes agree, and a value near 0 means they are unrelated. [Inference] Acceptance limits for $\varepsilon$ and MAC are project-specific. Many teams treat frequency differences of a few percent and MAC above roughly 0.9 as good agreement, but this should be set by the program and its risk level.

#### Model Updating

When tests disagree with the model, identify the cause before changing numbers:

| Symptom | Possible Cause | Response |
| --- | --- | --- |
| Test stiffer than predicted | Conservative material data, ignored stiffening, over-compliant boundary conditions | Check boundary conditions and coupon-derived modulus |
| Test more flexible than predicted | As-built thinner members, porosity, lower effective modulus, loose joints | Measure as-built dimensions and density; update model |
| Failure away from predicted hot spot | Missing load path, unmodeled defect, surface condition | Review load cases and CT data |
| Early fatigue failure | Surface roughness, defects, residual stress | Add finishing or HIP, update fatigue assumptions |
| Frequency shift | Mass or stiffness error, boundary conditions | Update mass and constraint model |

Update only parameters that are physically justified and independently measurable, and keep the updated model under version control.

### Uncertainty and Robustness

A design that passes at nominal values may still fail frequently when loads, material strength, and dimensions vary. Quantify this with a Monte Carlo study. For $N$ samples, the failure probability estimate and its standard error are:

$$P_f = \frac{1}{N}\sum_{i=1}^{N}\mathbb{1}\left[g_i \le 0\right], \qquad SE \approx \sqrt{\frac{P_f\,(1-P_f)}{N}}$$

Where $g$ is a limit-state function (negative or zero means failure). The reliability index is $\beta=\Phi^{-1}(1-P_f)$, where $\Phi^{-1}$ is the inverse standard normal cumulative distribution function.

#### Example: Validation Gate and Robustness Study

The first part of the script applies a rule-based **validation gate** to three design iterations. The second part runs a Monte Carlo robustness check of a critical member's safety factor, with variability in yield strength (5 percent coefficient of variation), applied load (10 percent), and an as-built diameter offset (mean −0.05 mm, standard deviation 0.03 mm). The numbers are illustrative.

```python
import numpy as np

# ---------- 1) Validation gate over design iterations ----------
criteria = {                       # metric: (comparison, limit)
    "min_safety_factor":   (">=", 2.0),
    "buckling_lambda":     (">=", 1.5),
    "stiffness_retention": ("<=", 1.05),     # c_recon / c_opt
    "max_deviation_mm":    ("<=", 0.30),
    "min_thickness_mm":    (">=", 0.80),
    "mass_g":              ("<=", 380.0),
}
iterations = [
    {"id": "v1", "min_safety_factor": 1.62, "buckling_lambda": 2.10, "stiffness_retention": 1.12,
     "max_deviation_mm": 0.41, "min_thickness_mm": 0.62, "mass_g": 351.0},
    {"id": "v2", "min_safety_factor": 2.05, "buckling_lambda": 1.38, "stiffness_retention": 1.04,
     "max_deviation_mm": 0.27, "min_thickness_mm": 0.85, "mass_g": 366.0},
    {"id": "v3", "min_safety_factor": 2.21, "buckling_lambda": 1.74, "stiffness_retention": 1.03,
     "max_deviation_mm": 0.24, "min_thickness_mm": 0.88, "mass_g": 372.0},
]
ops = {">=": lambda a, b: a >= b, "<=": lambda a, b: a <= b}
for it in iterations:
    fails = [k for k, (op, lim) in criteria.items() if not ops[op](it[k], lim)]
    status = "PASS" if not fails else "FAIL -> " + ", ".join(fails)
    print(f"{it['id']}: {status}")

# ---------- 2) Monte Carlo robustness of the critical-member safety factor ----------
rng = np.random.default_rng(42)
N = 200_000
def robustness(d_nom):
    Sy = rng.normal(900.0, 0.05 * 900.0, N)            # yield strength [MPa], 5 % CoV
    P  = rng.normal(1500.0, 0.10 * 1500.0, N)          # applied load [N], 10 % CoV
    d  = d_nom + rng.normal(-0.05, 0.03, N)            # as-built diameter offset [mm]
    sigma = P / (np.pi * d**2 / 4.0)                   # axial stress [MPa]
    g = Sy / sigma - 2.0                               # failure if SF < 2.0
    pf = np.mean(g <= 0.0)
    return pf, np.sqrt(pf * (1.0 - pf) / N), np.mean(Sy / sigma)
print("\nd_nom [mm]   mean SF    P(SF<2)     std. error")
for d_nom in (2.0, 2.2, 2.4, 2.6):
    pf, se, msf = robustness(d_nom)
    print(f"{d_nom:9.2f}  {msf:8.3f}  {pf:10.5f}  {se:10.5f}")
```

**Output**

```text
v1: FAIL -> min_safety_factor, stiffness_retention, max_deviation_mm, min_thickness_mm
v2: FAIL -> buckling_lambda
v3: PASS

d_nom [mm]   mean SF    P(SF<2)     std. error
     2.00     1.810     0.82093     0.00086
     2.20     2.201     0.22482     0.00093
     2.40     2.631     0.00747     0.00019
     2.60     3.096     0.00002     0.00001
```

**Reading the output**

- Iteration v1 fails four gates. Iteration v2 repairs those four but introduces a new failure (the buckling factor falls to 1.38), which is a typical oscillation when one fix removes stiffness elsewhere. Iteration v3 passes every gate, so the gate acts as an objective stopping criterion.
- In the Monte Carlo study, a nominal diameter of 2.2 mm gives a mean safety factor of 2.20, which looks acceptable. Even so, about 22 percent of samples fall below the required factor of 2.0. At 2.4 mm the failure probability drops below 1 percent, and at 2.6 mm it is negligible.
- The message is that a nominal safety factor slightly above the requirement does not guarantee robustness. The scatter in material, load, and as-built dimensions needs to be included, and how much margin is enough is a decision for the program's reliability target.

### Iteration Strategy

#### Mapping Failures to Corrective Actions

| Validation Finding | Likely Root Cause | Where to Re-Enter the Loop |
| --- | --- | --- |
| Peak stress too high at junctions | Sharp transitions from reconstruction | Add fillets; shape optimization; increase local thickness; smaller smoothing |
| Stiffness below target after reconstruction | Threshold, smoothing, or decimation removed material | Revisit threshold, re-thicken members, reduce smoothing |
| Buckling factor too low | Slender compression members | Add bracing, shorten spans, increase diameter, add buckling constraint in the optimizer |
| Fatigue life too short | Surface roughness, defects, stress concentration | Finish critical surfaces, add HIP, reduce stress concentration, change orientation |
| Thin features not printable | Minimum member size too small | Raise minimum size in the optimizer, merge or remove members |
| Unsupported overhangs | Build direction mismatch | Reorient, add overhang constraint, add chamfers or teardrop holes |
| Excess distortion or residual stress | Geometry or support strategy | Compensate shape, add ribs or supports, change orientation, adjust process plan |
| Trapped powder | Closed cavities | Add vent and drain holes |
| Dimensional deviation | Process shrinkage and offsets | Apply compensation; add machining stock |
| Test result lower than prediction | Model assumptions or as-built variability | Update material data, include defects and dimensional offsets, add load cases |
| Mass or cost above target | Over-conservative margins or inefficient layout | Re-run optimization with updated constraints, apply size optimization to non-critical members |

#### Controlling the Loop

A disciplined loop prevents endless redesign and lost traceability.

1. **Define gates before starting.** Put each requirement into an objective pass/fail criterion with a numeric limit (as in the gate script above).
2. **Fix the most severe failure modes first,** then re-run the complete gate, because a fix can create a new failure.
3. **Use sensitivities and Pareto trade-offs** to choose which variables to change. For example, thickening a member that carries little of the failing load wastes mass.
4. **Limit the number of simultaneous changes** where practical, so that the effect of each change can be identified.
5. **Set an iteration budget** and escalate (change concept, relax requirement, or change process) if the budget is exhausted.
6. **Stop only when all gates pass and improvement has flattened.** A convenient relative improvement measure for objective $J$ is:

$$\Delta_k = \frac{\left|J_k - J_{k-1}\right|}{\left|J_{k-1}\right|}$$

Stop when $\Delta_k$ is below a tolerance and every gate passes. [Inference] The tolerance should reflect the cost of another iteration compared with the expected gain.

7. **Freeze configuration for qualification.** After the design is released to qualification builds, changes follow formal change control.

#### Choosing the Loop to Re-Enter

- **Numerical failures** (non-converged mesh, wrong boundary conditions) re-enter at Level 1.
- **Structural shortfalls** re-enter at geometry editing, often through shape and size optimization rather than a new topology run.
- **Printability failures** re-enter at orientation, constraints, or reconstruction.
- **Process failures** re-enter at compensation, supports, or process parameters.
- **Test discrepancies** re-enter at model updating, and the design changes only if the model update shows a real shortfall.
- **Requirement changes** (new load cases, new environment) re-enter at the optimization problem definition.

### Documentation and Traceability

Record each iteration so that the design history can be reconstructed and audited.

| Record Item | Contents |
| --- | --- |
| Design identifier and version | Unique ID, parent version, date, author |
| Inputs | Requirements, load cases, constraints, material and process specifications, software versions |
| Geometry state | CAD or mesh file with checksum, reconstruction parameters (threshold, smoothing, tolerances) |
| Analysis results | Mesh convergence study, margins of safety per load case and failure mode, buckling and fatigue results |
| Manufacturing data | Orientation, support strategy, process-simulation results, build parameters |
| Material and process evidence | Coupon results, CT or defect data, heat-treatment records |
| Test evidence | Test plan, instrumentation, raw data, correlation results |
| Decisions | Failures found, corrective actions chosen, rationale, approvals |
| Status | Gate results (pass/fail per criterion) and open issues |

### Tools

Capabilities change between releases, so confirm them in the documentation for your version.

| Task | Typical Tools |
| --- | --- |
| Structural re-analysis | General-purpose finite element packages (linear, nonlinear, buckling, modal, fatigue) |
| Mesh convergence and scripting | Solver scripting interfaces; Python with NumPy and SciPy |
| AM process simulation | Dedicated metal and polymer AM simulation packages |
| Build preparation and thickness analysis | Industrial build-preparation suites |
| Geometry comparison | 3D scanning with deviation-analysis software; CT-based dimensional analysis |
| Defect inspection | Computed tomography, metallography, density measurement |
| Test instrumentation | Strain gauges, DIC systems, accelerometers and modal-testing systems |
| Uncertainty quantification | Monte Carlo or sampling tools in optimization frameworks (for example Dakota, OpenMDAO, commercial design-exploration tools) |
| Traceability | PLM and requirements-management systems, version control for scripts and models |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Trusting the optimizer's stress or stiffness numbers | Missed failure modes | Re-analyze the reconstructed geometry at higher fidelity |
| No mesh convergence study | Unreliable peak stress and stiffness | Run at least three systematic refinements and report GCI |
| Using singular peak stress for strength checks | False failures or false confidence | Remove singularities or use accepted hot-spot methods |
| Missing load cases | Failure under unmodeled loads | Maintain a load-case register and review it at each iteration |
| Handbook material data for AM | Over-predicted strength | Use process-, orientation-, and heat-treatment-specific data |
| Ignoring as-built dimensions and roughness | Thinner members and early fatigue failures | Include dimensional offsets and surface knockdowns |
| Checking only nominal margins | High failure probability under scatter | Run robustness or reliability analysis |
| Fixing one failure and breaking another | Oscillating iterations | Re-run the complete gate after every change |
| Updating the model to match one test | Overfitted, unphysical parameters | Update only measurable parameters; validate on independent tests |
| Weak configuration control | Cannot reproduce or defend the design | Version everything and keep a change log |
| Skipping process simulation or test builds | Late build failures or distortion | Simulate and run trial builds before qualification builds |
| Treating validation as a final step | Late, costly redesign | Validate early with low-cost levels and iterate often |

**Key Points**

- Optimized geometry is a proposal. Validation tests it against realistic models, manufacturing limits, and physical evidence.
- Verification (equations solved correctly), validation (right model and inputs), and qualification (approved for use) are different activities, and all are needed.
- Start with numerical verification: units, reactions, rigid-body modes, mesh convergence with Richardson extrapolation and GCI, and removal of stress singularities.
- Re-analyze the reconstructed geometry for strength, stability, fatigue, dynamics, and thermal behavior using AM-appropriate material data.
- Validate manufacturability (thickness, overhangs, trapped volumes, orientation) and process effects (distortion, residual stress, defects) before building.
- Use a building-block test strategy and quantitative correlation metrics, and update models only with physically justified, measurable parameters.
- Include uncertainty. A nominal safety factor above the requirement can still hide a substantial failure probability once material, load, and as-built dimensional scatter are considered.
- Make iteration disciplined: objective gates, root-cause-based corrective actions, re-running the complete gate after every change, an iteration budget, and full traceability.

**Conclusion**

Design validation and iteration close the loop between an optimized concept and a certified, printable part. Evidence is gathered at increasing levels of cost and realism: numerical verification, high-fidelity analysis, manufacturability and process validation, and physical testing. Failures are mapped to specific corrective actions and the loop is re-run until every pre-defined gate passes with adequate robustness. Treating validation as a documented, repeatable process, instead of a final check, is what turns a good optimization result into a reliable product.

**Related Topics**

- Verification and validation standards for computational modeling
- Grid convergence methods and error estimation in finite element analysis
- Fatigue of additively manufactured metals: surface, defects, and residual stress
- Nonlinear buckling and imperfection sensitivity
- Residual stress measurement and distortion compensation
- Computed tomography inspection and defect acceptance criteria
- Statistical allowables, A-basis and B-basis derivation
- Reliability-based and robust design optimization
- Model updating and Bayesian calibration
- Digital image correlation and modal testing for model correlation
- Qualification and certification of AM parts by industry
- Configuration management and digital thread for AM
- Closed-loop process monitoring and in-situ quality assurance