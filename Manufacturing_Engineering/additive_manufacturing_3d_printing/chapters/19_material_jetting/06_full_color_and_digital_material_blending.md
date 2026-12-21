## Full Color and Digital Material Blending


### Scope and Context

This reference covers how UV-curing **material jetting** printers reproduce color and create materials with intermediate mechanical properties by mixing droplets of different base resins. Both capabilities come from the same mechanism: each voxel (volume element) is assigned a material, and mixing happens through the spatial arrangement of those voxels.

Four concepts are needed before the details:

- **Drop-on-demand piezo jetting:** a voltage pulse deforms a piezo actuator and a pressure wave ejects one picoliter-scale droplet from a nozzle. Each material is fed to its own nozzle rows.
- **UV-curable acrylate inks:** solvent-free blends of monomers, oligomers, photoinitiators and (for color) pigment dispersions. They are solidified by 385–405 nm LED light. The minimum dose to cure a layer of thickness $h$ follows the Jacobs-type working-curve estimate $E_{min}=E_c e^{h/D_p}$, where $E_c$ is the critical gel energy and $D_p$ is the light penetration depth.
- **Voxel:** the smallest addressable volume. Its in-plane pitch comes from nozzle spacing and firing timing (for example 600 dpi gives 42.3 µm). Its height is the layer thickness.
- **Voigt and Reuss bounds:** the Voigt bound $E_V=\sum\phi_iE_i$ assumes uniform strain (parallel loading) and the Reuss bound $E_R=\left(\sum\phi_i/E_i\right)^{-1}$ assumes uniform stress (series loading). They bracket the stiffness of any two-phase mixture.

> Numerical values (pitches, doses, moduli, optical coefficients) are indicative. Commercial inks and software pipelines are proprietary, so behavior may vary between printer models and materials. Confirm against vendor data and your own measurements. Product names such as PolyJet, Digital ABS and GrabCAD Voxel Print are vendor trademarks used only as examples of the approach.

---

### 1. Ink Set and Material Roles

| Role | Typical material | Function | Practical notes |
| --- | --- | --- | --- |
| Cyan, magenta, yellow | Pigment dispersions in acrylate resin | Subtractive primaries | Pigments are used instead of dyes for lightfastness and low migration. They absorb or scatter UV and slow cure |
| Black (K) | Carbon-black or equivalent dispersion | Darkening, contrast | Absorbs nearly all curing light, so it is usually the hardest to cure through its thickness |
| White (W) | TiO₂ dispersion | Opaque backing, lightening | Strong scatterer, settles quickly, usually needs recirculation or agitation |
| Clear (Cl) | Unpigmented resin | Gloss layer, transparent regions, dilution of pigment, protective skin | Sets the surface finish and helps tinted translucent parts |
| Base model resins | Rigid, flexible or tinted resins | Structural material and digital-material components | Their own color tint affects the final appearance |
| Support | Gel-like photopolymer or wax | Removable scaffold | Not part of the color gamut. Its interface affects surface finish |

Some systems reach color by blending a small set of pre-colored opaque resins in place of a conventional CMYK pigment set. The mixing logic below applies to both.

---

### 2. The Voxel Constraint: Halftoning and Contoning

In 2D printing, a pixel can receive several overprinted inks, so secondary colors (for example blue from cyan plus magenta) form in the same spot. In material jetting each voxel normally holds **one material**. Intermediate colors must therefore come from one of two mechanisms.

| Mechanism | How it mixes | Works because | Limitation |
| --- | --- | --- | --- |
| **Halftoning** | Neighboring voxels in a layer carry different inks and the eye or light transport averages them | Viewing and scattering blur is larger than the voxel | Visible grain if the pattern is coarse, tone is sensitive to dot gain |
| **Contoning** | Thin layers of different inks are stacked in $z$ and the viewer sees the combined absorption through the stack | Layer thickness (about 14–30 µm) is far smaller than the light penetration depth | Needs translucent inks and precise thickness control, adds ink and cure load |
| **Combined** | Halftone within layers plus stacked layers | Most production pipelines use some mix | More complex calibration |

If a printer can place more than one drop in a voxel, drop-level co-deposition adds a third scale of mixing, and the drops merge and interdiffuse on the surface before cure.

**Number of addressable compositions.** For $m$ materials and a cell of $k$ voxels (order ignored), the number of distinct composition vectors is

$$N=\binom{k+m-1}{m-1}$$

**Example:** with $m=6$ (C, M, Y, K, W, clear) and a 2×2×2 cell ($k=8$), $N=\binom{13}{5}=1287$. With a 4×4×2 cell ($k=32$), $N=\binom{37}{5}=435{,}897$. This counts addressable compositions, not perceptually distinct colors. Many compositions look identical, and vendor-quoted color counts (often in the millions) should be read the same way.

---

### 3. Color Science Foundations

#### 3.1 CIELAB and Color Difference

Colors are compared in CIELAB, where $L^*$ is lightness and $a^*$, $b^*$ are the red–green and yellow–blue axes. The simple color difference is

$$\Delta E^*_{ab}=\sqrt{(\Delta L^*)^2+(\Delta a^*)^2+(\Delta b^*)^2}$$

CIEDE2000 ($\Delta E_{00}$) corrects the non-uniformity of CIELAB and is preferred for tolerances. As a rough guide, $\Delta E_{00}\approx1$ is near the just-noticeable difference under controlled viewing, and production tolerances of about 2–3 are common. These thresholds depend on the application.

**Example:** colors $(60,20,-10)$ and $(62,17,-6)$ give $\Delta E^*_{ab}=\sqrt{4+9+16}=5.39$.

#### 3.2 Demichel and Neugebauer Models

The **Neugebauer model** says the reflectance of a halftone is the area-weighted sum of the reflectances of its primaries. For one ink with area coverage $a$ on a substrate of reflectance $R_w$ and a solid ink of reflectance $R_c$, this is the Murray–Davies equation:

$$R=(1-a)R_w+aR_c$$

The **Demichel equations** give the area fraction of each overprint combination when the layers are halftoned independently. For C, M, Y coverages $c$, $m$, $y$:

$$a_{paper}=(1-c)(1-m)(1-y),\quad a_{C}=c(1-m)(1-y),\quad a_{CM}=cm(1-y),\quad a_{CMY}=cmy,\ \ldots$$

In voxel printing, a ray viewed along $z$ through three independently halftoned stacked layers (one ink per layer) sees exactly these combinations, so Demichel fractions describe contoned stacks.

**Example:** with $c=0.6$, $m=0.3$, $y=0.2$, the ray fractions are paper 0.224, C 0.336, M 0.096, Y 0.056, CM 0.144, CY 0.084, MY 0.024 and CMY 0.036, which sum to 1.

#### 3.3 Yule–Nielsen Correction and Optical Dot Gain

Light scatters laterally inside translucent material, so the measured reflectance is lower than Murray–Davies predicts. This is **optical dot gain**. The Yule–Nielsen modification introduces an exponent $n$:

$$R^{1/n}=\sum_i a_iR_i^{1/n}$$

The value $n=1$ recovers Neugebauer. Larger $n$ represents more lateral scattering and is fitted from measured tone ramps. [Inference] Translucent photopolymers often need larger fitted $n$ than paper, because light transport in them spreads over hundreds of micrometers.

**Example:** with $R_w=0.80$, $R_c=0.10$, $a=0.50$ and $n=2$, Murray–Davies gives $R=0.4500$ and Yule–Nielsen gives $R=0.3664$. The effective coverage that reproduces 0.3664 under Murray–Davies is $a_{eff}=0.6194$, a dot gain of 11.9 percentage points.

#### 3.4 Kubelka–Munk Model for Opacity

Kubelka–Munk theory describes a scattering and absorbing layer with absorption coefficient $K$ and scattering coefficient $S$ (per unit length). For an infinitely thick layer:

$$\frac{K}{S}=\frac{(1-R_\infty)^2}{2R_\infty}$$

For a layer of thickness $X$ over a backing of reflectance $R_g$:

$$R=\frac{1-R_g\left(a-b\coth(bSX)\right)}{a-R_g+b\coth(bSX)},\qquad a=1+\frac{K}{S},\ \ b=\sqrt{a^2-1}$$

The model assumes diffuse illumination and ignores surface reflection, so treat it as a first estimate.

**Example:** a white ink with $R_\infty=0.80$ has $K/S=0.025$. With an assumed $S=20\ \text{mm}^{-1}$, a 0.10 mm layer over a black backing ($R_g=0$) has $R=0.6417$, a contrast ratio $R/R_\infty$ of 0.802. A 0.20 mm layer reaches $R=0.7468$ and a contrast ratio of 0.933. In this model the opaque white backing needs a few tenths of a millimeter, which is roughly 14 layers at 14 µm.

---

### 4. Translucency and Light Transport

Cured photopolymer is translucent. Light entering a colored voxel scatters sideways and exits elsewhere, a process called **subsurface scattering**. Visible consequences:

- Colors look washed out compared with an opaque coating.
- Fine texture and sharp color edges blur.
- Thin walls and edges look different from thick regions.
- The color of a voxel depends on materials several layers deep.

In the diffusion approximation, light decays with the effective attenuation coefficient

$$\mu_{eff}=\sqrt{3\mu_a(\mu_a+\mu_s')},\qquad \delta=\frac{1}{\mu_{eff}}$$

where $\mu_a$ is the absorption coefficient, $\mu_s'=\mu_s(1-g)$ is the reduced scattering coefficient ($g$ is the scattering anisotropy) and $\delta$ is the mean penetration depth. The approximation is marginal when $\mu_s'$ is not much larger than $\mu_a$, so use it for orders of magnitude only.

**Example:** assume $\mu_a=0.5\ \text{mm}^{-1}$ and $\mu_s'=2.0\ \text{mm}^{-1}$. Then $\mu_{eff}=1.936\ \text{mm}^{-1}$ and $\delta=516\ \mu\text{m}$, about 37 layers of 14 µm. The lateral blur has a similar scale, much larger than the 42.3 µm voxel pitch.

Mitigations:

- **White backing under the color layer** limits how deep light travels (Section 3.4).
- **Thin color layers** reduce blur at the cost of saturation.
- **Scattering-aware halftoning** includes the light-transport blur in the optimization, for example texture pre-sharpening (Elek et al., 2017).
- **Contoning** exploits translucency deliberately (Babaei et al., 2017).

---

### 5. Color Shell Architecture

Color only needs to exist near the surface, because deeper material is never seen. Most pipelines therefore build a layered **shell** over a core.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Color Shell Layer Stack (svg_diagram)</text>
<text x="300" y="56" text-anchor="middle" font-size="11">incident light</text>
<rect x="100" y="90" width="400" height="30" fill="#e7f5ff" stroke="#1971c2" />
<g stroke="#ffffff" stroke-width="0.5">
<rect x="100" y="120" width="40" height="25" fill="#00aeef" />
<rect x="140" y="120" width="40" height="25" fill="#ec008c" />
<rect x="180" y="120" width="40" height="25" fill="#ffe600" />
<rect x="220" y="120" width="40" height="25" fill="#222222" />
<rect x="260" y="120" width="40" height="25" fill="#00aeef" />
<rect x="300" y="120" width="40" height="25" fill="#00aeef" />
<rect x="340" y="120" width="40" height="25" fill="#ec008c" />
<rect x="380" y="120" width="40" height="25" fill="#ffe600" />
<rect x="420" y="120" width="40" height="25" fill="#222222" />
<rect x="460" y="120" width="40" height="25" fill="#ec008c" />
<rect x="100" y="145" width="40" height="25" fill="#ffe600" />
<rect x="140" y="145" width="40" height="25" fill="#00aeef" />
<rect x="180" y="145" width="40" height="25" fill="#00aeef" />
<rect x="220" y="145" width="40" height="25" fill="#ec008c" />
<rect x="260" y="145" width="40" height="25" fill="#ffe600" />
<rect x="300" y="145" width="40" height="25" fill="#222222" />
<rect x="340" y="145" width="40" height="25" fill="#00aeef" />
<rect x="380" y="145" width="40" height="25" fill="#ec008c" />
<rect x="420" y="145" width="40" height="25" fill="#00aeef" />
<rect x="460" y="145" width="40" height="25" fill="#ffe600" />
</g>
<rect x="100" y="170" width="400" height="40" fill="#f8f9fa" stroke="#868e96" />
<rect x="100" y="210" width="400" height="90" fill="#868e96" stroke="#495057" />
<polyline fill="none" stroke="#e8590c" stroke-width="2" stroke-dasharray="5 3" points="260,62 260,125 290,160 330,128 380,100" marker-end="url(#arCol)" />
<text x="392" y="84" font-size="11" fill="#e8590c">lateral light spread (optical blur)</text>
<text x="510" y="109" font-size="11">Clear overcoat (gloss, protection)</text>
<text x="510" y="143" font-size="11">Color layer: halftoned and/or</text>
<text x="510" y="157" font-size="11">contoned C, M, Y, K voxels</text>
<text x="510" y="194" font-size="11">White opaque backing</text>
<text x="510" y="208" font-size="11">(hides the core)</text>
<text x="300" y="260" text-anchor="middle" font-size="12" fill="#ffffff" font-weight="bold">Core: model material (rigid, flexible or digital material)</text>
<line x1="84" y1="90" x2="84" y2="210" stroke="#333333" stroke-width="1.5" />
<line x1="78" y1="90" x2="90" y2="90" stroke="#333333" stroke-width="1.5" />
<line x1="78" y1="210" x2="90" y2="210" stroke="#333333" stroke-width="1.5" />
<text x="76" y="154" text-anchor="end" font-size="11">color shell</text>
<text x="350" y="335" text-anchor="middle" font-size="11" fill="#555555">Light entering a translucent color layer spreads sideways by roughly the penetration depth.</text>
<text x="350" y="353" text-anchor="middle" font-size="11" fill="#555555">Shell thickness is system- and mode-dependent.</text>
</svg>

| Layer | Purpose | Design trade-off |
| --- | --- | --- |
| Clear overcoat | Gloss, scratch and UV protection, smooths halftone texture | Thicker coats blur color and add material |
| Color layer | Carries the image | Thin gives sharper detail and lower ink use, thick gives more saturation but more cure load and rigid-ink content |
| White backing | Opacity, brightness | Needs a few tenths of a millimeter for good hiding (Section 3.4) |
| Core | Mechanical function | Can be any base resin or digital material |

Design variants:

- **Opaque colored parts:** clear overcoat, color layer, white backing, core.
- **Translucent tinted parts:** omit the white backing and use clear resin as the carrier for dilute color. The perceived tint depends on path length, so thin regions look lighter than thick ones.
- **Glossy versus matte surfaces:** surfaces cured against air are typically glossy, and surfaces cured against support are typically matte. Matte surfaces scatter more surface light and look lighter and less saturated, so profiles must be tied to the finish.
- **Colored flexible parts:** color inks are generally rigid-class acrylates, so [Inference] a continuous color shell on a flexible core can stiffen the surface and lower local elongation. Check vendor data on colored flexible materials.

---

### 6. Halftoning and Voxel Assignment

| Method | Idea | Strengths | 3D-specific weaknesses |
| --- | --- | --- | --- |
| Ordered dither (Bayer, clustered) | Compare tone with a tiled 3D threshold matrix | Fast, deterministic | Periodic artifacts, moiré with head or lamp periodicity |
| Blue-noise mask (void-and-cluster) | Precomputed mask with isotropic, grain-free structure | Even spatial distribution, parallelizable | Needs a mask designed for anisotropic voxels |
| Error diffusion (Floyd–Steinberg type) | Push quantization error to unprocessed neighbors | Strong tone preservation | Serial, directional "worm" artifacts, kernel must span layers consistently |
| Scattering-aware optimization | Minimize perceptual error after simulated light transport | Best color and detail with translucent materials | Heavy computation |
| Contoning lookup tables | Pre-measured layer stacks mapped to colors | Smooth tone, little grain | Calibration effort, ink and cure load |

Published examples include error diffusion for translucent materials (Brunton et al., 2015), contoning (Babaei et al., 2017) and scattering-aware texture reproduction (Elek et al., 2017).

Practical points:

- **Voxel anisotropy:** layer thickness is smaller than the in-plane pitch, so dither masks must account for unequal spacing.
- **Dispersed versus clustered patterns:** dispersed (blue-noise) patterns mix finely and hide grain. Clustered patterns are more robust to dot gain and registration error but look coarser.
- **Nozzle dropout robustness:** randomized patterns turn a dead nozzle into visible noise instead of a streak.
- **Cross-layer decorrelation:** correlated patterns in successive layers produce vertical columns of the same color, which look different from decorrelated stacks.

```mermaid
flowchart TD
    A["3D model with color texture and material assignments"] --> B["Color management: sRGB to printer color space, gamut mapping"]
    B --> C["Shell extraction: clear skin, color layer, white backing, core"]
    C --> D["Material fractions per voxel: ink and base-resin volume fractions"]
    D --> E["Scattering-aware correction of the color layer"]
    E --> F["3D halftoning or contoning: one material per voxel"]
    F --> G["Slice into per-layer, per-head bitmaps with support voxels"]
    G --> H["Per-head drop-volume and registration compensation"]
    H --> I["Jet, spread, pin or cure each layer"]
    I --> J{"More layers?"}
    J -- "Yes" --> G
    J -- "No" --> K["Support removal and cleaning"]
    K --> L["Color and property verification"]
```

---

### 7. Color Management and Profiling

#### 7.1 Input Data and File Formats

- **3MF** supports color groups, textures and, through its materials extension, composite materials defined as proportions of base materials. A volumetric extension exists for voxel data. Software support varies.
- **OBJ/MTL with textures, VRML and PLY (vertex colors)** are common color-capable mesh formats.
- **Vendor voxel pipelines** (for example GrabCAD Voxel Print) let users assign materials per voxel from image stacks.
- Texture colors are normally assumed to be sRGB unless a profile is embedded. Confirm what the slicer assumes.

#### 7.2 Profile Construction

```mermaid
flowchart TD
    A["Print target: ramps and 3D grid of patches on fixed backing and thickness"] --> B["Measure spectra: defined illuminant, geometry, backing"]
    B --> C["Fit model: Yule-Nielsen n, tone curves per ink"]
    C --> D["Build forward LUT: device values to CIELAB"]
    D --> E["Invert LUT with gamut mapping"]
    E --> F["Print validation set: independent colors and textures"]
    F --> G{"Delta E within tolerance?"}
    G -- "No" --> C
    G -- "Yes" --> H["Release profile tied to material lot, finish and print mode"]
```

Measurement conditions must be fixed and recorded:

- **Illuminant and observer:** commonly D50 or D65 with the 2° observer.
- **Geometry:** 45°/0° or integrating sphere. For a sphere, specular-included (SCI) and specular-excluded (SCE) readings differ for glossy surfaces.
- **Backing and thickness:** because the material is translucent, measure over both black and white backing and use samples thick enough to avoid show-through.
- **Surface finish:** glossy and matte samples need separate profiles.
- **Spectral data:** spectral measurements allow metamerism checks, since pigmented prints and target colors can match under one light and differ under another.

A 3D lookup table with tetrahedral interpolation is the usual inversion tool. Printable gamut is limited by pigment loading, cure constraints and the absence of same-voxel overprint. Spot-color matching programs (for example Pantone-validated workflows on some systems) rely on dedicated per-material validation, and availability is printer-specific.

---

### 8. Digital Material Blending

#### 8.1 Concept

A **digital material** is a composite made by jetting two or more base resins in a controlled voxel-scale arrangement. The printer then has access to a continuous range of properties between the base resins. Examples include rigid-to-flexible ramps with graded Shore hardness, ABS-like blends of two base resins, and tissue-mimicking combinations with spatially varying stiffness.

#### 8.2 Mixing Scales

| Scale | Length | Mechanism |
| --- | --- | --- |
| Molecular | nm to about 10 µm | Interdiffusion of monomers before cure and co-cure at interfaces |
| Droplet | tens of µm | Droplet merging and spreading |
| Cell | hundreds of µm | Dither pattern, domain size |
| Part | mm and above | Gradients, shell and core, regions |

If $k$ drops are allowed per voxel, the number of per-voxel compositions follows the same combinatorial formula as Section 2. For two materials and two drops, there are 3 states (AA, AB, BB). Finer ratios come from dithering voxels.

#### 8.3 Property Prediction from Microstructure

Voigt and Reuss bounds are rigorous but wide. The Halpin–Tsai relation is a semi-empirical estimate for particles in a matrix:

$$E=E_m\frac{1+\xi\eta\phi}{1-\eta\phi},\qquad \eta=\frac{E_f/E_m-1}{E_f/E_m+\xi}$$

where $E_m$ is the matrix modulus, $E_f$ the inclusion modulus, $\phi$ the inclusion volume fraction and $\xi$ a shape parameter. Here $\xi=2$ is used as an illustrative value for roughly equiaxed inclusions.

**Example:** a rigid resin at 2000 MPa and a flexible resin at 2 MPa:

| Stiff fraction | Voigt (MPa) | Reuss (MPa) | Halpin–Tsai (MPa) | Microstructure assumed |
| --- | --- | --- | --- | --- |
| 0.30 | 601.4 | 2.86 | 4.56 | Stiff inclusions in soft matrix |
| 0.70 | 1400.6 | 6.65 | 1218.41 | Soft inclusions in stiff matrix |

Going from 30% to 70% stiff resin raises the estimated modulus by a factor of about 270. The reason is **connectivity**: stiffness is dominated by whichever phase forms a continuous load path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Digital Material Microstructures (svg_diagram)</text>
<rect x="30" y="50" width="130" height="130" fill="#f4a259" stroke="#333333" />
<rect x="45" y="65" width="20" height="20" fill="#1c4f9c" />
<rect x="115" y="75" width="20" height="20" fill="#1c4f9c" />
<rect x="75" y="105" width="20" height="20" fill="#1c4f9c" />
<rect x="125" y="135" width="20" height="20" fill="#1c4f9c" />
<rect x="50" y="145" width="20" height="20" fill="#1c4f9c" />
<rect x="198" y="50" width="130" height="130" fill="#1c4f9c" stroke="#333333" />
<rect x="213" y="65" width="20" height="20" fill="#f4a259" />
<rect x="283" y="75" width="20" height="20" fill="#f4a259" />
<rect x="243" y="105" width="20" height="20" fill="#f4a259" />
<rect x="293" y="135" width="20" height="20" fill="#f4a259" />
<rect x="218" y="145" width="20" height="20" fill="#f4a259" />
<rect x="366" y="50" width="130" height="130" fill="#f4a259" stroke="#333333" />
<rect x="366" y="50" width="130" height="130" fill="url(#chkDM)" stroke="#333333" />
<rect x="534" y="50" width="130" height="26" fill="#f4a259" />
<rect x="534" y="76" width="130" height="26" fill="#1c4f9c" />
<rect x="534" y="102" width="130" height="26" fill="#f4a259" />
<rect x="534" y="128" width="130" height="26" fill="#1c4f9c" />
<rect x="534" y="154" width="130" height="26" fill="#f4a259" />
<rect x="534" y="50" width="130" height="130" fill="none" stroke="#333333" />
<text x="30" y="200" font-size="11" font-weight="bold">A. Stiff inclusions</text>
<text x="30" y="214" font-size="11">in soft matrix: soft path</text>
<text x="30" y="228" font-size="11">dominates (near Reuss)</text>
<text x="198" y="200" font-size="11" font-weight="bold">B. Soft inclusions</text>
<text x="198" y="214" font-size="11">in stiff matrix: stiff path</text>
<text x="198" y="228" font-size="11">dominates</text>
<text x="366" y="200" font-size="11" font-weight="bold">C. Dispersed 50/50 dither</text>
<text x="366" y="214" font-size="11">both phases may connect:</text>
<text x="366" y="228" font-size="11">strong fraction dependence</text>
<text x="534" y="200" font-size="11" font-weight="bold">D. Z-stacked layers</text>
<text x="534" y="214" font-size="11">in-plane load: Voigt</text>
<text x="534" y="228" font-size="11">through-layer load: Reuss</text>
<rect x="30" y="256" width="16" height="16" fill="#f4a259" stroke="#333333" />
<text x="52" y="269" font-size="11">Soft (flexible) resin</text>
<rect x="200" y="256" width="16" height="16" fill="#1c4f9c" stroke="#333333" />
<text x="222" y="269" font-size="11">Stiff (rigid) resin</text>
<text x="350" y="304" text-anchor="middle" font-size="11" fill="#555555">Equal volume fractions can give very different stiffness depending on connectivity.</text>
</svg>

**Percolation.** For random site occupation on a simple cubic lattice, a spanning connected network of one phase forms at an occupation fraction of about 0.3116. A randomly dithered stiff phase below that fraction cannot form a spanning stiff path, so stiffness stays soft-dominated, and above it stiffness rises as a power law. [Inference] Real printers use anisotropic voxels and non-random patterns, which shift the threshold, so the property-versus-fraction curve should always be measured.

#### 8.4 Other Properties

- **Density and shrinkage** are approximately additive by volume fraction. Mismatch drives warpage (Section 8.6).
- **Glass transition:** when interdiffusion is comparable to the domain size, the blend behaves like a copolymer network and the Fox estimate applies: $1/T_g=\sum w_i/T_{g,i}$. A 50/50 weight blend of a resin with $T_g=328\ \text{K}$ and one with $T_g=258\ \text{K}$ gives 288.8 K (15.7 °C). With larger domains, DMA typically shows broadened or separate transitions.
- **Hardness:** for rubber-like grades, the empirical Gent correlation relates Shore A hardness $S$ to modulus (valid roughly for 20–80 Shore A): $E\,[\text{MPa}]=0.0981\,(56+7.62336S)\,/\,\big(0.137505\,(254-2.54S)\big)$. It gives 1.69 MPa at Shore A 40 and 3.61 MPa at Shore A 60. Digital materials are viscoelastic, so use it only as an approximate conversion.
- **Strength and elongation** are not additive. They depend on the weakest connected path and on stress concentrations at domain boundaries.
- **Optical clarity:** a refractive-index mismatch between the two resins scatters light at domain boundaries and creates haze, so transparent digital materials need index-matched components.

#### 8.5 Interfaces and Gradients

Under series (equal-stress) loading, the strain in each region is $\varepsilon=\sigma/E$, so a sharp rigid-to-soft boundary creates a huge strain jump. A graded transition spreads that jump over several steps.

**Example:** at $\sigma=1\ \text{MPa}$ the strain is 0.05% in 2000 MPa material and 50% in 2 MPa material, a factor of 1000 across a sharp interface. With intermediate moduli of 200 and 20 MPa (log-spaced), the strains are 0.05%, 0.5%, 5% and 50%, a factor of 10 per step.

Because stiffness spans orders of magnitude, gradients should be **log-spaced in modulus** and not linear in volume fraction. A linear fraction ramp is dominated by the soft end under series loading and still produces a sharp strain gradient.

Interface notes:

- Interdiffusion before cure helps adhesion. With an assumed diffusivity $D=5\times10^{-10}\ \text{m}^2/\text{s}$ and a 0.1 s delay, $L=\sqrt{2Dt}=10\ \mu\text{m}$, about 0.24 of the 42.3 µm voxel pitch.
- Shared acrylate chemistry lets the two resins co-cure covalently at the boundary, which makes multi-material parts much stronger than a mechanical joint of the same materials.
- Typical failure modes are delamination at the boundary, tearing at the boundary of a thin soft region, and cracks that start at rigid inclusions.

#### 8.6 Shrinkage Mismatch and Warpage

If two regions have different cure shrinkage strain, a bilayer of equal thickness and equal modulus curves with

$$\kappa\approx\frac{1.5\,\Delta\varepsilon}{h}$$

where $\Delta\varepsilon$ is the shrinkage strain mismatch and $h$ the total thickness. This is the equal-layer special case of the Timoshenko bilayer formula and treats the material as perfectly elastic. [Inference] Viscoelastic stress relaxation reduces the real distortion.

**Example:** $\Delta\varepsilon=0.5\%$ and $h=2\ \text{mm}$ give $\kappa=3.75\ \text{m}^{-1}$ (radius 266.7 mm). Over a 50 mm span the deflection is $\kappa L^2/8=1.17\ \text{mm}$.

#### 8.7 Anisotropy

Digital materials are anisotropic for three reasons: voxels are not cubic, interlayer bonds differ from in-layer bonds, and dither patterns have directional structure. Coupons should be printed and tested in several orientations (X, Y and Z), and design values should be quoted for the weakest orientation.

#### 8.8 Common Design Patterns

| Pattern | Technique | Watch-outs |
| --- | --- | --- |
| Soft-touch grip on a rigid body | Flexible or low-modulus shell over a rigid core | Boundary delamination, shrinkage mismatch |
| Living hinge | Flexible band between rigid regions | Fatigue, strain concentration at hinge edges |
| Graded stiffness ramp | Log-spaced modulus steps (Section 8.5) | Calibrate the modulus-versus-fraction curve |
| Rigid frame with flexible gasket | Co-printed regions with interlocking geometry | Interface strength |
| Tissue-mimicking regions | Spatially varying fractions from measured property maps | Viscoelastic behavior differs from real tissue |
| Colored flexible part | Colored shell on flexible core | Stiffer surface, reduced elongation |

```mermaid
flowchart TD
    A["Requirements: stiffness, elongation, appearance, temperature range"] --> B["Choose base resins"]
    B --> C["Target property map per region"]
    C --> D["Measured calibration: property versus fraction for the chosen pattern"]
    D --> E["Choose microstructure: dispersed or clustered, gradient length"]
    E --> F["Homogenized property model for simulation"]
    F --> G["Print coupons in X, Y and Z orientations"]
    G --> H["Measure: tensile, Shore, DMA, fatigue"]
    H --> I{"Within targets?"}
    I -- "No" --> D
    I -- "Yes" --> J["Release material recipe tied to print mode and resin lots"]
```

---

### 9. Process Constraints in Multi-Material Color Jetting

#### 9.1 Head-to-Head Registration

Each material comes from different nozzle rows or heads. A relative positioning error shifts one color relative to another, which shows up as colored fringes at edges and as hue shifts in fine halftones. Registration is calibrated with printed alignment patterns and corrected with per-head offsets. Thermal drift of the carriage can change the offsets during a long build, so recalibration or monitoring is part of production control.

#### 9.2 Per-Material Drop Calibration

Materials differ in viscosity and surface tension, so each needs its own jetting waveform and temperature. A drop-volume error in one material shifts both the color density and the layer height. The standard fix is to linearize each material with a measured tone curve (density versus nominal coverage) and trim each head's drive voltage until velocity and volume match the target.

#### 9.3 Cure Dose per Material

Different materials need different doses to cure fully through one layer. The working-curve estimate gives the minimum dose per layer, $E_{min}=E_c e^{h/D_p}$. The lamp dose must satisfy the **worst-case material in the layer**.

**Example:** with an assumed $E_c=8\ \text{mJ/cm}^2$, a 14 µm layer and assumed penetration depths, and a lamp delivering 20 mJ/cm² per pass:

| Material | $D_p$ (µm, assumed) | $E_{min}$ (mJ/cm²) | Passes |
| --- | --- | --- | --- |
| Clear | 280 | 8.41 | 1 |
| Cyan | 60 | 10.10 | 1 |
| Yellow | 40 | 11.35 | 1 |
| White | 25 | 14.01 | 1 |
| Black | 10 | 32.44 | 2 |

Black voxels set the exposure, so a part with any black content may need extra passes or slower scanning. Under-cured black or white leaves tacky surfaces and weak interlayer bonds.

#### 9.4 Bleed Control

Wet droplets of different colors spread and interdiffuse before cure. Spreading follows the contact angle, and interdiffusion follows $L=\sqrt{2Dt}$. Control comes from a short delay to cure, partial pin-cure after each pass, and low-miscibility formulations. A longer delay gives smoother color transitions but less edge sharpness.

#### 9.5 Data Volume

The per-voxel material index must be streamed to every head for every layer.

**Example:** for a 490 × 390 mm tray at 42.3 µm pitch, one layer has about $1.07\times10^8$ voxels. At 3 bits per voxel (up to 8 materials), that is about 40 MB per layer. For 14 µm layers over a 200 mm height (about 14,286 layers) the uncompressed volume is about 0.57 TB, so compressed or run-length-encoded slice streams are used in practice.

#### 9.6 Planarization and Throughput

Systems with a planarizing roller or blade remove excess material, which is a mixture of inks and resins and must be treated as waste. More materials and more cure passes reduce throughput, so many systems offer lower-resolution or fewer-pass modes that trade color quality for speed.

---

### 10. Defects and Mitigation

| Defect | Symptom | Likely cause | Mitigation |
| --- | --- | --- | --- |
| Visible grain | Speckled color regions | Coarse or clustered halftone, too little blur | Finer dispersed halftone, clear overcoat |
| Color banding | Steps in smooth gradients | Few tone levels, correlated layer patterns | Decorrelated dither, contoning |
| Washed-out color | Low saturation, hazy edges | Subsurface scattering, thin shell, matte finish | Scattering-aware correction, white backing, glossy finish |
| Show-through | Core or support visible through color | White backing too thin | Increase white thickness (Section 3.4) |
| Colored fringes | Hue edges on sharp features | Head misregistration | Registration calibration |
| Streaks | Lines along the print direction | Missing or weak nozzles | Interlaced passes, nozzle compensation |
| Tacky black or white regions | Sticky surface, weak bonding | Under-cure from UV screening | More dose or passes, inerting |
| Color shift between builds | Hue or lightness drift | Resin lot, temperature drift, drop-volume drift | Re-linearization, temperature control |
| Delamination at multi-material boundary | Peeling or cracking | Sharp strain jump, poor co-cure | Graded transition, interlocking geometry |
| Warpage | Curl of multi-material part | Shrinkage mismatch | Balanced layouts, graded regions |
| Yellowing over time | Color shift in white and clear | Photoproducts, residual initiator | Post-cure, UV-stable formulation |

---

### 11. Qualification and Metrology

| Test | Measured quantities | Purpose |
| --- | --- | --- |
| Tone-ramp targets per ink | Density, $L^*a^*b^*$ vs. coverage | Linearization and Yule–Nielsen fit |
| Opacity test over black and white backing | Reflectance difference | White-layer thickness |
| Validation set of independent colors | $\Delta E_{00}$ | Profile accuracy |
| Gloss and matte comparison | SCI and SCE readings | Finish-specific profiles |
| Registration pattern | Fringe width, offsets | Head alignment |
| Cure-window test | Tackiness, cure depth per color | Dose per material |
| Cross-section microscopy | Layer structure, interface thickness | Shell and gradient verification |
| Property-versus-fraction coupons | Modulus, elongation, Shore | Digital-material calibration curves |
| Orientation coupons (X, Y, Z) | Strength, anisotropy | Design allowables |
| DMA | $T_g$, tan δ | Degree of molecular mixing |
| Ageing test | Color and property drift | Lightfastness and long-term stability |

---

### 12. Worked Calculation

```python
import math
from math import comb, sqrt, exp, ceil

# 1. Demichel areas for three independently halftoned stacked layers (ray along z)
c, m, y = 0.6, 0.3, 0.2
areas = {
    "paper": (1 - c) * (1 - m) * (1 - y), "C": c * (1 - m) * (1 - y),
    "M": (1 - c) * m * (1 - y), "Y": (1 - c) * (1 - m) * y,
    "CM": c * m * (1 - y), "CY": c * (1 - m) * y,
    "MY": (1 - c) * m * y, "CMY": c * m * y,
}

# 2. Murray-Davies vs Yule-Nielsen for a 50% halftone in one spectral band
Rw, Rc, a, n = 0.80, 0.10, 0.5, 2.0
R_md = (1 - a) * Rw + a * Rc
R_yn = ((1 - a) * Rw ** (1 / n) + a * Rc ** (1 / n)) ** n
a_eff = (Rw - R_yn) / (Rw - Rc)

# 3. Kubelka-Munk opacity of a white layer over black
def km_ks(r_inf):
    return (1 - r_inf) ** 2 / (2 * r_inf)

def km_layer(ks, s, x, rg=0.0):
    a_ = 1 + ks
    b_ = sqrt(a_ * a_ - 1)
    coth = 1 / math.tanh(b_ * s * x)
    return (1 - rg * (a_ - b_ * coth)) / (a_ - rg + b_ * coth)

ks_white = km_ks(0.80)
S_white = 20.0  # 1/mm, assumed

# 4. Voxel geometry and data volume
pitch = 25.4e-3 / 600
dz = 14e-6
V_vox = pitch ** 2 * dz
vox_layer = (0.490 / pitch) * (0.390 / pitch)
layers = 0.200 / dz

# 5. Diffusion-approximation penetration depth
mu_a, mu_sp = 0.5, 2.0
mu_eff = sqrt(3 * mu_a * (mu_a + mu_sp))
depth_mm = 1 / mu_eff

# 6. Mechanics
Er, Es = 2000.0, 2.0

def halpin_tsai(Em, Ef, vf, xi=2.0):
    eta = (Ef / Em - 1) / (Ef / Em + xi)
    return Em * (1 + xi * eta * vf) / (1 - eta * vf)

def gent(S):
    return 0.0981 * (56 + 7.62336 * S) / (0.137505 * (254 - 2.54 * S))

phi = 0.30
voigt30 = phi * Er + (1 - phi) * Es
reuss30 = 1 / (phi / Er + (1 - phi) / Es)
ht30 = halpin_tsai(Es, Er, phi)
voigt70 = (1 - phi) * Er + phi * Es
reuss70 = 1 / ((1 - phi) / Er + phi / Es)
ht70 = halpin_tsai(Er, Es, phi)
moduli = [2000, 200, 20, 2]

# 7. Bilayer warpage, interdiffusion, Fox Tg, Delta E
d_eps, h_tot, span = 0.005, 0.002, 0.05
kappa = 1.5 * d_eps / h_tot
L_diff = sqrt(2 * 5e-10 * 0.1)
Tg = 1 / (0.5 / 328 + 0.5 / 258) - 273.15
dE = sqrt((62 - 60) ** 2 + (17 - 20) ** 2 + (-6 + 10) ** 2)

print("Demichel: " + " ".join(f"{k}={v:.3f}" for k, v in areas.items()) + f" sum={sum(areas.values()):.3f}")
print(f"Murray-Davies R={R_md:.4f}, Yule-Nielsen (n=2) R={R_yn:.4f}, effective coverage={a_eff:.4f}, dot gain={100*(a_eff-a):.1f} points")
print(f"K/S(R_inf=0.25)={km_ks(0.25):.3f}, K/S(R_inf=0.80)={ks_white:.3f}")
for X in (0.10, 0.20):
    R0 = km_layer(ks_white, S_white, X)
    print(f"White layer {X:.2f} mm over black: R={R0:.4f}, contrast ratio={R0/0.80:.3f}")
print(f"Compositions: 8-voxel cell, 6 materials = {comb(13, 5)}; 32-voxel cell = {comb(37, 5)}")
print(f"Voxel: pitch={pitch*1e6:.1f} um, volume={V_vox*1e15:.2f} pL, drops per voxel={V_vox/12.5e-15:.2f}")
print(f"Data: {vox_layer:.3e} voxels per layer, {vox_layer*3/8/1e6:.1f} MB per layer at 3 bits, {layers:.0f} layers, {vox_layer*layers*3/8/1e12:.3f} TB uncompressed")
print(f"Diffusion: mu_eff={mu_eff:.3f} /mm, penetration depth={depth_mm*1e3:.0f} um = {depth_mm*1e3/14:.1f} layers of 14 um")
Ec, h, lamp = 8.0, 14.0, 20.0
for name, d in {"clear": 280.0, "cyan": 60.0, "yellow": 40.0, "white": 25.0, "black": 10.0}.items():
    Emin = Ec * exp(h / d)
    print(f"{name}: Dp={d:.0f} um, Emin={Emin:.2f} mJ/cm2, passes at {lamp:.0f} mJ/cm2 = {ceil(Emin / lamp)}")
print(f"Stiff fraction 0.30: Voigt={voigt30:.1f}, Reuss={reuss30:.2f}, Halpin-Tsai={ht30:.2f} MPa")
print(f"Stiff fraction 0.70: Voigt={voigt70:.1f}, Reuss={reuss70:.2f}, Halpin-Tsai={ht70:.2f} MPa")
print(f"Gent: Shore A 40 -> {gent(40):.2f} MPa, Shore A 60 -> {gent(60):.2f} MPa")
print("Strain at 1 MPa: " + ", ".join(f"{100 / E:g}%" for E in moduli))
print(f"Bilayer: curvature={kappa:.2f} 1/m, radius={1e3/kappa:.1f} mm, deflection over 50 mm={kappa*span**2/8*1e3:.2f} mm")
print(f"Interdiffusion length={L_diff*1e6:.1f} um ({L_diff/pitch:.2f} of voxel pitch), Fox Tg={Tg:.1f} C")
print(f"Delta E*ab = {dE:.2f}")
```

**Output**

```plaintext
Demichel: paper=0.224 C=0.336 M=0.096 Y=0.056 CM=0.144 CY=0.084 MY=0.024 CMY=0.036 sum=1.000
Murray-Davies R=0.4500, Yule-Nielsen (n=2) R=0.3664, effective coverage=0.6194, dot gain=11.9 points
K/S(R_inf=0.25)=1.125, K/S(R_inf=0.80)=0.025
White layer 0.10 mm over black: R=0.6417, contrast ratio=0.802
White layer 0.20 mm over black: R=0.7468, contrast ratio=0.933
Compositions: 8-voxel cell, 6 materials = 1287; 32-voxel cell = 435897
Voxel: pitch=42.3 um, volume=25.09 pL, drops per voxel=2.01
Data: 1.066e+08 voxels per layer, 40.0 MB per layer at 3 bits, 14286 layers, 0.571 TB uncompressed
Diffusion: mu_eff=1.936 /mm, penetration depth=516 um = 36.9 layers of 14 um
clear: Dp=280 um, Emin=8.41 mJ/cm2, passes at 20 mJ/cm2 = 1
cyan: Dp=60 um, Emin=10.10 mJ/cm2, passes at 20 mJ/cm2 = 1
yellow: Dp=40 um, Emin=11.35 mJ/cm2, passes at 20 mJ/cm2 = 1
white: Dp=25 um, Emin=14.01 mJ/cm2, passes at 20 mJ/cm2 = 1
black: Dp=10 um, Emin=32.44 mJ/cm2, passes at 20 mJ/cm2 = 2
Stiff fraction 0.30: Voigt=601.4, Reuss=2.86, Halpin-Tsai=4.56 MPa
Stiff fraction 0.70: Voigt=1400.6, Reuss=6.65, Halpin-Tsai=1218.41 MPa
Gent: Shore A 40 -> 1.69 MPa, Shore A 60 -> 3.61 MPa
Strain at 1 MPa: 0.05%, 0.5%, 5%, 50%
Bilayer: curvature=3.75 1/m, radius=266.7 mm, deflection over 50 mm=1.17 mm
Interdiffusion length=10.0 um (0.24 of voxel pitch), Fox Tg=15.7 C
Delta E*ab = 5.39
```

---

**Key Points**

- Each voxel holds one material, so intermediate colors come from halftoning (lateral mixing), contoning (stacked thin layers), or both.
- The number of addressable compositions grows combinatorially, $N=\binom{k+m-1}{m-1}$, but perceptual color counts are far smaller.
- Neugebauer, Demichel, Yule–Nielsen and Kubelka–Munk models predict tone, overprint combinations, optical dot gain and opacity. Their parameters are fitted from measured targets.
- Translucency causes lateral light spread comparable to the penetration depth, which exceeds the voxel pitch. This reduces saturation and blurs detail, and it motivates white backing, thin color layers and scattering-aware halftoning.
- Colored parts use a shell: clear overcoat, color layer, white backing and core. Translucent tints omit the white backing.
- Digital materials mix base resins at voxel scale. Their properties are bracketed by the Voigt and Reuss bounds but are set by phase connectivity, so the modulus-versus-fraction curve must be measured.
- Gradients between stiff and soft regions should be log-spaced in modulus to avoid large strain jumps. Shrinkage mismatch causes warpage.
- Cure dose is set by the worst-case material in a layer, usually black, and per-head calibration of registration and drop volume is required for color accuracy.
- Colors and properties depend on finish, thickness and orientation, so profiles and property data should be tied to the specific material lot and print mode.

**Conclusion**

Full-color and digital-material jetting are two views of one capability: assigning a material to every voxel and relying on spatial averaging, light transport and polymer chemistry to blend them. For color, the engineering challenge is controlling tone and hue through a translucent, scattering medium with one material per voxel. For digital materials, it is controlling how stiff and soft phases connect in space, since connectivity matters more than volume fraction. In both cases, simple analytical models such as Yule–Nielsen, Kubelka–Munk, Voigt–Reuss and Halpin–Tsai give useful intuition and starting points, while calibration targets, coupon testing and in-process monitoring decide what the printer actually delivers.

**Related Topics**

- Scattering-aware and spectral 3D halftoning algorithms
- Color contoning ink-stack optimization
- Measuring subsurface scattering parameters for photopolymers
- White-ink dispersion stability and recirculation
- Multi-material interface mechanics and fracture testing
- Finite-element homogenization of digital material microstructures
- Lightfastness and ageing of pigmented photopolymers
- Per-nozzle compensation and interlaced printing for color streak control
- Data formats and voxel pipelines for multi-material printing
- Soft-tissue and anatomical modeling with graded material properties