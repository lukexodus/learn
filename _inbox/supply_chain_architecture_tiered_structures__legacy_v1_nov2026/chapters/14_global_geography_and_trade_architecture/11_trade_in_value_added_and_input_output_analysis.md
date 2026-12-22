## Trade in Value Added and Input Output Analysis


### Overview

**Input–output (IO) analysis** is a framework that records how industries buy from and sell to each other and to final users (households, government, investment, exports). It describes an economy as a system of linear relationships between sectors. **Trade in Value Added (TiVA)** applies that framework across countries, using **inter-country input–output (ICIO)** tables to trace where value is created, rather than only where goods cross borders.

Conventional trade statistics record the **gross value** of goods and services each time they cross a border. When intermediate inputs cross borders several times before reaching a final buyer, the same underlying value is counted repeatedly. TiVA corrects this by attributing each unit of final demand to the countries and industries that actually generated the value added (wages, profits, depreciation, and taxes less subsidies).

For supply chain architecture, the link to tiered structures is direct. The mathematics of IO analysis expands a final good into direct inputs (Tier-1), inputs to those inputs (Tier-2), and so on, down to primary producers. IO tables therefore give a map of tier-by-tier dependence that no single firm's supplier list can provide.

**Key Points**

- Gross trade statistics double count intermediate goods that cross borders more than once, so they overstate the economic content of trade and can distort bilateral balances.
- The **Leontief inverse** converts final demand into the total output (direct plus indirect) required from every sector, and multiplying by value-added ratios converts it into value added by origin.
- Core TiVA indicators are domestic value added in gross exports, foreign value added in exports, value added exports (domestic value added absorbed abroad), and GVC participation measures.
- IO methods rest on strong assumptions (fixed coefficients, proportionality, sector aggregation), so results are best read as structural estimates rather than firm-level facts.
- The tables are usually published with a lag of several years, so they describe structure up to the last benchmark year and need supplementation with current data for fast-moving questions.

---

### Why Gross Trade Statistics Mislead

Consider a product assembled in Country C from components made in Country B, which in turn uses raw materials from Country A. Each border crossing is recorded at the full value of the goods shipped.

- **Double counting:** the raw material's value appears in A's exports to B, again inside B's component exports to C, and again inside C's final goods exports. Summed over countries, gross exports exceed the value added created, because the same value is recorded at each stage.
- **Distorted bilateral balances:** the final-assembly country records the full price of the finished good as an export to the consumer's country, even though much of that value was earned elsewhere. Bilateral deficits and surpluses measured in gross terms can differ sharply from those measured in value added, and may even change sign.
- **Hidden dependence:** a country can depend on another country's industries indirectly, through the inputs of its own suppliers. Gross statistics show only first-border-crossing links.
- **Misleading policy signals:** tariffs and trade restrictions aimed at a final-assembly country's exports hit value added generated in third countries, and the burden does not fall where the headline trade figures suggest.

The worked example below puts numbers on all four effects.

---

### Input–Output Fundamentals

#### The transactions table

An IO table for $n$ sectors records intermediate sales $Z_{ij}$ (from sector $i$ to sector $j$), final demand $y_i$ (sales of sector $i$ to final users), gross output $x_i$, and value added $w_j$ for each sector. Rows show where a sector's output goes, and columns show what a sector buys.

| Block | Content | Accounting identity |
| --- | --- | --- |
| Intermediate matrix $Z$ | Sales of goods and services between industries | Row sum plus final demand equals output |
| Final demand $y$ | Consumption, investment, government, exports | $x_i=\sum_j Z_{ij}+y_i$ |
| Value added $w$ | Compensation, operating surplus, taxes less subsidies | $x_j=\sum_i Z_{ij}+w_j$ |

Total value added across the economy equals total final demand (GDP identity, ignoring valuation differences such as import duties and trade margins).

#### Technical coefficients and the Leontief model

Technical coefficients express input requirements per unit of output:

$$A_{ij}=\frac{Z_{ij}}{x_j}$$

Substituting into the output identity gives $x=Ax+y$, which solves to:

$$x=(I-A)^{-1}y=Ly$$

$L=(I-A)^{-1}$ is the **Leontief inverse**. Its element $L_{ij}$ is the total (direct and indirect) output of sector $i$ needed per unit of final demand for sector $j$'s output.

**Value-added coefficients** are $v_j=w_j/x_j$. A fundamental identity follows from the accounting:

$$v^{\prime}L=\mathbf{1}^{\prime}$$

That is, when $L$ traces a unit of final demand back through every upstream stage, the value added generated across all sectors and countries sums to exactly one. This provides a built-in check on any calculation.

#### Production layers (tier decomposition)

When the spectral radius of $A$ is below one, the inverse expands as a power series:

$$L=I+A+A^{2}+A^{3}+\cdots$$

The terms have a direct supply chain meaning:

- $I$: the final good's own production.
- $A$: **Tier-1** inputs required per unit of output.
- $A^{2}$: **Tier-2** inputs (inputs required to make the Tier-1 inputs).
- $A^{k}$: **Tier-$k$** inputs.

This is the basis of production-layer and structural path analysis, which identify which chains of supplier relationships carry the most value or risk.

#### Multipliers and linkages

- **Output multiplier** of sector $j$: the column sum of $L$, which is the total output generated economy-wide per unit of final demand for $j$.
- **Value-added, income, and employment multipliers** are obtained by weighting with the corresponding coefficients.
- **Backward linkage** (Rasmussen–Hirschman style) measures a sector's reliance on inputs, using column sums of $L$.
- **Forward linkage** measures how much a sector's output is used as input elsewhere, using row sums of $L$ or of the Ghosh inverse.

#### The Ghosh (supply-driven) model

With allocation coefficients $B_{ij}=Z_{ij}/x_i$, the supply-side model $x^{\prime}=w^{\prime}(I-B)^{-1}$ traces how primary inputs propagate downstream. It is used for forward-linkage and supply-shock analysis, but its assumption that outputs are allocated in fixed proportions regardless of supply is often implausible, so results should be interpreted with caution.

#### Assumptions and their consequences

| Assumption | Meaning | Consequence |
| --- | --- | --- |
| Fixed coefficients (Leontief technology) | Input per unit of output is constant | No input substitution when prices change |
| Constant returns to scale | Linear scaling of inputs | Ignores scale effects and capacity limits |
| Homogeneous sector output | Each sector makes a single composite product | Aggregation bias in heterogeneous sectors |
| No supply constraints | Demand shocks are met in full | Overstates the ability to ramp up |
| Static structure | Coefficients reflect the benchmark year | Becomes outdated in fast-changing sectors |

---

### Multi-Regional and Inter-Country Input–Output Tables

An **ICIO** (or **MRIO**) table extends the transactions table to many countries. Each cell $Z^{rs}_{ij}$ shows sales from industry $i$ in country $r$ to industry $j$ in country $s$. Diagonal blocks ($r=s$) are domestic intermediate flows, and off-diagonal blocks ($r\neq s$) are intermediate trade. Final demand also has a destination: $Y^{rs}_i$ is the final demand of country $s$ for goods of industry $i$ from country $r$.

The global coefficient matrix $A$ has blocks $A^{rs}$, and the global Leontief inverse $L$ captures all cross-border and domestic linkages simultaneously.

**How the tables are built**

1. Start from national **supply and use tables** (SUTs) or input–output tables, which are compiled by statistical offices, usually in detail only at benchmark intervals.
2. Convert product-by-industry tables to harmonized industry-by-industry form using technology assumptions.
3. **Link countries** with bilateral trade data (merchandise and services), decomposing imports of each product into intermediate use by industry and final use. Because customs data do not say which industry used an import, a **proportionality assumption** is typical: imports of a product are allocated to users in the same proportions as total use.
4. **Benchmark** to national accounts and update annual tables using balancing techniques such as RAS (biproportional scaling), then reconcile asymmetries between mirror trade statistics.

**Major databases**

| Database | Provider | Scope (verify latest edition) |
| --- | --- | --- |
| **OECD ICIO and TiVA** | OECD | 2025 edition launched November 2025; 81 economies (38 OECD, 42 non-OECD, and a rest-of-world region) with separate tables for China and Mexico to separate processing trade; 50 economic activities (ISIC Rev.4); years 1995–2022; based on the 2008 System of National Accounts |
| **ADB MRIO** | Asian Development Bank | 62 economies plus rest of world in current and constant 2010 prices, with extended versions covering 72 or more economies; recent editions run to 2023 or 2024 depending on version; economies cover at least 93% of world GDP |
| **FIGARO** | Eurostat | EU inter-country supply, use, and input–output tables; the 2025 edition covers 2010–2023 (as reported in tool documentation) |
| **WTO–UIBE–ADB–IDE-JETRO GVC dataset** | WTO and partners | Annual GVC and value-added trade profiles; data portal lists coverage 1999–2023 |
| **GTAP, EXIOBASE, Eora** | Research consortia | Used for general-equilibrium modeling, environmental extensions, and wide country coverage; details vary by release [verify] |
| **WIOD** | University consortium | A widely used earlier database whose last release covered 2000–2014 [verify] |

Different databases differ in sector detail, country coverage, base year, treatment of processing trade, and estimation methods, so published indicators can differ between sources.

---

### Trade in Value Added Indicators

#### Definitions

| Indicator | Meaning |
| --- | --- |
| **Domestic value added in gross exports (DVA)** | Value added created in the exporting country that is embodied in its gross exports |
| **Foreign value added in gross exports (FVA)** | Value added created abroad that is embodied in the country's gross exports (import content of exports) |
| **Value added exports (VAX)** | Domestic value added that is absorbed in foreign final demand |
| **Returned (reflected) domestic value added** | Domestic value added that leaves in exports and returns embodied in imports for domestic use |
| **Value added balance** | Bilateral or total trade balance measured by value added absorbed rather than gross flows |
| **Backward GVC participation** | Foreign value added share of gross exports ($FVA/E$) |
| **Forward GVC participation** | Domestic value added in intermediate exports that partners re-export, as a share of gross exports (conventions differ between studies) |

#### Core formulas

Let $\hat v$ denote a diagonal matrix of value-added coefficients, $L$ the global Leontief inverse, $\hat e$ the diagonal matrix of gross exports by origin industry, and $Y$ the matrix of final demand by destination country.

**Value-added content of gross exports** (decomposition of gross exports by origin of value added):

$$M=\hat v\,L\,\hat e$$

The element $M_{j,i}$ is the value added of origin $j$ embodied in gross exports of industry $i$. Each column sums to the gross exports of that industry. For exporting country $s$, the rows belonging to $s$ give DVA and the remaining rows give FVA:

$$E_s=DVA_s+FVA_s$$

**Value added by origin and destination of final demand:**

$$T=\hat v\,L\,Y$$

The element $T_{j,r}$ is the value added of origin $j$ that is absorbed in final demand of destination $r$. For country $s$:

$$VAX_s=\sum_{r\ne s}T_{s,r}$$

**Relationship between the measures** (using a global Leontief inverse):

$$DVA_s=VAX_s+\text{Returned}_s$$

**Value-added bilateral balance** between countries $s$ and $r$:

$$B^{VA}_{sr}=T_{s,r}-T_{r,s}$$

compared with the gross balance $X_{sr}-X_{rs}$.

**Participation and position.** Backward participation is $FVA_s/E_s$. A position index in the style of Koopman, Wang, and Wei compares upstream and downstream involvement:

$$Position_s=\ln\!\Big(1+\frac{IV_s}{E_s}\Big)-\ln\!\Big(1+\frac{FV_s}{E_s}\Big)$$

where $IV_s$ is domestic value added in intermediates re-exported by partners and $FV_s$ is foreign value added in exports. Higher values indicate a more upstream position (supplying inputs for others).

**Upstreamness** (Antràs and coauthors) measures the average number of production stages between an industry's output and final use. With allocation coefficients $\Delta_{ij}=Z_{ij}/x_i$:

$$U=(I-\Delta)^{-1}\mathbf{1}$$

where $U_i\ge1$, and a value of 1 means the output goes entirely to final use. Related measures include average propagation length.

---

### Worked Example: A Three-Country Chain

**Example**

Country A produces primary inputs, Country B makes components, and Country C assembles final goods. All values are in currency units. Intermediate sales are A to B 30, A to C 10, and B to C 60. Final goods: A's own 20, B's own 40, and C's goods sold 70 to A, 50 to B, and 80 at home. The script builds $A$ and $L$, decomposes gross exports, computes value added by destination, and compares bilateral balances.

```python
import numpy as np

names = ["A", "B", "C"]
Z = np.array([[0, 30, 10],
              [0,  0, 60],
              [0,  0,  0]], dtype=float)   # intermediate sales: row = seller, col = buyer
Yd = np.array([[20,  0,  0],
               [ 0, 40,  0],
               [70, 50, 80]], dtype=float) # final goods: row = producer, col = destination

x = Z.sum(axis=1) + Yd.sum(axis=1)         # gross output
va = x - Z.sum(axis=0)                     # value added = output - intermediate inputs
v = va / x                                 # value-added coefficients
A = Z / x                                  # technical coefficients: Z[i, j] / x[j]
L = np.linalg.inv(np.eye(3) - A)           # Leontief inverse
assert np.allclose(v @ L, 1.0)             # value added through the chain sums to 1

# gross exports by producing country (intermediate + final, excluding domestic use)
e = (Z.sum(axis=1) - np.diag(Z)) + (Yd.sum(axis=1) - np.diag(Yd))

# 1) value-added content of gross exports (sums to gross exports)
M = (v[:, None] * L) * e[None, :]          # M[j, i]: VA of origin j in exports of i
dva = np.diag(M)
fva = np.round(M.sum(axis=0) - dva, 9) + 0.0

# 2) value added by origin and destination of final demand
T = (v[:, None] * L) @ Yd                  # T[j, r]: VA of origin j absorbed in r
vax = T.sum(axis=1) - np.diag(T)
returned = np.round(dva - vax, 9) + 0.0

def fmt(arr, f):
    return " ".join(f"{n}={a:{f}}" for n, a in zip(names, arr))

print("Output multipliers:", fmt(L.sum(axis=0), ".2f"))
print("Gross exports:", fmt(e, ".1f"))
print("DVA in exports:", fmt(dva, ".1f"))
print("FVA in exports:", fmt(fva, ".1f"))
print("VA exports (VAX):", fmt(vax, ".1f"))
print("Returned DVA:", fmt(returned, ".1f"))
print("VAX / gross exports:", fmt(vax / e, ".3f"))
print("Backward participation:", fmt(fva / e, ".2f"))
print(f"Total gross exports {e.sum():.1f} vs total value-added exports {vax.sum():.1f}")

G = Z + Yd                                 # gross bilateral flows (diagonal unused)
for s, r in [(0, 2), (1, 2), (0, 1)]:
    gross = G[s, r] - G[r, s]
    value = T[s, r] - T[r, s]
    print(f"Balance {names[s]}-{names[r]}: gross {gross:+.1f}, value added {value:+.1f}")

for k in (1, 2):                           # production layers: A^k = Tier-k inputs
    col = np.linalg.matrix_power(A, k)[:, 2]
    print(f"Tier-{k} inputs per unit of C output: A={col[0]:.2f} B={col[1]:.2f}")
```

**Output**

```text
Output multipliers: A=1.00 B=1.30 C=1.44
Gross exports: A=40.0 B=60.0 C=120.0
DVA in exports: A=40.0 B=42.0 C=78.0
FVA in exports: A=0.0 B=18.0 C=42.0
VA exports (VAX): A=30.2 B=31.5 C=78.0
Returned DVA: A=9.8 B=10.5 C=0.0
VAX / gross exports: A=0.755 B=0.525 C=0.650
Backward participation: A=0.00 B=0.30 C=0.35
Total gross exports 220.0 vs total value-added exports 139.7
Balance A-C: gross -60.0, value added -34.3
Balance B-C: gross +10.0, value added -15.7
Balance A-B: gross +30.0, value added +4.3
Tier-1 inputs per unit of C output: A=0.05 B=0.30
Tier-2 inputs per unit of C output: A=0.09 B=0.00
```

**Interpretation**

- **Double counting:** total gross exports are 220, but only 139.7 of value added is absorbed abroad. About 80.3, or 36.5% of gross exports, is repeated recording of the same value.
- **Country C:** it exports 120 but only 78 is its own value added (65%); the remaining 42 is Country A's and Country B's value added. Its backward participation is 0.35.
- **Country B:** its DVA of 42 splits into 31.5 absorbed abroad and 10.5 that returns embedded in C's final goods bought by B.
- **Bilateral balances:** A's gross deficit with C of 60 shrinks to 34.3 in value-added terms because C's exports to A carry A's own value added. B's gross surplus with C of 10 turns into a value-added deficit of 15.7, a sign change that gross statistics hide.
- **Tier decomposition:** per unit of C's output, A supplies 0.05 as a direct (Tier-1) input and another 0.09 through B (Tier-2), totaling the 0.14 element of $L$. Country A is mainly a Tier-2 supplier to C, so a firm in C that only maps its direct suppliers would see less than half of its A dependence.

The structure is stylized, with one sector per country, no inventories, and no taxes. Real tables have dozens of sectors per country and many more cross-border links, so numbers are illustrative only.

---

### Applications in Supply Chain Architecture

**1. Reading tariffs and trade policy correctly.** Tariffs apply to gross customs values, but the economic burden falls on value added across the chain. IO-based simulations can estimate how a tariff on a final assembler's exports reduces demand for upstream suppliers in third countries and how much of the content is domestic. Tariffs on intermediate goods cascade, so the effective rate of protection differs from the nominal rate (for example, taxing inputs raises costs for downstream exporters).

**2. Rules of origin and content thresholds.** Rules of origin are the criteria that determine the nationality of a product for tariff preferences. Regional value content thresholds (for example a minimum share of regional value added) can be checked against value-added accounts, and the tier decomposition shows which upstream inputs drive the share.

**3. Indirect dependency and risk propagation.** The Leontief inverse reveals second- and third-tier dependence on countries and industries that do not appear in direct trade. A country's exposure to a supplier region can be measured as the share of its final demand's value added that originates there, directly or indirectly. This supports country-risk and critical-minerals assessments by uncovering dependencies hidden behind intermediate processors.

**4. Hypothetical extraction and disruption scenarios.** Remove a sector or country by zeroing its rows and columns in $A$ to get $\tilde A$, recompute $\tilde L=(I-\tilde A)^{-1}$, and compare output or value added with the baseline. This approximates the structural loss from losing a supplier or route. Because the model has fixed coefficients and no substitution, it gives an upper-bound structural effect and not a forecast.

**5. Footprint accounting.** IO tables extended with satellite accounts (emissions, water, land, labor) allocate environmental or social impacts to final consumers and to traded goods, which supports carbon border adjustments, due-diligence reporting, and embedded-emissions analysis.

**6. GVC position and upgrading.** Participation, position, and upstreamness indicators show whether an economy mainly assembles imported inputs or supplies upstream inputs, and how services contribute to manufacturing exports.

**7. Strategic autonomy and industrial policy.** Value-added measures show whether a subsidy or local-content rule actually raises domestic value added or merely shifts final assembly. They also show how much of a "domestic" product is imported content.

**8. Linking to the firm.** National tables describe industries, not companies. To use them for firm decisions, map the firm's bill of materials to the sector classification and combine IO-based estimates with firm-level supplier and customs data.

---

### Recent Evidence and Data Developments (as of November 2026)

The points below summarize published indicators and secondary reports; verify them against the primary sources.

- **OECD ICIO and TiVA 2025 edition:** launched in November 2025, covering 81 economies and 50 activities for 1995–2022. It benchmarks to the latest national accounts, separates cross-border trade from direct purchases by non-residents, and splits China and Mexico to distinguish processing trade. TiVA country notes derived from it show domestic and foreign value added in exports, imports, and final demand.
- **GVC Development Report 2025** (ADB, WTO, and partners; titled "Rewiring GVCs in a Changing Global Economy"): reported that GVC-related trade accounted for about 46.3% of world trade in value-added terms, slightly below a 2022 peak of 48%, and that services have overtaken goods in GVC participation, with services value added now exceeding one-third of the content of manufacturing exports. Reports also describe the combined share of the most GVC-integrated economies falling from 76% in 2010 to about 63.6%, and China, the United States, and the European Union reducing their reliance on foreign value added in domestic consumption.
- **Rerouting through connector economies:** reporting on WTO analysis (January 2026) says indirect value-added routes between the United States and China through economies such as Mexico and Vietnam have grown while direct value-added trade between them fell. That pattern is consistent with relocation and regionalization, but attribution to specific policies would need further analysis [Inference].
- **Data lag:** with the latest ICIO year at 2022 and some WTO-related datasets reaching 2023, analyses of 2025–2026 tariff, export-control, and conflict effects rely on nowcasts, partial updates, or customs data and cannot yet be read directly from the tables.

---

### Data Quality and Limitations

- **Aggregation bias:** sector aggregation hides heterogeneity (for example, an electronics sector combining low-value assembly and high-value design).
- **Proportionality assumption:** allocating imports to users proportionally can misstate who actually uses imported inputs, especially in processing trade. Splitting China and Mexico tables partially addresses this.
- **Firm heterogeneity:** exporters, multinational affiliates, and processing firms differ in import content from domestic-market firms in the same industry.
- **Valuation and margins:** basic versus purchasers' prices, freight and insurance, trade margins, and taxes affect comparability.
- **Re-exports and hubs:** entrepôt and transit trade (for example through port hubs) can inflate gross trade and complicate origin attribution.
- **Profit shifting and intangibles:** value added attributed to low-tax jurisdictions may not reflect where production activity occurs, and factoryless producers and intellectual property are measured imperfectly.
- **Timeliness and revisions:** tables are revised when national accounts are revised, so indicators from different editions are not strictly comparable.
- **Static structure:** the linear model ignores substitution, price effects, capacity constraints, and dynamic adjustment.
- **Mirror data conflicts:** exports reported by one country rarely match imports reported by its partner, and reconciliation involves judgment.

---

### Practical Workflow for Analysts

1. **Define the question** (for example: how much of a country's final demand depends on a given supplier region, or what share of an export is domestic value added).
2. **Choose the database** and edition that match the country, sector detail, and years needed, and record the edition in the analysis.
3. **Harmonize classifications** between the table and the firm or product data (country codes, industry codes, currency, price basis).
4. **Compute $A$, $L$, and $v$** and verify the identity $v^{\prime}L=\mathbf{1}^{\prime}$ and that column sums of $M$ match gross exports.
5. **Select the decomposition** (DVA and FVA, VAX, bilateral balances, production layers, upstreamness) that matches the question.
6. **Run scenarios** if needed (tariff shock, hypothetical extraction, demand shift) and state the assumptions behind each.
7. **Validate** against national statistics and published TiVA indicators for sanity.
8. **Translate to the firm's tiers** by mapping products to sectors, estimating tier-by-tier dependence, and flagging nodes whose indirect exposure is high.
9. **Document limits** and refresh when new editions or nowcasts become available.

---

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img">
<rect width="760" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Three-Country Value Chain Example (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<rect x="30" y="100" width="160" height="80" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="110" y="124" font-weight="bold">Country A (primary)</text>
<text x="110" y="146">Value added 60</text>
<text x="110" y="164">Gross exports 40</text>
<rect x="300" y="100" width="160" height="80" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="380" y="124" font-weight="bold">Country B (components)</text>
<text x="380" y="146">Value added 70</text>
<text x="380" y="164">Gross exports 60</text>
<rect x="570" y="100" width="160" height="80" rx="6" fill="#e8f1fb" stroke="#1f5fa8" />
<text x="650" y="124" font-weight="bold">Country C (assembly)</text>
<text x="650" y="146">Value added 130</text>
<text x="650" y="164">Gross exports 120</text>
</g>
<g fill="none" stroke-width="2.5">
<line x1="190" y1="140" x2="298" y2="140" stroke="#1f5fa8" marker-end="url(#arrI)" />
<line x1="460" y1="140" x2="568" y2="140" stroke="#1f5fa8" marker-end="url(#arrI)" />
<path d="M110,98 C110,45 650,45 650,98" stroke="#1f5fa8" marker-end="url(#arrI)" />
<path d="M650,182 C650,290 110,290 110,184" stroke="#e67e22" marker-end="url(#arrF)" />
<path d="M610,182 C610,235 380,235 380,184" stroke="#e67e22" marker-end="url(#arrF)" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="244" y="130">30</text>
<text x="514" y="130">60</text>
<text x="380" y="62">10 (A to C intermediates)</text>
<text x="380" y="280">70 (C final goods to A)</text>
<text x="495" y="226">50 (C final goods to B)</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#555555">
<text x="30" y="308">Blue: intermediate flows. Orange: final goods flows. Gross exports 220, value-added exports 139.7.</text>
</g>
</svg>

The analytical workflow from question to tier-level interpretation:

```mermaid
flowchart TD
    A["Define question: exposure, balance, tariff, disruption"] --> B["Select database and edition: ICIO, MRIO, FIGARO"]
    B --> C["Harmonize countries, sectors, currency, price basis"]
    C --> D["Compute A, Leontief inverse L, value-added coefficients v"]
    D --> E{"Identity check: v'L equals 1?"}
    E -->|"No"| F["Fix data or classification issues"]
    F --> C
    E -->|"Yes"| G{"Choose analysis"}
    G -->|"Content of exports"| H["DVA, FVA, backward participation"]
    G -->|"Absorption"| I["VAX, returned value added, bilateral balances"]
    G -->|"Tier structure"| J["Production layers A^k, upstreamness"]
    G -->|"Scenario"| K["Tariff shock or hypothetical extraction"]
    H --> L["Interpret with limits and assumptions"]
    I --> L
    J --> L
    K --> L
    L --> M["Map to firm bill of materials and tiers"]
    M --> N["Refresh with new editions and nowcasts"]
```

---

**Conclusion**

Trade in Value Added and input–output analysis replace a ledger of border crossings with a map of where value is created and who ultimately depends on whom. The Leontief inverse turns a final product into tier-by-tier requirements, and multi-regional tables extend that logic across countries to separate domestic from foreign content, value added absorbed abroad from value added that returns, and gross from value-added balances. For supply chain architecture, the main use is revealing indirect dependencies and correcting policy and risk readings that gross statistics distort. The main discipline is to respect the method's assumptions, state the edition and year, and supplement the structural picture with current firm and customs data.

**Sources**

- [OECD: ICIO tables and TiVA database, launch of the 2025 edition](https://www.oecd.org/en/blogs/2025/11/oecd-inter-country-input-output-icio-tables-and-trade-in-value-added-tiva-database-launch-of-the-2025-edition.html)
- [OECD TiVA country notes: Germany (2025 edition coverage)](https://www.oecd.org/en/publications/trade-in-value-added-country-notes_f5cbfae2-en/germany_a3a3149f-en.html)
- [IIOA conference paper: OECD Inter-Country Input-Output Database, 2025 edition](https://www.iioa.org/conferences/32nd/papers/files/5640.pdf)
- [IIOA annex: development of the OECD ICIO database and related indicators, 2025 edition](https://www.iioa.org/conferences/32nd/papers/files/5640_ICIO-tiva-ghg2025annex.pdf)
- [OECD harmonised national input-output tables](https://search.oecd.org/sti/ind/input-outputtables.htm)
- [ADB: Multiregional Input-Output Tables](https://www.adb.org/what-we-do/data/regional-input-output-tables)
- [ADB: Economic Insights from Input-Output Tables for Asia and the Pacific](https://www.adb.org/publications/economic-insights-input-output-tables-asia-pacific)
- [WTO data portal: Global Value Chains dataset](https://data.wto.org/en/dataset/its_gvcs)
- [Summary of the Global Value Chain Development Report 2025 (Khan Global Studies)](https://currentaffairs.khanglobalstudies.com/global-value-chain-gvc-development-report-2025/)
- [Opportimes: WTO report on globalization and GVC integration (January 2026)](https://www.opportimes.com/?p=139975)
- [exvatools package news: OECD ICIO 2025, ADB MRIO, FIGARO editions](https://cran.r-project.org/web/packages/exvatools/news/news.html)

**Related Topics**

- Global value chain governance and upgrading (smile curve, lead-firm structures)
- Rules of origin and regional value content
- Tariff incidence, effective rate of protection, and trade policy simulation
- Structural path analysis and supply chain risk propagation
- Environmentally extended input–output analysis and embedded-emissions accounting
- Supply and use tables, national accounts, and trade statistics reconciliation
- Customs and firm-level data for supplier network mapping
- Services in global value chains and digital trade measurement