## New Economic Geography and Core-Periphery Models


### Overview

**New Economic Geography (NEG)** is a family of general-equilibrium models that explain why economic activity concentrates in a few places while other places stay thin. It was launched by Paul Krugman's 1991 paper "Increasing Returns and Economic Geography" and systematized by Fujita, Krugman and Venables in *The Spatial Economy* (1999). Its distinguishing feature is that agglomeration is **derived from the model** rather than assumed. It emerges from three ingredients: **increasing returns to scale** at the firm level, **transport (trade) costs**, and **mobility of factors** (workers, firms, or capital) that responds to real-income differences.

The **core-periphery (CP) model** is the canonical NEG model. Two initially identical regions can end up with all manufacturing in one region (the *core*) and only agriculture in the other (the *periphery*). Which outcome occurs depends on the level of transport costs, and the transition is abrupt and path-dependent.

**Key Points**

- Agglomeration arises from **pecuniary externalities** (effects transmitted through prices, wages, and market size). No knowledge spillovers are required.
- Two mutually reinforcing **linkages** drive concentration. The **demand linkage** (firms want to be near large markets) and the **cost-of-living linkage** (workers want to live where more varieties are produced locally and fewer are imported).
- Opposing **dispersion forces** are market crowding (more local competitors) and immobile demand from farmers.
- The result is **circular (cumulative) causation** with **multiple equilibria**, **path dependence**, and **catastrophic bifurcation**: a small change in transport costs can cause a sudden regime change.
- Agglomeration depends non-trivially on transport costs. In the CP model, high transport costs favor dispersion and low transport costs favor agglomeration. In some extensions the relationship is non-monotonic.
- NEG complements classical location theory. Weber, Hotelling, and center-of-gravity models take demand and competitor locations as given or study a single firm. NEG makes demand and supply locations **jointly endogenous**.

### Refresher: Concepts Used Below

- **Dixit-Stiglitz monopolistic competition.** Consumers value *variety*. Each firm produces one differentiated variety, has market power over it, and entry drives profit to zero. The elasticity of substitution $\sigma>1$ between varieties governs both the markup ($\frac{\sigma}{\sigma-1}$ over marginal cost) and the strength of scale economies.
- **Iceberg transport cost.** To deliver one unit to the other region, $T>1$ units must be shipped, and $T-1$ "melts" in transit. No separate transport sector is modeled, and the cost is proportional to the value shipped.
- **Freeness of trade.** $\phi = T^{1-\sigma}\in(0,1)$. It equals 0 when trade is prohibitively costly and 1 when trade is costless. This is the key policy-relevant parameter.
- **Market potential (Harris, 1954).** A location's access to demand, measured as the sum of the purchasing power of all locations discounted by distance: $MP_i=\sum_j Y_j\,f(d_{ij})$. It is a gravity-type concept related to the center-of-gravity idea.
- **Replicator dynamics.** Mobile agents move toward the region with the higher payoff, at a rate proportional to the payoff gap and to the population shares at both ends.

### Historical Development

| Contribution | Year | Idea |
| --- | --- | --- |
| Harris | 1954 | Market potential as a determinant of industry location |
| Dixit & Stiglitz | 1977 | Tractable monopolistic competition with love of variety |
| Krugman | 1980 | **Home-market effect**: with scale economies and trade costs, the larger market hosts a more-than-proportional share of firms |
| Krugman | 1991 | **Core-periphery model**; also "History versus Expectations" on multiple equilibria |
| Krugman & Venables | 1995 | Vertical (input-output) linkages and the inequality of nations |
| Martin & Rogers | 1995 | Footloose-capital model |
| Venables | 1996 | Vertically linked industries as a source of agglomeration without labor migration |
| Helpman | 1998 | Housing/land as a dispersion force |
| Fujita, Krugman & Venables | 1999 | *The Spatial Economy*: systematic treatment |
| Puga | 1999 | Interaction of migration and input-output linkages (rise and fall of regional inequalities) |
| Ottaviano, Tabuchi & Thisse | 2002 | Analytically solvable quasi-linear model |
| Forslid & Ottaviano | 2003 | Analytically solvable "footloose entrepreneur" model |
| Baldwin et al. | 2003 | *Economic Geography and Public Policy*: policy implications |
| Melitz; Baldwin & Okubo | 2003; 2006 | Heterogeneous firms; spatial selection and sorting |

Krugman received the 2008 Nobel Memorial Prize in Economic Sciences in part for this work on trade patterns and the location of economic activity. [Unverified: confirm exact citation details against the original publications.]

### Model Structure

#### Assumptions

| Element | Specification |
| --- | --- |
| Regions | Two regions, 1 and 2, initially identical |
| Sectors | **Agriculture (A):** perfect competition, constant returns, immobile farmers, costlessly traded, used as numeraire. **Manufacturing (M):** monopolistic competition, increasing returns (fixed labor requirement plus constant marginal requirement), mobile workers, iceberg cost $T$ on inter-regional shipment |
| Labor | Mobile manufacturing workers total $\mu$. Immobile farmers total $1-\mu$, split equally, $(1-\mu)/2$ per region |
| Preferences | Cobb-Douglas across sectors, CES across manufactured varieties |
| Mobility | Workers move toward the region with the higher real wage |
| Notation | $\lambda$ = share of mobile workers in region 1; $\sigma$ = elasticity of substitution; $\mu$ = expenditure share on manufactures; $\phi=T^{1-\sigma}$ |

**Preferences**

$$U = M^{\mu}A^{1-\mu}, \qquad M=\left(\int_0^{N} q(i)^{\rho}\,di\right)^{1/\rho}, \qquad \rho=\frac{\sigma-1}{\sigma}$$

**Pricing and firm size.** Each firm charges a constant markup over marginal cost. Units are chosen so that the mill price equals the local wage, $p_i=w_i$. Free entry fixes the output of each firm, so the **number of firms in a region is proportional to its share of mobile workers**.

#### Short-Run Equilibrium (Workers Fixed at $\lambda$)

Given $\lambda$, four equations determine regional income, price index, nominal wage, and real wage. With the normalization above and common constants dropped:

**Income**

$$Y_1=\mu\lambda w_1+\frac{1-\mu}{2},\qquad Y_2=\mu(1-\lambda)w_2+\frac{1-\mu}{2}$$

**Price index of manufactures** (cost of living)

$$G_1=\Big[\lambda w_1^{1-\sigma}+(1-\lambda)\,\phi\,w_2^{1-\sigma}\Big]^{\frac{1}{1-\sigma}},\qquad G_2=\Big[\lambda\,\phi\,w_1^{1-\sigma}+(1-\lambda)\,w_2^{1-\sigma}\Big]^{\frac{1}{1-\sigma}}$$

**Wage equation** (zero profit for manufacturers; this is a market-potential function)

$$w_1=\Big[Y_1G_1^{\sigma-1}+\phi\,Y_2G_2^{\sigma-1}\Big]^{1/\sigma},\qquad w_2=\Big[\phi\,Y_1G_1^{\sigma-1}+Y_2G_2^{\sigma-1}\Big]^{1/\sigma}$$

**Real wage**

$$\omega_i=w_i\,G_i^{-\mu}$$

The nominal wage a region's firms can afford to pay rises with the income $Y_j$ of each market, weighted by its price index and by how freely trade reaches it. This is why the wage equation is a *market potential* in the sense of Harris.

#### Long-Run Dynamics

$$\dot\lambda=\gamma\,(\omega_1-\omega_2)\,\lambda\,(1-\lambda)$$

Here $\gamma>0$ is a speed-of-adjustment parameter. Long-run equilibria are interior points where $\omega_1=\omega_2$, and the corners $\lambda=0$ or $\lambda=1$ (full concentration) where no worker gains by moving. The migration specification is a modeling choice, and stability conclusions can depend on it [Inference].

### Forces in the Model

| Force | Direction | Mechanism |
| --- | --- | --- |
| **Home-market (demand) effect** | Concentrating | Firms prefer the larger market because they save transport costs on the larger share of sales. More firms raise local labor demand and wages |
| **Price-index (cost-of-living) effect** | Concentrating | Where more varieties are made locally, fewer imported goods bear transport costs, so the price index is lower and real wages are higher |
| **Market-crowding effect** | Dispersing | More local firms means tougher competition and lower operating profit per firm |
| **Immobile demand** | Dispersing | Farmers' spending is spread equally across regions, which supports firms in the smaller region |

Concentrating forces strengthen as trade becomes freer *up to a point*, and the crowding effect weakens faster, which produces the threshold behavior below.

```mermaid
flowchart TD
    A["Small initial advantage: more mobile workers in region 1"] --> B["Larger local market: demand linkage"]
    B --> C["More firms locate in region 1: home-market effect"]
    C --> D["More varieties produced locally: lower price index"]
    D --> E["Higher real wage in region 1: cost-of-living linkage"]
    E --> F["More workers migrate to region 1"]
    F --> A
    C -.->|"Market crowding: more local competitors"| G["Dispersion force"]
    G -.-> H["Firms gain from serving the other region"]
    H -.-> A
```

### Equilibria, Break Point, and Sustain Point

#### Symmetric Equilibrium

At $\lambda=\tfrac12$ with identical regions, the model has $w_1=w_2=1$ and $\omega_1=\omega_2$, so it is always an equilibrium. The question is whether it is **stable**: if a few workers move to region 1, does real-wage inequality pull them back or draw more in?

**Break point.** The symmetric equilibrium is stable when trade is not too free:

$$\phi<\phi_B=\frac{\rho-\mu}{\rho+\mu}\cdot\frac{1+\mu}{1-\mu}$$

Above $\phi_B$ the symmetric equilibrium is unstable and any small disturbance triggers agglomeration.

**No-black-hole condition.** If $\mu\ge\rho$ (equivalently $\mu\ge\frac{\sigma-1}{\sigma}$), the symmetric equilibrium is never stable and agglomeration occurs at all trade costs.

#### Core-Periphery Equilibrium

Put all mobile workers in region 1 ($\lambda=1$). Then $Y_1=\frac{1+\mu}{2}$, $Y_2=\frac{1-\mu}{2}$, and the wage equation gives $w_1=1$. The price indices are $G_1=1$ and $G_2=T$. Now consider a single firm (and its worker) deviating to region 2. Its wage solves

$$w_2^{\sigma}=\frac{1+\mu}{2}\,\phi+\frac{1-\mu}{2}\,\phi^{-1}$$

and the real-wage ratio is $\omega_2/\omega_1=w_2\,T^{-\mu}$. Raising this to the power $\sigma$ gives:

$$\left(\frac{\omega_2}{\omega_1}\right)^{\sigma}=\frac{\phi^{\mu/\rho}}{2}\Big[(1+\mu)\,\phi+(1-\mu)\,\phi^{-1}\Big]$$

**Sustain point.** The CP outcome is stable whenever this ratio is at most 1. It holds with equality at $\phi_S$:

$$\frac{\phi_S^{\mu/\rho}}{2}\Big[(1+\mu)\,\phi_S+(1-\mu)\,\phi_S^{-1}\Big]=1$$

This has no closed-form solution and is found numerically. The CP outcome is stable for $\phi\ge\phi_S$.

#### The Tomahawk Bifurcation

With $\mu<\rho$, the sustain point lies below the break point, $\phi_S<\phi_B$. The bifurcation diagram looks like a tomahawk, and three regimes appear:

| Range of $\phi$ | Stable outcomes |
| --- | --- |
| $\phi<\phi_S$ | Symmetric dispersion only |
| $\phi_S\le\phi<\phi_B$ | **Both** symmetric dispersion **and** core-periphery (overlap region) |
| $\phi\ge\phi_B$ | Core-periphery only (either region can be the core) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img" aria-label="Tomahawk bifurcation diagram of the core-periphery model: share of manufacturing in region 1 against freeness of trade">
<title>Tomahawk Bifurcation of the Core-Periphery Model (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Tomahawk Bifurcation of the Core-Periphery Model (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Stylized: sigma = 5, mu = 0.4. Curve shapes between marked points are schematic.</text>
<line x1="80" y1="300" x2="560" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="300" stroke="currentColor" stroke-width="1" />
<line x1="125" y1="60" x2="125" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="2,4" opacity="0.5" />
<line x1="453" y1="60" x2="453" y2="300" stroke="currentColor" stroke-width="1" stroke-dasharray="2,4" opacity="0.5" />
<text x="72" y="304" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="72" y="184" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">0.5</text>
<text x="72" y="64" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">1</text>
<text x="80" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="125" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">phi_S = 0.094</text>
<text x="453" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">phi_B = 0.778</text>
<text x="560" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">1</text>
<text x="320" y="338" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Freeness of trade phi = T^(1 - sigma) (high transport cost on the left, low on the right)</text>
<text x="30" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 30 180)">Share lambda of workers in region 1</text>
<line x1="80" y1="180" x2="453" y2="180" stroke="#1f77b4" stroke-width="3" />
<line x1="453" y1="180" x2="560" y2="180" stroke="#d62728" stroke-width="2.5" stroke-dasharray="7,5" />
<path d="M453,180 C430,100 300,62 125,60" fill="none" stroke="#d62728" stroke-width="2.5" stroke-dasharray="7,5" />
<path d="M453,180 C430,260 300,298 125,300" fill="none" stroke="#d62728" stroke-width="2.5" stroke-dasharray="7,5" />
<line x1="125" y1="60" x2="560" y2="60" stroke="#1f77b4" stroke-width="3" />
<line x1="125" y1="300" x2="560" y2="300" stroke="#1f77b4" stroke-width="3" />
<circle cx="453" cy="180" r="5" fill="currentColor" />
<circle cx="125" cy="60" r="5" fill="currentColor" />
<circle cx="125" cy="300" r="5" fill="currentColor" />
<text x="200" y="172" font-size="12" font-family="sans-serif" fill="currentColor">symmetric dispersion</text>
<text x="330" y="52" font-size="12" font-family="sans-serif" fill="currentColor">core in region 1 (lambda = 1)</text>
<text x="330" y="292" font-size="12" font-family="sans-serif" fill="currentColor">core in region 2 (lambda = 0)</text>
<text x="300" y="120" font-size="11" font-family="sans-serif" fill="#d62728">unstable branch</text>
<line x1="150" y1="364" x2="190" y2="364" stroke="#1f77b4" stroke-width="3" />
<text x="196" y="368" font-size="12" font-family="sans-serif" fill="currentColor">stable</text>
<line x1="270" y1="364" x2="310" y2="364" stroke="#d62728" stroke-width="2.5" stroke-dasharray="7,5" />
<text x="316" y="368" font-size="12" font-family="sans-serif" fill="currentColor">unstable</text>
</svg>

**Key Points**

- **Hysteresis (locked-in agglomeration).** In the overlap region, the outcome depends on history. If trade is liberalized past $\phi_B$ and the core forms, raising trade costs again does *not* restore dispersion until $\phi$ falls below $\phi_S$.
- **History versus expectations** (Krugman, 1991). In the overlap region, self-fulfilling expectations of where others will move can select the equilibrium, in addition to the initial distribution.
- **Catastrophic agglomeration.** At the break point the economy jumps from dispersion to full concentration. There is no gradual transition in the pure CP model.
- **Comparative statics.** The break point $\phi_B$ falls (agglomeration becomes easier) when the manufacturing share $\mu$ is higher or when $\sigma$ is lower, meaning stronger scale economies relative to product differentiation.

| $\sigma$ | $\mu$ | $\phi_B$ |
| --- | --- | --- |
| 5 | 0.2 | 0.900 |
| 5 | 0.4 | 0.778 |
| 5 | 0.6 | 0.571 |
| 3 | 0.4 | 0.583 |
| 8 | 0.4 | 0.869 |

### Worked Numerical Example

Take $\sigma=5$ (so $\rho=0.8$) and $\mu=0.4$, which satisfies the no-black-hole condition because $0.4<0.8$.

**Break point**

$$\phi_B=\frac{0.8-0.4}{0.8+0.4}\cdot\frac{1.4}{0.6}=\frac{0.4}{1.2}\times2.333\approx0.778$$

In terms of the iceberg cost, $T_B=\phi_B^{1/(1-\sigma)}=0.778^{-1/4}\approx1.065$, a 6.5% transport cost on delivered value.

**Sustain point.** The condition becomes $0.7\,\phi^{1.5}+0.3\,\phi^{-0.5}=1$, and numerical solution gives $\phi_S\approx0.094$, or $T_S\approx1.81$ (an 81% transport cost on delivered value).

**Real-wage ratio of a worker moving from the core to the periphery**

**Output**

| $\phi$ | $\omega_2/\omega_1$ | Real-wage penalty for moving | Reading |
| --- | --- | --- | --- |
| 0.050 | 1.0618 | Gain of 6.2% | Core unsustainable (below $\phi_S$) |
| 0.094 | 1.0000 | None | Sustain point |
| 0.200 | 0.9398 | 6.0% | Core sustainable |
| 0.400 | 0.9178 | 8.2% | Core sustainable (strongest lock-in near here) |
| 0.800 | 0.9649 | 3.5% | Core sustainable |

A core that is stable at $\phi=0.4$ still has real-wage advantages of 8%, which is the incentive that locks workers in. Because $\phi_B=0.778$, at $\phi=0.4$ the *symmetric* outcome is also stable, so both configurations coexist and history or expectations decide between them.

### Home-Market Effect and Market Potential

**Home-market effect (Krugman, 1980).** With increasing returns and positive transport costs, a region with a larger share of demand attracts a *more-than-proportional* share of firms and becomes a net exporter of manufactures. The reason is that a firm located in the large market serves most of its sales without paying transport costs.

**Harris market potential** is the empirical counterpart of the NEG wage equation. For a simple version with distance decay $1/d$:

**Example**

Three regions have incomes $Y_A=100$, $Y_B=60$, $Y_C=40$. Distances are $d_{AB}=200$, $d_{AC}=500$, $d_{BC}=300$ km, and each region's internal distance is 50 km.

$$MP_A=\tfrac{100}{50}+\tfrac{60}{200}+\tfrac{40}{500}=2.38,\quad MP_B=\tfrac{100}{200}+\tfrac{60}{50}+\tfrac{40}{300}\approx1.83,\quad MP_C=\tfrac{100}{500}+\tfrac{60}{300}+\tfrac{40}{50}=1.20$$

**Conclusion:** region A has the best market access and, in an NEG framework, would be predicted to pay the highest wages and attract the most manufacturing, other things equal. Unlike a single-facility center-of-gravity calculation, NEG treats the incomes $Y_j$ themselves as outcomes that respond to where firms and workers locate.

### Variants and Extensions

| Variant | Key change | Main result |
| --- | --- | --- |
| **Footloose capital** (Martin & Rogers, 1995) | Capital moves, but its owners' spending stays at home | Demand linkage disappears, so agglomeration is weak and dispersion is favored [Inference: the simplest versions] |
| **Footloose entrepreneur** (Forslid & Ottaviano, 2003) | Skilled mobile labor is the fixed input of firms; unskilled labor immobile | Analytically solvable closed-form equilibria with CP-style behavior |
| **Vertical linkages** (Krugman & Venables, 1995; Venables, 1996) | Manufacturers buy each other's output as inputs | Agglomeration without labor migration; as trade costs fall further, dispersion can return (**bell-shaped spatial development**) [Inference: sensitive to model details] |
| **Quasi-linear utility** (Ottaviano, Tabuchi & Thisse, 2002) | Linear demand, no income effects | Analytic solution, variable markups, stronger competition effects |
| **Housing or land** (Helpman, 1998) | Immobile housing stock raises cost of living in large regions | Stronger dispersion force, smoother transitions |
| **Heterogeneous firms** (Melitz-type; Baldwin & Okubo, 2006) | Firms differ in productivity | More productive firms sort into larger markets, adding a selection channel |
| **Many regions and continuous space** | More than two locations | Complex patterns, urban systems, central-place-like hierarchies in simulations |

### Empirical Evidence

| Theme | Representative findings | Caveat |
| --- | --- | --- |
| **Wage and market access** | Wages decline with distance from large markets, consistent with the wage equation (Hanson, 1998, 2005; Redding & Venables, 2004) | Other explanations (amenities, skills, spillovers) can generate similar gradients |
| **Firm location choice** | Market potential helps predict where firms locate (Head & Mayer, 2004) | Parameter magnitudes vary by country and industry |
| **Multiple equilibria and path dependence** | Davis & Weinstein (2002) found that Japanese city sizes recovered after wartime bombing, favoring locational fundamentals over multiple equilibria; other studies find persistence from historical advantages (for example, Bleakley & Lin, 2012) | Evidence is mixed and depends on the shock and horizon |
| **Trade-cost changes** | Natural experiments on trade liberalization and divided-country reunification show shifts in market access and activity (for example, Redding & Sturm, 2008) | Identification is hard, and interpretation depends on model structure |

[Unverified: details and exact estimates of the studies above should be confirmed against the original papers.] Overall, the evidence supports the role of market access in wages and location, while the strongest model predictions (catastrophic jumps, sharp hysteresis) are harder to confirm cleanly.

### Python Implementation

The code computes the break point (closed form), finds the sustain point by bisection, solves the short-run wage and price-index equations by damped fixed-point iteration, and classifies stability regimes for several iceberg costs. Results may vary slightly with numerical tolerances.

```python
import numpy as np

def rho_of(sigma):
    return (sigma - 1.0) / sigma

def break_point(sigma, mu):
    rho = rho_of(sigma)
    if mu >= rho:                       # "black hole": agglomeration at any trade cost
        return None
    return (rho - mu) / (rho + mu) * (1 + mu) / (1 - mu)

def cp_ratio(phi, sigma, mu):
    """omega_2 / omega_1 for a worker considering a move out of full agglomeration."""
    rho = rho_of(sigma)
    f = 0.5 * phi ** (mu / rho) * ((1 + mu) * phi + (1 - mu) / phi)
    return f ** (1.0 / sigma)

def sustain_point(sigma, mu, lo=1e-4, hi=0.999999):
    if cp_ratio(lo, sigma, mu) <= 1.0:
        return None
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if cp_ratio(mid, sigma, mu) > 1.0:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)

def wages(lam, sigma, mu, phi, n_iter=5000, damp=0.5):
    """Short-run equilibrium for a given worker share lam (damped fixed-point iteration)."""
    w = np.ones(2)
    for _ in range(n_iter):
        Y = np.array([mu * lam * w[0] + (1 - mu) / 2,
                      mu * (1 - lam) * w[1] + (1 - mu) / 2])
        G = np.array([
            (lam * w[0] ** (1 - sigma) + (1 - lam) * phi * w[1] ** (1 - sigma)) ** (1 / (1 - sigma)),
            (lam * phi * w[0] ** (1 - sigma) + (1 - lam) * w[1] ** (1 - sigma)) ** (1 / (1 - sigma))])
        w_new = np.array([
            (Y[0] * G[0] ** (sigma - 1) + Y[1] * G[1] ** (sigma - 1) * phi) ** (1 / sigma),
            (Y[0] * G[0] ** (sigma - 1) * phi + Y[1] * G[1] ** (sigma - 1)) ** (1 / sigma)])
        w = damp * w + (1 - damp) * w_new
    return w, G

sigma, mu = 5.0, 0.4
phiB = break_point(sigma, mu)
phiS = sustain_point(sigma, mu)
print(f"break point   phi_B = {phiB:.3f}  (T_B = {phiB ** (1 / (1 - sigma)):.2f})")
print(f"sustain point phi_S = {phiS:.3f}  (T_S = {phiS ** (1 / (1 - sigma)):.2f})")

w, _ = wages(0.5, sigma, mu, 0.4)
print("symmetric-equilibrium wages:", np.round(w, 4))

for phi in (0.05, 0.5):
    w, G = wages(1.0, sigma, mu, phi)
    omega = w * G ** (-mu)
    print(f"phi={phi:.2f}  omega2/omega1 = {omega[1] / omega[0]:.4f}")

for T in (2.0, 1.5, 1.25, 1.10, 1.05):
    phi = T ** (1 - sigma)
    if phi < phiS:
        regime = "dispersion only"
    elif phi < phiB:
        regime = "dispersion and core-periphery both stable"
    else:
        regime = "core-periphery only"
    print(f"T={T:.2f}  phi={phi:.3f}  -> {regime}")
```

**Output** (approximate)

```plaintext
break point   phi_B = 0.778  (T_B = 1.06)
sustain point phi_S = 0.094  (T_S = 1.81)
symmetric-equilibrium wages: [1. 1.]
phi=0.05  omega2/omega1 = 1.0618
phi=0.50  omega2/omega1 = 0.9235
T=2.00  phi=0.062  -> dispersion only
T=1.50  phi=0.198  -> dispersion and core-periphery both stable
T=1.25  phi=0.410  -> dispersion and core-periphery both stable
T=1.10  phi=0.683  -> dispersion and core-periphery both stable
T=1.05  phi=0.823  -> core-periphery only
```

### Logistics and Supply Chain Interpretation

The freeness of trade $\phi=T^{1-\sigma}$ summarizes freight, handling, border, and time costs between regions. In logistics terms:

- **Falling effective trade costs raise $\phi$.** Port and inland-terminal investment, faster customs clearance, and intermodal links all reduce $T$. Because freight rates taper with distance (terminal costs are fixed per shipment, so the cost per kilometer falls on long hauls), long-distance trade costs fall more than proportionally as terminals improve.
- **Distribution networks centralize as $\phi$ rises.** When serving distant markets from one site costs little more than serving them locally, firms capture scale economies by consolidating plants and warehouses. The CP model is a stylized version of this logic.
- **Infrastructure can strengthen the core.** A highway or port linking a large and a small region may move activity toward the larger one rather than help the smaller one, because the home-market advantage dominates once the crowding effect weakens.
- **Regimes by iceberg cost** for $\sigma=5$, $\mu=0.4$:

| $T$ (cost share of delivered value) | $\phi$ | Regime | Implication |
| --- | --- | --- | --- |
| 2.00 (100%) | 0.062 | Dispersion only | Each region keeps local manufacturing and distribution |
| 1.50 (50%) | 0.198 | Both stable | Outcome depends on history and expectations |
| 1.25 (25%) | 0.410 | Both stable | Existing concentrations are strongly locked in |
| 1.10 (10%) | 0.683 | Both stable | Near the break point, small shocks matter |
| 1.05 (5%) | 0.823 | Core-periphery only | Concentration is the only stable outcome |

- **Site selection.** Market potential and supplier access are the practical outputs of NEG for network design. Candidate sites can be scored by a Harris-type measure (demand weighted by distance decay) alongside land and wage costs. [Inference: weights and decay functions should be calibrated to freight data.]
- **Resilience.** Concentration lowers average freight cost but raises exposure to regional disruption, so logistics planners often keep secondary nodes outside the core.

### Policy Implications

- **Threshold effects.** Small changes in trade costs near $\phi_B$ can trigger large relocations, so the effect of a corridor or customs reform is not proportional to its size.
- **Locational hysteresis.** Once a core forms, reversing the policy does not restore the previous pattern. Temporary subsidies can, in principle, shift an economy between equilibria in the overlap region and need not be permanent.
- **Inequality dynamics.** Integration can widen regional inequality at intermediate trade costs and, in some extensions, narrow it at very low trade costs [Inference: depends on model variant and on whether labor or capital is mobile].
- **Place-based policy trade-offs.** Supporting peripheral regions can reduce efficiency gains from concentration, while leaving the market to decide can leave some regions behind. NEG clarifies the trade-off rather than resolving it.
- **Tax competition and subsidies.** In the overlap region, the core can retain tax rents because firms and workers are locked in, which changes the logic of tax competition [Inference: results come from extensions of the baseline model].

### Limitations and Criticisms

- **Knife-edge behavior.** The tomahawk's sharp thresholds and catastrophic jumps depend on special assumptions. Adding land or housing, congestion, or heterogeneous worker preferences smooths the transitions.
- **Functional-form dependence.** Dixit-Stiglitz preferences give constant markups and no pro-competitive effect of trade, and iceberg costs ignore the physical structure of transport. Results change under other forms (for example, quasi-linear utility).
- **Labor mobility.** The CP mechanism relies on workers moving in response to real-wage gaps. Observed regional migration, especially across countries or within parts of Europe, is often much lower than the model assumes. Vertical-linkage models do not rely on worker mobility.
- **Two regions, no geography.** The baseline model has no distance within or between regions and no network structure. Multi-region and continuous-space extensions are more realistic but harder to analyze.
- **Empirical identification.** Market-access effects are hard to separate from amenities, historical accidents, and knowledge spillovers. Evidence on multiple equilibria is mixed.
- **Omitted mechanisms.** Pure NEG models leave out knowledge spillovers, labor-market matching, and institutions, which matter in many real clusters.

**Conclusion**

New Economic Geography shows that agglomeration can emerge from the interaction of increasing returns, transport costs, and factor mobility, without any initial regional difference. In the core-periphery model, the demand and cost-of-living linkages reinforce each other until, at a critical level of trade freeness (the break point), a symmetric economy splits into a core and a periphery. Between the sustain point and the break point, dispersion and concentration are both stable, so history and expectations select the outcome and policy effects can be irreversible. The framework complements classical location theory by making demand and supply locations jointly endogenous, and it gives logistics and supply chain planners a way to think about how falling transport costs, infrastructure investment, and market access reshape network structure. Its sharp predictions are sensitive to functional forms and to the assumption of mobile workers, so empirical work generally supports the market-access mechanism more than the model's most dramatic thresholds.

**Related Topics**

- Dixit-Stiglitz monopolistic competition and love of variety
- Home-market effect and trade under increasing returns
- Market potential, market access, and gravity models
- Vertical linkages and input-output agglomeration (Krugman-Venables, Venables)
- Footloose capital and footloose entrepreneur models
- Quasi-linear NEG models with variable markups
- Heterogeneous firms, spatial selection, and sorting
- Bell-shaped spatial development and the inequality of nations
- Marshallian agglomeration economies and Weber's agglomeration theory
- Center-of-gravity location methods and the Weber problem
- Transport rate tapering and terminal costs
- Place-based policy, infrastructure investment, and locational hysteresis