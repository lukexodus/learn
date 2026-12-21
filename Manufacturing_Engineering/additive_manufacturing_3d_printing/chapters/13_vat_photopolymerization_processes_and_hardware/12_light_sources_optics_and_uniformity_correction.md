## Light Sources, Optics and Uniformity Correction


### Overview and Scope

In vat photopolymerization (VPP), the light delivery system is the "print head." It determines:

- the **dose** each voxel receives, and therefore cure depth and degree of conversion;
- the **spatial resolution**, through spot size, pixel size and blur;
- the **repeatability** of parts across the build plane and over the machine's lifetime.

This topic covers three connected areas:

1. **Light sources:** lasers, LEDs, arc lamps and ultrafast lasers, and how their wavelength and power fit the resin chemistry.
2. **Optics:** how light is shaped, scanned or projected onto the resin for each VPP architecture (laser vector-scan SLA, DLP, LCD-masked SLA/MSLA, and related processes).
3. **Uniformity correction:** how spatial and temporal irradiance variation is measured, bounded and compensated in hardware and software.

**Key Points**

- Resin cures in response to **radiant exposure (dose)** at the correct wavelength. The cure depth equation is logarithmic, but small irradiance errors still translate directly into layer-thickness and dimensional errors.
- Source selection is a three-way match between the **photoinitiator absorption spectrum**, the **transmission of the optical train** (glass, LCD, DMD window, film), and the **power and etendue** the architecture can use.
- Projection systems are limited by **etendue**, not only by source power. A bright but large-area LED can still deliver little useful light through a small DMD.
- Non-uniformity has spatial causes (illumination profile, $\cos^4\theta$ falloff, hot spots) and temporal causes (LED thermal droop, ageing, lamp decay). Both must be handled.
- Uniformity is corrected in layers: optical design first (homogenizers, collimation), then calibrated per-pixel or per-position **flat-field masks**, then **closed-loop** power monitoring and periodic re-calibration.
- All numerical values below are typical orders of magnitude. Actual behavior varies by vendor, model, resin and component age, so consult datasheets and measure on your own machine.

### Photochemical and Radiometric Foundations

#### Radiometric Quantities

| Quantity | Symbol | Typical Unit | Role in VPP |
| --- | --- | --- | --- |
| Radiant flux (optical power) | $P$ | W, mW | Output of the source or at an optical plane |
| Irradiance | $I$ | mW/cm² | Power per unit area at the resin surface; projector spec |
| Radiant exposure (dose) | $E$ | mJ/cm² | $E=\int I\,dt$; what the resin "integrates" |
| Critical exposure | $E_c$ | mJ/cm² | Threshold dose for gelation (resin property) |
| Penetration depth | $D_p$ | µm or mm | Depth at which irradiance decays to $1/e$ (resin property) |
| Cure depth | $C_d$ | µm or mm | Thickness of resin that has gelled |

#### Beer–Lambert Attenuation and the Working Curve

Light penetrating the resin is attenuated exponentially:

$$I(z)=I_0\,e^{-z/D_p}$$

with the penetration depth related to the molar absorptivity $\varepsilon_i$ and concentration $c_i$ of all absorbing species (photoinitiator, UV absorber, dye, pigment):

$$D_p=\frac{1}{\ln(10)\sum_i \varepsilon_i c_i}$$

Gelation occurs where the local dose exceeds $E_c$, which gives the **Jacobs working curve**:

$$C_d=D_p\,\ln\!\left(\frac{E_{max}}{E_c}\right)$$

Differentiating shows how dose error becomes depth error:

$$\Delta C_d = D_p\,\frac{\Delta E}{E}$$

A 10% dose error therefore produces roughly $0.10\,D_p$ of cure depth error. For $D_p=120\,\mu m$ this is about $12\,\mu m$, which is significant against a $50\,\mu m$ layer.

#### Reciprocity and Rate Dependence

With steady-state bimolecular termination, the polymerization rate scales approximately as $R_p\propto\sqrt{I_a}$, where $I_a$ is the absorbed intensity. Oxygen inhibition adds an induction threshold. As a result, $E=I\cdot t$ is only approximately valid. The same dose delivered at much lower irradiance over a longer time often cures less (reciprocity failure). Treat the effect as resin- and formulation-dependent and verify it empirically [Inference].

#### Photoinitiator Absorption and Wavelength Matching

| Photoinitiator / Sensitizer (examples) | Approx. Absorption Region | Compatible Sources |
| --- | --- | --- |
| 1-Hydroxycyclohexyl phenyl ketone (Irgacure 184 type) | Below about 350 nm | 325 nm HeCd, 355 nm DPSS; weak at 405 nm |
| Benzil dimethyl ketal (Irgacure 651 type) | Up to about 380 nm | 355–365 nm |
| TPO / TPO-L | Peak near 380 nm, tail to about 410–420 nm | 365–405 nm LEDs and 405 nm diodes |
| BAPO (Irgacure 819 type) | Broad, extends to about 440 nm | 385–420 nm |
| Camphorquinone + amine | Peak near 465–470 nm | Visible 450–470 nm (dental, biomedical) |
| Thioxanthone sensitizers (e.g., ITX) | Near 385 nm | 365–395 nm (used with co-initiators) |

These ranges are approximate and formulation-dependent.

**Example:** A 405 nm source paired with a resin whose only initiator is a 184-type compound will cure very poorly. The initiator barely absorbs there, so $D_p$ is very large and $E_c$ is effectively very high.

### Light Source Technologies

#### Lasers

- **Diode-pumped solid-state (DPSS) 355 nm** (Nd:YVO₄, third harmonic of 1064 nm). Typical power is 100 mW to several watts. It has near-diffraction-limited beam quality ($M^2\approx1.1$–$1.3$) and very narrow bandwidth. It is usually quasi-CW, with repetition rates of tens to hundreds of kHz. At these rates the resin sees an effectively continuous average irradiance, because the polymerization time scale is much longer than the pulse period. It is common in industrial SLA.
- **405 nm laser diodes.** Output ranges from tens of mW to about 1 W. They are compact and inexpensive. The beam is asymmetric and astigmatic and needs anamorphic shaping, and beam quality is worse than DPSS. Wavelength depends on junction temperature and drive current. They are common in desktop laser SLA.
- **Gas lasers** (HeCd 325 nm; Ar⁺ 351/364 nm). These were used in early SLA. They have low efficiency, are bulky and have been largely superseded.
- **Femtosecond near-IR lasers** (Ti:sapphire or fiber near 780 nm; about 100 fs pulses; about 80 MHz). They are used for two-photon polymerization (2PP). Polymerization rate scales roughly as $I^2$, which confines cure to the focal voxel.

#### LEDs

- UV/violet LEDs at **365, 385, 395 and 405 nm** are the workhorse of DLP and LCD-masked systems.
- Typical bandwidth is about 10–15 nm FWHM.
- Optical output ranges from watts to tens of watts per array.
- The emitter is an extended, Lambertian-like area, which drives the etendue problem discussed below.
- Strengths: instant on/off, simple current/PWM control, long life, low cost and no warm-up.
- Weaknesses: flux and wavelength depend on junction temperature, output decays over its lifetime, and UV LEDs (365 nm in particular) have lower wall-plug efficiency than 405 nm devices.
- Typical datasheet behavior is a drop in flux of a fraction of a percent per kelvin and a slight red-shift with temperature. Check the specific part [Inference: coefficients vary by device].

#### Arc and Metal-Halide Lamps

- Mercury or metal-halide lamps are broadband, with strong lines near 365, 405 and 436 nm, and need spectral filtering.
- They provide high power and a small arc.
- Drawbacks: warm-up and restrike delay, a shutter is required, limited lifetime (on the order of 1,000–2,000 h), hazardous material handling, high heat and UV/ozone considerations.
- They remain in legacy and some high-power DLP engines.

#### Comparative Summary

| Source | Typical λ | Bandwidth | Typical Optical Power | Beam / Emitter | Typical Use |
| --- | --- | --- | --- | --- | --- |
| DPSS (THG) | 355 nm | under 1 nm | 0.1 – several W | Near-Gaussian, low $M^2$ | Industrial vector-scan SLA |
| Laser diode | 405 nm | under 2 nm | 0.1 – 1 W | Elliptical, needs shaping | Desktop vector-scan SLA |
| UV LED array | 365–405 nm | 10–15 nm | 1 – 100+ W | Extended, Lambertian | DLP, MSLA (LCD) |
| Hg / metal halide | Lines 365/405/436 nm | Broad (filtered) | 10 – 100s W | Small arc | Legacy DLP |
| Femtosecond laser | About 780 nm | Broad (fs) | Average mW – W | Gaussian | Two-photon polymerization |

#### Source Selection by Architecture

```mermaid
flowchart TD
    A["VPP architecture"] --> B["Vector-scan SLA"]
    A --> C["DLP projection"]
    A --> D["LCD-masked SLA (MSLA)"]
    A --> E["Two-photon / micro-stereolithography"]
    A --> F["Volumetric / tomographic"]
    B --> B1["355 nm DPSS or 405 nm diode<br/>high brightness, small spot"]
    C --> C1["365-405 nm LED or lamp<br/>etendue-matched to DMD"]
    D --> D1["Collimated 385-405 nm LED array<br/>wide-area, low brightness"]
    E --> E1["Femtosecond NIR laser<br/>NA 0.5-1.4 objective"]
    F --> F1["405 nm laser + DMD<br/>multi-angle projections"]
```

### Optical Architectures by Process

#### Laser Vector-Scan SLA

The beam is conditioned, expanded, steered by two galvanometer mirrors, and focused on the resin surface.

```mermaid
flowchart LR
    L["Laser source"] --> M["Modulation<br/>(AOM / diode drive / shutter)"]
    M --> BE["Beam expander<br/>+ spatial filter"]
    BE --> G["XY galvanometer scanner"]
    G --> F["f-theta lens or<br/>dynamic focus (z-shifter)"]
    F --> R["Resin surface"]
    L -.-> PD["Photodiode power monitor"]
    PD -.-> M
```

**Gaussian spot size and depth of focus.** For a Gaussian beam of input radius $w_{in}$ at a lens of focal length $f$:

$$w_0=\frac{M^2\,\lambda\,f}{\pi\,w_{in}}\qquad z_R=\frac{\pi\,w_0^2}{M^2\,\lambda}$$

**Exposure from a moving spot (Jacobs model).** For laser power $P_L$, scan speed $V_s$ and $1/e^2$ beam radius $W_0$, the peak surface exposure along the scan line is:

$$E_{max}=\sqrt{\frac{2}{\pi}}\;\frac{P_L}{W_0\,V_s}$$

The cured line width is:

$$L_w=B\sqrt{\frac{C_d}{2D_p}}\qquad (B=2W_0)$$

**Field-position effects:**

- **Obliquity:** at scan angle $\alpha$ from the surface normal, the spot elongates by $1/\cos\alpha$ in the scan direction and irradiance falls by about $\cos\alpha$.
- **Focal-surface curvature:** with post-objective scanning, the focal surface is curved, so the beam defocuses toward the edges of a flat resin surface. Dynamic focus modules or f-theta lenses compensate.
- **Distortion:** pincushion/barrel distortion is removed with a measured position lookup table (grid calibration).
- **Spot size:** it varies slightly across the field, so power or speed should be compensated by scan position when high accuracy is needed.

#### DLP Projection

A digital micromirror device (DMD) is an array of tilting micromirrors that steer light toward the projection lens (on) or toward a beam dump (off). Typical tilt is about ±12°. Pixel pitches of roughly 5–11 µm and resolutions from 1080p to 4K-class are common.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 260" width="100%" role="img" aria-label="DLP light engine optical train">
<title>DLP Light Engine Optical Train (svg_diagram)</title>
<text x="10" y="24" font-size="15" font-weight="bold" fill="currentColor">DLP Light Engine Optical Train (svg_diagram)</text>
<rect x="10" y="70" width="100" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="60" y="100" font-size="12" text-anchor="middle" fill="currentColor">LED array</text>
<text x="60" y="118" font-size="11" text-anchor="middle" fill="currentColor">365-405 nm</text>
<rect x="140" y="70" width="100" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="190" y="100" font-size="12" text-anchor="middle" fill="currentColor">Collimator</text>
<text x="190" y="118" font-size="11" text-anchor="middle" fill="currentColor">TIR / condenser</text>
<rect x="270" y="70" width="110" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="325" y="100" font-size="12" text-anchor="middle" fill="currentColor">Homogenizer</text>
<text x="325" y="118" font-size="11" text-anchor="middle" fill="currentColor">fly's-eye / rod</text>
<rect x="410" y="70" width="100" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="460" y="100" font-size="12" text-anchor="middle" fill="currentColor">Relay + TIR</text>
<text x="460" y="118" font-size="11" text-anchor="middle" fill="currentColor">prism</text>
<rect x="540" y="70" width="70" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="575" y="100" font-size="12" text-anchor="middle" fill="currentColor">DMD</text>
<text x="575" y="118" font-size="11" text-anchor="middle" fill="currentColor">image</text>
<rect x="640" y="70" width="100" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="690" y="100" font-size="12" text-anchor="middle" fill="currentColor">Projection</text>
<text x="690" y="118" font-size="11" text-anchor="middle" fill="currentColor">lens</text>
<rect x="770" y="70" width="80" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="810" y="100" font-size="12" text-anchor="middle" fill="currentColor">Window</text>
<text x="810" y="118" font-size="11" text-anchor="middle" fill="currentColor">+ resin</text>
<line x1="110" y1="105" x2="138" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="240" y1="105" x2="268" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="105" x2="408" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="105" x2="538" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="610" y1="105" x2="638" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="740" y1="105" x2="768" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="60" y="170" font-size="11" text-anchor="middle" fill="currentColor">Etendue-limited</text>
<text x="60" y="185" font-size="11" text-anchor="middle" fill="currentColor">source area</text>
<text x="325" y="170" font-size="11" text-anchor="middle" fill="currentColor">Flattens profile</text>
<text x="325" y="185" font-size="11" text-anchor="middle" fill="currentColor">(optical uniformity)</text>
<text x="575" y="170" font-size="11" text-anchor="middle" fill="currentColor">Gray-level mask</text>
<text x="575" y="185" font-size="11" text-anchor="middle" fill="currentColor">(digital uniformity)</text>
<text x="690" y="170" font-size="11" text-anchor="middle" fill="currentColor">Sets pixel size,</text>
<text x="690" y="185" font-size="11" text-anchor="middle" fill="currentColor">MTF, distortion</text>
<text x="810" y="170" font-size="11" text-anchor="middle" fill="currentColor">Transmission</text>
<text x="810" y="185" font-size="11" text-anchor="middle" fill="currentColor">loss and scatter</text>
<text x="10" y="230" font-size="11" fill="currentColor">Light flows left to right; uniformity is shaped optically at the homogenizer and digitally at the DMD.</text>
</svg>

**Pixel size and build area.** With DMD pitch $p$ and projection magnification $m$, the pixel at the build plane is $p_{bp}=m\,p$, and the build area is $N_x p_{bp}\times N_y p_{bp}$. Finer pixels mean a smaller build area for a given DMD, which is the fundamental resolution–area trade-off. Larger areas use pixel-shift (sub-frame shifting, "XPR"-style) or multi-projector tiling.

**Etendue.** Etendue (geometric extent) is conserved through a lossless optical system:

$$G=n^2\,A\,\Omega\;\approx\;n^2\,A\,\pi\sin^2\theta$$

Only the part of the source with $G_{source}$ within the DMD acceptance $G_{DMD}$ can be used. An upper bound on collection efficiency is:

$$\eta_{coupling}\le\min\!\left(1,\;\frac{G_{DMD}}{G_{source}}\right)$$

**Other DLP engineering points:**

- **Projection lens:** UV-grade, usually telecentric or near-telecentric, so pixel size stays constant with small height changes of the resin surface. Non-telecentric designs change magnification with focus position.
- **Keystone and distortion:** an off-axis or tilted projector produces trapezoidal distortion. Correct it with a calibrated homography or polynomial pre-warp applied to the layer image.
- **Gray-level images:** DMD mirrors are binary, so gray levels are produced by time-slicing (pulse-width modulation) within the exposure. This gives access to anti-aliased edges and flat-field attenuation.
- **Contrast and leakage:** the off-state leaks a small fraction of light. In long exposures this can cure a thin unintended film across non-image regions. Reduce it by lowering irradiance and using a suitable UV absorber.
- **Multi-projector tiling:** overlap zones are blended with complementary gain ramps so that the summed dose is constant across seams (see the uniformity section).

#### LCD-Masked SLA (MSLA)

A monochrome LCD acts as a pixelated shutter in front of a collimated LED array. The panel's polarizers and liquid crystal modulate transmission per pixel.

**Optical considerations:**

- **Collimation:** the LED array uses per-LED TIR lenses and/or a Fresnel or collimating sheet to produce nearly parallel light. Poor collimation causes oblique rays to pass through neighboring pixels and blur the image.
- **Blur estimate:** a geometric approximation of lateral spread for collimation half-angle $\theta_c$ through layers of thickness $t_i$ and refractive index $n_i$ is:

$$\delta\approx\sum_i \frac{t_i\,\tan\theta_c}{n_i}$$

- **Transmission:** panels pass only a small fraction of incident light at 365–405 nm, typically single-digit percent to about 10% for monochrome panels. This varies widely by panel and age [Inference]. Longer wavelengths (405 nm) pass better than 365 nm, which is a main reason 405 nm dominates MSLA.
- **Thermal and UV ageing:** panels heat up and degrade (polarizer yellowing, transmission loss), so cooling and periodic replacement are required, and transmission drifts over time.
- **Pixel pitch:** typically about 18–50 µm, which sets a fixed in-plane resolution tied to the panel.
- **Angular dependence:** LCD transmission depends on incidence angle, which creates edge-to-center irradiance differences even with a uniform LED field.

#### Two-Photon Polymerization and Volumetric Approaches

- **2PP:** a high-NA objective focuses a femtosecond beam. Absorption is proportional to $I^2$, so polymerization occurs only above a threshold in a sub-micrometer voxel. Writing uses galvo or piezo scanning. Uniformity here means stable focal-spot quality and power, not area flatness.
- **Tomographic volumetric printing:** a DMD or laser projects a series of 2D patterns from many angles into a rotating vial of resin. Each angle's dose accumulates volumetrically, so uniformity and calibration of the projected patterns directly affect the cured shape.

#### Window, Vat and Film Optics

- The vat bottom is typically glass or silicone/PDMS plus a release film (FEP, PFA or similar), usually 0.05–0.15 mm thick. All of these absorb, reflect and scatter some light.
- Scratches, haze, wrinkles, resin residue and cured specks on the window locally block or scatter light and create stable, repeatable dark spots.
- Oxygen-permeable windows (used in continuous processes such as CLIP-type systems) maintain a thin uncured "dead zone" above the window. The dead-zone thickness depends on irradiance, so non-uniform irradiance also varies the dead zone and the continuous-growth behavior.
- Anti-reflection coatings and clean, flat windows are part of the optical design.

### Image Formation Quality Metrics

| Metric | Meaning | Why It Matters |
| --- | --- | --- |
| Pixel size at build plane | $p_{bp}=m\,p$ | Sets nominal XY resolution |
| MTF (modulation transfer function) | Contrast vs. spatial frequency | Determines edge sharpness and minimum feature |
| Distortion (%) | Deviation of image points from ideal grid | Dimensional accuracy |
| Telecentricity | Chief-ray angle at image | Pixel-size stability with $z$ |
| Depth of focus | About $\pm N_{img}\,c$ for image-side f-number $N_{img}$ and allowed blur $c$ | Tolerance to window flatness and layer height |
| Contrast ratio | On/off light ratio | Background cure |
| Stray light and flare | Unwanted scatter | Halos, ghosting |

### Sources of Non-Uniformity

| Category | Cause | Typical Signature |
| --- | --- | --- |
| Spatial, optical | Gaussian-like or lumpy source profile | Center-bright, edge-dim map |
| Spatial, optical | $\cos^4\theta$ falloff in non-telecentric imaging | Smooth radial roll-off |
| Spatial, optical | Vignetting, aperture clipping | Dim corners |
| Spatial, optical | LED die imaging, array spacing, TIR lens mismatch | Periodic hot/cold spots |
| Spatial, optical | Poor collimation (MSLA) | Edge dimming plus pixel bloom |
| Spatial, component | LCD angular transmission, panel mura | Panel-specific blotches |
| Spatial, component | Dirty, scratched or wrinkled window or film | Local dark spots |
| Laser-specific | Obliquity, spot size and focus variation vs. scan angle | Radial line-width and depth variation |
| Resin-related | Scattering fillers (ceramics, etc.), settling pigments | Layer-to-layer depth change |
| Temporal | LED warm-up, thermal droop | Dose drift in first minutes |
| Temporal | Ageing (LED, lamp, LCD) | Slow decline over hundreds of hours |
| Temporal | Power supply ripple, PWM aliasing | Banding at specific exposure times |

For a lens imaging a uniformly radiating object, off-axis irradiance follows:

$$E(\theta)=E_0\cos^4\theta$$

At a $15^\circ$ field angle this is $\cos^4(15^\circ)\approx0.87$, a 13% falloff before any other effects. Telecentric designs largely avoid this.

### Measurement and Mapping

#### Instruments

- **UV radiometer or optical power meter** (thermopile or UV-enhanced photodiode). Spot-measures irradiance. Check that the sensor's spectral response covers your wavelength, that it is calibrated for it, and that its cosine response is adequate.
- **Beam profiler / UV-sensitive camera.** Maps the whole field at once. Needs flat-field and attenuation calibration.
- **Knife-edge or slit scan.** Measures laser spot size and profile.
- **Fluorescent or photosensitive targets.** Qualitative maps for alignment.
- **Print-based cure tests.** Measure actual cured thickness and line width across the plate (the true process-level check).

#### Measurement Practice

1. Warm up the source to steady state before measuring.
2. Measure at the real resin-contact plane height, including the window and film in the optical path, or characterize their transmission separately.
3. Use a regular grid, at least 3×3 for a quick check and 5×5 to 9×9 for correction maps, with the sensor aperture small relative to the field.
4. Repeat each point several times and average. Record temperature.
5. Use the same layer image (for example, an all-white frame) and exposure settings as production.
6. Log results with a date and hours-of-operation stamp for trending.

#### Uniformity Metrics

With sampled irradiance values $I_k$ having minimum $I_{min}$, maximum $I_{max}$, mean $\bar I$ and standard deviation $\sigma$:

$$U_{min/max}=\frac{I_{min}}{I_{max}}\qquad U_{M}=1-\frac{I_{max}-I_{min}}{I_{max}+I_{min}}\qquad CV=\frac{\sigma}{\bar I}$$

Different vendors use different definitions, so always state which one is used.

**Example:** A 3×3 irradiance map in mW/cm² measured at the build plane:

```text
 38.2   41.0   37.9
 41.5   45.0   41.1
 37.5   40.8   38.0
```

```python
import numpy as np

def uniformity_metrics(irr):
    irr = np.asarray(irr, dtype=float)
    mn, mx, mean, std = irr.min(), irr.max(), irr.mean(), irr.std()  # population std
    return {
        "min/max": mn / mx,
        "michelson": 1 - (mx - mn) / (mx + mn),
        "cv_percent": 100 * std / mean,
        "eta_correction": mn / mean,   # fraction of mean irradiance kept if flattened to the minimum
    }

grid = [[38.2, 41.0, 37.9],
        [41.5, 45.0, 41.1],
        [37.5, 40.8, 38.0]]
for k, v in uniformity_metrics(grid).items():
    print(f"{k:>15}: {v:.3f}")
```

**Output**

```text
        min/max: 0.833
      michelson: 0.909
     cv_percent: 5.753
 eta_correction: 0.935
```

At a fixed exposure time, center versus corner cure depth differs by:

$$\Delta C_d=D_p\ln\!\left(\frac{45.0}{37.5}\right)=0.12\,\text{mm}\times0.182\approx22\,\mu m$$

for $D_p=0.12\,mm$. That is a large fraction of a typical layer thickness, which shows why a map that looks "only 17% low at the edge" matters.

### Uniformity Correction Methods

#### Overall Workflow

```mermaid
flowchart TD
    A["Warm up and stabilise source"] --> B["Capture irradiance map at build plane"]
    B --> C["Compute metrics: min/max, CV"]
    C --> D{"Within specification?"}
    D -- "Yes" --> H["Log baseline and release"]
    D -- "No" --> E["Hardware fixes: clean, align, refocus, replace parts"]
    E --> F["Compute flat-field gain mask"]
    F --> G["Load mask into slicer or firmware"]
    G --> B
```

#### Hardware and Optical Methods

- **Homogenizers:** fly's-eye (microlens-array) integrators or integrating light pipes convert a lumpy source profile into a near-top-hat illumination at the DMD. This is the first and most effective step in DLP engines.
- **Field and relay design:** Köhler-style illumination and telecentric illumination reduce angular and radial falloff.
- **Collimation quality (MSLA):** per-LED TIR optics, Fresnel collimators, louvered films or longer path lengths narrow the angular distribution and reduce both blur and edge dimming.
- **LED array layout:** pitch, drive balance and zone-level current trimming can flatten the field. Some systems drive LED zones independently ("local dimming").
- **Apodizing or gradient filters:** a physical neutral-density gradient placed at an intermediate plane can offset a known radial profile.
- **Diffusers:** reduce hot spots and speckle but cost efficiency and can increase stray light.
- **Beam shaping for lasers:** beam expanders, spatial filters and anamorphic prisms/lenses for diode sources; flat-top shapers in some designs.
- **Window maintenance:** clean, flat, scratch-free windows and a tensioned, wrinkle-free film.

#### Digital Flat-Field (Gray-Mask) Correction

Because projection systems can modulate per pixel, a measured irradiance map $I(x,y)$ can be inverted. Choose a target irradiance $I_t\le\min I$, then apply a relative gain:

$$g(x,y)=\frac{I_t}{I(x,y)}\le 1$$

- **DMD (PWM-linear):** the gray value is $G=255\,g$ because time-sliced duty cycle is roughly linear in dose.
- **LCD (nonlinear):** transmission is a nonlinear function $T(G)$ of the gray level, so use the inverse of the measured response: $G=T^{-1}\!\big(g\cdot T(255)\big)$.

**Trade-offs and constraints:**

- Flattening to the minimum lowers the available irradiance on average by $\eta=I_t/\bar I$, which increases exposure time.
- Using a target above the minimum (a percentile) preserves speed but leaves under-dosed regions where $g$ would exceed 1.
- Quantization (8-bit gray) is generally fine. At $g=0.7$ there are about 178 usable levels, so the quantization step is a small fraction of a percent of dose.
- Partially covered edge pixels (anti-aliasing gray values) must be scaled by the mask in the dose domain so edge exposure stays proportionate.
- The mask is valid only for the measured source state (temperature, wavelength, age), window and optical alignment, so re-measure after maintenance.

**Example:** a flat-field mask generator and applicator in Python:

```python
import numpy as np
from scipy.interpolate import RectBivariateSpline

def build_correction_mask(x_mm, y_mm, irr, px_pitch_mm, shape_px, T_lut, target_percentile=0.0):
    """
    x_mm, y_mm : 1-D increasing sample coordinates (mm) of the measurement grid
    irr        : 2-D array [len(y_mm), len(x_mm)] irradiance (mW/cm^2)
    px_pitch_mm: pixel pitch at build plane (mm)
    shape_px   : (rows, cols) of the display / DMD image
    T_lut      : length-256 relative transmission vs gray level (increasing, T_lut[255] = 1)
    target_percentile: 0 -> flatten to the dimmest point; >0 allows residual under-dose
    """
    rows, cols = shape_px
    k = min(3, len(x_mm) - 1, len(y_mm) - 1)            # cubic if enough points, else lower order
    spline = RectBivariateSpline(y_mm, x_mm, irr, kx=k, ky=k)
    xs = (np.arange(cols) + 0.5) * px_pitch_mm
    ys = (np.arange(rows) + 0.5) * px_pitch_mm
    I = spline(ys, xs)                                  # per-pixel irradiance map
    I_t = np.percentile(I, target_percentile)           # target irradiance
    g = np.clip(I_t / I, 0.0, 1.0)                      # required relative transmission
    gray = np.interp(g, T_lut, np.arange(256))          # invert display response
    return np.rint(gray).astype(np.uint8), I, I_t

def apply_mask(layer_u8, mask_u8, T_lut):
    cover = layer_u8.astype(np.float32) / 255.0         # anti-aliased coverage 0..1
    T_out = cover * T_lut[mask_u8]                      # scale in the dose (transmission) domain
    return np.rint(np.interp(T_out, T_lut, np.arange(256))).astype(np.uint8)
```

Validation steps: re-measure with an all-white corrected frame, confirm $U_{min/max}$ is within specification, and verify with a printed cure-depth test (below).

#### Laser Scan-Position Compensation

- **Position table:** measure a printed or optical grid and store per-point coordinate corrections.
- **Power or speed compensation:** modulate laser power (AOM or diode current) or scan speed as a function of scan angle to hold $E_{max}$ constant, using the obliquity and spot-size trend measured on your machine.
- **Dynamic focus:** keep spot size and focus constant across the field.
- **Power monitoring:** a pick-off photodiode with feedback holds output constant against drift.

#### Multi-Projector Tiling and Edge Blending

In an overlap region of width $w$, assign each projector a complementary gain ramp $\alpha_1(x)$ and $\alpha_2(x)$ satisfying:

$$\alpha_1(x)+\alpha_2(x)=1$$

in the *dose* domain, so the sum of the two exposures is constant across the seam. If the display or DMD response is nonlinear, apply the ramps after linearization. Precise sub-pixel alignment is required, since misregistration produces visible seam lines.

#### Closed-Loop Temporal Stability

- Constant-current LED drivers with thermal management and temperature sensing.
- Photodiode feedback to regulate optical power rather than electrical current.
- Fixed warm-up before the first layer.
- Scheduled recalibration (for example, every set number of operating hours, and after any optical service) with a logged baseline for trend analysis.
- Avoid PWM frequencies or exposure times that alias with the frame or bit-plane timing, which can produce banding.

### Worked Examples

#### Example 1: Laser Spot and Cure Depth

**Given:** 355 nm laser, $M^2=1.2$, input radius $w_{in}=1\,mm$, focal length $f=300\,mm$, power $P_L=100\,mW$, scan speed $V_s=500\,cm/s$, $E_c=10\,mJ/cm^2$, $D_p=0.1\,mm$.

**Spot radius:**

$$w_0=\frac{1.2\times 0.355\times10^{-3}\,\text{mm}\times300\,\text{mm}}{\pi\times1\,\text{mm}}\approx0.0407\,\text{mm}\;(\approx81\,\mu m\text{ diameter})$$

**Rayleigh range:**

$$z_R=\frac{\pi(0.0407)^2}{1.2\times0.355\times10^{-3}}\approx12\,\text{mm}$$

**Peak exposure:**

$$E_{max}=0.798\times\frac{100\,\text{mW}}{(0.00407\,\text{cm})(500\,\text{cm/s})}\approx39\,\text{mJ/cm}^2$$

**Cure depth:**

$$C_d=0.1\,\text{mm}\times\ln(3.9)\approx0.137\,\text{mm}$$

The long Rayleigh range means focus tolerance is not the limiting factor on the central axis. Edge-of-field obliquity and spot growth are the more likely causes of uniformity loss.

#### Example 2: DLP Pixel Size, Irradiance and Exposure Time

**Given:** DMD 1920×1080, 10.8 µm pitch, magnification 5×. 405 nm LED with 10 W optical output. Total optical efficiency of collection, homogenizer, DMD and projection lens is 25%. $E_c=8\,mJ/cm^2$, $D_p=0.12\,mm$, target $C_d=0.075\,mm$ for a $50\,\mu m$ layer (about 50% overcure).

- Pixel at build plane: $10.8\times5=54\,\mu m$.
- Build area: $1920\times0.054=103.7\,mm$ by $1080\times0.054=58.3\,mm$, about $60.5\,cm^2$.
- Irradiance: $2.5\,W/60.5\,cm^2\approx41\,mW/cm^2$.
- Required dose: $E=8\,e^{0.075/0.12}=8\times1.868\approx14.9\,mJ/cm^2$.
- Exposure time: $t=14.9/41\approx0.36\,s$.

**Edge at 80% irradiance (same exposure time):**

- Edge dose: $14.9\times0.8=11.9\,mJ/cm^2$.
- Edge cure depth: $0.12\ln(11.9/8)\approx0.048\,mm$, which is below the $50\,\mu m$ layer thickness.

That region is under-cured and prone to weak interlayer adhesion and delamination. A 20% irradiance deficit produces a $\Delta C_d$ of $0.12\ln(1/0.8)\approx27\,\mu m$.

#### Example 3: Etendue Coupling

**Given:** DMD active area about $118\,mm^2$ (nominal, 1080p at about 7.6 µm pitch) with an f/2.4 acceptance (half-angle about $12^\circ$). LED emitting area $9\,mm^2$, Lambertian.

- $G_{DMD}\approx118\times\pi\times\sin^2(12^\circ)\approx16\,mm^2\,sr$.
- $G_{LED}=\pi\times9\approx28\,mm^2\,sr$.
- Coupling upper bound: $16/28\approx0.57$.

At best, about 57% of the LED's emitted light can enter the DMD acceptance, before any lens, coating or DMD losses. A brighter but larger emitter does not necessarily increase useful irradiance. Check the datasheet for the exact DMD dimensions and acceptance [Inference: nominal values].

#### Example 4: MSLA Blur from Collimation

**Given:** 2 mm cover glass ($n\approx1.5$) between LCD pixel layer and film; collimation half-angle $\theta_c=1.5^\circ$.

$$\delta\approx\frac{2\,\text{mm}\times\tan(1.5^\circ)}{1.5}\approx35\,\mu m$$

This is roughly one pixel at a 35 µm pitch, so effective resolution is degraded noticeably. Reducing the glass thickness or improving collimation directly sharpens the image. This is a first-order geometric estimate and ignores diffraction and scatter.

### Validation Through Print Tests

- **Cure-depth plate:** expose isolated single-layer patches at grid positions at a fixed time, then measure the cured thickness with a micrometer or gauge. Thickness variation maps directly to dose variation through $\Delta C_d=D_p\Delta E/E$.
- **Exposure ladder:** several exposure times per location to build local working curves ($D_p$, $E_c$) rather than assuming uniform values.
- **Dimensional test:** printed squares or calibration grids across the plate to check XY size and position (distortion, bloom, scaling).
- **Resin-specific verification:** repeat when changing resin, since scattering, pigments and photoinitiator content change $D_p$ and $E_c$.
- **Repeatability:** run the same test over days and across warm-up conditions.

### Troubleshooting Matrix

| Symptom | Likely Cause | Typical Remedy |
| --- | --- | --- |
| Edges soft or detaching, center fine | Edge irradiance low (falloff, collimation) | Re-map, apply flat-field mask, check collimator and homogenizer |
| Periodic stripes or bright/dim cells | LED array/TIR lens mismatch, diffuser pattern | Rebalance zone currents, adjust diffuser, re-seat optics |
| Recurring dark spots, same location | Window scratch, dirt, cured speck | Clean/replace window or film |
| Edges bloom, fine features lost | Poor collimation, thick glass stack, over-exposure | Improve collimation; reduce exposure; check glass thickness |
| Sizes drift over the first minutes | LED/panel thermal drift | Add warm-up, thermal control, closed-loop power |
| Slow decline in cure over weeks | LED or LCD ageing | Re-measure, re-calibrate, replace aged parts |
| Banding across layers | PWM/bit-plane aliasing, supply ripple | Change exposure time or PWM frequency; check driver |
| Seam lines in tiled prints | Misaligned overlap or wrong blending gamma | Re-register tiles; apply blending in the dose domain |
| Laser lines wider at the field edge | Obliquity, spot growth, defocus | Dynamic focus, position/power compensation |
| Thin film on non-image regions | Off-state leakage (low contrast) | Lower irradiance, add UV absorber, shorten exposure |

### Safety, Compliance and Maintenance

**Safety:**

- **Lasers:** the 355/405 nm sources in SLA systems are typically Class 3B or 4 internally, so enclosures and interlocks are required (see IEC 60825-1 for classification and requirements). Never defeat interlocks during alignment.
- **LED and lamp sources:** UV-A and blue-light hazards to eyes and skin are assessed under IEC 62471. Use UV-blocking covers (the orange/amber acrylic common on printers) and avoid direct viewing of the light engine.
- **Mercury lamps:** warm-up/restrike delay, high temperature, possible lamp rupture, and hazardous-material disposal.
- **Resin handling:** resins are skin sensitizers, so wear gloves and handle according to the safety data sheet.

**Maintenance:**

- Keep optics, windows and films clean and inspect them for scratches and haze.
- Check mechanical alignment and focus after any transport or service.
- Replace consumables (film, LCD, LED boards) per measured performance, not only per calendar time.
- Keep a calibration log of irradiance maps and thresholds with dates and operating hours.
- Re-run the uniformity workflow after any change to the source, optics, window, film or resin type.

### Design Trade-offs and Selection Guidance

| Decision | Favors | Cost |
| --- | --- | --- |
| 355 nm DPSS vs. 405 nm diode | Beam quality, narrow band, high-end industrial accuracy | Cost and complexity |
| LED DLP vs. LCD (MSLA) | DLP: sharp edges, high irradiance, control of dose; MSLA: large area at low cost | DLP: price and etendue limit; MSLA: LCD wear and low transmission |
| Smaller pixel pitch | Higher resolution | Smaller build area, lower irradiance |
| Stronger homogenization | Better optical uniformity | Light loss and added optical components |
| Aggressive digital flat-fielding | Flat dose without hardware changes | Lower average irradiance and longer exposure |
| Higher power | Faster layers | More heat, ageing and stray light/leakage |

**Conclusion**

Light delivery in VPP is a coupled system. The source must match the photoinitiator and survive the optical train, the optics must form a sharp, distortion-controlled image within etendue limits, and uniformity must be established optically and then trimmed digitally with measured maps and monitored over time. Because cure depth responds logarithmically to dose, a 10–20% irradiance variation still translates into tens of micrometers of cure-depth error, which is why measurement-driven mapping, flat-field correction and routine re-calibration are standard practice. Treat all vendor-independent numbers here as starting points and validate on your own hardware and resin.

**Related Topics**

- Photoinitiator systems, UV absorbers and resin optical formulation
- Working curve calibration (Jacobs model) and exposure ladders
- Oxygen inhibition, dead zones and continuous (CLIP-type) printing
- Galvanometer scanner calibration and f-theta lens design
- DMD architecture, pixel-shifting and gray-scale generation
- MSLA panel characterization, collimation optics and thermal management
- Geometric calibration, homography pre-warp and XY dimensional compensation
- Photobiological and laser safety standards (IEC 60825-1, IEC 62471)
- Scattering resins (ceramic- and filler-loaded) and cure-depth behavior
- Two-photon polymerization optics and tomographic volumetric printing