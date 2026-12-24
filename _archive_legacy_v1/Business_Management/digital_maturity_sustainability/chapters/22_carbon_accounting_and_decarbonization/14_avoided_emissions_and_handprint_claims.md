## Avoided Emissions and Handprint Claims


### Overview

**Avoided emissions** are an estimate of the greenhouse gas (GHG) emissions that are lower in a system because of the use of a product, service, or solution, compared with a defined alternative scenario. They are measured in $\text{CO}_2\text{e}$ and are conceptually located *outside* the reporting organization's own GHG inventory (Scopes 1, 2, and 3). Related terms include "Scope 4" (an informal label that is not part of the GHG Protocol standards), "enabled emissions reductions", "climate solutions impact", and "**carbon handprint**".

A **handprint** is the positive climate impact an organization generates for others through its products and services, usually contrasted with its **footprint**, which is the negative impact of its own operations and value chain. The term originates from sustainability communication and has been formalized by ISO-style and industry methodologies.

Avoided emissions differ in kind from the other quantities in carbon accounting:

| Quantity | What it represents | Located in the inventory? |
| --- | --- | --- |
| **Footprint (Scope 1, 2, 3)** | Emissions caused by the organization and its value chain | Yes |
| **Removals** | $\text{CO}_2$ taken from the atmosphere by the organization or credits it retires | Reported separately |
| **Carbon credits / offsets** | Instruments financing reductions or removals elsewhere | Reported separately |
| **Avoided emissions / handprint** | Comparative estimate of emissions lower in a customer's or society's system relative to a reference case | No, never netted |

**Key Points**

- Avoided emissions are a **comparison against a hypothetical scenario**, not a measurement of an actual emissions reduction in the organization's inventory.
- They must **never be subtracted** from Scope 1, 2, or 3 emissions or from net-zero progress calculations.
- Their credibility depends on the reference scenario, attribution method, system boundary, and transparency about uncertainty.
- Leading guidance (for example, the WBCSD's guidance on avoided emissions) treats them as complementary information, to be disclosed alongside, and never in place of, the footprint.

---

### Foundational Concepts

| Concept | Definition |
| --- | --- |
| **Reference scenario (baseline)** | The hypothetical situation that would exist without the assessed solution (for example, the incumbent technology customers would otherwise use) |
| **Solution scenario** | The situation where the assessed product or service is used |
| **Functional unit** | The quantified service delivered, used to ensure like-for-like comparison (for example, 1,000 passenger-km, 1 year of document storage) |
| **System boundary** | The set of life-cycle stages and processes included in both scenarios |
| **Attribution** | Allocation of the avoided emissions among the actors who enabled them (producers, suppliers, users, financiers) |
| **Additionality (in this context)** | Whether the reduction occurs because of the solution rather than because of independent trends |
| **Rebound effect** | Increased consumption triggered by efficiency or cost savings that partly or fully offsets the benefit |
| **Induced effects / enabling effects** | Second-order changes in behavior or markets caused by the solution |
| **Substitution** | Displacement of an incumbent product or practice by the solution |
| **Life cycle assessment (LCA)** | Method for quantifying environmental impacts across a product's life cycle, which underlies most avoided-emissions calculations |
| **Handprint** | Organization-level aggregate of positive climate impacts from its solutions |
| **Net handprint** | Handprint after deducting the solution's own life-cycle emissions, where the methodology does so |

---

### Why Avoided Emissions Matter and Why They Are Contested

**Reasons organizations assess avoided emissions**

- Communicating the value of climate solutions (renewables, efficiency, electrification, digitalization)
- Informing product design, investment, and portfolio strategy
- Meeting investor and customer interest in positive climate contributions
- Supporting the case that growth in certain products can reduce system-wide emissions

**Sources of controversy**

- **Hypothetical baselines**: The reference scenario can be chosen to flatter the result.
- **Mixing with inventory accounting**: Netting avoided emissions against footprint can hide real emissions and mislead stakeholders about net-zero progress.
- **Double counting across actors**: A supplier, manufacturer, and customer may each claim the same avoided tonne.
- **Rebound and market effects**: Avoided emissions in one product use may be offset by increased use elsewhere.
- **Uncertainty**: Estimates depend on assumptions about usage, lifetime, grid mix, and counterfactual behavior.

```mermaid
flowchart LR
    A[Reporting organization] --> B[Footprint: Scope 1, 2, 3 inventory]
    A --> C[Solutions sold or deployed]
    C --> D[Customer / society system]
    D --> E[Solution scenario emissions]
    D --> F[Reference scenario emissions]
    F --> G[Avoided emissions = Reference minus Solution]
    B --> H[Reported on its own]
    G --> I[Reported separately as information]
    H -.never netted against.- I
```

---

### Core Calculation

#### Basic Formula

For a single solution assessed over a defined period and functional unit:

$$AE = \left( E_{ref} - E_{sol} \right) \times Q$$

where $E_{ref}$ is the reference-scenario emissions per functional unit, $E_{sol}$ is the solution-scenario emissions per functional unit (including the solution's own life-cycle emissions), and $Q$ is the number of functional units delivered. A positive $AE$ indicates avoided emissions; a negative value indicates the solution increases emissions relative to the reference.

#### Life-Cycle Consistent Form

$$AE = \sum_{s} \left( E_{ref,s} - E_{sol,s} \right) \times Q$$

summed over life-cycle stages $s$ (materials, manufacturing, distribution, use, end of life), so that the solution's embodied emissions are not ignored.

#### Adjusted for Attribution and Rebound

$$AE_{attr} = AE \times \alpha \times \left( 1 - \rho \right)$$

where $\alpha$ is the share of the avoided emissions attributable to the reporting organization ($0 \le \alpha \le 1$) and $\rho$ is the rebound fraction ($0 \le \rho \le 1$).

**Example: Efficient Heating Product**

A manufacturer sells 5,000 heat pumps. Each replaces a gas boiler over a 15-year life.

| Parameter | Reference (gas boiler) | Solution (heat pump) |
| --- | --- | --- |
| Use-phase emissions per unit-year (kg $\text{CO}_2\text{e}$) | 2,400 | 800 |
| Manufacturing emissions per unit (kg $\text{CO}_2\text{e}$) | 600 | 1,500 |
| Lifetime (years) | 15 | 15 |

Lifetime emissions per unit:

$$E_{ref} = 600 + 2{,}400 \times 15 = 36{,}600 \text{ kg}$$



$$E_{sol} = 1{,}500 + 800 \times 15 = 13{,}500 \text{ kg}$$

Avoided per unit: $36{,}600 - 13{,}500 = 23{,}100$ kg $= 23.1$ t. For 5,000 units:

$$AE = 23.1 \times 5{,}000 = 115{,}500 \text{ t } \text{CO}_2\text{e (lifetime)}$$

Applying 10% rebound and full attribution ($\alpha = 1$):

$$AE_{attr} = 115{,}500 \times 1 \times (1 - 0.10) = 103{,}950 \text{ t}$$

**Output**

| Metric | Value (t $\text{CO}_2\text{e}$) |
| --- | --- |
| Gross avoided emissions (lifetime, 5,000 units) | 115,500 |
| After 10% rebound | 103,950 |
| Annualized (over 15 years, after rebound) | 6,930 |

(Illustrative figures. The use-phase factors assume particular fuel and grid emission factors that will change over a 15-year life, especially as grids decarbonize; sensitivity to those assumptions should be tested.)

---

### Reference Scenario Selection

The reference scenario drives the result more than any other choice.

| Reference Type | Description | Risk |
| --- | --- | --- |
| **Incumbent technology** | What the customer would most likely have used otherwise | Reasonable if evidence supports the market share assumption |
| **Market average** | Average product on the market | Can overstate benefit if the solution displaces already efficient products |
| **Best available alternative** | Leading comparable product | Conservative, but may understate the benefit |
| **Business-as-usual projection** | Forward-looking baseline including expected improvements | More realistic; needs defensible forecast |
| **Do nothing** | No service provided | Often inappropriate if the functional need would be met anyway |

**Key Points**

- The reference scenario should be **plausible, documented, and conservative**, and use the same functional unit and boundary as the solution scenario.
- Comparing a new product to an obsolete one (a "straw man" baseline) inflates results.
- Where grids and technologies are decarbonizing, a static baseline overstates avoided emissions in later years.

**Example: Baseline Sensitivity**

A software tool replaces a legacy process. Under a market-average reference, the avoided emissions are 1,000 t; under a best-alternative reference, they are 300 t.

$$\text{Range} = 300 \text{ to } 1{,}000 \text{ t}$$

Reporting only the upper value without the range would overstate certainty. [Inference: wide baseline-driven ranges are common in avoided-emissions studies.]

---

### Attribution and Double Counting

Several actors typically contribute to one avoided-emissions outcome (component supplier, product maker, installer, financier, operator). If each claims 100%, the sum exceeds the real reduction.

#### Allocation Approaches

| Method | Principle | Consideration |
| --- | --- | --- |
| **Value-added / revenue share** | Allocate by share of value or revenue contributed | Simple; value may not reflect climate contribution |
| **Cost share** | Allocate by share of cost of the solution | Similar to value-added |
| **Enabling contribution** | Allocate by assessed technical contribution of each component | More meaningful but more subjective |
| **Equal split** | Divide equally among actors | Easy but arbitrary |
| **Exclusive claim by final solution provider** | Only the integrator claims | Avoids double counting but may ignore suppliers |

Allocation factors must sum to at most 1:

$$\sum_{k} \alpha_k \le 1$$

**Example**

A solution avoids 10,000 t. The manufacturer contributes 60% of solution value, a component supplier 25%, and an installer 15%.

$$AE_{manufacturer} = 6{,}000 \text{ t}, \quad AE_{supplier} = 2{,}500 \text{ t}, \quad AE_{installer} = 1{,}500 \text{ t}$$



$$6{,}000 + 2{,}500 + 1{,}500 = 10{,}000 \text{ t}$$

If each claimed the full 10,000 t, the combined claims of 30,000 t would triple the real effect.

---

### Methodologies and Guidance

Several frameworks address avoided emissions and handprints. Their status and content evolve, so current versions should be checked [Unverified for current status of each].

| Framework / Guidance | Focus |
| --- | --- |
| **WBCSD Guidance on Avoided Emissions** | Principles and calculation guidance for assessing and communicating avoided emissions; emphasizes separate reporting, transparency, and conservative assumptions |
| **GHG Protocol** | Standards for the corporate inventory; avoided emissions fall outside the inventory boundary and are discussed in the Corporate Standard and Scope 3 Standard as "information separate from scopes" |
| **ISO 14067 and ISO 14040/14044** | Product carbon footprint and LCA methodologies that underpin the footprint side of comparisons |
| **ISO 14064-2** | Quantification of GHG emission reductions at the project level, relevant where baseline scenarios are defined |
| **Project-level methodologies (offset standards)** | Rigorous baseline and additionality tests, typically stricter than corporate avoided-emissions assessments |
| **Carbon handprint guidance (for example, industry and research-led guides)** | Approaches to defining handprint at product and organization levels |
| **SBTi guidance** | Treats avoided emissions as not counting toward science-based target progress or net-zero neutralization |
| **Sector-specific methods (for example, ICT sector enabling-effects guidance such as ITU-T L.1480 and GeSI-related work)** | Methods for assessing the avoided emissions from digital solutions in other sectors |

**Key Points**

- Avoided emissions assessments are **not equivalent to carbon credits**. Credits undergo third-party validation of additionality, baselines, and permanence; avoided-emissions estimates in corporate reports typically do not undergo equivalent scrutiny unless specifically assured.
- Where regulators and standard setters comment on climate claims, they emphasize substantiation and clarity of wording.

---

### Handprint at Organization Level

Aggregating across products yields an organizational handprint:

$$H_{org} = \sum_{p} AE_{p,attr}$$

where $AE_{p,attr}$ is the attributed avoided emissions of product or solution $p$ in the reporting period.

A **handprint-to-footprint ratio** is sometimes used:

$$R_{HF} = \frac{H_{org}}{F_{org}}$$

where $F_{org}$ is the organization's footprint (Scopes 1, 2, and 3) in the same period.

**Example**

| Product | Attributed avoided emissions (t/yr) |
| --- | --- |
| Heat pumps | 6,930 |
| Energy management software | 1,800 |
| Efficient motors | 3,270 |
| **Total handprint** | **12,000** |

If the organization's footprint is 30,000 t, then:

$$R_{HF} = \frac{12{,}000}{30{,}000} = 0.40$$

**Interpretation and caution**: A ratio of 0.40 does not mean the organization is 40% "offset". The two numbers have different natures and uncertainties and are never combined into a "net" figure for target purposes. Ratios can also mislead: an organization can raise the ratio by selling more solutions while its footprint stays flat or grows. [Inference: ratio-style metrics are most informative as trend indicators when accompanied by absolute footprint trends.]

---

### Digital and ICT Context

Digital solutions often claim enabling effects, such as reduced travel, dematerialization, optimized logistics, and energy-efficient buildings.

| Digital Solution | Potential Avoided-Emissions Mechanism | Key Caveats |
| --- | --- | --- |
| **Video conferencing** | Fewer business trips | Rebound (more meetings, new travel); baseline trip frequency |
| **Document management / e-government** | Less paper, printing, courier, and in-person travel | Added data center and device energy; paper reduction may already be a trend |
| **Smart building / energy management** | Lower energy use in buildings | Persistence of savings; occupant behavior |
| **Logistics optimization software** | Fewer vehicle-km | Network effects; induced demand |
| **Cloud migration** | Higher server utilization than on-premise | Counterfactual on-premise efficiency; provider energy mix |

**Example: Digital Document Workflow**

A municipal digital workflow replaces paper-based processing for 200,000 transactions per year.

| Parameter | Paper process (per transaction) | Digital process (per transaction) |
| --- | --- | --- |
| Paper, printing, courier (g $\text{CO}_2\text{e}$) | 45 | 0 |
| Citizen travel to counter (g $\text{CO}_2\text{e}$) | 300 | 40 |
| IT infrastructure and device energy (g $\text{CO}_2\text{e}$) | 0 | 22 |
| **Total** | **345** | **62** |

$$E_{ref} - E_{sol} = 345 - 62 = 283 \text{ g per transaction}$$



$$AE = 283 \times 200{,}000 = 56{,}600{,}000 \text{ g} = 56.6 \text{ t } \text{CO}_2\text{e per year}$$

Applying a 20% adjustment for uncertain citizen travel behavior (assuming only 80% of the assumed travel substitution is realized, applied as a rebound-style haircut):

$$AE_{adj} = 56.6 \times 0.80 = 45.3 \text{ t}$$

The 22 g digital cost is included in the solution scenario, which is the key step many weaker claims omit. Note that the dominant term is avoided citizen travel (260 g of the 283 g difference), so the result depends heavily on a behavioral assumption that should be evidenced by survey or transaction data. (Illustrative values only.)

---

### Substantiating a Claim: Workflow

```mermaid
flowchart TD
    A[Define purpose and intended claim] --> B[Define solution, functional unit, time period]
    B --> C[Select reference scenario and justify]
    C --> D[Set system boundary: same for both scenarios]
    D --> E[Collect data: activity, emission factors, lifetimes]
    E --> F[Calculate solution and reference emissions incl. life cycle]
    F --> G[Compute avoided emissions]
    G --> H[Apply attribution and rebound adjustments]
    H --> I[Uncertainty and sensitivity analysis]
    I --> J[Independent review or assurance where possible]
    J --> K[Disclose: method, assumptions, ranges, separate from inventory]
    K --> L[Periodic update as baselines and grids change]
```

---

### Uncertainty and Sensitivity Analysis

Avoided-emissions estimates carry compounded uncertainty from baseline choice, usage patterns, emission factors, and lifetimes.

**Combined uncertainty (simple propagation)**

If the estimate is the product of independent factors with relative standard uncertainties $u_i$, the combined relative uncertainty is approximately:

$$u_c = \sqrt{\sum_i u_i^2}$$

**Example**

An estimate depends on baseline emission factor (relative uncertainty 15%), usage hours (20%), and lifetime (10%):

$$u_c = \sqrt{0.15^2 + 0.20^2 + 0.10^2} = \sqrt{0.0225 + 0.04 + 0.01} = \sqrt{0.0725} \approx 0.269$$

An estimate of 10,000 t therefore has a combined relative uncertainty of about 27%, or roughly 10,000 $\pm$ 2,700 t. (This quadrature approach assumes independent, multiplicative factors; correlated inputs and a difference of two large numbers, as in $E_{ref} - E_{sol}$, can produce larger relative uncertainty in the result than in either term.)

**Methods**

- One-at-a-time sensitivity on baseline, lifetime, usage, and emission factors
- Scenario ranges (low, central, high) reported rather than a single point
- Monte Carlo simulation using distributions for key inputs, reporting P10, P50, and P90
- Conservative defaults when evidence is weak

**Example: Time-Varying Grid Factor**

A device saves 1,000 MWh per year. If the grid factor falls linearly from 0.50 to 0.20 t/MWh over 10 years, the average factor is 0.35 t/MWh, giving $1{,}000 \times 0.35 \times 10 = 3{,}500$ t over the period, rather than $1{,}000 \times 0.50 \times 10 = 5{,}000$ t with a static factor. The static assumption would overstate by about 43% relative to the dynamic result.

---

### Reporting and Communication Principles

| Principle | Practice |
| --- | --- |
| **Separation** | Report avoided emissions apart from Scope 1, 2, and 3 and never net them |
| **Transparency** | Disclose reference scenario, boundary, functional unit, assumptions, and data sources |
| **Conservatism** | Prefer cautious assumptions where evidence is limited |
| **Completeness** | Include the solution's own life-cycle emissions in the solution scenario |
| **Attribution** | State the allocation approach and avoid claiming the full effect when others contributed |
| **Time and vintage** | State the period and whether the figure is annual or lifetime |
| **Uncertainty** | Provide ranges and explain key drivers |
| **Verification** | Seek third-party review where claims are prominent |
| **Context** | Present alongside the footprint and the reduction trajectory |
| **Precise wording** | Use "avoided emissions" or "enabled reductions" and avoid implying inventory offsets |

**Wording guidance**

| Weaker wording | Stronger wording |
| --- | --- |
| "We are carbon negative because our products avoid more than we emit" | "Our operations and value chain emitted X t; separately, we estimate our solutions enabled Y t of avoided emissions (range Z to W) under stated assumptions" |
| "Our customers saved 1 million tonnes" | "We estimate our products enabled approximately 1 million tonnes of avoided emissions over their lifetime, based on [reference scenario]" |
| "Net-zero thanks to our handprint" | "Our net-zero progress is measured on inventory reductions; avoided emissions are reported separately as additional information" |

**Key Points**

- Regulators in several jurisdictions have been tightening rules on environmental claims, so unsubstantiated "net positive" or "carbon negative" claims based on avoided emissions carry legal and reputational risk [Unverified for specific current requirements in each jurisdiction].
- Claims should be proportional to the evidence and written for the intended audience to avoid misinterpretation.

---

### Implementation: Computing Avoided Emissions in Code

**Example**

```python
from dataclasses import dataclass
from typing import List
import math

@dataclass
class Scenario:
    manufacturing_kg: float       # per unit
    use_kg_per_year: float        # per unit-year
    lifetime_years: int

    def lifetime_kg(self) -> float:
        return self.manufacturing_kg + self.use_kg_per_year * self.lifetime_years

def avoided_emissions_t(ref: Scenario, sol: Scenario, units: int,
                        alpha: float = 1.0, rebound: float = 0.0) -> float:
    per_unit_kg = ref.lifetime_kg() - sol.lifetime_kg()
    gross_t = per_unit_kg * units / 1000.0
    return gross_t * alpha * (1 - rebound)

def combined_uncertainty(rel_uncertainties: List[float]) -> float:
    return math.sqrt(sum(u * u for u in rel_uncertainties))

def handprint_ratio(handprint_t: float, footprint_t: float) -> float:
    return handprint_t / footprint_t

ref = Scenario(manufacturing_kg=600, use_kg_per_year=2400, lifetime_years=15)
sol = Scenario(manufacturing_kg=1500, use_kg_per_year=800, lifetime_years=15)

gross = avoided_emissions_t(ref, sol, units=5000)
net = avoided_emissions_t(ref, sol, units=5000, alpha=1.0, rebound=0.10)
u = combined_uncertainty([0.15, 0.20, 0.10])

print(f"Gross avoided (lifetime):   {gross:,.0f} tCO2e")
print(f"After rebound (lifetime):   {net:,.0f} tCO2e")
print(f"Annualized after rebound:   {net / 15:,.0f} tCO2e/yr")
print(f"Combined rel. uncertainty:  {u * 100:.1f}%")
print(f"Handprint/footprint ratio:  {handprint_ratio(12_000, 30_000):.2f}")
```

**Output**

```text
Gross avoided (lifetime):   115,500 tCO2e
After rebound (lifetime):   103,950 tCO2e
Annualized after rebound:   6,930 tCO2e/yr
Combined rel. uncertainty:  26.9%
Handprint/footprint ratio:  0.40
```

(Rounding behavior may vary slightly by environment. The model is simplified: it assumes constant emission factors over the lifetime and ignores time-varying grids, discounting of future avoided emissions, and end-of-life stages.)

---

### Relationship to Offsets, Removals, and Net Zero

| Aspect | Avoided Emissions (Handprint) | Carbon Credits (Offsets) | Removals |
| --- | --- | --- | --- |
| **Who benefits** | Customers or society using the solution | Buyer claiming compensation | Inventory owner or credit buyer |
| **Verification** | Typically self-assessed; sometimes reviewed | Registry-validated and verified | Registry or inventory verification |
| **Counts toward net-zero neutralization** | No | Limited roles under current standards (removals for residual emissions) | Yes, for residual emissions under leading standards |
| **Offsets inventory emissions** | No | Not an inventory reduction; reported separately | Reported separately |
| **Primary purpose** | Communicate solution impact; guide product strategy | Finance mitigation beyond the inventory | Neutralize residual emissions |

**Key Points**

- Treating avoided emissions as an offset is a common and consequential error: it conflates an unverified comparative estimate with a verified, retired, serialized credit.
- An organization with a large handprint still needs to reduce its own footprint in line with science-based pathways.

---

### Risks, Limitations, and Criticisms

- **Baseline manipulation**: Choosing a weak reference inflates the result.
- **Greenwashing exposure**: Headline "net positive" claims can mislead and attract regulatory and legal scrutiny.
- **Double counting**: Multiple actors claiming the same avoided tonnes overstate collective impact.
- **Rebound and system effects**: Efficiency gains may increase consumption; solutions may lock in infrastructure with long-term consequences.
- **Non-additionality**: The reduction might have occurred anyway because of regulation, market trends, or customer behavior.
- **Temporal mismatch**: Embodied emissions occur up front while savings accrue later, and future grids will be cleaner.
- **Data limitations**: Customer usage data and counterfactual behavior are often unavailable.
- **Incentive distortion**: Emphasizing handprint can divert attention from reducing the footprint.
- **Lack of harmonization**: Methods differ across sectors and frameworks, which complicates comparison between companies.
- **Moral hazard**: Fossil-linked firms could use avoided-emissions arguments to deflect from their core emissions [Inference: the extent depends on claim wording and context].

---

### Best Practices

- Report the **full footprint first**, then avoided emissions separately, and never net them.
- Define the functional unit, boundary, and period explicitly and apply them to both scenarios.
- Justify a **plausible, conservative reference scenario**, and show results under alternative baselines.
- Include the solution's own life-cycle emissions, including manufacturing, operation, and end of life.
- Apply and disclose an attribution method to prevent double counting.
- Consider rebound effects and time-varying emission factors.
- Provide uncertainty ranges and sensitivity analysis rather than a single figure.
- Follow recognized guidance (for example, WBCSD) and document deviations.
- Seek independent review or assurance for prominent claims.
- Use precise wording and avoid "carbon neutral", "net zero", or "carbon negative" language derived from avoided emissions.
- Maintain consistent methods over time and explain methodological changes.
- Treat the handprint as a strategic tool for product design and portfolio decisions, not as a substitute for decarbonization.

---

### Common Mistakes

- Subtracting avoided emissions from Scope 1, 2, or 3 totals.
- Comparing a new product with an outdated or unrepresentative baseline.
- Omitting the solution's own life-cycle emissions.
- Claiming 100% of an outcome that several actors enabled.
- Using static emission factors over long lifetimes in decarbonizing systems.
- Ignoring rebound and induced effects.
- Presenting a single point estimate without uncertainty or assumptions.
- Reporting lifetime avoided emissions as if they were annual figures.
- Describing avoided emissions as "reductions we achieved".
- Using handprint-to-footprint ratios without showing absolute footprint trends.

---

### Conclusion

Avoided emissions and handprint claims describe the potential climate benefit of an organization's products and services for others, relative to a defined reference scenario. They are valuable for product strategy and for communicating solution impact, but they are inherently comparative, assumption-dependent, and distinct from the verified quantities in an emissions inventory. Credible practice rests on a transparent and conservative baseline, a complete life-cycle boundary, explicit attribution and rebound treatment, quantified uncertainty, and strict separation from Scope 1, 2, and 3 reporting and from net-zero progress. Used with that discipline, handprint analysis complements decarbonization of the organization's own footprint; used loosely, it creates greenwashing and double-counting risk.

**Related Topics**

- WBCSD guidance on avoided emissions
- GHG Protocol inventory boundaries and "information separate from scopes"
- Life cycle assessment (ISO 14040/14044) and product carbon footprints (ISO 14067)
- Baseline and additionality assessment in project-level methodologies (ISO 14064-2)
- Rebound effects and Jevons paradox in efficiency and digitalization
- ICT enabling effects and dematerialization assessment
- Carbon removals, offsets, and voluntary carbon markets
- Net-zero standards and neutralization of residual emissions
- Green claims regulation and substantiation requirements
- Uncertainty analysis and Monte Carlo simulation for emissions estimates
- Attribution and allocation methods for shared climate benefits