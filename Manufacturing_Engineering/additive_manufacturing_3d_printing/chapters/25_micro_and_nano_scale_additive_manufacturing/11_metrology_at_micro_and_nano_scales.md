## Metrology at Micro and Nano Scales


### Scope and Motivation

Additive manufacturing (AM) at micro and nano scales covers processes whose features, layers or voxels fall roughly below 100 µm. Examples:

- two-photon polymerization (2PP) and direct laser writing (voxels ≈ 100–500 nm)
- projection micro-stereolithography (features of a few µm)
- electrohydrodynamic (EHD) jet printing
- focused electron/ion beam induced deposition (FEBID/FIBID, features of tens of nm)
- meniscus-confined electrodeposition
- micro laser powder bed fusion (powder of roughly 1–20 µm)
- aerosol jet printing

**Metrology** is the science of measurement and its application. At these scales, measurement uncertainty is often comparable to the tolerance, so the measurement process must be treated as an engineered system rather than a verification afterthought.

AM-specific reasons why small-scale metrology is hard:

- Geometry is complex: freeform shapes, internal channels, lattices, overhangs and re-entrant features.
- Surfaces are rough relative to feature size, so the roughness can be 1–10 % or more of the feature dimension.
- Materials are often translucent polymers, reflective metals or insulating resins, which affect optical and electron-beam interaction.
- Process effects (shrinkage, distortion, stair-stepping, adhered particles) produce deviations that depend on build direction.
- Features may be buried, so contact or line-of-sight methods cannot access them.

**Key Points**

- No single instrument covers every measurand. Practical metrology combines several modalities.
- A measurement result is incomplete without a statement of uncertainty and traceability.
- Instrument resolution is not accuracy. Resolution, noise, calibration, probe–surface interaction and data processing each contribute to the result.

### Fundamental Metrological Concepts

Terminology follows the International Vocabulary of Metrology (VIM, JCGM 200).

| Term | Meaning |
| --- | --- |
| Measurand | The quantity intended to be measured (e.g., a strut diameter, areal roughness $Sa$) |
| Trueness | Closeness of the mean of repeated results to a reference value |
| Precision | Closeness of agreement between repeated measurements |
| Repeatability | Precision under identical conditions (same operator, instrument, short time) |
| Reproducibility | Precision under changed conditions (different operator, instrument, lab) |
| Resolution | Smallest change in the measurand that yields a perceptible change in indication |
| Traceability | Property of a result being related to a reference (ultimately the SI metre) through an unbroken chain of calibrations, each with stated uncertainty |
| Measurement uncertainty | Non-negative parameter characterizing the dispersion of values attributable to the measurand |

#### Uncertainty Evaluation (GUM)

The Guide to the Expression of Uncertainty in Measurement (GUM, JCGM 100) defines two types of evaluation:

- **Type A:** statistical analysis of repeated observations.
- **Type B:** other information, such as calibration certificates, manufacturer specifications or experience.

For a measurement model $y=f(x_1,\dots,x_N)$ with uncorrelated inputs, the combined standard uncertainty is:

$$u_c(y)=\sqrt{\sum_{i=1}^{N}\left(\frac{\partial f}{\partial x_i}\right)^2 u^2(x_i)}$$

The expanded uncertainty is $U=k\,u_c(y)$. A coverage factor $k=2$ gives approximately 95 % coverage if the output distribution is close to normal. For nonlinear models or non-Gaussian inputs, the Monte Carlo method (JCGM 101) propagates distributions directly.

**Example (illustrative budget for a step-height measurement by coherence scanning interferometry)**

| Source | Standard uncertainty $u$ (nm) | Type |
| --- | --- | --- |
| Calibration of step-height artefact | 6.0 | B |
| Repeatability (standard error of mean) | 2.0 | A |
| Instrument noise/resolution | 1.0 | B |
| Thermal drift / vibration | 1.5 | B |
| Sample-dependent effects (tilt, optical properties) | 4.0 | B |

$$u_c=\sqrt{6.0^2+2.0^2+1.0^2+1.5^2+4.0^2}\approx 7.7\ \text{nm},\qquad U=2u_c\approx 15.4\ \text{nm}$$

The values are illustrative and not specifications of any real instrument.

#### Abbe Principle and Environmental Control

Abbe error arises when the measurement axis is offset by a distance $d$ from the scale axis and the stage tilts by $\varepsilon$:

$$\delta \approx d\,\varepsilon$$

Metrological AFMs and micro-coordinate measuring machines (micro-CMMs) are designed to minimize this offset. Dimensional measurements are referenced to 20 °C (ISO 1). Thermal expansion matters at small scales too. For a 10 mm aluminium part, a 1 K temperature error ($\alpha\approx 23\times10^{-6}\ \text{K}^{-1}$) gives about $\Delta L=\alpha L\,\Delta T\approx 230$ nm.

### Measurands in Micro/Nano AM

- **Dimensional:** line width, strut diameter, wall thickness, hole/channel diameter, layer thickness, voxel size and aspect ratio.
- **Form and position:** flatness, roundness, straightness, overall shape deviation from CAD, and shrinkage-induced distortion.
- **Surface texture:** profile ($Ra$, $Rz$) and areal ($Sa$, $Sq$, $Sz$, $Ssk$, $Sku$) parameters, plus feature-based parameters.
- **Internal structure:** porosity, lack-of-fusion defects, internal channel geometry, lattice node geometry.
- **Material and mechanical:** composition, crystallography and texture, residual stress, hardness and modulus (nanoindentation).
- **Feedstock:** powder particle size and shape distribution, flowability, and resin or ink properties.

### Surface Texture Parameters and Standards

#### Areal Parameters (ISO 25178-2)

For a surface height field $z(x,y)$ over evaluation area $A$, after levelling and filtering:

$$Sa=\frac{1}{A}\iint_A \lvert z(x,y)\rvert\,dx\,dy$$



$$Sq=\sqrt{\frac{1}{A}\iint_A z^2(x,y)\,dx\,dy}$$



$$Ssk=\frac{1}{Sq^3}\left[\frac{1}{A}\iint_A z^3(x,y)\,dx\,dy\right],\qquad
Sku=\frac{1}{Sq^4}\left[\frac{1}{A}\iint_A z^4(x,y)\,dx\,dy\right]$$

$Sz$ is the sum of the largest peak height and the largest pit depth within the evaluation area. $Ssk<0$ indicates a pit-dominated surface and $Ssk>0$ a peak-dominated one. $Sku=3$ corresponds to a Gaussian height distribution.

#### Filtering

ISO 25178-2 and ISO 25178-3 define three operators to separate the primary surface from form, waviness and roughness:

- **S-filter** removes small-scale lateral components (noise), with nesting index $\lambda_s$.
- **F-operator** removes form (plane, sphere, polynomial).
- **L-filter** removes large-scale components (waviness), with nesting index $\lambda_c$.

The Gaussian filter (ISO 16610-21) has a weighting function:

$$s(x)=\frac{1}{\alpha\lambda_c}\exp\left[-\pi\left(\frac{x}{\alpha\lambda_c}\right)^2\right],\qquad \alpha=\sqrt{\frac{\ln 2}{\pi}}\approx 0.4697$$

This transmits 50 % of the amplitude at $\lambda_c$. Roughness is then obtained by subtracting the low-pass result from the S-filtered surface.

#### Standards Relevant to Micro/Nano AM Metrology

| Standard | Topic |
| --- | --- |
| ISO 25178 series (-2, -3, -6, -600, -70, -700) | Areal surface texture: terms, operators, classification, metrological characteristics, material measures, calibration |
| ISO 25178-604 / -607 / -606 | Specific methods: coherence scanning interferometry / confocal microscopy / focus variation |
| ISO 21920 series (formerly ISO 4287) | Profile surface texture |
| ISO 5436-1 | Material measures (step heights, gratings, roughness standards) for stylus instruments |
| ISO 16610 series | Filtration |
| ISO 11952 | Calibration of scanning-probe microscopes for geometric quantities |
| ISO 10360 series (incl. -11) | Acceptance and reverification tests for CMMs, including CT systems |
| VDI/VDE 2630 series | Computed tomography in dimensional measurement |
| ISO/ASTM 52902 | Test artifacts for geometric capability assessment of AM systems |
| ISO/ASTM 52900 | AM terminology |
| ISO/IEC Guide 98-3 (GUM), JCGM 101, JCGM 200 | Uncertainty, Monte Carlo propagation, vocabulary |
| ISO 14253 series | Decision rules for conformity assessment with measurement uncertainty |

Standard numbers and scopes should be checked against the current edition before use.

### Measurement Techniques

#### Contact Methods

##### Stylus Profilometry

A diamond stylus with a tip radius typically in the range 0.1–5 µm is dragged across the surface at a controlled force. Vertical displacement is measured by a transducer, often with sub-nanometre resolution. Lateral resolution is limited by the tip radius and the stylus cone angle. Risks and limitations:

- Soft photopolymers can be scratched or deformed.
- The tip cannot enter narrow trenches or re-entrant features.
- Measurement is slow for areal data.

##### Micro-CMM and Tactile Micro-Probing

Micro-CMMs use probes with small spherical tips (down to tens of µm) and low contact forces. They achieve sub-micrometre length-measurement uncertainty on small parts under good environmental control. They are suited to checking datum features, hole diameters and positions on micro-parts, but are poorly suited to dense freeform scanning.

##### Atomic Force Microscopy (AFM)

AFM scans a sharp tip (apex radius typically a few nm to tens of nm) on a cantilever across the surface, and a feedback loop holds a constant deflection or oscillation amplitude. Modes:

- **Contact:** the tip stays in repulsive contact. It is fast but exerts lateral forces.
- **Intermittent (tapping):** an oscillating cantilever with brief contact, which reduces shear damage.
- **Non-contact:** attractive-regime imaging with minimal force.

Vertical resolution is typically below 0.1 nm, and lateral resolution is tip-limited. The scan range is limited, typically up to about 100 µm laterally and roughly 10–15 µm in height. Error sources:

- **Tip convolution:** the image is a morphological dilation of the surface by the tip shape. With $s(x)$ the surface and $t(u)$ the tip profile (apex at $u=0$, $t(0)=0$, $t\ge0$), the recorded height is



  $$h(x)=\max_{u}\left[s(x+u)-t(u)\right]$$

  Steep sidewalls cannot be imaged. For a hemispherical tip of radius $R$, a tall vertical feature can appear broadened by up to roughly $2R$, and the exact value depends on tip shape.
- **Piezo nonlinearity, creep and hysteresis:** these distort lateral and vertical scales unless a closed-loop or calibrated scanner is used.
- **Thermal drift:** it distorts images over long scans. Drift rate can be characterized per ISO 11039-type procedures.
- **Tip wear and contamination:** these change $t(u)$ during scanning.

#### Optical Methods

##### Resolution Limits

The lateral resolution of a diffraction-limited objective follows the Rayleigh criterion:

$$d_{\text{lat}}=\frac{0.61\,\lambda}{\mathrm{NA}}$$

**Example:** a 100× objective with $\mathrm{NA}=0.95$ under white light ($\lambda\approx550$ nm) gives $d\approx0.35$ µm. With a 5.5 µm camera pixel at 100× magnification, the object-space pixel is 55 nm, so optical resolution rather than pixel sampling limits the result. A confocal system using a 405 nm laser and an $\mathrm{NA}=0.6$ objective gives $d\approx0.41$ µm.

##### Coherence Scanning Interferometry (CSI, ISO 25178-604)

A broadband source produces interference fringes only where the optical path difference is within the coherence length $L_c\approx\lambda^2/\Delta\lambda$. The instrument scans vertically and locates the fringe envelope peak for each pixel. Vertical resolution is typically sub-nm, independent of numerical aperture, and the range is large (up to millimetres). Limitations:

- Steep or rough surfaces return insufficient light, producing non-measured points and spikes.
- "Batwing" artefacts appear near step edges of sizes comparable to the optical resolution.
- Semi-transparent films cause multiple reflections, which bias height.

##### Phase-Shifting Interferometry (PSI, ISO 25178-603)

PSI uses monochromatic light. With phase $\phi$ recovered from several phase-shifted frames, height is $h=\phi\lambda/(4\pi)$ in reflection. Resolution can reach the picometre level on smooth surfaces. Height discontinuities larger than about $\lambda/4$ lead to phase ambiguity, so PSI suits very smooth surfaces such as polished or optically smooth parts.

##### Confocal Microscopy (ISO 25178-607)

A pinhole rejects out-of-focus light, so the axial intensity response peaks at best focus, and the system builds a height map by scanning in $z$. Confocal handles steeper flanks and rougher surfaces than CSI, and offers somewhat improved lateral resolution (blue lasers, high NA). Axial resolution is typically tens of nm. Fluorescence-capable systems can image through transparent polymers, which is useful for 2PP structures.

##### Focus Variation (ISO 25178-606)

The system computes a local contrast measure through a vertical scan and picks the focus position per pixel. It works well on rough, diffuse, steep metal surfaces such as as-built LPBF parts and can capture a wide range of slopes. It needs surface texture to produce contrast, so very smooth surfaces perform poorly. Lateral resolution is usually coarser than confocal or CSI.

##### Other Optical Methods

- **Fringe projection / structured light:** fast full-field 3D acquisition for larger micro-parts, with limited resolution.
- **Digital holographic microscopy:** single-shot phase imaging, useful for dynamic measurements.
- **Optical coherence tomography (OCT):** depth-resolved imaging, used for subsurface inspection and in-situ layer monitoring.
- **Scatterometry / ellipsometry:** indirect, model-based measurement of periodic structures and thin-film thickness.

#### Electron and Ion Beam Methods

##### Scanning Electron Microscopy (SEM)

SEM provides lateral resolution of about 1–10 nm (instrument dependent) and high depth of field. It is intrinsically a 2D projection technique. Height information requires:

- tilting the specimen and using stereo-photogrammetry
- multi-detector photometric reconstruction
- cross-sectioning

Practical considerations for AM parts:

- Insulating polymers or resins need conductive coatings (Au, Pt, carbon) or low-voltage / variable-pressure operation. A coating a few nm thick adds a dimensional bias on nanoscale features.
- Beam damage and shrinkage can alter polymer structures during imaging.
- Pixel size must be calibrated against a certified pitch standard, and magnification-dependent distortion should be checked.

##### FIB-SEM Tomography

A focused ion beam repeatedly mills thin slices (about 5–20 nm each) and SEM images each exposed face. The stack is reconstructed into a 3D volume with nanometre voxels. It is destructive and slow, with a small volume (tens of µm). It suits internal nanostructure, porosity and interface analysis.

##### TEM and Electron Diffraction

Transmission electron microscopy reaches atomic resolution on thin lamellae. In AM it is used for nanostructure, precipitates and dislocation analysis, and for characterizing FEBID deposits.

#### X-ray Computed Tomography (CT)

CT reconstructs the full 3D volume non-destructively, including internal channels and lattices. In cone-beam geometry the voxel size is:

$$v=\frac{p}{M},\qquad M=\frac{\text{SDD}}{\text{SOD}}$$

where $p$ is the detector pixel pitch, SDD is the source–detector distance and SOD is the source–object distance. The finite focal spot size $f$ causes geometric blur in the object plane:

$$U_g=f\,\frac{M-1}{M}$$

**Example:** with $p=100$ µm, SOD = 20 mm and SDD = 500 mm, $M=25$ and $v=4$ µm. For a 5 µm focal spot, $U_g=5\times24/25=4.8$ µm, so blur is comparable to the voxel size and the effective resolution is larger than the nominal voxel. A 2000-pixel-wide detector (200 mm) gives a field of view of $200/25=8$ mm, which illustrates the trade-off between resolution and sample size.

Key issues for dimensional work:

- **Surface determination:** thresholding (e.g., ISO-50 % or local adaptive) strongly affects dimensions. Bias differs between internal and external features.
- **Artefacts:** beam hardening, scatter, ring artefacts and metal artefacts in dense alloys, plus cone-beam artefacts.
- **Scale and geometry calibration:** use calibrated reference standards such as ball plates or step gauges.
- **Material contrast:** low-density polymers absorb weakly, so phase-contrast or lower-energy sources may be used.
- **Uncertainty:** it is task-specific and depends on part geometry, material, orientation and software, so it cannot be quoted from the nominal voxel size alone.

Micro-CT typically has voxels from 1 to 50 µm, while nano-CT reaches voxels in the 50–500 nm range on very small samples.

### Technique Comparison

Values are typical, order-of-magnitude figures and vary strongly by instrument, objective, probe and sample.

| Technique | Lateral resolution | Vertical resolution | Main strengths | Main limits |
| --- | --- | --- | --- | --- |
| Stylus profilometer | 0.1–5 µm (tip) | ~0.1–1 nm | Traceable, mature, long traces | Contact damage, tip access |
| AFM | ~1–20 nm | <0.1 nm | True 3D nano topography, traceable with metrological AFMs | Small range, slow, tip artefacts |
| CSI | ~0.3–1 µm | ~0.1–1 nm | Large height range, fast | Slope limit, batwings, translucent films |
| Confocal | ~0.15–0.5 µm | tens of nm | Steeper slopes, fluorescence | Lower vertical resolution than CSI |
| Focus variation | ~0.5–3 µm | tens of nm | Steep, rough surfaces | Needs texture, coarser lateral resolution |
| SEM | ~1–10 nm | Indirect | Very high lateral resolution, depth of field | Mostly 2D, vacuum, coating |
| FIB-SEM tomography | ~nm voxels | ~5–20 nm slices | Internal nanostructure | Destructive, tiny volume |
| Micro-CT | 1–50 µm voxel | Isotropic voxel | Internal features, non-destructive | Artefacts, surface-determination bias |
| Nano-CT | 50–500 nm voxel | Isotropic voxel | Internal micro-lattices | Very small sample size |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350" width="700" height="350" role="img">
<title>Typical lateral resolution ranges of micro and nano metrology techniques (svg_diagram)</title>
<text x="10" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#888888">Typical lateral resolution by technique (svg_diagram)</text>
<line x1="220" y1="40" x2="220" y2="300" stroke="#888888" stroke-opacity="0.3" />
<line x1="300" y1="40" x2="300" y2="300" stroke="#888888" stroke-opacity="0.3" />
<line x1="380" y1="40" x2="380" y2="300" stroke="#888888" stroke-opacity="0.3" />
<line x1="460" y1="40" x2="460" y2="300" stroke="#888888" stroke-opacity="0.3" />
<line x1="540" y1="40" x2="540" y2="300" stroke="#888888" stroke-opacity="0.3" />
<line x1="620" y1="40" x2="620" y2="300" stroke="#888888" stroke-opacity="0.3" />
<text x="10" y="74" font-family="sans-serif" font-size="12" fill="#888888">AFM</text>
<rect x="220" y="60" width="104" height="18" rx="3" fill="#4a90d9" fill-opacity="0.8" />
<text x="10" y="104" font-family="sans-serif" font-size="12" fill="#888888">SEM</text>
<rect x="220" y="90" width="80" height="18" rx="3" fill="#4a90d9" fill-opacity="0.8" />
<text x="10" y="134" font-family="sans-serif" font-size="12" fill="#888888">Nano-CT</text>
<rect x="356" y="120" width="80" height="18" rx="3" fill="#d9822b" fill-opacity="0.8" />
<text x="10" y="164" font-family="sans-serif" font-size="12" fill="#888888">Confocal</text>
<rect x="394" y="150" width="42" height="18" rx="3" fill="#5aa469" fill-opacity="0.8" />
<text x="10" y="194" font-family="sans-serif" font-size="12" fill="#888888">CSI</text>
<rect x="418" y="180" width="42" height="18" rx="3" fill="#5aa469" fill-opacity="0.8" />
<text x="10" y="224" font-family="sans-serif" font-size="12" fill="#888888">Focus variation</text>
<rect x="436" y="210" width="62" height="18" rx="3" fill="#5aa469" fill-opacity="0.8" />
<text x="10" y="254" font-family="sans-serif" font-size="12" fill="#888888">Stylus</text>
<rect x="380" y="240" width="136" height="18" rx="3" fill="#9b6bb5" fill-opacity="0.8" />
<text x="10" y="284" font-family="sans-serif" font-size="12" fill="#888888">Micro-CT</text>
<rect x="460" y="270" width="136" height="18" rx="3" fill="#d9822b" fill-opacity="0.8" />
<line x1="200" y1="300" x2="640" y2="300" stroke="#888888" />
<text x="220" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">1 nm</text>
<text x="300" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">10 nm</text>
<text x="380" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">100 nm</text>
<text x="460" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">1 µm</text>
<text x="540" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">10 µm</text>
<text x="620" y="318" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">100 µm</text>
<text x="420" y="342" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#888888">Lateral resolution (log scale, typical and instrument dependent)</text>
</svg>

### Calibration and Traceability

Traceability to the SI metre is established through a chain of calibrations. Primary realizations use stabilized lasers or optical frequency combs, and are transferred through interferometrically calibrated metrological instruments (e.g., metrological AFMs at national metrology institutes) to calibration artefacts, then to working instruments.

#### Metrological Characteristics (ISO 25178-600)

Areal topography instruments are characterized by:

- **Amplification coefficient and linearity** of the height (z) axis and lateral (x, y) axes
- **Measurement noise** and **flatness deviation**
- **Lateral period limit** and **spatial resolution** (the smallest period that can be resolved)
- **Topographic fidelity** (how well the instrument reproduces the true topography at a given scale)
- **Topographic spatial resolution** for features of specific shape

#### Calibration Artefacts

| Quantity | Typical artefact |
| --- | --- |
| Vertical (z) scale | Step-height standards (ISO 5436-1 / ISO 25178-70) |
| Lateral (x, y) scale | 1D/2D gratings with certified pitch |
| Roughness response | Sinusoidal, random or irregular roughness standards |
| Flatness / noise | Optical flats, smooth reference surfaces |
| SEM magnification | Certified pitch standards |
| CT geometry | Ball bars, ball plates, step gauges, calibrated reference workpieces |

Calibration should be done in conditions close to the actual measurement. Step-height artefacts are often chosen close to the AM feature size. Because optical instruments respond differently to different surface types, calibrating on a polished metal artefact does not fully describe measurements of a translucent polymer.

### Measurement Challenges Specific to Micro/Nano AM

#### Process-Specific Measurement Problems

| AM process | Typical measurands | Preferred methods | Specific issues |
| --- | --- | --- | --- |
| 2PP / direct laser writing | Voxel/strut size, shrinkage, lattice dimensions | SEM, confocal (fluorescence), AFM, nano-CT | Polymer charging, shrinkage under beam, translucency |
| Projection micro-SL | Feature size, layer steps, channel patency | Confocal, CSI, micro-CT | Translucent resin, internal channels |
| Micro LPBF (metals) | Surface texture, strut diameter, density | Focus variation, confocal, micro-CT, SEM | Adhered particles, re-entrant features, steep slopes |
| EHD / aerosol jet | Line width, height profile, continuity | CSI, confocal, stylus, SEM | Soft/wet deposits, thin films, coffee-ring profiles |
| FEBID / FIBID | Pillar diameter, height, composition | SEM (tilted), AFM, TEM | Very small, composition-dependent halos, tip access |

#### Systematic Effects

- **Re-entrant and overhanging features** cause missing data in line-of-sight optical methods. AM surfaces such as as-built metal often contain undercuts that tactile and optical methods cannot reach.
- **Translucent and fluorescent materials** can cause CSI to produce bias from subsurface scattering, which may be mitigated with thin conformal coatings.
- **Particle adhesion** inflates strut diameters. Different methods give different values because each filters or resolves these features differently, so the method used must be reported with the result.
- **Environmental effects** include vibration, air currents, temperature gradients and humidity. A vibration-isolated table and an acoustic enclosure are common for sub-100 nm work.
- **Sampling:** the sampling interval should be small enough that the S-filter nesting index $\lambda_s$ spans several sample points, and the evaluation area should contain enough of the longest relevant wavelength to give stable statistics.

#### In-Situ and In-Process Metrology

Monitoring during the build supports process control:

- Coaxial melt-pool imaging and photodiode signals (LPBF)
- Layer-wise optical tomography and fringe projection
- OCT for layer height and surface monitoring
- In-situ interferometry or confocal sensors on micro-printers

These generally trade resolution for speed and environment robustness, and their output is a process indicator that must be correlated with offline reference measurements rather than a calibrated dimensional result.

### Data Processing and Analysis

Typical workflow for areal data:

1. Acquire data with appropriate objective, scan range and sampling.
2. Treat non-measured points and outliers (spike removal, interpolation with a record of the fraction filled).
3. Apply the F-operator (plane or polynomial form removal).
4. Apply the S-filter ($\lambda_s$) and L-filter ($\lambda_c$) as specified.
5. Compute parameters and perform feature analysis (segmentation, ISO 25178-2 feature parameters).
6. Evaluate uncertainty and report with the filter settings, sampling and instrument configuration.

For CT or point-cloud data, registration to the nominal CAD model is typically done with iterative closest point (ICP) alignment:

$$\min_{R,\mathbf{t}}\ \sum_{i}\left\lVert R\mathbf{p}_i+\mathbf{t}-\mathbf{q}_i\right\rVert^2$$

where $\mathbf{p}_i$ are measured points, $\mathbf{q}_i$ are corresponding nominal points, $R$ is a rotation and $\mathbf{t}$ a translation. The nominal–actual comparison is then evaluated as a deviation map.

**Example (Python: levelling, S-L filtering and parameter evaluation)**

```python
import numpy as np
from scipy.ndimage import gaussian_filter

def level_plane(z):
    """Least-squares plane removal (a simple F-operator)."""
    ny, nx = z.shape
    X, Y = np.meshgrid(np.arange(nx), np.arange(ny))
    A = np.c_[X.ravel(), Y.ravel(), np.ones(z.size)]
    coeff, *_ = np.linalg.lstsq(A, z.ravel(), rcond=None)
    return z - (A @ coeff).reshape(z.shape)

def gaussian_lowpass(z, dx, cutoff):
    """Gaussian filter with 50 % transmission at `cutoff` (same units as dx)."""
    alpha = np.sqrt(np.log(2) / np.pi)
    sigma_len = alpha * cutoff / np.sqrt(2 * np.pi)
    return gaussian_filter(z, sigma=sigma_len / dx, mode="reflect")

def sl_surface(z, dx, lam_s, lam_c):
    """S-filter (remove noise), then subtract the L-filter result (remove waviness)."""
    z = level_plane(z)
    z_s = gaussian_lowpass(z, dx, lam_s)
    return z_s - gaussian_lowpass(z_s, dx, lam_c)

def areal_parameters(z):
    z = z[np.isfinite(z)]          # drop non-measured points
    z = z - z.mean()
    Sq = np.sqrt(np.mean(z**2))
    return {
        "Sa": np.mean(np.abs(z)),
        "Sq": Sq,
        "Ssk": np.mean(z**3) / Sq**3,
        "Sku": np.mean(z**4) / Sq**4,
        "Sz": z.max() - z.min(),
    }

# Synthetic example: 0.1 um sampling, 1 um S-nesting, 25 um L-nesting
rng = np.random.default_rng(0)
z = rng.normal(0, 0.5, (512, 512))                      # height in um
S = sl_surface(z, dx=0.1, lam_s=1.0, lam_c=25.0)
print(areal_parameters(S))
```

Real implementations also handle edge effects, which can be significant near boundaries, non-uniform sampling and the specific filter standards. Behavior may vary by library version, so values should be validated against reference software or certified material measures.

**Example (Monte Carlo propagation for the step-height budget)**

```python
import numpy as np

rng = np.random.default_rng(1)
N = 200_000
h_meas = 1000.0  # nm, measured step height

h = (h_meas
     + rng.normal(0, 6.0, N)    # artefact calibration
     + rng.normal(0, 2.0, N)    # repeatability
     + rng.normal(0, 1.0, N)    # noise/resolution
     + rng.normal(0, 1.5, N)    # drift
     + rng.normal(0, 4.0, N))   # sample-dependent effects

u_c = h.std(ddof=1)
lo, hi = np.percentile(h, [2.5, 97.5])
print(f"u_c = {u_c:.1f} nm, 95 % interval = [{lo:.1f}, {hi:.1f}] nm")
```

**Output**

```plaintext
u_c ≈ 7.7 nm, 95 % interval ≈ [985, 1015] nm
```

For a purely linear model with independent Gaussian inputs, the Monte Carlo result agrees with the analytical GUM result. The two diverge for nonlinear or strongly non-Gaussian cases.

### Technique Selection Workflow

```mermaid
flowchart TD
    A["Define measurand and required uncertainty"] --> B{"Internal or buried features?"}
    B -- Yes --> C["X-ray CT (micro or nano) or FIB-SEM tomography"]
    B -- No --> D{"Smallest feature size"}
    D -- "below about 100 nm" --> E{"Surface accessible to a probe and steep sidewalls absent?"}
    E -- Yes --> F["AFM"]
    E -- No --> G["SEM with tilt or stereo, plus calibrated cross-sections"]
    D -- "about 0.3 to 100 um" --> H{"Surface type"}
    H -- "Smooth, low slope" --> I["CSI or PSI"]
    H -- "Rough, steep flanks, translucent" --> J["Confocal or focus variation"]
    D -- "above about 100 um" --> K["Micro-CMM, focus variation or fringe projection"]
    C --> L["Calibrate with traceable artefacts"]
    F --> L
    G --> L
    I --> L
    J --> L
    K --> L
    L --> M["Evaluate uncertainty and report filters, sampling, settings"]
```

[Inference] When one modality has unresolved systematic effects (e.g., SEM coating bias or CT surface-determination bias), cross-checking with a second, independent method on a representative feature usually exposes them better than repeating the same measurement.

### Worked Example: Measuring a 2PP Micro-Lattice

**Task:** A polymer micro-lattice is printed by 2PP with nominal strut diameter 1.0 µm, unit cell 10 µm and height 50 µm. The specification requires a strut diameter within ±0.1 µm.

1. **Required capability:** a tolerance of ±0.1 µm needs an expanded uncertainty well below this. A common practice is to keep $U$ at or below about one tenth to one fifth of the tolerance, i.e. $U\lesssim 0.01$–$0.02$ µm.
2. **Optical limit:** a high-NA objective with $\mathrm{NA}=0.95$ at 550 nm resolves about 0.35 µm. The strut width is therefore near or below the optical resolution, and edge-based width measurement is strongly biased, so optical methods are used for overall shape and positions only.
3. **SEM:** imaging at low voltage with a thin conductive coating (e.g., a few nm) gives lateral resolution well below the strut size. The coating thickness must be subtracted or included in the uncertainty budget, and magnification is calibrated using a certified pitch standard.
4. **Height and form:** tilted SEM views or AFM on accessible top surfaces give height information. The lattice depth (50 µm) exceeds typical AFM tip clearance on dense lattices, so AFM is restricted to outer or top features.
5. **Internal struts:** nano-CT with a voxel of roughly 100–200 nm can image the interior non-destructively, but with struts of about 1 µm this is only a handful of voxels per diameter, so CT-derived diameters carry large relative uncertainty.
6. **Reporting:** the result states the technique, the edge or threshold definition, calibration artefacts and uncertainty, e.g. a diameter with its expanded uncertainty at $k=2$.

**Conclusion**

Micro and nano AM metrology demands matching the method to the measurand, calibrating against traceable artefacts, handling process-specific systematic effects and reporting a complete uncertainty statement. Surface texture is characterized by standardized areal parameters and filters. Internal and freeform geometry usually requires X-ray CT with a carefully chosen surface determination method. The smallest features need SEM or AFM, and each of these has its own artefacts, including tip convolution, coating bias and charging. Combining modalities and cross-validating results is generally more reliable than relying on a single instrument.

**Related Topics**

- Areal surface texture parameters: feature-based and functional parameters (ISO 25178-2)
- Uncertainty evaluation in X-ray CT dimensional measurement (ISO 10360-11, VDI/VDE 2630)
- Metrological AFM design and calibration against SI-traceable length standards
- Tip characterization and blind tip reconstruction for AFM
- Two-photon polymerization shrinkage compensation and process calibration
- Powder feedstock characterization: particle size and shape distributions (laser diffraction, SEM image analysis)
- Test artifacts for AM geometric capability assessment (ISO/ASTM 52902)
- Multisensor and data-fusion metrology
- In-situ monitoring: OCT, coaxial imaging and layer-wise inspection
- Nanoindentation and residual stress measurement (XRD) for micro-scale mechanical characterization
- Gauge R&R and measurement system analysis for small-feature AM parts