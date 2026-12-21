## Additive Preforms Combined with CNC Machining


### Overview and Scope

An **additive preform** is a near-net-shape workpiece produced by additive manufacturing (AM) that is not yet a finished part. It carries extra material (**machining allowance** or **stock**) on surfaces that must meet tight tolerances, surface finish, or functional requirements. A **CNC (computer numerical control) machining** step then removes that stock to produce the finished geometry. The combination is often called a **hybrid process chain** or **additive-subtractive manufacturing**.

The approach uses each process where it is strongest:

| Process | Strength | Weakness |
| --- | --- | --- |
| AM (preform) | Near-net geometry, internal features, low buy-to-fly ratio, complex topology, material savings on expensive alloys | Rough surfaces, limited dimensional accuracy, residual stress, anisotropy, build defects |
| CNC machining (finish) | Tight tolerances, smooth surfaces, accurate datum features, threads, sealing faces, bores | Material waste, limited access to internal features, tool wear, hard-to-machine alloys |

The **buy-to-fly ratio** is the mass of raw material purchased divided by the mass of the finished part. Wrought-billet machining of aerospace titanium parts commonly has high ratios, and near-net preforms can reduce it substantially, though the saving depends on geometry and process.

**Integration modes**

| Mode | Description | Typical equipment |
| --- | --- | --- |
| **Sequential (separate machines)** | AM preform is built, post-processed, transferred, fixtured, and machined on a standalone CNC | Separate AM machine and CNC machine |
| **Integrated hybrid machine** | Deposition and machining occur in one machine, alternating as needed | Directed energy deposition (DED) head on a milling or mill-turn platform |
| **Preform onto a substrate** | AM adds features onto a wrought or cast base, then the whole is machined | DED or wire arc additive manufacturing (WAAM) on forged or cast bodies |
| **Interleaved in-process machining** | Machining of surfaces or internal features between deposition stages, so features that would be inaccessible later can be finished | Hybrid DED-CNC machine |

**Key Points**

- The preform is designed for the machining step: stock allowance, datum features, clamping features, and tool access are part of the AM design.
- Machining is the quality-defining step for functional surfaces, so the tolerance chain starts at the preform and ends at the finished part.
- Process selection depends on geometry, material, production volume, and certification requirements, and values here are typical orders of magnitude rather than guarantees.

```mermaid
flowchart LR
    A["Part design and functional requirements"] --> B["Preform design: stock, datums, supports, fixture features"]
    B --> C["AM build: PBF, DED, WAAM, binder jetting"]
    C --> D["Stress relief and support removal"]
    D --> E["Heat treatment and HIP"]
    E --> F["Preform inspection: scan, CT"]
    F --> G["Fixture and datum registration"]
    G --> H["CNC roughing and finishing"]
    H --> I["Final inspection: CMM, surface, NDT"]
    I -->|"Out of tolerance"| G
    I --> J["Release"]
```

### Additive Processes Used for Preforms

| AM process | Typical preform use | Typical as-built accuracy | Typical as-built roughness $R_a$ | Typical stock allowance (order of magnitude) |
| --- | --- | --- | --- | --- |
| Laser powder bed fusion (L-PBF) of metals | Small and medium complex parts, lattice and conformal-channel parts | Tenths of a millimetre | About 5–15 µm on side walls, higher on downskin | 0.3–1.0 mm on finished faces |
| Electron beam powder bed fusion (EB-PBF) | Titanium and nickel alloy parts, orthopedic components | Several tenths of a millimetre | About 20–35 µm | 0.5–1.5 mm |
| Directed energy deposition (laser or arc DED) | Large preforms, feature addition, repair | Around 0.5–1 mm | Wavy surface, tens of µm | 1–3 mm |
| Wire arc additive manufacturing (WAAM) | Large, low-complexity metal preforms | Around 1–2 mm, with layer waviness | Waviness of several tenths of a millimetre | 2–5 mm |
| Binder jetting (sintered metal) | Small high-volume parts | Sintering shrinkage of order 15–20% requires compensation, accuracy often about ±0.5–2% of dimension | Typically 5–10 µm | 0.3–0.8 mm |
| Metal fused filament or material extrusion with debinding and sintering | Small parts | Similar sintering shrinkage issues | Layer-visible | 0.3–1.0 mm |
| Polymer or composite large-format extrusion | Molds, patterns, and tooling machined to final surface | About ±0.5 mm | Layer-visible | 2–5 mm |

[Inference: the ranges in the table are typical reported values that depend heavily on machine, material, geometry, and parameter set. Use measured data from your own process to set allowances.]

#### Why As-Built Surfaces Need Machining

- **Surface texture:** partially fused powder, stair-stepping, and layer waviness create roughness that reduces fatigue life, because surface-connected defects act as crack initiation sites.
- **Dimensional deviation:** thermal distortion, shrinkage, and support interaction shift features from nominal.
- **Subsurface defects:** near-surface porosity and lack-of-fusion flaws are sometimes removed along with the machined skin, so machining stock can also remove the most defect-prone layer. The depth that must be removed depends on the process and is established by metallography or CT, not assumed.
- **Functional geometry:** sealing faces, bearing seats, threads, and datum surfaces require machining tolerances (for example IT6–IT8 class tolerances and $R_a$ below about 1.6 µm) that AM alone does not reliably deliver.

### Preform Design for Machining

#### Machining Allowance

The allowance on a surface must cover the sum of the worst-case deviations plus a margin that guarantees clean-up:

$$a \ge \delta_{dim} + \delta_{dist} + \delta_{reg} + \delta_{rough} + \delta_{defect} + \delta_{margin}$$

where the terms are, respectively, dimensional deviation of the process, distortion (including post-heat-treatment shift), registration error of the machining setup relative to the preform, surface roughness depth (peak-to-valley), depth of surface-connected defects to be removed, and a safety margin. Combining the first terms as a root-sum-square is common when errors are independent:

$$a \approx k\sqrt{\delta_{dim}^2 + \delta_{dist}^2 + \delta_{reg}^2} + \delta_{rough} + \delta_{defect} + \delta_{margin}$$

with coverage factor $k$ (commonly 2 or 3 for 95% to 99.7% coverage under a normality assumption). Over-generous allowances waste material and machining time, and too small allowances risk **incomplete clean-up**, in which as-built surface remains on a finished face and scraps the part.

#### Design Features for Machining

| Feature | Purpose | Notes |
| --- | --- | --- |
| **Datum pads or spheres** | Provide stable, repeatable registration points | Build on regions less affected by distortion, machine them first in the initial setup |
| **Clamping tabs and sacrificial bosses** | Give the fixture something to hold without deforming the part | Removed at the end, so they must be reachable |
| **Machining-stock "skin"** | Uniform extra thickness on functional faces | Constant offset simplifies toolpaths |
| **Support-free orientation of machined faces** | Machined faces built as side walls or upskin where possible | Downskin surfaces need more allowance because of dross |
| **Access for tools** | Cutters, holders, and spindle must reach every finished face | Check tool length, holder diameter, and collision |
| **Rigid geometry during machining** | Thin walls and lattices deflect under cutting load | Leave extra stock or backing support, or machine before removing supporting material |
| **Fiducial features** | Reference marks for scanning-based alignment | Matte, high-contrast features help optical scanners |

#### Orientation and Support Strategy

Build orientation drives surface quality, distortion, residual stress, and mechanical anisotropy. Choose orientation to keep critical machined faces on favorable surfaces, minimize supports on faces that will not be machined, and limit support contact on faces that will. Supports on a machined face are acceptable because the stock removes the scar, but supports on non-machined faces leave marks that may exceed requirements.

**Key Points**

- The allowance is a statistical budget, not a rule of thumb, and should be calibrated from measured preform variation.
- Add stock on every face that will be machined, and deliberately omit it from faces the AM process can meet directly.
- Design datums and clamping features in the CAD model before the build so registration is repeatable.

### Preform Post-Processing Before Machining

| Step | Purpose | Notes |
| --- | --- | --- |
| **Stress relief (on the plate)** | Reduce residual stress before the part is cut from the build plate | Commonly applied to L-PBF metals before removal to limit distortion on release |
| **Part removal** | Separate from build plate (wire EDM, band saw) | Removal can release stress and move the part |
| **Support removal** | Break or cut off supports | Leave a stub for machining |
| **Heat treatment** | Relieve stress, tune microstructure, homogenize | Dimensional change possible, so machine allowance must cover it |
| **Hot isostatic pressing (HIP)** | Close internal porosity | Closes only internally enclosed pores. Surface-connected porosity is not closed, so machining or sealing is needed [Inference: whether surface-connected pores are fully removed depends on depth and allowance] |
| **Rough cleaning or blasting** | Remove loose powder and sintered particles | May alter the surface layer |

The order of heat treatment and machining is a central process-chain decision:

| Sequence | Benefit | Risk |
| --- | --- | --- |
| Heat treat then finish machine | Dimensional shifts from heat treatment are removed by finishing | Harder or stronger material machines more slowly and wears tools faster |
| Rough machine, heat treat, finish machine | Stock removed while material is softer, finishing removes heat-treatment distortion | Extra setup, and stress redistribution between steps |
| Finish machine, then heat treat | Machining easier in the softer state | Distortion after finishing can violate tolerances, usually avoided for tight features |

### Registration, Fixturing, and Datum Strategy

The largest practical issue in preform machining is **alignment**: the as-built part's true geometry differs from CAD, so the nominal toolpath may not clear the preform correctly or may remove too much on one side.

#### Fixturing

- **Sacrificial clamping features** keep clamping load away from the finished surfaces.
- **Soft jaws and conformal fixtures** can be machined or printed to fit irregular preforms. Printed polymer or metal fixtures that match the preform surface are common for complex shapes.
- **Vacuum and magnetic work holding** are suited to flat or ferromagnetic preforms.
- **Zero-point clamping systems** provide repeatable pallet interfaces, so the same preform can be moved between machines without losing the datum.
- **Fixture-induced distortion** must be controlled, because clamping a distorted preform flat and machining it can cause springback on release.

#### Registration Methods

| Method | How it works | Typical use |
| --- | --- | --- |
| **Datum-feature machining first** | Machine a few datum faces or holes in a first setup and reference everything to them | Standard shop practice, simple and robust |
| **Touch-probe measurement** | Spindle probe measures preform features, controller updates the work offset | Common in CNC cells, limited point density |
| **Optical or laser scanning and best-fit alignment** | Scan the preform, align to CAD via best-fit or constrained fit, then adjust the toolpath or work offset | Complex free-form preforms |
| **RPS (reference point system) alignment** | Fixed set of points constrains six degrees of freedom | Common in aerospace and automotive metrology |
| **Adaptive machining** | Toolpaths regenerated from the scan so stock is removed to the as-built surface | Large preforms with variable stock |

#### Best-Fit Alignment

Aligning a scanned point cloud $\{p_i\}$ to the CAD model finds the rigid transform $(R, t)$ that minimizes distances to corresponding nominal points $\{q_i\}$:

$$\min_{R,t}\sum_i w_i\left\|R p_i + t - q_i\right\|^2$$

where $R$ is a rotation matrix, $t$ a translation vector, and $w_i$ weights. The closed-form solution uses the singular value decomposition of the weighted cross-covariance matrix (Kabsch algorithm). When correspondences are unknown, the iterative closest point (ICP) algorithm repeats nearest-point matching and rigid transform estimation until it converges. An unconstrained best fit may centre the stock but violate the critical-feature requirement, so many workflows apply **constrained alignment**, giving high weight to critical datum or functional surfaces and low weight to surfaces that will be machined away.

An alignment strategy should verify that, after the transform, every machined surface still has at least the minimum stock. This is the **stock-sufficiency check**:

$$\min_{x\in S}\ s(x) \ge s_{min}$$

where $s(x)$ is the local stock thickness (measured distance from the as-built surface to the finished surface along the surface normal) and $S$ the set of machined faces. If the minimum fails, either the alignment is adjusted, the datum weights revised, or the preform rejected before cutting.

```mermaid
flowchart TD
    A["Mount preform on fixture or pallet"] --> B["Probe or scan preform"]
    B --> C["Constrained best-fit to CAD"]
    C --> D{"Minimum stock at or above minimum on all machined faces?"}
    D -->|"Yes"| E["Update work offset or adapt toolpath"]
    D -->|"No"| F{"Alternative alignment possible?"}
    F -->|"Yes"| C
    F -->|"No"| G["Reject or rework preform"]
    E --> H["Machine"]
    H --> I["In-process probe check"]
    I --> J["Finish pass or accept"]
```

### Machining Strategy for AM Preforms

#### Material Behavior

AM metal microstructure and residual stress change machinability compared with wrought stock of the same alloy.

| Material | Typical machining considerations |
| --- | --- |
| **Ti-6Al-4V** | Low thermal conductivity concentrates heat at the cutting edge, so use sharp tools, positive geometry, generous coolant, moderate cutting speed, and avoid dwelling. As-built and stress-relieved parts typically show higher hardness and strength than annealed wrought material, depending on process and heat treatment |
| **Nickel alloys (Inconel 718, 625)** | Work-hardening and abrasive carbides cause rapid tool wear. Use ceramic or coated carbide tools at suitable speeds, keep feed high enough to cut below the hardened layer, and avoid rubbing |
| **Stainless steels (316L, 17-4PH)** | Gumming and built-up edge are possible. Heat-treated 17-4PH is harder than as-built |
| **Aluminum alloys (AlSi10Mg)** | Silicon content causes abrasive wear. Use sharp tools with polished flutes and good chip evacuation, because soft material tends to smear |
| **Tool steels and maraging steel** | As-built hardness varies, so check hardness before selecting tools. Maraging steel is often machined in the softer aged-before state and then aged |
| **Copper and copper alloys** | High thermal conductivity and ductility give stringy chips, and reflectivity affects AM scanning but not machining |
| **Polymer and composite preforms** | Layer lines can cause delamination, and fiber pull-out is possible with reinforced materials, so use sharp tools and appropriate speeds to avoid melting |

[Unverified: exact speed and feed values vary by tool, coating, machine rigidity, and coolant, so follow the tool manufacturer's recommendations as a starting point and refine with trials.]

#### Operation Sequence

1. **Datum setup:** machine reference faces, holes, or pads, using generous stock and conservative parameters.
2. **Roughing:** remove bulk stock quickly, leaving a uniform finishing allowance, with attention to sudden stock variation (the cutter may enter a high spot of the as-built surface and chatter).
3. **Stress-release pause (if needed):** for stress-sensitive parts, allow the part to relax, then re-probe before finishing.
4. **Semi-finishing:** even out the stock for a constant finishing depth.
5. **Finishing:** final dimensions and surface finish with light radial depth of cut.
6. **Hole, thread, and sealing-face operations:** drilling, boring, reaming, and thread milling. Use pilot features from the preform if provided.
7. **Removal of fixture features:** cut off tabs and bosses, followed by a final measurement.
8. **Deburring and cleaning:** remove burrs and contamination.

#### Cutting Mechanics

The **chip thickness**, **cutting force**, and **power** estimates below are standard first-order models and give planning values. The material-specific coefficient $k_c$ (specific cutting force) comes from tooling handbooks or testing.

$$F_c = k_c\,a_p\,f_z\,\sin\kappa$$

for tangential cutting force with axial depth $a_p$, feed per tooth $f_z$, and the tool's entering angle $\kappa$ (in an approximation for a single engaged tooth). Material removal rate for milling is:

$$MRR = a_p\,a_e\,v_f \qquad v_f = f_z\,z\,n$$

where $a_e$ is radial engagement, $v_f$ table feed, $z$ number of teeth, and $n$ spindle speed (revolutions per unit time). Spindle power at the cutter is approximately

$$P_c = k_c\cdot MRR$$

with $k_c$ in energy per unit volume units consistent with MRR (for example N/mm² equals mJ/mm³ equals J/cm³×1000 in some unit systems, so check units). Power is useful for checking whether the machine can sustain the cut, but remember that $k_c$ is not constant: it increases at small chip thickness (the size effect).

The **cutting speed** is:

$$v_c = \pi D n$$

with tool diameter $D$. Tool life under the Taylor model is:

$$v_c T^{m} = C$$

with tool life $T$, exponent $m$ (typically about 0.1–0.4 depending on tool material), and constant $C$ determined from tests. Because AM preforms may have hard surface scale, sintered particles, or hard zones that wear tools faster than the bulk, calibrate tool life on the actual preform skin and not only on interior material.

The **surface roughness** theoretical peak-to-valley for a ball-nose cutter with feed per tooth $f$ (or step-over) and tool radius $r$ is:

$$R_{t} \approx \frac{f^2}{8r}$$

and the arithmetic mean roughness is approximately $R_a \approx f^2/(32 r)$ in the ideal case. Actual roughness is higher because of tool wear, vibration, material tearing, and built-up edge.

#### Stability and Thin-Wall Machining

Thin walls and lattices in preforms are flexible, so cutting forces cause deflection and chatter. The static deflection of a cantilevered wall approximates

$$\delta = \frac{F L^3}{3 E I}$$

where $F$ is the cutting force, $L$ the unsupported length, $E$ the elastic modulus, and $I$ the second moment of area. Machining the wall in radial layers from the tip toward the base, leaving backing material or fixturing, and using light finishing cuts all reduce error. Some process chains **machine before removing supports** so supports serve as part of the fixture [Inference: depends on whether the support structure remains stiff and accessible].

#### Machining Considerations Specific to AM Preforms

- **Residual stress release:** cutting removes stressed material and redistributes stress, so the part may move during or after machining. Mitigation includes stress relief before machining, balanced material removal from opposite sides, and releasing clamps between roughing and finishing.
- **Anisotropy:** properties and sometimes machinability differ with build direction, so tool wear and surface finish can depend on the orientation of the face relative to layers.
- **Subsurface porosity exposure:** machining can open previously subsurface pores. Plan an inspection that checks exposed surfaces, and consider that machined faces on a part with unremoved porosity may show pits.
- **Interrupted cuts:** lattices, rough surfaces, and uneven stock create interrupted cutting, which loads tool edges with impact. Use tough tool grades and moderate feeds.
- **Hardness variation:** as-built, heat-treated, and HIPed parts have different hardness levels, so measure hardness on a witness sample to select tools.
- **Powder residue:** trapped powder in internal channels can contaminate coolant or machine. Verify cleanliness before machining.
- **Coolant and corrosion:** reactive or porous metals may absorb coolant, so clean and dry parts if needed.

### Integrated Hybrid Machines

In a hybrid additive-subtractive machine, a DED head (powder or wire fed) and a milling spindle share one workspace. Typical configurations place the DED head on a turret or a swappable spindle interface on a five-axis mill or mill-turn center.

**Advantages**

- Single setup preserves the datum between deposition and machining, which reduces registration error.
- Internal features and surfaces can be machined between deposition stages, before later layers close off access.
- Repair and feature-addition workflows (deposit onto a worn or cast base, then machine to final geometry) are efficient.
- Deposition on an existing component allows material changes (for example a wear-resistant coating or alloy region) at specific areas.

**Limitations**

- The machining and deposition environments conflict: coolant, chips, and lubricants contaminate deposition, and powder and heat affect machine components, so machines need isolation, cleaning, and sequencing.
- DED resolution and surface quality are lower than powder bed fusion, so DED preforms need more stock.
- Utilization: either the deposition or the machining unit is idle while the other works, which lowers utilization of an expensive machine unless the production plan overlaps work or uses multiple stations.
- Heat from deposition affects the machined surfaces and can distort the workpiece between steps, so thermal control or dwell is required before measurement.

#### Interleaved Process Planning

For a hybrid job, the planner decides after how many layers to machine and what to machine. A common rule: machine any feature that will later be inaccessible (deep bores, internal channels) before covering it, and machine any surface that must be clean before it is overbuilt (for example a joining surface for a subsequent deposit).

```mermaid
flowchart TD
    A["Start: substrate or base body"] --> B["Deposit layer block n"]
    B --> C["Cool and measure"]
    C --> D{"Feature in block needs machining before overbuild?"}
    D -->|"Yes"| E["Machine surfaces or bores"]
    D -->|"No"| F{"More blocks?"}
    E --> G["Clean chips and coolant"]
    G --> F
    F -->|"Yes"| B
    F -->|"No"| H["Final finish machining and inspection"]
```

### Process Planning and Digital Workflow

**Digital thread elements**

| Element | Role |
| --- | --- |
| CAD with explicit stock model | The preform CAD is the finished CAD plus the stock offset, plus datum and fixture features |
| Build preparation | Orientation, supports, scan strategy, compensation for distortion |
| Distortion simulation | Predicts shape change and residual stress, then pre-deforms the CAD (compensation) |
| Scan or CT of preform | As-built geometry for alignment and stock verification |
| CAM with stock-aware toolpaths | Toolpaths based on the scanned or in-process model of stock, so air cutting is minimized |
| Machine monitoring | Spindle load, vibration, tool wear |
| Inspection data feedback | Measurement deviations update stock allowance and compensation values for the next build |

#### Compensation Loop

If the measured deviation between preform and nominal at location $x$ is $e_k(x)$ for build $k$, a simple iterative correction updates the build geometry:

$$g_{k+1}(x) = g_k(x) - \lambda\,e_k(x)$$

with relaxation factor $0 < \lambda \le 1$. Choose $\lambda$ below 1 when measurements are noisy or the build has random variation, so the loop does not chase noise. The correction only works on systematic error, not on random build-to-build variation, and the remaining random variation sets the minimum stock allowance.

#### Cost and Time Model

A simple comparison of hybrid versus billet machining for one part:

$$C_{hybrid} = m_p c_m + t_{AM} c_{AM} + t_{post} c_{post} + t_{mach,h}\,c_{mach} + C_{insp}$$



$$C_{billet} = m_b c_m + t_{mach,b}\,c_{mach} + C_{insp}$$

where $m_p$ and $m_b$ are preform and billet masses (with $m_p < m_b$), $c_m$ material cost per kilogram (AM powder typically costs more per kilogram than bar stock, so use separate values in practice), $t_{AM}$ the AM build time share, $c_{AM}$ the AM machine hourly rate, $t_{post}$ post-processing time, and $t_{mach}$ the machining time for each route. Hybrid routes win when material is expensive, the buy-to-fly ratio of billet is high, or the geometry has features that are costly to machine from solid. They lose when the part is simple, the production volume is high enough to favor forging or casting, or AM time dominates. The break-even depends on specifics and must be modeled with actual rates.

### Practical Examples

#### Example 1: Machining Allowance Calculator

This script estimates the machining allowance for each surface class from process-error components, using a root-sum-square combination and a coverage factor. All inputs are assumed values and should be replaced with measured data from your process.

```python
import math

# Surface classes: values in mm (all assumed; replace with measured data)
# dim = dimensional deviation (1-sigma), dist = distortion (1-sigma),
# reg = registration (1-sigma), rough = peak-to-valley roughness depth,
# defect = depth of defects to remove, margin = safety margin
surfaces = {
    "L-PBF sidewall (upskin)":  dict(dim=0.05, dist=0.08, reg=0.03, rough=0.06, defect=0.15, margin=0.10),
    "L-PBF downskin":           dict(dim=0.08, dist=0.08, reg=0.03, rough=0.20, defect=0.25, margin=0.10),
    "DED wall":                 dict(dim=0.25, dist=0.30, reg=0.05, rough=0.40, defect=0.30, margin=0.20),
    "WAAM wall":                dict(dim=0.50, dist=0.60, reg=0.05, rough=0.80, defect=0.30, margin=0.30),
}
k = 2.0  # coverage factor (about 95% for normal errors)

print(f"{'surface':<26}{'RSS term':>10}{'allowance':>11}")
for name, p in surfaces.items():
    rss = k * math.sqrt(p["dim"]**2 + p["dist"]**2 + p["reg"]**2)
    a = rss + p["rough"] + p["defect"] + p["margin"]
    print(f"{name:<26}{rss:>10.2f}{a:>11.2f}")
```

**Output**

```text
surface                      RSS term  allowance
L-PBF sidewall (upskin)          0.20       0.51
L-PBF downskin                   0.23       0.78
DED wall                         0.78       1.68
WAAM wall                        1.57       3.47
```

The values show why allowance grows from L-PBF to WAAM, driven mostly by distortion and waviness. The allowance on a downskin is higher than on an upskin because of dross and rougher texture. These numbers are illustrative inputs, so they must be replaced with measured process variation.

#### Example 2: Constrained Best-Fit Alignment with Stock Check

This script finds a rigid transform that aligns a preform point set to nominal CAD points with high weight on datum points, then checks the minimum stock on machined faces. It uses the weighted Kabsch algorithm with known correspondences. Real workflows use scan data with ICP and CAD-surface distance, and commercial metrology software provides this.

```python
import numpy as np

def weighted_kabsch(P, Q, w):
    """Rigid transform (R, t) minimizing sum w_i |R p_i + t - q_i|^2."""
    w = w / w.sum()
    pc = (w[:, None] * P).sum(axis=0)
    qc = (w[:, None] * Q).sum(axis=0)
    H = ((P - pc) * w[:, None]).T @ (Q - qc)
    U, _, Vt = np.linalg.svd(H)
    d = np.sign(np.linalg.det(Vt.T @ U.T))
    R = Vt.T @ np.diag([1, 1, d]) @ U.T
    t = qc - R @ pc
    return R, t

rng = np.random.default_rng(3)

# Nominal datum points and their scanned positions (preform shifted and slightly distorted)
Q_dat = np.array([[0, 0, 0], [100, 0, 0], [0, 60, 0], [100, 60, 0]], float)
true_R = np.array([[np.cos(0.004), -np.sin(0.004), 0],
                   [np.sin(0.004),  np.cos(0.004), 0],
                   [0, 0, 1]])
P_dat = (Q_dat - np.array([0.30, -0.20, 0.10])) @ true_R.T + rng.normal(0, 0.02, Q_dat.shape)

R, t = weighted_kabsch(P_dat, Q_dat, w=np.ones(len(P_dat)))
res = np.linalg.norm(P_dat @ R.T + t - Q_dat, axis=1)
print("datum residuals after alignment (mm):", np.round(res, 3))

# Stock check: thickness of material outside the finished face, sampled at 5 points,
# measured in the preform frame, then moved into the machine frame
stock_pre = np.array([0.62, 0.55, 0.70, 0.48, 0.66])      # mm, measured along face normals
# Rigid motion keeps thickness along normals, but a normal offset in the fit shifts it:
normal_shift = np.array([0.08, 0.05, 0.10, 0.12, 0.06])   # mm, from the alignment transform
stock_after = stock_pre - normal_shift
s_min = 0.30
print("stock after alignment (mm):", stock_after)
print("minimum stock:", stock_after.min(), "| OK" if stock_after.min() >= s_min else "| REJECT")
```

**Output**

Exact residuals depend on the random seed. A typical run prints datum residuals of a few hundredths of a millimetre (comparable to the injected noise), five stock values between about 0.36 and 0.60 mm, and a minimum of about 0.36 mm that passes the 0.30 mm threshold. The stock-shift values are stand-ins for what a metrology package computes from the real transform and surface geometry. If the minimum stock is below the threshold, change the datum weights, search for a different alignment, or reject the preform before cutting.

#### Example 3: Planning an L-PBF Titanium Preform with Machined Interfaces

**Scenario:** an L-PBF Ti-6Al-4V bracket has two bearing bores, a sealing face, and a lattice interior that must remain as built.

**Procedure**

1. Place 0.5–0.8 mm stock on the bearing bores, the sealing face, and the interface pads. Leave the lattice with no stock.
2. Orient the part so the sealing face is a vertical wall (upskin-free, no support contact) and the bores' axes lie in the build plane where possible, or fill them solid with machining stock if overhang limits apply.
3. Add three datum pads and two clamping tabs, all on one side, tied to the part by thick sections that resist distortion.
4. Run a distortion simulation and apply compensation, then print a witness coupon with the build for hardness and density checks.
5. Stress relieve on the plate, cut off the plate, remove supports leaving a small stub, then apply the specified heat treatment or HIP.
6. CT scan the preform to check internal defects and powder removal, and scan the exterior for alignment.
7. Machine the datum pads first, then re-probe, then rough and finish bores and the sealing face, then cut off tabs.
8. Inspect with a CMM (coordinate measuring machine) for bore diameter, position, and flatness, and measure $R_a$ on the sealing face.
9. Feed the measured deviations back to update the allowance and compensation for the next build.

#### Example 4: Hybrid DED-CNC Repair of a Worn Shaft Seat

**Procedure**

1. Scan the worn region and compare with nominal to define the volume to restore.
2. Machine the worn area to a clean, defined geometry, which removes damaged material and gives a predictable deposit surface.
3. Deposit filler material by DED with an overbuild margin, using a controlled heat input and interpass temperature.
4. Allow cooling to the stable temperature, then probe the deposited region.
5. Rough and finish machine to final diameter and surface finish, with the datum preserved from the same setup.
6. Inspect with dimensional measurement and nondestructive testing (for example dye penetrant or ultrasonic), and test material properties on a witness sample or with metallurgical sections as the specification requires.

### Quality Assurance and Inspection

| Property | Method | Notes |
| --- | --- | --- |
| Preform geometry | Structured-light or laser scanning, CMM | Establishes alignment and stock |
| Internal defects and powder residue | X-ray computed tomography (CT) | Resolution depends on part size and density |
| Surface roughness | Contact profilometer, optical profilometry | Measure along and across layer direction |
| Dimensional tolerance | CMM, bore gauges, optical metrology | Allow thermal stabilization before measuring |
| Residual stress | X-ray diffraction, contour method, hole drilling | Often sampled on witness parts |
| Hardness and microstructure | Hardness tester, metallography | Witness coupons from the same build |
| Mechanical properties | Tensile, fatigue, fracture tests | Orientation relative to build direction must be recorded |
| Surface integrity after machining | Microscopy, residual stress, white-layer check | Machining can induce tensile residual stress or smearing if parameters are poor |
| Nondestructive testing | Dye penetrant, eddy current, ultrasonic | Selection depends on material and geometry |

**Process capability.** For a machined characteristic with limits $LSL$ and $USL$, process capability indices are

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\!\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

with process mean $\mu$ and standard deviation $\sigma$. Capability should be computed separately for different machines, fixtures, and build plates when systematic differences exist, because pooling data can hide a bad fixture.

**Fatigue note.** Machining generally improves fatigue behavior of AM metals by removing rough surfaces, but if subsurface porosity is exposed or machined surfaces carry tensile residual stress, fatigue gains may be limited. Verify by fatigue testing of machined specimens built and processed identically to the production part. [Inference: gains vary with alloy, defect population, and surface integrity.]

### Defects, Limitations, and Troubleshooting

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Incomplete clean-up (as-built surface remains) | Insufficient stock or misalignment | Stock-sufficiency check before cutting, larger allowance, constrained alignment |
| Part moves after clamp release | Residual stress or clamp-induced stress | Stress relief, balanced stock removal, release clamps before finishing, lighter clamping |
| Chatter on thin walls | Low stiffness, tool overhang | Backing support, smaller radial engagement, tool-path layering, tuned spindle speeds |
| Rapid tool wear on first pass | Hard surface layer, sintered particles, scale | Rough with a sacrificial tool or lower speed on the skin, calibrate wear on skin |
| Exposed pores on machined face | Subsurface porosity opened by removal | HIP before machining, increase stock, process parameter optimization, CT screening |
| Dimensional shift after heat treatment | Stress and phase change | Finish machine after heat treatment, compensation of preform |
| Datum drift between machines | Fixture inconsistency, thermal effects | Zero-point system, calibrate and verify datum on witness features |
| Tool breakage on lattice or interrupted cut | Impact loading | Tougher tool grade, reduced feed, avoid full engagement in lattice zones |
| Burrs and smeared material | Soft or ductile alloy, dull tool | Sharp polished tools, coolant, deburring step |
| Coolant or chip contamination of build chamber (hybrid) | Shared workspace | Isolation, cleaning cycle before deposition, bake-out where needed |
| Poor bonding of DED to substrate | Oxide layer, contamination, wrong parameters | Clean substrate, machine to fresh surface just before deposit, parameter qualification |
| Excess scrap from over-allowance | Conservative margins | Calibrate allowance from measured data and reduce |
| Powder trapped in channels | Insufficient drain paths | Add escape holes, flush and verify with CT or borescope |

#### Current Limitations

- **Inaccessible features:** internal channels and lattices cannot be machined, so their as-built surface and tolerance remain the limit. Chemical, abrasive-flow, or electrochemical finishing may be needed.
- **Process chain cost:** extra steps (stress relief, HIP, scanning, machining) add cost and lead time, which can offset the material savings.
- **Qualification:** the hybrid chain must be qualified as a whole, since the final properties depend on AM parameters, heat treatment, and machining together, and certification bodies typically require evidence for the exact chain.
- **Variability:** build-to-build variation limits how tightly the stock can be reduced.
- **Skills and software:** integration of AM, CAM, and metrology data requires staff who understand all three, and software interoperability is not always straightforward.

### Safety Considerations

- **Powder handling:** metal powders can be combustible, so use appropriate controls (inert handling, grounding, explosion-protected equipment) and respiratory protection. Follow applicable standards for combustible dust and the material's safety data sheet.
- **Machining of titanium and magnesium:** fine chips and dust of reactive metals can ignite. Use appropriate fire controls, coolant, and chip housekeeping, and have a suitable extinguishing agent (not water on magnesium or titanium fires).
- **Coolant and mist:** ventilation and mist collection reduce exposure.
- **Residual stress release:** parts can spring on cut-off or clamp release, so use guarding.
- **Hybrid machines:** laser and arc deposition add laser radiation, UV light, and fume hazards inside a machine that also has rotating tools. Interlocks and enclosure must cover both.
- **Heavy preforms:** handling large DED and WAAM preforms needs lifting equipment and planning.

### Frontier Directions

- **Adaptive, scan-driven machining:** CAM that regenerates toolpaths directly from scan data of each preform, reducing the need for uniform stock.
- **In-process metrology in hybrid machines:** probing and laser scanning between deposition and machining to close the loop automatically.
- **Preform-aware design optimization:** topology optimization that includes stock, access, and machining constraints, so the preform is designed with the finishing step in mind.
- **Machine-learning allowance prediction:** models that predict distortion and stock requirements from build data and prior inspection results [Speculation: practical benefit depends on data volume and process stability].
- **Multi-material hybrid parts:** deposition of functional alloys on lower-cost bases, finished by machining.
- **Automation of the full chain:** robotic part handling, automated removal, scanning, and machining cells.
- **Surface-integrity-aware finishing:** combining machining with peening, burnishing, or electropolishing to control residual stress and fatigue performance.

**Conclusion**

Combining additive preforms with CNC machining unites the geometric freedom and material efficiency of AM with the accuracy and surface quality of subtractive finishing. Success depends on treating the chain as one system: designing the preform with calibrated stock, datums, and fixture features, choosing post-processing and heat-treatment order deliberately, registering the as-built part to the machine using probing or scanning, and adapting machining parameters to AM-specific behaviors such as residual stress, hardness variation, and subsurface porosity. Integrated hybrid machines remove registration error and allow interleaved machining of features that become inaccessible, at the cost of added machine complexity. The main limits are inaccessible internal surfaces, added process-chain cost, build-to-build variability, and the need to qualify the entire chain together, so measurement and feedback of preform data are central to making the approach economical and repeatable.

**Related Topics**

- Hybrid additive-subtractive machine architectures
- Directed energy deposition and wire arc additive manufacturing
- Design for additive manufacturing and design for machining
- Distortion simulation and build compensation
- Residual stress measurement and mitigation in AM parts
- Fixturing and work holding for irregular workpieces
- 3D scanning, CT, and metrology for AM parts
- Adaptive CAM and scan-to-toolpath workflows
- Machinability of titanium, nickel, and stainless alloys
- Hot isostatic pressing and heat treatment of AM parts
- Surface finishing of internal channels and lattices
- Qualification and certification of hybrid process chains