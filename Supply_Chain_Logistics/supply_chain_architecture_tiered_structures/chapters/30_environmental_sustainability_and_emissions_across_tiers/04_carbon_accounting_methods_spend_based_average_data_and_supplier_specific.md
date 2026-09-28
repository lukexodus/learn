## Carbon Accounting Methods: Spend Based, Average Data, and Supplier Specific


### Definition and Scope

Carbon accounting methods refer to the distinct calculation approaches an organization can apply when converting activity data (purchases, transportation distances, energy consumption) into estimated greenhouse gas emissions figures. The GHG Protocol formally recognizes a hierarchy of these methods, differing primarily in the precision of the underlying data and the effort required to obtain it, ranging from broad economic estimation applicable with minimal supplier engagement to precise, verified figures obtained directly from specific suppliers. This item provides the detailed methodological mechanics underlying the data-quality gradient introduced in Sustainability Scope in Multi-Tier Supply Chains and applied in Upstream Scope 3 Categories and Hotspot Analysis, focusing specifically on how each method is calculated, its precision characteristics, and when each is appropriately applied.

### The Calculation Method Hierarchy

```mermaid
flowchart TD
    A[Spend-Based Method] --> B[Average-Data Method]
    B --> C[Hybrid Method]
    C --> D[Supplier-Specific Method]

    A -.->|Lowest precision, lowest effort, broadest applicability| E[Precision / Effort Gradient]
    D -.->|Highest precision, highest effort, narrowest applicability| E
```

This progression represents increasing precision and increasing data collection burden at each step, and the GHG Protocol does not require an organization to use the most precise method uniformly across its entire inventory — instead, the framework explicitly anticipates a mixed-method approach, where the more resource-intensive supplier-specific method is applied selectively to hotspot-identified priority areas while less precise methods cover the remaining, less material portions of the inventory.

### Core Methods in Detail

**Spend-Based Method**

Calculates emissions by multiplying the monetary amount spent on a good or service by a secondary emission factor expressed in emissions per unit of currency (e.g., kg CO2e per dollar spent), typically derived from environmentally-extended input-output (EEIO) economic models that map spending in a given economic sector to average associated emissions across that sector of the economy. This method requires only procurement spend data, already routinely available within an organization's financial systems, making it the most broadly and immediately applicable method across an entire purchased goods and services category.

**Average-Data Method**

Calculates emissions using activity data (physical quantities — units purchased, weight, distance traveled) rather than monetary spend, multiplied by an average, secondary emission factor specific to that type of product, material, or activity (e.g., kg CO2e per kilogram of a specific material, or per unit of a specific product type) rather than a broad economic-sector average. This method requires more granular activity data than spend-based estimation but still relies on industry-average or database-sourced emission factors rather than data from the organization's actual specific suppliers.

**Hybrid Method**

Combines primary, supplier- or activity-specific data where available with secondary average data to fill remaining gaps within the same calculation — for example, using a specific supplier's disclosed production volume combined with an industry-average emission intensity factor for that product type, where the supplier has not disclosed its own specific emissions intensity.

**Supplier-Specific Method**

Calculates emissions using primary data obtained directly from the specific supplier regarding the actual emissions associated with the specific goods or services provided to the reporting organization, representing the highest achievable precision because it reflects the actual production circumstances of the specific transaction rather than an industry or sector average.

### Method Comparison Table

| Method | Data Required | Precision | Typical Data Source | Effort Level |
| --- | --- | --- | --- | --- |
| Spend-based | Monetary spend by category | Lowest | Financial/procurement systems + EEIO databases | Low |
| Average-data | Physical activity data (quantity, weight, distance) | Moderate | Internal activity records + industry emission factor databases | Moderate |
| Hybrid | Mix of primary and secondary data | Moderate-high | Combination of supplier disclosure and industry databases | Moderate-high |
| Supplier-specific | Primary supplier emissions data | Highest | Direct supplier disclosure, ideally third-party verified | High |

### Key Points

- **Spend-based estimation conflates price and emissions intensity, which can distort results.** Because spend-based calculation multiplies dollars spent by a sector-average emission factor, two purchases of identical physical quantity but different price (for instance, due to a price premium for higher quality, different brand positioning, or regional price variation) will be calculated as having different emissions under this method purely due to price difference, even though the underlying physical production process and actual emissions may be similar or even inverted relative to price — a known and significant limitation of the method that argues for moving to average-data or supplier-specific methods wherever feasible for materially significant spend categories.
- **Average-data method precision still depends heavily on how narrowly the emission factor database categorizes the activity.** An average-data calculation using a broad material category emission factor (e.g., a generic "steel" factor) provides more precision than spend-based estimation but still masks substantial variation in emissions intensity between different production methods for that same material (e.g., basic oxygen furnace versus electric arc furnace steel production can differ substantially in emissions intensity), meaning "average-data" is itself a spectrum of precision depending on the granularity of the underlying factor database.
- **Supplier-specific data quality depends critically on how that data was itself derived, not merely on its source.** Primary data received directly from a supplier is only as reliable as that supplier's own calculation methodology and its own upstream data quality; a supplier that itself relies on spend-based or average-data estimation for its own reported emissions figure passes that underlying estimation-level precision downstream even when the receiving organization records it as "supplier-specific" data, meaning the label describes the source of the data, not necessarily its absolute precision.
- **Method selection should be driven by materiality and feasibility jointly, not by precision alone.** Applying the most precise available method uniformly is neither necessary nor practical — the GHG Protocol's calculation guidance explicitly supports concentrating supplier-specific data collection effort on the categories and suppliers identified as material through hotspot analysis, while accepting spend-based or average-data estimation for the remaining majority of lower-materiality purchases, since the total accuracy improvement from perfecting a low-materiality category is limited regardless of method precision applied to it.

### Method Selection Decision Architecture

```mermaid
flowchart TD
    A[Emission Source / Purchase Category Identified] --> B{Was this category flagged as a hotspot?}
    B -->|No - low materiality| C[Apply spend-based method - sufficient given low materiality]
    B -->|Yes - material/hotspot| D{Physical activity data available internally?}
    D -->|No| E[Apply spend-based method as interim; flag for data collection improvement]
    D -->|Yes| F{Supplier-specific emissions data obtainable?}
    F -->|No| G[Apply average-data method using most granular applicable emission factor]
    F -->|Partial| H[Apply hybrid method]
    F -->|Yes, verified| I[Apply supplier-specific method]
```

This decision structure operationalizes the materiality-driven prioritization principle from hotspot analysis directly into method selection: rather than treating method choice as a single organization-wide policy decision, it is applied category-by-category and, within material categories, supplier-by-supplier, based on both materiality and practical data availability.

### Example: Same Purchase Category, Three Calculation Outcomes

**Scenario**: An organization purchases 10,000 units of a packaging material, spending $50,000.

**Spend-based calculation**: $50,000 × [sector-average emission factor for packaging materials, e.g., 0.4 kg CO2e/$] = 20,000 kg CO2e. This figure would be identical regardless of what specific packaging material was purchased or its actual production method, since it is derived purely from spend and a broad sector factor.

**Average-data calculation**: 10,000 units × [known weight per unit] × [material-specific emission factor for that packaging material type, e.g., a specific plastic resin's kg CO2e per kilogram] = a more differentiated figure reflecting the actual material type and quantity, but still using an industry-average intensity factor for that specific material rather than this specific supplier's actual production emissions.

**Supplier-specific calculation**: 10,000 units × [supplier-disclosed, verified emissions intensity per unit for their specific production facility and process] = the most precise available figure, reflecting this specific supplier's actual energy mix, production efficiency, and process emissions for this specific order.

This example illustrates why the three methods can produce meaningfully different results for the identical underlying purchase, and why an organization pursuing emissions reduction needs supplier-specific or at minimum average-data precision to detect whether a genuine production-level change (such as a supplier switching to a lower-carbon material or energy source) has actually occurred — a change that spend-based estimation, being driven by price rather than production characteristics, would likely fail to reflect at all.

### Mitigation Architecture

**Tiered Method Application Aligned to Hotspot Findings**

Formally documenting which calculation method applies to which spend category or supplier relationship, ensuring the tiered application described in the decision architecture above is systematically and consistently applied rather than decided ad hoc at calculation time.

**Progressive Emission Factor Database Refinement**

For categories remaining on the average-data method, periodically seeking more granular, product-specific emission factors (from more detailed industry databases or life-cycle assessment studies) to improve precision incrementally, even before reaching full supplier-specific data collection.

**Supplier Data Quality Verification Requirements**

When collecting supplier-specific data, requesting disclosure of the supplier's own underlying calculation methodology (whether their reported figure is itself spend-based, average-data, or independently verified primary data), to accurately characterize the true precision of data recorded as "supplier-specific" in the reporting organization's own inventory.

**Consistent Emission Factor Source Documentation**

Maintaining a documented, version-controlled record of which specific emission factor database and version was used for each average-data or spend-based calculation, since databases are periodically updated and a change in factor source between reporting periods can create an apparent emissions change that reflects a methodology shift rather than an actual change in underlying activity.

### Governance Practices

- **Explicit disclosure of the calculation method mix underlying reported Scope 3 figures**, including the percentage of the inventory covered by each method tier, so that report readers can assess the overall precision and reliability of the disclosed figures rather than treating a single aggregate Scope 3 number as uniformly precise.
- **Documented data quality improvement roadmap tied to method tier transitions**, tracking planned or completed transitions from spend-based to average-data to supplier-specific methods for identified priority categories as a measurable sustainability program milestone.
- **Third-party assurance scope that accounts for the underlying calculation method**, since the appropriate level of assurance rigor (and what can genuinely be verified) differs for a spend-based estimate derived from a public economic database versus a supplier-specific figure requiring verification of the supplier's own underlying data and methodology.
- **Periodic reconciliation checks between calculation methods where feasible**, spot-checking spend-based or average-data estimates against supplier-specific data where both are available for the same activity, to help calibrate confidence in the estimation-based figures still applied elsewhere in the inventory. [Inference: the magnitude of divergence between spend-based estimates and supplier-specific figures for the same activity is category- and supplier-specific and not reliably predictable in advance, so such reconciliation checks should be treated as an empirical calibration exercise specific to the organization's own supply chain rather than assumed to follow a general correction factor.]

### Related Topics

- Scope 1, Scope 2, and Scope 3 Emissions Boundaries (the category structure these methods calculate emissions for)
- Upstream Scope 3 Categories and Hotspot Analysis (the materiality prioritization that drives method selection)
- Environmentally-Extended Input-Output (EEIO) modeling for spend-based emission factors
- Life-Cycle Assessment (LCA) methodology as a source of granular average-data emission factors
- Supplier emissions data verification and third-party assurance
- CDP Supply Chain and other standardized supplier disclosure platforms
- GHG Protocol Scope 3 Calculation Guidance (detailed method-by-category guidance)
- Emission factor database sources and version control practices