## Volumetric Additive Manufacturing and Xolography


### Scope and Definitions

**Volumetric additive manufacturing (VAM)** solidifies an entire object, or a large part of it, inside a single vat of photosensitive material, without sequentially building layers, lines or points. Light (or, in some variants, sound) is delivered from outside the vat. The material's nonlinear (thresholded) response turns the delivered energy distribution into a solid.

Three terms from the field are used throughout this reference:

- **Photopolymerization:** light-driven chain-growth or step-growth reaction in which photoinitiator molecules absorb photons, generate reactive species (usually radicals) and convert liquid monomers/oligomers into a crosslinked solid network. The liquid-to-gel transition occurs at a low critical conversion, so it behaves like a threshold.
- **Dose:** the optical energy per unit area absorbed locally, $D(\mathbf r)=\int I(\mathbf r,t)\,dt$.
- **Thresholded response:** the material stays liquid below a critical dose $D_{th}$ and gels above it. Dose thresholds come from oxygen inhibition, added radical scavengers, and the gel point of the network.

Volumetric printing is classified as vat photopolymerization under the ISO/ASTM 52900 terminology (it uses a liquid photopolymer in a vat, selectively cured by light). Its distinguishing feature is that no recoating, peeling or layer stacking is needed.

**Key Points**

- Build times are typically seconds to minutes for centimetre-scale objects, largely independent of object complexity.
- Parts are supportless: the surrounding liquid (or gel) resin holds the object, and enclosed cavities and free-floating or print-in-place elements are possible.
- There are no layer interfaces, so surfaces can be very smooth and the material can be nearly isotropic. Smooth surfaces make direct printing of optical components attractive.
- The main limitations are optical (resolution versus build volume), materials (resin must be transparent enough, with a controlled threshold) and the lack of in-process verification.

### Taxonomy of Volumetric Processes

| Family | How the 3D dose is generated | Photochemistry | Typical scale / notes |
| --- | --- | --- | --- |
| Tomographic VAM (computed axial lithography, CAL) | Many 2D patterns projected from different angles into a rotating vat; doses sum (back-projection) | Single-wavelength photoinitiator plus oxygen/inhibitor threshold | Millimetres to a few centimetres; tens of seconds per build |
| Holographic / multi-view static VAM | A small number of fixed orthogonal projections or holographic light fields intersect | Single wavelength, thresholded | Early demonstration (one-step volumetric printing); limited geometries |
| Xolography | Light sheet at $\lambda_1$ swept through the vat while a projector at $\lambda_2$ displays the cross-section onto the sheet plane | Dual-colour photoinitiator (DCPI); needs both wavelengths simultaneously | Sub-centimetre to dental-model-sized objects in minutes |
| Light-sheet two-step absorption microprinting | Same two-colour intersection principle at micro-scale with a high-NA geometry | Two-colour, two-step absorption | Micro-structures; an alternative to two-photon polymerization |
| Multi-wavelength / upconversion-mediated | Two wavelengths or upconversion particles confine curing | Nonlinear or dual-wavelength chemistry | Research stage |
| Acoustic-holography-based | Sound fields produce localized effects (e.g., cavitation or heating) that trigger curing | Sound-sensitive chemistry | Research stage; light-opaque materials are a motivation |

Two-photon polymerization (2PP) is the established volumetric-in-vat micro-scale process. It writes a voxel at a tightly focused point where two-photon absorption makes the rate proportional to $I^2$. It needs very high peak intensities and serial scanning. Xolography replaces the nonlinear single-beam effect with a chemically engineered two-colour AND-gate, so low-power continuous sources suffice.

### Tomographic VAM (Computed Axial Lithography)

#### Principle

A cylindrical vial of resin rotates at constant angular velocity $\omega$ while a projector displays a time-varying image sequence. Each rotation angle $\theta$ corresponds to one 2D pattern. Because light travels along straight lines through the vat, each pattern deposits dose along every ray, and the vial rotation makes every point in the volume receive contributions from all angles. If the patterns are the Radon transform of the target (suitably filtered), the summed dose is high inside the object and low outside. The thresholded resin then solidifies only the object.

#### Mathematical Model

For a target indicator function $f(x,y,z)\in\{0,1\}$ and a parallel-beam approximation, the projection at angle $\theta$ for each detector coordinate $s$ and height $z$ is the Radon transform:

$$p_\theta(s,z)=\iint f(x,y,z)\,\delta(x\cos\theta+y\sin\theta-s)\,dx\,dy$$

The delivered dose from patterns $P_\theta(s,z)\ge0$ is the back-projection:

$$D(x,y,z)=\int_0^{2\pi}P_\theta(x\cos\theta+y\sin\theta,\,z)\,d\theta$$

An absorbing resin attenuates the beam according to the Beer–Lambert law, $I=I_0e^{-\alpha\ell}$ with $\alpha$ the absorption coefficient and $\ell$ the path length. A more realistic model replaces the line integral with an attenuated one that includes $e^{-\alpha\ell(\mathbf r,\theta)}$ for each ray.

Filtered back-projection (FBP) multiplies each projection by a ramp filter $|\nu|$ in Fourier space before back-projecting. This inverts the Radon transform for the unconstrained case, but the filter produces negative values, and light intensity cannot be negative. Clipping to $P\ge0$ degrades the dose contrast. The practical fix is constrained optimization with a thresholded response model:

$$\min_{P\ge0}\ \Big\|\,\Theta\big(D[P]-D_{th}\big)-f\,\Big\|_2^2,\qquad \Theta(u)=\frac{1}{1+e^{-k u}}$$

where $k$ sets the steepness of the sigmoid, which approximates the resin response. Gradient-based methods update $P$ by adjoint (projection) of the residual and clip to non-negative values. More advanced approaches include object-space optimization (penalizing dose directly in the object domain), 3D ray tracing through the vial and index-matching bath, and hybrid methods that jointly handle absorption and scattering.

#### Number of Projections and Optical Resolution Limit

For an object resolved by $N$ lateral pixels across the vat, sampling theory for tomography requires roughly $N_\theta\approx\tfrac{\pi}{2}N$ projections over the rotation. For $N=600$ pixels, $N_\theta\approx940$. A projector at 60 frames per second yields 900 patterns in one 15-second revolution, so this is feasible with a modest DLP.

Resolution is bounded by the interplay of depth of field and numerical aperture. A pattern must remain sharp throughout the vat diameter $D_v$, so the depth of field $\approx\lambda/\mathrm{NA}^2$ must exceed $D_v$. The lateral resolution is $\delta\approx\lambda/(2\mathrm{NA})$. Combining the two:

$$\mathrm{NA}\lesssim\sqrt{\lambda/D_v}\quad\Rightarrow\quad \delta\gtrsim\tfrac12\sqrt{\lambda D_v}$$

**Example:** for $\lambda=405$ nm and $D_v=10$ mm, $\delta\gtrsim\tfrac12\sqrt{4.05\times10^{-7}\cdot10^{-2}}\ \text{m}\approx32\ \mu\text{m}$. Practical systems with centimetre-scale vats generally report features above roughly 50 µm because of aberrations, resin scattering, radical diffusion and the vial's cylindrical lens effect. Smaller vats improve resolution.

#### Process Window and Quality Metrics

Quality is judged by how well the solidified region matches the target. One common formulation of the process window compares the lowest dose inside the object with the highest dose in the void:

$$\mathrm{PW}=\frac{D_{\min,\text{obj}}-D_{\max,\text{void}}}{D_{\min,\text{obj}}+D_{\max,\text{void}}}$$

A larger $\mathrm{PW}$ means more tolerance to threshold mismatch. A second metric is the Jaccard index (intersection over union) between printed and target voxels:

$$J=\frac{|P\cap T|}{|P\cup T|}$$

#### Physical Effects That Must Be Managed

- **Refraction at the vial:** the cylindrical interface acts as a lens. An index-matching bath, and ray-tracing in the pattern computation, reduce distortion.
- **Absorption and scattering:** high photoinitiator concentration, pigments or fillers attenuate and scatter light, which blurs the dose. Index-matched nanoparticle fillers help for composite resins.
- **Oxygen inhibition and radical diffusion:** dissolved oxygen quenches radicals and defines an induction dose. It supplies the threshold, but if oxygen is replenished during printing the effective threshold drifts. Radical and oligomer diffusion blur features on the order of $\sqrt{2Dt}$.
- **Part motion and sedimentation:** once partially gelled, the object must not drift or sink during rotation. Viscous resins, physical gels (e.g., gelatin-based hydrogels) or density-matched formulations prevent this.
- **Thermal and mass effects:** exothermic polymerization can create convection in low-viscosity resins, which perturbs the dose and displaces the forming gel.

#### Working Example: Thresholded Pattern Optimization (2D Slice)

The following toy code computes patterns for a ring-shaped target slice with a parallel-beam model, comparing clipped FBP with thresholded gradient optimization.

```python
import numpy as np
from scipy.ndimage import rotate

def project(img, angles):
    """Forward projection: rotate, then sum along axis 0."""
    return np.stack([rotate(img, a, reshape=False, order=1).sum(axis=0) for a in angles])

def backproject(sino, angles, n):
    """Adjoint (smear each projection along axis 0, rotate back)."""
    out = np.zeros((n, n))
    for p, a in zip(sino, angles):
        out += rotate(np.tile(p, (n, 1)), -a, reshape=False, order=1)
    return out

def ramp(sino):
    f = np.abs(np.fft.fftfreq(sino.shape[1]))
    return np.real(np.fft.ifft(np.fft.fft(sino, axis=1) * f, axis=1))

def sigmoid(x):
    return 1.0 / (1.0 + np.exp(-x))

def optimize_patterns(target, angles, thr=0.5, k=20.0, iters=80, lr=0.05):
    n = target.shape[0]
    P = np.clip(ramp(project(target, angles)), 0, None)       # clipped FBP start
    scale = 1.0 / backproject(P, angles, n)[target > 0.5].mean()  # object mean dose = 1
    for _ in range(iters):
        D = scale * backproject(P, angles, n)
        R = sigmoid(k * (D - thr))                              # resin response
        g = 2 * (R - target) * R * (1 - R) * k                  # dL/dD
        grad = scale * project(g, angles)                       # adjoint step
        P = np.clip(P - lr * grad / (np.abs(grad).max() + 1e-12) * P.max(), 0, None)
    return P, scale * backproject(P, angles, n)

def iou(D, target, thr=0.5):
    a, b = D > thr, target > 0.5
    return (a & b).sum() / (a | b).sum()

n = 96
yy, xx = np.mgrid[:n, :n] - n / 2
target = ((xx**2 + yy**2 < 30**2) & ~(xx**2 + yy**2 < 12**2)).astype(float)
angles = np.linspace(0, 180, 90, endpoint=False)

P0 = np.clip(ramp(project(target, angles)), 0, None)
D0 = backproject(P0, angles, n); D0 /= D0[target > 0.5].mean()
P, D = optimize_patterns(target, angles)
print("clipped FBP IoU:", round(iou(D0, target), 3), "| optimized IoU:", round(iou(D, target), 3))
```

**Output**

```plaintext
clipped FBP IoU: 0.531 | optimized IoU: 0.999
```

The numbers come from one run of this toy setup. They vary with threshold, steepness $k$, step size and angular sampling. A real system also needs 3D geometry, attenuation, refraction correction, projector gamma and intensity calibration.

### Xolography

#### Principle

Xolography ("linear volumetric 3D printing") is a dual-colour technique introduced by Regehly, Hecht and co-workers and commercialized by xolo GmbH (Berlin) in the Xube printer. A **dual-colour photoinitiator (DCPI)** combines a type II initiation motif with a photoswitch, so it reacts only when exposed to two different wavelengths in sequence.

1. **State A (dormant):** absorbs only the first wavelength $\lambda_1$ and is inert to the second wavelength $\lambda_2$ (this is a design requirement for the molecule).
2. **State B (pre-activated):** formed from A by absorbing $\lambda_1$. It is typically short-lived and relaxes thermally back to A.
3. **State C* (initiating):** formed from B by absorbing $\lambda_2$. It abstracts hydrogen from a co-initiator, creating radicals that start polymerization.

The hardware has three elements:

- A **light sheet** at $\lambda_1$ (UV/violet side), formed by cylindrical optics. The sheet plane is perpendicular to the translation axis.
- A **projector** at $\lambda_2$ (visible), placed orthogonally to the sheet. It focuses the cross-sectional image of the object into the sheet plane.
- A **translation stage** that moves the resin vial through the sheet at velocity $v$. The projected image is updated synchronously with the sheet's position inside the vial.

Polymerization is confined to the thin zone where both wavelengths overlap. The exact wavelengths and DCPI chemistry depend on the system and device generation [Unverified for any particular commercial resin; consult the original paper and manufacturer data].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Xolography geometry: light sheet and orthogonal projection (svg_diagram)</title>
<text x="10" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#888888">Xolography: dual-colour intersection, top view (svg_diagram)</text>
<rect x="250" y="70" width="240" height="190" rx="6" fill="#4a90d9" fill-opacity="0.12" stroke="#888888" />
<text x="370" y="88" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">resin vial (translates along +x)</text>
<rect x="364" y="60" width="12" height="270" fill="#9b6bb5" fill-opacity="0.55" />
<text x="396" y="320" font-family="sans-serif" font-size="11" fill="#888888">light sheet, wavelength 1 (thin in x)</text>
<rect x="30" y="140" width="70" height="70" rx="4" fill="#888888" fill-opacity="0.25" stroke="#888888" />
<text x="65" y="172" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">projector</text>
<text x="65" y="187" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">wavelength 2</text>
<line x1="100" y1="160" x2="364" y2="160" stroke="#d9822b" stroke-width="2" />
<line x1="100" y1="175" x2="364" y2="175" stroke="#d9822b" stroke-width="2" />
<line x1="100" y1="190" x2="364" y2="190" stroke="#d9822b" stroke-width="2" />
<rect x="358" y="155" width="24" height="40" rx="3" fill="#5aa469" fill-opacity="0.7" />
<text x="370" y="232" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">cured cross-section</text>
<text x="170" y="150" font-family="sans-serif" font-size="11" fill="#888888">image focused into sheet plane</text>
<line x1="280" y1="285" x2="440" y2="285" stroke="#888888" stroke-width="2" />
<polygon points="440,280 452,285 440,290" fill="#888888" />
<text x="360" y="304" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">stage motion v</text>
<text x="560" y="165" font-family="sans-serif" font-size="11" fill="#888888">only the overlap of both</text>
<text x="560" y="180" font-family="sans-serif" font-size="11" fill="#888888">wavelengths initiates curing</text>
</svg>

#### Dual-Colour Kinetics

Let $\sigma_1$ be the absorption cross-section of A at $\lambda_1$, $\sigma_2$ that of B at $\lambda_2$, $\phi_1$ and $\phi_2$ the photon fluxes (intensity divided by photon energy), $k_{th}$ the thermal relaxation rate of B back to A, and $\Phi_i$ an effective initiation quantum yield. The simplest rate model is:

$$\frac{d[B]}{dt}=\sigma_1\phi_1[A]-\big(k_{th}+\sigma_2\phi_2\big)[B],\qquad R_i=\Phi_i\,\sigma_2\,\phi_2\,[B]$$

In the quasi-steady state with $\sigma_2\phi_2\ll k_{th}$ and $[A]\approx[A]_0$:

$$R_i\approx\frac{\Phi_i\,\sigma_1\sigma_2}{k_{th}}\,\phi_1\,\phi_2\,[A]_0$$

Initiation is **bilinear** in the two photon fluxes. Light of one colour alone produces essentially no initiation. This is a *linear* two-colour AND-gate, in contrast with two-photon absorption where the rate is proportional to $I^2$ of one beam and requires extreme intensities, typically from femtosecond pulsed lasers. Xolography therefore works with continuous low-power sources, with intensities orders of magnitude lower than 2PP.

The lifetime $1/k_{th}$ is a design variable. It must be long enough for B to be excited by $\lambda_2$ while the resin traverses the sheet, and short enough that a "wake" of pre-activated molecules left behind the sheet does not cure unintentionally under stray $\lambda_2$ light. This is an inference from the rate model rather than a quoted specification [Inference].

#### Timing, Resolution and Throughput

Let $t_s$ be the light-sheet thickness along the motion axis, $v$ the stage velocity and $\Delta z$ the intended slice pitch.

$$\tau=\frac{t_s}{v},\qquad f_{\text{frame}}=\frac{v}{\Delta z},\qquad T_{\text{build}}=\frac{H}{v},\qquad Q_{\max}=A_{\text{proj}}\,v$$

Here $\tau$ is the dwell time of a material point in the sheet, $f_{\text{frame}}$ the required projector frame rate, $H$ the part height, and $Q_{\max}$ the upper bound on build rate with fully filled cross-sections of projected area $A_{\text{proj}}$. Resolution along the motion axis is bounded by $t_s$, and lateral resolution by the projector pixel size in the object plane and the optical quality of the imaging.

**Example (illustrative values, not specifications of any device):**

- $t_s=25\ \mu\text{m}$, $v=1\ \text{mm/s}$, $\Delta z=25\ \mu\text{m}$
- Dwell time: $\tau=25\ \text{ms}$
- Frame rate: $f_{\text{frame}}=1/0.025\ \text{mm}\cdot1\ \text{mm/s}=40\ \text{fps}$
- A $20\ \text{mm}$ tall part: $T_{\text{build}}=20\ \text{s}$
- Projected area $8\times5\ \text{mm}^2=40\ \text{mm}^2$: $Q_{\max}=40\ \text{mm}^3/\text{s}$

The original publication reports build rates in the tens of mm³/s range [Unverified; check the paper for exact figures and conditions].

If a fixed dose $D_{req}$ is needed at $\lambda_2$ for the DCPI in a given resin, then $I_2=D_{req}/\tau$. For $D_{req}=50\ \text{mJ/cm}^2$ (illustrative), $I_2=2\ \text{W/cm}^2$ at $\tau=25$ ms. Because $t_s$ is typically thicker than $\Delta z$, each material point sees about $t_s/\Delta z$ consecutive frames, so the effective $z$-profile is the slice sequence convolved with the sheet intensity profile.

```python
import numpy as np

def xolography_plan(voxels, dz_mm, v_mm_s, sheet_mm, area_mm2):
    """voxels: bool array [z, y, x], one slice per dz. Returns frames and timing."""
    f_hz = v_mm_s / dz_mm                      # projector frame rate
    tau_s = sheet_mm / v_mm_s                  # dwell time in the sheet
    frames_per_dwell = sheet_mm / dz_mm        # frames each point sees
    build_s = voxels.shape[0] * dz_mm / v_mm_s
    q_max = area_mm2 * v_mm_s                  # upper bound, fully filled slices
    frames = [voxels[k].astype(np.uint8) * 255 for k in range(voxels.shape[0])]
    return frames, dict(frame_rate_hz=f_hz, dwell_s=tau_s,
                        frames_per_dwell=frames_per_dwell,
                        build_time_s=build_s, max_rate_mm3_s=q_max)

vox = np.zeros((800, 200, 320), dtype=bool)    # 20 mm tall at dz = 25 um
frames, info = xolography_plan(vox, dz_mm=0.025, v_mm_s=1.0, sheet_mm=0.025, area_mm2=40.0)
print(info)
```

**Output**

```plaintext
{'frame_rate_hz': 40.0, 'dwell_s': 0.025, 'frames_per_dwell': 1.0,
 'build_time_s': 20.0, 'max_rate_mm3_s': 40.0}
```

#### Characteristic Advantages and Constraints

| Aspect | Xolography | Tomographic VAM |
| --- | --- | --- |
| Dose delivery | Each voxel passes through the sheet once; exposure is local and sequential in $z$ | Every voxel receives dose from all angles; dose is global |
| Photochemistry | Requires a two-colour photoinitiator | Standard single-colour initiators with inhibitor threshold |
| Viscous or non-transparent resin | Viscous oligomer resins work; the sheet and projection are still absorbed by the resin | Strongly affected by absorption and scattering along the whole ray path |
| Rotation | None; the vial translates | Vial rotates; part must be stable in the liquid |
| Pattern computation | Simple slicing with sheet-profile compensation | Inverse problem with constraints |
| Resolution limiters | Sheet thickness, projector pixels, optical field of view | Étendue/depth of field, refraction, diffusion |
| Material constraint | DCPI must be available in the resin and compatible | Resin must have a sharp threshold and be transparent |

Further points: a smaller dose gradient between the sheet and background reduces unintended curing, but DCPI chemistry limits resin selection. Resins and DCPIs are proprietary or specialized, and commercial formulations are tied to the vendor [Unverified for future availability].

### Process Flow

```mermaid
flowchart TD
    A["CAD model (STL or voxel grid)"] --> B{"Choose volumetric method"}
    B -- "Single-wavelength resin, rotating vat" --> C["Tomographic pattern computation: Radon transform, threshold-aware optimization"]
    B -- "Dual-colour resin, translating vial" --> D["Slice along sweep axis, compensate sheet profile"]
    C --> E["Correct for refraction, absorption, projector gamma"]
    D --> E
    E --> F["Prepare resin: degas, set photoinitiator/inhibitor, match index"]
    F --> G["Print: synchronized motion and projection, seconds to minutes"]
    G --> H["Drain and rinse unreacted resin"]
    H --> I["Post-cure and support-free handling"]
    I --> J{"Special material?"}
    J -- "Silica or ceramic nanocomposite" --> K["Debind and sinter"]
    J -- "Polymer or hydrogel" --> L["Inspect dimensions and properties"]
    K --> L
```

### Materials

| Material class | Notes for volumetric printing |
| --- | --- |
| Acrylates and methacrylates | Most common; rapid curing, adjustable threshold through inhibitor level; viscous formulations suppress sedimentation |
| Thiol-ene networks | Reduced oxygen inhibition, tunable stiffness; used where homogeneous networks are desired |
| Epoxies and epoxy-acrylate hybrids | Orthogonal cure mechanisms can give spatially varying stiffness; cationic chemistry needs different initiators |
| Silicones | Printable via suitable photocurable silicone resins; low viscosity requires stabilization |
| Hydrogels (e.g., gelatin methacryloyl) | Physical gelation on cooling stabilizes the object; used for cell-laden biofabrication with some loss of resolution |
| Silica nanocomposites | Index-matched nanoparticle loading, then debinding and high-temperature sintering to produce glass |
| Polymer-derived ceramic precursors | Preceramic resins converted by pyrolysis; shrinkage must be compensated in the design |
| Shape-memory and elastomeric formulations | Used for soft actuators and soft robotics |

General formulation rules:

- Keep absorbance along the longest light path low, so dose is not dominated by attenuation. Use an absorbance low enough that the attenuation-corrected patterns remain feasible.
- Match refractive indices between fillers and the liquid, and between the vial and a surrounding bath.
- Set the inhibitor/oxygen content to achieve the target dose threshold and a steep response.
- Limit shrinkage, since volumetric curing without layer-wise relaxation can cause stress and distortion in large solid regions.
- Keep unreacted resin removable from channels and cavities after printing (viscosity, rinse solvents).

Behaviour depends strongly on the specific resin, vial and optics, so values should be calibrated per system.

### Applications

- **Optics and photonics:** lenses, light guides and micro-optical components that benefit from layer-free, smooth surfaces and isotropic material.
- **Microfluidics and lab-on-chip:** internal channels, valves and enclosed cavities without sacrificial supports.
- **Biofabrication:** hydrogel scaffolds and cell-laden constructs printed gently in seconds, so cells experience short processing times.
- **Soft robotics and compliant mechanisms:** free-floating or print-in-place elastomer parts.
- **Rapid prototyping and dental models:** fast turnaround for detailed geometries with internal voids.
- **Overprinting:** printing around pre-existing inserts (e.g., a handle over a metal shaft) in the vat.
- **Glass and ceramics:** complex transparent glass parts via nanocomposite resins and sintering.

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Features too thick or merged | Overdose, diffusion blur, threshold too low | Reduce dose, increase inhibitor, shorter exposure, calibrate with test patterns |
| Missing or weak thin features | Underdose, thin features below resolution | Increase dose locally, pattern optimization, model-based compensation |
| Warped or sheared geometry (tomographic) | Refraction at the vial, index mismatch | Index-matched bath, ray-traced pattern computation |
| Fuzzy or sunk part | Part sedimentation or convection during printing | Higher viscosity or gelled resin, density matching, shorter print time |
| Banding along sweep (xolography) | Frame rate and stage speed not synchronized, sheet profile not compensated | Synchronize timing, deconvolve sheet profile, tune $\Delta z$ and $t_s$ |
| Cure outside the intended region (xolography) | Residual pre-activated species in the wake, stray light at $\lambda_2$ | Choose DCPI with a suitable $k_{th}$, baffle stray light, reduce intensities |
| Surface roughness or haze | Scattering from fillers or inhomogeneous cure | Index matching, filtering, lower filler loading |
| Failure to drain cavities | High viscosity, small channels | Warm rinse, low-viscosity solvents, agitation |

### Metrology, Standards and Quality

Layer-wise monitoring does not exist in volumetric printing, so quality assurance relies on:

- **Calibration prints:** dose arrays and resolution targets (e.g., line-space and hole arrays) to find the process window per resin.
- **Dimensional measurement:** optical or CT-based comparison with the nominal geometry, often reported as voxel overlap (Jaccard index) or deviation maps.
- **Simulation:** physics-based models (optics, kinetics, diffusion) predict dose and conversion before printing.
- **In-process sensing:** optical imaging or tomography of the vat during printing is an active research direction, since part formation can be observed through refractive index changes as the polymer gels.
- **Standards:** ISO/ASTM 52900 provides terminology for vat photopolymerization; process-specific standards for volumetric printing are not established [Unverified; check for newer ISO/ASTM committee work]. Mechanical-property datasets and fatigue data remain sparse.

### Safety Considerations

- UV and violet lasers and projectors can injure eyes and skin. Use enclosures, interlocks and appropriate laser-safety practice.
- Uncured acrylates and photoinitiators can be skin sensitizers. Use gloves, ventilation and suitable waste disposal.
- Hot sintering furnaces (glass and ceramic routes) and solvents used for rinsing need standard laboratory controls.

**Conclusion**

Volumetric additive manufacturing replaces sequential deposition with a spatially engineered dose in a single vat. Tomographic VAM obtains the 3D dose by back-projecting many rotated patterns into a thresholded resin. Xolography obtains it by chemistry, through a dual-colour photoinitiator that cures only where a light sheet and an orthogonal projection overlap. Both give fast, supportless, layer-free builds, and both are limited by materials (transparency, threshold sharpness, availability of initiators), optics (resolution versus build volume) and the absence of established verification methods. The choice depends on the resin and on whether pattern computation or specialized photochemistry is the more practical constraint.

**Key Literature**

- Shusteff et al., "One-step volumetric additive manufacturing of complex polymer structures," *Science Advances* 3, eaao5496 (2017).
- Kelly et al., "Volumetric additive manufacturing via tomographic reconstruction," *Science* 363, 1075 (2019).
- Loterie, Delrot, Moser, "High-resolution tomographic volumetric additive manufacturing," *Nature Communications* 11, 852 (2020).
- Regehly et al., "Xolography for linear volumetric 3D printing," *Nature* 588, 620–624 (2020).
- Hahn et al., "Two-step absorption instead of two-photon absorption in 3D nanoprinting," *Nature Photonics* 15, 932 (2021); and "Light-sheet 3D microprinting via two-colour two-step absorption," *Nature Photonics* 16, 784 (2022).
- Toombs et al., "Volumetric additive manufacturing of silica glass with microscale computed axial lithography," *Science* 376, 308 (2022).
- Madrid-Wolff et al., "A review of materials used in tomographic volumetric additive manufacturing," *MRS Communications* 13, 764 (2023).
- "The road ahead in materials and technologies for volumetric 3D printing," *Nature Reviews Materials* (review article).

**Related Topics**

- Radon transform, filtered back-projection and constrained tomographic reconstruction
- Ray tracing and refraction correction in cylindrical vials
- Photoinitiator chemistry: type I, type II, photoswitchable and upconversion-assisted systems
- Oxygen inhibition, radical diffusion and threshold engineering in photopolymers
- Two-photon polymerization and light-sheet two-step absorption microprinting
- Hydrogel and cell-laden volumetric bioprinting
- Nanocomposite resins for glass and ceramic printing, debinding and sintering
- Acoustic and holographic volumetric printing
- In-situ volumetric sensing and closed-loop correction
- Optical-quality surface finish and tolerance analysis for printed optics
- Design rules for supportless, print-in-place and enclosed-cavity parts