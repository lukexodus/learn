## Scope 1, Scope 2, and Scope 3 Emissions Boundaries


### Definition and Scope

Scope 1, Scope 2, and Scope 3 are the three formal emissions categories defined by the Greenhouse Gas (GHG) Protocol Corporate Accounting and Reporting Standard, the most widely adopted global framework for corporate greenhouse gas accounting. These categories establish precise boundaries around *which* emissions an organization must count as its own, based on the organization's relationship to the emission source (direct ownership/control, indirect energy purchase, or broader value chain association) rather than based on the physical location or magnitude of the emissions themselves. This item provides the detailed technical boundary definitions underlying the scope model introduced in Sustainability Scope in Multi-Tier Supply Chains, focusing specifically on precise category delineation, calculation methodology, and the boundary-drawing rules that determine which emissions fall into which scope.

### The Three-Scope Boundary Structure

```mermaid
flowchart TD
    subgraph S1["Scope 1: Direct Emissions"]
        A1[Stationary Combustion - owned boilers, furnaces, generators]
        A2[Mobile Combustion - owned/leased vehicles, forklifts, aircraft]
        A3[Process Emissions - chemical reactions, manufacturing processes]
        A4[Fugitive Emissions - refrigerant leaks, methane leaks, HVAC systems]
    end
    subgraph S2["Scope 2: Purchased Energy"]
        B1[Purchased Electricity]
        B2[Purchased Steam]
        B3[Purchased Heating]
        B4[Purchased Cooling]
    end
    subgraph S3["Scope 3: Value Chain (15 Categories)"]
        C1["Upstream Categories 1-8"]
        C2["Downstream Categories 9-15"]
    end
    S1 --> ORG[Organizational GHG Inventory]
    S2 --> ORG
    S3 --> ORG
```

### Scope 1: Direct Emissions — Detailed Boundary

Scope 1 covers greenhouse gas emissions from sources that are owned or controlled by the reporting organization, regardless of where those sources are physically located. The boundary test is ownership/control of the emission source, not the organization's core business activity.

**Stationary Combustion**: Emissions from fuel burned in fixed equipment owned or controlled by the organization — boilers, furnaces, turbines, and on-site generators.

**Mobile Combustion**: Emissions from fuel burned in company-owned or company-leased vehicles, including road vehicles, forklifts, aircraft, and marine vessels under organizational control.

**Process Emissions**: Emissions released during industrial processes and on-site manufacturing that are not from fuel combustion — for example, chemical reactions in cement production or emissions from semiconductor manufacturing processes.

**Fugitive Emissions**: Unintentional releases, most commonly refrigerant leaks from air conditioning and refrigeration equipment, or methane leaks from equipment such as natural gas systems, both categories carrying high global warming potential per unit of gas released relative to CO2.

### Scope 2: Indirect Energy Emissions — Detailed Boundary and Calculation Methods

Scope 2 covers emissions associated with the generation of energy the organization purchases and consumes, but does not generate itself. The GHG Protocol Scope 2 Guidance specifies two distinct calculation methodologies that organizations report using, since they can produce materially different results:

**Location-Based Method**: Calculates emissions using the average emissions intensity of the grid(s) on which energy consumption occurs, based on regional or national average grid emission factors, reflecting the physical reality of the local electricity grid mix regardless of any specific purchasing choices the organization has made.

**Market-Based Method**: Calculates emissions based on the emissions associated with the specific electricity products the organization has contractually purchased, such as renewable energy certificates (RECs), power purchase agreements (PPAs), or supplier-specific emission factors, reflecting the organization's own purchasing and contractual choices rather than the physical grid average.

An organization following the GHG Protocol reports both figures side by side (a "dual reporting" requirement) precisely because these two methods can diverge significantly — an organization that has purchased substantial renewable energy certificates may show a low market-based figure while its location-based figure, reflecting the actual physical grid it draws from, remains high.

### Scope 3: Value Chain Emissions — The 15 Categories

Scope 3 is subdivided into 15 distinct categories, split between upstream (occurring before the organization's own operations, generally in its supply chain) and downstream (occurring after the point of sale, generally from the use and disposal of the organization's products).

**Upstream categories (1–8):**

| Category | Description |
| --- | --- |
| 1. Purchased goods and services | Emissions embedded in the production of all goods and services purchased by the organization |
| 2. Capital goods | Emissions embedded in the production of capital equipment, buildings, and machinery purchased |
| 3. Fuel- and energy-related activities | Upstream emissions from producing fuels and energy the organization purchases, not already counted in Scope 1 or 2 |
| 4. Upstream transportation and distribution | Transportation and distribution of purchased products, in vehicles not owned by the organization |
| 5. Waste generated in operations | Emissions from disposal and treatment of waste generated in the organization's own operations |
| 6. Business travel | Emissions from employee travel for business purposes in vehicles not owned or operated by the organization |
| 7. Employee commuting | Emissions from employees traveling between home and work |
| 8. Upstream leased assets | Emissions from operation of leased assets not already included in Scope 1 or 2 |

**Downstream categories (9–15):**

| Category | Description |
| --- | --- |
| 9. Downstream transportation and distribution | Transportation and distribution of sold products after the point of sale |
| 10. Processing of sold products | Emissions from further processing of intermediate products sold by the organization |
| 11. Use of sold products | Emissions from the use of goods and services sold by the organization over their lifetime |
| 12. End-of-life treatment of sold products | Emissions from disposal and treatment of products at end of life |
| 13. Downstream leased assets | Emissions from operation of assets the organization leases to others |
| 14. Franchises | Emissions from operation of franchises not already included in Scope 1 or 2 |
| 15. Investments | Emissions associated with the organization's investments |

[Note: category applicability and materiality vary substantially by industry and business model — a financial institution's Scope 3 profile is typically dominated by Category 15 (Investments) while a manufacturer's is typically dominated by Category 1 (Purchased Goods and Services) and Category 11 (Use of Sold Products); consult the GHG Protocol's sector-specific guidance for applicability determinations for a given organization.]

### Key Points

- **The scope boundary is drawn by organizational relationship to the source, not by emission magnitude or physical proximity.** A large emission source physically located on an organization's leased premises may fall under Scope 1, Scope 2, or even Scope 3 (Category 8, upstream leased assets) depending on the specific operational control arrangement, meaning correct categorization requires understanding the specific ownership/control test the GHG Protocol applies, not just observing where the emission physically occurs.
- **Scope 2's dual reporting requirement exists specifically because market-based instruments can create a large divergence from physical grid reality.** An organization should understand that a low market-based Scope 2 figure achieved primarily through purchased renewable energy certificates does not necessarily indicate a corresponding reduction in the actual physical emissions associated with the electricity drawn from the local grid, which the location-based figure is specifically designed to reveal.
- **Category 11 (Use of Sold Products) can dominate the inventory for certain product categories with no analog in the direct-operations scopes.** For organizations manufacturing energy-consuming products with long operational lifetimes (vehicles, appliances, industrial equipment), the cumulative emissions from a product's use phase, spread over years of consumer or customer operation, frequently exceeds the emissions from the product's actual manufacture, making this single Scope 3 category disproportionately significant for such organizations relative to its position as one of fifteen listed categories.
- **Organizational boundary choice (equity share vs. control approach) must be settled before scope categorization is meaningful.** Since Scope 1 and 2 apply only to entities and operations within the chosen organizational boundary, the same physical facility could be entirely inside an organization's Scope 1/2 boundary under one boundary-setting approach, and entirely outside it (appearing instead only as a Scope 3 investment or leased-asset category) under another, making this an upstream methodological decision that determines how the subsequent scope categorization plays out.

### Boundary Determination Decision Logic

```mermaid
flowchart TD
    A[Emission Source Identified] --> B{Does the organization own or operationally/financially control this source?}
    B -->|Yes| C{Is it direct combustion, process, or fugitive emission?}
    C -->|Yes| D[Scope 1]
    C -->|No - it's purchased energy| E[Scope 2]
    B -->|No| F{Does it occur in the organization's upstream supply chain or downstream product use/disposal?}
    F -->|Upstream| G[Scope 3 - Categories 1-8]
    F -->|Downstream| H[Scope 3 - Categories 9-15]
    F -->|No relationship at all| I[Outside inventory boundary entirely]
```

### Example: Categorization of a Single Company's Emission Sources

**A logistics company's own delivery trucks (owned)**: Scope 1, mobile combustion.

**Electricity powering its owned warehouses**: Scope 2, purchased electricity — reported under both location-based and market-based methods.

**Emissions from a third-party trucking contractor moving the company's freight**: Scope 3, Category 4 (upstream transportation and distribution), since the vehicles are not owned or controlled by the reporting company.

**Emissions from employees driving to the warehouse each day**: Scope 3, Category 7 (employee commuting).

**Emissions from a leased forklift where the company controls day-to-day operation**: Scope 1, mobile combustion, since operational control — not ownership — is the determining test.

**Emissions from a leased warehouse where the landlord controls the building's HVAC system**: Scope 3, Category 8 (upstream leased assets), since the company lacks operational control over that emission source.

This example demonstrates that the Scope 1 versus Scope 3 leased-asset boundary hinges specifically on the operational control test, meaning two organizations leasing similar equipment or facilities may categorize the associated emissions differently depending on the specific terms of their lease and operating arrangement, not on the physical nature of the asset itself.

### Mitigation Architecture

**Accurate Initial Boundary Documentation**

Establishing and documenting the organizational boundary approach (equity share or control-based) and the specific control tests applied to leased, joint-venture, and franchised operations before beginning scope categorization, since retroactively changing this foundational choice requires restating prior inventories for consistency.

**Dual-Method Scope 2 Tracking Infrastructure**

Maintaining data systems capable of calculating and reporting both location-based and market-based Scope 2 figures simultaneously, including tracking of specific renewable energy certificate and power purchase agreement instruments applied to the market-based calculation.

**Category-by-Category Materiality Screening for Scope 3**

Systematically assessing all 15 Scope 3 categories for materiality and data availability at the outset, rather than defaulting to only the categories with the most readily available data, since categories with sparse existing data (such as Category 11, Use of Sold Products, for a durable goods manufacturer) may nonetheless be the most materially significant.

**Calculation Method Hierarchy Application**

Applying the GHG Protocol's preferred hierarchy for Scope 3 category calculation — supplier-specific data preferred, hybrid methods next, average-data methods and spend-based estimation as progressively less precise fallbacks — and disclosing which method was used per category for transparency.

### Governance Practices

- **Consistent year-over-year boundary and methodology application**, with any changes to organizational boundary, control test application, or calculation methodology explicitly disclosed and, where material, accompanied by restated prior-year figures to preserve trend comparability.
- **Explicit disclosure of both Scope 2 calculation methods**, rather than reporting only the more favorable of the two figures, in line with GHG Protocol dual-reporting requirements and increasingly expected by regulatory and investor-facing disclosure frameworks.
- **Documented rationale for Scope 3 category inclusion/exclusion**, particularly for categories excluded as immaterial, since disclosure frameworks increasingly expect organizations to justify exclusions rather than silently omitting categories with potentially significant but hard-to-quantify emissions.
- **Periodic external assurance of scope categorization and calculation**, applying independent verification to confirm that emission sources have been correctly assigned to their appropriate scope and category under the applied boundary rules. [Inference: specific assurance requirements and the level of assurance required (limited vs. reasonable) vary by jurisdiction and are subject to evolving regulatory mandates such as the EU CSRD and SEC climate disclosure rules, so current requirements applicable to a specific reporting entity should be verified directly.]

### Related Topics

- Sustainability Scope in Multi-Tier Supply Chains (the tiered supplier structure underlying Scope 3 category 1)
- GHG Protocol Scope 2 Guidance and the location-based/market-based dual reporting requirement
- Renewable Energy Certificates (RECs) and Power Purchase Agreements (PPAs)
- Science Based Targets initiative (SBTi) methodology for scope-specific target setting
- Organizational boundary approaches: equity share vs. control-based consolidation
- Product life-cycle assessment (LCA) methodology for Category 11 (Use of Sold Products)
- Corporate Sustainability Reporting Directive (CSRD) and SEC climate disclosure rules
- Spend-based vs. supplier-specific Scope 3 calculation methodologies