## Radiometric Dating


Radiometric dating (also called radioisotopic or isotopic geochronology) determines the absolute age of rocks, minerals, fossils, and organic remains by measuring the accumulation of stable daughter isotopes produced by the radioactive decay of unstable parent isotopes. Because the decay of each radionuclide proceeds at a fixed, measurable rate, the ratio of parent to daughter atoms acts as a clock that starts when the material becomes a closed system. Radiometric dating supplies the numerical calendar for the history of life: the age of Earth, the timing of the first life, the Great Oxidation Event, the Cambrian radiation, mass extinctions, and the emergence of hominins.

### Relative Versus Absolute Dating

**Relative dating** orders events without assigning numbers. It relies on the principle of superposition (in undisturbed strata, lower layers are older), cross-cutting relationships (a feature that cuts another is younger), and faunal succession (fossil assemblages occur in a reliable order, so index fossils correlate strata across regions).

**Absolute (numerical) dating** assigns ages in years before present. Radiometric methods are the dominant absolute technique. In practice, the two are combined. Fossils give the relative order and correlation, while radiometric dates on associated igneous layers anchor that order to the numerical **geologic time scale**, the standardized hierarchy of eons, eras, periods, and epochs maintained by the International Commission on Stratigraphy.

### Physical Foundations

#### Isotopes and Radioactive Decay

An **isotope** is a form of an element with a specific number of neutrons. A **radionuclide** is an unstable isotope that spontaneously transforms into another nuclide. The original is the **parent** and the product is the **daughter**. A daughter may itself be radioactive (a decay chain) or stable (radiogenic).

| Decay mode | Change in atomic number $Z$ | Change in mass number $A$ | Description |
| --- | --- | --- | --- |
| Alpha ($\alpha$) | $-2$ | $-4$ | Emission of a helium nucleus |
| Beta-minus ($\beta^-$) | $+1$ | $0$ | Neutron becomes a proton; electron and antineutrino emitted |
| Beta-plus ($\beta^+$) | $-1$ | $0$ | Proton becomes a neutron; positron and neutrino emitted |
| Electron capture (EC) | $-1$ | $0$ | Nucleus captures an inner-shell electron |
| Spontaneous fission | varies | varies | Heavy nucleus splits; leaves damage trails used in fission-track dating |

#### The Decay Law

Radioactive decay is a random, first-order process. The probability that any individual atom decays in a short interval is constant and independent of the atom's history, so the number of parent atoms $N$ declines at a rate proportional to $N$:

$$\frac{dN}{dt} = -\lambda N$$

where $\lambda$ is the **decay constant** (units of inverse time). Integrating gives:

$$N(t) = N_0 e^{-\lambda t}$$

The **half-life** $t_{1/2}$ is the time for half of a population of parent atoms to decay, and the **mean life** $\tau$ is the average lifetime of an atom:

$$t_{1/2} = \frac{\ln 2}{\lambda} \approx \frac{0.693}{\lambda}, \qquad \tau = \frac{1}{\lambda}$$

The **activity** of a sample (decays per unit time) is $A = \lambda N$, which is what counting methods such as liquid scintillation measure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="decay-title">
<title id="decay-title">Radioactive Decay Curve (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Radioactive Decay Curve (svg_diagram)</text>
<line x1="70" y1="300" x2="560" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="170" x2="560" y2="170" stroke="currentColor" stroke-width="0.6" stroke-dasharray="4 4" opacity="0.4" />
<line x1="70" y1="235" x2="560" y2="235" stroke="currentColor" stroke-width="0.6" stroke-dasharray="4 4" opacity="0.4" />
<line x1="70" y1="267.5" x2="560" y2="267.5" stroke="currentColor" stroke-width="0.6" stroke-dasharray="4 4" opacity="0.4" />
<line x1="70" y1="283.75" x2="560" y2="283.75" stroke="currentColor" stroke-width="0.6" stroke-dasharray="4 4" opacity="0.4" />
<text x="62" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">100%</text>
<text x="62" y="174" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">50%</text>
<text x="62" y="239" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">25%</text>
<text x="62" y="267" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">12.5%</text>
<text x="62" y="291" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">6.25%</text>
<text x="70" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">0</text>
<text x="190" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">1</text>
<text x="310" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">2</text>
<text x="430" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">3</text>
<text x="550" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">4</text>
<text x="310" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Elapsed time (number of half-lives)</text>
<text transform="translate(18,170) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Fraction of original parent atoms</text>
<polyline points="70,40 130,116.2 190,170 250,208.1 310,235 370,254 430,267.5 490,277 550,283.75" fill="none" stroke="#d9534f" stroke-width="2.5" />
<polyline points="70,300 130,223.9 190,170 250,131.9 310,105 370,86 430,72.5 490,63 550,56.25" fill="none" stroke="#3b82c4" stroke-width="2.5" stroke-dasharray="7 4" />
<circle cx="70" cy="40" r="4" fill="#d9534f" />
<circle cx="190" cy="170" r="4" fill="#d9534f" />
<circle cx="310" cy="235" r="4" fill="#d9534f" />
<circle cx="430" cy="267.5" r="4" fill="#d9534f" />
<circle cx="550" cy="283.75" r="4" fill="#d9534f" />
<line x1="395" y1="140" x2="425" y2="140" stroke="#d9534f" stroke-width="2.5" />
<text x="432" y="144" font-family="sans-serif" font-size="12" fill="currentColor">Parent (N)</text>
<line x1="395" y1="162" x2="425" y2="162" stroke="#3b82c4" stroke-width="2.5" stroke-dasharray="7 4" />
<text x="432" y="166" font-family="sans-serif" font-size="12" fill="currentColor">Daughter (D*)</text>
<text x="395" y="188" font-family="sans-serif" font-size="11" fill="currentColor">Curves cross at one half-life</text>
</svg>

### The Age Equation

For a closed system containing no initial daughter isotope, each parent atom that decays becomes one daughter atom. The radiogenic daughter population is therefore:

$$D^* = N_0 - N = N\left(e^{\lambda t} - 1\right)$$

Solving for time gives the fundamental **age equation**:

$$t = \frac{1}{\lambda}\ln\left(1 + \frac{D^*}{N}\right)$$

If the mineral incorporated some daughter isotope when it formed ($D_0$), the measured daughter is $D = D_0 + N\left(e^{\lambda t} - 1\right)$, and the initial amount must be estimated or eliminated (see isochron methods).

#### Branching Decay: Potassium-40

$^{40}\mathrm{K}$ decays by two routes: about 89.5% by $\beta^-$ decay to $^{40}\mathrm{Ca}$, and about 10.5% by electron capture (and a trace of $\beta^+$) to $^{40}\mathrm{Ar}$. Only the argon branch is used for dating, so the age equation includes the ratio of the total decay constant $\lambda$ to the electron-capture constant $\lambda_{EC}$:

$$t = \frac{1}{\lambda}\ln\left(1 + \frac{\lambda}{\lambda_{EC}}\cdot\frac{{}^{40}\mathrm{Ar}^*}{{}^{40}\mathrm{K}}\right)$$

#### Uncertainty Propagation

If the measured ratio $R = D^*/N$ has uncertainty $\sigma_R$, the age uncertainty from analytical error alone is approximately:

$$\sigma_t \approx \frac{\sigma_R}{\lambda\,(1 + R)}$$

Uncertainties in the decay constants and in calibration standards are systematic and must be propagated separately when comparing ages obtained by different methods.

#### Core Assumptions

1. **Closed system:** since formation, no parent or daughter atoms were gained or lost, except through decay.
2. **Known initial daughter:** the initial amount of daughter isotope is zero, negligible, or determinable.
3. **Constant decay rate:** $\lambda$ has not varied over the interval measured.
4. **Accurate measurement:** isotopic ratios and decay constants are known with quantified uncertainty.
5. **Meaningful event:** the "zero time" corresponds to a geologically meaningful event, such as crystallization, cooling through a closure temperature, or death of an organism.

### Isochron Methods

An **isochron** removes the need to know the initial daughter amount. Several cogenetic samples (formed at the same time from the same reservoir) are analyzed. Each isotope ratio is normalized to a stable, non-radiogenic isotope $D_s$ of the daughter element:

$$\frac{D}{D_s} = \left(\frac{D}{D_s}\right)_0 + \frac{N}{D_s}\left(e^{\lambda t} - 1\right)$$

This is a straight line, $y = b + mx$, with $y = D/D_s$ and $x = N/D_s$. The **slope** is $m = e^{\lambda t} - 1$, so $t = \ln(1 + m)/\lambda$, and the **intercept** $b$ is the initial daughter ratio. For the Rb-Sr system, $x = {}^{87}\mathrm{Rb}/{}^{86}\mathrm{Sr}$ and $y = {}^{87}\mathrm{Sr}/{}^{86}\mathrm{Sr}$. Samples that plot on a single line (a good fit) support the closed-system and cogenetic assumptions. Scatter beyond analytical error signals disturbance or mixing.

### Major Dating Systems

| Parent → Daughter | Half-life | Typical materials | Practical age range |
| --- | --- | --- | --- |
| $^{238}\mathrm{U}\to{}^{206}\mathrm{Pb}$ | 4.468 Ga | Zircon, baddeleyite, monazite, titanite, apatite | ~1 Ma to 4.5 Ga |
| $^{235}\mathrm{U}\to{}^{207}\mathrm{Pb}$ | 0.704 Ga | Same minerals as above | ~1 Ma to 4.5 Ga |
| $^{232}\mathrm{Th}\to{}^{208}\mathrm{Pb}$ | 14.05 Ga | Monazite, thorite | Ma to Ga |
| $^{40}\mathrm{K}\to{}^{40}\mathrm{Ar}$ | 1.248 Ga | Sanidine, plagioclase, hornblende, micas, volcanic glass, basalt | ~10⁴ yr to 4.5 Ga |
| $^{87}\mathrm{Rb}\to{}^{87}\mathrm{Sr}$ | ≈ 49–50 Ga | Micas, K-feldspar, whole rock | Mostly > 10 Ma |
| $^{147}\mathrm{Sm}\to{}^{143}\mathrm{Nd}$ | ≈ 106 Ga | Garnet, pyroxene, whole rock, meteorites | Mostly > 100 Ma |
| $^{176}\mathrm{Lu}\to{}^{176}\mathrm{Hf}$ | ≈ 37 Ga | Garnet, zircon (as a tracer), meteorites | Mostly > 100 Ma |
| $^{187}\mathrm{Re}\to{}^{187}\mathrm{Os}$ | ≈ 41.6 Ga | Black shales, sulfides, molybdenite, iron meteorites | Ma to Ga |
| $^{14}\mathrm{C}\to{}^{14}\mathrm{N}$ | 5,730 yr | Charcoal, wood, bone collagen, seeds, shell | Up to ~50 kyr |
| $^{230}\mathrm{Th}$ (U-series disequilibrium) | 75.4 kyr | Corals, speleothems (cave deposits), travertine, teeth | Up to ~500–600 kyr |

Half-lives and decay constants are periodically refined, so published values differ slightly between calibrations.

#### Uranium-Lead and Concordia

Two independent uranium decay chains run in parallel: $^{238}\mathrm{U}\to{}^{206}\mathrm{Pb}$ (8 $\alpha$ and 6 $\beta$ decays) and $^{235}\mathrm{U}\to{}^{207}\mathrm{Pb}$ (7 $\alpha$ and 4 $\beta$ decays). The system is powerful because it gives two clocks in one crystal.

- **Zircon** ($\mathrm{ZrSiO_4}$) readily incorporates uranium into its lattice but strongly excludes lead at crystallization, so the initial lead is typically very low. Zircon is also physically and chemically robust and has a very high closure temperature.
- The **concordia curve** is the locus of points where the $^{206}\mathrm{Pb}^*/{}^{238}\mathrm{U}$ and $^{207}\mathrm{Pb}^*/{}^{235}\mathrm{U}$ ages agree. A concordant analysis lies on the curve and gives a reliable age.
- **Discordant** analyses fall off the curve, usually because of lead loss. They form an array (a discordia) whose upper intercept with concordia estimates the crystallization age.
- The **Pb-Pb age** uses the ratio of the two radiogenic lead isotopes and the present-day $^{238}\mathrm{U}/{}^{235}\mathrm{U} \approx 137.88$:

$$\frac{{}^{207}\mathrm{Pb}^*}{{}^{206}\mathrm{Pb}^*} = \frac{1}{137.88}\cdot\frac{e^{\lambda_{235}t} - 1}{e^{\lambda_{238}t} - 1}$$

The highest-precision zircon ages come from **chemical abrasion isotope-dilution thermal ionization mass spectrometry (CA-ID-TIMS)**, in which chemical abrasion removes the lead-loss-affected portions of crystals. Reported precision can reach roughly 0.1% or better.

#### Potassium-Argon and Argon-Argon

Because argon is a noble gas, it escapes from molten rock, so newly crystallized volcanic minerals begin with essentially no radiogenic $^{40}\mathrm{Ar}$. This makes the method ideal for dating volcanic ash and lava that bracket fossils.

- **Conventional K-Ar** measures potassium and argon on separate aliquots, which introduces heterogeneity error.
- **$^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$** irradiates the sample in a nuclear reactor, converting some $^{39}\mathrm{K}$ to $^{39}\mathrm{Ar}$ by the reaction $^{39}\mathrm{K}(n,p){}^{39}\mathrm{Ar}$. Potassium and argon are then measured together on one gas sample. The age depends on a **J-factor**, determined by co-irradiating a standard of known age (for example, Fish Canyon sanidine, about 28.2 Ma):

$$t = \frac{1}{\lambda}\ln\left(1 + J\,\frac{{}^{40}\mathrm{Ar}^*}{{}^{39}\mathrm{Ar}_K}\right)$$

- **Step heating** releases gas in increments and produces an age spectrum. A flat "plateau" supports a reliable age, while a disturbed spectrum reveals argon loss or excess argon.

#### Rubidium-Strontium, Samarium-Neodymium, Lutetium-Hafnium, Rhenium-Osmium

These long-lived systems are primarily applied with isochrons.

- **Rb-Sr** is useful for granites, metamorphic rocks, and meteorites, but the mobility of Rb and Sr in fluids can reset ages.
- **Sm-Nd** and **Lu-Hf** involve rare-earth and refractory elements that are comparatively immobile, so they tolerate metamorphism and are used on garnet and ancient crust. Hf isotopes in zircon also trace crustal evolution.
- **Re-Os** can date sedimentary rocks such as organic-rich black shales directly, because rhenium and osmium are concentrated in the organic and sulfide fractions at deposition.

#### Uranium-Series

In a closed system, the intermediate daughters of the $^{238}\mathrm{U}$ chain, such as $^{234}\mathrm{U}$ and $^{230}\mathrm{Th}$, approach **secular equilibrium** with their parent. Newly formed carbonates (corals, cave deposits) incorporate soluble uranium but exclude insoluble thorium, so the ingrowth of $^{230}\mathrm{Th}$ measures elapsed time. This method fills the gap between radiocarbon and long-lived systems and is used on corals, speleothems, and fossil teeth.

#### Cosmogenic and Extinct Radionuclides

- **Cosmogenic nuclides** ($^{10}\mathrm{Be}$, $^{26}\mathrm{Al}$, $^{36}\mathrm{Cl}$) are produced in surface rocks by cosmic-ray bombardment. Their accumulation dates how long a surface has been exposed (glacial retreat, fault scarps, cave burial).
- **Extinct radionuclides** such as $^{26}\mathrm{Al}$ (half-life ~0.72 Myr) and $^{182}\mathrm{Hf}$ (half-life ~8.9 Myr) have fully decayed. Their daughter excesses in meteorites date events within the first few million years of the solar system.

#### Related Radiation-Exposure Methods

Several techniques are not isotope-ratio methods but rely on radiation effects and are often paired with radiometric dates: **thermoluminescence** and **optically stimulated luminescence** (time since last heating or sunlight exposure), **electron spin resonance** (trapped charge in tooth enamel), and **fission-track dating** (damage trails from spontaneous $^{238}\mathrm{U}$ fission in minerals like apatite and zircon).

### Radiocarbon Dating

Radiocarbon dating is the principal method for the last ~50,000 years and is central to archaeology and recent paleobiology.

#### The Carbon-14 Cycle

1. Cosmic-ray secondary neutrons strike atmospheric nitrogen: $n + {}^{14}\mathrm{N} \to {}^{14}\mathrm{C} + p$.
2. $^{14}\mathrm{C}$ is oxidized to $^{14}\mathrm{CO_2}$ and mixes through the atmosphere, ocean, and biosphere.
3. Plants fix atmospheric carbon through photosynthesis, and animals acquire it by eating plants, so living tissue holds an approximately constant $^{14}\mathrm{C}/{}^{12}\mathrm{C}$ ratio (about $10^{-12}$).
4. At death, exchange stops, and $^{14}\mathrm{C}$ decays by $\beta^-$ emission to $^{14}\mathrm{N}$ with a half-life of about 5,730 years.

#### Age Calculation

With $F$ the **fraction modern** (sample activity divided by a modern reference activity, after isotopic fractionation correction):

$$t = -\frac{t_{1/2}}{\ln 2}\,\ln F$$

By convention, **conventional radiocarbon ages** are computed with the Libby mean life of 8033 years (half-life 5568 years) and reported as "years BP," where "present" is defined as 1950 CE. Because the true half-life is about 5,730 years and atmospheric $^{14}\mathrm{C}$ has varied through time, conventional ages must be **calibrated** to calendar years.

#### Calibration and Corrections

- **Calibration curves** (for example, IntCal20 for the Northern Hemisphere atmosphere, SHCal20 for the Southern Hemisphere, and Marine20 for oceans) are built from tree rings, corals, speleothems, and varved sediments of independently known age. Newer versions supersede earlier ones.
- **Reservoir effects:** marine and freshwater carbon is "older" than the atmosphere, so shells and fish bones need a local reservoir correction.
- **Fractionation:** $\delta^{13}\mathrm{C}$ measurements correct for isotopic fractionation during uptake.
- **Suess effect and bomb effect:** fossil-fuel burning diluted atmospheric $^{14}\mathrm{C}$, while mid-20th-century atmospheric nuclear tests roughly doubled it, so recent samples require special treatment.
- **Contamination:** modern carbon from rootlets, handling, or preservatives makes old samples look too young. Pretreatments such as acid-base-acid washes, collagen ultrafiltration, and ABOx-SC are used to remove it.

**Measurement** uses accelerator mass spectrometry (AMS), which counts $^{14}\mathrm{C}$ atoms directly in milligram samples, or older decay-counting techniques (gas proportional counting and liquid scintillation counting) that require more material.

### Closure Temperature

A mineral does not begin recording time at crystallization if it stays hot enough for daughter isotopes to diffuse out. The **closure temperature** $T_c$ is the temperature at which a mineral cools enough to retain the daughter isotope effectively. Dodson's formulation relates it to diffusion kinetics and cooling rate:

$$T_c = \frac{E/R}{\ln\left(\dfrac{A\,R\,T_c^2\,D_0/a^2}{E\,(dT/dt)}\right)}$$

where $E$ is the activation energy for diffusion, $R$ the gas constant, $D_0$ the diffusion coefficient at infinite temperature, $a$ the effective diffusion dimension (grain size), $A$ a geometry constant, and $dT/dt$ the cooling rate. Because $T_c$ appears on both sides, it is solved iteratively.

Approximate closure temperatures (they vary with grain size and cooling rate) illustrate why different minerals from one rock can give different ages, which is useful for reconstructing thermal histories:

| System and mineral | Approximate closure temperature |
| --- | --- |
| U-Pb in zircon | > 900 °C |
| U-Pb in monazite | ~700–750 °C |
| U-Pb in titanite | ~600–650 °C |
| K-Ar in hornblende | ~500–550 °C |
| K-Ar in muscovite | ~350–425 °C |
| K-Ar in biotite | ~300–350 °C |
| K-Ar in K-feldspar | ~150–250 °C |

### Dating Fossils: The Bracketing Strategy

Most fossils occur in **sedimentary rock**, whose grains are fragments of older rocks, so dating the sedimentary rock directly typically yields the age of the source material rather than the time of deposition. Paleontologists therefore date fossils indirectly:

- **Bracketing:** identify datable igneous layers (volcanic ash beds, called tuffs or bentonites, and lava flows) above and below the fossil-bearing horizon. The fossil's age lies between the two dates, and the interval narrows as the ash beds get closer.
- **Detrital zircon geochronology:** dating individual zircon grains within a sandstone gives a **maximum depositional age**, because the rock cannot be older than its youngest grain.
- **Direct dating of remains:** younger fossils can be dated directly, using radiocarbon on collagen or shell, U-series on corals and cave deposits, and ESR or luminescence on enamel or burnt flint.
- **Correlation:** index fossils and chemostratigraphy (patterns such as carbon-isotope excursions) carry a date from one dated section to undated sections elsewhere.

```mermaid
flowchart TD
    A["Sample or fossil to date"] --> B{"Organic material?"}
    B -- "Yes" --> C{"Younger than about 50 kyr?"}
    C -- "Yes" --> D["AMS radiocarbon plus calibration"]
    C -- "No" --> E["Date associated volcanic or carbonate layers"]
    B -- "No" --> F{"Igneous rock or ash bed?"}
    F -- "Yes" --> G{"Zircon present?"}
    G -- "Yes" --> H["U-Pb zircon geochronology"]
    G -- "No" --> I["40Ar/39Ar on sanidine, hornblende, or mica"]
    F -- "No" --> J{"Carbonate such as coral or speleothem?"}
    J -- "Yes" --> K["U-series dating"]
    J -- "No" --> L["Bracket between dated igneous layers or use detrital zircon maximum age"]
    E --> M["Bracket fossil between dated layers"]
    H --> M
    I --> M
    L --> M
```

### Laboratory Workflow

1. **Sampling and documentation:** record stratigraphic position, lithology, and context so the date can be tied to the fossil or event.
2. **Mineral separation:** crush the rock, then separate target minerals by density (heavy liquids), magnetic properties, and hand-picking under a microscope.
3. **Screening and imaging:** use cathodoluminescence or backscatter imaging to identify zoning, cores, and altered domains in zircon.
4. **Chemical preparation:** dissolve the sample in clean laboratories and isolate the elements of interest by ion-exchange chromatography. A calibrated **isotopic tracer (spike)** may be added for isotope-dilution measurements.
5. **Mass spectrometry:** measure isotope ratios using TIMS, multi-collector or single-collector ICP-MS, laser ablation ICP-MS, SIMS (ion microprobe, such as SHRIMP), noble-gas mass spectrometers for argon, or AMS for radiocarbon.
6. **Data reduction:** correct for blanks, mass fractionation, common (non-radiogenic) lead or initial argon, and then calculate ages with propagated uncertainties.
7. **Interpretation:** evaluate concordance, plateau quality, or isochron fit, and decide what geologic event the date records.

### Worked Examples

**Example 1: Radiocarbon fraction.** A charcoal sample retains 25% of its original $^{14}\mathrm{C}$ activity. Two half-lives have elapsed, so using $t_{1/2} = 5{,}730$ years the age is $2 \times 5{,}730 = 11{,}460$ years. Using the Libby half-life of 5,568 years, the conventional radiocarbon age is about 11,136 $^{14}\mathrm{C}$ years BP, which would then be calibrated.

**Example 2: Uranium-lead age.** A zircon has $^{206}\mathrm{Pb}^*/{}^{238}\mathrm{U} = 0.5$, with $\lambda_{238} = 1.55125\times10^{-10}\ \mathrm{yr^{-1}}$:

$$t = \frac{1}{1.55125\times10^{-10}}\ln(1.5) \approx 2.61\times10^{9}\ \mathrm{yr}$$

The age is about 2.61 Ga.

**Example 3: Potassium-argon age.** A volcanic ash has $^{40}\mathrm{Ar}^*/{}^{40}\mathrm{K} = 0.001$, with $\lambda = 5.543\times10^{-10}\ \mathrm{yr^{-1}}$ and $\lambda_{EC} = 0.581\times10^{-10}\ \mathrm{yr^{-1}}$. The factor $\lambda/\lambda_{EC} \approx 9.54$, so:

$$t = \frac{1}{5.543\times10^{-10}}\ln\left(1 + 9.54\times0.001\right) \approx 1.71\times10^{7}\ \mathrm{yr}$$

The age is about 17.1 Ma.

**Example 4: Rubidium-strontium isochron.** A set of cogenetic rock samples gives an isochron slope $m = 0.0140$ and intercept $0.7050$. With $\lambda_{87} = 1.393\times10^{-11}\ \mathrm{yr^{-1}}$:

$$t = \frac{\ln(1.0140)}{1.393\times10^{-11}} \approx 9.98\times10^{8}\ \mathrm{yr}$$

The age is about 998 Ma, and the initial $^{87}\mathrm{Sr}/{}^{86}\mathrm{Sr}$ is 0.705.

**Example 5: Bracketing a fossil.** A hominin fossil lies between a tuff dated $3.30 \pm 0.02$ Ma (below) and a tuff dated $3.18 \pm 0.02$ Ma (above). The fossil's age lies between about 3.18 and 3.30 Ma.

**Example 6: Error propagation.** For $R = 0.500 \pm 0.005$ in the U-Pb system, $\sigma_t \approx 0.005/(1.55125\times10^{-10}\times1.5) \approx 2.1\times10^{7}$ yr. The analytical uncertainty is about 21 Myr on a 2,614 Myr age (roughly 0.8%), before adding decay-constant uncertainty.

### Python Implementation

The following script implements the age equations from the examples. Decay constants are commonly cited values and differ slightly between calibrations, so outputs may vary slightly with the constants used.

```python
import math

# Decay constants in 1/yr (commonly cited values; calibrations differ slightly)
LAMBDA = {
    "U238": 1.55125e-10,
    "K40_total": 5.543e-10,
    "K40_EC": 0.581e-10,
    "Rb87": 1.393e-11,
}


def age_from_ratio(daughter_over_parent, lam):
    """t = (1/lambda) * ln(1 + D*/N) for a closed system with no initial daughter."""
    return math.log(1.0 + daughter_over_parent) / lam


def k_ar_age(ar40_star_over_k40):
    """K-Ar age accounting for the electron-capture branching of 40K."""
    lam = LAMBDA["K40_total"]
    lam_ec = LAMBDA["K40_EC"]
    return math.log(1.0 + (lam / lam_ec) * ar40_star_over_k40) / lam


def radiocarbon_age(fraction_modern, half_life):
    """t = -(t_half / ln 2) * ln F."""
    return -(half_life / math.log(2.0)) * math.log(fraction_modern)


def isochron(x, y):
    """Ordinary least-squares line y = intercept + slope * x."""
    n = len(x)
    mx = sum(x) / n
    my = sum(y) / n
    sxx = sum((a - mx) ** 2 for a in x)
    sxy = sum((a - mx) * (b - my) for a, b in zip(x, y))
    slope = sxy / sxx
    return slope, my - slope * mx


# U-Pb example
t_u = age_from_ratio(0.5, LAMBDA["U238"])
print(f"U-Pb age (206Pb*/238U = 0.5): {t_u / 1e9:.3f} Ga")

# K-Ar example
t_k = k_ar_age(0.001)
print(f"K-Ar age (40Ar*/40K = 0.001): {t_k / 1e6:.2f} Ma")

# Radiocarbon example (F = 0.25)
print(f"14C age, Libby half-life 5568 yr: {radiocarbon_age(0.25, 5568):.0f} yr")
print(f"14C age, true half-life 5730 yr:  {radiocarbon_age(0.25, 5730):.0f} yr")

# Rb-Sr isochron example (synthetic, noise-free data)
x = [0.5, 1.5, 3.0, 5.0]                  # 87Rb/86Sr
y = [0.7120, 0.7260, 0.7470, 0.7750]      # 87Sr/86Sr
slope, intercept = isochron(x, y)
t_rb = math.log(1.0 + slope) / LAMBDA["Rb87"]
print(f"Isochron slope = {slope:.6f}, initial 87Sr/86Sr = {intercept:.6f}")
print(f"Rb-Sr isochron age: {t_rb / 1e6:.1f} Ma")
```

**Output**

```plaintext
U-Pb age (206Pb*/238U = 0.5): 2.614 Ga
K-Ar age (40Ar*/40K = 0.001): 17.13 Ma
14C age, Libby half-life 5568 yr: 11136 yr
14C age, true half-life 5730 yr:  11460 yr
Isochron slope = 0.014000, initial 87Sr/86Sr = 0.705000
Rb-Sr isochron age: 998.1 Ma
```

### Key Calibration Points in the History of Life

The ages below are rounded, and refined measurements and revised calibrations can shift them slightly.

| Event | Approximate age | Typical dating approach |
| --- | --- | --- |
| Oldest solar-system solids (calcium-aluminum-rich inclusions) | ~4.567 Ga | Pb-Pb on meteorite inclusions |
| Formation of Earth | ~4.54 Ga | Pb-Pb and U-Pb on meteorites and models of terrestrial lead |
| Oldest detrital zircons (Jack Hills, Australia) | ~4.4 Ga | U-Pb (SIMS) |
| Biogenic graphite claimed in ~4.1 Ga zircons | ~4.1 Ga | U-Pb on host zircon; biological origin is [Unverified] and debated |
| Pilbara stromatolites and microbial structures (Dresser Formation) | ~3.48 Ga | U-Pb on associated volcanic units |
| Great Oxidation Event | ~2.4 Ga | U-Pb and Re-Os on volcanics and black shales |
| Ediacaran biota | ~575–539 Ma | U-Pb zircon from ash beds |
| Base of the Cambrian | 538.8 Ma | U-Pb zircon (CA-ID-TIMS) |
| End-Permian mass extinction | ~251.9 Ma | U-Pb zircon (CA-ID-TIMS) |
| Cretaceous–Paleogene boundary | ~66 Ma | $^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$ on sanidine and U-Pb zircon |
| "Lucy" (*Australopithecus afarensis*) | ~3.2 Ma | $^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$ on bracketing tuffs |
| Early *Homo sapiens* at Jebel Irhoud | ~315 ka | Thermoluminescence on burnt flint, with ESR and U-series |
| Late Neanderthals in Europe | ~40 ka | Calibrated radiocarbon with ultrafiltration pretreatment |

### Sources of Error and Quality Control

| Problem | Effect | Mitigation |
| --- | --- | --- |
| Lead loss from zircon | Discordance, ages too young | Chemical abrasion; concordia and discordia analysis |
| Inherited cores | Ages too old | Imaging, spot analysis of individual domains |
| Argon loss (reheating, alteration) | Ages too young | Step heating, plateau criteria, fresh material |
| Excess argon | Ages too old | Isochron on $^{40}\mathrm{Ar}/{}^{36}\mathrm{Ar}$ vs. $^{39}\mathrm{Ar}/{}^{36}\mathrm{Ar}$, step heating |
| Open-system behavior in Rb-Sr | Reset or scattered isochron | Use immobile systems (Sm-Nd, Lu-Hf), mineral isochrons |
| Reservoir effect (radiocarbon) | Ages too old | Local reservoir correction, terrestrial samples |
| Modern carbon contamination | Radiocarbon ages too young | Rigorous pretreatment, blanks, replicate dating |
| Decay-constant and standard uncertainty | Systematic age offset | Report systematic uncertainty separately, inter-calibration |
| Weathering, metamorphism, hydrothermal alteration | Disturbed or reset ages | Petrographic screening, multiple methods |

Reliable ages rest on **replication** and **cross-validation**: multiple samples, multiple minerals, multiple decay systems (such as U-Pb and $^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$ on the same unit), and consistency with stratigraphic order.

### Common Misconceptions

- **"Radiocarbon dating dates dinosaurs or ancient rocks."** Radiocarbon is limited to roughly 50,000 years because too little $^{14}\mathrm{C}$ remains afterward. Million-year-old fossils and rocks are dated with long-lived systems like U-Pb and $^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$.
- **"Decay rates change with heat, pressure, or chemistry."** For the nuclides used in geochronology under natural conditions, rates are essentially constant. Only extreme cases, such as fully stripped (bare) nuclei in particle accelerators, alter decay modes, and these do not occur in rocks.
- **"The initial daughter amount is unknowable."** Isochrons and minerals that exclude the daughter at formation (zircon excluding lead, volcanic minerals excluding argon) address this directly.
- **"Different methods disagree."** Independent methods on the same material commonly agree within uncertainty, and disagreements are informative, revealing resetting, loss, or inheritance.
- **"Sedimentary rocks are dated directly."** Detrital grains record the age of source rocks, so sedimentary deposition is usually bracketed or constrained from below.

**Key Points**

- Radiometric dating relies on the constant, first-order decay law $N = N_0 e^{-\lambda t}$ and the age equation $t = \frac{1}{\lambda}\ln\left(1 + D^*/N\right)$.
- Method choice depends on material and expected age: radiocarbon for organic remains under ~50 kyr, U-series for carbonates to ~600 kyr, $^{40}\mathrm{Ar}/{}^{39}\mathrm{Ar}$ and U-Pb for volcanic rocks and minerals from thousands to billions of years.
- Isochrons and concordia diagrams test assumptions and correct for initial daughter or lead loss.
- Closure temperature determines what event a mineral date records, such as crystallization or cooling.
- Fossils are mostly dated by bracketing with igneous layers, detrital zircon maximum ages, and correlation to the geologic time scale.
- Reliable ages depend on explicit uncertainties, replication, and cross-checking among independent systems.

**Related Topics**

- Geologic Time Scale and GSSP Boundaries
- Principles of Stratigraphy and Index Fossils
- Radiocarbon Calibration Curves and Bayesian Age Modeling
- Zircon Geochemistry and Detrital Zircon Provenance
- Chemostratigraphy and Carbon Isotope Excursions
- Molecular Clocks and Fossil Calibrations
- Mass Extinctions and Their Geochronology
- Early Earth Environments and the Origin of Life
- Thermochronology and Cooling Histories
- Luminescence, ESR, and Fission-Track Dating