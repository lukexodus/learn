## Color Vision


Color vision is the ability to distinguish lights and surfaces by their spectral composition, independent of overall brightness. In humans and other trichromatic primates it arises from three classes of cone photoreceptors with overlapping spectral sensitivities. Opponent neural circuits in the retina, thalamus, and cortex compare their signals. The result is a perceptual construct (hue, saturation, and lightness) rather than a direct readout of wavelength.

### Overview and Biological Roles

| Function | Mechanism | Example |
| --- | --- | --- |
| Object detection and segmentation | Chromatic contrast separates surfaces that match in luminance | Spotting a ripe fruit against foliage |
| Foraging | Discrimination of reflectance changes in fruit, young leaves, and flowers | Selecting young, nutrient-rich leaves (a "folivory" hypothesis for primate trichromacy) [Debated] |
| Social and sexual signaling | Perception of plumage, skin, and display colors | Bird courtship displays, fish coloration |
| Health assessment | Detection of subtle skin color changes | Noticing pallor or jaundice [Hypothesis for the role of blood-flow signals in primate social perception] |
| Environmental and navigation cues | Spectral cues in sky, water, and vegetation | Bees using flower color to find nectar |
| Non-image functions | Melanopsin-containing retinal ganglion cells and cone signals regulate circadian timing and the pupillary light reflex | Light-driven pupil constriction |

### Historical Milestones

| Date | Contribution |
| --- | --- |
| 1666 | Newton's prism experiments show white light is a mixture of spectral components |
| 1794 | John Dalton describes his own color vision deficiency; DNA analysis of his preserved eye tissue in the 1990s indicated deuteranopia |
| 1802 | Thomas Young proposes that three kinds of receptors underlie color matching |
| 1850s–1860s | Helmholtz and Maxwell quantify color matching and develop trichromatic theory |
| 1878 | Ewald Hering proposes opponent processes (red-green, blue-yellow, black-white) |
| 1957 | Hurvich and Jameson formalize opponent-process theory quantitatively |
| 1964 | Microspectrophotometry of single human and primate cones identifies three cone pigment classes (Marks, Dobelle, MacNichol; Brown and Wald) |
| 1986 | Nathans and colleagues clone the human opsin genes and explain the genetic basis of color vision deficiency |
| 1999 | Adaptive optics imaging resolves the living human cone mosaic (Roorda and Williams) |

The modern view combines both classical theories: trichromacy describes the receptor stage, and opponency describes the post-receptoral stage.

### Physical Basis of Color

#### Light and the Visible Spectrum

Visible light is electromagnetic radiation of roughly 380 to 700 nm (the sensitive range extends to about 780 nm at high intensity). Approximate hue names for monochromatic lights in typical viewing conditions:

| Range (nm) | Typical appearance |
| --- | --- |
| 380–450 | Violet |
| 450–495 | Blue |
| 495–570 | Green |
| 570–590 | Yellow |
| 590–620 | Orange |
| 620–750 | Red |

Boundaries are approximate, and appearance shifts with intensity, adaptation, and surround.

Photon energy depends on wavelength:

$$E = \frac{hc}{\lambda}$$

where $h$ is Planck's constant, $c$ is the speed of light, and $\lambda$ is wavelength.

**Example**

```python
H = 6.62607015e-34   # J s
C = 2.99792458e8     # m/s
EV = 1.602176634e-19 # J per eV

for wl_nm in [450, 550, 650]:
    energy_J = H * C / (wl_nm * 1e-9)
    print(f"{wl_nm} nm -> {energy_J:.3e} J ({energy_J / EV:.3f} eV)")
```

**Output**

```plaintext
450 nm -> 4.414e-19 J (2.755 eV)
550 nm -> 3.612e-19 J (2.254 eV)
650 nm -> 3.056e-19 J (1.907 eV)
```

Shorter wavelengths carry more energy per photon, but cones respond to the number of photons absorbed rather than their energy (see the univariance principle below).

#### Stimulus Formation

Light reaching the eye from a surface is the product of the illuminant's spectral power distribution $E(\lambda)$ and the surface reflectance $R(\lambda)$:

$$C(\lambda) = E(\lambda)\,R(\lambda)$$

Because the same surface produces different $C(\lambda)$ under different illuminants, the visual system must infer surface properties from an ambiguous signal. This is the basis of color constancy (discussed below). Other sources of color include selective absorption by pigments, structural interference (butterfly wings, bird feathers), scattering (blue sky), and fluorescence.

#### Radiometry and Photometry

Radiometric quantities measure physical energy. Photometric quantities weight energy by the average human spectral sensitivity for brightness. The photopic luminous efficiency function $V(\lambda)$ peaks near 555 nm. The scotopic function $V'(\lambda)$ peaks near 507 nm.

$$\Phi_v = K_m \int_{380}^{780} V(\lambda)\,\Phi_{e,\lambda}(\lambda)\,d\lambda,\qquad K_m = 683\ \text{lm/W}$$

**Example**

Compute the luminous flux of 1 W monochromatic lights using approximate values $V(555) = 1.000$, $V(650) \approx 0.107$, and $V(450) \approx 0.038$.

**Output**

| Wavelength | $V(\lambda)$ | Luminous flux for 1 W |
| --- | --- | --- |
| 555 nm | 1.000 | 683 lm |
| 650 nm | about 0.107 | about 73 lm |
| 450 nm | about 0.038 | about 26 lm |

Equal radiant power therefore yields very different perceived brightness across the spectrum.

### Optics and Retinal Anatomy

#### Prereceptoral Filtering and Optics

- **Cornea and lens:** The lens transmits less short-wavelength light, and it yellows with age and in cataract, reducing blue sensitivity.
- **Macular pigment:** Lutein and zeaxanthin in the central retina absorb strongly around 460 nm, which shapes foveal spectral sensitivity and reduces chromatic aberration effects.
- **Chromatic aberration:** The eye's focal power differs by roughly 2 diopters between short and long visible wavelengths. Short-wavelength images are routinely defocused, which contributes to the low spatial resolution of S-cone vision.
- **Pupil and retinal image quality** also influence effective stimulation.

Measured cone sensitivities at the cornea therefore differ from the absorption spectra of the pigments themselves.

#### Rods and Cones

| Feature | Rods | Cones |
| --- | --- | --- |
| Number (human, approximate) | 90–120 million | 4–6 million |
| Distribution | Absent from the foveola, peak density about 15–20° eccentricity | Peak density at the fovea, decreasing with eccentricity |
| Pigment | Rhodopsin ($\lambda_{max}$ about 498 nm) | Three classes (S, M, L) |
| Light sensitivity | Very high (scotopic vision, single-photon responses) | Lower (photopic vision) |
| Response kinetics | Slow, saturates at moderate light | Faster, operate over a wide range of intensities with adaptation |
| Color information | None alone (univariance) | Basis of color vision |
| Operating range (approximate) | Below about 0.001 cd/m² (scotopic) | Above about 3 cd/m² (photopic) |

Both operate in the mesopic range between those limits, where rods can influence color appearance [approximate boundaries].

#### Cone Mosaic

- Peak foveal cone density is on the order of 200,000 cones/mm², with large inter-individual variation (roughly 100,000 to over 300,000).
- **S cones** make up roughly 5–10% of cones, are sparsely distributed, and are absent from the central fovea (about the central 0.35°), which produces a small tritanopic zone in central vision.
- **L and M cones** make up the remaining majority. The L:M ratio averages roughly 1.5–2:1 but varies widely between normal trichromats (from below 1:1 to above 10:1), with surprisingly small effects on color discrimination in many individuals [reported from adaptive optics and psychophysics studies].
- L and M cones are arranged in a seemingly random mosaic with local clumping, which affects fine spatial chromatic sampling.

#### Visual Pigments and Spectral Tuning

A cone visual pigment is an opsin protein (a class A G protein-coupled receptor with seven transmembrane helices) covalently bound through a protonated Schiff base to the chromophore 11-cis-retinal. The chromophore's absorption is shifted by the surrounding amino acids, which tunes each pigment to a different part of the spectrum. A protonated retinal Schiff base free in solution absorbs near 440 nm [approximate], so opsin side chains shift this peak either toward the blue or the red.

| Receptor | Common name | Gene (chromosome) | Approximate pigment $\lambda_{max}$ | Approximate fraction of cones |
| --- | --- | --- | --- | --- |
| S (short) | "Blue" cone | *OPN1SW* (7q32) | about 420 nm | 5–10% |
| M (medium) | "Green" cone | *OPN1MW* (Xq28) | about 530 nm | about 30–40% |
| L (long) | "Red" cone | *OPN1LW* (Xq28) | about 560 nm | about 50–60% |
| Rod |  | *RHO* (3q22) | about 498 nm | not a cone |

The terms "blue," "green," and "red" are misleading. L cones peak in the yellow-green region, and no cone class is maximally sensitive to red light.

L and M opsin genes share about 96% sequence identity. A small number of amino acid differences (especially at positions 180, 277, and 285) account for most of the roughly 30 nm spectral difference. L pigments typically carry Ser180, Tyr277, and Thr285, whereas M pigments carry Ala180, Phe277, and Ala285. Each substitution shifts the peak by a few to about 15 nm, and the contributions are approximately additive [approximate; reported values differ among studies]. A common Ser/Ala polymorphism at position 180 of the L opsin causes a shift of a few nanometers and measurable differences in color matching among normal observers.

Some animals use the A2 chromophore (3,4-didehydroretinal), which red-shifts pigment peaks relative to A1 (retinal), as in many freshwater fishes and amphibians.

(Spectral sensitivity schematic below.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img" aria-label="Human photoreceptor spectral sensitivities (svg_diagram)">
<title>Human Photoreceptor Spectral Sensitivities (svg_diagram)</title>
<rect width="800" height="470" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Human Photoreceptor Spectral Sensitivities (svg_diagram)</text>
<text x="400" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Illustrative Gaussian approximations normalized to a peak of 1 (not measured data)</text>
<line x1="80" y1="80" x2="740" y2="80" stroke="#dddddd" stroke-width="1" stroke-dasharray="5 4" />
<line x1="80" y1="220" x2="740" y2="220" stroke="#dddddd" stroke-width="1" stroke-dasharray="5 4" />
<g clip-path="url(#plotclip)" fill="none" stroke-width="3">
<path d="M -74 360 C 18.4 360 77.8 80 124 80 C 170.2 80 229.6 360 322 360" stroke="#3b5bdb" />
<path d="M 97.6 360 C 190 360 249.4 80 295.6 80 C 341.8 80 401.2 360 493.6 360" stroke="#555555" stroke-dasharray="8 5" />
<path d="M 168 360 C 260.4 360 319.8 80 366 80 C 412.2 80 471.6 360 564 360" stroke="#2f9e44" />
<path d="M 234 360 C 326.4 360 385.8 80 432 80 C 478.2 80 537.6 360 630 360" stroke="#e03131" />
</g>
<line x1="80" y1="360" x2="740" y2="360" stroke="#333333" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="360" stroke="#333333" stroke-width="1.5" />
<text x="72" y="84" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">1.0</text>
<text x="72" y="224" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">0.5</text>
<text x="72" y="364" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#333333">0</text>
<rect x="80" y="372" width="660" height="16" fill="url(#spectrum)" stroke="#999999" stroke-width="0.5" />
<line x1="80" y1="360" x2="80" y2="366" stroke="#333333" />
<line x1="190" y1="360" x2="190" y2="366" stroke="#333333" />
<line x1="300" y1="360" x2="300" y2="366" stroke="#333333" />
<line x1="410" y1="360" x2="410" y2="366" stroke="#333333" />
<line x1="520" y1="360" x2="520" y2="366" stroke="#333333" />
<line x1="630" y1="360" x2="630" y2="366" stroke="#333333" />
<line x1="740" y1="360" x2="740" y2="366" stroke="#333333" />
<text x="80" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">400</text>
<text x="190" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">450</text>
<text x="300" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">500</text>
<text x="410" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">550</text>
<text x="520" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">600</text>
<text x="630" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">650</text>
<text x="740" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">700</text>
<text x="410" y="436" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Wavelength (nm)</text>
<text transform="rotate(-90 28 210)" x="28" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#222222">Relative sensitivity</text>
<line x1="550" y1="100" x2="574" y2="100" stroke="#3b5bdb" stroke-width="3" />
<text x="582" y="104" font-family="Arial, sans-serif" font-size="12" fill="#222222">S cone (peak about 420 nm)</text>
<line x1="550" y1="124" x2="574" y2="124" stroke="#2f9e44" stroke-width="3" />
<text x="582" y="128" font-family="Arial, sans-serif" font-size="12" fill="#222222">M cone (peak about 530 nm)</text>
<line x1="550" y1="148" x2="574" y2="148" stroke="#e03131" stroke-width="3" />
<text x="582" y="152" font-family="Arial, sans-serif" font-size="12" fill="#222222">L cone (peak about 560 nm)</text>
<line x1="550" y1="172" x2="574" y2="172" stroke="#555555" stroke-width="3" stroke-dasharray="8 5" />
<text x="582" y="176" font-family="Arial, sans-serif" font-size="12" fill="#222222">Rod (peak about 498 nm)</text>
</svg>

### Cone Phototransduction

Phototransduction converts photon absorption into a change in membrane potential. The cascade parallels that of rods but uses cone-specific isoforms and has faster kinetics.

```mermaid
flowchart TD
    A["Photon absorbed by cone opsin (11-cis retinal)"] --> B["Isomerization to all-trans retinal; opsin activated"]
    B --> C["Cone transducin (GNAT2) activated"]
    C --> D["Cone PDE6 (PDE6C/PDE6H) hydrolyzes cGMP"]
    D --> E["cGMP falls; CNG channels (CNGA3/CNGB3) close"]
    E --> F["Na+ and Ca2+ influx decreases; membrane hyperpolarizes"]
    F --> G["Glutamate release from cone terminal decreases"]
    G --> H["Bipolar cells respond (ON depolarize, OFF hyperpolarize)"]
    F --> I["Intracellular Ca2+ falls; feedback via GCAPs, recoverin, calmodulin"]
    I --> J["Faster recovery and light adaptation"]
```

**Key steps**

1. **Isomerization:** Photon absorption converts 11-cis-retinal to all-trans-retinal in a few hundred femtoseconds, which activates the opsin. The probability of isomerization after absorption is roughly two-thirds for rhodopsin [approximate; cone pigment values are similar in magnitude].
2. **G protein activation:** The activated opsin catalyzes GDP-GTP exchange on cone transducin.
3. **cGMP hydrolysis:** Activated transducin stimulates phosphodiesterase 6, lowering cGMP concentration.
4. **Channel closure:** Cyclic nucleotide-gated channels close, reducing the inward "dark current" and hyperpolarizing the cell. Photoreceptors therefore hyperpolarize in light and depolarize in darkness.
5. **Synaptic output:** Hyperpolarization reduces tonic glutamate release.
6. **Inactivation and recovery:** Opsin is phosphorylated by G protein-coupled receptor kinases and bound by arrestin. Ca²⁺-dependent feedback accelerates recovery and shifts sensitivity.
7. **Pigment regeneration:** All-trans-retinal is converted back to 11-cis-retinal through the visual cycle in the retinal pigment epithelium, with an additional, faster pathway involving Müller glia that supports cones [model details vary].

Cones are less sensitive than rods but respond and recover faster, and their gain adjusts across a wide range of ambient intensities. Response versus intensity during adaptation is often modeled by a saturating Naka–Rushton function:

$$R = R_{max}\frac{I^{n}}{I^{n}+\sigma^{n}}$$

where $I$ is intensity, $\sigma$ is the semi-saturation intensity (which shifts upward with light adaptation), and $n$ is an exponent. Over a middle range, adaptation approximates Weber behavior, in which the detectable increment scales with background intensity.

### Univariance and the Origin of Trichromacy

#### Principle of Univariance

A single photoreceptor class cannot signal wavelength. A photon absorbed produces the same response regardless of its wavelength; only the probability of absorption differs. The output of cone class $i$ is therefore determined by the total effective number of photons absorbed:

$$Q_i = \int_{380}^{780} E(\lambda)\,s_i(\lambda)\,d\lambda,\qquad i \in \{L, M, S\}$$

where $E(\lambda)$ is photon flux at the retina (after prereceptoral filtering) and $s_i(\lambda)$ is the cone's spectral sensitivity. Wavelength and intensity are confounded within one class. Comparing signals across at least two classes with different sensitivities resolves this ambiguity.

**Example**

Suppose a hypothetical M cone has relative sensitivity 0.95 at 560 nm and 0.60 at 500 nm (illustrative values). Compare 1000 photons at 560 nm with a light at 500 nm that produces the same cone output.

- Effective absorptions at 560 nm: $1000 \times 0.95 = 950$.
- Photons required at 500 nm: $950 / 0.60 \approx 1583$.

**Output**

About 1583 photons at 500 nm produce the same response as 1000 photons at 560 nm. This single cone cannot tell the two lights apart. A second cone class with a different sensitivity ratio between the two wavelengths can.

#### Trichromacy

Normal color vision is trichromatic: any light is reduced to three numbers $(Q_L, Q_M, Q_S)$. Two physically different spectra that produce the same three values appear identical and are called **metamers**. Metamerism is the physical basis of color reproduction: displays use three primaries to elicit cone responses matching those of natural spectra. It also explains why two objects that match under one light can mismatch under another (illuminant metamerism).

### Colorimetry

#### Color Matching and Grassmann's Laws

In a color matching experiment, an observer adjusts the intensities of three primary lights until a mixture matches a test light. Matches obey approximately linear rules at photopic levels (Grassmann's laws): scaling both sides' intensity preserves a match (proportionality), and adding the same light to both sides preserves it (additivity). Some test lights require a primary to be added to the test side (a "negative" primary weight), because the primaries cannot fully reproduce saturated spectral lights.

#### CIE 1931 Standard Observer

The International Commission on Illumination (CIE) defined standard color matching functions $\bar{x}(\lambda)$, $\bar{y}(\lambda)$, $\bar{z}(\lambda)$, derived from the Wright and Guild matching experiments (2° field). They are linear transformations of matching data into non-negative "imaginary" primaries. $\bar{y}(\lambda)$ equals the photopic luminous efficiency function, so $Y$ represents luminance. A 10° observer (1964) and physiologically based cone fundamentals (for example, CIE 2006 LMS) also exist.

Tristimulus values for a spectrum $C(\lambda)$:

$$X = k\int C(\lambda)\,\bar{x}(\lambda)\,d\lambda,\quad Y = k\int C(\lambda)\,\bar{y}(\lambda)\,d\lambda,\quad Z = k\int C(\lambda)\,\bar{z}(\lambda)\,d\lambda$$

where $k$ is a normalization constant. Chromaticity coordinates separate color quality from luminance:

$$x = \frac{X}{X+Y+Z},\qquad y = \frac{Y}{X+Y+Z}$$

**Example**

Compute the chromaticity of the D65 white point with $X = 0.95047$, $Y = 1.00000$, $Z = 1.08883$.

- $X+Y+Z = 3.03930$
- $x = 0.95047 / 3.03930 = 0.3127$
- $y = 1.00000 / 3.03930 = 0.3290$

**Output**

D65 white has chromaticity $(x, y) \approx (0.3127, 0.3290)$.

The horseshoe-shaped **spectral locus** on the $xy$ diagram marks monochromatic lights. The straight "line of purples" joins its ends. Non-spectral purples and magentas lie on that line and cannot be produced by any single wavelength.

#### Display Gamuts

A display with three primaries can reproduce colors inside the triangle they define:

| sRGB primary | $x$ | $y$ |
| --- | --- | --- |
| Red | 0.640 | 0.330 |
| Green | 0.300 | 0.600 |
| Blue | 0.150 | 0.060 |
| White (D65) | 0.3127 | 0.3290 |

Colors outside the triangle (including highly saturated spectral greens) are out of gamut for that display.

#### Perceptually Uniform Spaces

CIELAB approximates perceptual uniformity, with lightness $L^{*}$ and opponent-like axes $a^{*}$ (green-red) and $b^{*}$ (blue-yellow):

$$L^{*} = 116\,f\!\left(\frac{Y}{Y_n}\right) - 16$$

where $f(t)=t^{1/3}$ for $t > (6/29)^{3}$ and a linear function below that threshold, and $Y_n$ is the white reference. Color difference is often quantified as:

$$\Delta E^{*}_{ab} = \sqrt{(\Delta L^{*})^{2} + (\Delta a^{*})^{2} + (\Delta b^{*})^{2}}$$

A difference of roughly 1–2.3 units is often cited as near the just-noticeable difference, but this depends on viewing conditions [approximate]. The CIEDE2000 formula improves uniformity further. MacAdam ellipses on the $xy$ diagram show that equal distances do not correspond to equal perceptual differences.

### Retinal Circuits and Opponency

#### Cone Outputs to Ganglion Cells

Cone signals pass to bipolar cells and then to retinal ganglion cells, with lateral modulation from horizontal and amacrine cells.

| Ganglion cell class | Main cone inputs | Signal | Thalamic target |
| --- | --- | --- | --- |
| Midget ganglion cells | L vs M (center vs surround) | Red-green opponent, high spatial acuity | Parvocellular LGN |
| Small bistratified ganglion cells | S-ON vs (L+M)-OFF | Blue-yellow opponent (S versus L+M) | Koniocellular LGN |
| Parasol ganglion cells | L+M (additive) | Luminance, motion, and flicker | Magnocellular LGN |
| Intrinsically photosensitive ganglion cells (ipRGCs) | Melanopsin plus rod and cone input | Irradiance for circadian and pupil responses | Hypothalamus, midbrain |

- **Horizontal cells:** H1 cells pool primarily L and M cones, and H2 cells pool primarily S cones, providing the antagonistic surround.
- **Bipolar cells:** Midget bipolars carry L or M signals in ON and OFF forms. A dedicated S-cone (blue-ON) bipolar cell contacts S cones. Diffuse bipolars pool L and M cones for the luminance pathway.
- **S-OFF pathways** have been described more recently in primate retina [evidence still developing].
- Whether midget cell surrounds draw randomly or selectively from L and M cones is debated [Debated]. Chromatic opponency in the fovea may arise from the single-cone center combined with a mixed surround.

#### Opponent Process Model

Hering's opponent colors have a physiological counterpart in cone-opponent channels. A common simplified model uses:

$$RG = L - M,\qquad YB = S - (L + M),\qquad Lum = L + M$$

These are idealizations. Physiological cone weights differ, and perceived red-green and blue-yellow axes are not identical to the retinal cone-opponent axes. Instead they arise from cortical recombination of these signals. Cone-opponent stimulus spaces used in physiology (MacLeod–Boynton and Derrington–Krauskopf–Lennie spaces) specify the "cardinal axes" of early chromatic processing.

**Example**

Compute illustrative cone responses and opponent signals for monochromatic lights using Gaussian sensitivities with $\sigma = 30$ nm and peaks at 420 (S), 530 (M), and 560 nm (L). These are simplified shapes, not measured cone fundamentals.

```python
import numpy as np

peaks = {"S": 420.0, "M": 530.0, "L": 560.0}
sigma = 30.0  # nm (illustrative)

def cone_response(wavelength_nm):
    return {k: float(np.exp(-((wavelength_nm - p) ** 2) / (2 * sigma ** 2)))
            for k, p in peaks.items()}

print(f"{'nm':>4} {'S':>6} {'M':>6} {'L':>6} {'L-M':>7} {'S-(L+M)':>8} {'L+M':>6}")
for wl in [450, 530, 600]:
    r = cone_response(wl)
    print(f"{wl:>4} {r['S']:6.3f} {r['M']:6.3f} {r['L']:6.3f} "
          f"{r['L']-r['M']:7.3f} {r['S']-(r['L']+r['M']):8.3f} {r['L']+r['M']:6.3f}")
```

**Output**

```plaintext
  nm      S      M      L     L-M  S-(L+M)    L+M
 450  0.607  0.029  0.001  -0.027    0.577  0.030
 530  0.001  1.000  0.607  -0.393   -1.605  1.607
 600  0.000  0.066  0.411   0.345   -0.477  0.477
```

At 450 nm the S-dominated signal is positive in the blue-yellow channel (bluish). At 530 nm the $L-M$ signal is negative (greenish) and luminance is highest. At 600 nm $L-M$ is positive (reddish or orange). The sign pattern illustrates how comparing cone outputs encodes wavelength, but real hue appearance also depends on adaptation, context, and the cortical transformations described below.

### Visual Pathway to Cortex

```mermaid
flowchart TD
    CONES["L, M, S cones"] --> HC["Horizontal cells (H1, H2)"]
    CONES --> MB["Midget bipolar cells (L or M)"]
    CONES --> SB["S-cone bipolar cells"]
    CONES --> DB["Diffuse bipolar cells (L+M)"]
    MB --> MG["Midget ganglion cells (L-M opponent)"]
    SB --> SBG["Small bistratified ganglion cells (S vs L+M)"]
    DB --> PG["Parasol ganglion cells (luminance)"]
    MG --> P["LGN parvocellular layers"]
    SBG --> K["LGN koniocellular layers"]
    PG --> M["LGN magnocellular layers"]
    P --> V1["Primary visual cortex V1 (layer 4C, blobs, interblobs)"]
    K --> V1
    M --> V1
    V1 --> V2["V2 thin stripes (color-biased)"]
    V2 --> V4["V4 and ventral occipital areas (hV4, VO1)"]
    V4 --> IT["Posterior inferior temporal cortex (color-biased regions)"]
```

### Central Processing

- **LGN:** Parvocellular layers (3–6) carry L-M opponent signals and make up roughly 80% of LGN relay neurons, magnocellular layers (1–2) carry luminance signals, and koniocellular cells lie between layers and carry S-cone signals [proportions approximate].
- **Primary visual cortex (V1):** Parvocellular input reaches layer 4Cβ and magnocellular input reaches 4Cα. Koniocellular input targets superficial layers, including cytochrome oxidase "blobs." Many V1 neurons are **double-opponent cells**, which respond to color contrast across space (for example, red center with green surround in one cone-opponent channel). They are important for detecting chromatic boundaries and may support color constancy. The strict blob-versus-interblob segregation of color and form is debated, and current views favor a more distributed organization [Debated].
- **V2:** Thin stripes contain many color-selective neurons.
- **V4 and ventral occipital cortex:** In humans, hV4 and VO1 show color-related responses. The role of a proposed color center "V8" versus hV4 is debated, partly because of differences in area definitions and nomenclature [Debated].
- **Inferotemporal cortex:** Macaque posterior inferior temporal cortex contains color-biased patches ("globs"), and neurons there show categorical and hue-selective responses.
- **Cerebral achromatopsia:** Lesions of ventral occipitotemporal cortex (lingual and fusiform regions) can abolish color perception despite intact cones. Unilateral lesions can cause hemiachromatopsia. This shows that color perception depends on cortex, not on the retina alone.
- Color information interacts with form, motion, memory, and language.

### Perceptual Phenomena

#### Dimensions and Unique Hues

- **Hue:** The chromatic quality (red, green, blue, yellow, and mixtures).
- **Saturation (chroma):** Purity of hue relative to gray.
- **Lightness and brightness:** Relative and absolute perceived luminance.
- **Unique hues:** Red, green, blue, and yellow appear unmixed (no trace of a neighboring hue). For spectral lights, unique blue is near 470–480 nm, unique green near 500–530 nm (highly variable between observers), and unique yellow near 570–580 nm [approximate]. Unique red has no spectral match and requires a small admixture of short-wavelength light.
- **Non-spectral colors:** Magenta, purple, brown, pink, and gray have no single-wavelength equivalent or arise only in context (brown is perceived as dark orange or yellow against brighter surrounds).

#### Adaptation, Contrast, and Appearance Effects

| Phenomenon | Description |
| --- | --- |
| Chromatic adaptation | Prolonged exposure to a color shifts the neutral point, reducing sensitivity to that color |
| Negative afterimages | After staring at a color, the complementary hue appears on a neutral background, consistent with opponent-channel adaptation |
| Simultaneous contrast | A color shifts toward the complement of its surround |
| Bezold–Brücke effect | Perceived hue of a monochromatic light changes with intensity |
| Abney effect | Adding white light changes the apparent hue as well as saturation |
| Helmholtz–Kohlrausch effect | Saturated colors appear brighter than white lights of equal luminance |
| Purkinje shift | At low light levels, peak sensitivity moves from about 555 nm toward 507 nm, so blues appear relatively brighter than reds |
| Hunt effect | Colorfulness appears to increase with luminance |

#### Color Constancy

Color constancy is the tendency for surface colors to appear stable under changing illumination. Mechanisms include receptor-level gain control, spatial comparisons (double-opponent cells), memory colors, and inferences about the illuminant. Constancy is substantial but incomplete.

A classical receptor-level model is the von Kries adaptation:

$$L' = \frac{L}{L_w},\qquad M' = \frac{M}{M_w},\qquad S' = \frac{S}{S_w}$$

where $L_w$, $M_w$, and $S_w$ are the responses to a reference white under the current illuminant. Retinex theory (Land and McCann) proposed that lightness and color are computed from spatial ratios across edges.

**Example**

A surface under illuminant 1 gives $(L, M, S) = (0.8, 0.5, 0.2)$ and the white reference gives $(1.0, 0.8, 0.4)$. Illuminant 2 scales cone-class signals by $(1.5, 1.0, 0.5)$, so the surface gives $(1.2, 0.5, 0.1)$ and the white gives $(1.5, 0.8, 0.2)$.

**Output**

| Condition | $L'$ | $M'$ | $S'$ |
| --- | --- | --- | --- |
| Illuminant 1 | 0.800 | 0.625 | 0.500 |
| Illuminant 2 | 0.800 | 0.625 | 0.500 |

The normalized cone signals are identical, so the surface keeps the same perceived color. Real illuminant changes are not exact per-cone scalings, which is why constancy is imperfect.

The 2015 "dress" photograph is a widely discussed case in which observers differ in the illuminant they assume, producing different perceived colors for the same pixel values [reported explanation; individual differences are not fully understood].

#### Color Categories and Naming

Berlin and Kay proposed a universal tendency in the order in which languages acquire basic color terms, with up to 11 basic terms in languages such as English. The extent to which language shapes color categorization ("categorical perception") remains debated [Debated].

#### Number of Discriminable Colors

Estimates of the number of distinguishable surface colors range from roughly one million to several million, depending on assumptions and method [Debated].

### Spatial and Temporal Properties

- **Chromatic contrast sensitivity** falls off at lower spatial frequencies than luminance sensitivity. Red-green sensitivity cuts off at roughly 10–12 cycles per degree, whereas luminance extends to about 50–60 cycles per degree. Blue-yellow resolution is lower still [approximate].
- Practical consequence: image and video compression use **chroma subsampling** (for example, 4:2:0, which keeps one chroma sample per 2×2 pixel block), since reduced color resolution is rarely noticeable.
- **Temporal properties:** Chromatic flicker fusion occurs at lower frequencies (roughly 10–15 Hz for isoluminant red-green) than luminance flicker fusion [approximate].
- **Fovea and periphery:** Color sensitivity declines with eccentricity because cone density drops, though large stimuli can still elicit strong color percepts.
- **S-cone limitations:** Sparse S-cone sampling and chromatic aberration limit the resolution of blue-yellow information.

### Development, Aging, and Individual Variation

- **Development:** Infants show behavioral evidence of color discrimination by about 2–4 months [approximate], with cone mosaic and cortical circuits continuing to mature.
- **Aging:** Lens yellowing and cone loss reduce short-wavelength sensitivity, and aging can reduce hue discrimination, especially along the blue-yellow axis. Some compensatory adjustment of the perceived neutral point occurs [partly characterized].
- **Individual differences:** Variation in L:M ratios, opsin polymorphisms (such as Ser180Ala), macular pigment density, and lens density yields differences in color matches and unique hue settings among normal observers.
- **Tetrachromacy:** Women who carry an anomalous L/M opsin variant may have four cone classes. Behavioral evidence for true functional tetrachromacy exists for a very small number of individuals, and the prevalence is unclear [Limited evidence].

### Genetics and Color Vision Deficiency

#### Genes and Mechanisms

- *OPN1LW* and *OPN1MW* lie in a tandem head-to-tail array on the X chromosome. A locus control region upstream drives expression, and in the commonly accepted model only the first two genes in the array (one L and one M in a typical normal array) are expressed [commonly accepted model; details vary].
- Because the genes are highly similar and adjacent, unequal homologous recombination produces deletions and L/M hybrid genes. These are the main cause of red-green deficiencies.
- *OPN1SW* lies on chromosome 7, so tritan defects are autosomal.
- Rod monochromacy and other severe disorders involve cone phototransduction genes (*CNGA3*, *CNGB3*, *GNAT2*, *PDE6C*, *PDE6H*) or *ATF6*.

#### Classification

| Type | Defect | Inheritance | Approximate prevalence |
| --- | --- | --- | --- |
| Protanopia | L cones absent (or nonfunctional) | X-linked recessive | About 1% of males |
| Deuteranopia | M cones absent (or nonfunctional) | X-linked recessive | About 1% of males |
| Protanomaly | Anomalous L pigment (shifted toward M) | X-linked recessive | About 1% of males |
| Deuteranomaly | Anomalous M pigment (shifted toward L) | X-linked recessive | About 5% of males |
| Tritanopia / tritanomaly | S cones absent or reduced | Autosomal dominant | Very rare (on the order of 1 in 10,000 or lower) |
| Blue cone monochromacy | Only S cones and rods functional | X-linked recessive | Very rare (on the order of 1 in 100,000) |
| Rod monochromacy (complete achromatopsia) | Nonfunctional cones | Autosomal recessive | About 1 in 30,000 |

Prevalences vary by population. The rates above refer to people of Northern European ancestry, where red-green deficiency is commonest.

**Example**

Estimate female and carrier frequencies from a male red-green deficiency frequency of 8%, assuming a single X-linked recessive allele in Hardy–Weinberg equilibrium (a simplification, since several alleles and loci are involved). Let $q = 0.08$ and $p = 0.92$.

- Affected males: $q = 0.08$
- Affected females: $q^{2} = 0.0064$
- Carrier females: $2pq = 2(0.92)(0.08) = 0.1472$

**Output**

About 8% of males, 0.64% of females, and 14.7% of females are expected to be affected, affected, and carriers respectively. This pattern matches the observation that red-green deficiency is far more common in males.

#### Confusion Lines

Dichromats confuse colors that lie along lines in the chromaticity diagram radiating from a **copunctal point**, the chromaticity of the lacking cone class's signal. Approximate copunctal points in CIE 1931 $(x, y)$ are protan (0.747, 0.253), deutan (1.400, −0.400), and tritan (0.171, 0.000). Colors along a given line differ only in the missing cone's activation, so they look the same.

#### Acquired Deficiencies

Color vision loss can be acquired through optic neuritis, glaucoma, diabetic retinopathy, macular disease, toxic optic neuropathies, certain drugs (such as ethambutol and hydroxychloroquine), cataract, and cerebral lesions. Acquired defects often affect the blue-yellow axis first and may be asymmetric between eyes.

### Assessment and Management

| Test | What it measures |
| --- | --- |
| Ishihara plates | Screening for red-green deficiency using pseudoisochromatic plates; does not detect tritan defects reliably |
| Hardy–Rand–Rittler (HRR) plates | Screening and grading, including blue-yellow defects |
| Farnsworth D-15 | Arrangement of 15 colored caps to identify the axis of confusion |
| Farnsworth–Munsell 100 Hue | Quantitative hue discrimination error score |
| Anomaloscope (Nagel) | Red/green mixture matched to yellow (Rayleigh match); protanomalous observers need more red and deuteranomalous observers more green. Considered a reference test for classifying red-green defects |
| Cambridge Colour Test | Computer-based thresholds along confusion lines |
| Electroretinography and genetic testing | Evaluate cone function and identify genotypes |

**Management and research**

- There is no established cure for inherited color vision deficiency. Counseling, workplace and educational accommodations, and accessible design are standard.
- Filter-based spectacles may increase hue contrast for some people but do not restore normal trichromacy [evidence limited].
- Adding an L-opsin gene by viral vector in adult dichromatic squirrel monkeys produced behavioral evidence of new color discrimination. Gene therapy trials for some achromatopsia genotypes (*CNGA3*, *CNGB3*) are in early stages [research stage; outcomes uncertain].

#### Designing for Color Deficiency

- Do not rely on color alone to convey information. Add shape, texture, labels, or position. The Web Content Accessibility Guidelines Success Criterion 1.4.1 requires this for web content.
- Maintain sufficient luminance contrast (for example, a 4.5:1 ratio for normal text under the AA level).
- Use colorblind-safe palettes such as Okabe–Ito: black (`#000000`), orange (`#E69F00`), sky blue (`#56B4E9`), bluish green (`#009E73`), yellow (`#F0E442`), blue (`#0072B2`), vermillion (`#D55E00`), and reddish purple (`#CC79A7`).
- Simulation tools (using models such as Brettel, Viénot, or Machado) approximate dichromatic appearance but are not exact.

### Comparative and Evolutionary Biology

| Group | Visual pigment repertoire | Notes |
| --- | --- | --- |
| Most placental mammals (for example dogs, cats) | Dichromats (SWS1 and LWS opsins) | Dog pigments peak near 430 and 555 nm |
| Old World primates, apes, humans | Routine trichromacy through duplication of the LWS gene into L and M, estimated 30–40 million years ago | Shared by catarrhine primates |
| New World monkeys | Typically polymorphic X-linked LWS alleles; males dichromatic, heterozygous females trichromatic | Howler monkeys evolved routine trichromacy independently |
| Marine mammals and some nocturnal species | Functional S cones lost in many; often monochromatic at cone level | Reflects ecology |
| Birds | Tetrachromatic (UV or violet, short, medium, long cones) with colored oil droplets that narrow spectral tuning | Rich color discrimination including UV |
| Reptiles and many fishes | Tetrachromatic (sometimes more) | Zebrafish have UV, blue, green, and red cones |
| Honeybees | Trichromatic (UV, blue, green; about 344, 436, and 544 nm) | No long-wavelength "red" receptor |
| Swallowtail butterflies | Six or more spectral classes | Specialized for foraging on flowers |
| Mantis shrimp | 12–16 photoreceptor classes | Behavioral color discrimination appeared poor, suggesting a different coding strategy [Reported] |
| Mice | Dichromatic (UV-shifted S opsin near 360 nm and M opsin near 508 nm), with a dorsoventral gradient in cone opsin expression | Mice engineered to express human L opsin show trichromatic behavior |

The ancestral vertebrate had four cone opsin classes (SWS1, SWS2, RH2, LWS) plus rhodopsin. Early mammals lost two of the cone opsins, commonly attributed to a nocturnal ancestry (the "nocturnal bottleneck" hypothesis) [Hypothesis]. Primate trichromacy then re-expanded the repertoire.

### Non-Cone Photoreception

Intrinsically photosensitive retinal ganglion cells express melanopsin (*OPN4*, peak sensitivity near 480 nm). They mediate circadian entrainment and the pupillary reflex and may make small contributions to brightness perception [Limited evidence for perceptual effects]. Rods contribute to color appearance in the mesopic range and can shift hue and saturation judgments.

### Experimental Methods

| Method | Use |
| --- | --- |
| Microspectrophotometry | Measures absorption spectra of single photoreceptors |
| Suction-electrode recording | Measures photocurrents from individual cones |
| Electroretinography (ERG) | Assesses retinal function, including cone-driven and flicker responses |
| Adaptive optics imaging | Resolves cone mosaic and maps cone types |
| Color matching and anomaloscopy | Determine cone fundamentals and classify deficiencies |
| Silent substitution | Uses metameric lights to modulate one cone class while holding others constant |
| Heterologous expression of opsins | Measures absorption spectra of recombinant pigments |
| Single-unit recording (macaque) | Characterizes opponent and double-opponent responses |
| fMRI, MEG, and visual evoked potentials | Map human cortical color responses |
| Genetic and transgenic models | Test gene function (for example, human L-opsin knock-in mice) |

### Common Misconceptions

- **"Cones are red, green, and blue receptors."** The classes are long-, medium-, and short-wavelength sensitive, with broad overlapping spectra. The L cone peaks in the yellow-green.
- **"Color is a property of wavelength."** Color is a perceptual construct, and many colors (purples, browns, pinks) have no single-wavelength equivalent.
- **"Color-blind people see only gray."** Most people with color vision deficiency retain some color vision with reduced discrimination. Complete achromatopsia is rare.
- **"Dogs see in black and white."** Dogs are dichromats and can distinguish blues from yellows.
- **"Bulls are enraged by red."** Cattle are dichromats, and the cape's movement is the likely cue.
- **"Rods play no role in color."** They can influence color appearance under mesopic conditions.
- **"Every woman is a tetrachromat."** Functional tetrachromacy appears to be rare and is not established as common.
- **"Mixing lights works like mixing paints."** Lights mix additively and pigments mix subtractively, so the primaries and results differ.

**Key Points**

- Color vision begins with three cone classes (S, M, L) whose responses obey univariance, so wavelength is encoded only by comparing cone outputs.
- Metamerism follows from trichromacy, and CIE colorimetry quantifies it with tristimulus values and chromaticity coordinates.
- Cone signals are recoded into opponent channels (L−M, S−(L+M), and luminance) by midget, small bistratified, and parasol ganglion pathways.
- Cortical areas, including V1 double-opponent cells and ventral occipitotemporal regions, build hue, color constancy, and categorical color perception.
- Red-green deficiencies arise mostly from recombination of the adjacent X-linked *OPN1LW* and *OPN1MW* genes and are far more common in males.
- Comparative studies show that color vision repertoires vary widely, from monochromacy to tetrachromacy and beyond, reflecting ecology and evolutionary history.
- Perceptual effects such as adaptation, contrast, and constancy show that color depends on context as well as on the spectrum.

**Conclusion**

Color vision is a multistage computation. Three overlapping cone classes sample the spectrum, retinal circuits convert their outputs into opponent signals, and cortical processing builds stable hue and surface color perception. Its mechanisms, genetics, and variation across species and individuals explain both normal color experience and the patterns of color vision deficiency. Many details of cortical organization, cone wiring, and cross-species coding remain active research topics.

**Related Topics**

- Phototransduction and the visual cycle
- Retinal organization and receptive fields
- Dark adaptation and scotopic vision
- Genetics of opsin genes and X-linked inheritance
- Colorimetry and color spaces (CIE XYZ, CIELAB)
- Visual cortex organization and the ventral stream
- Cerebral achromatopsia and color agnosia
- Evolution of visual pigments and sensory ecology
- Accessible design and color vision deficiency simulation
- Gene therapy for inherited retinal disease