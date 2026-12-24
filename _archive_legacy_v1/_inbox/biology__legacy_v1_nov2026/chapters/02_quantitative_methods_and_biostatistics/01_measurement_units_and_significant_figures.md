## Measurement, Units and Significant Figures


### Overview

Quantitative biology rests on numbers that carry three things: a **unit**, a **measurement method**, and an honest statement of **how well the value is known**. A concentration of "0.1" means nothing without a unit. A cell count of 4.50×10⁶ cells/mL claims more knowledge than a count of 4.5×10⁶ cells/mL, and that claim must be justified by the method used.

This reference covers:

- The vocabulary of measurement (accuracy, precision, resolution, error, uncertainty)
- The International System of Units (SI), prefixes, accepted non-SI units, and units specific to biology
- Unit conversion and dimensional analysis
- Instruments commonly used in biology laboratories and how to read them
- Uncertainty, its propagation, and counting statistics
- Significant figures: identification, rounding, arithmetic, logarithms, and their relation to uncertainty
- Worked biological calculations and Python helpers
- Reporting standards, common pitfalls, and misconceptions

### Foundational Concepts

| Term | Working definition |
| --- | --- |
| **Measurand** | The specific quantity being measured, such as the mass concentration of protein in a lysate. |
| **Quantity** | A measurable property (length, mass, amount of substance). |
| **Unit** | An agreed reference amount of a quantity used to express its magnitude. |
| **Measurement result** | A numerical value, a unit, and an associated uncertainty. |
| **Accuracy (trueness)** | Closeness of a measured value (or the mean of many) to the true or accepted reference value. |
| **Precision** | Closeness of repeated measurements to each other, regardless of the true value. |
| **Resolution** | The smallest change in the measurand an instrument can display or distinguish. |
| **Uncertainty** | A parameter describing the range of values that can reasonably be attributed to the measurand. |
| **Error** | The difference between a measured value and the true value, which is usually unknown. |
| **Systematic error (bias)** | A consistent offset in one direction, such as an uncalibrated balance reading 0.2% high. |
| **Random error** | Unpredictable scatter between repeated measurements. |
| **Calibration** | Comparing an instrument against a reference standard to determine and correct its bias. |
| **Significant figures** | The digits in a number that carry meaningful information: all certain digits plus the first uncertain digit. |
| **Exact number** | A number with no uncertainty, such as a count of discrete objects or a defined conversion factor. |
| **Dimensional analysis** | Tracking units through a calculation to check and perform conversions. |

### Types of Quantities and Measurement Scales

#### Discrete and Continuous Quantities

- **Discrete (count) data** take integer values: number of colonies, number of mitochondria per cell.
- **Continuous data** can take any value in a range, limited only by instrument resolution: mass, length, absorbance, temperature.

#### Scales of Measurement

| Scale | Property | Biological example | Meaningful operations |
| --- | --- | --- | --- |
| **Nominal** | Categories without order | Blood group, genotype, species | Counting, mode |
| **Ordinal** | Ordered categories, unequal or unknown spacing | Tumor stage, pain score, Apgar score | Ranking, median |
| **Interval** | Equal spacing, arbitrary zero | Temperature in °C, calendar date | Differences, mean |
| **Ratio** | Equal spacing, true zero | Mass, concentration, enzyme activity, temperature in K | Differences, ratios, mean |

A statement such as "twice as hot" is meaningful for kelvin but not for degrees Celsius, because 0 °C is an arbitrary zero. Fold changes and percentages require a ratio scale.

### The International System of Units (SI)

SI is the modern metric system and the standard for scientific communication. Since the 2019 revision, all seven base units are defined by fixing the numerical values of defined constants, which are exact numbers.

#### Base Units

| Quantity | Unit | Symbol | Defining constant | Biological use |
| --- | --- | --- | --- | --- |
| Time | second | s | Cs-133 hyperfine frequency, 9 192 631 770 Hz | Doubling time, kinetics |
| Length | metre | m | Speed of light, $c = 299\,792\,458$ m/s | Cell size (µm), genome length |
| Mass | kilogram | kg | Planck constant, $h = 6.62607015\times10^{-34}$ J·s | Tissue and body mass |
| Electric current | ampere | A | Elementary charge, $e = 1.602176634\times10^{-19}$ C | Patch-clamp currents (pA) |
| Thermodynamic temperature | kelvin | K | Boltzmann constant, $k = 1.380649\times10^{-23}$ J/K | Thermodynamics of folding and binding |
| Amount of substance | mole | mol | Avogadro constant, $N_A = 6.02214076\times10^{23}$ mol⁻¹ | Metabolites, reagents |
| Luminous intensity | candela | cd | Luminous efficacy of 540 THz radiation, 683 lm/W | Photobiology |

The kilogram is the only base unit whose name contains a prefix. Prefixes are applied to the gram (mg, µg, ng).

#### Common Derived Units

| Quantity | Unit | Symbol | Base-unit form | Biological example |
| --- | --- | --- | --- | --- |
| Frequency | hertz | Hz | s⁻¹ | A heart rate of 72 beats/min is 1.2 Hz |
| Force | newton | N | kg·m·s⁻² | Motor protein forces (pN) |
| Pressure | pascal | Pa | kg·m⁻¹·s⁻² | Blood pressure, osmotic pressure |
| Energy | joule | J | kg·m²·s⁻² | Free energy change of ATP hydrolysis (kJ/mol) |
| Power | watt | W | J/s | Metabolic rate |
| Electric charge | coulomb | C | A·s | Ion fluxes |
| Electric potential | volt | V | W/A | Membrane potential (mV) |
| Catalytic activity | katal | kat | mol·s⁻¹ | Enzyme activity |
| Radioactivity | becquerel | Bq | s⁻¹ | Radiolabel activity |
| Absorbed dose | gray | Gy | J/kg | Radiation biology |
| Dose equivalent | sievert | Sv | J/kg | Radiation protection |

#### Accepted Non-SI Units

| Unit | Symbol | Relation | Note |
| --- | --- | --- | --- |
| Litre | L | $1\ \text{L} = 1\ \text{dm}^3 = 10^{-3}\ \text{m}^3$ | Standard volume unit in biology |
| Minute, hour, day | min, h, d | 60 s, 3600 s, 86 400 s | Time |
| Degree Celsius | °C | $T/\text{K} = T/{^\circ\text{C}} + 273.15$ | Interval scale |
| Dalton (unified atomic mass unit) | Da | $\approx 1.66054\times10^{-27}$ kg | Molecular mass, usually as kDa |
| Molar | M | $1\ \text{M} = 1\ \text{mol/L}$ | Concentration |
| Millimetre of mercury | mmHg | $\approx 133.322$ Pa | Blood pressure |
| Standard atmosphere | atm | $= 101\,325$ Pa (exact) | Gas pressure |
| Calorie (thermochemical) | cal | $= 4.184$ J (exact) | Food energy is expressed in kilocalories (kcal), written "Calories" on labels |
| Ångström | Å | $= 0.1$ nm | Structural biology |

#### SI Prefixes

| Prefix | Symbol | Factor | Common biological use |
| --- | --- | --- | --- |
| tera | T | $10^{12}$ | Sequencing data (TB) |
| giga | G | $10^{9}$ | Genome size (Gb) |
| mega | M | $10^{6}$ | Megabase (Mb), MDa |
| kilo | k | $10^{3}$ | kDa, kb, kg |
| (none) |  | $10^{0}$ |  |
| deci | d | $10^{-1}$ | dL |
| centi | c | $10^{-2}$ | cm |
| milli | m | $10^{-3}$ | mL, mM, mg |
| micro | µ | $10^{-6}$ | µL, µM, µm, µg |
| nano | n | $10^{-9}$ | nM, ng, nm |
| pico | p | $10^{-12}$ | pg, pmol, pM |
| femto | f | $10^{-15}$ | fL, fmol |
| atto | a | $10^{-18}$ | amol |

Four additional prefixes (ronna, quetta, ronto, quecto) were adopted in 2022 for factors of $10^{\pm27}$ and $10^{\pm30}$ and are rarely used in biology.

**Prefix hazards**

- **M versus m:** "Mb" is a megabase and "mb" is not standard. "mM" is millimolar and "Mm" would be megametre.
- **µ versus m:** Writing "mg" for "µg" produces a thousandfold error. Handwritten µ is easily misread, so clinical settings often use "mcg" for microgram.
- **Avoid "cc":** Use mL, since "cc" is easily misread.
- **Use consistent units** within a table or equation.

#### SI Style Rules

| Rule | Correct | Incorrect |
| --- | --- | --- |
| Space between number and unit | 5 mg | 5mg |
| Unit symbols are not pluralized | 5 kg | 5 kgs |
| Unit symbols are upright, not italic | 20 µL | *20 µL* |
| Symbols derived from a person's name are capitalized | Pa, N, Hz | pa, n, hz |
| Litre may be written L or l, and L is preferred | 2 L | 2 l |
| Space before °C | 37 °C | 37° C |
| Compound units use a single solidus or negative exponents | mg/mL or mg·mL⁻¹ | mg/mL/min (ambiguous) |
| Put units in column headers and axis labels | Concentration (µM) | 5 µM, 10 µM in each cell |

#### Units and Quantities Specific to Biology

| Quantity | Unit | Notes |
| --- | --- | --- |
| Molecular mass | Da, kDa | A 50 kDa protein has a molar mass of about 50 000 g/mol. |
| Nucleic acid length | nt, bp, kb, Mb | These are counts of units, not SI units. |
| Sedimentation coefficient | Svedberg, S ($=10^{-13}$ s) | S values are not additive: a 70S ribosome consists of 50S and 30S subunits. |
| Enzyme activity | U (unit), kat | $1\ \text{U} = 1\ \mu\text{mol/min}$ and $1\ \text{kat} = 1\ \text{mol/s}$, so $1\ \text{U} \approx 16.67$ nkat. |
| Specific activity | U/mg protein | Measures enzyme purity. |
| Viable microbes | CFU/mL | Colony-forming units, a count. |
| Viral titer | PFU/mL | Plaque-forming units, a count. |
| Centrifugation | ×g (relative centrifugal force) | Preferred over rpm because it is independent of rotor radius. |
| Osmolarity | osmol/L, mOsm/L | Total concentration of solute particles. |
| Solution strength | % w/v, % v/v, % w/w | Must specify the basis. |
| Trace concentration | ppm, ppb | In dilute aqueous solutions, 1 ppm is about 1 mg/L. |
| Ionizing radiation | Bq, Gy, Sv | Older unit: $1\ \text{Ci} = 3.7\times10^{10}$ Bq. |
| Pressure | mmHg, kPa | $1\ \text{atm} = 760\ \text{mmHg}$ approximately. |

### Unit Conversion and Dimensional Analysis

#### Method

1. Write the starting quantity with its unit.
2. Multiply by conversion factors written as fractions equal to 1, arranged so unwanted units cancel.
3. Verify the final unit and check that the magnitude is plausible.

Useful equalities for concentration work:

$$1\ \text{mol/L} = 1\ \text{mmol/mL} = 1\ \mu\text{mol/}\mu\text{L}$$



$$1\ \text{mg/mL} = 1\ \mu\text{g/}\mu\text{L} = 1\ \text{g/L} = 1\ \text{kg/m}^3$$

Temperature conversions:

$$T_{K} = T_{^\circ C} + 273.15 \qquad T_{^\circ F} = 1.8\,T_{^\circ C} + 32$$

Percent solution definitions:

$$\%\ \text{w/v} = \frac{\text{g solute}}{100\ \text{mL solution}} \qquad \%\ \text{v/v} = \frac{\text{mL solute}}{100\ \text{mL solution}}$$

#### Dimensional Analysis Examples

**Example: Volume of lysate needed**

A gel lane requires 25 µg of protein. The lysate concentration is 2.4 mg/mL.

$$V = \frac{25\ \mu\text{g}}{2.4\ \text{mg/mL}} = \frac{25\ \mu\text{g}}{2.4\ \mu\text{g/}\mu\text{L}} = 10.4\overline{1}\ \mu\text{L}$$

**Output**

```text
V ≈ 10 µL (2 significant figures, limited by 25 and 2.4)
```

**Example: Relative centrifugal force**

RCF depends on rotor radius $r$ (in cm) and speed $N$ (in rpm) through an empirical constant:

$$\text{RCF} = 1.118\times10^{-5}\, r\, N^{2}$$

For $r = 10.$ cm and $N = 5.0\times10^{3}$ rpm:

$$\text{RCF} = 1.118\times10^{-5}\times10.\times(5.0\times10^{3})^{2} = 2795\ \times g$$

**Output**

```text
RCF ≈ 2.8 × 10^3 ×g (2 significant figures)
```

The same rpm gives different ×g in rotors of different radius, so publications should report ×g and rotor type.

**Example: Dilution**

The relation for dilution of a stock to a working solution is:

$$C_1 V_1 = C_2 V_2$$

To make 250 mL of 1× buffer from a 10× stock, $V_1 = \dfrac{1\times 250\ \text{mL}}{10} = 25$ mL of stock plus 225 mL of diluent. The **dilution factor** is $\text{DF} = V_{\text{final}}/V_{\text{aliquot}}$.

**Example: Molecules from molarity**

A 12 nM solution, 1.0 µL in volume, contains:

$$n = 12\times10^{-9}\ \text{mol/L} \times 1.0\times10^{-6}\ \text{L} = 1.2\times10^{-14}\ \text{mol}$$



$$N = 1.2\times10^{-14}\ \text{mol}\times 6.022\times10^{23}\ \text{mol}^{-1} \approx 7.2\times10^{9}\ \text{molecules}$$

### Measurement Quality: Accuracy, Precision, and Uncertainty

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-label="Accuracy versus precision target diagram (svg_diagram)">
<title>Accuracy Versus Precision (svg_diagram)</title>
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Accuracy Versus Precision (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<circle cx="100" cy="140" r="70" /><circle cx="100" cy="140" r="47" /><circle cx="100" cy="140" r="24" />
<circle cx="290" cy="140" r="70" /><circle cx="290" cy="140" r="47" /><circle cx="290" cy="140" r="24" />
<circle cx="480" cy="140" r="70" /><circle cx="480" cy="140" r="47" /><circle cx="480" cy="140" r="24" />
<circle cx="670" cy="140" r="70" /><circle cx="670" cy="140" r="47" /><circle cx="670" cy="140" r="24" />
</g>
<g fill="#c0392b">
<circle cx="97" cy="138" r="4" /><circle cx="103" cy="141" r="4" /><circle cx="100" cy="134" r="4" /><circle cx="102" cy="144" r="4" /><circle cx="98" cy="143" r="4" />
<circle cx="260" cy="120" r="4" /><circle cx="320" cy="150" r="4" /><circle cx="305" cy="100" r="4" /><circle cx="270" cy="170" r="4" /><circle cx="295" cy="160" r="4" />
<circle cx="508" cy="108" r="4" /><circle cx="513" cy="112" r="4" /><circle cx="510" cy="106" r="4" /><circle cx="506" cy="113" r="4" /><circle cx="512" cy="109" r="4" />
<circle cx="680" cy="90" r="4" /><circle cx="720" cy="115" r="4" /><circle cx="705" cy="80" r="4" /><circle cx="690" cy="125" r="4" /><circle cx="725" cy="100" r="4" />
</g>
<g font-size="13" text-anchor="middle" fill="currentColor">
<text x="100" y="236" font-weight="bold">High accuracy, high precision</text>
<text x="290" y="236" font-weight="bold">High accuracy, low precision</text>
<text x="480" y="236" font-weight="bold">Low accuracy, high precision</text>
<text x="670" y="236" font-weight="bold">Low accuracy, low precision</text>
</g>
<g font-size="12" text-anchor="middle" fill="currentColor">
<text x="100" y="256">Unbiased and repeatable</text>
<text x="290" y="256">Unbiased but scattered</text>
<text x="480" y="256">Repeatable but biased</text>
<text x="670" y="256">Biased and scattered</text>
<text x="390" y="304">Center of each target = true value; red dots = repeated measurements</text>
</g>
</svg>

#### Definitions in Practice

- **Trueness and accuracy** are about the distance between the average result and the reference value. Calibration reduces systematic error.
- **Precision** is about scatter. It is described by the standard deviation, the coefficient of variation, or the range.
- **Repeatability** is precision under the same conditions (same operator, instrument, and day).
- **Intermediate precision** includes changes such as different days or operators within one laboratory.
- **Reproducibility** is precision across different laboratories.
- **Resolution** is not accuracy. A balance that displays 0.0001 g may still be inaccurate by 0.001 g if it is uncalibrated, drifting, or disturbed by air currents.

#### Types of Error

| Error type | Cause | Effect | Mitigation |
| --- | --- | --- | --- |
| **Systematic** | Miscalibration, wrong blank, evaporation, contaminated reagent | Shifts all results in one direction | Calibrate, use controls and reference standards, run blanks |
| **Random** | Pipetting variation, electronic noise, biological variability | Scatter around the mean | Replicates, better technique, larger $n$ |
| **Gross (blunder)** | Wrong dilution, mislabeled tube, transcription mistake | Isolated unusual value | Careful procedure, record-keeping, verification |
| **Sampling** | Non-representative sample or small counts | Unbiased but large scatter | Better sampling design, larger counts |

Averaging reduces random error. It does not remove systematic error.

#### Descriptive Statistics for Repeated Measurements

For $n$ replicate measurements $x_i$:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i \qquad s = \sqrt{\frac{\sum_{i=1}^{n}(x_i-\bar{x})^2}{n-1}}$$



$$\text{SEM} = \frac{s}{\sqrt{n}} \qquad \text{CV} = \frac{s}{\bar{x}}\times100\%$$



$$\text{Percent error} = \frac{|x_{\text{measured}} - x_{\text{reference}}|}{x_{\text{reference}}}\times100\%$$

The standard deviation $s$ describes the scatter of individual measurements. The standard error of the mean (SEM) describes how well the mean is estimated. Reports should state which one is given and the value of $n$.

#### Absolute, Relative, and Expanded Uncertainty

A result is written $x \pm u$, where $u$ is the **absolute uncertainty**.

$$u_r = \frac{u}{|x|} \qquad \text{percent uncertainty} = u_r \times 100\%$$

The **standard uncertainty** $u$ corresponds to one standard deviation. The **expanded uncertainty** is $U = k\,u$, where the coverage factor $k = 2$ gives approximately 95% coverage when the distribution is close to normal. The report must say which is quoted.

Uncertainty components are classed as **Type A** (evaluated statistically from repeated observations) or **Type B** (evaluated by other means, such as manufacturer specifications, calibration certificates, and instrument resolution). A digital display with resolution $\delta$ contributes a rectangular-distribution standard uncertainty of $\delta/(2\sqrt{3})$ from rounding alone.

#### Detection and Quantification Limits

Assay sensitivity is often expressed using the standard deviation of the response $\sigma$ (for example, of blanks or the regression residuals) and the calibration slope $S$:

$$\text{LOD} = \frac{3.3\,\sigma}{S} \qquad \text{LOQ} = \frac{10\,\sigma}{S}$$

The **limit of detection (LOD)** is the lowest amount reliably distinguished from zero. The **limit of quantification (LOQ)** is the lowest amount measurable with acceptable precision. These formulas follow a widely used convention, and other definitions exist.

#### Counting Statistics

Counts of random, independent events (colonies, cells in a field, radioactive decays, sequencing reads at a locus) follow approximately a Poisson distribution, whose standard deviation is $\sqrt{N}$ for a count $N$.

$$u_r = \frac{\sqrt{N}}{N} = \frac{1}{\sqrt{N}}$$

| Count $N$ | Relative uncertainty from counting alone |
| --- | --- |
| 10 | about 32% |
| 25 | 20% |
| 50 | about 14% |
| 100 | 10% |
| 400 | 5.0% |
| 1000 | about 3.2% |
| 10 000 | 1.0% |

This is why protocols recommend counting a minimum number of cells or colonies, and why a plate with 4 colonies cannot support a precise titer. These values include only counting statistics, and real assays also include pipetting, dilution, and sampling errors.

### Instruments and Reading Rules

#### General Reading Rules

- **Analog scales:** Estimate one digit beyond the smallest graduation. A burette with 0.1 mL graduations is read to 0.01 mL (for example, 23.47 mL), where the final digit is the estimated one.
- **Digital displays:** Record every displayed digit. Unless a specification states otherwise, assume an uncertainty of at least ±1 in the last digit, and expect the true uncertainty to be larger when calibration, drift, or environment matter.
- **Meniscus:** Read the bottom of the meniscus of aqueous solutions at eye level to avoid parallax.
- **Class A and B glassware:** Class A has tighter tolerances. "TD" means the vessel is calibrated **to deliver**, and "TC" means **to contain**.
- **Zero and blank:** Check the zero or blank before measuring, and record it.

#### Typical Instruments

| Instrument | Typical resolution or tolerance | Practical notes |
| --- | --- | --- |
| Analytical balance | Readability 0.1 mg (0.0001 g) | Use a draft shield, allow warm-up, tare, and calibrate regularly. Handle weigh boats with gloves and let samples reach room temperature. |
| Top-loading balance | 0.01 g or 0.001 g | Suitable for bulk reagents. |
| Micropipette | Smallest increment depends on model (about 0.02 µL for a P20 and 1 µL for a P1000 on common models) | Use between roughly 10% and 100% of the nominal range. Pre-wet tips, and consider reverse pipetting for viscous liquids. |
| Class A 100 mL volumetric flask | About ±0.08 mL | Tolerance varies by size and standard. |
| Class A 10 mL volumetric pipette | About ±0.02 mL | Calibrated to deliver. |
| Class A 50 mL burette | About ±0.05 mL | Read to 0.01 mL. |
| Class A 100 mL graduated cylinder | About ±0.5 mL | Poorer than volumetric flasks. Use for approximate volumes. |
| pH meter | Display 0.01 pH | Calibrate with two or three buffers that bracket the sample pH. Readings depend on temperature. |
| Spectrophotometer | Absorbance display 0.001 | Best accuracy is usually in roughly the 0.1 to 1.0 absorbance range. Always blank. |
| Hemocytometer | Chamber volume defined by geometry | Uncertainty dominated by loading and counting statistics. |
| Stage micrometer | Often 0.01 mm (10 µm) divisions over 1 mm | Used to calibrate microscope measurements. |
| Centrifuge | Set in rpm, interpreted as ×g | Report rotor and radius. |

Tolerances are typical values and vary by manufacturer, size, and standard. Consult the certificate or specification for the specific device.

#### Absorbance and Transmittance

Absorbance is dimensionless:

$$A = \log_{10}\!\left(\frac{I_0}{I}\right) = \varepsilon\, l\, c$$

Here $\varepsilon$ is the molar absorption coefficient (M⁻¹ cm⁻¹), $l$ the path length (cm), and $c$ the concentration (M). An absorbance of 1 means 10% of incident light is transmitted, and an absorbance of 2 means 1%. Very high absorbance readings are unreliable because of stray light and detector limits. The optical density at 600 nm (OD600) of a bacterial culture is largely light scattering, so it depends on the instrument, cuvette, and organism and is linear with cell density only over a limited range.

#### Gravimetric Pipette Check

Water of known density can be used to check dispensed volumes:

$$V = \frac{m}{\rho}$$

Water density is about 0.9982 g/mL at 20 °C and about 0.9970 g/mL at 25 °C. Formal calibration (ISO 8655) adds corrections for air buoyancy and evaporation, which are omitted from this simplified treatment.

### Uncertainty Propagation

When a result is calculated from several measured quantities, their uncertainties combine.

#### General Formula

For a function $f(x_1, x_2, \dots)$ of independent inputs:

$$u_f^{2} = \sum_{i}\left(\frac{\partial f}{\partial x_i}\right)^{2} u_{x_i}^{2}$$

#### Common Special Cases

| Operation | Result | Uncertainty rule (independent inputs) |
| --- | --- | --- |
| $z = a + b$ or $z = a - b$ | Sum or difference | $u_z = \sqrt{u_a^2 + u_b^2}$ |
| $z = a\,b$ or $z = a/b$ | Product or quotient | $\dfrac{u_z}{\lvert z\rvert} = \sqrt{\left(\dfrac{u_a}{a}\right)^2 + \left(\dfrac{u_b}{b}\right)^2}$ |
| $z = x^{n}$ | Power | $\dfrac{u_z}{\lvert z\rvert} = \lvert n\rvert\,\dfrac{u_x}{\lvert x\rvert}$ |
| $z = k\,x$ ($k$ exact) | Scaling | $u_z = \lvert k\rvert\,u_x$ |
| $z = \ln x$ | Natural logarithm | $u_z = \dfrac{u_x}{\lvert x\rvert}$ |

If two inputs are correlated, a covariance term is needed, and the quadrature rule alone is not valid. Use the quadrature rule only when inputs are independent.

#### Weighing by Difference

**Example: Mass of a cell pellet**

A tube weighs 1.5234 g with the pellet and 1.5120 g after removing it, each ±0.0002 g.

$$\Delta m = 1.5234 - 1.5120 = 0.0114\ \text{g} \qquad u_{\Delta m} = \sqrt{0.0002^2 + 0.0002^2} \approx 0.0003\ \text{g}$$

**Output**

```text
m = 0.0114 ± 0.0003 g   (relative uncertainty about 2.5%)
```

Subtracting nearly equal numbers shrinks the value while the absolute uncertainty does not, so the relative uncertainty grows. The same effect appears in any subtraction of close values, such as background subtraction.

#### Concentration of a Prepared Standard

**Example**

NaCl (M = 58.44 g/mol, treated as exact here) is weighed as 0.5843 g ±0.0002 g and made up to 100.00 mL in a Class A flask with a tolerance of ±0.08 mL.

```python
import math

m, u_m = 0.5843, 0.0002      # g (analytical balance)
V, u_V = 100.00, 0.08        # mL (Class A volumetric flask tolerance)
M = 58.44                    # g/mol, treated as exact in this example

c = m / (M * V / 1000)       # mol/L
rel_u = math.sqrt((u_m / m) ** 2 + (u_V / V) ** 2)
u_c = c * rel_u

print(f"c = {c:.6f} M")
print(f"relative uncertainty = {rel_u:.3%}")
print(f"u_c = {u_c:.2e} M")
```

**Output**

```text
c = 0.099983 M
relative uncertainty = 0.087%
u_c = 8.70e-05 M
```

Reported result: $c = 0.09998 \pm 0.00009$ M. The volumetric flask contributes more than the balance, so improving the balance would not improve the result noticeably. Propagation identifies the dominant contribution. Computed values may differ in the last digit depending on software and floating-point arithmetic.

### Significant Figures

**Significant figures** are the digits of a reported number that are known with certainty plus the first uncertain digit. They give a quick, conventional signal of precision. They are an approximation to a full uncertainty analysis and not a substitute for one.

#### Rules for Identifying Significant Figures

1. All **nonzero digits** are significant.
2. **Captive zeros** (between nonzero digits) are significant.
3. **Leading zeros** are not significant. They only locate the decimal point.
4. **Trailing zeros after a decimal point** are significant.
5. **Trailing zeros in a number without a decimal point** are ambiguous. Use scientific notation or a trailing decimal point to remove the ambiguity.
6. In **scientific notation**, all digits of the coefficient are significant.
7. **Exact numbers** have unlimited significant figures. Examples are counts (12 tubes) and definitions (1000 mL per litre, 60 s per minute, 2.54 cm per inch).

| Number | Significant figures | Reason |
| --- | --- | --- |
| 4.07 | 3 | Captive zero counts |
| 0.00340 | 3 | Leading zeros do not count, trailing zero after decimal does |
| 100.0 | 4 | Zeros after the decimal point |
| 5600 | 2 to 4 (ambiguous) | Trailing zeros without a decimal point |
| 5600. | 4 | Decimal point makes trailing zeros significant |
| 5.6×10³ | 2 | Coefficient digits only |
| 5.600×10³ | 4 | Coefficient digits only |
| 1.0×10⁻³ | 2 | Coefficient digits only |
| 12 tubes (counted) | Exact | Not a measurement |
| 1000 mL/L | Exact | Defined conversion |

A number such as 0.0820 implies an uncertainty of about ±0.0001 in the last place.

#### Rounding

- If the first discarded digit is less than 5, leave the last kept digit unchanged.
- If it is greater than 5, or 5 followed by nonzero digits, increase the last kept digit by 1.
- If the discarded part is exactly 5, conventions differ. Many textbooks round up, whereas round-half-to-even (used, for example, as the default in IEEE 754 arithmetic) rounds to the nearest even digit to avoid systematic upward bias. State and apply one convention consistently. Software behavior also varies, and Python's built-in `round` and spreadsheet rounding functions may treat exact ties differently.
- Round **only once, at the end**. Carry at least one extra "guard digit" through intermediate steps.

#### Arithmetic Rules

```mermaid
flowchart TD
    S["Operation in the calculation"] --> Q{"Type of operation"}
    Q -->|"Add or subtract"| A1["Keep the fewest decimal places among the terms"]
    Q -->|"Multiply or divide"| A2["Keep the fewest significant figures among the factors"]
    Q -->|"Logarithm"| A3["Decimal places in the log equal significant figures in the argument"]
    Q -->|"Antilogarithm"| A4["Significant figures in the result equal decimal places in the log"]
    Q -->|"Power or root"| A5["Keep the significant figures of the base"]
    Q -->|"Multi-step"| A6["Carry guard digits and round once at the end"]
```

| Operation | Rule | Example |
| --- | --- | --- |
| Addition and subtraction | Result has the same number of **decimal places** as the least precise term | $12.11 + 18.0 + 1.013 = 31.123 \rightarrow 31.1$ |
| Multiplication and division | Result has the same number of **significant figures** as the factor with fewest | $4.56 \times 1.4 = 6.384 \rightarrow 6.4$ |
| Subtraction | Same decimal-place rule | $125.4 - 0.0312 = 125.3688 \rightarrow 125.4$ |
| Exact numbers | Do not limit the result | $3\ \text{tubes}\times 2.35\ \text{mL} = 7.05\ \text{mL}$ |
| Mixed operations | Apply the rule at each stage mentally, but round only at the end | See worked examples |
| Temperature offset | Decimal-place rule | $37\ ^\circ\text{C} + 273.15 = 310\ \text{K}$ |
| Unit conversion with exact factor | Significant figures stay unchanged | $2.50\ \text{L} = 2.50\times10^{3}\ \text{mL}$ |

Constants and tabulated values (atomic masses, absorption coefficients) should be used with at least one more significant figure than the least precise measured value, so they do not limit the result.

**Example: Molar mass**

For glucose, $\text{C}_6\text{H}_{12}\text{O}_6$, with atomic masses C = 12.011, H = 1.008, O = 15.999:

$$6(12.011) + 12(1.008) + 6(15.999) = 72.066 + 12.096 + 95.994 = 180.156$$

**Output**

```text
M = 180.16 g/mol (limited by H at 3 decimal places; sum of 3-decimal terms keeps 3, then rounded to 2 for reporting)
```

Reporting 180.16 g/mol gives a precision more than adequate for practical weighing. Different sources round atomic masses differently, so values such as 180.16 and 180.156 are both seen.

#### Logarithms and pH

For a logarithm, the number of **decimal places** in the result equals the number of significant figures in the original value, because the digits to the left of the decimal point only fix the order of magnitude (the characteristic).

$$\text{pH} = -\log_{10}[\text{H}^+]$$

**Example: pH from concentration**

For $[\text{H}^+] = 3.2\times10^{-5}$ M (2 significant figures):

$$\text{pH} = -\log_{10}(3.2\times10^{-5}) = 4.4949\ldots \rightarrow 4.49$$

**Output**

```text
pH = 4.49 (2 decimal places)
```

**Example: Concentration from pH**

For pH = 7.40 (2 decimal places):

$$[\text{H}^+] = 10^{-7.40} = 3.98\times10^{-8} \rightarrow 4.0\times10^{-8}\ \text{M}$$

**Output**

```text
[H+] = 4.0 × 10^-8 M (2 significant figures)
```

This is why a small uncertainty in pH corresponds to a large relative uncertainty in $[\text{H}^+]$: a change of 0.01 pH unit changes $[\text{H}^+]$ by about 2.3%.

#### Reporting a Value with Its Uncertainty

A widely used convention (for example, in the Guide to the Expression of Uncertainty in Measurement) is:

1. Compute the uncertainty.
2. Round the uncertainty to **one significant figure**, or two if the leading digit is 1 or 2.
3. Round the value to the **same decimal place** as the uncertainty.
4. Give the unit once, or to both.

| Raw value | Raw uncertainty | Reported |
| --- | --- | --- |
| 12.3456 | 0.0234 | 12.346 ± 0.023 |
| 0.099983 | 0.000087 | 0.09998 ± 0.00009 |
| 183.7 | 4.2 | 184 ± 4 |
| 4.52×10⁸ | 0.67×10⁸ | (4.5 ± 0.7)×10⁸ |

#### Limits of the Significant Figure Convention

- Significant figure rules **approximate** uncertainty. The values 9.9 and 10.1 differ in digit count but have similar relative uncertainty, and 1.0 and 9.9 both have two significant figures but very different relative uncertainty.
- Repeated measurements allow a mean to be reported with more digits than any single reading, provided the standard error supports it.
- Biological variability often exceeds instrument uncertainty, so the final digits of a mean value may be dominated by the biological scatter measured with $s$ or SEM and not by reading resolution.

### Worked Biological Calculations

#### Buffer Preparation

**Example**

Prepare 500. mL of 0.100 M Tris base (M = 121.14 g/mol).

$$m = c\,V\,M = 0.100\ \text{mol/L}\times0.500\ \text{L}\times121.14\ \text{g/mol} = 6.057\ \text{g}$$

**Output**

```text
m = 6.06 g (3 significant figures)
```

Weigh the solid, dissolve it in less than the final volume, adjust the pH, and then make up to the final volume in a volumetric vessel.

#### Viable Cell Count

For a plate count:

$$\text{CFU/mL} = \frac{\text{colonies}}{(\text{volume plated in mL})\times(\text{dilution})}$$

**Example**

45 colonies appear on a plate from the $10^{-6}$ dilution, with 0.1 mL plated.

$$\text{CFU/mL} = \frac{45}{0.1\times10^{-6}} = 4.5\times10^{8}$$

**Output**

```text
4.5 × 10^8 CFU/mL
Counting uncertainty alone: 1/sqrt(45) ≈ 15%, so about (4.5 ± 0.7) × 10^8 CFU/mL
```

Plates with roughly 30 to 300 colonies are conventionally treated as countable, though laboratories use other ranges. Plating error and dilution error add to the counting term.

#### Hemocytometer Cell Density

Each large corner square of a standard Neubauer chamber has an area of 1 mm² and a depth of 0.1 mm, so its volume is $0.1\ \text{mm}^3 = 10^{-4}$ mL.

$$\text{cells/mL} = (\text{mean count per large square})\times\text{DF}\times10^{4}$$

**Example**

The mean count is 46 cells per large square, and the sample was diluted 1:1 with trypan blue (DF = 2, exact).

$$46\times2\times10^{4} = 9.2\times10^{5}\ \text{cells/mL}$$

**Output**

```text
9.2 × 10^5 cells/mL (2 significant figures)
```

#### Protein Concentration from A280

**Example**

A purified protein has $A_{280} = 0.65$ in a 1 cm cuvette. Approximate literature values for bovine serum albumin (BSA) are $\varepsilon_{280} \approx 43\,824\ \text{M}^{-1}\text{cm}^{-1}$ and $M \approx 66\,463$ g/mol.

$$c = \frac{A}{\varepsilon\,l} = \frac{0.65}{43\,824\times1} = 1.4832\times10^{-5}\ \text{M}$$



$$\rho = c\,M = 1.4832\times10^{-5}\times66\,463 \approx 0.9858\ \text{g/L}$$

**Output**

```text
c ≈ 0.99 mg/mL (2 significant figures, rounded only at the end)
```

If the intermediate value were rounded early to $1.5\times10^{-5}$ M, the result would be 1.0 mg/mL, which differs in the second significant figure. This is an example of why rounding should be done once, at the end.

#### Nucleic Acid Concentration

A common approximation is that an absorbance of 1.0 at 260 nm (1 cm path) corresponds to about 50 µg/mL double-stranded DNA, 40 µg/mL RNA, or 33 µg/mL single-stranded DNA.

**Example**

$A_{260} = 0.152$ for a sample diluted 20-fold (DF = 20, exact), measured as double-stranded DNA:

$$\rho = 0.152\times50\ \mu\text{g/mL}\times20 = 152\ \mu\text{g/mL}$$

**Output**

```text
≈ 150 µg/mL (about 2 significant figures)
```

The factor 50 µg/mL is an empirical approximation with its own uncertainty, so reporting more than two significant figures overstates what the method supports. Protein or phenol contamination also shifts the result, and absorbance ratios such as $A_{260}/A_{280}$ (about 1.8 for pure DNA and about 2.0 for pure RNA) are often used as purity indicators.

#### Pipette Performance Check

**Example**

Ten replicate dispenses of a 100 µL setting into a tared vessel, with water at 20 °C ($\rho = 0.9982$ g/mL):

```python
import statistics as st

masses_g = [0.0998, 0.0996, 0.1001, 0.0997, 0.0995,
            0.0999, 0.0997, 0.0996, 0.0998, 0.0997]
rho = 0.9982   # g/mL, water at 20 °C

vols_uL = [m / rho * 1000 for m in masses_g]
mean = st.mean(vols_uL)
sd = st.stdev(vols_uL)
bias = (mean - 100) / 100
cv = sd / mean

print(f"mean = {mean:.2f} µL")
print(f"SD = {sd:.2f} µL")
print(f"systematic error = {bias:.2%}")
print(f"CV = {cv:.2%}")
```

**Output**

```text
mean = 99.92 µL
SD = 0.17 µL
systematic error = -0.08%
CV = 0.17%
```

The mean and standard deviation are compared with the manufacturer's or ISO 8655 limits for that pipette class. The values here are illustrative, and the air-buoyancy correction is omitted.

#### Microscope Magnification and Scale Bars

$$M = \frac{\text{image size}}{\text{actual size}}$$

**Example**

A scale bar representing 100 µm measures 25 mm on a printed figure.

$$M = \frac{25\ \text{mm}}{0.100\ \text{mm}} = 250\times$$

**Output**

```text
Magnification = 250×
```

Always include a scale bar rather than only a magnification, since magnification changes when a figure is resized. Calibrate pixel size with a stage micrometer.

#### Orders of Magnitude in Biology

| Object or quantity | Approximate scale |
| --- | --- |
| Atom | 0.1 nm |
| Small molecule (glucose) | about 1 nm |
| Typical globular protein | about 3 to 10 nm |
| Virus particle | about 20 to 300 nm |
| Mitochondrion | about 1 µm |
| *E. coli* cell | about 1 to 2 µm long, volume near 1 fL |
| Typical animal cell | about 10 to 30 µm |
| Human egg cell | about 0.1 mm |
| *E. coli* genome | about $4.6\times10^{6}$ bp |
| Haploid human genome | about $3.1\times10^{9}$ bp |

These values are approximate and vary by species, cell type, and conditions. A change of one order of magnitude corresponds to a factor of 10, and logarithmic scales (pH, serial dilutions, log₂ fold changes) are used to span such ranges.

### Code Helpers

**Example: Counting significant figures from a string**

```python
def count_sig_figs(s: str) -> int:
    s = s.strip().lower().lstrip('+-')
    mantissa = s.split('e')[0]
    if '.' in mantissa:
        digits = mantissa.replace('.', '').lstrip('0')
        return len(digits)
    # no decimal point: trailing zeros treated as not significant (conservative)
    digits = mantissa.lstrip('0').rstrip('0')
    return len(digits)

for s in ["0.00450", "1500", "1500.", "3.00e4", "100.0", "205", "0.0820"]:
    print(f"{s:>8} -> {count_sig_figs(s)}")
```

**Output**

```text
 0.00450 -> 3
    1500 -> 2
   1500. -> 4
  3.00e4 -> 3
   100.0 -> 4
     205 -> 3
  0.0820 -> 3
```

The function treats trailing zeros in an integer without a decimal point as non-significant, which is one convention. It does not handle every edge case (for example, a bare "0.0").

**Example: Formatting a value with its uncertainty**

```python
import math

def fmt_measurement(value, unc):
    exp = math.floor(math.log10(abs(unc)))
    lead = int(unc / 10 ** exp)                 # first digit of uncertainty
    unc_sig = 2 if lead in (1, 2) else 1        # 2 sig figs if leading digit is 1 or 2
    decimals = unc_sig - 1 - exp
    v = round(value, decimals)
    u = round(unc, decimals)
    d = max(decimals, 0)
    return f"{v:.{d}f} ± {u:.{d}f}"

print(fmt_measurement(12.3456, 0.0234))
print(fmt_measurement(0.099983, 8.70e-5))
print(fmt_measurement(183.7, 4.2))
```

**Output**

```text
12.346 ± 0.023
0.09998 ± 0.00009
184 ± 4
```

Floating-point representation and the tie-handling of Python's `round` can affect results in rare edge cases, so check borderline values manually.

### Recording and Reporting Measurements

```mermaid
flowchart TD
    A["Define the measurand and required uncertainty"] --> B["Select instrument, method, and unit"]
    B --> C["Calibrate and check zero or blank"]
    C --> D["Take replicate measurements"]
    D --> E["Record raw readings with units and all displayed digits"]
    E --> F["Calculate with full precision and no intermediate rounding"]
    F --> G["Propagate uncertainty"]
    G --> H["Round uncertainty to 1 or 2 significant figures"]
    H --> I["Round the value to the same decimal place"]
    I --> J["Report value, unit, uncertainty type, and n"]
```

#### Laboratory Notebook and Data Practices

- Record **raw readings** exactly as displayed, with units, instrument identifier, date, and conditions (temperature, buffer, lot numbers).
- Never overwrite an original value. Add corrections with a note.
- Keep **calibration records** and standards' lot information.
- Include blanks, controls, and replicate numbers.
- Do not round in the raw data table. Round only when presenting final results.

#### Tables and Figures

- Put units in column headings and axis labels: "Concentration (µM)".
- Use a consistent number of decimal places down a column, matched to measurement precision.
- Label error bars: SD, SEM, or confidence interval, and state $n$.
- For axes spanning several orders of magnitude, use a log scale and label tick values clearly.
- Report the number of independent biological replicates, which is distinct from technical replicates.

#### Reporting Statistics

Report test statistics and $p$-values with a sensible number of digits (for example, two significant figures for a $p$-value), and avoid false precision such as $p = 0.04937261$. Effect sizes and confidence intervals convey magnitude and uncertainty more informatively than a significance threshold alone.

### Common Pitfalls

- **Rounding intermediate results** and compounding rounding errors.
- **Confusing precision with accuracy,** for example trusting a four-decimal balance that has not been calibrated.
- **Reporting calculator digits.** Writing 0.0833333 M after dividing numbers known to two significant figures.
- **Ignoring uncertainty of the dominant term,** such as using a graduated cylinder where a volumetric flask is needed.
- **Subtracting nearly equal numbers** without noting the loss of relative precision.
- **Mixing units** (mg with µg, mL with L) or confusing M and mM.
- **Using an instrument outside its working range,** such as absorbance above about 1.5 to 2 or pipetting below the lower limit.
- **Treating counts as exact measurements** when counting uncertainty is large.
- **Mislabeling percent solutions,** since % w/v, % v/v, and % w/w differ.
- **Using rpm instead of ×g** when comparing centrifugation protocols between rotors.
- **Over-trusting default software formatting,** which may display or export more or fewer digits than are meaningful.
- **Forgetting temperature dependence** of pH, density, and volume, especially for pH buffers and gravimetric calibration.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| More digits on a display mean a more accurate measurement. | Digits indicate resolution. Accuracy depends on calibration and method. |
| Zeros never matter. | Captive and trailing decimal zeros are significant and convey precision. |
| Round at every step to keep numbers tidy. | Carry guard digits and round once at the end. |
| Significant figure rules replace uncertainty analysis. | They are a shorthand. Quantitative work should report an explicit uncertainty. |
| Averaging removes all error. | Averaging reduces random error. Bias remains. |
| Precision and accuracy are the same. | A method can be precise but biased, or accurate on average but scattered. |
| 1 mL of any liquid weighs 1 g. | That is approximately true for water near room temperature only. Ethanol is about 0.79 g/mL. |
| Weight and mass are the same quantity. | Mass is intrinsic, weight is a force. Balances are calibrated to display mass. |
| Unit conversion changes the number of significant figures. | Conversions with exact factors preserve the number of significant figures. |
| "5%" is unambiguous. | Specify w/v, v/v, or w/w. |
| Uncertainty means mistake. | Uncertainty is an expected property of every measurement and is not the same as error or blunder. |

**Key Points**

- A measurement result consists of a value, a unit, and an uncertainty. Without all three, it is incomplete.
- SI is built on seven base units defined by exact constants, and prefixes from pico to giga cover most biological work. Use correct symbols (µ, m, M) because prefix mistakes produce errors of 10³ or more.
- Dimensional analysis allows reliable unit conversion, and useful equalities include mol/L = mmol/mL and mg/mL = µg/µL.
- Accuracy (closeness to the true value) and precision (closeness of repeated values) are distinct. Systematic error is reduced by calibration, and random error by replication.
- Uncertainty propagates by quadrature for independent inputs, and the dominant term controls the final uncertainty.
- Counting experiments have a Poisson uncertainty of about $1/\sqrt{N}$.
- Significant figures: addition and subtraction follow decimal places, multiplication and division follow significant figures, and logarithms follow the decimal-place rule.
- Retain extra digits during calculation, round once at the end, and round the value to the same decimal place as its uncertainty.
- Record raw data completely, state the type of uncertainty or variability, and report units and replicate numbers.

**Conclusion**

Measurement, units, and significant figures form the language through which biological data are generated, compared, and trusted. Correct units prevent order-of-magnitude mistakes, an understanding of accuracy and precision guides instrument choice and calibration, and uncertainty analysis shows which part of a procedure limits the result. Significant figures give a compact convention for communicating precision, but they are most reliable when backed by a real uncertainty estimate. Habits of careful recording, single-step rounding, explicit units, and transparent reporting make experimental results reproducible and interpretable across laboratories.

**Related Topics**

- Descriptive statistics: mean, standard deviation, standard error, and coefficient of variation
- Probability distributions for biological data (normal, binomial, Poisson)
- Experimental design: replicates, controls, randomization, and power
- Calibration curves and linear regression in assay development
- Solution preparation: molarity, dilutions, buffers, and osmolarity
- Spectrophotometry and the Beer–Lambert law
- Measurement uncertainty frameworks (GUM) and metrological traceability
- Logarithmic scales and transformations (pH, log₂ fold change, serial dilution)
- Data management and reproducible reporting practices
- Quality control, assay validation, and limits of detection