## Spectrophotometry


### Definition and Scope

Spectrophotometry is an analytical technique that measures the amount of light absorbed or transmitted by a sample as a function of wavelength, enabling quantification of substances in solution based on their characteristic light-absorbing properties. It is among the most widely used quantitative techniques in biological laboratories, supporting applications from nucleic acid quantification to enzyme kinetics to microbial growth monitoring.

**Key Points**

- Spectrophotometry relies on the principle that molecules absorb light at characteristic wavelengths determined by their electronic structure
- The technique is fundamentally quantitative: absorbance is mathematically related to concentration via the Beer-Lambert Law
- Common biological applications include DNA/RNA/protein quantification, bacterial growth curve monitoring (optical density), and enzyme assay kinetics

### The Beer-Lambert Law

**Core Equation**

The Beer-Lambert Law describes the linear relationship between absorbance and the concentration of an absorbing species:

$$A = \varepsilon \cdot c \cdot l$$

where $A$ is absorbance (unitless), $\varepsilon$ is the molar extinction coefficient (or molar absorptivity, in L·mol⁻¹·cm⁻¹), $c$ is the molar concentration of the absorbing species, and $l$ is the path length of light through the sample (typically 1 cm in a standard cuvette).

**Derivation from Transmittance**

Absorbance is related to transmittance ($T$, the fraction of incident light passing through the sample) by:

$$A = -\log_{10}(T) = \log_{10}\left(\frac{I_0}{I}\right)$$

where $I_0$ is the intensity of incident light and $I$ is the intensity of transmitted light.

**Key Points**

- The Beer-Lambert Law assumes a linear relationship between absorbance and concentration, which holds accurately only within a defined linear range (typically absorbance values below approximately 1.0–2.0, depending on the instrument)
- At high concentrations, deviations from linearity commonly occur due to factors such as stray light, molecular interactions between absorbing species, or detector saturation
- [Inference] When absorbance readings fall outside the instrument's validated linear range, diluting the sample and re-measuring is the standard corrective practice, since extrapolating concentration from non-linear-range readings introduces systematic error

### Illustration: Spectrophotometer Optical Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" font-family="sans-serif">
<text x="350" y="28" text-anchor="middle" font-size="18" font-weight="bold">Spectrophotometer Light Path (svg_diagram)</text>
<rect x="20" y="100" width="60" height="40" fill="#eef6ff" stroke="#4a90d9" stroke-width="2" />
<text x="50" y="125" text-anchor="middle" font-size="10">Light Source</text>
<rect x="120" y="100" width="70" height="40" fill="#dcefdc" stroke="#4caf7d" stroke-width="2" />
<text x="155" y="120" text-anchor="middle" font-size="9">Monochromator</text>
<text x="155" y="132" text-anchor="middle" font-size="9">(wavelength select)</text>
<rect x="240" y="100" width="60" height="40" fill="#fff3d6" stroke="#e0a800" stroke-width="2" />
<text x="270" y="125" text-anchor="middle" font-size="10">Sample</text>
<text x="270" y="137" text-anchor="middle" font-size="9">(cuvette)</text>
<rect x="360" y="100" width="60" height="40" fill="#ffe0e0" stroke="#d9534f" stroke-width="2" />
<text x="390" y="125" text-anchor="middle" font-size="10">Detector</text>
<rect x="480" y="100" width="80" height="40" fill="#f0e6fa" stroke="#8e5fb5" stroke-width="2" />
<text x="520" y="125" text-anchor="middle" font-size="10">Readout / A vs λ</text>
<line x1="80" y1="120" x2="120" y2="120" stroke="#333" marker-end="url(#a4)" />
<line x1="190" y1="120" x2="240" y2="120" stroke="#333" marker-end="url(#a4)" />
<line x1="300" y1="120" x2="360" y2="120" stroke="#333" marker-end="url(#a4)" />
<line x1="420" y1="120" x2="480" y2="120" stroke="#333" marker-end="url(#a4)" />
<text x="50" y="170" text-anchor="middle" font-size="9">I₀</text>
<text x="390" y="170" text-anchor="middle" font-size="9">I (transmitted)</text>
</svg>

### Instrument Components

| Component | Function |
| --- | --- |
| Light source | Generates broad-spectrum light (tungsten-halogen for visible range, deuterium lamp for UV range) |
| Monochromator | Isolates a narrow band of wavelengths (via diffraction grating or prism) for measurement |
| Sample compartment / cuvette | Holds the sample; cuvette material must be transparent at the measurement wavelength (quartz for UV, plastic/glass acceptable for visible range) |
| Detector (photodiode/PMT) | Converts transmitted light intensity into an electrical signal |
| Reference blank | A cuvette containing solvent/buffer without analyte, used to zero the instrument and correct for solvent/cuvette absorbance |

### Constructing a Standard Curve

**Procedure**

1. Prepare a dilution series of known standard concentrations spanning the expected range of unknown samples
2. Measure absorbance of each standard at the appropriate wavelength, using a solvent blank to zero the instrument
3. Plot absorbance (y-axis) against known concentration (x-axis)
4. Fit a linear regression line within the region where the Beer-Lambert relationship holds; obtain the equation in the form $A = m \cdot c + b$
5. Measure absorbance of unknown samples and back-calculate concentration using the fitted equation: $c = \frac{A - b}{m}$

**Worked Example**

**Example**

A standard curve for a protein assay yields the regression equation $A_{595} = 0.045c + 0.02$ (where $c$ is protein concentration in µg/mL). An unknown sample gives $A_{595} = 0.320$:

$$c = \frac{0.320 - 0.02}{0.045} = \frac{0.300}{0.045} \approx 6.67\ \mu\text{g/mL}$$

If the sample had been diluted (e.g., 1:5) prior to measurement, the calculated concentration must be multiplied by the dilution factor to obtain the original sample concentration: $6.67 \times 5 = 33.35\ \mu\text{g/mL}$.

### Biological Applications

**Nucleic Acid Quantification**

DNA and RNA absorb UV light maximally at 260 nm due to the aromatic ring structures of nucleotide bases. Concentration is commonly estimated using standard conversion factors: an $A_{260}$ of 1.0 corresponds approximately to 50 µg/mL for double-stranded DNA, or approximately 40 µg/mL for single-stranded RNA, under standard measurement conditions.

**Purity Assessment via Absorbance Ratios**

- **A260/A280 ratio**: assesses protein contamination in nucleic acid preparations; pure DNA is generally expected around 1.8, pure RNA around 2.0, with lower ratios suggesting protein or phenol contamination
- **A260/A230 ratio**: assesses contamination by other organic compounds (e.g., residual phenol, guanidine salts from extraction reagents); values substantially below approximately 2.0 suggest contamination

[Inference] These ratio benchmarks are widely used heuristics rather than strict pass/fail thresholds; a ratio outside the typical range is generally interpreted as a signal warranting further sample quality investigation rather than an automatic indication of unusable sample.

**Protein Quantification**

- **Direct UV absorbance (A280)**: relies on absorbance by aromatic amino acid residues (tryptophan, tyrosine, and to a lesser extent phenylalanine); fast and reagent-free, but accuracy depends on the specific aromatic amino acid content of the protein
- **Colorimetric assays (Bradford, BCA, Lowry)**: use a dye or chemical reaction that produces a colored product proportional to protein concentration, measured at a specific visible-range wavelength (e.g., Bradford assay measured at 595 nm); generally more consistent across proteins of varying composition than direct A280 measurement

**Bacterial Growth Monitoring (Optical Density)**

Optical density at 600 nm ($OD_{600}$) is commonly used as a proxy for bacterial cell density in liquid culture, based on light scattering by cells rather than true absorbance. $OD_{600}$ correlates with cell density within a limited linear range; at high cell densities, multiple scattering events cause the relationship to become non-linear, requiring sample dilution for accurate quantification.

### Illustration: Spectrophotometric Workflow for Sample Quantification

```mermaid
flowchart TD
    A[Prepare solvent blank] --> B[Zero instrument with blank]
    B --> C[Prepare dilution series of known standards]
    C --> D[Measure absorbance of standards]
    D --> E[Construct standard curve via linear regression]
    E --> F[Measure absorbance of unknown sample]
    F --> G{Absorbance within linear range?}
    G -->|No| H[Dilute sample and re-measure]
    H --> F
    G -->|Yes| I[Back-calculate concentration using standard curve equation]
    I --> J[Apply dilution factor if sample was diluted]
```

### Common Sources of Error

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Incorrect blanking | Systematic offset in all absorbance readings | Re-blank with matched solvent/buffer before each measurement session |
| Cuvette scratches/fingerprints | Light scattering, inflated absorbance | Handle cuvettes by frosted sides only; inspect for damage |
| Air bubbles in sample | Light scattering artifact | Gently tap or centrifuge sample before measurement |
| Wavelength calibration drift | Systematic measurement error across all readings | Periodic calibration verification using certified reference standards |
| Turbidity in non-clarified samples | Scattering misread as absorbance | Centrifuge or filter sample prior to measurement when clarity is required |

### Related Topics

- Beer-Lambert Law derivation and limitations at high concentration
- Nucleic acid purity assessment via A260/A280 and A260/A230 ratios
- Protein quantification assay comparison (Bradford, BCA, Lowry, A280)
- Bacterial growth curve analysis and optical density monitoring
- Enzyme kinetics assays using spectrophotometric endpoint/kinetic readings
- Fluorescence spectroscopy as a complementary/alternative quantification method
- Standard curve regression and back-calculation methodology