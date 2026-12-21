## Material Selection Methodology and Ashby Charts


### Scope and Motivation

Material selection is the structured process of choosing the material (and, in additive manufacturing, the process, orientation, and post-processing route) that best satisfies a part's functional requirements within constraints on cost, manufacturability, and risk. In conventional manufacturing, the designer picks a material and then a shaping process. In additive manufacturing (AM) the two decisions are coupled more tightly than usual: the printable material set is limited, properties depend on the process and build orientation, and geometry freedom (lattices, topology-optimized shapes, internal channels) changes which material properties actually matter.

The most widely used framework for rational selection is the approach developed by Michael Ashby: translate design requirements into **functions**, **constraints**, **objectives**, and **free variables**, derive **performance indices** that combine material properties, and then screen and rank candidates using **material property charts** (Ashby charts).

**Key Points**

- Selection is a funnel: translate requirements, screen on hard constraints, rank on objectives, then seek supporting information on the finalists.
- A **performance index** is a combination of material properties that governs how well a part performs a given function, independent of the free geometric variables.
- **Ashby charts** plot two properties on logarithmic axes, so that power-law performance indices appear as straight lines of known slope, making graphical screening possible.
- In AM, the candidate set is restricted to printable materials, and properties must be taken from printed, post-processed, orientation-specific data, not wrought or molded handbook values.
- Geometry can substitute for material: shape factors quantify how section shape (I-beams, tubes, lattices) raises structural efficiency, and AM makes complex shapes cheap.
- Multi-objective trade-offs (for example stiffness versus cost) are handled with trade-off surfaces, penalty functions, or weighted scoring.

### Fundamentals Refresher

**Material property.** A measured quantity characterizing material response, such as Young's modulus $E$ (stiffness, units GPa), yield strength $\sigma_y$ (MPa), density $\rho$ (kg/m³), thermal conductivity $\lambda$ (W/m·K), or fracture toughness $K_{Ic}$ (MPa·m$^{1/2}$).

**Specific properties.** Dividing a property by density gives a weight-normalized value: specific stiffness $E/\rho$ and specific strength $\sigma_y/\rho$. These are the simplest indices, valid for a tie loaded in tension (uniform section, fixed length).

**Logarithmic scaling.** Material properties span many orders of magnitude (modulus from about 0.01 GPa for foams to over 1000 GPa for diamond), so charts use log-log axes. A relationship of the form $y = C x^{m}$ becomes a straight line of slope $m$:

$$\log y = \log C + m\log x$$

This property is the mathematical foundation of Ashby charts.

### The Selection Workflow

The methodology proceeds in four stages.

| Stage | Question | Output |
| --- | --- | --- |
| 1. Translation | What must the part do, and within what limits? | Function, constraints, objective, free variables |
| 2. Screening | Which materials fail a hard requirement? | Reduced candidate list |
| 3. Ranking | Which remaining materials best meet the objective? | Ordered list by performance index |
| 4. Supporting information | What do real-world data, history, and risks say about the top candidates? | Final selection with documented rationale |

```mermaid
flowchart TD
    A["All materials and processes"] --> B["Translation: function, constraints, objective, free variables"]
    B --> C["Screening: apply hard limits"]
    C -->|"Fails constraint"| X["Eliminate"]
    C -->|"Passes"| D["Ranking: performance index M"]
    D --> E["Short list"]
    E --> F["Supporting information: printed-property data, cost, supply, certification"]
    F --> G{"Acceptable?"}
    G -->|"No"| H["Revisit constraints or candidates"]
    H --> C
    G -->|"Yes"| I["Select material, process, orientation, post-processing"]
    I --> J["Prototype and qualify"]
```

**Stage 1: Translation.** Every design problem is expressed in four elements.

- **Function:** what the component does (carry a tensile load, resist bending, conduct heat, contain pressure, insulate, absorb energy).
- **Constraints:** non-negotiable requirements (required stiffness or strength, maximum service temperature, corrosion environment, dimensional limits, biocompatibility, minimum feature size achievable by the process).
- **Objective:** the quantity to minimize or maximize (mass, cost, energy, thermal loss, deflection).
- **Free variables:** quantities the designer may change (section dimensions, wall thickness, lattice relative density, and the material choice itself).

**Constraint types.** Constraints are classed as *rigid* (pass/fail, for example a maximum service temperature of 200 °C) or *soft* (can be traded off, for example a preferred cost). Rigid constraints are used for screening, soft ones for ranking.

**Stage 2: Screening.** Hard limits on properties eliminate unsuitable materials quickly. Examples include an operating temperature above the polymer's heat deflection temperature, electrical insulation required (eliminates metals), or no availability in a printable feedstock form. On a chart, a limit appears as a horizontal or vertical line, and everything on the wrong side is removed.

**Stage 3: Ranking.** Candidates that pass are ranked by a performance index derived from the objective and constraints, as described next.

**Stage 4: Supporting information.** Charts give only approximate, typically wrought or generic values. The finalists are investigated for printed-and-post-processed properties, anisotropy, variability, fatigue and fracture data, corrosion behavior, powder or resin supply, certification status, cost, and reuse or recycling.

### Deriving Performance Indices

A performance index $M$ is obtained by writing the objective as a function of the free variables, eliminating the free variables using the constraint equation, and collecting material properties into a group.

**Standard derivation procedure**

1. Write the objective function (for example mass $m$).
2. Identify the constraint equation (for example the stiffness or strength requirement).
3. Solve the constraint for the free variable (for example section area $A$).
4. Substitute into the objective.
5. Group all material properties. The grouping is the index $M$, to be maximized (if the objective is minimized, the index appears in the denominator).

**Worked derivation: light, stiff tie (tension member).** Objective: minimize mass $m = A L \rho$. Constraint: stiffness $S = AE/L \ge S^*$. Free variable: area $A$. Solving the constraint gives $A = S^*L/E$. Substituting:

$$m = \left(S^*L^2\right)\left(\frac{\rho}{E}\right)$$

The material group is $\rho/E$, so the index to maximize is

$$M_1 = \frac{E}{\rho}$$

**Light, strong tie.** Constraint: $F/A \le \sigma_y$, so $A = F/\sigma_y$ and

$$m = F L\left(\frac{\rho}{\sigma_y}\right) \quad\Rightarrow\quad M_2 = \frac{\sigma_y}{\rho}$$

**Light, stiff beam (rectangular solid section, fixed width, free height).** Bending stiffness is proportional to $EI$. For a square section of side $b$, $I = b^4/12$, so the stiffness constraint gives $b \propto (S^*L^3/E)^{1/4}$ and $A = b^2 \propto (S^*L^3/E)^{1/2}$. Mass is $m = \rho A L$, which gives

$$m \propto \frac{\rho}{E^{1/2}} \quad\Rightarrow\quad M_3 = \frac{E^{1/2}}{\rho}$$

**Light, strong beam (square section).** The strength constraint in bending gives $\sigma_{max} = M_b c/I \le \sigma_y$, which leads to $b^3 \propto M_b/\sigma_y$, $A \propto (M_b/\sigma_y)^{2/3}$ and

$$M_4 = \frac{\sigma_y^{2/3}}{\rho}$$

**Light, stiff plate (fixed width and length, free thickness $t$).** Plate bending stiffness scales with $Et^3$, so $t \propto E^{-1/3}$ and mass $\propto \rho E^{-1/3}$:

$$M_5 = \frac{E^{1/3}}{\rho}$$

**Light, strong plate.**

$$M_6 = \frac{\sigma_y^{1/2}}{\rho}$$

**Summary of common mass-minimizing indices**

| Component and loading | Stiffness-limited index | Strength-limited index |
| --- | --- | --- |
| Tie (tension) | $E/\rho$ | $\sigma_y/\rho$ |
| Beam (bending), solid square section | $E^{1/2}/\rho$ | $\sigma_y^{2/3}/\rho$ |
| Plate (bending) | $E^{1/3}/\rho$ | $\sigma_y^{1/2}/\rho$ |
| Column (buckling), solid section | $E^{1/2}/\rho$ | (not strength limited) |
| Thin-walled pressure vessel (yield before leak) |  | $\sigma_y/\rho$ |
| Spring (energy stored per unit mass or volume) |  | $\sigma_y^2/E\rho$ |
| Flywheel (energy per unit mass, rotational) |  | $\sigma_y/\rho$ |

These relations assume fixed section shape and geometry scaling, and ignore joints, buckling, and failure modes other than those named. [Inference: real designs often need several constraints checked simultaneously, and the most restrictive index governs.]

**Cost-based indices.** To minimize cost instead of mass, replace density with cost per unit volume $C_m\rho$, where $C_m$ is cost per kilogram. The light, stiff beam becomes $E^{1/2}/(C_m\rho)$. For AM, per-kilogram powder cost is only part of the cost, because machine time, build volume utilization, support removal, and post-processing often dominate. [Inference: raw feedstock price alone can mislead ranking for AM parts.]

**Thermal indices**

| Function | Objective | Index to maximize |
| --- | --- | --- |
| Thermal insulation (minimize heat flow, fixed thickness) | Minimize conductivity | $1/\lambda$ |
| Heat spreader or sink (maximize heat flow) | Maximize conductivity | $\lambda$ |
| Minimize thermal distortion | Minimize bending from gradient | $\lambda/\alpha_{th}$ (conductivity over expansion coefficient) |
| Thermal shock resistance | Maximize tolerable temperature change | $\sigma_f/(E\alpha_{th})$ |
| Thermal energy storage per unit volume | Maximize heat capacity | $\rho c_p$ |
| Transient heat (thermal diffusivity) | Fast or slow response | $\alpha = \lambda/(\rho c_p)$ |

**Electrical indices.** For a conductor carrying current with minimum mass, the index is $\sigma_e/\rho$ (conductivity over density). For minimal resistive loss in a fixed-geometry conductor, it is $\sigma_e$. For electrical insulation, it is resistivity and breakdown strength.

**Fracture and damage tolerance indices.** For a component that must tolerate a flaw without fracturing (minimize mass under a fixed load, fixed flaw size), the index is $K_{Ic}/\sigma_y$ for yield-before-break, and $K_{Ic}/\rho$ for a light, fracture-limited tie. For tolerance of a largest flaw of size $a_c$ under stress $\sigma$, $K_{Ic} \ge Y\sigma\sqrt{\pi a_c}$, and the stress that can be carried improves with $K_{Ic}$.

### Ashby Charts

**Definition.** An Ashby chart plots one material property against another on log-log axes, displaying each material family as an enclosing envelope (bubble) that spans the range of values for its members. Ashby charts are also called material property charts or material selection charts.

**Construction principles**

- **Log axes** compress the vast range of values and turn power laws into straight lines.
- **Families** (metals, polymers, ceramics, elastomers, foams, composites, natural materials) are drawn as shaded bubbles, with sub-classes inside.
- **Bubble size** reflects the spread of values within the class, caused by alloying, processing, porosity, and temperature.
- **Guidelines** of constant index are straight lines of known slope that can be slid across the chart.

**Common chart types**

| Chart | Axes | Typical use |
| --- | --- | --- |
| Modulus-density | $E$ versus $\rho$ | Light, stiff design |
| Strength-density | $\sigma_y$ versus $\rho$ | Light, strong design |
| Modulus-strength | $E$ versus $\sigma_y$ | Springs, elastic hinges, energy storage |
| Toughness-strength | $K_{Ic}$ versus $\sigma_y$ | Damage-tolerant design |
| Toughness-modulus | $K_{Ic}$ versus $E$ | Fracture-limited designs |
| Thermal conductivity-electrical resistivity | $\lambda$ versus $\rho_e$ | Thermal and electrical functions |
| Thermal conductivity-diffusivity | $\lambda$ versus $\alpha$ | Transient heat problems |
| Expansion-conductivity | $\alpha_{th}$ versus $\lambda$ | Dimensional stability |
| Modulus-cost | $E$ versus $C_m\rho$ | Cost-limited stiffness |
| Loss coefficient-modulus | $\eta_{loss}$ versus $E$ | Damping and vibration |
| Wear rate-hardness | Archard constant versus $H$ | Wear-resistant surfaces |
| Maximum service temperature-strength | $T_{max}$ versus $\sigma_y$ | High-temperature design |

**Guidelines for power-law indices.** For an index $M = E^{p}/\rho$ plotted on an $E$ versus $\rho$ chart, set $M = C$ constant and rearrange:

$$E = \left(C\rho\right)^{1/p} \quad\Rightarrow\quad \log E = \frac{1}{p}\log\rho + \frac{1}{p}\log C$$

The guideline is a straight line of slope $1/p$ on the log-log chart. Materials lying above and to the left of the line have a higher index.

| Index | Slope of guideline on $\log E$ versus $\log\rho$ chart |
| --- | --- |
| $E/\rho$ | 1 |
| $E^{1/2}/\rho$ | 2 |
| $E^{1/3}/\rho$ | 3 |

The same logic applies on the strength-density chart: $\sigma_y/\rho$ has slope 1, $\sigma_y^{2/3}/\rho$ has slope 3/2, and $\sigma_y^{1/2}/\rho$ has slope 2.

**Using the chart: step by step**

1. Choose the chart whose axes contain the properties in the index.
2. Draw the guideline of the required slope.
3. Slide it toward the upper-left (or to whichever direction improves the index) until a manageable number of candidates remain above it.
4. Overlay any constraint limits (vertical or horizontal lines) to remove materials that fail.
5. Read the surviving families and compare within them.

### Schematic Ashby Chart: Modulus versus Density

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 460" font-family="Arial, sans-serif" font-size="11">
<title>(svg_diagram) Schematic Ashby Chart: Young's Modulus vs Density</title>
<text x="350" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Schematic Ashby Chart: Modulus vs Density</text>
<rect x="80" y="50" width="580" height="340" fill="none" stroke="currentColor" />
<g stroke="#999" stroke-width="0.5" stroke-dasharray="2,3">
<line x1="80" y1="105" x2="660" y2="105" /><line x1="80" y1="160" x2="660" y2="160" /><line x1="80" y1="215" x2="660" y2="215" /><line x1="80" y1="270" x2="660" y2="270" /><line x1="80" y1="325" x2="660" y2="325" />
<line x1="177" y1="50" x2="177" y2="390" /><line x1="273" y1="50" x2="273" y2="390" /><line x1="370" y1="50" x2="370" y2="390" /><line x1="467" y1="50" x2="467" y2="390" /><line x1="563" y1="50" x2="563" y2="390" />
</g>
<ellipse cx="330" cy="365" rx="60" ry="22" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" opacity="0.8" />
<ellipse cx="415" cy="130" rx="55" ry="28" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" opacity="0.8" />
<ellipse cx="470" cy="100" rx="45" ry="22" fill="#d0e0e3" stroke="#134f5c" stroke-width="1.5" opacity="0.8" />
<ellipse cx="250" cy="200" rx="55" ry="32" fill="#f4cccc" stroke="#990000" stroke-width="1.5" opacity="0.8" />
<ellipse cx="270" cy="105" rx="48" ry="26" fill="#fff2cc" stroke="#b45f06" stroke-width="1.5" opacity="0.8" />
<ellipse cx="170" cy="325" rx="50" ry="26" fill="#ead1dc" stroke="#741b47" stroke-width="1.5" opacity="0.8" />
<ellipse cx="135" cy="255" rx="36" ry="24" fill="#d9d2e9" stroke="#351c75" stroke-width="1.5" opacity="0.8" />
<g fill="#222" font-weight="bold" text-anchor="middle">
<text x="330" y="369">Polymers</text>
<text x="415" y="134">Metals</text>
<text x="470" y="104">Ceramics</text>
<text x="250" y="204">Composites</text>
<text x="270" y="109">CFRP</text>
<text x="170" y="329">Foams</text>
<text x="135" y="259">Wood</text>
</g>
<line x1="95" y1="370" x2="480" y2="58" stroke="#1f4e79" stroke-width="2" stroke-dasharray="7,4" />
<text x="495" y="75" fill="#1f4e79" font-weight="bold">Guideline: E/ρ = C (slope 1)</text>
<g fill="currentColor" text-anchor="middle">
<text x="177" y="408">10²</text><text x="370" y="408">10³</text><text x="563" y="408">10⁴</text>
<text x="370" y="438">Density ρ (kg/m³, log scale)</text>
</g>
<g fill="currentColor" text-anchor="end">
<text x="72" y="329">0.01</text><text x="72" y="274">0.1</text><text x="72" y="219">1</text><text x="72" y="164">10</text><text x="72" y="109">100</text><text x="72" y="54">1000</text>
</g>
<text x="22" y="220" fill="currentColor" text-anchor="middle" transform="rotate(-90 22 220)">Young's modulus E (GPa, log scale)</text>
</svg>

**Note:** Family positions and sizes are schematic and only qualitative. Real charts (for example the Granta/Ansys materials charts) are built from databases and should be used for actual decisions. [Inference: the placement of ellipses here is illustrative, not measured.]

### Worked Example 1: Light, Stiff Beam

**Example**

Select a material for a lightweight bracket arm treated as a beam of square section, stiffness-limited, for a printable metal or polymer. All values are approximate and assumed for illustration.

**Step 1: translation.** Function: beam in bending. Objective: minimize mass. Constraint: bending stiffness at least $S^*$. Free variables: section side $b$ and material. Index from the derivation above:

$$M_3 = \frac{E^{1/2}}{\rho}$$

**Step 2: candidate data** (approximate handbook values; printed properties should be substituted in practice):

| Material | $E$ (GPa) | $\rho$ (kg/m³) | $E^{1/2}/\rho$ (GPa$^{1/2}$ per Mg/m³) |
| --- | --- | --- | --- |
| Ti-6Al-4V | 114 | 4430 | $\sqrt{114}/4.43 = 10.68/4.43 = 2.41$ |
| AlSi10Mg | 70 | 2670 | $\sqrt{70}/2.67 = 8.37/2.67 = 3.13$ |
| 316L | 195 | 8000 | $\sqrt{195}/8.0 = 13.96/8.0 = 1.75$ |
| IN718 | 200 | 8190 | $\sqrt{200}/8.19 = 14.14/8.19 = 1.73$ |
| PA12 (neat) | 1.6 | 1010 | $\sqrt{1.6}/1.01 = 1.265/1.01 = 1.25$ |
| CF-PA12 (short carbon fiber) | 6 | 1150 | $\sqrt{6}/1.15 = 2.449/1.15 = 2.13$ |

**Step 3: ranking.** By $M_3$: AlSi10Mg (3.13), Ti-6Al-4V (2.41), CF-PA12 (2.13), 316L (1.75), IN718 (1.73), PA12 (1.25).

**Step 4: relative mass.** Since $m \propto 1/M_3$, using 316L as reference: AlSi10Mg weighs about $1.75/3.13 \approx 0.56$ of the 316L beam, and Ti-6Al-4V about $1.75/2.41 \approx 0.73$.

**Step 5: supporting information.** Aluminum wins on the index, but screening on other requirements may change the ranking. If the bracket must operate above about 200 °C, AlSi10Mg loses strength and is eliminated. If it must resist seawater, Ti-6Al-4V or 316L is favored. If it must be electrically insulating, only the polymers remain. If minimum section thickness is limited by the process (for example wall thickness of about 0.4 to 1 mm for metal powder bed fusion), very thin optimal sections may not be printable and geometry constraints bound the solution. [Inference: the index ignores these considerations, which is why Stage 4 is necessary.]

**Output**

| Rank | Material | Index $M_3$ | Relative beam mass (316L = 1) |
| --- | --- | --- | --- |
| 1 | AlSi10Mg | 3.13 | about 0.56 |
| 2 | Ti-6Al-4V | 2.41 | about 0.73 |
| 3 | CF-PA12 | 2.13 | about 0.82 |
| 4 | 316L | 1.75 | 1.00 |
| 5 | IN718 | 1.73 | about 1.01 |
| 6 | PA12 | 1.25 | about 1.40 |

### Worked Example 2: Multiple Constraints and Combined Screening

**Example**

A heat-exchanger manifold must (a) carry an internal pressure giving a minimum yield strength requirement, (b) conduct heat well, (c) withstand 250 °C, and (d) be as light as possible. Assumed values for illustration.

**Step 1: screening.** Constraint (c) (service temperature 250 °C) eliminates most unreinforced polymers, including PA12 and PLA. Constraint (a) requires, say, $\sigma_y \ge 200$ MPa at temperature, which eliminates pure copper in the annealed state and weak aluminum conditions.

**Step 2: ranking with two indices.** Lightness under pressure gives $\sigma_y/\rho$, and thermal function gives $\lambda$ (maximize). Compute for candidates (approximate room-temperature printed values, assumed):

| Material | $\sigma_y$ (MPa) | $\rho$ (Mg/m³) | $\sigma_y/\rho$ | $\lambda$ (W/m·K) |
| --- | --- | --- | --- | --- |
| AlSi10Mg (as built) | 250 | 2.67 | 94 | 120 |
| CuCrZr (aged) | 350 | 8.9 | 39 | 320 |
| Ti-6Al-4V | 950 | 4.43 | 214 | 7 |
| 316L | 500 | 8.0 | 62 | 15 |

**Step 3: trade-off.** No single material wins both objectives: Ti-6Al-4V is best on strength-to-weight but has very low conductivity, CuCrZr is best thermally but heavy. AlSi10Mg sits on the Pareto front, since no other candidate is better on both criteria simultaneously. Candidates not on the Pareto front (here 316L is dominated by AlSi10Mg on both indices) can be eliminated. The final choice weighs the relative importance of mass versus thermal performance.

**Step 4: combined index (weighted scoring).** A normalized score combines criteria using weights $w_i$:

$$S_j = \sum_i w_i \frac{M_{ij}}{M_{i,max}}$$

With weights of 0.5 for $\sigma_y/\rho$ and 0.5 for $\lambda$, using maxima of 214 and 320:

- AlSi10Mg: $0.5(94/214) + 0.5(120/320) = 0.220 + 0.188 = 0.41$
- CuCrZr: $0.5(39/214) + 0.5(320/320) = 0.091 + 0.500 = 0.59$
- Ti-6Al-4V: $0.5(214/214) + 0.5(7/320) = 0.500 + 0.011 = 0.51$
- 316L: $0.5(62/214) + 0.5(15/320) = 0.145 + 0.023 = 0.17$

**Step 5: interpretation.** With equal weights, CuCrZr ranks first, but the result depends entirely on the chosen weights, so sensitivity analysis is needed. [Inference: weighted-sum scores hide non-linear trade-offs and depend on normalization, so use them to organize discussion rather than as definitive answers.] A check on service temperature at 250 °C would also reduce AlSi10Mg's strength, so temperature-dependent data must replace room-temperature values.

### Shape Factors and Geometry in AM

**Concept.** The performance of a section depends on both material and shape. The **shape factor** $\phi$ measures efficiency of a section relative to a solid square section of the same cross-sectional area $A$.

**Elastic bending shape factor**

$$\phi_B^e = \frac{4\pi I}{A^2}$$

where $I$ is the second moment of area. A solid circle has $\phi_B^e = \pi \cdot 4 \cdot (\pi r^4/4)/(\pi r^2)^2 = 1$. Thin-walled tubes and I-beams have larger values (commonly up to about 10 to 50 for practical sections, limited by local buckling).

**Strength-limited bending shape factor**

$$\phi_B^f = \frac{4\sqrt{\pi}\,Z}{A^{3/2}}$$

where $Z = I/y_{max}$ is the section modulus (resistance to failure in bending).

**Modified performance indices with shape.** For a light, stiff beam of fixed shape factor, the index becomes

$$M_3' = \frac{(\phi_B^e E)^{1/2}}{\rho}$$

and for a light, strong beam,

$$M_4' = \frac{(\phi_B^f \sigma_y)^{2/3}}{\rho}$$

so a material of modest properties in an efficient shape can match one with superior properties in an inefficient shape. This is the core reason topology optimization and lattice design matter in AM: they raise effective shape efficiency beyond what a conventional process can economically produce.

**Limits on shape factor.** Shape factor is bounded by local buckling, wall-thickness limits of the process, minimum feature size, powder removal from closed cavities, and support requirements. [Inference: the practical upper limit for a printed metal section depends on the machine's resolution and wall thickness minimum.]

**Cellular and lattice materials.** Lattices are a hybrid, a material and a structure. Gibson-Ashby scaling for relative properties with relative density $\rho^*/\rho_s$:

| Property | Stretching-dominated | Bending-dominated |
| --- | --- | --- |
| Modulus $E^*/E_s$ | $\approx C_1(\rho^*/\rho_s)$ | $\approx C_1(\rho^*/\rho_s)^2$ |
| Yield strength $\sigma^*/\sigma_{ys}$ | $\approx C_2(\rho^*/\rho_s)$ | $\approx C_2(\rho^*/\rho_s)^{3/2}$ |

Here $C_1$ and $C_2$ are geometry-dependent constants near 1. Stretching-dominated lattices (octet truss, for example) retain stiffness and strength far better as density falls. Bending-dominated lattices (for example foam-like structures) are compliant and absorb energy. On an Ashby chart, a lattice of a given base material traces a line from the solid's position toward lower density with a slope of 1 (stretching) or 2 (bending) on the $E$-$\rho$ chart. This fills gaps in the property space that no bulk material occupies, which is one of the key material-selection advantages of AM.

**Hybrid selection.** The choice becomes jointly over material, lattice topology, and relative density, constrained by process limits (minimum strut diameter, unsupported angles).

### Multi-Objective Selection and Trade-Offs

**Conflicting objectives.** Common AM conflicts: mass versus cost, stiffness versus toughness, strength versus ductility, printability versus performance.

**Methods for handling conflicts**

| Method | Idea | Caution |
| --- | --- | --- |
| Trade-off plot and Pareto front | Plot two objective values, keep non-dominated materials | Reveals choices but does not pick one |
| Penalty (exchange) function | Combine objectives into one using an exchange constant $\beta$, for example $Z = m + \beta C$ | Needs defensible exchange constant |
| Weighted scoring | Normalize criteria and sum with weights | Sensitive to weights and normalization |
| Decision matrix (Pugh) | Score candidates against a datum | Qualitative, subjective |
| Multi-attribute utility or AHP | Formal elicitation of preferences | Laborious, relies on expert input |

**Penalty function with exchange constant.** To combine mass $m$ and cost $C$ into one value:

$$Z = C + \alpha^* m$$

where $\alpha^*$ (currency per kilogram saved) is the exchange constant. It reflects the value placed on mass reduction (for example aerospace applications use a high value, consumer goods a low one). Minimizing $Z$ sets a line on the trade-off plot with slope determined by $\alpha^*$, and the tangent point identifies the best material.

### AM-Specific Selection Considerations

**Coupled selection.** The decision space in AM includes:

- **Material:** printable alloy, polymer, ceramic, or composite.
- **Process:** laser powder bed fusion (LPBF), electron beam powder bed fusion (EB-PBF), directed energy deposition (DED), wire-arc additive manufacturing (WAAM), binder jetting, material extrusion, vat photopolymerization, and others.
- **Orientation:** sets anisotropy, support need, surface finish, and build time.
- **Post-processing:** stress relief, hot isostatic pressing (HIP), heat treatment, machining, polishing, coatings.

**Properties must be process-specific.** The same nominal alloy differs among machines, parameter sets, powder lots, and orientations. Charts based on wrought data position AM materials only approximately. [Inference: AM material bubbles on published charts often widen downward because of porosity and anisotropy.]

**Additional screening criteria for AM**

| Criterion | Question |
| --- | --- |
| Printability | Is the alloy or polymer commercially available as validated feedstock? Is it crack-resistant under the process? |
| Minimum feature size and wall thickness | Can the required detail be resolved? |
| Support and overhang needs | Can supports be removed without damaging the part? |
| Build volume and throughput | Does the part fit, and what is the build time and cost? |
| Post-processing compatibility | Can the final properties be reached (heat treatment, HIP)? |
| Anisotropy | Are design-critical loads aligned with strong directions? |
| Defect sensitivity | Does fatigue or fracture dominate, making defects critical? |
| Powder reuse and handling | Are oxygen pickup and safety manageable? |
| Certification and qualification | Are allowables, standards, and regulatory approval available? |
| Sustainability | Recycled content, energy per part, end-of-life options |

**Weldability and printability maps.** For metals, hot cracking susceptibility correlates with freezing range and solidification path. Alloys such as 6061, 7075, and some nickel superalloys (for example Hastelloy X, CM247LC) are crack-prone in LPBF without modification, while near-eutectic or narrow-freezing-range alloys (AlSi10Mg, 316L, Ti-6Al-4V, IN625) are commonly printable. This printability filter is applied before property ranking. [Inference: printability depends on machine, parameters, and powder, so a crack-prone classification is a tendency, not an absolute.]

**Design allowables and variability.** Selection on mean values alone is risky. Use statistically derived design allowables (for example B-basis values) built from process-qualified data, and account for batch-to-batch scatter when comparing candidates whose index values differ by only a few percent.

**Sustainability and cost indices.** Embodied energy per kilogram, recycled fraction, and buy-to-fly ratio are added to the screening. AM typically lowers material waste for complex parts, but powder atomization and energy use can be significant. [Unverified: life-cycle comparisons between AM and conventional routes vary greatly by part and assumptions.]

### Software and Data Sources

**Tools and databases**

| Tool type | Examples | Use |
| --- | --- | --- |
| Commercial selection software | Ansys Granta Selector (formerly CES Selector), Ansys Granta EduPack | Interactive Ashby charts, indices, screening, and databases |
| Material property databases | MMPDS, Granta MI, MatWeb, NIST resources | Reference property data |
| AM-specific data | Manufacturer data sheets, NASA and ASTM AM materials datasets, qualified process databases | Printed-and-post-processed properties |
| Open-source scripting | Python with matplotlib, pandas, scipy, and Pareto-front utilities | Custom charts and screening |

**Building your own chart in Python** (illustrative outline): store properties in a table, plot with log-log axes, and draw guidelines using the relation $y = C x^{m}$. The guideline constant $C$ is found from a reference material lying on the desired line, and the line is then shifted by changing $C$.

```python
import numpy as np
import matplotlib.pyplot as plt

# Illustrative data: density (kg/m^3), modulus (GPa)
data = {
    "AlSi10Mg": (2670, 70),
    "Ti-6Al-4V": (4430, 114),
    "316L": (8000, 195),
    "IN718": (8190, 200),
    "PA12": (1010, 1.6),
    "CF-PA12": (1150, 6.0),
}

fig, ax = plt.subplots()
for name, (rho, E) in data.items():
    ax.scatter(rho, E)
    ax.annotate(name, (rho, E))

# Guideline for index M = E**0.5 / rho = C  ->  E = (C * rho)**2 (slope 2 in log-log)
rho_line = np.logspace(2.8, 4.0, 50)
C = 3.0 / 1000.0          # example level in GPa^0.5 per (kg/m^3)
E_line = (C * rho_line) ** 2
ax.plot(rho_line, E_line, "--")

ax.set_xscale("log")
ax.set_yscale("log")
ax.set_xlabel("Density (kg/m^3)")
ax.set_ylabel("Young's modulus (GPa)")
plt.show()
```

### Limitations and Pitfalls

- **Index validity.** Indices assume particular loading, fixed shape, and a single governing failure mode. Always check that the assumptions hold.
- **Property variability.** Ashby chart bubbles use ranges, and AM-specific variation may exceed those ranges.
- **Coupled requirements.** Fatigue, creep, corrosion, and fracture often control real failure, which the simple stiffness and strength indices do not address.
- **Scale effects.** Properties of thin sections and lattice struts can differ from bulk values because of surface roughness and relative defect size.
- **Joining and interfaces.** Selection of the material alone does not capture joint strength, fastener compatibility, or galvanic coupling.
- **Temperature dependence.** Room-temperature values can mislead for elevated-temperature or cryogenic service.
- **Bias toward familiar materials.** Screening against explicit requirements guards against defaulting to habitual choices.

### Summary Checklist

| Step | Action |
| --- | --- |
| 1 | State function, constraints, objective, and free variables |
| 2 | Identify rigid constraints and apply them to screen |
| 3 | Derive the performance index, including shape factor if geometry is free |
| 4 | Plot on the appropriate Ashby chart and apply the guideline |
| 5 | Filter by printability, feature size, orientation, and post-processing |
| 6 | Replace generic data with process-specific printed values and check variability |
| 7 | Resolve multi-objective conflicts with Pareto fronts or exchange constants |
| 8 | Verify with prototypes and qualification testing |

**Conclusion**

Material selection is a disciplined translation from requirements to numbers: function, constraint, objective, and free variables give a performance index, and Ashby charts make that index visible as a line of known slope on a log-log plot. The method compares families fast, separates material effects from geometry effects through shape factors, and exposes trade-offs through Pareto fronts and exchange constants. In additive manufacturing, it must be extended to a joint choice of material, process, orientation, and post-processing, evaluated with printed, post-processed, orientation-specific data, and filtered by printability, feature-size limits, and qualification requirements. Lattices and topology-optimized shapes add geometry as a design variable, which fills gaps in the property space that bulk materials cannot occupy.

**Related Topics**

- Gibson-Ashby scaling and lattice material design
- Topology optimization and design for additive manufacturing
- Printability assessment and crack susceptibility of alloys
- Statistical design allowables (A-basis and B-basis) for AM materials
- Multi-objective optimization and Pareto analysis
- Life-cycle assessment and sustainability of AM materials
- Process-structure-property relationships in AM metals and polymers
- Material qualification and certification standards for AM parts
- Functionally graded and multi-material selection