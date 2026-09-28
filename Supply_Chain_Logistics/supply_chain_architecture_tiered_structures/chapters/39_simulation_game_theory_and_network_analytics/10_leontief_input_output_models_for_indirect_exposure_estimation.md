## Leontief Input-Output Models for Indirect Exposure Estimation


### Conceptual Foundation

The Leontief Input-Output (I-O) model, originally developed by Wassily Leontief for macroeconomic analysis of inter-industry dependencies, provides a mathematical framework for quantifying how a disruption or demand shock in one sector, region, or supplier tier propagates **indirect exposure** throughout an entire economic or supply network. In supply chain risk analysis, the I-O framework is adapted to estimate how much of a firm's total output depends — directly and indirectly, through multiple tiers of upstream sourcing — on inputs from a specific supplier, region, or industry sector, even when that dependency is not visible in a firm's direct (Tier 1) contract list.

This addresses a well-documented blind spot in supply chain risk management: most firms have good visibility into direct (Tier 1) suppliers but poor visibility into Tier 2, Tier 3, and beyond. The Leontief model formalizes indirect exposure mathematically rather than requiring exhaustive multi-tier mapping of every physical relationship, using economy-wide or industry-level transaction data as a structural proxy.

### Key Points

- The core object is the **technical coefficients matrix** $A$, where element $a_{ij}$ represents the dollar value of input from sector/firm $i$ required to produce one dollar of output in sector/firm $j$.
- The fundamental balance equation is $x = Ax + d$, where $x$ is the vector of total output by sector, and $d$ is the vector of final demand.
- Solving for $x$ yields the **Leontief inverse**: $x = (I - A)^{-1} d$, where $(I-A)^{-1}$ is called the **Leontief inverse matrix** or **total requirements matrix**.
- Each element of the Leontief inverse captures both **direct and indirect** requirements — the indirect effects arise from the infinite series expansion $(I-A)^{-1} = I + A + A^2 + A^3 + \dots$, where $A^2$ captures second-tier indirect effects, $A^3$ third-tier, and so on.

### Mathematical Formulation

**Basic Static Leontief Model**

Given $n$ sectors (or, in a supply-chain-specific adaptation, $n$ suppliers/tiers), define:

- $x_i$: total output of sector $i$
- $d_i$: final demand for sector $i$'s output (external, non-intermediate demand)
- $a_{ij}$: input coefficient — units of sector $i$'s output needed per unit of sector $j$'s output

The balance equation for each sector:

$$x_i = \sum_{j=1}^{n} a_{ij} x_j + d_i$$

In matrix form: $x = Ax + d \Rightarrow (I - A)x = d \Rightarrow x = (I-A)^{-1}d$

**The Leontief Inverse and Multiplier Effects**

The Leontief inverse matrix $L = (I-A)^{-1}$ has entries $l_{ij}$ representing the total output required from sector $i$ (directly and indirectly, across all propagation tiers) to satisfy one unit of final demand for sector $j$'s output. The series expansion makes the tiered structure explicit:

$$L = I + A + A^2 + A^3 + \cdots = \sum_{k=0}^{\infty} A^k$$

- $I$: zero-tier (the sector itself)
- $A$: first-tier direct requirements
- $A^2$: second-tier indirect requirements (inputs to your direct suppliers' inputs)
- $A^3$: third-tier, and so on

This series converges when the **spectral radius** of $A$ is less than 1 (a standard economic regularity condition, satisfied when no sector's coefficients imply infinite self-amplifying output requirements).

### Application to Supply Chain Indirect Exposure Estimation

**Adapting the Framework**

To estimate a firm's indirect exposure to a specific upstream sector or supplier region:

1. Construct or obtain an input-output table at the relevant granularity — national/regional I-O tables (e.g., BEA I-O tables for the U.S., OECD Inter-Country Input-Output tables for cross-border exposure) or a custom firm-level/supplier-level coefficient matrix built from procurement spend data.
2. Map the firm's own production process to the corresponding sector classification (e.g., NAICS or ISIC codes) or represent it as an additional node appended to the matrix.
3. Compute the Leontief inverse $(I-A)^{-1}$.
4. Read off the relevant row/column entries to quantify: "how many dollars of output from Sector $i$ (e.g., semiconductor fabrication in Region X) are embedded, directly and indirectly, in one dollar of my firm's final output?"

**Example — Indirect Semiconductor Exposure:**

An automotive OEM directly sources electronic control units from a Tier 1 supplier, which the OEM knows contains semiconductors, but the OEM has no direct visibility into which semiconductor foundry supplies those chips or that foundry's exposure to a specific rare-earth mineral supplier further upstream.

Using a multi-region I-O table, suppose the technical coefficient linking "Semiconductor Manufacturing" output to "Automotive Parts Manufacturing" output is $a_{\text{semi,auto}} = 0.04$ directly, and the Leontief inverse (capturing all indirect tiers, including semiconductor manufacturing's own upstream dependence on rare-earth mineral processing) yields a total requirement coefficient of $l_{\text{semi,auto}} = 0.11$. This indicates that $0.11 of semiconductor-sector output (across all propagation tiers) is embedded in every $1.00 of automotive parts output — nearly triple the directly visible exposure — providing a quantitative basis for prioritizing risk mitigation on that sector even absent direct contractual visibility.

**Regional and Disaster Exposure Estimation**

I-O models are widely used to estimate the macroeconomic ripple effects of regional disruptions (natural disasters, port closures, trade restrictions) by simulating a shock to final demand or direct output in the affected region/sector and propagating it through the Leontief inverse to estimate total output loss across all connected sectors — a standard methodology in disaster impact assessment (e.g., studies of the 2011 Tōhoku earthquake's global automotive and electronics supply chain impact used exactly this type of multi-region I-O propagation analysis).

```mermaid
flowchart TD
    A[Construct technical coefficient matrix A from IO table or spend data] --> B[Verify spectral radius of A less than 1]
    B --> C[Compute Leontief inverse: L equals I minus A, inverse]
    C --> D[Identify sector or region of interest]
    D --> E[Extract relevant row/column from L]
    E --> F[Quantify total direct plus indirect exposure coefficient]
    F --> G{Simulate shock scenario?}
    G -->|Yes| H[Reduce final demand or output vector d for shocked sector]
    H --> I[Recompute x equals L times d to estimate propagated output impact]
    G -->|No| J[Use exposure coefficient for risk prioritization]
```

### Numerical Illustration

Consider a simplified 3-sector system: (1) Raw Material Mining, (2) Component Manufacturing, (3) Final Assembly (the focal firm), with technical coefficient matrix:

$$A = \begin{pmatrix} 0 & 0.3 & 0.1 \\ 0.2 & 0 & 0.4 \\ 0 & 0.1 & 0 \end{pmatrix}$$

Here $a_{12} = 0.3$ means Component Manufacturing requires $0.30 of Raw Material Mining output per $1 of its own output, and so on.

Computing $I - A$:

$$I - A = \begin{pmatrix} 1 & -0.3 & -0.1 \\ -0.2 & 1 & -0.4 \\ 0 & -0.1 & 1 \end{pmatrix}$$

Inverting this matrix (via standard linear algebra, e.g., Gauss-Jordan elimination or numerical computation) yields the Leontief inverse $L = (I-A)^{-1}$, whose entry $l_{13}$ gives the total (direct + indirect) requirement of Raw Material Mining output per unit of Final Assembly output — capturing not just the zero direct linkage ($a_{13}=0.1$ only reflects the direct coefficient) but the indirect path through Component Manufacturing ($3 \to 2 \to 1$) as well. [Inference: exact numeric inverse omitted here as it depends on precise numerical solution; the structural point — that indirect paths inflate the effective exposure coefficient beyond the direct coefficient alone — holds generally under this framework.]

### Python Implementation Pattern

```python
import numpy as np

# Technical coefficient matrix A (rows/cols: Mining, Components, Assembly)
A = np.array([
    [0.0, 0.3, 0.1],
    [0.2, 0.0, 0.4],
    [0.0, 0.1, 0.0]
])

n = A.shape[0]
I = np.identity(n)

# Verify convergence condition (spectral radius < 1)
eigenvalues = np.linalg.eigvals(A)
spectral_radius = max(abs(eigenvalues))
assert spectral_radius < 1, "Series does not converge; check coefficient matrix"

# Compute Leontief inverse
L = np.linalg.inv(I - A)
print("Leontief Inverse (Total Requirements Matrix):")
print(L)

# Example: total requirement of Mining output per unit of Assembly output
print(f"Total Mining exposure per unit Assembly output: {L[0,2]:.4f}")

# Scenario: simulate a final demand shock (e.g., a 100-unit assembly demand)
final_demand = np.array([0, 0, 100])
total_output = L @ final_demand
print("Total output required across all sectors:", total_output)
```

`numpy.linalg.inv` and `numpy.linalg.eigvals` are standard NumPy linear algebra operations; for large, sparse I-O matrices (common with detailed multi-region tables containing hundreds of sectors), sparse matrix solvers (e.g., `scipy.sparse.linalg`) are typically preferred over dense inversion for computational efficiency.

### Extensions Relevant to Supply Chain Risk Analysis

- **Hypothetical Extraction Method (HEM)**: measures a specific sector's or supplier's importance by computationally "removing" it from the I-O table (zeroing its row/column) and measuring the resulting total output loss across the system — directly analogous to critical-node identification in percolation/network analysis, but grounded in economic flow data rather than pure graph topology.
- **Ghosh (supply-driven) model**: a complementary formulation using an **allocation coefficient matrix** $B$ (rather than technical coefficients) to model how a supply-side shock (e.g., a shortage at a specific supplier) propagates forward to constrain downstream output, as opposed to the standard Leontief demand-driven model. [Inference] The Ghosh model's behavioral interpretation (perfect forward output-push regardless of substitutability) is more contested in the economics literature than the demand-driven Leontief model, and results should be interpreted as an upper-bound scenario rather than a precise forecast.
- **Multi-Regional Input-Output (MRIO) models**: extend the framework across countries/regions (e.g., the World Input-Output Database, OECD ICIO, EORA), enabling estimation of cross-border indirect exposure — critical for identifying geopolitical concentration risk (e.g., quantifying total indirect economic exposure to a specific country's manufacturing sector across an entire multinational supply base).
- **Environmentally-Extended I-O (EEIO)**: augments the standard framework with environmental/resource intensity coefficients, used for estimating indirect carbon footprint or resource dependency exposure — a methodologically identical approach applied to sustainability rather than pure economic risk.

### Comparison to Related Techniques

| Technique | Data Requirement | Captures Multi-Tier Indirect Effects | Granularity | Typical Use |
| --- | --- | --- | --- | --- |
| Leontief I-O Model | Sector/region-level transaction tables or spend data | Yes (via matrix inverse series) | Sector/region (or firm, if custom-built) | Aggregate indirect exposure estimation without full supplier mapping |
| Bayesian Network Risk Propagation | Node-specific conditional probabilities | Yes (via DAG structure) | Named individual entities | Root-cause and probabilistic scenario inference |
| Percolation/Cascading Failure Simulation | Explicit graph topology with load/capacity data | Yes (via network structure) | Named individual entities | Structural connectivity collapse and avalanche dynamics |
| Direct Multi-Tier Supplier Mapping | Full contractual/shipment data across tiers | Yes (if data complete) | Named individual entities | Ground-truth exposure verification (rarely complete beyond Tier 2) |

### Practical Considerations and Limitations

- **Aggregation bias**: standard sector-level I-O tables (e.g., NAICS 3-4 digit classification) aggregate many heterogeneous firms into single sectors, meaning the technical coefficients represent industry-average relationships rather than the specific dependency structure of an individual firm's actual supply base — a well-documented limitation when applying macro I-O data to firm-specific exposure estimation.
- **Static coefficient assumption**: the standard model assumes fixed technical coefficients (constant input proportions regardless of shock magnitude), which does not capture substitution effects (e.g., switching to an alternate material or supplier in response to a shortage) — a linear, non-adaptive approximation that tends to overstate propagated impact in scenarios where realistic substitution is feasible.
- **Data lag**: national and international I-O tables are typically published with a multi-year lag and updated infrequently (often every 3-5 years for detailed tables), meaning the coefficient matrix may not reflect recent structural shifts in global sourcing patterns. [Unverified: publication lag and update frequency vary by data source and country, and should be checked against the specific table in use.]
- **Firm-level customization effort**: while national I-O tables provide a useful default when firm-specific multi-tier data is unavailable, constructing a custom firm/supplier-level coefficient matrix from actual procurement spend data — where feasible — typically yields materially more accurate and decision-relevant exposure estimates than relying on industry-average sector coefficients alone.

### Related Topics

- Bayesian Networks for Risk Propagation (probabilistic node-level alternative to matrix-based sector exposure)
- Cascading Failure and Percolation Simulation (structural network alternative to economic flow-based exposure)
- Multi-tier supply chain mapping and visibility initiatives
- Environmentally-Extended Input-Output analysis for Scope 3 carbon accounting
- Ghosh supply-driven model and hypothetical extraction method for critical node identification
- Geopolitical concentration risk analysis using Multi-Regional Input-Output tables
- Network centrality measures as a structural complement to I-O-based exposure metrics