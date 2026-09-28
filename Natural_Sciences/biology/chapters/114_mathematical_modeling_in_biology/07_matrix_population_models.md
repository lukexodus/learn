## Matrix Population Models

### Overview

Matrix population models represent structured populations—divided into discrete age classes, life stages, or size categories—using linear algebra, projecting population composition forward in discrete time steps via a projection matrix that encodes stage-specific survival and reproduction rates. This framework extends simple unstructured growth models by capturing how population dynamics depend on demographic structure, not just total abundance.

### Core Formalism

**Population vector**: Population structure at time $t$ is represented as a vector $\mathbf{n}_t = (n_1, n_2, ..., n_k)^T$, where each $n_i$ is the abundance in age/stage class $i$.

**Projection equation**: Population structure advances via matrix multiplication:

$$\mathbf{n}_{t+1} = A\mathbf{n}_t$$

where $A$ is the population projection matrix encoding transition, survival, and fecundity rates between classes.

**Leslie matrix (age-structured)**: For age-structured populations, the projection matrix has a specific form: the top row contains age-specific fecundities $F_i$ (offspring produced by age class $i$ surviving to the next census), and the subdiagonal contains age-specific survival probabilities $P_i$ (probability of surviving from age class $i$ to $i+1$):

$$A = \begin{pmatrix} F_1 & F_2 & F_3 & \cdots & F_k \\ P_1 & 0 & 0 & \cdots & 0 \\ 0 & P_2 & 0 & \cdots & 0 \\ \vdots & & \ddots & & \vdots \\ 0 & \cdots & 0 & P_{k-1} & 0 \end{pmatrix}$$

**Lefkovitch matrix (stage-structured)**: Generalizes the Leslie matrix to permit individuals to remain in the same stage across a time step (diagonal survival-within-stage entries) or skip stages, appropriate when transitions depend on developmental stage or size rather than strict chronological age, common in organisms with variable growth rates (many plants, fish, invertebrates).

### Asymptotic Population Behavior

**Dominant eigenvalue ($\lambda_1$)**: The largest eigenvalue (in magnitude) of the projection matrix $A$ gives the asymptotic population growth rate: as $t \to \infty$, $\mathbf{n}_{t+1}/\mathbf{n}_t \to \lambda_1$. $\lambda_1 > 1$ indicates asymptotic population growth, $\lambda_1 = 1$ indicates stationary population size, and $\lambda_1 < 1$ indicates asymptotic decline.

**Stable stage/age distribution**: The right eigenvector $\mathbf{w}$ associated with $\lambda_1$ gives the stable stage distribution—the proportional class composition the population converges toward regardless of initial structure, provided the matrix is irreducible and primitive (technical conditions generally satisfied by biologically realistic life cycles).

**Reproductive value**: The left eigenvector $\mathbf{v}$ associated with $\lambda_1$ gives each class's reproductive value—its expected relative contribution to future population growth, used to identify which age/stage classes contribute disproportionately to population growth and are therefore priority targets for management or conservation intervention.

**Transient dynamics and damping ratio**: Before reaching the stable stage distribution, populations starting from non-stable initial structure exhibit transient fluctuations; the damping ratio $\rho = \lambda_1/|\lambda_2|$ (ratio of dominant to subdominant eigenvalue magnitude) quantifies how quickly these transients decay, with larger damping ratios indicating faster convergence to stable structure.

### Matrix Model Analysis Workflow

```mermaid
flowchart TD
    A[Define life cycle stages/ages] --> B[Estimate stage-specific survival and fecundity]
    B --> C[Construct projection matrix A]
    C --> D[Compute dominant eigenvalue lambda1]
    D --> E{lambda1 greater than 1?}
    E -->|Yes| F[Population growing asymptotically]
    E -->|No| G[Population declining asymptotically]
    F --> H[Compute stable stage distribution]
    G --> H
    H --> I[Compute reproductive values]
    I --> J[Sensitivity/elasticity analysis]
    J --> K[Identify priority stages for management]
```

### Perturbation Analysis

**Sensitivity analysis**: Quantifies the absolute change in $\lambda_1$ resulting from a small absolute change in a given matrix element $a_{ij}$:

$$s_{ij} = \frac{\partial \lambda_1}{\partial a_{ij}} = \frac{v_i w_j}{\mathbf{v}^T\mathbf{w}}$$

where $v_i$ and $w_j$ are the corresponding left and right eigenvector elements, directly linking sensitivity to reproductive value and stable stage structure.

**Elasticity analysis**: Quantifies the proportional change in $\lambda_1$ resulting from a proportional change in matrix element $a_{ij}$:

$$e_{ij} = \frac{a_{ij}}{\lambda_1}s_{ij}$$

Elasticities sum to 1 across all matrix elements, and unlike sensitivities, are directly comparable across parameters of different biological units (survival probabilities vs. fecundity rates), making elasticity analysis the standard tool for identifying which vital rates most strongly influence population growth rate—commonly used to prioritize conservation or management interventions (e.g., whether protecting adult survival or boosting juvenile recruitment would more effectively increase $\lambda_1$).

### Practical Example: Conservation Prioritization via Elasticity Analysis

1. **Construct stage-structured matrix**: Build a Lefkovitch matrix for a long-lived species (e.g., a sea turtle) with stages such as eggs/hatchlings, juveniles, subadults, and breeding adults, using field-estimated survival and fecundity rates for each stage.
2. **Compute $\lambda_1$**: Determine whether the population is currently projected to grow, decline, or remain stable under current vital rates.
3. **Perform elasticity analysis**: Calculate elasticities for all survival and fecundity matrix elements.
4. **Interpret results**: For many long-lived, late-maturing species, elasticity analysis reveals that $\lambda_1$ is most sensitive to adult survival rather than fecundity or juvenile survival, since adults contribute to population growth over many years, a finding that has strongly influenced conservation strategies (e.g., turtle excluder devices reducing adult bycatch mortality) rather than focusing solely on nest protection efforts. [Inference: the specific stage of highest elasticity varies by species life history and must be determined empirically for each case rather than assumed from general life-history category.]
5. **Evaluate management scenarios**: Simulate proposed interventions (e.g., increased adult survival via reduced fishing bycatch) by modifying the corresponding matrix element and recomputing $\lambda_1$ to quantify projected population-level benefit.

### Applications

- **Conservation biology**: Population viability analysis and identification of life-history stages most critical to population persistence, directly informing management resource allocation.
- **Fisheries management**: Age-structured stock assessment models projecting population response to different harvest strategies targeting specific age classes.
- **Invasive species control**: Identifying which life stage (e.g., seed bank, juvenile, reproductive adult) elasticity analysis flags as most impactful for control efforts, optimizing limited management resources.
- **Human demography**: Historical and continuing use in age-structured human population projection, the original application domain from which Leslie matrix methodology was developed.

### Key Limitations and Challenges

- **Density independence**: Standard matrix population models assume constant vital rates independent of population density, an approximation that breaks down as populations approach carrying capacity or experience strong density-dependent competition, requiring density-dependent matrix model extensions for such cases.
- **Environmental stochasticity**: Deterministic matrix models use fixed vital rates, while real vital rates vary across years due to environmental conditions; stochastic matrix models incorporating year-to-year vital rate variation typically yield lower long-run stochastic growth rates than the deterministic mean-rate prediction, an important distinction for realistic extinction risk assessment.
- **Parameter estimation demands**: Constructing an accurate projection matrix requires stage-specific survival and fecundity estimates, often demanding extensive mark-recapture or long-term monitoring data that may be unavailable for many species, particularly those that are rare or difficult to observe.
- **Discrete time and stage assumptions**: Matrix models assume discrete census intervals and clearly definable stage classes; species with continuous or ambiguous stage transitions may be poorly represented by discrete-stage matrix structure without careful stage-boundary definition.

**Related Topics**

- Sensitivity and elasticity analysis for vital rate prioritization
- Stochastic matrix models and environmental variability
- Density-dependent population projection models
- Integral projection models for continuously varying traits (e.g., size)
- Population viability analysis and extinction risk assessment
- Leslie matrix historical development and human demography applications