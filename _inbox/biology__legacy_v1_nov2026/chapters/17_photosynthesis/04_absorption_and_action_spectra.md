## Absorption and Action Spectra

An **absorption spectrum** describes how strongly a substance absorbs light at each wavelength. An **action spectrum** describes how effective each wavelength is at driving a biological response, in photosynthesis usually O₂ evolution or CO₂ fixation. Comparing the two shows which pigments take part in photosynthesis and how efficiently the energy they absorb is used. This reference covers definitions, the physics of absorption, spectra of the main pigment classes, experimental methods, historical experiments, quantitative analysis, and interpretation.

**Note:** Peak positions, quantum yields, and absorptance values below are representative. They shift with solvent, protein environment, species, growth conditions, and instrument. Statements about system behavior may vary between organisms and experimental setups.

### Definitions and Overview

| Term | Definition | Typical axes |
| --- | --- | --- |
| Absorption spectrum | Fraction or amount of light absorbed by a pigment, extract, cell suspension, or leaf at each wavelength | Wavelength vs. absorbance (or absorptance) |
| Action spectrum | Magnitude of a biological or chemical response per unit incident (or absorbed) light at each wavelength | Wavelength vs. relative response (e.g., O₂ evolved per photon) |
| Excitation spectrum | Fluorescence intensity at a fixed emission wavelength as excitation wavelength is scanned | Wavelength vs. fluorescence |
| Emission spectrum | Light emitted at each wavelength after excitation at a fixed wavelength | Wavelength vs. fluorescence |
| Difference spectrum | Spectrum of one state minus another (e.g., reduced minus oxidized) | Wavelength vs. ΔA |

The central logic: a wavelength can only drive photosynthesis if some pigment absorbs it. Therefore, the action spectrum should resemble the absorption spectrum of the pigments that participate. Where they differ, the difference carries information, such as the contribution of accessory pigments or non-photosynthetic absorbers.

```mermaid
flowchart TD
    L["Light of wavelength lambda"] --> A["Absorption by pigments"]
    A --> P["Pigments that transfer energy to a reaction center"]
    A --> N["Pigments that do not feed photochemistry"]
    P --> R["Photochemistry: O2 evolution, CO2 fixation"]
    N --> H["Heat, fluorescence, screening"]
    A -. "measured as" .-> AS["Absorption spectrum"]
    R -. "measured as" .-> ACS["Action spectrum"]
```

### Physical Basis of Absorption

#### Photon Energy

Absorption occurs when a photon's energy matches the energy gap between two states of the pigment:

$$E = h\nu = \frac{hc}{\lambda}$$

with $h = 6.626 \times 10^{-34}$ J·s and $c = 3.00 \times 10^{8}$ m/s. Photosynthetically active radiation (PAR) covers about 400 to 700 nm. Photon flux for photosynthesis is expressed in µmol photons m⁻² s⁻¹, because photochemistry is driven by photon number, not by energy.

#### Beer–Lambert Law

For a dilute, non-scattering solution:

$$A = \log_{10}\frac{I_0}{I} = \varepsilon\,c\,l$$

where $A$ is absorbance, $I_0$ and $I$ are incident and transmitted intensity, $\varepsilon$ is the molar absorption coefficient (M⁻¹ cm⁻¹), $c$ is concentration, and $l$ is path length. The fraction of light absorbed is:

$$\alpha = 1 - 10^{-A}$$

Consequences:

- $A = 1$ means 90% absorbed, $A = 2$ means 99% absorbed.
- Absorbance is additive for several pigments in one solution: $A(\lambda) = l\sum_i \varepsilon_i(\lambda)\,c_i$.
- Beer–Lambert breaks down at high concentrations (pigment aggregation and stray light) and in scattering samples such as leaves and cell suspensions.

#### Spectral Bands

- **Chlorophylls:** An intense Soret (B) band in the blue (roughly 400 to 460 nm) and a Q band system in the red (Q_y strongest). Both arise from π→π* transitions of the conjugated macrocycle.
- **Carotenoids:** A strong $S_0 \rightarrow S_2$ transition in the blue-green (roughly 420 to 520 nm) with three vibronic peaks.
- **Phycobilins:** Absorption in the green to orange region (roughly 490 to 660 nm), depending on the bilin and protein.

### Absorption Spectra of Photosynthetic Pigments

| Pigment | Approximate peaks in organic solvent | Spectral region of strong absorption | Notes |
| --- | --- | --- | --- |
| Chlorophyll a | ~430 nm, ~662 nm (diethyl ether) | Blue and red | Core pigment of oxygenic reaction centers and antenna |
| Chlorophyll b | ~453 nm, ~642 nm | Blue and red-orange | Fills part of the gap between the chlorophyll a peaks |
| Chlorophyll c | ~440–460 nm, weak ~580–635 nm | Blue, weak red | Algae with fucoxanthin |
| β-Carotene | ~425, ~450, ~478 nm | Blue to blue-green | No absorption beyond ~520 nm |
| Lutein | ~422, ~445, ~474 nm | Blue to blue-green |  |
| Fucoxanthin | ~450 nm (broadens toward 550 nm in vivo) | Blue-green to green | Diatoms and brown algae |
| Phycoerythrin | ~495–570 nm | Green | Red algae and some cyanobacteria |
| Phycocyanin | ~610–630 nm | Orange-red | Cyanobacteria and red algae |
| Allophycocyanin | ~650–655 nm | Red | Phycobilisome core |
| Bacteriochlorophyll a | ~770 nm (solvent); ~800–890 nm in vivo | Near-infrared | Purple bacteria |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 520" width="800" height="520" font-family="Arial, Helvetica, sans-serif">
<title>Absorption vs. Action Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="800" height="520" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b5e20">Absorption vs. Action Spectrum (svg_diagram)</text>
<rect x="290" y="55" width="190" height="290" fill="#f1f8e9" />
<text x="385" y="72" text-anchor="middle" font-size="12" font-style="italic" fill="#558b2f">Chlorophyll gap (green)</text>
<line x1="80" y1="345" x2="700" y2="345" stroke="#263238" stroke-width="2" />
<line x1="80" y1="55" x2="80" y2="345" stroke="#263238" stroke-width="2" />
<line x1="80" y1="345" x2="80" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="180" y1="345" x2="180" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="280" y1="345" x2="280" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="380" y1="345" x2="380" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="480" y1="345" x2="480" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="580" y1="345" x2="580" y2="352" stroke="#263238" stroke-width="1.5" />
<line x1="680" y1="345" x2="680" y2="352" stroke="#263238" stroke-width="1.5" />
<rect x="80" y="356" width="600" height="10" fill="url(#visBar)" />
<text x="80" y="383" text-anchor="middle" font-size="12" fill="#263238">400</text>
<text x="180" y="383" text-anchor="middle" font-size="12" fill="#263238">450</text>
<text x="280" y="383" text-anchor="middle" font-size="12" fill="#263238">500</text>
<text x="380" y="383" text-anchor="middle" font-size="12" fill="#263238">550</text>
<text x="480" y="383" text-anchor="middle" font-size="12" fill="#263238">600</text>
<text x="580" y="383" text-anchor="middle" font-size="12" fill="#263238">650</text>
<text x="680" y="383" text-anchor="middle" font-size="12" fill="#263238">700</text>
<text x="380" y="402" text-anchor="middle" font-size="13" fill="#263238">Wavelength (nm)</text>
<text transform="rotate(-90 34 200)" x="34" y="200" text-anchor="middle" font-size="13" fill="#263238">Relative magnitude (arbitrary units)</text>
<path d="M80,260 C100,150 120,100 140,100 C165,100 185,230 215,300 C235,322 330,326 400,322 C430,312 445,308 470,312 C500,300 560,170 604,160 C620,165 632,250 650,312 C660,326 670,332 680,334" fill="none" stroke="#1b5e20" stroke-width="3" />
<path d="M80,290 C100,200 125,140 150,125 C185,118 200,180 230,215 C260,235 290,225 330,215 C380,205 430,215 470,200 C520,175 570,125 604,118 C625,125 640,230 660,300 C670,325 676,332 680,334" fill="none" stroke="#e65100" stroke-width="3" stroke-dasharray="8 4" />
<text x="140" y="92" text-anchor="middle" font-size="12" fill="#1b5e20">Absorption (leaf/extract)</text>
<text x="604" y="108" text-anchor="middle" font-size="12" fill="#e65100">Action: broader, filled in</text>
<text x="385" y="198" text-anchor="middle" font-size="12" fill="#e65100">Accessory pigments fill the gap</text>
<line x1="100" y1="440" x2="130" y2="440" stroke="#1b5e20" stroke-width="3" />
<text x="138" y="444" font-size="12" fill="#263238">Absorption spectrum (chlorophyll a alone, solid)</text>
<line x1="100" y1="464" x2="130" y2="464" stroke="#e65100" stroke-width="3" stroke-dasharray="8 4" />
<text x="138" y="468" font-size="12" fill="#263238">Action spectrum (whole organism, dashed)</text>
<text x="400" y="500" text-anchor="middle" font-size="11" fill="#455a64">Schematic only. Real curves depend on species and on how the response is normalized. (svg_diagram)</text>
</svg>

#### In Vitro vs. In Vivo Spectra

- **Solvent spectra** (extracts) have sharp, defined peaks at fixed wavelengths.
- **In vivo spectra** (intact thylakoids, cells, leaves) are broadened and red-shifted, typically by a few to tens of nm, because of pigment–protein interactions, excitonic coupling, and multiple spectral forms of chlorophyll a (for example, "red forms" absorbing beyond 700 nm, prominent in photosystem I).
- Pigment bound in a photosystem can absorb differently from the same pigment extracted into acetone.

### Absorptance of Intact Leaves

Whole leaves are scattering, pigment-containing slabs, so Beer–Lambert does not apply directly. The measured quantities are:

$$\alpha(\lambda) = 1 - R(\lambda) - T(\lambda)$$

where $\alpha$ is leaf absorptance, $R$ is reflectance, and $T$ is transmittance, all measured with an integrating sphere. Representative properties of healthy green leaves:

- Absorptance exceeds about 85–90% in the blue and red regions, and is lower in the green (roughly 70–85%, depending on pigment content).
- Reflectance and transmittance together rise in the green window, which gives the leaf its color.
- In the near-infrared (above ~750 nm), leaves reflect and transmit most light and absorb little.
- The **red edge**, a steep rise in reflectance between about 680 and 750 nm, marks the chlorophyll absorption edge.

**Detour effect and sieve effect:** Scattering lengthens the path of photons inside the leaf, which raises the effective absorption of weakly absorbed wavelengths (detour effect). Chlorophyll packaged in chloroplasts leaves gaps through which some light passes without being absorbed (sieve effect), which flattens the strongest absorption peaks. The net result is that a leaf absorption spectrum is flatter than the spectrum of the same pigments in solution.

### Action Spectra

#### What Is Measured

An action spectrum plots a photosynthetic rate against wavelength at equal photon flux. Common response variables are:

- O₂ evolution (oxygen electrode or polarography),
- CO₂ uptake (infrared gas analysis),
- chlorophyll fluorescence-based electron transport rate,
- reduction of an artificial electron acceptor in isolated chloroplasts (Hill reaction),
- growth or biomass in algae under monochromatic light.

#### Standard Procedure

1. Illuminate the sample with narrow-band light using interference filters or a monochromator.
2. Adjust each wavelength to the same incident photon flux (µmol photons m⁻² s⁻¹), keeping the response in the linear, light-limited range.
3. Measure the response at each wavelength.
4. Correct for differences in absorbed light (if absorbed photons, not incident photons, are the reference).
5. Normalize the response to a reference wavelength and plot against wavelength.

Working at low irradiance matters. In the light-saturated regime, the response no longer depends on photon number, and the action spectrum flattens and loses information.

#### Quantum Yield Spectrum

If the response is expressed per absorbed photon, the plot is the **quantum yield spectrum**:

$$\Phi(\lambda) = \frac{\text{mol O}_2\text{ evolved (or CO}_2\text{ fixed)}}{\text{mol photons absorbed}}$$

The theoretical maximum in linear electron flow is $1/8 = 0.125$ (8 photons per O₂), and measured values for healthy C₃ leaves under non-photorespiratory conditions are close to that. Real values are lower under ambient air because of photorespiration and other losses.

Action spectra can also be expressed per incident photon, per absorbed photon, or per unit energy, and these have different shapes. The labeling on the axis should always state the basis. The McCree curve, discussed below, uses per-incident-photon values.

### Relationship Between Absorption and Action Spectra

#### Where the Curves Agree

The red and blue regions show high values in both curves, because chlorophyll a and b absorb strongly there and pass energy to reaction centers.

#### Where They Differ

| Region | Absorption | Action (per incident photon) | Explanation |
| --- | --- | --- | --- |
| Green (~500–600 nm) | Lower for chlorophyll alone, but accessory pigments absorb | Higher than chlorophyll-only absorption predicts | Carotenoids and phycobilins pass energy to chlorophyll a; leaves absorb a substantial fraction of green light |
| Blue (~400–480 nm) | Very high | Lower than absorption would suggest | Some blue light is absorbed by carotenoids that transfer energy poorly (non-photosynthetic or photoprotective), by flavonoids, and by other screening pigments; energy lost during $S_2 \rightarrow S_1$ relaxation is not recoverable |
| Far red (>685 nm) | Still significant (PSI-associated red forms) | Sharp decline | "Red drop" (see below) |

**Carotenoid transfer efficiency:** Carotenoids transfer excitation to chlorophyll with efficiencies that vary widely (from low values to near 90%, depending on the carotenoid and complex) [approximate]. Carotenoids that serve mostly photoprotective roles contribute little to the action spectrum.

**Screening pigments:** Compounds such as flavonoids and anthocyanins absorb light in leaves but do not transfer excitation to reaction centers. They reduce the apparent efficiency in the regions where they absorb.

### Historical Experiments

| Year | Investigator | Experiment and finding |
| --- | --- | --- |
| 1800s | Early plant physiologists | Observed that green light is less effective than red or blue, but still produces O₂ |
| 1882 | T. W. Engelmann | Placed a filament of the green alga *Spirogyra* (a thread-like alga with a spiral chloroplast) under a prism-generated spectrum with motile, oxygen-seeking bacteria; bacteria accumulated in the blue and red regions, giving a first action spectrum and linking O₂ production to chloroplasts |
| 1883 | Engelmann (continued) | Used algae of different colors (green, brown, red) and found that the effective wavelengths matched the algae's absorbed colors, supporting the idea that accessory pigments contribute |
| 1957 | R. Emerson and colleagues | Found the **red drop**: photosynthetic quantum yield falls sharply at wavelengths beyond ~680 nm in *Chlorella*, even though chlorophyll a still absorbs there |
| 1957 | R. Emerson, R. Chalmers, C. Cederstrand | Found the **enhancement effect**: far-red light (~700 nm) plus shorter-wavelength red light (~650 nm) gave more O₂ than the sum of the two alone; this led to the two-photosystem model |
| 1972 | K. J. McCree | Measured action spectra and quantum yields across 22 crop species; produced the widely used standard curve for PAR |

#### Engelmann's Experiment in Detail

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" font-family="Arial, Helvetica, sans-serif">
<title>Engelmann Experiment Schematic (svg_diagram)</title>
<rect x="0" y="0" width="800" height="320" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b5e20">Engelmann Experiment Schematic (svg_diagram)</text>
<rect x="80" y="60" width="90" height="30" fill="#7e57c2" />
<rect x="170" y="60" width="90" height="30" fill="#1e88e5" />
<rect x="260" y="60" width="90" height="30" fill="#00acc1" />
<rect x="350" y="60" width="90" height="30" fill="#7cb342" />
<rect x="440" y="60" width="90" height="30" fill="#fdd835" />
<rect x="530" y="60" width="90" height="30" fill="#fb8c00" />
<rect x="620" y="60" width="90" height="30" fill="#e53935" />
<text x="125" y="108" text-anchor="middle" font-size="11" fill="#263238">violet</text>
<text x="215" y="108" text-anchor="middle" font-size="11" fill="#263238">blue</text>
<text x="305" y="108" text-anchor="middle" font-size="11" fill="#263238">cyan</text>
<text x="395" y="108" text-anchor="middle" font-size="11" fill="#263238">green</text>
<text x="485" y="108" text-anchor="middle" font-size="11" fill="#263238">yellow</text>
<text x="575" y="108" text-anchor="middle" font-size="11" fill="#263238">orange</text>
<text x="665" y="108" text-anchor="middle" font-size="11" fill="#263238">red</text>
<path d="M80,170 C150,170 200,170 260,170 C330,170 380,170 440,170 C500,170 560,170 620,170 C660,170 690,170 710,170" fill="none" stroke="#2e7d32" stroke-width="10" stroke-linecap="round" />
<text x="400" y="200" text-anchor="middle" font-size="12" fill="#263238">Algal filament under the spectrum</text>
<circle cx="130" cy="150" r="3" fill="#c62828" /><circle cx="145" cy="190" r="3" fill="#c62828" /><circle cx="118" cy="188" r="3" fill="#c62828" /><circle cx="160" cy="152" r="3" fill="#c62828" />
<circle cx="205" cy="150" r="3" fill="#c62828" /><circle cx="222" cy="190" r="3" fill="#c62828" /><circle cx="196" cy="188" r="3" fill="#c62828" /><circle cx="235" cy="152" r="3" fill="#c62828" />
<circle cx="400" cy="150" r="3" fill="#c62828" /><circle cx="415" cy="190" r="3" fill="#c62828" />
<circle cx="640" cy="150" r="3" fill="#c62828" /><circle cx="660" cy="190" r="3" fill="#c62828" /><circle cx="630" cy="188" r="3" fill="#c62828" /><circle cx="680" cy="152" r="3" fill="#c62828" /><circle cx="650" cy="150" r="3" fill="#c62828" />
<text x="170" y="240" text-anchor="middle" font-size="12" fill="#c62828">Many bacteria (blue peak)</text>
<text x="400" y="240" text-anchor="middle" font-size="12" fill="#c62828">Few bacteria (green)</text>
<text x="650" y="240" text-anchor="middle" font-size="12" fill="#c62828">Many bacteria (red peak)</text>
<circle cx="90" cy="285" r="4" fill="#c62828" />
<text x="102" y="289" font-size="12" fill="#263238">Motile, aerotactic bacteria cluster where O₂ is produced fastest</text>
<text x="400" y="311" text-anchor="middle" font-size="11" fill="#455a64">Schematic only, not to scale. (svg_diagram)</text>
</svg>

**Method summary:**

- A light microscope's field was crossed by a prism-split spectrum, so that different filament segments received different colors.
- Aerotactic (oxygen-seeking) bacteria were used as a living O₂ sensor.
- Bacteria accumulated most densely around the segments illuminated with blue and red light.

**Why it worked:** Local O₂ evolution was highest where chlorophyll absorption was highest, and the bacteria move up the O₂ gradient. The experiment also showed that O₂ is produced in the chloroplasts (bacteria clustered at the spiral-shaped chloroplast).

**Limitations:** The prism spectrum was not equalized for photon flux, and the resolution was low. The experiment gave a qualitative picture and not a precise action spectrum.

### The Red Drop and Emerson Enhancement Effect

#### Red Drop

Quantum yield for O₂ evolution stays high through the red region up to about 680 nm and then falls steeply, even though chlorophyll a (including long-wavelength forms) still absorbs light at longer wavelengths. The drop shows that light absorbed by these long-wavelength forms is not fully effective for photochemistry alone. Photosystem II (PSII) needs shorter wavelengths than photosystem I (PSI) can use on its own, and the long-wavelength chlorophylls mostly serve PSI.

#### Enhancement Effect

- When far-red light (≥ ~700 nm) and shorter-wavelength light (~650 nm) were applied together, the combined rate of photosynthesis exceeded the sum of the rates under each wavelength alone.
- The interpretation was that two light reactions operate in series, and that one is driven by far-red light and the other requires shorter wavelengths. Both must be excited to balance electron flow through the linear chain.

This result led to the **Hill–Bendall Z-scheme** of two photosystems, PSII and PSI, working in series. Enhancement is a standard check for balanced excitation of the two photosystems.

```mermaid
flowchart LR
    FR["Far-red light, ~700-720 nm"] --> PSI["Excites mainly PSI"]
    R["Shorter red light, ~650 nm"] --> BOTH["Excites PSII and PSI"]
    PSI --> LIM["PSII under-excited: rate low"]
    BOTH --> LIM2["Balanced differently: rate moderate"]
    FR --> COMB["Both lights together"]
    R --> COMB
    COMB --> ENH["Rate greater than the sum of each alone: enhancement effect"]
```

### The McCree Curve

K. J. McCree's 1972 measurements established the **relative quantum yield** (per absorbed photon) and **relative photosynthetic response per incident photon** of leaves of many crop species across 350 to 750 nm.

Key features of the standard curve:

- The per-absorbed-photon quantum yield is highest in the red-orange region (roughly 600 to 650 nm) and lower in the blue and green. Photons absorbed by carotenoids and flavonoids or lost in $S_2 \rightarrow S_1$ relaxation do not translate into photochemistry as efficiently.
- The per-incident-photon response shows two broad maxima in the red (around 620 to 650 nm) and a lower, broad shoulder in the blue (around 430 to 460 nm), with a dip in the green.
- Red photons are more effective than green or blue photons per photon, and a sharp decline occurs beyond ~680 nm (the red drop).
- The **yield photon flux (YPF)** weights photon flux by the McCree curve and is considered a more accurate metric of photosynthetic effectiveness than unweighted PAR in many conditions. It is used in horticultural lighting design.

Because the curve was derived for single-wavelength light at low irradiance on a limited set of crop species, it does not fully describe the effect of broad-spectrum light, high irradiance, or different species. Later work with leaf-level and canopy-level measurements shows that green light can drive photosynthesis efficiently deeper in a leaf or canopy, where red and blue are depleted.

### Spectra for Organisms with Accessory Pigments

| Organism | Dominant accessory pigments | Action spectrum feature |
| --- | --- | --- |
| Green plants and green algae | Chlorophyll b, carotenoids | Peaks in red and blue; modest green activity |
| Brown algae and diatoms | Fucoxanthin, chlorophyll c | Strong activity in blue-green (about 450 to 550 nm) |
| Red algae | Phycoerythrin, phycocyanin | Strong activity in the green-yellow region (about 500 to 600 nm), allowing photosynthesis at depth |
| Cyanobacteria | Phycocyanin, phycoerythrin, allophycocyanin | Activity peaks in orange and red from phycocyanin, and in some strains in green |
| Purple bacteria (anoxygenic) | Bacteriochlorophylls, carotenoids | Activity in near-infrared (roughly 800 to 1000 nm) |

A key ecological consequence is **chromatic adaptation**. Water absorbs red light within the first few meters, so blue-green light dominates at depth. Red algae at greater depth use phycoerythrin, which absorbs in the green region available there. This relationship was historically proposed as an explanation for vertical zonation of algae (Engelmann's "theory of complementary chromatic adaptation"). Later observations showed that the relationship between depth and pigment type is less strict than the original idea suggested, and other factors also matter [Unverified as a complete explanation].

### Measurement Methods

| Method | What it measures | Notes |
| --- | --- | --- |
| UV–Vis spectrophotometry | Absorbance of extracts and cell suspensions | Use matched cuvettes and a solvent blank; scattering needs correction for suspensions |
| Integrating-sphere spectroscopy | Leaf reflectance, transmittance, and absorptance | Handles scattering samples |
| Derivative and Gaussian deconvolution | Resolves overlapping spectral forms | Used for in vivo chlorophyll spectra |
| 77 K absorption and fluorescence | Sharper bands at low temperature, separating PSII and PSI emission | Emission near 685 and 695 nm (PSII) and 720 to 735 nm (PSI) |
| Oxygen electrode (Clark-type) or optode | O₂ evolution vs. wavelength | Standard action-spectrum readout |
| Infrared gas analysis | CO₂ uptake and H₂O exchange | Whole-leaf action spectra |
| Pulse-amplitude modulated (PAM) fluorescence | PSII quantum efficiency and electron transport rate | Rapid, non-invasive scans |
| Photoacoustic or photothermal spectroscopy | Heat released after absorption | Complements fluorescence and O₂ measurements |
| Excitation spectra | Fluorescence vs. excitation wavelength | Shows which absorbing pigments transfer energy to chlorophyll a |

**Equipment notes:** Narrow-band excitation (LEDs with known spectra, interference filters, or monochromators) must be calibrated for photon flux (quantum sensor), not irradiance in W m⁻². Stray light, filter bandwidth, and sample scattering all affect measurements and are common sources of error.

### Worked Quantitative Examples

#### Example 1: Absorptance from Absorbance

An extract has $A = 0.30$ at 662 nm and $A = 0.05$ at 550 nm (1 cm path). The fraction absorbed is $\alpha = 1 - 10^{-A}$.

#### Example 2: Computing and Comparing Spectra

The model below uses idealized Gaussian band shapes for chlorophyll a, chlorophyll b, and carotenoids (assumed parameters, not measured data), builds a synthetic absorption spectrum, then builds an action spectrum in which carotenoids transfer energy with a lower efficiency. It reports the wavelength of the maximum, the relative height in the green region, and the correlation between the two curves.

**Example**

```python
import numpy as np

wl = np.arange(400, 701, 1.0)

def gauss(center, width, height):
    return height * np.exp(-0.5 * ((wl - center) / width) ** 2)

# Idealized band parameters (assumed, for illustration only)
chl_a = gauss(430, 14, 1.00) + gauss(662, 11, 0.85)
chl_b = gauss(453, 13, 0.55) + gauss(642, 11, 0.40)
car   = gauss(425, 11, 0.45) + gauss(450, 11, 0.55) + gauss(480, 12, 0.45)

absorption = chl_a + chl_b + car

# Assumed energy-transfer efficiencies to chlorophyll a (illustrative)
eta_a, eta_b, eta_c = 1.00, 0.95, 0.60
action = eta_a * chl_a + eta_b * chl_b + eta_c * car

def norm(x):
    return x / x.max()

abs_n, act_n = norm(absorption), norm(action)

def at(spec, lam):
    return spec[int(lam - 400)]

green = (wl >= 520) & (wl <= 580)
print(f"Absorption maximum:        {wl[abs_n.argmax()]:.0f} nm")
print(f"Action maximum:            {wl[act_n.argmax()]:.0f} nm")
print(f"Mean green (520-580) abs:  {abs_n[green].mean():.3f}")
print(f"Mean green (520-580) act:  {act_n[green].mean():.3f}")
print(f"Blue 450 nm  abs / act:    {at(abs_n,450):.3f} / {at(act_n,450):.3f}")
print(f"Red 662 nm   abs / act:    {at(abs_n,662):.3f} / {at(act_n,662):.3f}")
print(f"Correlation (abs vs act):  {np.corrcoef(abs_n, act_n)[0,1]:.4f}")

# Absorptance from absorbance (Beer-Lambert)
for A in (0.05, 0.30, 1.0, 2.0):
    print(f"A = {A:4.2f} -> fraction absorbed = {1 - 10**-A:.3f}")
```

**Output**

The model prints the following when run (values rounded):

```text
Absorption maximum:        430 nm
Action maximum:            430 nm
Mean green (520-580) abs:  0.006
Mean green (520-580) act:  0.006
Blue 450 nm  abs / act:    0.790 / 0.776
Red 662 nm   abs / act:    0.499 / 0.527
Correlation (abs vs act):  0.9999
A = 0.05 -> fraction absorbed = 0.109
A = 0.30 -> fraction absorbed = 0.499
A = 1.00 -> fraction absorbed = 0.900
A = 2.00 -> fraction absorbed = 0.990
```

**Interpretation:** In this simplified model, the action spectrum follows the absorption spectrum very closely, with the largest differences in the blue-green region where carotenoids contribute and transfer imperfectly. The model does not include phycobilins or fucoxanthin, which would add absorption in the green window, nor in vivo band broadening, scattering, or the red drop, so it understates how much the real curves differ. The values depend on the assumed band parameters and transfer efficiencies and should not be treated as measurements.

#### Example 3: Photon Counting vs. Energy

At equal photon flux, a 430 nm photon carries more energy than a 680 nm photon. Photosynthesis counts photons, so for equal *energy* flux the red light delivers more photons.

$$\frac{N_{680}}{N_{430}} = \frac{\lambda_{680}}{\lambda_{430}} = \frac{680}{430} \approx 1.58$$

This is the reason action spectra must state whether the light was equalized in photons or in energy, and why photon flux density is the standard unit for photosynthetic light.

### Practical Laboratory Experiment: Absorption Spectrum of a Leaf Extract

**Materials:** fresh spinach leaves, 80% acetone or 95% ethanol, mortar and pestle, a pinch of quartz sand and calcium carbonate (CaCO₃, to neutralize acids), filter paper or centrifuge, spectrophotometer, matched cuvettes (1 cm), solvent blank.

**Procedure:**

1. Grind about 0.5 g of fresh leaf with the solvent, sand, and a small amount of CaCO₃ in dim light.
2. Filter or centrifuge to clear the extract, and dilute it so that the highest absorbance is below about 1.5.
3. Blank the instrument with the solvent.
4. Record absorbance from 400 to 750 nm in 5 or 10 nm steps.
5. Plot absorbance against wavelength.

**Expected result (representative):** Peaks near 430 and 662 nm (chlorophyll a), shoulders near 453 and 642 nm (chlorophyll b), a broad carotenoid contribution between about 420 and 500 nm, and low absorbance between about 500 and 600 nm.

**Interpretation:** The pattern accounts for why the extract looks green.

**Note:** Organic solvents are flammable and should be handled in a ventilated area. Acid exposure converts chlorophyll to pheophytin, which shifts the spectrum.

### Practical Laboratory Experiment: Action Spectrum with Colored Light

**Materials:** a leaf-disc or aquatic plant (for example, *Elodea*) setup, colored filters or narrow-band LEDs (blue, green, red, far-red) with calibrated photon flux, a gas-exchange or O₂ measurement system, a heat filter or water bath (to prevent temperature artifacts).

**Procedure:**

1. Place the sample under each color at equal photon flux in the light-limited range.
2. Measure the rate of O₂ release (or CO₂ uptake) at each color after a stable response is reached.
3. Include a dark control to measure respiration, and calculate gross rates by adding respiration to net rates.
4. Plot rate against wavelength.

**Illustrative (hypothetical) results at equal photon flux:**

| Light | Relative net O₂ rate |
| --- | --- |
| Blue (~450 nm) | 0.80 |
| Green (~530 nm) | 0.55 |
| Red (~650 nm) | 1.00 |
| Far-red (~720 nm) | 0.08 |

**Interpretation:** Red light gives the highest rate, followed by blue. Green still supports photosynthesis at a meaningful fraction of the maximum, and far-red alone gives little, consistent with the red drop. Differences in leaf absorptance between colors should be corrected if the rate is expressed per absorbed photon.

### Sources of Error and Artifacts

- **Unequal photon flux:** Failing to equalize photons across wavelengths distorts the shape of the spectrum.
- **Light saturation:** At high irradiance, the response no longer depends on wavelength in a simple way.
- **Scattering:** Suspensions and leaves scatter light, so apparent absorbance includes losses that are not absorption.
- **Sieve and flattening effects:** Packaged pigments give lower peaks than the same pigment in solution.
- **Pigment degradation:** Light, heat, acid, and time convert chlorophyll to pheophytin and shift peaks.
- **Solvent shifts:** The same pigment peaks at different wavelengths in different solvents.
- **Temperature and heat from lamps:** Heat changes enzyme rates and confounds the action spectrum.
- **Screening pigments:** Non-photosynthetic absorbers reduce the apparent efficiency of the wavelengths they absorb.
- **Chromatic transients:** Preadaptation to one color changes the state of the photosystems, so the order of measurements can matter.

### Applications

- **Plant lighting:** Light-emitting diode (LED) systems are tuned using action spectra and McCree-type weighting. Combined red and blue light is efficient, and adding green or white light improves canopy light penetration and plant morphology in many species [outcomes vary with species and conditions].
- **Remote sensing:** Chlorophyll absorption in the red and strong near-infrared reflectance give indices such as the normalized difference vegetation index (NDVI).
- **Oceanography:** Pigment-specific absorption and fluorescence help estimate phytoplankton community composition and productivity.
- **Photobiology beyond photosynthesis:** Action spectra identify photoreceptors, for example phytochromes (red and far-red) and cryptochromes and phototropins (blue). The same logic applies: the action spectrum of a response should match the absorption spectrum of the receptor pigment.
- **Photodynamic therapy and photoprotection:** Action spectra of damage (for example, UV-induced) guide the design of protective measures.

### Common Misconceptions

- **"The absorption and action spectra are the same."** They are similar but not identical. Differences come from accessory pigment transfer efficiency, screening pigments, and the red drop.
- **"Plants do not use green light."** Green light is absorbed in appreciable amounts and drives photosynthesis, especially deeper in leaves and canopies.
- **"Chlorophyll absorption peaks are fixed."** Peaks depend on solvent, binding to protein, and pigment–pigment interactions.
- **"Engelmann measured a quantitative action spectrum."** His experiment was qualitative but established the key relationship between absorbed wavelengths and O₂ evolution.
- **"The Beer–Lambert law applies directly to leaves."** Scattering and pigment packaging break the assumptions of the law.
- **"Action spectra should be measured at any irradiance."** They require light-limited conditions so that response is proportional to photon flux.
- **"Equal energy means equal photosynthetic effect."** Photosynthesis responds to photon number, so equal-energy comparisons favor longer wavelengths.

**Key Points**

- An absorption spectrum shows how much light a pigment or tissue absorbs at each wavelength, and an action spectrum shows how effective each wavelength is at driving photosynthesis.
- Absorption follows Beer–Lambert behavior in dilute solutions ($A = \varepsilon c l$), while leaves require integrating-sphere measurement of reflectance and transmittance because of scattering and pigment packaging.
- Chlorophylls absorb mainly in the blue and red, carotenoids in the blue-green, and phycobilins in the green to orange region.
- The action spectrum is broader than the chlorophyll a absorption spectrum because accessory pigments transfer excitation to chlorophyll a.
- Engelmann's 1882 experiment with *Spirogyra* and aerotactic bacteria first connected wavelengths absorbed to O₂ evolution.
- Emerson's red drop and enhancement effect revealed two cooperating photosystems.
- McCree's curve gives per-photon effectiveness of wavelengths in crop leaves and underlies the yield photon flux concept.
- Accurate action spectra require equal photon flux, light-limited conditions, and careful correction for absorptance and artifacts.

**Conclusion**

Absorption and action spectra together link the physical properties of pigments to the biological efficiency of photosynthesis. The absorption spectrum shows what the pigments can capture. The action spectrum shows what the whole system can use. The gaps between them reveal the roles of accessory pigments, the limits imposed by the two photosystems, and the contribution of screening and non-photosynthetic pigments. These ideas support experimental design, interpretation of light-use efficiency, plant lighting, and ecological questions about how organisms use the light available to them.

**Related Topics**

- Photosynthetic pigments (chlorophylls, carotenoids, phycobilins)
- Light-harvesting complexes and excitation energy transfer
- Z-scheme and the two photosystems
- Quantum yield and quantum requirement of photosynthesis
- Chlorophyll fluorescence and PAM fluorometry
- Photoreceptors (phytochrome, cryptochrome, phototropin) and their action spectra
- Leaf optical properties and radiative transfer
- Chromatic adaptation and underwater light
- Far-red light photosynthesis and extended-PAR research
- Remote sensing of vegetation (NDVI and red edge)
- LED lighting for horticulture