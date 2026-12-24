## Spend Based, Average Data and Supplier Specific Methods


### Definition and Scope

The **spend-based**, **average-data**, and **supplier-specific** methods are three ways of calculating **Scope 3** greenhouse gas (GHG) emissions, using the GHG Protocol *Corporate Value Chain (Scope 3) Accounting and Reporting Standard* and its Technical Guidance. They differ in the *activity data* they use and the *emission factor (EF)* they apply. Each step up the data hierarchy raises the specificity of the result, but it also raises the cost of data collection.

| Method | Activity Data | Emission Factor | Typical Result Quality |
| --- | --- | --- | --- |
| **Spend-based** | Monetary value of purchases | Environmentally extended input-output (EEIO) factor, kgCO₂e per currency unit of sector output | Low specificity, broad coverage, cheap |
| **Average-data** | Physical quantity (mass, volume, distance, kWh, tonne-km) | Secondary, industry-average cradle-to-gate factor from life cycle assessment (LCA) or public databases | Medium specificity, depends on quantity data |
| **Supplier-specific** | Physical quantity purchased | Cradle-to-gate factor provided by the supplier for the specific product or site | High specificity, reflects supplier actions, effort-intensive |
| **Hybrid** | Mix of the above | Mix of the above | Best available data per purchase, most common in practice |

In a **Digital Maturity and Sustainability** context, moving along this ladder is mainly a data engineering and governance task: procurement master data, ERP quantity capture, emission factor libraries, supplier data exchange, and audit trails determine how far an organization can progress.

### Where the Methods Apply

The GHG Protocol names the permitted calculation approaches per Scope 3 category. The three methods here are most prominent in upstream categories.

| Category | Typical Methods |
| --- | --- |
| 1 Purchased goods and services | Supplier-specific, hybrid, average-data, spend-based |
| 2 Capital goods | Supplier-specific, hybrid, average-data, spend-based |
| 3 Fuel- and energy-related activities | Mostly average-data (activity data × upstream factors), supplier-specific for utility data |
| 4 Upstream transportation and distribution | Fuel-based, distance-based (average-data in nature), spend-based |
| 5 Waste generated in operations | Waste-type-specific, average-data, supplier-specific (waste contractor data) |
| 6 Business travel | Fuel-based, distance-based, spend-based |
| 7 Employee commuting | Fuel-based, distance-based, average-data (survey-based) |

Downstream categories use related methods (for example, site-specific and average-data approaches for processing and end-of-life). Check the Technical Guidance for each category's permitted options.

### Method Ladder

Scope 3 calculation method ladder (svg_diagram):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" aria-label="Ladder of Scope 3 calculation methods from spend-based to supplier-specific, showing increasing specificity and data effort">
<rect width="760" height="400" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Scope 3 Calculation Method Ladder (svg_diagram)</text>
<line x1="50" y1="335" x2="50" y2="70" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<text transform="rotate(-90 30 200)" x="30" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Specificity and visibility of supplier actions</text>
<line x1="725" y1="70" x2="725" y2="335" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<text transform="rotate(90 745 200)" x="745" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Lower data collection effort</text>
<rect x="250" y="70" width="300" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="400" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Supplier-specific</text>
<text x="400" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Quantity × supplier cradle-to-gate EF</text>
<rect x="170" y="160" width="460" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="400" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Average-data</text>
<text x="400" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Quantity × secondary EF (LCA and public databases)</text>
<rect x="90" y="250" width="620" height="80" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="400" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Spend-based</text>
<text x="400" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Adjusted spend × EEIO EF (per currency unit)</text>
<text x="380" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Typical practice: screen with spend-based data, then upgrade high-emitting purchases upward</text>
</svg>

### Spend-Based Method

#### Principle

The spend-based method estimates emissions by multiplying the economic value of purchased goods and services by an EEIO emission factor for the corresponding sector. EEIO models combine national economic input-output tables with sector-level environmental data, so they capture supply chain emissions across the whole economy, including indirect upstream flows.

$$E_{SB} = \sum_{i} S_i^{adj} \cdot EF_i^{EEIO}$$

Spend usually needs adjustment before it matches the basis of the emission factor:

$$S_i^{adj} = S_i \cdot X \cdot \frac{I_{ef}}{I_{s}} \cdot (1 - m_i)$$

where $S_i$ is the spend, $X$ the exchange rate to the currency of the factor, $I_{ef}/I_s$ the ratio of the price index at the factor's reference year to that at the spend year, and $m_i$ the trade and transport margin share when the factor is expressed in producer prices and the spend in purchaser prices. [Whether a margin adjustment is needed depends on the database's price basis, so verify this for each database and version.]

#### Procedure

1. **Define the spend scope:** Extract purchases from the accounts payable ledger or general ledger. Exclude taxes, intra-group transactions, payroll, and items that are not purchases of goods or services. Capital expenditure goes to Category 2, and energy purchases are treated in Scope 1, Scope 2, or Category 3, which avoids double counting.
2. **Classify spend:** Map each ledger line or supplier to an EEIO sector using a classification code (for example NAICS, NACE or ISIC, or UNSPSC with a crosswalk).
3. **Select factors:** Choose a database that matches the supplier's geography and sector granularity. Record the version, reference year, currency, price basis, and GWP set.
4. **Normalize:** Convert the currency, deflate or inflate to the factor's reference year, and apply margin adjustments where the database requires them.
5. **Calculate and record:** Multiply spend by factor, then store the result with sector, factor ID, and data-type tag.

**Example**

A company spent EUR 100,000 in 2025 on a product category whose EEIO factor is 0.5 kgCO₂e per EUR at 2020 prices. The price index is 100 in 2020 and 118 in 2025.

$$S^{adj} = 100{,}000 \times \frac{100}{118} \approx 84{,}746 \text{ EUR (2020 prices)}$$



$$E = 84{,}746 \times 0.5 \approx 42{,}373 \text{ kgCO}_2\text{e}$$

**Output**

Estimated emissions are about 42.4 tCO₂e. Without the price adjustment the result would be 50.0 tCO₂e, an overstatement of about 18%.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Fast, low-cost, and covers every purchase that appears in the ledger | Sector averages hide differences between suppliers and products |
| Useful for hotspot analysis and boundary screening | Price sensitivity: inflation, discounts, or premium pricing change results without any change in physical activity |
| Needs only financial data that already exists | Supplier decarbonization does not show up in the result |
| Provides a complete first-pass inventory | Factors may be outdated or reflect a different economic structure, and sector aggregation can be coarse |
| Easy to automate | Misclassification can shift results substantially |

**Key Points**

- Spend-based results are best treated as *estimates for prioritization*, not as evidence of performance.
- Track spend in **constant prices** to separate real activity changes from inflation effects.
- A spend-based inventory cannot demonstrate reductions achieved by suppliers, so it is a weak basis for target tracking and supplier engagement.

### Average-Data Method

#### Principle

The average-data method multiplies the **physical quantity** of purchased goods or services by a **secondary emission factor** (an industry-average cradle-to-gate factor from an LCA database or a public source).

$$E_{AD} = \sum_{j} Q_j \cdot EF_j^{sec}$$

For transport, the quantity is a composite activity such as tonne-kilometres ($Q = m \times d$). For a product assembled from materials, a bill of materials (BOM) supplies the quantities by material:

$$E_{product} = \sum_{k} m_k \cdot EF_k^{sec}$$

#### Procedure

1. **Obtain quantities:** Use purchase orders, goods receipts, inventory systems, or BOMs. Reconcile quantities with spend to detect errors.
2. **Select factors:** Pick cradle-to-gate factors that match the material or service, the region, and the technology. Record source, version, year, boundary, and GWP set.
3. **Check boundary:** Category 1 requires upstream (cradle-to-gate) emissions, so factors that include only manufacturing energy are incomplete.
4. **Account for waste and losses:** Include material losses and yield in the quantity if the purchased quantity exceeds the delivered product.
5. **Calculate and tag:** Compute emissions and tag them as average-data.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Reflects the physical scale of purchases, so is less sensitive to prices | Needs good quantity data, which is often incomplete for services |
| Allows material-level hotspot analysis and design decisions | Factors are averages and do not reflect a supplier's actual process or energy mix |
| Reasonable accuracy for commodities (steel, cement, paper, packaging) | Supplier decarbonization still does not appear |
| Reusable across years | Factor selection and database updates can change results, so version control matters |

### Supplier-Specific Method

#### Principle

The supplier-specific method uses cradle-to-gate emissions data collected from suppliers or other value chain partners, ideally at product level, and multiplies it by the quantity purchased.

$$E_{SS} = \sum_{s} Q_s \cdot EF_s, \qquad EF_s = \frac{E_s^{cradle\text{-}to\text{-}gate}}{Q_s^{produced}}$$

Where a supplier reports facility-level emissions, they must be **allocated** to the product bought:

$$E_p = E_{facility} \cdot \frac{Q_p \cdot a_p}{\sum_k Q_k \cdot a_k}$$

where $a_k$ is the allocation key for product $k$ (for example mass, energy content, or economic value). The allocation approach should follow the hierarchy in the relevant standard (for example, avoiding allocation where possible, then physical relationships, then economic value).

#### Data Types From Suppliers

| Data Type | Description | Typical Quality |
| --- | --- | --- |
| Product carbon footprint (PCF) | Cradle-to-gate emissions per declared unit for a specific product, calculated per ISO 14067, the GHG Protocol Product Standard, or an equivalent sectoral rule | Highest |
| Environmental product declaration (EPD) | Third-party-verified LCA-based declaration under ISO 14025 and sector rules (for example EN 15804 for construction products) | High, but may be an average across plants |
| Site-level or process-level data | Scope 1 and 2 of a specific facility, plus upstream, allocated to products | High, depends on completeness |
| Corporate-level supplier emissions | Supplier's total Scope 1, 2, and 3 allocated to the purchase by revenue or quantity | Lower, and under restriction in proposed revisions (see below) |

#### Verification and Controls

- **Boundary check:** Confirm that the data covers cradle-to-gate (including upstream), the declared unit, the reporting period, and the GWP set.
- **Scope 2 treatment:** Record whether supplier electricity emissions use the location-based or market-based method, and be consistent.
- **Evidence:** Obtain assurance statements, verification reports, or supporting calculations where possible. Where data is unverified, record that status.
- **Plausibility checks:** Compare supplier factors with secondary factors and flag results far outside the expected range.
- **Data exchange standards:** Use structured formats and interoperable exchange frameworks for PCFs (for example, the WBCSD Partnership for Carbon Transparency Pathfinder Framework or industry data-space rules). [Version-dependent: check the current version before implementation.]

**Key Points**

- Supplier-specific data lets an inventory reflect real supplier reductions, which makes it the only one of the three methods that supports supplier-level target tracking.
- Allocation choices can shift emissions between products and customers, so document them.
- Supplier maturity varies widely. Collecting data from every supplier is rarely practical, so prioritize by emissions contribution and influence.

### Hybrid Method and Method Selection

The hybrid approach assigns each purchase to exactly one method, using the best data available. This avoids double counting and keeps the inventory complete:

$$E_{total} = E_{SS} + E_{AD} + E_{SB}, \qquad \mathcal{P} = \mathcal{P}_{SS} \sqcup \mathcal{P}_{AD} \sqcup \mathcal{P}_{SB}$$

where $\mathcal{P}$ is the set of purchases and the three subsets are disjoint.

```mermaid
flowchart TD
    A["Purchased good or service in scope"] --> B{"Material to inventory or targets?"}
    B -- "Yes" --> D{"Supplier provides verified product or site data?"}
    B -- "No" --> C{"Physical quantity available?"}
    D -- "Yes" --> E["Supplier-specific method"]
    D -- "No" --> F{"Physical quantity and secondary EF available?"}
    F -- "Yes" --> G["Average-data method"]
    F -- "No" --> H["Spend-based method"]
    C -- "Yes" --> G
    C -- "No" --> H
    E --> I["Record data type tier and quality score"]
    G --> I
    H --> I
    I --> J["Flag high-emitting items for supplier engagement"]
```

#### Prioritization

- Rank categories and suppliers by estimated emissions (from a spend-based screening), then by influence and data readiness.
- Typically a small share of suppliers accounts for most emissions. Upgrading these first improves quality fastest.
- Re-run the screening each year, because spend patterns and factor databases change.

### Worked Example

A manufacturer purchases five items. The code computes the spend-based estimate for all items, then a hybrid inventory that uses the best available method per item.

```python
items = [
    # name, spend_eur, spend_ef (kgCO2e/EUR), qty, unit, avg_ef (tCO2e/unit), supplier_ef (tCO2e/unit)
    ("Steel sheet", 400_000, 3.1, 500, "t", 2.4, 2.1),
    ("Plastic resin", 150_000, 2.8, 100, "t", 3.0, None),
    ("Corrugated cardboard", 60_000, 1.5, 120, "t", 0.9, None),
    ("Marketing services", 250_000, 0.25, None, None, None, None),
    ("IT consulting", 300_000, 0.15, None, None, None, None),
]

spend_total = 0.0
hybrid_total = 0.0
by_type = {"supplier-specific": 0.0, "average-data": 0.0, "spend-based": 0.0}

for name, spend, s_ef, qty, unit, a_ef, p_ef in items:
    spend_est = spend * s_ef / 1000          # kg -> t
    spend_total += spend_est
    if p_ef is not None and qty:
        method, e = "supplier-specific", qty * p_ef
    elif a_ef is not None and qty:
        method, e = "average-data", qty * a_ef
    else:
        method, e = "spend-based", spend_est
    hybrid_total += e
    by_type[method] += e
    print(f"{name}: {method} {e:,.1f} tCO2e")

delta = hybrid_total - spend_total
print(f"Spend-based only total: {spend_total:,.1f} tCO2e")
print(f"Hybrid total: {hybrid_total:,.1f} tCO2e")
print(f"Change versus spend-based: {delta:,.1f} tCO2e ({delta / spend_total:.1%})")
shares = ", ".join(f"{k} {v / hybrid_total:.2%}" for k, v in by_type.items())
print(f"Data-type shares: {shares}")
```

**Output**

```text
Steel sheet: supplier-specific 1,050.0 tCO2e
Plastic resin: average-data 300.0 tCO2e
Corrugated cardboard: average-data 108.0 tCO2e
Marketing services: spend-based 62.5 tCO2e
IT consulting: spend-based 45.0 tCO2e
Spend-based only total: 1,857.5 tCO2e
Hybrid total: 1,565.5 tCO2e
Change versus spend-based: -292.0 tCO2e (-15.7%)
Data-type shares: supplier-specific 67.07%, average-data 26.06%, spend-based 6.87%
```

**Key Points**

- The method change moved the estimate by about 16%, and the direction and size depend on the sector factors involved. They should not be generalized.
- The data-type shares are the numbers that a reader or assurance provider would use to judge how well the inventory reflects actual supplier data.
- The services lines remain spend-based, which is typical because services rarely have physical quantities.

### Data Quality and Uncertainty

#### Data Quality Indicators

The GHG Protocol Scope 3 Standard recommends assessing data quality with five indicators:

| Indicator | Question |
| --- | --- |
| Technological representativeness | Does the data reflect the actual technology used? |
| Temporal representativeness | Is the data from the right time period? |
| Geographical representativeness | Is the data from the right region? |
| Completeness | Does the data cover the full activity or boundary? |
| Reliability | How were the data sourced, verified, and documented? |

Each indicator is typically rated qualitatively (for example, very good, good, fair, poor). A weighted score for an inventory can use each item's emissions share $w_i = E_i/E_{total}$ as the weight:

$$DQ = \sum_i w_i \cdot q_i$$

where $q_i$ is a numeric mapping of the quality rating for item $i$ (an organization-defined scale). [Inference: the numeric scale and the weighting are organizational conventions, not mandated by the standard.]

#### Uncertainty Propagation

For independent inputs in a multiplicative model $E = A \times EF$, relative uncertainties (expressed as relative standard deviations) combine in quadrature:

$$U_E = \sqrt{U_A^2 + U_{EF}^2}$$

For a sum of items $E_i$ with relative uncertainties $U_i$:

$$U_{total} = \frac{\sqrt{\sum_i (U_i \cdot E_i)^2}}{\sum_i E_i}$$

**Example**

A spend-based line has spend uncertainty $U_A = 5\%$ and EEIO factor uncertainty $U_{EF} = 50\%$. A supplier-specific line has quantity uncertainty $2\%$ and factor uncertainty $15\%$.

$$U_{SB} = \sqrt{0.05^2 + 0.50^2} = \sqrt{0.2525} \approx 0.503$$



$$U_{SS} = \sqrt{0.02^2 + 0.15^2} = \sqrt{0.0229} \approx 0.151$$

**Output**

The spend-based line has a relative uncertainty of about 50%, and the supplier-specific line about 15%. These percentages are illustrative. Actual uncertainty depends on the database, the sector, and the supplier's data quality.

**Key Points**

- Because the factor term dominates, improving the factor (moving from sector average to supplier data) reduces uncertainty far more than improving the activity data.
- Uncertainty is also introduced by choices (scenario uncertainty), such as allocation, boundary, and GWP set, which the quadrature formulas above do not capture.

### Regulatory and Standards Developments

#### GHG Protocol Scope 3 Revision

The following points summarize reported proposals. They are not yet final requirements and may change after public consultation.

- In March 2026 the GHG Protocol published a Phase 1 progress update on revising the Scope 3 Standard, the first substantive overhaul since 2011, prepared by a 65-member technical working group covering data quality, boundary setting, and investment classification. [verdantix](https://www.verdantix.com/client-portal/blog/what-the-ghg-protocol-scope-3-revisions-mean-for-businesses-and-software-providers)
- One proposal would require reported Scope 3 emissions to be split into tiers by data type, distinguishing specific (primary), secondary, and spend-based emissions. Under the proposal, spend-based examples sit in the lowest quality tier, and product-level and site-level supplier data become the default expectation. [orennow](https://orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)[storyblok](https://a.storyblok.com/f/311864/x/cecb692695/scope-3-supplier-guide.pdf)
- The proposals also include a 95% coverage threshold for boundary setting and recommended annual data quality improvement targets. Companies would have to validate exclusions quantitatively each year, although hotspot analysis remains permitted. [verdantix](https://www.verdantix.com/client-portal/blog/what-the-ghg-protocol-scope-3-revisions-mean-for-businesses-and-software-providers)[orennow](https://orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)
- The current standard allows a supplier's corporate-level emissions to be allocated to purchased goods by physical quantity or by spend. The proposal would restrict corporate-level allocation to suppliers regarded as homogeneous, with definitions still to be provided. [terrascope](https://www.terrascope.com/blog/ghg-protocol-changes-for-corporates-scope-3)[nusconsulting](https://www.nusconsulting.com/energy-news/ghg-protocol-scope-3-revision-phase-1-key-takeaways/)
- A further proposal would make Scope 3 a required part of a conforming corporate inventory. A new Category 16 for other value chain activities is also proposed. [terrascope](https://www.terrascope.com/blog/ghg-protocol-changes-for-corporates-scope-3)[orennow](https://orennow.com/blog/ghg-protocol-scope-3-revisions-phase-1-2026)
- The draft for formal public consultation is to be released separately, and no consultation date had been announced at the time of that source. [Unverified: check the current consultation status before planning.] [nusconsulting](https://www.nusconsulting.com/energy-news/ghg-protocol-scope-3-revision-phase-1-key-takeaways/)

#### Related Frameworks

- **SBTi:** The Corporate Net-Zero Standard V2 retains a materiality-based approach to Scope 3, requiring targets on categories that exceed 5% of total Scope 3 emissions. Tracking progress on such targets benefits from supplier-specific data. [ramboll](https://www.ramboll.com/en-us/new-sbti-guidance-for-corporate-net-zero-target-setting-goes-into-effect-in-2028)
- **ESRS E1 (EU CSRD):** Requires Scope 3 disclosure by significant category, and includes a disclosure of the share of emissions calculated using primary data from suppliers or other value chain partners. [Version-dependent: the ESRS are under revision, so verify the current text.]
- **CDP:** The climate questionnaire asks for the proportion of Scope 3 emissions calculated with data from suppliers or value chain partners.
- **IFRS S2:** Requires Scope 3 disclosure, with transition reliefs and targeted amendments for specific categories. [Verify the current reliefs and effective dates in the adopting jurisdiction.]
- **ISO 14064-1:2018:** Defines indirect emission categories and requires methodology and data quality documentation.

**Note:** Regulatory content changes frequently. Verify the current requirements with primary sources.

### Digital Implementation

| Component | Requirement | Control |
| --- | --- | --- |
| Procurement master data | Consistent supplier IDs, spend category codes, GL account mapping | Data stewardship, duplicate detection |
| Classification mapping | Versioned crosswalk from ledger categories to EEIO sectors and material types | Change log, periodic review of mappings |
| Emission factor library | Factors with source, version, year, region, boundary, units, GWP set, and uncertainty | Read-only versions, approval workflow, restatement rules |
| Currency and price index tables | Exchange rates and inflation indices by year | Documented source and date |
| Quantity capture | Goods receipts, BOMs, logistics data from ERP, WMS, TMS systems | Reconciliation with spend, unit validation |
| Supplier data exchange | Portal or API with templates for PCFs, site data, and attestations | Validation rules, completeness checks, data quality scoring |
| Calculation engine | Method selection logic, data-type tagging, uncertainty calculation | Test cases, versioned code, reproducibility |
| Audit trail | Link from each reported figure to source data, factor version, and method | Evidence retention, access control, review logs |
| Reporting layer | Disaggregation by data type, category, and quality tier | Tagged outputs ready for assurance |

**Operational design points:**

- Store each emission calculation as a record with fields for activity data, factor ID, method, data type, quality score, and uncertainty. This supports data-type disaggregation without rework.
- Keep factor versions immutable, and recalculate prior years only under a documented recalculation policy (for example, for structural changes or significant error corrections).
- Use consistent GWP values (for example, one IPCC assessment report's 100-year values) across methods, and document the choice.

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Double counting between categories | Same purchase in Category 1, 2, 3, or 4 | Define category boundaries, and exclude energy and capital items from Category 1 spend |
| Inflation distortion | Spend-based emissions rise because of prices | Deflate to the factor's reference year, and track constant-price spend |
| Currency errors | Wrong currency or base year for factors | Centralize conversion tables, and test with sample cases |
| Sector misclassification | Wrong sector mapping inflates or deflates results | Review high-spend mappings, and sample test |
| Boundary mismatch | Gate-to-gate factors used where cradle-to-gate is needed | Check factor boundary metadata |
| Unverified supplier data | Accepting supplier figures without plausibility checks | Range checks, verification evidence, tiering by confidence |
| Mixing methods within one purchase | Applying two methods to the same spend | Enforce one method per purchase record |
| Cherry-picking factors | Selecting the lowest factor available | Documented selection rules and independent review |
| Static inventory | No improvement path for data quality | Data quality targets, annual upgrade plan |
| Misleading performance claims | Presenting spend-based changes as real reductions | Report the data-type split and avoid performance claims without primary data |

### Improvement Roadmap

1. **Screen (months 0 to 3):** Run a spend-based inventory across all categories to identify hotspots and decide the boundary. Document assumptions.
2. **Prioritize (months 3 to 6):** Rank categories, materials, and suppliers by emissions and influence, then select the priority set for upgrades.
3. **Upgrade to average-data (months 4 to 12):** For material-intensive categories, collect quantities and apply secondary factors, starting with the largest items.
4. **Engage suppliers (months 6 to 24):** Issue structured data requests, provide templates and guidance, embed disclosure in contracts, and support lower-maturity suppliers.
5. **Move to supplier-specific data (months 12 to 36):** Accept PCFs, site data, or verified corporate data where permitted, apply allocation rules, and validate.
6. **Verify and control (ongoing):** Add controls, assurance, and recalculation policies.
7. **Convert data into action (ongoing):** Use supplier-specific data in procurement decisions, supplier scorecards, and target tracking, and set annual targets for the share of emissions from specific data.

### Key Indicators

| Category | Indicators |
| --- | --- |
| Data specificity | Share of Scope 3 emissions by data type, $\phi_{SS}$, $\phi_{AD}$, $\phi_{SB}$ |
| Coverage | Share of spend covered by supplier-specific data, share of emissions within the priority supplier set |
| Quality | Weighted data quality score, share of supplier data verified, uncertainty range |
| Process | Supplier response rate, time to collect and validate data, number of restatements |
| Performance | Emissions per unit of product from supplier-specific data, reduction achieved by suppliers |
| Governance | Share of mappings and factors under version control, audit findings on Scope 3 data |

### Conclusion

Spend-based, average-data, and supplier-specific methods form a ladder of increasing specificity. Spend-based calculations give a fast, complete first view and identify hotspots. Average-data methods add physical realism where quantities are known. Supplier-specific data is the only approach that lets an inventory reflect what suppliers actually do, which is why proposed GHG Protocol revisions emphasize disaggregation by data type and improvement over time. Effective practice combines the three in a hybrid inventory, assigns each purchase to one method, tags every record with its data type and quality, and invests in the systems, controls, and supplier relationships that move priority emissions up the ladder.

### Related Topics

- GHG Protocol Scope 3 Categories and Boundary Setting
- Emission Factor Databases and EEIO Models
- Product Carbon Footprints (ISO 14067) and Environmental Product Declarations
- Supplier Engagement Programs and Data Exchange Standards
- Data Quality Assessment and Uncertainty Analysis in GHG Inventories
- Scope 3 Target Setting and Progress Tracking
- Distance-Based and Fuel-Based Methods for Transport Emissions
- Financed Emissions and Category 15 Accounting
- Assurance of GHG Statements (ISAE 3410, ISSA 5000)