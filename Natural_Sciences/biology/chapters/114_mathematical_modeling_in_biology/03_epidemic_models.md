## Epidemic Models


### Overview

Epidemic models are mathematical frameworks describing the transmission dynamics of infectious disease through a population. Built primarily on compartmental differential-equation structures, they partition individuals into disease-status classes and model transitions between classes as a function of contact rates, transmission probability, and disease natural history, enabling forecasting, intervention evaluation, and threshold analysis.

### Foundational Compartmental Structure

**SIR model**: The canonical three-compartment model—Susceptible, Infected, Recovered:

$$\frac{dS}{dt} = -\beta SI, \quad \frac{dI}{dt} = \beta SI - \gamma I, \quad \frac{dR}{dt} = \gamma I$$

where $\beta$ is the transmission rate (contact rate × probability of transmission per contact) and $\gamma$ is the recovery rate (inverse of mean infectious period). Recovered individuals are assumed permanently immune.

**Basic reproduction number ($R_0$)**: $R_0 = \beta S_0/\gamma$, representing the expected number of secondary infections produced by a single infected individual in an otherwise fully susceptible population. $R_0 > 1$ predicts epidemic growth; $R_0 < 1$ predicts decline—the single most consequential threshold quantity in epidemic theory.

**Effective reproduction number ($R_t$)**: $R_t = R_0 \cdot (S(t)/N)$, tracking transmission potential as the susceptible fraction depletes over the course of an epidemic or as interventions/immunity reduce effective contact; the epidemic peaks when $R_t = 1$.

**Herd immunity threshold**: The susceptible fraction must fall below $1/R_0$ for the effective reproduction number to drop below 1, giving the herd immunity threshold $1 - 1/R_0$ as the minimum immune fraction (via infection or vaccination) required to prevent sustained transmission.

### Model Extensions

**SEIR model**: Adds an Exposed compartment representing infected-but-not-yet-infectious individuals, appropriate for diseases with a meaningful incubation period:

$$\frac{dS}{dt} = -\beta SI, \quad \frac{dE}{dt} = \beta SI - \sigma E, \quad \frac{dI}{dt} = \sigma E - \gamma I, \quad \frac{dR}{dt} = \gamma I$$

where $\sigma$ is the rate of progression from exposed to infectious (inverse of mean incubation period).

**SIS model**: Removes permanent immunity, returning recovered individuals to the susceptible pool—appropriate for diseases without lasting immunity (e.g., many bacterial STIs): $\frac{dS}{dt} = -\beta SI + \gamma I$, $\frac{dI}{dt} = \beta SI - \gamma I$. Unlike SIR, SIS models can reach an endemic equilibrium rather than eventual disease extinction.

**SIRS model**: Incorporates waning immunity, with recovered individuals returning to susceptible status at rate $\omega$, modeling diseases with temporary post-infection or post-vaccination immunity.

**Vaccination-extended models (SVIR/SEIRV)**: Add a Vaccinated compartment with vaccine-specific parameters for efficacy (reduction in susceptibility) and, for leaky vaccines, partial protection against transmission or severity rather than complete immunity.

**Age- and contact-structured models**: Replace the single well-mixed population assumption with an age-stratified contact matrix $\beta_{ij}$ describing transmission rates between age groups $i$ and $j$, substantially improving realism for diseases with strong age-dependent contact patterns (e.g., school-age transmission dynamics) at the cost of requiring detailed contact survey data.

**Network and agent-based models**: Represent individuals as nodes in a contact network rather than assuming homogeneous mixing, capturing super-spreading events, clustering, and heterogeneous contact structure that compartmental mean-field models cannot represent; typically implemented via stochastic simulation rather than closed-form ODEs.

### Epidemic Modeling Workflow

```mermaid
flowchart TD
    A[Characterize disease natural history] --> B[Select compartmental structure: SIR/SEIR/SIS/etc]
    B --> C[Estimate parameters: beta, gamma, sigma from case data]
    C --> D[Compute R0 and Rt]
    D --> E{R0 greater than 1?}
    E -->|No| F[Outbreak predicted to die out]
    E -->|Yes| G[Simulate epidemic trajectory]
    G --> H[Evaluate intervention scenarios]
    H --> I[Vaccination / distancing / isolation]
    I --> J[Recompute effective Rt under intervention]
    J --> K{Rt below 1 achieved?}
    K -->|No| H
    K -->|Yes| L[Intervention sufficient for control]
```

### Parameter Estimation Methods

**Early exponential growth rate fitting**: In the initial epidemic phase, $I(t) \approx I_0 e^{rt}$; fitting the observed exponential growth rate $r$ from case counts and combining with known generation interval distribution yields an $R_0$ estimate independent of full model fitting.

**Maximum likelihood / Bayesian fitting**: Fitting full compartmental model trajectories to case, hospitalization, or death time-series data via likelihood-based or Bayesian (e.g., MCMC) parameter estimation, typically required when growth-rate-only methods are insufficient (e.g., estimating time-varying $R_t$ throughout an epidemic rather than only its initial phase).

**Serial interval and generation time**: The serial interval (time between symptom onset in an infector-infectee pair) and generation time (time between infection events) are key inputs linking observed case growth rates to $R_0$ estimates, typically obtained from contact-tracing studies independent of the epidemic model itself.

### Practical Example: Vaccination Threshold Calculation

1. **Estimate $R_0$**: From early outbreak growth rate data, estimate $R_0$ for the pathogen of interest (e.g., $R_0 \approx 15$ for measles in a fully susceptible population, reflecting its high transmissibility).
2. **Compute herd immunity threshold**: $1 - 1/R_0$; for $R_0 = 15$, this gives a required immune fraction of approximately 93%, illustrating why highly transmissible diseases require very high vaccination coverage for herd protection.
3. **Adjust for vaccine efficacy**: If vaccine efficacy $VE < 1$ (imperfect protection), the required vaccination coverage $p_c$ satisfies $p_c \cdot VE \geq 1 - 1/R_0$, so $p_c \geq (1-1/R_0)/VE$—lower vaccine efficacy raises the coverage target proportionally.
4. **Incorporate heterogeneous mixing**: Age- or contact-structured extensions refine this uniform threshold estimate when vaccination coverage or contact rates vary substantially across subgroups, since the simple homogeneous-mixing threshold can understate or overstate the coverage actually needed in structured populations. [Inference: the direction and magnitude of this adjustment depends on the specific contact structure and coverage distribution and is typically assessed via structured-model simulation rather than a general formula.]

### Applications

- **Outbreak response and forecasting**: Real-time epidemic trajectory projection to inform public health resource allocation (hospital capacity, testing).
- **Intervention evaluation**: Quantitative comparison of non-pharmaceutical interventions (distancing, isolation, school closure) via their predicted effect on $R_t$.
- **Vaccination policy**: Determining coverage targets and prioritization strategies (age-targeted vs. uniform) to reach herd immunity thresholds efficiently.
- **Elimination and eradication planning**: Assessing whether sustained $R_t < 1$ is achievable and estimating time to elimination under specified control measures.

### Key Limitations and Challenges

- **Homogeneous mixing assumption**: Standard compartmental models assume uniform contact rates across the population, which can misrepresent transmission dynamics in populations with significant heterogeneity (super-spreading, assortative contact patterns), motivating network- or agent-based alternatives at increased computational and data cost.
- **Parameter uncertainty propagation**: $R_0$ and other key parameters estimated from limited early-outbreak data carry substantial uncertainty that propagates into projection uncertainty, particularly for novel pathogens lacking established natural history data.
- **Under-ascertainment and reporting bias**: Case-count-based model fitting is sensitive to changes in testing rates, reporting delays, and case definition changes over the course of an epidemic, which can distort inferred transmission dynamics if not explicitly modeled.
- **Behavioral feedback**: Standard models treat transmission parameters as fixed or externally imposed, while real-world contact behavior often changes endogenously in response to perceived epidemic severity—a feedback loop not captured by basic compartmental structures without explicit behavioral extension.

**Related Topics**

- Basic and effective reproduction number estimation methods
- Age- and contact-structured epidemic models
- Network-based and agent-based epidemic simulation
- Vaccination strategy optimization and prioritization
- Stochastic epidemic models and extinction probability
- Genomic epidemiology and phylodynamic inference