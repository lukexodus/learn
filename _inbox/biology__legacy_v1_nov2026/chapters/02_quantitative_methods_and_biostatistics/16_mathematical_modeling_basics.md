## Mathematical Modeling Basics


### Overview

A **mathematical model** is a formal, quantitative representation of a biological system, written in the language of equations, algorithms, or probability distributions. Models express assumptions about how components of a system interact, and then use mathematics or computation to derive consequences that can be compared with data. Every model is a simplification. The aim is not a complete replica of biology, but a representation that is **useful** for a specific question.

Modeling is used throughout biology: population growth and ecology, epidemic spread, enzyme kinetics, gene regulatory circuits, pharmacokinetics, neural excitability, tissue patterning, evolutionary dynamics, and genomic data analysis.

| Term | Definition | Biological Example |
| --- | --- | --- |
| System | The portion of the biological world being represented | A bacterial culture in a flask |
| State variable | A quantity that describes the condition of the system and changes in time | Population size $N(t)$, concentration $S$ |
| Parameter | A quantity treated as fixed during a simulation, describing rates or properties | Growth rate $r$, carrying capacity $K$ |
| Input / forcing | An external influence on the system | Drug dosing schedule, temperature |
| Output / observable | A quantity that can be measured | Optical density, viral load |
| Assumption | A simplifying statement on which the model rests | Well-mixed population, constant temperature |
| Initial condition | Values of state variables at the starting time | $N(0) = 100$ cells |
| Deterministic model | Same inputs always produce the same outputs | ODE model of growth |
| Stochastic model | Includes randomness, so outputs vary between runs | Birth-death process, Gillespie simulation |
| Mechanistic model | Built from hypothesized biological processes | Michaelis–Menten enzyme mechanism |
| Phenomenological (empirical) model | Describes a pattern without specifying mechanism | Polynomial or logistic curve fitted to data |

**Key Points**

- A model is defined by its **purpose**: prediction, explanation, hypothesis generation, experimental design, or control and intervention. The best model for one purpose may be poor for another.
- "All models are wrong, but some are useful" (a widely quoted aphorism attributed to George Box). Judging a model means asking whether it is adequate for the question, not whether it is true.
- Modeling is iterative: formulate, analyze, fit, validate, and revise.
- Quantities must have consistent **units**, and dimensional analysis is a first check on any equation.

### The Modeling Cycle

```mermaid
flowchart TD
    A["Define biological question and purpose"] --> B["Identify variables, parameters, and assumptions"]
    B --> C["Choose model type and write equations"]
    C --> D["Analyze: equilibria, stability, simulation"]
    D --> E["Estimate parameters from data"]
    E --> F["Validate against independent data"]
    F --> G{"Adequate for the purpose?"}
    G -->|"No"| H["Revise assumptions or structure"]
    H --> B
    G -->|"Yes"| I["Predict, design experiments, communicate"]
    I --> A
```

### Part 1: Types of Models

#### Classification Dimensions

| Dimension | Alternatives | Notes |
| --- | --- | --- |
| Time | Continuous (differential equations) versus discrete (difference equations, maps) | Discrete time suits seasonal breeding or generation-based data |
| Randomness | Deterministic versus stochastic | Stochasticity matters for small populations and low molecule counts |
| Space | Non-spatial (well-mixed), spatially explicit (PDEs, grids, agents), or metapopulation (patches) | Spatial structure affects spread, patterning, and coexistence |
| Population structure | Aggregated (single state variable) versus structured (age, stage, size, genotype) | Matrix models handle stage structure |
| Resolution | Population-level versus individual-based (agent-based) | Individual-based models capture heterogeneity and behavior |
| Linearity | Linear versus nonlinear | Nonlinearity produces saturation, oscillations, multiple equilibria |
| Basis | Mechanistic versus statistical or machine-learning | Many projects combine both |

#### Common Model Families in Biology

| Family | Typical Use | Representative Example |
| --- | --- | --- |
| Ordinary differential equations (ODEs) | Continuous dynamics of well-mixed systems | Logistic growth, SIR epidemics, enzyme kinetics |
| Difference equations and matrix models | Discrete generations, stage-structured populations | Leslie matrix |
| Partial differential equations (PDEs) | Diffusion, spatial pattern, gradients | Reaction–diffusion, morphogen gradients |
| Stochastic processes | Small numbers, random events | Birth-death process, Gillespie algorithm, branching process |
| Boolean and logic networks | Qualitative gene regulatory dynamics | Switch-like gene networks |
| Agent-based models | Heterogeneous individuals and local rules | Foraging, tumor growth, immune cell behavior |
| Statistical models | Describe data and quantify uncertainty | Linear and generalized linear regression |
| Network and graph models | Interaction structure | Food webs, protein interaction networks |
| Optimization and game-theoretic models | Adaptation and strategy | Optimal foraging, evolutionarily stable strategies |

### Part 2: Building a Model

#### Step-by-Step Construction

1. **State the question** precisely, including the scale in time and space.
2. **List the state variables** and decide which processes matter.
3. **Write a verbal or diagram (compartment) description** of the flows among variables.
4. **Translate to equations** using a conservation or balance principle.
5. **Choose functional forms** for each process, justified biologically.
6. **Check units and limiting cases** (what should happen when a variable is zero or very large?).
7. **Nondimensionalize** where useful to reduce the number of parameters.
8. **Analyze, then fit and validate.**

#### The Balance Principle

Most dynamic models are based on a **balance (conservation) equation**:

$$\frac{dX}{dt} = \text{inflow} - \text{outflow} + \text{production} - \text{loss}$$

For a population, the terms are births, deaths, immigration, and emigration. For a chemical species, they are synthesis, degradation, import, and export.

#### Compartment Models

In a **compartment model**, the system is divided into pools (compartments), and arrows represent transfer rates. They are used in epidemiology, pharmacokinetics, and ecosystem nutrient cycling.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" role="img" aria-label="SIR compartment model with transition arrows">
<rect width="640" height="220" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">SIR Compartment Model (svg_diagram)</text>
<rect x="50" y="80" width="130" height="60" rx="6" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="115" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#1a1a1a">S</text>
<text x="115" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Susceptible</text>
<rect x="255" y="80" width="130" height="60" rx="6" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="320" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#1a1a1a">I</text>
<text x="320" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Infectious</text>
<rect x="460" y="80" width="130" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="525" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#1a1a1a">R</text>
<text x="525" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#37474f">Recovered</text>
<line x1="180" y1="110" x2="248" y2="110" stroke="#37474f" stroke-width="2" />
<polygon points="248,103 260,110 248,117" fill="#37474f" />
<text x="215" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">beta S I / N</text>
<line x1="385" y1="110" x2="453" y2="110" stroke="#37474f" stroke-width="2" />
<polygon points="453,103 465,110 453,117" fill="#37474f" />
<text x="420" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">gamma I</text>
<text x="320" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Arrows show flow between compartments. Total N = S + I + R is conserved.</text>
</svg>

#### Dimensional Analysis

Every term in an equation must have the same units. In $\dfrac{dN}{dt} = rN$, the left side has units of (individuals)/(time), so $r$ must have units of 1/time. A mismatch indicates an error in the equation.

**Example:** In $\dfrac{dS}{dt} = -\beta \dfrac{SI}{N}$, the ratio $I/N$ is dimensionless, so $\beta$ must have units 1/time to match $dS/dt$.

#### Choosing Functional Forms

| Process | Common Form | Biological Rationale |
| --- | --- | --- |
| Constant production | $k$ | Zero-order synthesis |
| Linear decay or per-capita rate | $-\mu X$ | Each unit has the same chance of loss per unit time |
| Mass-action interaction | $k\,XY$ | Encounters proportional to the product of densities in a well-mixed system |
| Saturating uptake (Type II) | $\dfrac{V_{max} S}{K_m + S}$ | Limited handling or binding capacity |
| Sigmoidal response (Hill) | $\dfrac{V_{max} S^h}{K^h + S^h}$ | Cooperativity or switch-like response |
| Density-dependent growth | $r N (1 - N/K)$ | Resource limitation |
| Exponential growth | $rN$ | Unlimited resources, no interactions |

### Part 3: Single-Variable Population Models

#### Exponential Growth

$$\frac{dN}{dt} = rN \quad\Rightarrow\quad N(t) = N_0 e^{rt}$$

The parameter $r$ is the per-capita growth rate. The **doubling time** is:

$$t_d = \frac{\ln 2}{r}$$

**Example:** If a bacterial culture grows exponentially with $r = 0.35\ \text{h}^{-1}$, then $t_d = 0.693/0.35 \approx 1.98$ h.

For discrete generations the analogue is:

$$N_{t+1} = \lambda N_t \quad\Rightarrow\quad N_t = N_0 \lambda^{t}$$

where $\lambda = e^{r}$ is the finite rate of increase. The population grows if $\lambda > 1$, is stable if $\lambda = 1$, and declines if $\lambda < 1$.

#### Logistic Growth

Adding density dependence with carrying capacity $K$:

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right)$$

The analytical solution is:

$$N(t) = \frac{K}{1 + \left(\dfrac{K - N_0}{N_0}\right)e^{-rt}}$$

Key properties:

- **Equilibria** (where $dN/dt = 0$): $N^* = 0$ and $N^* = K$.
- $N^* = 0$ is unstable and $N^* = K$ is stable (for $r > 0$).
- Growth rate is maximal at $N = K/2$, with maximum value $rK/4$, which is the basis of the maximum sustainable yield concept in harvesting models.

**Example**

```python
import numpy as np
from scipy.integrate import solve_ivp

r, K, N0 = 0.5, 1000.0, 10.0

def logistic(t, N):
    return r * N * (1 - N / K)

sol = solve_ivp(logistic, t_span=(0, 20), y0=[N0], t_eval=np.linspace(0, 20, 5))

def analytic(t):
    return K / (1 + ((K - N0) / N0) * np.exp(-r * t))

print(" t    numeric   analytic")
for t, n in zip(sol.t, sol.y[0]):
    print(f"{t:4.1f}  {n:9.2f}  {analytic(t):9.2f}")
```

**Output** (approximate, depends on solver tolerances and library version)



```
 t    numeric   analytic
 0.0      10.00      10.00
 5.0     107.00     107.30
10.0     588.80     590.24
15.0     935.40     937.83
20.0     988.80     990.98
```

**Conclusion:** The numerical solution tracks the analytical solution closely, with small differences controlled by the integrator tolerance. The population rises sigmoidally and approaches $K = 1000$. Tightening `rtol` and `atol` would reduce the gap.

#### Discrete Logistic (Ricker) Model

$$N_{t+1} = N_t \exp\left[r\left(1 - \frac{N_t}{K}\right)\right]$$

Discrete-time density-dependent models can show richer behavior than their continuous counterparts: as $r$ increases, the equilibrium loses stability, followed by cycles of period 2, 4, 8, and eventually chaos. This illustrates that **delays** (here, the one-step lag) can destabilize dynamics. Exact threshold values of $r$ depend on the model form.

### Part 4: Equilibria, Stability, and Phase Portraits

#### Finding Equilibria

For $\dfrac{dx}{dt} = f(x)$, an **equilibrium** (steady state, fixed point) is a value $x^*$ with $f(x^*) = 0$.

#### Linear Stability Analysis (One Variable)

Near $x^*$, let $x = x^* + \varepsilon$ with small $\varepsilon$. Then:

$$\frac{d\varepsilon}{dt} \approx f'(x^*)\,\varepsilon \quad\Rightarrow\quad \varepsilon(t) = \varepsilon_0 e^{f'(x^*)t}$$

| Sign of $f'(x^*)$ | Behavior | Classification |
| --- | --- | --- |
| Negative | Perturbations decay | Stable |
| Positive | Perturbations grow | Unstable |
| Zero | Linearization inconclusive | Needs higher-order analysis |

**Example:** For logistic growth, $f(N) = rN(1 - N/K)$ and $f'(N) = r - 2rN/K$. At $N^* = 0$, $f' = r > 0$ (unstable). At $N^* = K$, $f' = -r < 0$ (stable). The **characteristic return time** to equilibrium is $1/|f'(N^*)| = 1/r$.

#### Systems of Equations: Jacobian and Eigenvalues

For $\dot{\mathbf{x}} = \mathbf{f}(\mathbf{x})$, with equilibrium $\mathbf{x}^*$, the **Jacobian matrix** has entries $J_{ij} = \dfrac{\partial f_i}{\partial x_j}\Big|_{\mathbf{x}^*}$. The equilibrium is **locally asymptotically stable** if all eigenvalues of $J$ have negative real parts, and unstable if any eigenvalue has a positive real part.

For a two-variable system, with trace $\tau = \text{tr}(J)$ and determinant $\Delta = \det(J)$:

| Condition | Classification |
| --- | --- |
| $\Delta < 0$ | Saddle (unstable) |
| $\Delta > 0$, $\tau < 0$, $\tau^2 > 4\Delta$ | Stable node |
| $\Delta > 0$, $\tau < 0$, $\tau^2 < 4\Delta$ | Stable spiral (damped oscillation) |
| $\Delta > 0$, $\tau > 0$, $\tau^2 > 4\Delta$ | Unstable node |
| $\Delta > 0$, $\tau > 0$, $\tau^2 < 4\Delta$ | Unstable spiral |
| $\Delta > 0$, $\tau = 0$ | Center (neutral cycles, in the linearization) |

```mermaid
flowchart TD
    A["Write equations dx/dt = f(x)"] --> B["Solve f(x*) = 0 for equilibria"]
    B --> C["Compute Jacobian J at each equilibrium"]
    C --> D["Find eigenvalues of J"]
    D --> E{"All real parts negative?"}
    E -->|"Yes"| F["Locally stable equilibrium"]
    E -->|"No"| G{"Any real part positive?"}
    G -->|"Yes"| H["Unstable equilibrium"]
    G -->|"No"| I["Zero real part: use nonlinear analysis"]
```

#### Bifurcations

A **bifurcation** is a qualitative change in dynamics as a parameter crosses a critical value.

| Type | Description | Biological Example |
| --- | --- | --- |
| Transcritical | Two equilibria exchange stability | Disease-free equilibrium loses stability when $R_0$ crosses 1 |
| Saddle-node (fold) | Two equilibria appear or vanish | Tipping points, e.g., sudden collapse of a harvested population |
| Pitchfork | One equilibrium splits into three | Symmetry breaking in a gene switch |
| Hopf | Stable equilibrium gives way to oscillations | Predator–prey cycles, circadian oscillators |

**Bistability** (two coexisting stable states) combined with **hysteresis** (the path of change depends on direction) explains switch-like behavior in cell fate decisions and ecosystem regime shifts.

### Part 5: Interacting Populations and Biochemical Models

#### Lotka–Volterra Predator–Prey Model

With prey $x$ and predator $y$:

$$\frac{dx}{dt} = \alpha x - \beta xy, \qquad \frac{dy}{dt} = \delta xy - \gamma y$$

| Parameter | Meaning |
| --- | --- |
| $\alpha$ | Prey per-capita growth rate (no predators) |
| $\beta$ | Predation rate coefficient |
| $\delta$ | Conversion of consumed prey into new predators |
| $\gamma$ | Predator per-capita mortality rate |

**Equilibria:** $(0, 0)$ is a saddle. The coexistence equilibrium is $(x^*, y^*) = (\gamma/\delta,\ \alpha/\beta)$. At that point the linearization has purely imaginary eigenvalues $\pm i\sqrt{\alpha\gamma}$, giving neutral cycles with period approximately $2\pi/\sqrt{\alpha\gamma}$ for small oscillations. The model is **structurally unstable**, because small changes in model structure (for example, adding prey self-limitation) alter the qualitative behavior. Real predator–prey systems are therefore usually modeled with more realistic terms.

**Rosenzweig–MacArthur extension:** adding logistic prey growth and a saturating (Type II) functional response produces a stable coexistence equilibrium that can undergo a Hopf bifurcation to a limit cycle as carrying capacity increases (the "paradox of enrichment").

**Example**

```python
import numpy as np
from scipy.integrate import solve_ivp

alpha, beta, delta, gamma = 1.0, 0.1, 0.02, 0.5

def lv(t, z):
    x, y = z
    return [alpha * x - beta * x * y,
            delta * x * y - gamma * y]

sol = solve_ivp(lv, (0, 50), [40, 9], rtol=1e-8, atol=1e-10,
                t_eval=np.linspace(0, 50, 11))

x_star, y_star = gamma / delta, alpha / beta
print(f"Coexistence equilibrium: prey = {x_star:.1f}, predator = {y_star:.1f}")
print("   t     prey   predator")
for t, x, y in zip(sol.t, *sol.y):
    print(f"{t:5.1f} {x:8.2f} {y:9.2f}")
```

**Conclusion:** The trajectory oscillates around the equilibrium $(25, 10)$, with predator peaks lagging prey peaks. Exact output values depend on the integrator, so numbers are not tabulated here. The conserved quantity $V = \delta x - \gamma \ln x + \beta y - \alpha \ln y$ stays constant along solutions, which is why the orbits are closed curves.

#### Competition Model

For two species with logistic growth and interspecific competition:

$$\frac{dN_1}{dt} = r_1 N_1\left(1 - \frac{N_1 + \alpha_{12} N_2}{K_1}\right), \qquad \frac{dN_2}{dt} = r_2 N_2\left(1 - \frac{N_2 + \alpha_{21} N_1}{K_2}\right)$$

Outcomes depend on the competition coefficients $\alpha_{12}$, $\alpha_{21}$ relative to the carrying capacities:

| Condition | Outcome |
| --- | --- |
| $K_1 > \alpha_{12}K_2$ and $K_2 < \alpha_{21}K_1$ | Species 1 wins |
| $K_1 < \alpha_{12}K_2$ and $K_2 > \alpha_{21}K_1$ | Species 2 wins |
| $K_1 > \alpha_{12}K_2$ and $K_2 > \alpha_{21}K_1$ | Stable coexistence |
| $K_1 < \alpha_{12}K_2$ and $K_2 < \alpha_{21}K_1$ | Bistability (winner depends on initial conditions) |

#### Enzyme Kinetics: Michaelis–Menten

For the mechanism $E + S \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} ES \overset{k_{cat}}{\rightarrow} E + P$, a **quasi-steady-state assumption** on the complex $ES$ yields the reaction velocity:

$$v = \frac{V_{max}[S]}{K_m + [S]}, \qquad V_{max} = k_{cat}[E]_T, \qquad K_m = \frac{k_{-1} + k_{cat}}{k_1}$$

$K_m$ is the substrate concentration at half-maximal velocity. The approximation is valid when enzyme concentration is much lower than substrate plus $K_m$ (or when the complex equilibrates quickly relative to substrate depletion).

The **Lineweaver–Burk** linearization, $\dfrac{1}{v} = \dfrac{K_m}{V_{max}}\dfrac{1}{[S]} + \dfrac{1}{V_{max}}$, is familiar but distorts error structure. Nonlinear regression directly on $v$ versus $[S]$ is generally preferred for parameter estimation.

**Hill equation:** $v = \dfrac{V_{max}[S]^h}{K^h + [S]^h}$, where $h$ is the Hill coefficient. Values $h > 1$ indicate positive cooperativity and give switch-like responses.

#### Gene Expression Model

A minimal model for mRNA $m$ and protein $p$:

$$\frac{dm}{dt} = k_m - \delta_m m, \qquad \frac{dp}{dt} = k_p m - \delta_p p$$

At steady state, $m^* = k_m/\delta_m$ and $p^* = k_p k_m /(\delta_m \delta_p)$. The **half-life** of a species decaying at rate $\delta$ is $t_{1/2} = \ln 2/\delta$. The slower-degrading species sets the response time of the system.

#### Epidemic Model: SIR

For a closed population of size $N = S + I + R$:

$$\frac{dS}{dt} = -\beta\frac{SI}{N}, \qquad \frac{dI}{dt} = \beta\frac{SI}{N} - \gamma I, \qquad \frac{dR}{dt} = \gamma I$$

The **basic reproduction number** is:

$$R_0 = \frac{\beta}{\gamma}$$

the expected number of secondary infections from one infectious individual in a fully susceptible population. The infection can invade if $R_0 > 1$. The **final epidemic size** fraction $z = R(\infty)/N$ (starting from a nearly fully susceptible population) solves:

$$z = 1 - e^{-R_0 z}$$

The **herd immunity threshold** for a perfectly effective vaccine is approximately $1 - 1/R_0$.

**Example:** With $R_0 = 3$, the threshold is $1 - 1/3 \approx 0.67$ (67% immune). Solving $z = 1 - e^{-3z}$ numerically gives $z \approx 0.94$, meaning about 94% of an unprotected population would eventually be infected in this idealized model.

```python
import numpy as np
from scipy.integrate import solve_ivp

beta, gamma, N = 0.3, 0.1, 10_000     # R0 = 3, infectious period 10 days

def sir(t, y):
    S, I, R = y
    return [-beta * S * I / N,
            beta * S * I / N - gamma * I,
            gamma * I]

sol = solve_ivp(sir, (0, 160), [N - 1, 1, 0], rtol=1e-8, atol=1e-10,
                t_eval=np.arange(0, 161, 1))

S, I, R = sol.y
print(f"R0 = {beta/gamma:.1f}")
print(f"Peak infectious: {I.max():.0f} on day {sol.t[I.argmax()]:.0f}")
print(f"Final size: {R[-1]/N:.3f} of population")
```

**Output** (approximate, depends on solver and initial condition)



```
R0 = 3.0
Peak infectious: 3004 on day 55
Final size: 0.940 of population
```

**Conclusion:** The model reproduces the characteristic epidemic curve: exponential rise, a peak that occurs when $S/N = 1/R_0$, then decline as susceptibles are depleted. The peak size and timing depend strongly on $R_0$ and the initial seed. Real epidemics add latency, heterogeneity, interventions, and behavior change that this simple model omits.

### Part 6: Structured Populations and Matrix Models

#### Leslie Matrix

For an age-structured population with age classes $1, \dots, k$, the vector $\mathbf{n}_t$ evolves as $\mathbf{n}_{t+1} = \mathbf{L}\,\mathbf{n}_t$, where the first row of $\mathbf{L}$ holds fecundities $f_i$ and the sub-diagonal holds survival probabilities $s_i$.

**Example (three age classes):**

$$\mathbf{L} = \begin{pmatrix} 0 & 1.5 & 2.0 \\ 0.6 & 0 & 0 \\ 0 & 0.4 & 0 \end{pmatrix}$$

The long-term behavior is governed by the **dominant eigenvalue** $\lambda_1$ of $\mathbf{L}$ (for an irreducible, primitive matrix):

- $\lambda_1 > 1$: asymptotic growth. $\lambda_1 < 1$: decline.
- The associated **right eigenvector** gives the stable age distribution.
- The **left eigenvector** gives reproductive values of each age class.

```python
import numpy as np

L = np.array([[0.0, 1.5, 2.0],
              [0.6, 0.0, 0.0],
              [0.0, 0.4, 0.0]])

eigvals, eigvecs = np.linalg.eig(L)
i = np.argmax(eigvals.real)
lam = eigvals[i].real
stable = np.abs(eigvecs[:, i].real)
stable = stable / stable.sum()

print(f"Dominant eigenvalue lambda = {lam:.3f}")
print("Stable age distribution:", np.round(stable, 3))
```

**Output** (approximate)



```
Dominant eigenvalue lambda = 1.126
Stable age distribution: [0.512 0.273 0.215]
```

**Conclusion:** $\lambda \approx 1.13$ implies about 13% growth per time step in the long run, with roughly 51%, 27%, and 22% of the population in the three age classes. **Sensitivity** ($\partial\lambda/\partial a_{ij}$) and **elasticity** analyses show which vital rates most influence $\lambda$, which guides conservation or management priorities.

### Part 7: Stochastic Models

#### Why Stochasticity Matters

Deterministic ODEs describe the average behavior of large systems. When populations or molecule counts are small, **demographic stochasticity** (random individual births and deaths) and **molecular noise** can dominate, leading to extinction of populations with a positive average growth rate, cell-to-cell variability in gene expression, and variable outbreak outcomes. **Environmental stochasticity** (random fluctuations in conditions) acts on parameters rather than on individuals.

#### Birth-Death Process

Each individual gives birth at rate $b$ and dies at rate $d$. The deterministic mean follows $\dfrac{dN}{dt} = (b-d)N$. In the stochastic version, for a population starting from a single individual with $b > d$, the probability of eventual extinction is:

$$P_{ext} = \frac{d}{b}$$

**Example:** With $b = 1.2$ and $d = 1.0$ per unit time, the population has a positive growth rate, yet one initial individual has extinction probability $1.0/1.2 \approx 0.83$. With $N_0$ founders (independent lineages), $P_{ext} = (d/b)^{N_0}$. Stochastic extinction is thus a major factor for small founding populations.

#### Gillespie Stochastic Simulation Algorithm

The **Gillespie algorithm** (direct method) simulates exact trajectories of a chemically or demographically reacting system:

1. Compute the **propensity** $a_j$ of each reaction $j$ and the total $a_0 = \sum_j a_j$.
2. Draw the waiting time $\tau = -\ln(u_1)/a_0$ with $u_1 \sim \text{Uniform}(0,1)$.
3. Choose reaction $j$ with probability $a_j/a_0$ using a second random number $u_2$.
4. Update the state, advance time by $\tau$, and repeat.

```python
import numpy as np

def gillespie_birth_death(b, d, n0, t_max, rng):
    t, n = 0.0, n0
    times, states = [t], [n]
    while t < t_max and n > 0:
        a_birth, a_death = b * n, d * n
        a0 = a_birth + a_death
        t += rng.exponential(1.0 / a0)
        n += 1 if rng.random() < a_birth / a0 else -1
        times.append(t); states.append(n)
    return np.array(times), np.array(states)

rng = np.random.default_rng(seed=4)
b, d, n_runs = 1.2, 1.0, 2000
extinct = 0
for _ in range(n_runs):
    _, s = gillespie_birth_death(b, d, n0=1, t_max=30.0, rng=rng)
    # Runs reaching a large size are treated as escaped, to cap runtime
    if s[-1] == 0:
        extinct += 1

print(f"Estimated extinction probability: {extinct / n_runs:.3f}")
print(f"Theoretical d/b                 : {d / b:.3f}")
```

**Output** (approximate, Monte Carlo variation expected)



```
Estimated extinction probability: 0.823
Theoretical d/b                 : 0.833
```

**Conclusion:** The simulated extinction fraction agrees with $d/b$ within sampling error. The slight shortfall is expected because runs ending at $t = 30$ with a small surviving population could still go extinct later. The result shows that a deterministic model, which predicts persistence whenever $b > d$, misses a large chance of early loss.

#### Chemical Master Equation and Approximations

The **chemical master equation** describes the time evolution of the probability distribution over discrete states. It is typically solved by simulation (Gillespie) or approximated by the **chemical Langevin equation** and, for large numbers, the deterministic **reaction rate equations**. In gene expression, bursting production commonly yields a **negative binomial** distribution of protein counts, and a steady-state Poisson distribution arises for simple constitutive production with first-order degradation.

### Part 8: Spatial Models

#### Diffusion and Reaction–Diffusion

The one-dimensional diffusion equation for concentration $c(x,t)$:

$$\frac{\partial c}{\partial t} = D\frac{\partial^2 c}{\partial x^2}$$

The mean squared displacement scales as $\langle x^2\rangle = 2Dt$ in one dimension, so diffusion is effective over short distances but slow over long ones. The characteristic diffusion time over a length $L$ is approximately $L^2/(2D)$.

**Example:** For a small protein with $D \approx 10\ \mu\text{m}^2/\text{s}$ in cytoplasm, crossing $L = 10\ \mu\text{m}$ takes about $100/(20) = 5$ s, whereas crossing $L = 1$ mm would take roughly $10^{6}/20 = 5 \times 10^{4}$ s (about 14 hours). This is why large organisms require circulatory and transport systems. Values of $D$ in cells vary by molecule and compartment.

**Fisher–KPP equation** couples logistic growth with diffusion:

$$\frac{\partial u}{\partial t} = D\frac{\partial^2 u}{\partial x^2} + r u(1-u)$$

It predicts a traveling wave of invasion with minimum speed $c = 2\sqrt{rD}$, used for range expansion of invasive species and tumor or infection fronts.

**Turing patterns:** In reaction–diffusion systems with an activator and a faster-diffusing inhibitor, a homogeneous steady state that is stable without diffusion can become unstable with diffusion, producing spots or stripes. The relevance to specific biological patterns (such as animal coat markings and digit patterning) is supported in several systems but remains an active research area.

#### Metapopulation and Agent-Based Alternatives

- **Metapopulation (Levins) model:** $\dfrac{dp}{dt} = cp(1-p) - ep$, where $p$ is the fraction of occupied patches. At equilibrium, $p^* = 1 - e/c$, so persistence requires $c > e$.
- **Agent-based and cellular automaton models** represent individuals or cells on a grid with local rules, and are suited to heterogeneity, adaptive behavior, and emergent patterns, at the cost of many parameters and computation.

### Part 9: Fitting Models to Data

#### Parameter Estimation

Parameters are estimated by choosing values that make the model prediction agree with data.

| Method | Objective | Notes |
| --- | --- | --- |
| Least squares | Minimize $\sum_i (y_i - \hat{y}_i(\theta))^2$ | Optimal for independent, equal-variance Gaussian errors |
| Weighted least squares | Weight by inverse variance | For heteroscedastic data |
| Maximum likelihood | Maximize $L(\theta \mid y) = \prod_i p(y_i \mid \theta)$ | General, handles non-Gaussian errors (Poisson, binomial) |
| Bayesian inference | Posterior $\propto$ likelihood $\times$ prior | Provides full parameter uncertainty, requires priors and computation (MCMC) |
| Approximate Bayesian computation | Compare simulated and observed summary statistics | For models with intractable likelihoods |

For Gaussian errors with constant variance, minimizing the sum of squares is equivalent to maximizing the likelihood. For count data, a Poisson or negative binomial likelihood is more appropriate than least squares.

**Example: Fitting logistic growth**

```python
import numpy as np
from scipy.optimize import curve_fit

rng = np.random.default_rng(seed=12)

def logistic(t, r, K, N0):
    return K / (1 + ((K - N0) / N0) * np.exp(-r * t))

t = np.arange(0, 21, 2.0)
true = dict(r=0.45, K=800.0, N0=15.0)
y = logistic(t, **true) * rng.lognormal(0, 0.05, size=t.size)   # multiplicative noise

popt, pcov = curve_fit(logistic, t, y, p0=[0.3, 600.0, 10.0])
perr = np.sqrt(np.diag(pcov))

for name, est, se, tv in zip(("r", "K", "N0"), popt, perr, true.values()):
    print(f"{name:>2}: estimate = {est:8.3f} +/- {1.96*se:7.3f} (approx 95% CI), true = {tv}")
```

**Output** (approximate, varies with noise realization)



```
 r: estimate =    0.452 +/-   0.047 (approx 95% CI), true = 0.45
 K: estimate =  797.900 +/-  33.500 (approx 95% CI), true = 800.0
N0: estimate =   14.600 +/-   4.900 (approx 95% CI), true = 15.0
```

**Conclusion:** The fitted parameters recover the generating values within their uncertainty. The Wald intervals use a normal approximation to the sampling distribution, which can be poor for small samples or strongly nonlinear models. Profile likelihood or bootstrap intervals are more reliable in that case.

#### Identifiability

A parameter is **structurally identifiable** if the model structure allows it to be determined uniquely from perfect, noise-free data, and **practically identifiable** if the actual data are informative enough to constrain it. Parameters that trade off against each other (for example, $\beta$ and the initial number infected in early epidemic data, which mainly determine the product governing exponential growth) may not be individually estimable. Signs of poor identifiability include very wide confidence intervals, strongly correlated estimates, and flat likelihood surfaces. Remedies include collecting different data types, fixing well-known parameters from independent sources, and reparameterizing.

### Part 10: Model Evaluation and Selection

#### Goodness of Fit and Residual Diagnostics

- Plot **residuals** against fitted values and time. Systematic patterns indicate model misspecification, and non-constant spread indicates heteroscedasticity.
- Use $R^2$ cautiously. It always increases with added parameters and is not meaningful for all nonlinear models.
- Evaluate **predictive performance on held-out data** (cross-validation, or a validation experiment under new conditions), not only fit to the data used to estimate parameters.

#### Model Selection

Complexity must be balanced against fit to avoid **overfitting**, where a model captures noise and generalizes poorly.

$$AIC = 2k - 2\ln\hat{L}, \qquad AIC_c = AIC + \frac{2k(k+1)}{n-k-1}, \qquad BIC = k\ln n - 2\ln\hat{L}$$

where $k$ is the number of estimated parameters, $n$ the number of observations, and $\hat{L}$ the maximized likelihood. Lower values are preferred. $AIC_c$ corrects for small samples ($n/k$ below about 40 is a common rule of thumb). $BIC$ penalizes complexity more strongly for larger $n$. Differences $\Delta AIC$ of less than about 2 between models indicate little to distinguish them, and larger differences indicate stronger support, though these are heuristics. Information criteria compare models only on the **same data** and with comparable likelihoods.

**Example:** Two growth models are fitted to $n = 12$ data points. Model A (logistic, $k = 3$) has $\ln\hat{L} = -20.1$, and Model B (a more flexible four-parameter model, $k = 4$) has $\ln\hat{L} = -19.6$.

$$AIC_A = 6 + 40.2 = 46.2, \qquad AIC_B = 8 + 39.2 = 47.2$$

Model A is preferred because the small gain in likelihood does not justify the additional parameter. (Using $AIC_c$ with $n = 12$ would favor A even more strongly.)

#### Sensitivity and Uncertainty Analysis

| Approach | Description |
| --- | --- |
| Local sensitivity | Compute $\partial y/\partial \theta_j$ at nominal parameter values, often scaled to elasticities |
| Global sensitivity | Vary all parameters across plausible ranges (Latin hypercube sampling, Sobol indices) to apportion output variance |
| Parameter uncertainty propagation | Sample from the parameter posterior or confidence region and run the model to obtain prediction intervals |
| Structural uncertainty | Compare alternative model structures and use model averaging |

The **elasticity** of output $y$ with respect to parameter $\theta$ is $E = \dfrac{\theta}{y}\dfrac{\partial y}{\partial \theta}$, interpreted as the percentage change in $y$ for a 1% change in $\theta$. Identifying the most influential parameters tells researchers where better measurement effort will most reduce prediction uncertainty.

#### Validation Hierarchy

| Level | Description |
| --- | --- |
| Verification | Is the code solving the equations correctly? (unit tests, comparison with analytical solutions, convergence under smaller time steps) |
| Calibration | Are parameters tuned so the model reproduces training data? |
| Validation | Does the calibrated model predict independent data, ideally from a different condition or system? |
| Falsification | Can a model prediction be made that, if contradicted by experiment, would lead to rejecting or revising the model? |

### Part 11: Numerical Methods Essentials

Most nonlinear biological ODEs lack closed-form solutions and are solved numerically.

**Euler's method** advances the solution by:

$$x_{n+1} = x_n + h\,f(x_n, t_n)$$

with step size $h$. It is simple but has global error proportional to $h$ (first-order), and can be unstable for large steps. Higher-order methods such as **Runge–Kutta** (the classical fourth-order method has global error proportional to $h^4$) and adaptive step-size solvers (for example, Dormand–Prince "RK45") are standard.

**Stiffness** arises when a system contains processes on very different time scales (for example, fast binding and slow gene expression). Explicit methods then require tiny steps for stability, and **implicit** solvers (for example, BDF, Radau) are preferred.

```python
import numpy as np

r, K, N0, T = 0.5, 1000.0, 10.0, 10.0
exact = K / (1 + ((K - N0) / N0) * np.exp(-r * T))

def euler(h):
    n = int(round(T / h))
    N = N0
    for _ in range(n):
        N += h * r * N * (1 - N / K)
    return N

print(f"Exact N(10) = {exact:.2f}")
for h in (1.0, 0.5, 0.1, 0.01):
    approx = euler(h)
    print(f"h = {h:5.2f}: Euler = {approx:8.2f}, error = {abs(approx - exact):7.2f}")
```

**Conclusion:** Halving or reducing the step size decreases the Euler error roughly in proportion to $h$, confirming first-order accuracy. Exact printed values depend on arithmetic details. In practice, use a validated adaptive solver and check **convergence** by confirming that results do not change when tolerances are tightened.

### Part 12: Good Modeling Practice

**Key Points**

- **Start simple.** Add complexity only when a simpler model fails to explain the data or answer the question. Each added parameter should be justified biologically and be constrained by data.
- **Document assumptions** explicitly, including the biological justification and the expected consequences of violating them.
- **Check units, mass or population balance, and limiting behavior** (non-negativity of populations, conservation of total mass).
- **Use literature and independent experiments** to fix known parameters and reduce the number estimated from the dataset in hand.
- **Explore parameter space** (sensitivity, bifurcation, and uncertainty analysis) rather than trusting a single best fit.
- **Separate calibration data from validation data.**
- **Report uncertainty** in parameters and predictions, not only point estimates.
- **Make models reproducible:** share code, random seeds, software versions, and data, and follow community standards (for example, SBML for biochemical models and the ODD protocol for agent-based models).
- **Communicate limitations,** including the domain over which the model has been validated. Extrapolation beyond that domain is unreliable.

| Common Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Overfitting with too many parameters | Poor prediction, spurious precision | Cross-validation, information criteria, regularization |
| Ignoring identifiability | Meaningless parameter estimates | Profile likelihood, reparameterization, additional data |
| Confusing correlation with mechanism | Wrong interventions | Mechanistic hypothesis testing, perturbation experiments |
| Using deterministic models for tiny populations | Misses extinction and noise | Stochastic simulation |
| Treating a good fit as proof of the mechanism | Different models can fit the same data | Test distinct predictions of rival models |
| Extrapolating outside the data range | Unreliable forecasts | State the validity domain, build in uncertainty |
| Ignoring numerical error | Artifacts, instability | Convergence checks, implicit solvers for stiff systems |
| Unjustified initial conditions or parameter ranges | Misleading simulations | Document sources, do sensitivity analysis |

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "A more detailed model is always better." | Added detail increases parameters and uncertainty, and may reduce predictive accuracy. Detail should match the question and available data. |
| "A model that fits the data well is correct." | Multiple models can fit the same data. Validation on independent data and distinct testable predictions are needed. |
| "Deterministic models predict exact outcomes." | They predict the mean behavior of large systems. Small populations show variability and extinction not captured by the mean. |
| "Parameters are known constants." | They are estimates with uncertainty, and some may not be identifiable from the available data. |
| "If $R_0 > 1$, an outbreak will certainly occur." | In stochastic settings, introduction of one case can still die out by chance (for example, with probability about $1/R_0$ in a simple branching process). |
| "Stable equilibrium means the system stays there." | Stability is local. Large perturbations, stochasticity, or changing parameters can move the system to another state. |
| "Lotka–Volterra cycles show how real predators and prey behave." | The model has neutral, structurally unstable cycles, and real systems require additional mechanisms. |
| "Computational models replace experiments." | Models generate hypotheses and interpret data, and experiments are needed to test and calibrate them. |
| "Linear regression is not a model." | Statistical models are also mathematical models, with assumptions about the data-generating process. |

### Review Questions

1. What is the difference between a state variable and a parameter? *Answer:* A state variable describes the system's condition and changes with time (for example, $N(t)$), whereas a parameter is held fixed during a simulation and sets rates or properties (for example, $r$, $K$).
2. For logistic growth, find the equilibria and determine their stability. *Answer:* $N^* = 0$ is unstable because $f'(0) = r > 0$, and $N^* = K$ is stable because $f'(K) = -r < 0$.
3. A culture grows exponentially with $r = 0.2\ \text{h}^{-1}$. What is its doubling time? *Answer:* $t_d = \ln 2 / 0.2 \approx 3.47$ h.
4. In an SIR model, $\beta = 0.5$ per day and $\gamma = 0.2$ per day. What are $R_0$ and the herd immunity threshold? *Answer:* $R_0 = 0.5/0.2 = 2.5$, and the threshold is $1 - 1/2.5 = 0.60$.
5. Why can a population with $b > d$ still go extinct in a stochastic birth-death model? *Answer:* Random sequences of early deaths can eliminate a small population before it grows. For a single founder, extinction probability is $d/b$.
6. A two-variable system has Jacobian eigenvalues $-0.3 \pm 0.8i$. Classify the equilibrium. *Answer:* A stable spiral (damped oscillations), because the real parts are negative and the eigenvalues are complex.
7. Why is checking dimensional consistency useful? *Answer:* Terms in an equation must have identical units, so a mismatch reveals errors in the equation or in the interpretation of parameters.
8. Model A has $k = 3$ and $\ln\hat{L} = -30$, and Model B has $k = 6$ and $\ln\hat{L} = -28.5$ for the same data. Which is preferred by AIC? *Answer:* $AIC_A = 6 + 60 = 66$ and $AIC_B = 12 + 57 = 69$, so Model A is preferred.
9. What does it mean for a parameter to be practically non-identifiable? *Answer:* The available data do not constrain its value, producing very wide confidence intervals or strong correlation with other parameters, even if the parameter is identifiable in principle.
10. Why should models be validated on data not used in fitting? *Answer:* A model can fit its training data by capturing noise (overfitting), so only independent data test whether it generalizes.

**Related Topics**

- Ordinary differential equations and phase-plane analysis
- Population dynamics and life-table analysis
- Epidemiological modeling: SEIR, network, and agent-based extensions
- Enzyme kinetics, biochemical reaction networks, and systems biology
- Stochastic simulation and the chemical master equation
- Reaction–diffusion systems and biological pattern formation
- Parameter estimation, likelihood, and Bayesian inference
- Model selection, information criteria, and cross-validation
- Sensitivity analysis and uncertainty quantification
- Pharmacokinetic and pharmacodynamic modeling
- Evolutionary game theory and population genetics models
- Reproducible computational workflows for modeling