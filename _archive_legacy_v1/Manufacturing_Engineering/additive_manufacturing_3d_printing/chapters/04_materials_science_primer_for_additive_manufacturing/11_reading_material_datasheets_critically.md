## Reading Material Datasheets Critically


### Scope and Motivation

A material datasheet is a short document, usually one to four pages, in which a powder, filament, resin, or wire supplier summarizes the properties of a feedstock and of parts printed from it. Designers, process engineers, and procurement teams use datasheets to shortlist materials, set design limits, estimate cost, and justify process choices. Datasheets are marketing and technical documents at the same time. They are written to show a material in a favorable light, and the numbers in them depend on many conditions that are often stated in small print or omitted entirely.

In additive manufacturing (AM) this problem is sharper than in conventional manufacturing. Properties of a printed part depend on the machine, parameter set, build orientation, position on the build plate, powder lot and reuse history, post-processing route, and specimen preparation. A single headline number such as "tensile strength: 1100 MPa" says very little unless these conditions are known. Critical reading means identifying what a number represents, under which conditions it was obtained, how it was measured, how variable it is, and whether it transfers to the part being designed.

**Key Points**

- A datasheet value is a **conditional statement**: a property measured on a specific specimen, in a specific orientation and post-processing state, by a specific test method, at a specific temperature and rate.
- Always identify the **state** of the tested specimen: as-built, stress-relieved, heat-treated, hot isostatic pressed (HIP), machined, or surface-as-printed.
- Distinguish **typical values**, **minimum (guaranteed) values**, and **statistical design allowables** (A-basis, B-basis). Typical values are not safe for design.
- Check **orientation** and **anisotropy**: horizontal, vertical, and diagonal specimens can differ markedly, particularly in elongation and fatigue.
- Check **test standards, specimen geometry, and sample size**. Missing standards, missing scatter, or a very small sample are red flags.
- Feedstock datasheet values (particle size, flowability, chemistry) describe the **fresh lot**, not reused powder.
- Treat comparisons between suppliers with caution, because different conditions make numbers non-comparable.

### Fundamentals Refresher

**Types of properties on a datasheet.** Datasheets mix several categories:

| Category | Examples | Describes |
| --- | --- | --- |
| Feedstock properties | Chemical composition, particle size distribution, apparent density, flow rate, filament diameter tolerance, resin viscosity | The raw material before printing |
| Process information | Machine used, layer thickness, atmosphere, recommended parameters | Conditions under which the test parts were made |
| Physical properties | Density, melting range, glass transition temperature ($T_g$), thermal conductivity, coefficient of thermal expansion (CTE) | Intrinsic thermal and physical behavior |
| Mechanical properties | Yield strength, ultimate tensile strength (UTS), elongation, modulus, hardness, impact energy, fatigue strength | Structural performance of printed specimens |
| Post-processing data | Heat treatment schedule, HIP parameters, surface finish | How specimens were conditioned |
| Regulatory and safety data | Biocompatibility statements, flammability rating, safety data sheet (SDS) references | Compliance and handling |

**Statistical vocabulary.** Understanding a datasheet requires a few statistical concepts.

- **Mean** $\bar{x}$ and **standard deviation** $s$ of $n$ measurements:



  $$\bar{x} = \frac{1}{n}\sum_{i=1}^{n}x_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$
- **Coefficient of variation** (CV) expresses relative scatter:



  $$\text{CV} = \frac{s}{\bar{x}} \times 100\%$$
- **Typical value:** usually an average or a representative value. No stated probability of exceedance.
- **Minimum value:** a specification limit that a supplier guarantees, usually set by contract or standard.
- **Design allowable (A-basis and B-basis):** A-basis is the value above which at least 99% of the population is expected to fall with 95% confidence. B-basis is the value above which at least 90% of the population is expected to fall with 95% confidence. They require a statistically adequate dataset from multiple lots.

### Anatomy of a Typical Datasheet

A well-organized datasheet has recognizable sections. The table below lists each section, what to look for, and common pitfalls.

| Section | What to check | Common pitfalls |
| --- | --- | --- |
| Header and revision | Product name, grade, datasheet revision date, version | Old revisions circulating; product reformulated without renaming |
| Material description | Base material, intended process, target application | Broad claims ("suitable for aerospace") with no qualification basis |
| Chemical composition | Element ranges by weight percent, compared to a standard (for example ASTM, ISO, UNS) | Ranges tighter or looser than the referenced standard; impurity limits omitted |
| Powder or feedstock characteristics | Particle size distribution ($D_{10}$, $D_{50}$, $D_{90}$), morphology, flow (Hall or Carney funnel), apparent and tap density | Measured on fresh powder only; method not stated |
| Recommended process parameters | Machine model, layer thickness, atmosphere, preheat | Parameters valid for one machine and software version only |
| Physical properties | Density, melting range, CTE, conductivity | Values for wrought or bulk material quoted as if for printed parts |
| Mechanical properties table | Orientation, post-processing state, test standard | Footnotes that change meaning, missing scatter |
| Heat treatment or post-processing | Temperatures, times, cooling method, atmosphere | Heat treatment listed but not applied to the quoted values |
| Disclaimer | Legal caveats | Often contains the most important admission: values are "typical" and "not guaranteed" |

### Feedstock Data

**Chemical composition.** Check that element ranges match the referenced standard. A powder labeled "316L" should be compared with the relevant composition limits, and oxygen, nitrogen, and hydrogen content (interstitials) matter for titanium and other reactive alloys. Datasheets for titanium powders should list oxygen and nitrogen limits, because interstitial pickup controls strength and ductility. For reused powder, these values rise over time.

**Particle size distribution (PSD).** The distribution is usually reported by laser diffraction as percentiles of the cumulative volume distribution:

- $D_{10}$: 10% of the powder volume is finer than this size.
- $D_{50}$: median particle size.
- $D_{90}$: 90% of the powder volume is finer than this size.

The width of the distribution (span) is often computed as

$$\text{Span} = \frac{D_{90} - D_{10}}{D_{50}}$$

A typical powder bed fusion (PBF) laser powder is in the range of roughly 15 to 45 µm, and electron beam powders are coarser (roughly 45 to 105 µm), though ranges vary by machine and supplier. Always compare the PSD with the layer thickness, because particles significantly larger than the layer thickness cause streaking and poor spreading. [Inference: powder size limits scale with layer thickness, and a rule of thumb is that $D_{90}$ should be below roughly the layer thickness, though practice varies.]

**Flowability and density.**

- **Hall flow rate** (ASTM B213, ISO 4490) measures the time for a fixed mass of powder to flow through a standard funnel. Many fine or cohesive powders will not flow through a Hall funnel, in which case a Carney funnel or other method is used.
- **Apparent density** (ASTM B212) and **tap density** (ASTM B527) are used to compute the **Hausner ratio**:



  $$H_R = \frac{\rho_{tap}}{\rho_{apparent}}$$

  Values of roughly 1.25 or lower are generally associated with good flow, and values above about 1.4 with poor flow (widely used guideline, not a strict limit). Flow numbers depend on humidity, so look for storage and conditioning conditions.

**Filament and resin specifications.** For material extrusion filament, look at diameter tolerance (for example 1.75 mm ± 0.05 mm), ovality, moisture content, and color-dependent variation. For photopolymer resins, look at viscosity at a stated temperature, wavelength sensitivity, and cure depth parameters ($D_p$ and $E_c$).

**Lot-to-lot variation.** A datasheet describes one or a few production lots. Ask for a certificate of analysis (CoA) for the actual lot delivered.

### Mechanical Property Tables: Where Most Misreading Occurs

Mechanical values are the most cited and the most misread. Work through these questions for every value.

**1. What state is the specimen in?** Post-processing transforms properties. As-built metals typically show high strength and lower ductility with high residual stress. Stress relief lowers residual stress with small property changes. Heat treatment and HIP change microstructure and usually lower strength while raising ductility and fatigue performance. A datasheet may list several states in separate columns, and the wrong column gets copied into a design calculation if the reader is careless.

**2. What is the orientation?** Orientation notation follows ISO/ASTM 52921 conventions, where the first letters indicate the specimen's long axis relative to machine axes. A typical datasheet lists "horizontal (XY)" and "vertical (Z)" specimens. Properties in the vertical direction commonly show lower elongation and fatigue life in metal PBF, and much lower strength in material extrusion polymers, because loading crosses layer interfaces. [Inference: the size of the difference depends on the material and process, so a single orientation value is insufficient for a part with multi-axial or unknown load paths.]

**3. Was the specimen machined?** Tensile bars can be tested as-printed (with rough surfaces) or machined from oversized blanks. Machined specimens usually show higher elongation and fatigue strength than as-printed surfaces. Datasheet values from machined specimens do not transfer to as-printed surfaces on a real part, especially for fatigue.

**4. Which test standard and specimen geometry?** Typical standards include ASTM E8/E8M and ISO 6892-1 for metals, ASTM D638 and ISO 527 for polymers, and ASTM C1161 or ISO 14704 for ceramic flexure. The geometry (gauge length, diameter, thickness) affects elongation and, for small specimens, strength. Elongation is especially geometry-dependent because post-necking strain is localized, so the gauge length relationship matters. Elongation values from different gauge lengths are not directly comparable.

**5. What strain rate and temperature?** Polymers and some metals are rate-sensitive. A modulus quoted at room temperature and standard rate does not apply at elevated temperature or a different loading time.

**6. How was modulus measured?** Modulus from crosshead displacement includes machine compliance and is typically underestimated. Extensometer or ultrasonic measurements are more accurate. A datasheet modulus that is well below the known value for the base material (for example a titanium alloy modulus far under the roughly 105 to 120 GPa handbook range) suggests a measurement artifact rather than a real property.

**7. Is scatter reported?** A mean value without standard deviation, minimum, and sample size is incomplete. A value reported as "1100 ± 20 MPa" says more than "1100 MPa", but only if $n$ is stated. With very small $n$, the estimated standard deviation is itself unreliable.

**Checking scatter and confidence.** For a mean of $n$ measurements with sample standard deviation $s$, the 95% confidence interval on the mean is

$$\bar{x} \pm t_{0.025,\,n-1}\frac{s}{\sqrt{n}}$$

where $t_{0.025,\,n-1}$ is the Student t critical value. For $n = 3$, $t \approx 4.30$, so the interval is wide. For $n = 10$, $t \approx 2.26$.

**One-sided tolerance limit.** A simple screening estimate of a lower bound that most of the population exceeds, assuming normally distributed data, is

$$x_{lower} = \bar{x} - k\,s$$

where $k$ is a one-sided tolerance factor depending on $n$, the coverage fraction, and the confidence level. For B-basis, $k$ is large for small $n$ (for example about 3.1 for $n = 10$, approximately, and larger for smaller $n$). [Unverified: $k$ values should be taken from a recognized table or standard, such as those in MMPDS or CMH-17 procedures, not from this approximation.] The point is that a design allowable sits well below the mean, and the gap widens when data are scarce or scattered.

### Distinguishing Value Types

| Term on datasheet | Meaning | Suitable for design? |
| --- | --- | --- |
| "Typical" | Average or representative value, no stated probability | No, only for comparison and screening |
| "Nominal" | Target value | No |
| "Average" or "mean" | Arithmetic mean of a sample | No, unless paired with allowables |
| "Minimum" or "guaranteed" | Specification limit backed by the supplier | Sometimes, if the specification and test method match the application |
| "Design value" | Undefined unless a method is stated | Check the method |
| "A-basis", "B-basis" | Statistical allowables with stated coverage and confidence | Yes, with appropriate safety factors and qualification |
| "Up to" | Best observed result, often from a favorable condition | No, marketing language |

Language to treat with suspicion includes "up to", "as high as", "comparable to wrought", "exceeds standard X", and "meets or exceeds" without a stated comparison condition or standard version.

### Reading Footnotes and Conditions

Footnotes often carry the most important information. Read them before reading the table.

- **Post-processing footnotes:** "after stress relief at X °C for Y h", "HIP'd", "machined from horizontal build".
- **Machine and parameter footnotes:** machine model, software build, layer thickness, scan strategy. A value obtained on one machine does not automatically transfer to another.
- **Test-condition footnotes:** specimen geometry, test speed, conditioning (for example polyamide tested dry as molded versus conditioned at a stated humidity).
- **Comparison footnotes:** reference values for wrought, cast, or injection-molded material should cite a standard and an edition.

Polymer datasheets deserve extra attention to conditioning. Polyamides absorb moisture, and dry-state values differ substantially from conditioned-state values. Reporting only dry values overstates stiffness and strength in humid service. [Inference: the size of the change depends on the polyamide type, with PA6 more sensitive than PA12.]

### Datasheets by Material Family

**Metal powders (PBF, DED).** Key items:

- Composition against a named standard, with oxygen, nitrogen, and hydrogen content.
- PSD and method, flow and density values.
- Mechanical properties by orientation and state (as-built, stress-relieved, heat-treated, HIP).
- Whether values are from machined or as-printed surfaces.
- Fatigue data: stress ratio $R$, surface condition, run-out definition, and number of specimens. Fatigue values without the surface condition are hard to use.
- Density: relative density from Archimedes or computed tomography (CT), with a stated method. Quoted relative density above 99.5% may still hide local lack-of-fusion pores that dominate fatigue.

**Polymer filaments and powders.** Key items:

- Moisture content and storage recommendations.
- Mechanical properties by orientation (XY versus Z) and raster or fill conditions. Injection-molded reference values should not be confused with printed values.
- $T_g$, melting temperature, and heat deflection temperature (HDT) with the load specified (for example 0.45 MPa or 1.8 MPa), since HDT depends on the test load.
- Whether the properties are for dry or conditioned specimens.

**Photopolymer resins.** Key items:

- Properties after specified post-cure (wavelength, time, temperature). Properties as-printed ("green") are very different from post-cured values.
- Cure parameters ($D_p$, $E_c$), viscosity at temperature, shrinkage.
- Aging, water uptake, and yellowing, because many resins change with time and light exposure. [Inference: long-term data are often not provided, so assume limited aging information unless stated.]
- Biocompatibility claims: check which standard was used and for which post-processing route.

**Ceramic feedstocks.** Key items:

- Green density, sintered density, and shrinkage, along with the sintering schedule.
- Flexural strength with the test method and Weibull modulus. A strength value without a Weibull modulus gives no information on reliability.
- Grain size and phase composition (for example tetragonal versus monoclinic zirconia).

**Composites and filled materials.** Key items:

- Fiber or filler type, loading (weight versus volume percent), and length distribution.
- Orientation of the specimen relative to fiber alignment. Short-fiber printed composites show strong anisotropy.
- Void content.

### Red Flags and Sanity Checks

```mermaid
flowchart TD
    A["Datasheet value"] --> B{"State of specimen stated?"}
    B -->|"No"| X["Low trust: request conditions"]
    B -->|"Yes"| C{"Orientation stated?"}
    C -->|"No"| X
    C -->|"Yes"| D{"Test standard and specimen stated?"}
    D -->|"No"| X
    D -->|"Yes"| E{"Scatter and sample size given?"}
    E -->|"No"| F["Use only for screening, apply conservative margin"]
    E -->|"Yes"| G{"Matches your process, machine, post-processing?"}
    G -->|"No"| H["Verify by own testing before design use"]
    G -->|"Yes"| I{"Design allowable or qualification data available?"}
    I -->|"No"| J["Use with safety factor; plan validation tests"]
    I -->|"Yes"| K["Use for design within stated limits"]
```

**Red flags**

| Red flag | Why it matters |
| --- | --- |
| No test standard cited | The method may be non-standard and not reproducible |
| No orientation stated | Hidden anisotropy |
| No post-processing state stated | Values could correspond to a heat-treated condition you will not use |
| Only one value, no scatter | No basis for statistics |
| Very high values with no comparison condition | Possible selective reporting ("best of many") |
| Properties exceed the wrought or cast reference by a large margin | May reflect a measurement artifact or a different temper |
| Density quoted as 100% | Practical densities are below 100% and depend on measurement method |
| Fatigue "endurance limit" with no run-out count or surface state | Unusable for design |
| Elongation with no gauge length | Not comparable across sources |
| Properties quoted at room temperature only for a high-temperature application | Missing service-condition data |
| Undated or unversioned datasheet | Material formulation or test basis may have changed |

**Plausibility checks using physics**

- **Modulus from atomic bonding:** the modulus of an alloy is close to its base metal, so large deviations suggest measurement error or high porosity.
- **Hardness-strength consistency:** for many metals, yield strength in MPa is roughly related to Vickers hardness $HV$ by $\sigma_y \approx 3.0$ to $3.3 \times HV$. [Inference: this correlation weakens for materials with strong strain hardening or anisotropy, so use it as a rough check only.]
- **Density versus composition:** a theoretical density can be computed from the rule of mixtures. A bulk density above theoretical density is physically impossible and indicates an error.
- **Strength-ductility consistency:** very high strength together with very high elongation, well beyond similar alloys, deserves scrutiny of the specimen state and test method.
- **Heat treatment consistency:** if a datasheet quotes strength and ductility for "heat treated" material, compare the direction of change with expected metallurgy (for example HIP and solution treatments usually reduce yield strength relative to as-built for many AM alloys).

**Theoretical density by rule of mixtures.** For an alloy or composite with mass fractions $w_i$ and constituent densities $\rho_i$:

$$\rho_{th} = \frac{1}{\sum_i w_i/\rho_i}$$

Relative density is $\rho_{rel} = \rho_{meas}/\rho_{th}$, and porosity is approximately $1 - \rho_{rel}$.

### Comparing Two Datasheets

Comparing suppliers is useful only when conditions match. Use a structured approach.

1. **Normalize the state.** Compare as-built to as-built, HIP to HIP.
2. **Normalize orientation.** Compare horizontal to horizontal and vertical to vertical.
3. **Normalize specimen and standard.** Compare machined to machined and the same test standard.
4. **Check the scatter.** A 2% difference in mean strength is not meaningful if the standard deviation is 3%.
5. **Check sample size.** Differences supported by $n = 3$ are weak evidence.

**Is the difference significant?** For two means with standard deviations $s_1$, $s_2$ and sample sizes $n_1$, $n_2$, the Welch t statistic is

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}}$$

A large absolute value of $t$ (roughly above 2 for moderate sample sizes) suggests that the means differ beyond random scatter, assuming roughly normal data. [Inference: the conclusion depends on sample size and on whether the samples are from comparable builds, so this is a screening tool, not proof.]

**Build-level effects.** Datasheet specimens are usually printed in one or a few builds. Variation between builds, machines, and powder lots is generally larger than variation among specimens within one build, so within-build scatter underestimates true variability. [Inference: for critical applications, plan for multi-build, multi-lot testing.]

### Extracting Usable Design Inputs

A datasheet is a starting point. Convert it into design inputs with these steps.

**Step 1: choose the governing failure mode and property.** Static strength, stiffness, fatigue, creep, fracture, corrosion, or thermal limits may govern. The datasheet should contain the property for that mode.

**Step 2: choose a conservative value.** Use minimum or lower-bound values if available. If only mean and standard deviation are given, compute a lower bound, for example

$$x_{design} = \bar{x} - k\,s$$

with $k$ from tolerance tables. If no scatter is given, apply a knockdown factor appropriate for the application and risk.

**Step 3: apply knockdowns.** Common knockdown factors include:

| Knockdown | Reason |
| --- | --- |
| Orientation | Use the weakest loaded direction |
| Surface condition | As-printed roughness versus machined specimens |
| Size and geometry | Thin walls, small features, and lattice struts often have different properties than bulk specimens |
| Temperature | Elevated temperature or cryogenic service |
| Environment | Moisture, chemicals, corrosion |
| Process variability | Machine-to-machine and lot-to-lot differences |
| Aging and reuse | Powder reuse, resin aging |

The combined design stress is commonly computed as

$$\sigma_{allow} = \frac{\sigma_{design}\,\prod_i k_i}{SF}$$

where $k_i$ are knockdown factors (each less than or equal to 1) and $SF$ is the safety factor set by the application and by codes or standards.

**Step 4: plan validation.** Print witness specimens with the actual part, in the actual orientation and post-processing route, on the actual machine. Test them using the relevant standard. A datasheet cannot replace process-specific qualification.

### Worked Example

**Example**

Evaluate a datasheet for a laser powder bed fusion titanium alloy (Ti-6Al-4V) bracket that will be loaded in the vertical build direction with as-printed surfaces. All values are assumed and illustrative, not from a real supplier.

**Datasheet excerpt (assumed)**

| Condition | Orientation | Yield strength (MPa) | UTS (MPa) | Elongation (%) | Notes |
| --- | --- | --- | --- | --- | --- |
| As built | Horizontal | 1100 | 1250 | 7 | Machined bars |
| Stress relieved | Horizontal | 1050 | 1150 | 10 | Machined bars |
| Stress relieved | Vertical | 1000 | 1120 | 8 | Machined bars |
| HIP | Vertical | 900 | 1000 | 14 | Machined bars |
| Footnote |  |  |  |  | "Typical values, n = 3, tested per ASTM E8M, standard deviation not reported" |
| Modulus |  | 85 GPa |  |  | Crosshead-based measurement |

**Step 1: identify the relevant row.** The part is loaded vertically. The bracket will get stress relief only (HIP is not planned), so the relevant row is "stress relieved, vertical": $\sigma_y = 1000$ MPa, UTS = 1120 MPa, elongation = 8%.

**Step 2: check the conditions.** The values are typical (not minimum), $n = 3$, no standard deviation is given, and specimens were machined. The bracket has as-printed surfaces, so the machined-bar strength overstates real-part performance for fatigue, and probably also for elongation.

**Step 3: check plausibility.** The modulus of 85 GPa is well below the typical handbook value of roughly 105 to 120 GPa for Ti-6Al-4V. The footnote "crosshead-based measurement" explains it: machine compliance is included. The modulus should not be used for deflection calculations. A value near 110 GPa from handbook or extensometer data should replace it. [Inference: confirm with an extensometer test on printed specimens.]

**Step 4: estimate a design strength.** With no scatter information, assume a conservative coefficient of variation of 4% (assumed, to be replaced with measured data):

$$s = 0.04 \times 1000 = 40 \text{ MPa}$$

For $n = 3$, a B-basis-type tolerance factor is large. Use an illustrative $k = 5.0$ (assumed; take actual values from a recognized table):

$$\sigma_{design} = 1000 - 5.0 \times 40 = 800 \text{ MPa}$$

**Step 5: apply knockdowns.**

- Surface condition (as-printed): $k_s = 0.9$ for static yield, assumed.
- Temperature: room temperature, $k_T = 1.0$.
- Process variability (different machine): $k_p = 0.95$, assumed.

$$\sigma_{y,allow} = \frac{800 \times 0.9 \times 1.0 \times 0.95}{SF}$$

With $SF = 1.5$:

$$\sigma_{y,allow} = \frac{684}{1.5} = 456 \text{ MPa}$$

**Step 6: check for ductility adequacy.** The elongation of 8% was measured on machined bars. For a design that relies on local yielding to redistribute load, treat as-printed elongation as lower, and confirm with as-printed tensile testing. [Unverified: the knockdown from machined to as-printed elongation varies widely with surface roughness and part thickness.]

**Step 7: fatigue.** The datasheet does not provide fatigue data, so no fatigue allowable can be set. Fatigue testing on as-printed, vertically oriented specimens (or a change of post-processing to HIP plus machining) is required if the bracket sees cyclic loads.

**Output**

| Item | Datasheet claim | Critical reading result |
| --- | --- | --- |
| Yield strength (vertical, stress relieved) | 1000 MPa typical | Design allowable about 456 MPa after statistical, surface, and process knockdowns and $SF = 1.5$ (assumed values) |
| Modulus | 85 GPa | Not usable (crosshead-based); use about 110 GPa after verification |
| Elongation | 8% | Machined bars only, verify on as-printed specimens |
| Fatigue | Not reported | Cannot be used for cyclic loading without testing |
| Data quality | "Typical, n = 3" | Low statistical confidence, scatter unknown |

**Conclusion**

A datasheet is a conditional, partial, and often optimistic description of a material. Read it by identifying the specimen state, orientation, surface condition, test standard, sample size, and type of value (typical, minimum, or statistical allowable), then compare the conditions with the real part and process. Use physical plausibility checks to detect measurement artifacts, apply statistical lower bounds and knockdown factors to convert typical values into design inputs, and close remaining gaps with process-specific qualification testing. Suppliers' numbers are best treated as a starting hypothesis to be verified, not as design allowables.

**Related Topics**

- Statistical design allowables (A-basis and B-basis) and tolerance limits
- Orientation-dependent properties and anisotropy in AM parts
- Material qualification and process qualification standards for AM
- Powder characterization, reuse, and lot-to-lot variation
- Mechanical test standards for AM metals, polymers, and ceramics
- Fatigue data interpretation and surface condition effects
- Weibull statistics for ceramic strength data
- Certificates of analysis and incoming material inspection
- Material selection methodology and Ashby charts