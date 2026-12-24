## Renewable Energy Procurement Instruments (PPAs, RECs, Guarantees of Origin)


### Overview

**Renewable energy procurement instruments** are the contractual and certificate-based mechanisms organizations use to source renewable electricity and to claim the associated environmental attributes in GHG accounting. Because electrons on a grid are physically indistinguishable once mixed, the *physical delivery of power* and the *environmental claim to its renewable origin* are separable. Instruments therefore fall into two broad families:

- **Contracts for energy (and often attributes)**: Power Purchase Agreements (PPAs), green tariffs, and utility programs, in which a buyer commits to purchase output from a specific project or product.
- **Energy Attribute Certificates (EACs)**: Tradable, standardized records that represent one megawatt-hour (MWh) of renewable generation. Regional names include **Renewable Energy Certificates (RECs)** in North America, **Guarantees of Origin (GOs)** in the European Economic Area, **International RECs (I-RECs)** in many emerging markets, and **Tradable Instruments for Global Renewables (TIGRs)** and others in specific registries.

An **Energy Attribute Certificate (EAC)** is a market instrument that conveys the environmental attributes (such as the fact that the energy was generated from a renewable source and, in some systems, the emissions profile) of one MWh of electricity, separate from the physical energy itself.

These instruments feed directly into **Scope 2 market-based accounting**, where a reporter's emission factor reflects its contractual choices rather than the grid average. The GHG Protocol Scope 2 Guidance defines two reporting methods:

- **Location-based**: Uses average grid emission factors for the region where consumption occurs. Contractual instruments do not alter the result.
- **Market-based**: Uses emission factors tied to the reporter's contractual instruments (EACs, PPAs, supplier-specific rates, residual mix).

**Key Points**

- Procurement instruments change the *market-based* Scope 2 figure only; the *location-based* figure is unaffected.
- A certificate must be **retired (cancelled)** on behalf of the claimant, and not resold or double claimed, for the claim to be valid.
- Instruments differ in additionality (whether they cause new renewable capacity), cost, risk, and credibility.
- Dual reporting of location-based and market-based Scope 2 is required under the GHG Protocol Scope 2 Guidance.

---

### Foundational Concepts

| Concept | Definition |
| --- | --- |
| **Environmental attribute** | The renewable characteristics of generation (source, location, vintage, emissions profile) that can be tracked and conveyed separately from electrons |
| **Bundled vs. unbundled** | *Bundled*: attributes sold together with the physical energy. *Unbundled*: attributes sold separately as certificates |
| **Additionality** | Whether the purchase causes new renewable capacity to exist that otherwise would not have been built |
| **Vintage** | The year (or period) in which the MWh was generated |
| **Retirement / cancellation** | Permanent removal of a certificate from circulation upon being claimed by an end user |
| **Double counting** | Two parties claiming the same MWh attributes, which invalidates claims |
| **Residual mix** | The grid mix remaining after all tracked and claimed attributes are removed; used to prevent double counting in market-based accounting |
| **Deliverability / market boundary** | The geographic area within which a certificate may be used to match consumption, typically a connected market |
| **Temporal matching** | Alignment between the period of generation and the period of consumption (annual, monthly, hourly) |
| **Spatial matching** | Alignment between where generation occurs and where consumption occurs |

---

### Instrument Taxonomy

```mermaid
flowchart TD
    A[Renewable Electricity Procurement] --> B[Contracts with Project or Utility]
    A --> C[Energy Attribute Certificates]
    B --> B1[Physical PPA: on-site]
    B --> B2[Physical PPA: off-site / sleeved]
    B --> B3[Virtual PPA / Financial PPA]
    B --> B4[Utility Green Tariff]
    B --> B5[Direct Ownership: on-site generation]
    C --> C1[RECs: North America]
    C --> C2[Guarantees of Origin: Europe]
    C --> C3[I-RECs: Global]
    C --> C4[Other regional schemes]
```

---

### Power Purchase Agreements (PPAs)

A **Power Purchase Agreement** is a long-term contract (commonly 10 to 25 years) between a generator and a buyer to purchase electricity, and usually its environmental attributes, at agreed terms.

#### Types of PPAs

| Type | Description | Physical Delivery | Typical Features |
| --- | --- | --- | --- |
| **On-site PPA** | A third party owns and operates generation on the buyer's premises and sells power to the buyer | Yes (behind the meter) | Reduces grid purchases; third-party ownership and financing |
| **Off-site physical PPA (sleeved)** | A utility or retailer "sleeves" power from a remote project to the buyer | Yes, via the grid and the sleeving party | Requires a supportive market structure and a counterparty such as a retailer |
| **Virtual (financial) PPA, VPPA** | A financial contract for differences; no physical delivery between the parties | No | Buyer receives attributes (RECs/GOs) and settles price difference |
| **Aggregated PPA** | Several smaller buyers pool demand to contract with one project | Varies | Lowers entry barrier for smaller organizations |
| **Corporate PPA with storage / hybrid** | Combines generation with batteries or multiple technologies | Varies | Improves time-matching and firmness |

#### Virtual PPA Settlement Mechanics

In a contract for differences structure, the buyer pays or receives the difference between the fixed **strike price** and the market (settlement) price at a reference node or hub for each settlement interval:

$$S = \left( P_{market} - P_{strike} \right) \times Q_{gen}$$

where $S$ is the settlement amount to the buyer (positive means the buyer receives money), $P_{market}$ is the market price, $P_{strike}$ is the fixed contract price, and $Q_{gen}$ is the project's generated volume in the interval (or a contracted share of it).

The buyer continues to purchase physical power from its own retailer at the market price, so the *net* effective cost approximates the strike price, while the buyer receives the attributes.

**Example**

A buyer signs a VPPA for 50,000 MWh/yr at a strike price of 45 per MWh. Over a settlement period, the project generates 4,000 MWh and the market price averages 60 per MWh.

$$S = (60 - 45) \times 4{,}000 = 60{,}000$$

The buyer receives 60,000. If the market price had averaged 35, then:

$$S = (35 - 45) \times 4{,}000 = -40{,}000$$

and the buyer would pay 40,000. Either way, the buyer's net cost for those MWh, taking its separate retail purchase into account, is approximately the strike price (ignoring basis risk and fees).

**Output**

| Market price | Settlement to buyer | Retail purchase cost (4,000 MWh) | Net cost (retail - settlement) | Effective price per MWh |
| --- | --- | --- | --- | --- |
| 60 | +60,000 | 240,000 | 180,000 | 45 |
| 35 | -40,000 | 140,000 | 180,000 | 45 |

(Illustrative; assumes the buyer's retail price equals the settlement price and consumption at least matches generation. Real contracts differ.)

#### PPA Risks and Considerations

- **Basis risk**: The difference between the price at the project's node and the price at the buyer's load. Settlement at the generator node can leave the buyer exposed to differences from its own retail price.
- **Shape and volume risk**: Wind and solar output does not follow load; generation may be high when prices are low (the "cannibalization" or capture-price effect).
- **Credit and counterparty risk**: Long tenors require creditworthy counterparties; credit support (letters of credit, guarantees) may be required.
- **Regulatory risk**: Changes in market rules or policy can alter contract economics.
- **Accounting treatment**: VPPAs may be treated as derivatives under some accounting standards, causing fair-value volatility in financial statements (treatment depends on the standard and jurisdiction; consult accounting advisors).
- **Curtailment and negative prices**: Contracts specify who bears the cost when generation is curtailed.
- **Change in law and termination terms**: Allocation of risk if regulations or grid rules change materially.

---

### Renewable Energy Certificates (RECs)

In North America, a **REC** represents the environmental attributes of 1 MWh of renewable generation and is tracked in regional registries (for example, M-RETS, NAR, WREGIS, PJM-GATS, NEPOOL-GIS, ERCOT's REC program). Each registry issues unique serial-numbered certificates, tracks transfers, and records retirement.

#### Characteristics

- **Unbundled RECs** can be purchased separately from physical power; they are the lowest-cost, fastest route to a market-based Scope 2 reduction.
- **Vintage and eligibility**: Buyers typically specify the generation year and technology (wind, solar, etc.).
- **Compliance vs. voluntary RECs**: *Compliance* RECs are used by utilities to meet Renewable Portfolio Standards (RPS) obligations; *voluntary* RECs are purchased by organizations to support claims. Retirement into a compliance program removes them from the voluntary market.
- **Price variability**: Prices depend on technology, vintage, region, and policy.

#### Quality Considerations

Not all RECs are equally credible. Evaluation criteria include:

| Criterion | Question |
| --- | --- |
| **Vintage** | How close is the generation year to the consumption year? |
| **Location** | Is the generator within the same market boundary as the consumption? |
| **Age of facility** | Is it a new facility, or an existing, long-operating one (affects additionality)? |
| **Certification** | Is the certificate certified by an independent standard such as Green-e? |
| **Registry tracking** | Is it tracked in a recognized registry with retirement records? |
| **Delivery of retirement** | Is retirement made on the claimant's behalf and evidenced? |

---

### Guarantees of Origin (GOs)

A **Guarantee of Origin** is the European system for tracking renewable electricity attributes, established under the EU Renewable Energy Directive framework and issued per MWh. Each EU member state (and several associated countries) designates an **issuing body** that issues GOs to producers and administers transfers and cancellations. The **Association of Issuing Bodies (AIB)** operates the **European Energy Certificate System (EECS)**, a standard that enables cross-border transfer of GOs among participating domains via a central hub.

#### Key Features

- **One GO = 1 MWh** of renewable electricity (some jurisdictions also issue GOs for other energy carriers such as high-efficiency cogeneration, gas, hydrogen, and heating/cooling, depending on rules).
- **Validity period**: GOs must generally be used within a defined period after generation (the EU framework commonly sets a validity of 12 months after production, with a short additional window for cancellation; consult the current Directive text and national implementation for exact terms).
- **Cancellation**: A GO is cancelled on behalf of the consumer or supplier to substantiate a renewable electricity claim. Suppliers use GOs to prove the share of renewables in their disclosure to customers.
- **Residual mix**: The AIB publishes residual mix figures for European countries, which should be used for the market-based emission factor for unclaimed electricity.
- **Cross-border transfer**: Trade is possible among domains connected through the AIB hub, which means a GO can originate in a different country from consumption; whether such a certificate satisfies a given claim standard (for example, requiring same-market delivery) depends on the standard being applied.

#### GO Market Considerations

- Because GOs are widely available from existing hydro (including long-operating reservoirs and pumped sources) and other existing assets, prices can be low and additionality limited in some markets [Inference: the strength of this effect varies by country and year].
- Some corporate programs and standards increasingly request specific technology, age, and national-origin criteria to improve credibility.

---

### Other Certificate Systems

| Scheme | Region | Notes |
| --- | --- | --- |
| **I-REC** | Many countries across Africa, Asia, Latin America, the Middle East, and elsewhere | Issued through the I-REC Standard Foundation framework via local issuers; widely used where no national scheme exists |
| **TIGR** | Global (administered by a registry provider) | Registry-based tracking with attribute details |
| **REGO** | United Kingdom | Renewable Energy Guarantees of Origin, administered by the electricity regulator; analogous to GOs |
| **LGCs** | Australia | Large-scale Generation Certificates under national renewable energy target rules |
| **Other national schemes** | Various | Rules differ by country; some national programs differ in whether they convey emissions attributes or support compliance obligations |

Certificate system names, operators, and eligibility rules change over time, so current rules should be verified with the relevant issuer or registry [Unverified for current status in each jurisdiction]. In the Philippines, where renewable electricity is commonly sourced via supply contracts under the Green Energy Option Program and retailers, and where certificate options include I-REC issuance for eligible generators, the applicable regulatory framework and available instruments should be confirmed with the energy regulator and the contracted supplier [Unverified].

---

### Utility and Supplier-Based Instruments

- **Green tariffs / green pricing programs**: A utility offers customers a renewable product, often backed by supply from specific or portfolio resources, with attributes delivered to the participant.
- **Supplier-specific emission factors**: Market-based accounting can use an emission factor disclosed by the electricity supplier if the supplier provides credible, tracked, and non-double-counted data.
- **Community or shared renewables**: Customers subscribe to a share of a local project and receive credits or attributes.
- **On-site generation**: Self-generated renewable electricity consumed on-site has attributes held by the owner unless they are sold; if the generator sells the RECs, the consumer cannot claim the renewable use.

---

### Scope 2 Market-Based Accounting with Instruments

The market-based Scope 2 emissions of a facility are:

$$E_{S2,mkt} = \sum_{k} \left( Q_k \times EF_k \right)$$

where $Q_k$ is the electricity quantity (MWh) covered by instrument or source category $k$ and $EF_k$ is its emission factor (t $\text{CO}_2\text{e}$ per MWh). The GHG Protocol Scope 2 Guidance specifies a hierarchy of emission factors for the market-based method, in order of preference:

1. Energy attribute certificates (or equivalent instruments) retired on the reporter's behalf
2. Contracts (direct, such as PPAs) conveying attributes
3. Supplier-specific emission rates
4. Residual mix factors
5. Grid-average factors (if no better data are available, with disclosure)

**Example**

A facility consumes 10,000 MWh in a year. The location-based grid factor is 0.60 t/MWh. The organization retires RECs/GOs for 6,000 MWh (EF = 0) and has no other instruments; the residual mix factor is 0.68 t/MWh for the remaining 4,000 MWh.

$$E_{S2,loc} = 10{,}000 \times 0.60 = 6{,}000 \text{ t}$$



$$E_{S2,mkt} = 6{,}000 \times 0 + 4{,}000 \times 0.68 = 2{,}720 \text{ t}$$

The market-based figure is 2,720 t versus a location-based 6,000 t. Note the residual mix (0.68) is higher than the grid average (0.60): after renewable attributes are removed and claimed elsewhere, the unclaimed pool is more carbon-intensive.

**Output**

| Method | Calculation | Result (t CO2e) |
| --- | --- | --- |
| Location-based | 10,000 x 0.60 | 6,000 |
| Market-based | (6,000 x 0) + (4,000 x 0.68) | 2,720 |

(Figures are illustrative.)

#### Quality Criteria for Market-Based Claims (GHG Protocol Scope 2 Quality Criteria)

Instruments used in the market-based method should, at minimum:

- Convey the direct GHG emission rate attribute associated with the unit of electricity delivered
- Be the only instrument that carries the GHG emission rate attribute claim for that electricity
- Be tracked and redeemed, retired, or cancelled by or on behalf of the reporting entity
- Be issued and redeemed as close as possible to the period of energy consumption to which the instrument is applied
- Be sourced from the same market in which the reporting entity's electricity-consuming operations are located and to which the instrument is applied

---

### Additionality and Impact

**Additionality** debates distinguish between *accounting claims* and *real-world emissions impact*.

| Instrument | Typical Additionality Strength [Inference] | Reason |
| --- | --- | --- |
| New-build off-site PPA | Higher | Long-term revenue commitment can enable financing of new capacity |
| On-site generation | Higher | Directly adds capacity serving the buyer's load |
| Unbundled RECs/GOs from existing assets | Lower | Revenue may be small relative to project economics; the plant would likely operate regardless |
| Green tariff with new-build commitment | Moderate to higher | Depends on contract structure and procurement of new resources |

Even instruments with weaker additionality can satisfy market-based accounting criteria, so *claim validity* and *impact* should be treated as separate questions. Some organizations and standards (for example, RE100's technical criteria and various corporate procurement guidelines) set stricter expectations on sourcing, such as preferring PPAs or newer assets and requiring same-market sourcing; the specific current criteria should be checked with the relevant program.

---

### Temporal and Spatial Matching: Toward 24/7 Carbon-Free Energy

Annual matching allows a buyer to claim 100% renewable while still drawing fossil-heavy grid power in hours when its contracted renewables are not producing. **Hourly matching** (24/7 carbon-free energy, CFE) evaluates the share of consumption matched by carbon-free supply in each hour.

The **hourly CFE score** over a period can be expressed as:

$$CFE = \frac{\sum_{h} \min\left( L_h,\; G_h \right)}{\sum_{h} L_h}$$

where $L_h$ is the load in hour $h$ and $G_h$ is the contracted carbon-free generation allocated to the buyer in hour $h$ (both in MWh).

**Example**

Over four sample hours:

| Hour | Load $L_h$ (MWh) | Contracted generation $G_h$ (MWh) | $\min(L_h, G_h)$ |
| --- | --- | --- | --- |
| 1 (night) | 10 | 0 | 0 |
| 2 (morning) | 10 | 8 | 8 |
| 3 (midday) | 10 | 20 | 10 |
| 4 (evening) | 10 | 2 | 2 |

$$\text{Annual-style match} = \frac{\sum G_h}{\sum L_h} = \frac{30}{40} = 75\%$$

(though capped at 100% by annual volume only when total generation covers total load; here total generation of 30 MWh is below total load of 40 MWh, so the annual ratio is 75%). The hourly metric is:

$$CFE = \frac{0 + 8 + 10 + 2}{40} = \frac{20}{40} = 50\%$$

The gap arises because the midday surplus of 10 MWh cannot offset the night-time deficit under hourly accounting. If the same quantity of generation were considered on an annual basis with enough volume, an organization could report 100% while its hourly match remains well below that.

**Key Points**

- Hourly matching improves the credibility of claims and incentivizes storage, wind/solar diversification, and firm clean power.
- It requires hourly generation and consumption data and, for certificates, systems capable of recording sub-annual timestamps. Several registries and pilot programs are developing or supporting granular certificates; their status and rules change quickly [Unverified for current availability].
- The GHG Protocol has been reviewing Scope 2 guidance, including questions around hourly matching and deliverability; the revision status should be checked directly with the GHG Protocol [Unverified for current timeline and outcome].

---

### Procurement Strategy and Instrument Selection

```mermaid
flowchart TD
    A[Quantify electricity demand by site and market] --> B[Set renewable target: annual or hourly, timeline]
    B --> C{Can you generate on-site?}
    C -->|Yes| D[Install on-site generation; retain attributes]
    C -->|Partly| E[Cover residual demand]
    C -->|No| E
    E --> F{Market supports off-site PPA?}
    F -->|Yes, large load| G[Negotiate physical or virtual PPA]
    F -->|Small load| H[Aggregated PPA or green tariff]
    F -->|Not available| I[Utility green tariff or supplier contract]
    G --> J[Cover shortfall and timing gaps]
    H --> J
    I --> J
    J --> K[Purchase certificates: RECs, GOs, I-RECs with quality criteria]
    K --> L[Retire certificates in claimant's name]
    L --> M[Report market-based Scope 2 with dual reporting]
    M --> N[Review portfolio annually and improve quality]
```

#### Decision Factors

| Factor | Considerations |
| --- | --- |
| **Load size and credit** | PPAs usually require large, stable load and creditworthiness |
| **Market structure** | Deregulated markets enable sleeved and virtual PPAs; vertically integrated markets may rely on utility programs |
| **Budget and cost certainty** | PPAs provide long-term price hedging; certificates provide low-cost, short-term compliance |
| **Additionality goals** | New-build PPAs or on-site generation for stronger impact |
| **Speed** | Certificates can be purchased quickly; PPAs may take months to years |
| **Risk appetite** | VPPAs carry price and basis risk; certificates carry quality and regulatory risk |
| **Reporting standards** | Align with the framework in use (GHG Protocol, RE100, CDP, SBTi, regional rules) |

---

### Cost Evaluation

#### Levelized Premium of a PPA

The effective cost premium of a PPA relative to the buyer's reference price can be expressed as:

$$\Delta C = \left( P_{strike} - P_{ref} \right) \times Q$$

where $P_{ref}$ is the buyer's reference price (e.g., expected retail energy price) and $Q$ is the contracted volume. A negative $\Delta C$ indicates a net saving.

#### Cost per Tonne of Market-Based Reduction

If the certificate cost is $C_{cert}$ per MWh and the displaced emission factor is $EF$ (t $\text{CO}_2\text{e}$/MWh), the **accounting cost per tonne** of reducing market-based Scope 2 is:

$$\text{Cost}_{t} = \frac{C_{cert}}{EF}$$

**Example**

Certificates cost 3 per MWh and the replaced factor is 0.60 t/MWh:

$$\text{Cost}_{t} = \frac{3}{0.60} = 5 \text{ per t}$$

This is an *accounting* cost per tonne of reported market-based reduction; it does not equal the avoided emissions on the grid, since unbundled certificates from existing assets may not cause additional generation.

---

### Implementation: Computing Scope 2 with Instruments in Code

**Example**

```python
from dataclasses import dataclass
from typing import List

@dataclass
class Instrument:
    name: str
    mwh: float
    ef_t_per_mwh: float      # emission factor attached to the instrument
    retired: bool = True     # must be retired for a valid claim

def scope2_location(consumption_mwh: float, grid_ef: float) -> float:
    return consumption_mwh * grid_ef

def scope2_market(consumption_mwh: float,
                  instruments: List[Instrument],
                  residual_ef: float) -> float:
    covered = 0.0
    emissions = 0.0
    for inst in instruments:
        if not inst.retired:
            continue  # unretired certificates cannot support a claim
        usable = min(inst.mwh, consumption_mwh - covered)
        emissions += usable * inst.ef_t_per_mwh
        covered += usable
    emissions += (consumption_mwh - covered) * residual_ef
    return emissions

def hourly_cfe(load: List[float], cfe_gen: List[float]) -> float:
    matched = sum(min(l, g) for l, g in zip(load, cfe_gen))
    return matched / sum(load)

consumption = 10_000.0
grid_ef = 0.60
residual_ef = 0.68

instruments = [
    Instrument("Retired RECs/GOs", 6_000.0, 0.0, True),
    Instrument("Unretired certificates", 500.0, 0.0, False),
]

loc = scope2_location(consumption, grid_ef)
mkt = scope2_market(consumption, instruments, residual_ef)

print(f"Location-based: {loc:,.0f} tCO2e")
print(f"Market-based:   {mkt:,.0f} tCO2e")

load = [10, 10, 10, 10]
gen = [0, 8, 20, 2]
print(f"Hourly CFE:     {hourly_cfe(load, gen) * 100:.0f}%")
```

**Output**

```text
Location-based: 6,000 tCO2e
Market-based:   2,720 tCO2e
Hourly CFE:     50%
```

(Rounding behavior may vary slightly by environment. The code is a simplified model: it ignores certificate vintage, market-boundary checks, and instrument-level quality criteria, which real inventories must validate.)

---

### Claims, Disclosure, and Assurance

**Valid claims** depend on retiring certificates on the claimant's behalf and ensuring no double counting.

| Claim | Requirements |
| --- | --- |
| "X% renewable electricity (market-based)" | Retired EACs or contracts covering X% of consumption within the same market, with matching vintage |
| "Powered by a specific wind project" | Contract or PPA conveying attributes from that project, plus retirement evidence |
| "Carbon-neutral electricity" | Typically requires renewable coverage and disclosure of the method; claim wording should follow the standard in use |

**Disclosure items**

- Reporting method (location-based and market-based, both reported)
- Instrument types and quantities (MWh), technologies, vintages, and generator locations
- Registry and serial-number evidence of retirement
- Emission factors used and their sources (including residual mix)
- Treatment of any on-site generation and sold attributes
- Third-party assurance status and standards (e.g., limited or reasonable assurance)

**Key Points**

- Selling the RECs/GOs of an owned renewable asset means the owner can no longer claim that renewable energy as its own; claiming it while selling the certificates is double counting.
- Certificates retired for compliance (for example, by a utility for RPS) cannot also support a voluntary corporate claim.
- Retire certificates promptly and keep retirement records for audits.

---

### Digital and Data Center Context

For organizations operating digital infrastructure, procurement instruments apply to the electricity consumed by data centers and offices.

- **Colocation and cloud**: Customers generally cannot procure certificates for the provider's energy directly; they rely on the provider's disclosed market-based factors or on provider-level matching programs. Customers should verify whether provider claims are annual or hourly and whether location-based figures are also disclosed.
- **Data center PPAs**: Large operators commonly sign long-term PPAs to support new capacity near their load growth.
- **Workload placement**: Combining instrument strategy with carbon-aware scheduling and regional placement may improve actual hourly emissions performance, beyond what annual certificate matching shows.
- **Reporting consistency**: When quantifying software or service carbon intensity, indicate whether the electricity factor used is location-based, market-based, or hourly average.

**Example**

A document management platform consumes 18,000 kWh per year (18 MWh) in a facility. If a supplier-specific market-based factor of 0 applies (backed by retired certificates) while the location-based factor is 0.55 t/MWh, market-based emissions are 0 t versus $18 \times 0.55 = 9.9$ t location-based. A per-transaction intensity computed with the market-based factor would be 0, which can be misleading as a sole indicator; reporting both figures gives a fuller picture.

---

### Risks, Limitations, and Criticisms

- **Weak additionality**: Cheap unbundled certificates from existing plants may not drive new capacity [Inference: effect size depends on market and vintage].
- **Greenwashing risk**: Claiming "100% renewable" through annual certificate matching can overstate the true carbon-free share of hourly consumption.
- **Double counting**: Inadequate registry linkage between jurisdictions can allow overlapping claims; residual mix calculation aims to mitigate this.
- **Market fragmentation**: Differences in rules, attributes, and eligibility complicate cross-border portfolios.
- **Price and policy volatility**: Certificate prices and PPA economics change with policy, supply, and demand.
- **Complexity**: Contract structures, accounting treatment, and credit terms require legal, financial, and technical expertise.
- **Standards evolution**: Reporting standards and program criteria are being revised; practices considered acceptable today may change [Unverified for specific future requirements].

---

### Best Practices

- Report both location-based and market-based Scope 2 figures and explain differences.
- Prioritize demand reduction and on-site generation before purchasing instruments.
- Favor new-build PPAs and newer-asset certificates where impact matters, and document the rationale.
- Source certificates from the same market as consumption, with vintage close to the consumption period.
- Retire certificates in the organization's name, retain serial numbers and registry statements, and maintain an audit trail.
- Choose certified or standard-recognized certificates where quality assurance is important.
- Stage a portfolio: long-term PPAs for baseload impact, shorter contracts and certificates for flexibility and gap coverage.
- Track progress toward hourly matching as data and instruments mature.
- Align claim wording with the reporting standard and avoid unsupported terms.
- Obtain legal and accounting review of PPA structures, particularly VPPAs.

---

### Common Mistakes

- Treating certificate purchase as a change in the physical electricity received.
- Failing to retire certificates, or retiring them in another party's name.
- Using the grid-average factor instead of the residual mix for unclaimed electricity in the market-based method.
- Matching certificates from a different market or an old vintage and still claiming full coverage.
- Selling certificates from owned generation while still claiming the renewable energy.
- Reporting only the market-based figure and omitting the location-based figure.
- Ignoring basis and shape risk when evaluating a VPPA's financial outcome.
- Assuming that annual 100% matching equals 24/7 carbon-free operation.

---

### Conclusion

PPAs, RECs, Guarantees of Origin, and related instruments are the primary tools for converting electricity consumption into market-based Scope 2 reductions and for supporting renewable capacity. Contracts such as PPAs can offer cost stability and stronger additionality, while certificates provide flexibility, speed, and broad availability. Credible use depends on meeting quality criteria, preventing double counting through retirement and residual mix accounting, dual reporting, and honest claim wording. As reporting expectations move toward greater temporal and spatial granularity, organizations benefit from combining on-site generation, new-build contracts, quality-screened certificates, and workload-level operational measures into a coherent, auditable renewable electricity strategy.

**Related Topics**

- GHG Protocol Scope 2 Guidance: location-based and market-based methods
- Residual mix calculation and double-counting prevention
- Additionality assessment frameworks
- RE100 technical criteria and corporate renewable commitments
- 24/7 carbon-free energy and granular certificates
- Virtual PPA contract structuring, basis risk, and hedge accounting
- Green Energy Option Program and renewable supply contracting (Philippines)
- Grid emission factors and marginal vs. average emissions
- Carbon-aware computing and workload placement
- Internal carbon pricing and renewable investment decisions
- Assurance and verification of GHG inventories