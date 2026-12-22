## Growth Curves

### Overview

A **growth curve** is a plot of microbial population size (cell number, biomass, or a proxy such as optical density) against time in a closed system. In a **batch culture**, a fixed volume of medium is inoculated and no nutrients are added and no wastes removed. The population therefore passes through characteristic phases as the environment changes. Growth curves are used to quantify fitness, compare strains and conditions, determine antibiotic effects, optimize fermentations, and model food spoilage.

By convention, the y-axis is plotted on a **logarithmic scale** (log₁₀ or ln of cell number or OD), so that exponential growth appears as a straight line.

**Key Points**

- A classical batch growth curve has four phases: lag, exponential (log), stationary, and death. Many authors add an accelerating phase between lag and exponential and a decelerating phase between exponential and stationary.
- During exponential growth, $\ln N$ increases linearly with time and the slope is the specific growth rate $\mu$.
- Generation time $g$ and $\mu$ are related by $g = \ln 2/\mu$.
- Three growth parameters are usually extracted: lag time ($\lambda$), maximum specific growth rate ($\mu_{max}$), and carrying capacity or maximum density ($K$ or $A$).
- OD measures total biomass (live and dead), while plate counts measure only culturable cells, so the two can diverge in stationary and death phases.
- Behavior varies by organism, medium, temperature, and inoculum history.

---

### The Phases of a Batch Growth Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img">
<title>Phases of the Bacterial Growth Curve (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Phases of the Bacterial Growth Curve (svg_diagram)</text>
<line x1="80" y1="350" x2="660" y2="350" stroke="#333" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="350" stroke="#333" stroke-width="2" />
<text x="370" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Time</text>
<text x="24" y="205" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222" transform="rotate(-90 24 205)">log10 cell number</text>
<path d="M80 315 C130 315 160 314 195 308 C230 250 270 160 320 118 C350 100 400 96 450 98 C500 104 540 140 650 235" fill="none" stroke="#2b6cb0" stroke-width="4" />
<g stroke="#999" stroke-width="1" stroke-dasharray="4 4">
<line x1="195" y1="60" x2="195" y2="350" />
<line x1="320" y1="60" x2="320" y2="350" />
<line x1="460" y1="60" x2="460" y2="350" />
</g>
<line x1="195" y1="308" x2="320" y2="118" stroke="#c05621" stroke-width="2" stroke-dasharray="6 3" />
<text x="262" y="215" font-family="sans-serif" font-size="11" fill="#c05621" transform="rotate(-56 262 215)">slope = mu_max</text>
<g font-family="sans-serif" font-size="13" fill="#222" text-anchor="middle">
<text x="137" y="80">Lag</text>
<text x="257" y="80">Exponential</text>
<text x="390" y="80">Stationary</text>
<text x="560" y="80">Death</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#555" text-anchor="middle">
<text x="137" y="96">adaptation</text>
<text x="257" y="96">balanced growth</text>
<text x="390" y="96">growth ≈ death</text>
<text x="560" y="96">net viability loss</text>
</g>
</svg>

#### Lag Phase

- **Definition**: Period after inoculation in which cell number does not increase appreciably. Cells are metabolically active; they may increase in size and mass.
- **Causes**:
  - Adaptation to a new medium (induction of catabolic enzymes, transporters, and biosynthetic pathways).
  - Repair of damage from prior stress or storage.
  - Rebuilding of ribosomes and cofactor pools.
  - Dilution of intracellular metabolites or signals after transfer.
- **Factors that lengthen lag**:
  - Inoculum taken from stationary or old cultures, or from a different carbon source.
  - A large nutritional or temperature shift (for example, a cold-stored culture warmed to 37 °C).
  - Stressors such as sublethal antibiotics, acid, or osmotic shock.
  - Very small inocula, in which individual cell lag times (heterogeneity) dominate. Population lag reflects the distribution of single-cell lag times.
- **Factors that shorten lag**: inoculating exponential-phase cells into the same pre-warmed medium may effectively eliminate lag.

#### Exponential (Logarithmic) Phase

- Cells divide at a constant rate. The population doubles every generation time $g$.
- Growth is **balanced**: cell composition (RNA, protein, DNA per cell) is approximately constant.
- Exponential-phase cells are physiologically uniform and are usually the preferred source for experiments, for example transformation, physiology assays, and antibiotic susceptibility testing.
- Many antibiotics (such as β-lactams) are most effective against actively dividing cells.

#### Stationary Phase

- Net growth stops. Cell numbers plateau because growth and death balance, or because division ceases.
- **Triggers**:
  - Depletion of an essential nutrient (carbon, nitrogen, phosphate, or a trace element).
  - Accumulation of inhibitory metabolites (for example, organic acids that lower pH; ethanol).
  - Oxygen limitation in dense aerobic cultures.
  - Space or crowding effects in some settings.
- **Physiology** (example for *E. coli*; details vary by organism):
  - The alternative sigma factor **RpoS (σˢ)** and the **stringent response** (alarmone (p)ppGpp) reprogram transcription.
  - Cells become smaller (reductive division), more compact, and more resistant to heat, oxidation, and antibiotics.
  - Quorum-sensing signals can accumulate and influence gene expression, biofilm formation, and virulence factors.
  - Some species form **endospores** (for example, *Bacillus*) or secrete secondary metabolites (for example, *Streptomyces* antibiotics).

#### Death (Decline) Phase

- The number of viable cells falls, often approximately exponentially, as starvation, toxic products, and cell lysis accumulate.
- OD may remain nearly constant because dead cells still scatter light, so viable counts and OD can disagree.
- A **long-term stationary phase** can follow: a small subpopulation survives for weeks to years, sometimes supported by recycling nutrients from lysed cells. Mutants with a growth advantage in stationary phase (GASP phenotype) can arise and take over.
- Some cells may enter **viable but non-culturable (VBNC)** states, in which they appear alive by stains or activity but do not form colonies on standard media.

---

### Mathematical Description

#### Exponential Growth

For $n$ generations from an initial population $N_0$:

$$N_t = N_0 \cdot 2^{n}, \qquad n = \frac{t}{g}$$

In continuous form:

$$N_t = N_0\, e^{\mu t}$$



$$\mu = \frac{\ln N_t - \ln N_0}{t}, \qquad g = \frac{\ln 2}{\mu}$$

Using base-10 logarithms:

$$n = \frac{\log_{10} N_t - \log_{10} N_0}{0.301}$$

The units of $\mu$ are reciprocal time (h⁻¹, min⁻¹), and $\mu$ is calculated with natural logarithms. Convert carefully: $\mu_{(\log_{10})} = \mu/2.303$ is a different quantity (sometimes called the "growth rate constant" $k$).

#### Population Growth Equation Forms

| Form | Equation | Use |
| --- | --- | --- |
| Exponential | $dN/dt = \mu N$ | Unlimited growth (exponential phase) |
| Logistic | $dN/dt = rN(1 - N/K)$ | Growth that saturates at carrying capacity $K$ |
| Monod | $\mu = \mu_{max}\,S/(K_s + S)$ | Growth rate as a function of limiting substrate $S$ |
| Yield | $Y_{X/S} = \Delta X/\Delta S$ | Biomass produced per substrate consumed |

Combining Monod kinetics and yield, biomass and substrate in a batch culture are described by:

$$\frac{dX}{dt} = \mu_{max}\frac{S}{K_s+S}X, \qquad \frac{dS}{dt} = -\frac{1}{Y_{X/S}}\frac{dX}{dt}$$

The maximum biomass is approximately $X_{max} \approx X_0 + Y_{X/S}S_0$, where $S_0$ is the initial limiting substrate concentration. This explains why final cell density scales with the initial concentration of the limiting nutrient while $\mu_{max}$ is largely independent of it (when $S_0 \gg K_s$).

#### Sigmoidal Growth Models (Primary Models)

Because real curves are sigmoidal on a log scale, empirical models are fit to data. With $y = \ln(N/N_0)$, $A$ the asymptote, $\mu_m$ the maximum specific rate, and $\lambda$ the lag time:

**Modified Gompertz (Zwietering et al.):**

$$y(t) = A\exp\left\{-\exp\left[\frac{\mu_m e}{A}(\lambda - t)+1\right]\right\}$$

**Modified logistic (Zwietering et al.):**

$$y(t) = \frac{A}{1+\exp\left[\frac{4\mu_m}{A}(\lambda - t)+2\right]}$$

**Baranyi–Roberts model** (mechanistic, with an adjustment function $\alpha(t)$ representing the physiological state of the inoculum):

$$\frac{dN}{dt} = \mu_{max}\,\alpha(t)\left(1 - \frac{N}{N_{max}}\right)N$$

where $\alpha(t) = q(t)/(1+q(t))$ and $q$ is the concentration of a hypothetical critical substance that grows exponentially at rate $\mu_{max}$. The **lag** emerges as

$$\lambda = \frac{\ln(1 + 1/q_0)}{\mu_{max}}$$

where $q_0$ is the initial physiological state. The product $h_0 = \mu_{max}\lambda$ is a dimensionless "work to be done" that is often constant for a given inoculum history when only the environment changes (this is a modeling result; it holds under the model's assumptions).

**Geometric lag-time definition**: The lag $\lambda$ is commonly defined as the time at which the tangent to the curve at its steepest point (maximum slope on the $\ln N$ plot) intersects the initial baseline $\ln N_0$:

$$\lambda = t_{m} - \frac{y_m - y_0}{\mu_{max}}$$

where $t_m$ and $y_m$ are the time and log-population at the inflection point.

---

### Measuring and Plotting Growth

| Method | Measures | Strengths | Limitations |
| --- | --- | --- | --- |
| **Optical density (OD₆₀₀)** | Turbidity | Fast, non-destructive, automatable | Counts dead cells; nonlinear above roughly OD 0.4–0.6 on many spectrophotometers; cell size and shape change readings |
| **Viable plate count (CFU/mL)** | Culturable cells | Direct count of live, colony-forming cells | Slow, labor-intensive; clumps undercount; VBNC cells missed |
| **Direct microscopic count** | Total cells | Quick estimate | Cannot distinguish live from dead without stains |
| **Flow cytometry** | Particles, viability stains | High-throughput single-cell data | Instrument required |
| **Dry weight / protein** | Biomass | Reflects mass | Not cell number |
| **Metabolic proxies** | ATP, O₂ uptake, CO₂ | Real-time potential | Indirect |
| **qPCR** | DNA copies | Species-specific | Counts DNA of dead cells too |

**Practical OD guidance**

- Always subtract a medium blank measured in the same plate or cuvette type.
- Dilute dense samples into the linear range and multiply back.
- Calibrate OD against CFU or dry weight for each organism and instrument, because the relationship depends on cell size, shape, and instrument optics.
- In a **plate reader**, the effective path length depends on well volume, so readings are not directly comparable with cuvette OD without conversion.

---

### Extracting Parameters from Data

#### Manual Linear Method

1. Plot $\ln(\text{OD})$ or $\ln(\text{CFU})$ versus time.
2. Identify the linear (exponential) region, normally at least 4–5 consecutive points.
3. Fit a straight line; the slope is $\mu$ and $g = \ln 2/\mu$.
4. Estimate lag from the intersection of this line with the initial baseline.

#### Computational Example

The following script generates synthetic data from a logistic-with-lag model, then fits the Zwietering modified Gompertz model and also estimates $\mu_{max}$ with a sliding-window linear regression.

```python
import numpy as np
from scipy.optimize import curve_fit

# ---- synthetic data (hours, OD600) ----
rng = np.random.default_rng(0)
t = np.arange(0, 12.5, 0.5)
mu_true, lam_true, N0, K = 0.9, 2.0, 0.01, 1.2
# simple lag + logistic growth, simulated deterministically
y_true = np.where(t < lam_true, np.log(N0),
                  np.log(N0) + np.log(K / N0) / (1 + np.exp(-mu_true * (t - lam_true - 3.5)))
                  )
od = np.exp(y_true) * np.exp(rng.normal(0, 0.03, size=t.size))

# ---- modified Gompertz fit on y = ln(OD / OD0) ----
y = np.log(od / od[0])

def gompertz(t, A, mu, lam):
    return A * np.exp(-np.exp(mu * np.e / A * (lam - t) + 1))

p0 = [y.max(), 0.5, 1.0]
popt, _ = curve_fit(gompertz, t, y, p0=p0, maxfev=10000)
A, mu_m, lam = popt
print(f"Gompertz fit: A={A:.2f}, mu_max={mu_m:.3f} 1/h, lag={lam:.2f} h")
print(f"Doubling time at mu_max: {np.log(2)/mu_m:.2f} h")

# ---- sliding-window linear regression for mu_max ----
def max_slope(t, y, window=5):
    best = (-np.inf, None)
    for i in range(len(t) - window + 1):
        slope, intercept = np.polyfit(t[i:i + window], y[i:i + window], 1)
        if slope > best[0]:
            best = (slope, (t[i], t[i + window - 1]))
    return best

slope, span = max_slope(t, y)
print(f"Sliding window: mu_max={slope:.3f} 1/h over t={span[0]:.1f}-{span[1]:.1f} h")
```

**Output**

The exact values depend on the random noise and starting guesses, so the output below is illustrative of the pattern rather than guaranteed numbers:



```
Gompertz fit: A=4.6, mu_max=0.8, lag=2.9 h
Doubling time at mu_max: 0.87 h
Sliding window: mu_max=0.9 1/h over t=5.0-7.0 h
```

**Interpretation**: The two estimators typically agree within noise. The Gompertz fit gives a smoothed $\mu_{max}$ and lag; the sliding window is model-free but sensitive to window size and noise. Always inspect the fit visually, and note that the Gompertz and logistic models can slightly over- or under-estimate $\mu_{max}$ depending on curve asymmetry.

---

### Worked Examples

**Example 1: Generations and doubling time**

A culture grows from $5.0\times10^{4}$ to $8.0\times10^{7}$ CFU/mL in 6 h of exponential growth.

$$n = \frac{\log_{10}(8.0\times10^{7}) - \log_{10}(5.0\times10^{4})}{0.301} = \frac{7.903 - 4.699}{0.301} = 10.64$$



$$g = \frac{360\ \text{min}}{10.64} = 33.8\ \text{min}, \qquad \mu = \frac{\ln 2}{g} = \frac{0.693}{0.564\ \text{h}} = 1.23\ \text{h}^{-1}$$

**Example 2: Predicting a time to reach a target density**

If $g = 25$ min and $N_0 = 10^{3}$ cells/mL, with no lag, how long to reach $10^{9}$ cells/mL?

$$n = \log_2(10^{6}) = 19.93, \qquad t = n\cdot g = 19.93\times25 \approx 498\ \text{min} \approx 8.3\ \text{h}$$

In practice, lag and stationary-phase transition would extend this time and cap the density. [Inference: the true time depends on the medium's capacity to support $10^{9}$ cells/mL.]

**Example 3: Estimating final density from substrate**

If $S_0 = 2\ \text{g/L}$ glucose and $Y_{X/S} = 0.5\ \text{g dry weight/g glucose}$:

$$X_{max} \approx Y_{X/S}\cdot S_0 = 0.5 \times 2 = 1.0\ \text{g/L}$$

(assuming glucose is the limiting nutrient and ignoring the small initial biomass).

---

### Diauxic and Other Non-Classical Curves

#### Diauxic Growth

When two carbon sources are present, many bacteria consume the preferred one first. The growth curve shows two exponential phases separated by a **secondary lag**.

- In *E. coli*, glucose is preferred over lactose. High glucose lowers cAMP, so cAMP–CRP is inactive and the *lac* operon is not fully expressed. After glucose is exhausted, cAMP rises, the *lac* operon is induced (when allolactose is present), and growth resumes on lactose at a slower rate.
- This is an example of **catabolite repression** and was classically described by Monod.

```mermaid
flowchart LR
    A["Glucose + lactose present"] --> B["Growth on glucose: cAMP low, lac operon repressed"]
    B --> C["Glucose depleted"]
    C --> D["Secondary lag: cAMP rises, lac operon induced"]
    D --> E["Second exponential phase on lactose"]
    E --> F["Stationary phase"]
```

#### Other Deviations

| Pattern | Explanation |
| --- | --- |
| **Multiple plateaus** | Sequential use of different nutrients, or subpopulations with different strategies |
| **Biphasic death** | Heterogeneous population, for example susceptible cells plus tolerant persisters |
| **Shoulders in killing curves** | Initial resistance before inactivation accelerates (common in thermal or disinfectant inactivation) |
| **Tailing in killing curves** | Resistant subpopulations or protective aggregates |
| **No lag** | Exponential-phase inoculum transferred into identical pre-warmed medium |
| **Extended lag in sublethal stress** | Cells repairing damage before dividing; seen with antibiotics, acid, or freezing |
| **Cell clumping or biofilm** | OD may not track cell number; need dispersal or alternative assays |

---

### Continuous and Fed-Batch Culture

Batch growth curves contrast with systems that hold cells in a steady state.

- **Chemostat**: Fresh medium is added at flow rate $F$ and culture is removed at the same rate in a vessel of volume $V$. The dilution rate is $D = F/V$.

$$\frac{dX}{dt} = (\mu - D)X$$

At steady state $\mu = D$, so the experimenter sets the growth rate through $D$. The limiting nutrient concentration at steady state is

$$\bar{S} = \frac{K_s D}{\mu_{max} - D}$$

If $D > D_{crit} = \mu_{max}S_0/(K_s+S_0)$, cells are washed out.

- **Turbidostat**: Dilution is controlled to hold turbidity constant, maintaining cells in exponential phase at high growth rate.
- **Fed-batch**: Nutrient is added progressively to extend the exponential phase and increase final yield, widely used in industrial fermentation.

---

### Factors Influencing Curve Shape

| Factor | Effect on curve |
| --- | --- |
| **Temperature** | Rate follows cardinal temperatures (minimum, optimum, maximum); $\mu_{max}$ is highest near the optimum, and lag can lengthen near extremes |
| **pH** | Extreme pH slows growth and prolongs lag; acid-producing species may self-limit by lowering pH |
| **Oxygen** | Aerobes limited by dissolved O₂ at high density (diffusion/transfer limits); anaerobes inhibited by O₂ |
| **Nutrient quality** | Richer media raise $\mu_{max}$ and $K$; the nutrient source also affects lag |
| **Inoculum size and state** | Smaller or stressed inocula increase lag; exponential-phase inocula minimize it |
| **Osmolarity / water activity** | High solute lowers $\mu_{max}$ and extends lag |
| **Inhibitors** | Antibiotics, preservatives, bacteriophages alter lag, $\mu_{max}$, and plateau |
| **Culture vessel and mixing** | Aeration, shaking speed, and flask geometry influence oxygen transfer |

---

### Applications

- **Antibiotic susceptibility testing**: Growth curves in the presence of a drug reveal bacteriostatic effects (slower $\mu$, longer lag) versus bactericidal effects (decline in CFU). Time–kill curves plot log CFU against time at several drug concentrations.
- **Phenotyping and screening**: Plate-reader curves (OD over time in 96- or 384-well plates) compare mutants and conditions, using $\mu_{max}$, lag, and area under the curve as fitness metrics.
- **Food safety and predictive microbiology**: Primary models (Baranyi, Gompertz) and secondary models (effect of temperature, pH, water activity on $\mu_{max}$ and $\lambda$) predict pathogen growth during storage.
- **Industrial fermentation**: Timing of induction, harvest, and feed strategies is set by growth phase.
- **Experimental evolution**: Changes in lag, rate, and yield track adaptation over serial transfers.
- **Water and environmental microbiology**: Growth responses to nutrient pulses help characterize oligotrophs versus copiotrophs.

---

### Common Pitfalls

- **Using the wrong logarithm**: $\mu$ is computed from natural logarithms; mixing in $\log_{10}$ values without conversion gives rates off by a factor of 2.303.
- **Fitting outside the exponential region**: Including lag or deceleration points underestimates $\mu_{max}$.
- **Ignoring OD nonlinearity**: At high density, OD underestimates cell mass, which flattens the apparent exponential phase.
- **Subtracting no blank, or a mismatched blank**: Medium color and condensation on plate lids introduce systematic offsets.
- **Equating OD plateau with stationary phase viability**: OD may remain high during death phase.
- **Overgeneralizing parameters**: $\mu_{max}$, lag, and carrying capacity are properties of a strain *in a specific condition and inoculum state*.
- **Small-inoculum variability**: With few cells, stochastic differences in individual lag times cause large replicate-to-replicate variation.
- **Over-interpreting single-model fits**: Different models can fit the same data well but yield different parameter values; report the model used.

---

**Conclusion**

Growth curves condense the dynamic physiology of a bacterial population into a small set of interpretable parameters: lag time, maximum specific growth rate, and carrying capacity. The classical four phases reflect adaptation, balanced exponential growth, nutrient or waste limitation with stress-induced physiological reprogramming, and eventual loss of viability. Quantitative analysis relies on logarithmic transformation, appropriate measurement methods, and either linear or sigmoidal model fitting. Interpretation should always account for how the population was measured, the history of the inoculum, and the environment. Values and behavior vary by organism, strain, and conditions.

**Related Topics**

- Binary fission and the bacterial cell cycle
- Monod kinetics, yield coefficients, and continuous culture (chemostat, turbidostat)
- Primary and secondary predictive microbiology models (Baranyi, Gompertz, Ratkowsky)
- Stationary-phase physiology: RpoS, (p)ppGpp, and the stringent response
- Persisters, antibiotic tolerance, and time–kill curves
- Quorum sensing and population-density-dependent gene regulation
- Catabolite repression, the *lac* operon, and diauxie
- Viable but non-culturable cells and cell viability assays
- High-throughput phenotyping with microplate readers
- Archaeal growth physiology in extreme environments