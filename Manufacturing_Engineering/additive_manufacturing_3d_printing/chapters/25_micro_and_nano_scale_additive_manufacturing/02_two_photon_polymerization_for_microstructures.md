## Two Photon Polymerization for Microstructures


### Overview

**Two-photon polymerization (2PP)**, also called two-photon lithography (TPL) or femtosecond direct laser writing (DLW), is a vat-photopolymerization-type additive manufacturing process. A tightly focused, pulsed near-infrared (NIR) laser solidifies a photosensitive resin only inside the focal volume, through **two-photon absorption (TPA)**. Moving the focus through the resin, or moving the sample through the focus, writes arbitrary 3D geometries voxel by voxel without a mask, layer recoating, or projection optics.

2PP is the main route to true 3D micro- and nanostructures with feature sizes from roughly 100 nm to several micrometres, and overall structure sizes from tens of micrometres to a few millimetres. Larger parts are possible with stitching, at the cost of long build times. It is widely used for micro-optics, photonic crystals, mechanical metamaterials, microfluidics, biomedical scaffolds, and micro-robots.

**Key Points**

- Polymerization depends nonlinearly (quadratically) on local light intensity, which confines the reaction to a sub-femtolitre volume, the **voxel**.
- NIR light (typically 700–800 nm) penetrates transparent resins, so structures can be written inside the volume rather than only at a surface.
- The polymerization **threshold** lets features be smaller than the optical diffraction limit of the focal spot.
- Resolution is traded against **throughput**. Single-focus serial writing is slow, and much current research targets parallelization.

### Physical Principles

#### Two-Photon Absorption

TPA is a third-order nonlinear optical process, predicted by Maria Göppert-Mayer in 1931 and first observed experimentally after the invention of the laser. A molecule absorbs two photons nearly simultaneously (within about a femtosecond, via a virtual intermediate state). The combined energy brings it to an excited state that would normally need one photon of twice the energy (half the wavelength).

The molecular TPA strength is the **two-photon absorption cross-section** $\sigma_2$, measured in Göppert-Mayer units:

$$1\,\text{GM} = 10^{-50}\,\text{cm}^4\,\text{s}\,\text{photon}^{-1}$$

For a photon flux $\Phi = I/(h\nu)$, the TPA excitation rate per molecule scales as

$$W_{TPA} \approx \sigma_2\,\Phi^2 \propto I^2$$

The numerical prefactor (for example, a factor of 1/2) depends on the convention used to define $\sigma_2$, so compare cross-section values only when they use the same convention.

#### Why Pulsed Lasers Are Used

TPA rates are tiny at ordinary intensities, so ultrashort pulses supply the required peak intensity at modest average power. For a pulse train with repetition rate $f$ and pulse duration $\tau$:

$$\langle I^2(t)\rangle = g_p\,\frac{\langle I\rangle^2}{f\,\tau}$$

where $g_p$ is a pulse-shape factor (about 0.66 for Gaussian and 0.59 for sech² pulses). For $f = 80\,\text{MHz}$ and $\tau = 100\,\text{fs}$, the duty cycle is $f\tau = 8\times10^{-6}$. The quadratic term is therefore about $10^{5}$ times larger than for a continuous-wave beam of equal average power (before applying $g_p$).

A commonly used estimate (Denk, Strickler and Webb, 1990, for two-photon fluorescence microscopy) gives the number of photon pairs absorbed per molecule per pulse for a diffraction-limited focus:

$$n_a \approx \frac{p_0^2\,\sigma_2}{\tau\,f^2}\left(\frac{(NA)^2}{2\hbar c\,\lambda}\right)^2$$

where $p_0$ is the average power. This is a paraxial approximation and becomes less accurate at very high NA.

#### Spatial Confinement

Because the rate scales with $I^2$, the effective point spread function (PSF) for polymerization is the square of the one-photon intensity PSF. Absorption falls off steeply away from the focus (roughly as $1/z^4$ along the axis for a Gaussian beam). In one-photon UV curing, the whole double cone of light is absorbed. In TPA, the NIR beam passes through the cone almost unabsorbed and reacts only at the focal spot.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>One-photon versus two-photon excitation volume (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Excitation Volume: One-Photon vs Two-Photon (svg_diagram)</text>
<text x="175" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">One-photon (UV, ~390 nm)</text>
<polygon points="85,65 265,65 175,175 265,300 85,300" fill="#6fa8dc" fill-opacity="0.45" stroke="#1f5fa8" stroke-width="1.5" />
<text x="175" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Absorption along the entire light cone</text>
<text x="525" y="50" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Two-photon (NIR, ~780 nm)</text>
<polygon points="435,65 615,65 525,175 615,300 435,300" fill="#f4cccc" fill-opacity="0.25" stroke="#cc4125" stroke-width="1.2" stroke-dasharray="4 3" />
<ellipse cx="525" cy="182" rx="12" ry="34" fill="#cc0000" fill-opacity="0.85" />
<text x="525" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Absorption only in the focal voxel</text>
<text x="560" y="150" font-family="sans-serif" font-size="11" fill="#990000">voxel</text>
<line x1="350" y1="45" x2="350" y2="335" stroke="#999" stroke-width="1" stroke-dasharray="2 4" />
<text x="350" y="350" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Illustrative schematic, not to scale</text>
</svg>

#### Polymerization Chemistry

Most 2PP resists are free-radical negative-tone systems:

1. **Initiation:** a photoinitiator (PI) absorbs two photons and produces radicals, directly or through a sensitizer.
2. **Propagation:** radicals add to acrylate or methacrylate groups (or, in cationic systems, to epoxides) and form crosslinked networks.
3. **Termination and inhibition:** dissolved oxygen and added quenchers scavenge radicals.

The **polymerization threshold** arises because the radical concentration must first exceed the local inhibitor (oxygen and quencher) concentration before a gel network forms. Gelation only occurs once the dose passes a critical value $D_{th}$, and unreacted regions are removed by solvent during development. This threshold is the physical basis for sub-diffraction feature sizes.

### Voxel Model

#### Threshold Dose Model

Under a simplified Gaussian-beam threshold model, polymerization occurs wherever the accumulated dose $D \propto P^2 t$ (with $P$ the laser power and $t$ the exposure time) exceeds $D_{th}$. With $w_0$ the focal beam radius and $z_R = \pi w_0^2 n/\lambda$ the Rayleigh range, the lateral voxel diameter and axial voxel length are:

$$d \approx w_0\sqrt{\ln\!\left(\frac{P^2 t}{P_{th}^2 t_{th}}\right)}$$



$$l \approx 2 z_R\sqrt{\sqrt{\frac{P^2 t}{P_{th}^2 t_{th}}}-1}$$

Here $P_{th}$ and $t_{th}$ are the threshold power and exposure time. The ratio $P^2 t / (P_{th}^2 t_{th})$ is the dose ratio $D/D_{th}$.

**Behavior and limits of the model**

- The voxel is an **ellipsoid elongated along the optical axis**. Axial-to-lateral aspect ratios of roughly 3–5 are typical for high-NA oil-immersion focusing, though the exact value depends on the setup and resist.
- Voxel size grows only logarithmically (lateral) and with a square-root-like dependence (axial) as dose rises. Fine control near threshold is therefore possible, but the process is sensitive to small power fluctuations.
- The model ignores radical diffusion, oxygen replenishment, thermal effects, resist-specific kinetics, vectorial high-NA focusing, and aberrations. Measured voxel sizes will deviate from it, and the model should be calibrated against experiments for each resist and instrument.

#### Resolution Definitions

| Metric | Meaning | Typical Magnitude (varies by system) |
| --- | --- | --- |
| Voxel / line width | Smallest single written feature | ~100–300 nm lateral |
| Two-line resolution | Smallest resolvable gap between neighboring lines | ~200–500 nm |
| Axial voxel length | Feature size along the optical axis | ~0.5–1.5 µm |
| Optical diffraction limit | $0.61\lambda/NA$ (Airy radius) | ~340 nm at 780 nm and NA 1.4 |

Reports of single-line widths of ~120 nm (Kawata et al., *Nature*, 2001) and of much smaller lines using STED-inspired inhibition schemes exist. Reproducibility of such results depends on the resist, the writing strategy, and the operator.

### Instrumentation

#### System Architecture

<thinking_placeholder/>

```mermaid
flowchart LR
    L[Femtosecond NIR Laser] --> PC[Power Control: AOM, EOM or Waveplate and Polarizer]
    PC --> BE[Beam Expander]
    BE --> SC[Scanner: Galvo or Piezo Stage]
    SC --> OBJ[High-NA Objective]
    OBJ --> R[Photoresist on Substrate]
    CAM[Camera / Interface Finder] -.-> OBJ
    CTRL[Controller and Job File] --> PC
    CTRL --> SC
```

#### Components

- **Laser:** Ti:sapphire oscillators (about 700–1000 nm, ~80 MHz, 50–150 fs) or frequency-doubled fiber lasers (780 nm, ~100 fs, ~80 MHz) are common. Average power at the sample is typically a few to tens of mW.
- **Power control:** acousto-optic or electro-optic modulators provide fast on/off switching and intensity modulation. A half-wave plate with a polarizer provides slow, coarse adjustment.
- **Focusing objective:** NA 1.3–1.4 oil-immersion objectives at 63× or 100× are typical. In dip-in configurations the objective is immersed directly in the resist, which avoids refractive-index mismatch at the substrate. Index mismatch causes spherical aberration that elongates and degrades the voxel.
- **Scanning:** galvanometer mirrors write fast in-plane lines. Piezo and motorized stages provide precise axial positioning and long-range stitching.
- **Dispersion management:** femtosecond pulses broaden as they pass through the optics, which lowers peak intensity. Pre-chirp compensation (for example, prism or grating compressors) is often used, and [Inference] its necessity depends on laser pulse width and optical path.
- **Interface detection:** a camera or reflection-based detector locates the substrate–resist interface for accurate first-layer placement.

Representative commercial systems include Nanoscribe (Photonic Professional, Quantum X), UpNano (NanoOne), Femtika, and Microlight3D.

#### Thermal and Repetition-Rate Considerations

At 80 MHz the pulse spacing is 12.5 ns. The thermal diffusion time across a ~0.25 µm focus in a polymer, with a typical thermal diffusivity of ~$10^{-7}\,\text{m}^2/\text{s}$, is of the order of 100 ns. [Inference] Heat can therefore accumulate over many pulses, which can contribute to microexplosions, bubbles, and local resist damage at high power or low scan speed. Lower-repetition-rate amplified systems (kHz–MHz) behave differently and use different parameter windows.

### Materials

#### Photoresists

| Resist | Type | Typical Use |
| --- | --- | --- |
| IP-Dip, IP-L 780 (Nanoscribe) | Acrylate-based negative | High-resolution small features |
| IP-S, IP-Q (Nanoscribe) | Acrylate-based negative | Larger or smoother structures, optics |
| SU-8 | Epoxy-based negative (cationic) | Stiff, stable microstructures |
| OrmoComp, Ormocer | Organic-inorganic hybrid | Optics, microfluidics, biocompatible parts |
| SZ2080 | Zr–Si hybrid sol-gel | Low shrinkage, biomedical scaffolds |
| PEGDA, gelatin methacrylate hydrogels | Water-swellable | Cell culture scaffolds |

Commercial resist formulations change over time, and individual datasheets should be checked for current specifications.

#### Photoinitiators and Sensitizers

Efficient 2PP initiators often use a donor–π–acceptor–π–donor (D–π–A–π–D) design, with TPA cross-sections from hundreds to thousands of GM (Cumpston et al., *Nature*, 1999, is a widely cited early demonstration). Conventional UV initiators such as Irgacure 369 and 819 are also used, although their cross-sections are much smaller. A high cross-section alone is not sufficient: the initiation quantum yield and the radical reactivity both matter.

#### Functional and Non-Polymer Materials

- **Metals and conductors:** two-photon photoreduction of metal ions (reported by Tanaka et al., 2002, for silver) and selective metallization after polymer writing.
- **Ceramics and glass:** nanocomposite or preceramic-polymer routes. Printing fused silica glass from silica nanocomposites was demonstrated by Kotz et al. (*Nature*, 2017); [Unverified] specific feature-size and shrinkage claims for related approaches should be checked against the original papers.
- **Glassy carbon:** pyrolysis of printed polymer structures. Linear shrinkage is substantial (reported values are large, in the tens of percent), so design must compensate for it.
- **Stimuli-responsive polymers:** liquid-crystal elastomers and hydrogels for 4D structures.

### Process Parameters and Writing Strategies

**Key Process Parameters**

- **Laser power $P$:** controls voxel size and the polymerization window.
- **Scan speed $v$:** for a continuously scanned line the local dose scales approximately as $D \propto P^2/v$.
- **Hatching distance:** spacing between adjacent lines within a layer. It is typically chosen to be 0.5–1.0× the lateral voxel size to avoid gaps.
- **Slicing distance:** layer spacing. It is typically chosen below the axial voxel length, for example about one third to one half of it for smooth surfaces.
- **Writing order and direction:** affects shrinkage distortion and stitching quality.

**Typical Writing Strategies**

- **Layer-by-layer (slicing and hatching):** simple, but surfaces show stair-stepping along the axial direction.
- **Contour plus fill:** scan the surface contour finely and fill the interior coarsely for better surface quality and speed.
- **Direct line writing (vector paths):** best for woodpiles, lattices, and waveguides. Lines are written as single continuous paths.
- **Grayscale and variable-dose writing:** modulate $P$ or $v$ during writing to control voxel size and produce graded structures.
- **Adaptive voxel (dynamic power):** use higher power for the interior and lower power for surfaces to balance speed and resolution.

### Workflow

```mermaid
flowchart TD
    A[CAD Model] --> B[STL or Path Export]
    B --> C[Slicing, Hatching or Line Path Generation]
    C --> D[Job File: power, speed, coordinates]
    D --> E[Substrate Preparation and Resist Dispensing]
    E --> F[Interface Finding and Calibration]
    F --> G[2PP Exposure]
    G --> H[Solvent Development: PGMEA then Isopropanol]
    H --> I[Drying: Critical Point or Controlled Evaporation]
    I --> J[Optional Post-Processing: UV Flood Cure, Coating, Pyrolysis]
    J --> K[Inspection: SEM, Optical Profilometry]
```

**Development and Drying**

Unexposed resist is removed in a developer (propylene glycol methyl ether acetate, PGMEA, is common for acrylates) followed by a rinse such as isopropanol. High-aspect-ratio and delicate lattice structures can collapse under capillary forces during drying. **Critical point drying** (CPD) avoids the liquid–vapor interface and is the standard remedy for fragile structures. Behavior depends on structure geometry and stiffness.

**Post-Processing**

- Flood UV exposure to complete curing and improve stiffness.
- Conformal coating by atomic layer deposition (for example, alumina) or sputtering, and electroplating after seed-layer deposition.
- Oxygen plasma or silanization for surface functionalization.
- Thermal treatment or pyrolysis for ceramic or carbon structures.

### Example

The following Python script (a) computes voxel dimensions from the threshold model using engineering approximations for $w_0$ and $z_R$, and (b) generates the line paths for a woodpile photonic-crystal-style structure and estimates write time. The approximations are $w_0 \approx 0.43\,\lambda/NA$ (matched to the FWHM of the Airy disk) and $z_R \approx n\lambda/NA^2$. These are simplifications, and real values should be calibrated experimentally.

```python
import math

# ---- Constants / assumptions (engineering approximations) ----
lam = 780e-9      # wavelength [m]
NA  = 1.4
n   = 1.518       # immersion oil / resist index (approx.)

w0  = 0.43 * lam / NA        # Gaussian-equivalent 1/e^2 radius (FWHM-matched to Airy)
zR  = n * lam / NA**2        # engineering approximation of axial Rayleigh range

def voxel(dose_ratio):
    """dose_ratio = D / D_th, with D proportional to P^2 * t."""
    if dose_ratio <= 1:
        return 0.0, 0.0
    d = w0 * math.sqrt(math.log(dose_ratio))
    l = 2 * zR * math.sqrt(math.sqrt(dose_ratio) - 1)
    return d, l

print(f"w0 = {w0*1e9:.0f} nm, zR = {zR*1e9:.0f} nm")
for p_ratio in (1.05, 1.2, 1.5, 2.0):
    dr = p_ratio**2            # fixed exposure time
    d, l = voxel(dr)
    print(f"P/Pth={p_ratio:4.2f}  lateral d={d*1e9:6.1f} nm  axial l={l*1e9:6.1f} nm  AR={l/d:4.1f}")

# ---- Woodpile layout ----
def woodpile(a=1.0, size=50.0, periods=5):
    dz = math.sqrt(2) * a / 4          # layer spacing for an FCC-type woodpile
    n_layers = 4 * periods
    n_rods = int(size // a) + 1
    lines = []
    for k in range(n_layers):
        shift = (a / 2) if (k % 4) in (2, 3) else 0.0
        z = k * dz
        for i in range(n_rods):
            pos = i * a + shift
            if pos > size: continue
            if k % 2 == 0: lines.append(((0, pos, z), (size, pos, z)))
            else:          lines.append(((pos, 0, z), (pos, size, z)))
    return lines, dz

lines, dz = woodpile()
total_um = sum(math.dist(p, q) for p, q in lines)
print(f"layer spacing = {dz:.3f} um, lines = {len(lines)}, total length = {total_um/1000:.1f} mm")
for v in (1, 10, 100):
    print(f"v={v:4d} mm/s -> write time = {total_um/1000/v:8.1f} s")
```

**Output**

```text
w0 = 240 nm, zR = 604 nm
P/Pth=1.05  lateral d=  74.8 nm  axial l= 270.2 nm  AR= 3.6
P/Pth=1.20  lateral d= 144.7 nm  axial l= 540.3 nm  AR= 3.7
P/Pth=1.50  lateral d= 215.7 nm  axial l= 854.3 nm  AR= 4.0
P/Pth=2.00  lateral d= 282.1 nm  axial l=1208.2 nm  AR= 4.3
layer spacing = 0.354 um, lines = 1010, total length = 50.5 mm
v=   1 mm/s -> write time =     50.5 s
v=  10 mm/s -> write time =      5.0 s
v= 100 mm/s -> write time =      0.5 s
```

**Interpretation**

- Raising the power from 1.05× to 2× threshold roughly quadruples the lateral voxel width. This shows why operating near threshold is the way to reach fine features and why it demands tight power stability.
- The aspect ratio of roughly 3.6–4.3 matches the usual anisotropy of single-focus 2PP.
- The write times are idealized (pure line length divided by scan speed). Real jobs add stage moves, stitching, interface finding, and acceleration limits, and the achievable scan speed depends on the scanner and the resist's required dose.

### Challenges and Mitigation

| Challenge | Cause | Common Mitigation |
| --- | --- | --- |
| Anisotropic voxel | Elongated PSF along the optical axis | Dense slicing, overlap, axial-aware path design |
| Shrinkage and distortion | Network densification and development | Pre-compensation of CAD, higher crosslink-density resists, post-cure |
| Stitching errors | Field boundaries between write fields | Overlapping fields, careful stage calibration |
| Proximity effect | Neighboring lines add dose | Dose correction near dense features |
| Bubbles / microexplosions | Excess power, heat accumulation | Reduce power, increase speed, adjust resist |
| Capillary collapse | Solvent evaporation | Critical point drying, stiffer design |
| Slow throughput | Serial point-by-point writing | Parallelization, larger voxels for interiors |
| Refractive-index mismatch | Interface between immersion medium and resist | Dip-in objectives, index matching, aberration correction |

Behavior varies with resist chemistry, instrument, and environmental conditions such as oxygen level, temperature, and humidity.

### Beyond-Diffraction and Parallel Approaches

- **STED-inspired inhibition:** a second, doughnut-shaped beam (for example, at a different wavelength) deactivates the initiator or generates inhibitors around the focus, which shrinks the effective polymerization region (Li, Gu, Fourkas and co-workers, *Science*, 2009; Fischer and Wegener, 2011–2013). Line widths well below 100 nm have been reported. The approach needs specialized photoresists and dual-beam optics.
- **Multi-focus parallel writing:** spatial light modulators (SLMs) or diffractive optical elements split the laser into multiple foci that write simultaneously, raising throughput.
- **Projection and temporal focusing:** wide-field 2PP exposes a whole plane at once using a digital micromirror device (DMD) and temporal focusing. [Unverified] Reported speed gains and attainable resolution vary across publications and should be checked for each system.
- **Hybrid writing:** a fast, lower-resolution process (for example, one-photon stereolithography) makes the bulk, and 2PP adds fine features.

### Applications

- **Micro-optics:** free-form lenses and multi-lens objectives printed directly onto optical fibers or image sensors (Gissibl et al., 2016); photonic wire bonds that connect chips (Lindenmann et al., 2012).
- **Photonic crystals and metamaterials:** woodpile and diamond-lattice structures, and mechanical metamaterials (for example, pentamode materials and lightweight lattices of the kind described by Bückmann et al., 2012, and Meza et al., *Science*, 2014).
- **Biomedical:** cell-culture scaffolds, microneedles, and drug-delivery microdevices.
- **Micro-robotics:** helical and magnetically actuated swimmers and microgrippers.
- **Microfluidics and sensors:** 3D channels, filters, and mixers integrated into lab-on-chip devices.
- **Security features:** micro-scale tags that are hard to replicate.

Bibliographic details above are given from general knowledge and should be verified against the original papers before being cited.

### Safety and Best Practice Notes

- Class 3B/4 femtosecond lasers require proper enclosure, interlocks, and eye protection.
- Many photoresists and developers (for example, PGMEA and isopropanol) are flammable or irritant, so follow the material safety data sheet and use appropriate ventilation.
- Record laser power at the sample, scan speed, resist batch, and ambient conditions for reproducibility, because 2PP results are sensitive to all of them.

**Conclusion**

Two-photon polymerization combines nonlinear optical confinement with threshold-based photochemistry to write true 3D structures with features of a few hundred nanometres and sometimes much less. Its main strengths are design freedom and resolution. Its main limitations are serial writing speed, shrinkage, and the small material palette compared with conventional manufacturing. Successful use depends on calibrating the dose model for each resist and instrument, designing for shrinkage and drying, and choosing writing strategies that balance accuracy against build time.

**Related Topics**

- Photoinitiator design and two-photon cross-section measurement (Z-scan, two-photon-excited fluorescence)
- Polymerization kinetics, oxygen inhibition, and radical diffusion modeling
- STED-inspired and RAPID lithography for sub-100 nm features
- Multi-focus, holographic, and DMD-based parallel two-photon printing
- Micro-optics design and fiber-tip printing
- Mechanical and photonic metamaterials design
- Pyrolysis, ceramic and glass micro-printing
- Metallization and electrical interconnect by 2PP
- Tolerancing, shrinkage compensation, and in-situ metrology for micro-AM