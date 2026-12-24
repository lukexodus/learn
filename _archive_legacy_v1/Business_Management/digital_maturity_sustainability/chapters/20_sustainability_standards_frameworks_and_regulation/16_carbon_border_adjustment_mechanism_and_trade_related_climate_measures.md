## Carbon Border Adjustment Mechanism and Trade Related Climate Measures


### Overview and Rationale

**Carbon leakage** is the shift of emissions-intensive production, or of investment in it, to jurisdictions with weaker climate policy. It undermines the environmental integrity of domestic carbon pricing. A **Carbon Border Adjustment Mechanism (CBAM)** addresses this by charging imports a carbon cost comparable to the one domestic producers face.

The EU CBAM is the first operational large-scale instrument of this type. It complements the **EU Emissions Trading System (EU ETS)**, a cap-and-trade scheme in which installations surrender allowances (EUAs) for each tonne of CO₂-equivalent emitted. CBAM gradually replaces the **free allocation** of EUAs, the historic anti-leakage safeguard for EU producers.

- Legal basis: Regulation (EU) 2023/956.
- Transitional (reporting-only) period: 1 October 2023 to 31 December 2025.
- The definitive regime, which carries financial obligations, applies from 1 January 2026. [European Commission](https://taxation-customs.ec.europa.eu/carbon-border-adjustment-mechanism/cbam-definitive-regime_en)

Regulatory parameters change frequently. Verify figures, dates and thresholds against the Official Journal of the EU and the European Commission CBAM pages before operational use.

### Legal and Regulatory Architecture

| Instrument | Role |
| --- | --- |
| Regulation (EU) 2023/956 | Core CBAM Regulation |
| Regulation (EU) 2025/2083 ("Omnibus") | Simplification: 50-tonne threshold, adjusted deadlines, stronger enforcement |
| Directive 2003/87/EC, Art. 10a | Free-allocation phase-out schedule (the "CBAM factor") |
| Implementing Regulation (EU) 2025/486 (as adjusted) | Authorised CBAM declarant status |
| Implementing Regulation (EU) 2025/2620 | Free allocation adjustment methodology |
| Implementing Regulation (EU) 2025/2621 | Default emission values, reportedly corrected by Implementing Regulation (EU) 2026/1740 [Unverified: single secondary source] |
| COM(2025) 989, 2025/0419(COD) | Proposal: downstream extension and anti-circumvention (not yet law) |

- Regulation 2025/2083 was adopted on 8 October 2025 and published on 17 October 2025. [pwc](https://www.pwc.com/mt/en/publications/tax-legal/regulation-eu-2025-2083-simplifying-the-carbon-border-adjustment-mechanism-cbam.html)
- On 17 December 2025 the Commission released a package of implementing and delegated acts for the definitive phase, alongside the downstream-extension proposal. [Mayer Brown](https://www.mayerbrown.com/en/insights/publications/2025/12/european-commission-issues-cbam-operational-rules-and-proposes-downstream-extension-of-the-cbam-scope)

### Scope

| Sector | Illustrative CN headings | Gases | Indirect emissions covered? |
| --- | --- | --- | --- |
| Cement | 2507, 2523 | CO₂ | Yes |
| Fertilisers | 2808, 2814, 3102, 3105 | CO₂, N₂O | Yes |
| Iron and steel | Chapters 72, 73 (selected) | CO₂ | No (not currently) |
| Aluminium | Chapter 76 (selected) | CO₂, PFCs | No (not currently) |
| Electricity | 2716 | CO₂ | Not applicable |
| Hydrogen | 2804 10 | CO₂ | Not applicable |

- **Direct emissions** come from the production process itself.
- **Indirect emissions** come from the electricity consumed in production.
- **Precursors** are upstream inputs, such as clinker, pig iron or ammonia. Their embedded emissions count toward the final good.

### Embedded Emissions Methodology

The **specific embedded emissions (SEE)** of a good is its emissions per tonne of product.

$$SEE_g = \frac{AttrEm_g + \sum_p \left(Q_p \times SEE_p\right)}{AL_g}$$

- $AttrEm_g$: attributed direct emissions of the production process (tCO₂e)
- $AL_g$: activity level (tonnes of good produced)
- $Q_p \times SEE_p$: quantity of each precursor $p$ used, times its own embedded emissions

Indirect emissions are calculated as:

$$EE_{ind} = EC \times EF_{el}$$

where $EC$ is the electricity consumed (MWh) and $EF_{el}$ is an emission factor (tCO₂e/MWh), either actual or a default grid value.

Two monitoring approaches are used, following EU ETS monitoring principles:

1. **Calculation-based:** activity data × emission factor × oxidation/conversion factor.
2. **Measurement-based:** continuous emissions measurement systems (CEMS).

**Default values** apply when verified actual data is unavailable.

- Country- and product-specific defaults replace the earlier transitional global-average intensities.
- Most defaults carry a mark-up of 10% in 2026, 20% in 2027 and 30% from 2028. [icapcarbonaction](https://icapcarbonaction.com/en/node/1126)
- The mark-up deliberately penalises reliance on defaults and rewards supplier-level verified data.

### Financial Mechanism: Certificates

Authorised CBAM declarants buy certificates from their national competent authority and surrender them annually.

- The certificate price follows the EU ETS auction price: a quarterly average in 2026, and a weekly average from 2027. [European Commission](https://taxation-customs.ec.europa.eu/carbon-border-adjustment-mechanism/cbam-definitive-regime_en)
- Certificate sales begin on 1 February 2027. [Icapcarbonaction](https://icapcarbonaction.com/en/news/eu-cbam-enters-compliance-phase-and-outlines-path-ahead)
- The first annual declaration, covering 2026 imports, is due by 30 September 2027. [eurometal](https://eurometal.net/eu-adopts-cbam-amendment-introducing-50-mt-exemption-and-simplified-reporting/)
- From 2027, declarants must hold certificates equal to at least 50% of embedded emissions at each quarter-end, down from the earlier 80%. [pwc](https://www.pwc.com/mt/en/publications/tax-legal/regulation-eu-2025-2083-simplifying-the-carbon-border-adjustment-mechanism-cbam.html)
- The penalty for unsurrendered emissions is €100 per excess tonne, with possible reductions for minor errors. Penalties for importers without authorised status are higher. [crowe](https://www.crowe.com/ua/croweacu/en-us/news/the-cbam-simplification-regulation)
- The sale-and-repurchase rules are set by a delegated act that was reported to be in consultation in mid-2026 [Unverified].

**Free allocation adjustment (FAA).** Certificates are reduced by the amount of free allowances comparable EU producers still receive.

$$N_{cert} = \max\left(Q \times \left(SEE - B \times f_{CBAM} \times f_{corr}\right) - \frac{P_{paid}}{P_{cert}},\ 0\right)$$

- $Q$: tonnes imported
- $B$: CBAM benchmark (tCO₂e/t)
- $f_{CBAM}$: CBAM factor, 97.5% in 2026
- $f_{corr}$: cross-sectoral correction factor
- $P_{paid}$: carbon price effectively paid in the country of origin (€, with documentary evidence)
- $P_{cert}$: certificate price (€/t)

This is a simplified model. The legal formula includes additional adjustments.

| Year | 2026 | 2027 | 2028 | 2029 | 2030 | 2031 | 2032 | 2033 | 2034 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Phase-in share | 2.5% | 5% | 10% | 22.5% | 48.5% | 61% | 73.5% | 86% | 100% |

The payable share climbs from 2.5% in 2026 to 100% in 2034, mirroring the free-allocation phase-out. The phase-in percentages reflect the ETS Directive schedule. The effective charge on a given shipment also depends on whether its emissions exceed the benchmark. [greensutra](https://greensutra.in/news/cbam-free-allocation-adjustment-2026/)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img">
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">CBAM Phase-In Share by Year (svg_diagram)</text>
<line x1="60" y1="300" x2="690" y2="300" stroke="#444444" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="300" stroke="#444444" stroke-width="1.5" />
<text x="52" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">100%</text>
<text x="52" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">50%</text>
<text x="52" y="304" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#444444">0%</text>
<rect x="70" y="294" width="50" height="6" fill="#7fb3d5" />
<rect x="138" y="288" width="50" height="12" fill="#7fb3d5" />
<rect x="206" y="276" width="50" height="24" fill="#7fb3d5" />
<rect x="274" y="246" width="50" height="54" fill="#5499c7" />
<rect x="342" y="183.6" width="50" height="116.4" fill="#5499c7" />
<rect x="410" y="153.6" width="50" height="146.4" fill="#2e86c1" />
<rect x="478" y="123.6" width="50" height="176.4" fill="#2e86c1" />
<rect x="546" y="93.6" width="50" height="206.4" fill="#1f618d" />
<rect x="614" y="60" width="50" height="240" fill="#1f618d" />
<g font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="95" y="288">2.5%</text>
<text x="163" y="282">5%</text>
<text x="231" y="270">10%</text>
<text x="299" y="240">22.5%</text>
<text x="367" y="177">48.5%</text>
<text x="435" y="147">61%</text>
<text x="503" y="117">73.5%</text>
<text x="571" y="87">86%</text>
<text x="639" y="54">100%</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="95" y="318">2026</text>
<text x="163" y="318">2027</text>
<text x="231" y="318">2028</text>
<text x="299" y="318">2029</text>
<text x="367" y="318">2030</text>
<text x="435" y="318">2031</text>
<text x="503" y="318">2032</text>
<text x="571" y="318">2033</text>
<text x="639" y="318">2034</text>
</g>
<text x="360" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#666666">Share of benchmark-level embedded emissions subject to certificate surrender</text>
</svg>

**Third-country carbon price deduction.** If a carbon price was effectively paid in the country of origin, it can be deducted. Evidence is required, and rebates or compensation received reduce the eligible amount. This feature supports WTO-compatibility arguments and gives exporting countries an incentive to adopt carbon pricing.

**Policy pipeline.** On 17 July 2026 the Commission reportedly proposed slowing the phase-out of free allocation for CBAM sectors and extending it to 2038. [Unverified: single secondary source; a proposal, not law]. The phase-in schedule above reflects current law. [One Click LCA](https://oneclicklca.com/en/resources/articles/cbam-a-guide-to-carbon-border-adjustment-mechanism)

### Threshold and Applicability

- The 50-tonne threshold is all-or-nothing: once cumulative imports exceed it in a calendar year, full obligations apply to all imports of that year. [slaughterandmay](https://sustainability.slaughterandmay.com/post/102lr0h/eu-cbam-amended-to-exclude-90-of-importers-but-include-99-of-emissions)
- Importers at or below the threshold are exempt from declaration and certificate obligations.
- The Commission estimates the threshold exempts roughly 90% of importers while retaining about 99% of covered emissions.
- Electricity and hydrogen are excluded from the threshold.
- Importers filing an authorisation application by 31 March 2026 could continue importing pending the authority's decision. [ey](https://globaltaxnews.ey.com/news/2025-2136-eu-adopts-cbam-omnibus-regulation)

### Compliance Workflow

```mermaid
flowchart TD
    A["Identify CBAM goods by CN code"] --> B{"Annual imports above 50 t?"}
    B -- "No" --> C["Exempt from CBAM obligations"]
    B -- "Yes" --> D["Apply for authorised CBAM declarant status"]
    D --> E["Collect installation-level data from operators"]
    E --> F{"Verified actual data available?"}
    F -- "Yes" --> G["Use actual SEE"]
    F -- "No" --> H["Use default values with mark-up"]
    G --> I["Verification by accredited verifier"]
    H --> J["Compute embedded emissions"]
    I --> J
    J --> K["Deduct FAA and third-country carbon price"]
    K --> L["Hold 50 percent of certificates at quarter-end from 2027"]
    L --> M["Submit annual CBAM declaration by 30 September"]
    M --> N["Surrender certificates"]
```

Key roles:

- **Importer or indirect customs representative:** holds declarant status.
- **Installation operator (third country):** supplies monitored emissions data and may register in the CBAM Registry.
- **Accredited verifier:** independently verifies reported emissions.
- **National competent authority:** authorises declarants, sells certificates and enforces compliance.
- **European Commission:** operates the central CBAM Registry and sets the certificate price.

### Digital Maturity Dimension

CBAM turns carbon data into a regulated, auditable financial input. Digital maturity determines whether an organisation can comply at acceptable cost.

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Spreadsheets, email data collection, defaults used by default |
| 2. Managed | Central supplier templates, CN-code mapping, manual verification tracking |
| 3. Integrated | ERP-linked import volumes, supplier portal, versioned emission factors |
| 4. Automated | API/XML submission, automated threshold monitoring, scenario cost models |
| 5. Optimised | Product-level carbon accounting, supplier decarbonisation analytics, hedging linked to certificate pricing |

**Example: installation-level data record**

```json
{
  "installationId": "INST-0001",
  "operator": "Example Steelworks Ltd",
  "country": "XX",
  "cnCode": "7208",
  "productionRoute": "BF-BOF",
  "reportingPeriod": "2026",
  "directSEE_tCO2e_per_t": 1.95,
  "indirectSEE_tCO2e_per_t": 0.00,
  "precursors": [{"name": "pig iron", "quantity_t": 0.85, "SEE": 1.70}],
  "carbonPricePaid_EUR_per_tCO2e": 0.0,
  "verification": {"status": "verified", "verifierId": "VER-042", "date": "2027-03-15"},
  "evidenceRefs": ["doc://monitoring-plan-v3.pdf"]
}
```

Design principles:

- **Immutable audit trail:** keep data lineage from meter or source stream to declaration.
- **Versioned reference data:** default values and benchmarks have been revised after publication (some corrections reportedly applied retroactively to 1 January 2026 [Unverified]), so store them with effective dates and support recalculation.
- **Interoperable standards:** align supplier data exchange with ISO 14064-1, ISO 14067 and GHG Protocol conventions. Product-carbon-footprint exchange frameworks such as the WBCSD PACT Pathfinder standard are commonly used for this.
- **Early-warning controls:** monitor cumulative tonnage against the 50-tonne threshold continuously.

### Worked Example

**Example**

Scenario: an importer brings 1,000 t of a steel product into the EU in 2026. All values are illustrative.

- Actual SEE: 2.10 tCO₂e/t
- Default SEE for the origin country: 2.60 tCO₂e/t, plus a 10% mark-up, giving 2.86
- Benchmark $B$: 1.50 tCO₂e/t
- $f_{CBAM} = 0.975$, $f_{corr} = 1.0$ (simplification)
- Certificate price: €75/t
- The same benchmark is used for the default case [Inference: the legal default benchmarks may differ]

```python
from dataclasses import dataclass

@dataclass
class Shipment:
    tonnes: float
    see: float                 # tCO2e per tonne of product
    benchmark: float           # tCO2e per tonne
    cbam_factor: float         # 0.975 in 2026
    correction: float = 1.0
    foreign_price_paid_eur: float = 0.0   # total carbon price effectively paid abroad

def certificates(s: Shipment, cert_price: float) -> float:
    embedded = s.tonnes * s.see
    faa = s.tonnes * s.benchmark * s.cbam_factor * s.correction
    deduction = s.foreign_price_paid_eur / cert_price
    return max(embedded - faa - deduction, 0.0)

PRICE = 75.0
scenarios = {
    "Actual data":                 Shipment(1000, 2.10, 1.50, 0.975),
    "Default values (+10%)":       Shipment(1000, 2.60 * 1.10, 1.50, 0.975),
    "Actual + EUR 21,000 abroad":  Shipment(1000, 2.10, 1.50, 0.975, 1.0, 21000.0),
}
for name, s in scenarios.items():
    n = certificates(s, PRICE)
    print(f"{name:30s} certificates={n:8.1f}  cost=EUR {n * PRICE:,.2f}")
```

**Output**



```
Actual data                    certificates=   637.5  cost=EUR 47,812.50
Default values (+10%)          certificates=  1397.5  cost=EUR 104,812.50
Actual + EUR 21,000 abroad     certificates=   357.5  cost=EUR 26,812.50
```

The gap between the first two lines is €57,000. It shows why verified supplier data is the largest controllable cost driver. Note that the importer pays well above 2.5% of embedded emissions here, because actual emissions exceed the benchmark. The phase-in share applies to benchmark-level emissions only.

### Trade Law Dimension

Border carbon measures sit at the intersection of climate and trade law. The principal WTO provisions in play are:

- **GATT Article I (MFN):** differential treatment depends on production-process emissions, not origin.
- **GATT Article II:** the charge must not exceed bound tariff commitments [contested].
- **GATT Article III:4 (national treatment):** imports must be treated no less favourably than like domestic products.
- **GATT Article XX(b) and (g):** exceptions for measures necessary to protect human, animal or plant life or health, or relating to conservation of exhaustible natural resources, subject to the chapeau (no arbitrary or unjustifiable discrimination, no disguised restriction).
- **Precedent:** the *US – Shrimp* Appellate Body report (1998) held that unilateral environmental measures can qualify under Article XX if they allow flexibility and due process toward exporting countries.

EU design features that support compatibility arguments:

- Equal treatment of domestic and imported producers through the same effective carbon price.
- Deduction for carbon prices already paid abroad.
- Availability of actual-data reporting rather than only punitive defaults.

Contested issues:

- **Common But Differentiated Responsibilities (CBDR):** developing countries, including major emerging economies, argue unilateral border measures conflict with UNFCCC principles.
- **Burden on exporters:** MRV costs fall disproportionately on smaller producers and least developed countries.
- **WTO litigation:** Russia reportedly requested consultations on the EU CBAM in 2025 (DS639) [Unverified: confirm current status].
- **Export competitiveness:** CBAM does not rebate carbon costs on EU exports. Measures to address this were reportedly under consideration in the December 2025 package [Unverified].

### Other Trade-Related Climate Measures

| Measure | Jurisdiction | Status and mechanism |
| --- | --- | --- |
| UK CBAM | United Kingdom | Starts 1 January 2027 on aluminium, cement, fertilisers, hydrogen, iron and steel; glass and ceramics deferred; electricity excluded |
| Canada | Canada | Studied since 2021; as of April 2026, no carbon border adjustment law had been enacted; domestic Output-Based Pricing System |
| Australia, Japan, South Korea | Asia-Pacific | Active reviews of border mechanisms at different stages, with no legislative timeline in Australia |
| United States | USA | No federal carbon price; legislative proposals (for example the Clean Competition Act) introduced but not enacted, to the best of my knowledge |
| China national ETS | China | Announced expansion to steel, cement and aluminium smelting; designed partly to improve the standing of domestic carbon costs under foreign border measures [Inference] |
| EU Deforestation Regulation | EU | Product-level due diligence on deforestation-linked commodities; application dates amended repeatedly, verify current dates |
| EU Batteries Regulation, ESPR | EU | Carbon footprint declarations and Digital Product Passports for product-level climate data |
| Climate clubs | Plurilateral | G7 Climate Club; proposed sustainable steel and aluminium arrangements (stalled as of my knowledge) [cbamguide](https://cbamguide.com/trade/global-cbam/)[cbamguide](https://cbamguide.com/trade/global-cbam/) |

**UK CBAM mechanics.**

- UK CBAM liability equals embodied emissions times the CBAM rate, minus carbon price relief. [cliffordchance](https://www.cliffordchance.com/content/dam/cliffordchance/briefings/2026/09/2026-UK-CBAM-primer.pdf)
- The UK has recognised 16 overseas carbon pricing schemes as qualifying for relief, including the EU ETS, China's national ETS and India's CCTS. [gmk](https://gmk.center/en/news/the-uk-has-recognised-a-number-of-overseas-carbon-pricing-schemes/)
- Emissions covered by free allowances are ineligible for relief, since no effective carbon price was paid. [gmk](https://gmk.center/en/news/the-uk-has-recognised-a-number-of-overseas-carbon-pricing-schemes/)
- Unlike the EU, the UK includes indirect emissions from the start for covered sectors and applies Scope 1 and 2 coverage plus selected precursors.

### Policy Evolution

- The downstream-extension proposal would apply from 1 January 2028. It targets steel- and aluminium-intensive downstream products, with chargeable emissions limited to the embedded steel and aluminium precursors, and allows default values for complex multi-component goods. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2025/12/european-commission-issues-cbam-operational-rules-and-proposes-downstream-extension-of-the-cbam-scope)
- A Council working text reportedly lists about 180 downstream goods at CN6 level [Unverified final list].
- The proposal also adds anti-circumvention measures against resource shuffling and misdeclaration, revises electricity emissions methodology and introduces an annual review of candidate downstream products.
- Benchmarks are to be updated in 2026 to match final ETS benchmarks for 2026–2030, and the Commission plans to revise and refine CBAM throughout 2027. [Icapcarbonaction](https://icapcarbonaction.com/en/news/eu-cbam-enters-compliance-phase-and-outlines-path-ahead)
- Longer-term review under Article 30 considers extension to additional sectors such as organic chemicals and polymers, and to indirect emissions [Inference: outcome uncertain].

### Common Pitfalls

**Key Points**

- CBAM obligations attach to the importer of record or its indirect customs representative, not to the foreign producer.
- Crossing 50 tonnes retroactively subjects the entire year's imports to CBAM.
- Default values are deliberately punitive and rise yearly; budget for actual data collection.
- Phase-in percentages and the effective charge are different quantities.
- Reference data (defaults, benchmarks, certificate prices) can be revised; store versions with effective dates.
- Carbon price deductions require documentary evidence and exclude rebated or compensated amounts.
- Mismatched CN codes are a leading cause of scope errors; maintain a controlled CN-to-CBAM mapping.

### Conclusion

CBAM converts embedded emissions into a verified, priced and auditable trade input. Its cost increases as free allocation phases out, and its scope may widen to downstream goods. For importers and exporters alike, competitiveness depends on high-quality supplier data and digital systems that can track thresholds, versioned reference values and carbon price deductions. Parallel schemes, such as the UK CBAM from 2027, mean multi-jurisdiction data models are becoming standard practice.

**Sources**

- [European Commission: CBAM definitive regime](https://taxation-customs.ec.europa.eu/carbon-border-adjustment-mechanism/cbam-definitive-regime_en)
- [ICAP: EU CBAM enters compliance phase](https://icapcarbonaction.com/en/news/eu-cbam-enters-compliance-phase-and-outlines-path-ahead)
- [PwC Malta: Regulation (EU) 2025/2083](https://www.pwc.com/mt/en/publications/tax-legal/regulation-eu-2025-2083-simplifying-the-carbon-border-adjustment-mechanism-cbam.html)
- [Slaughter and May: CBAM amended to exclude 90% of importers](https://sustainability.slaughterandmay.com/post/102lr0h/eu-cbam-amended-to-exclude-90-of-importers-but-include-99-of-emissions)
- [Mayer Brown: CBAM operational rules and downstream extension](https://www.mayerbrown.com/en/insights/publications/2025/12/european-commission-issues-cbam-operational-rules-and-proposes-downstream-extension-of-the-cbam-scope)
- [Clifford Chance: UK CBAM primer](https://www.cliffordchance.com/content/dam/cliffordchance/briefings/2026/09/2026-UK-CBAM-primer.pdf)
- [GMK Center: UK recognised overseas carbon pricing schemes](https://gmk.center/en/news/the-uk-has-recognised-a-number-of-overseas-carbon-pricing-schemes/)

**Related Topics**

- EU ETS free allocation benchmarks and cross-sectoral correction factor
- CBAM Registry, Union Database and Authorisation Management Module data integration
- Verification and accreditation for installation-level emissions data
- ISO 14064, ISO 14067 and GHG Protocol product carbon accounting
- Product carbon footprint data exchange (PACT Pathfinder, Digital Product Passports)
- WTO law on environmental trade measures (GATT Article XX, CBDR)
- UK ETS and UK CBAM design details
- Article 6 of the Paris Agreement and international carbon markets
- Carbon pricing in emerging economies (China ETS, India CCTS)
- Supply chain decarbonisation strategy and low-carbon steel, aluminium and fertiliser sourcing