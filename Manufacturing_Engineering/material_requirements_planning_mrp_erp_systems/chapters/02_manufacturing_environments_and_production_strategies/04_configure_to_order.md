## Configure to Order

### Definition and Core Concept

Configure to Order (CTO) is a production strategy in which a finished product is defined by a customer's selection of options and features from a predefined set of valid combinations at the time of sale, with production (assembly, and sometimes fabrication) triggered only after the configuration is finalized on the sales order. CTO is distinguished from generic Assemble to Order by its heavy reliance on formal **variant configuration logic** — characteristics, values, and dependency/constraint rules — to define, validate, and price an enormous combinatorial product space without maintaining a discrete BOM for every possible variant.

The **customer order decoupling point (CODP)** in CTO typically sits at the same general position as ATO — before final assembly, sometimes before secondary fabrication — but CTO is defined less by *where* the CODP sits and more by *how* the specific configuration is captured and resolved: via rule-based configuration engines rather than by selecting from a small fixed set of standard finished-good SKUs.

### CTO's Position Relative to ATO, MTO, and ETO

| Strategy | Configuration Mechanism | Typical Variant Volume | BOM Approach |
| --- | --- | --- | --- |
| Make to Stock (MTS) | None — fixed SKU | Low | Single fixed BOM per SKU |
| Assemble to Order (ATO) | Selection among a modest number of discrete options | Moderate (tens to low hundreds of combinations) | Planning BOM with percentages; final BOM often still enumerable |
| **Configure to Order (CTO)** | **Rule-based configurator with characteristics and constraints** | **Very high (thousands to effectively unbounded combinations)** | **Super BOM / generic BOM resolved dynamically per order via configuration rules** |
| Make to Order (MTO) | Fixed standard BOM, order triggers production | Low-moderate | Standard BOM, order-triggered |
| Engineer to Order (ETO) | New engineering per order | N/A (unique) | No pre-existing BOM |

**[Inference]** CTO is sometimes treated in textbooks and ERP documentation as a specialized subtype of ATO rather than a fully distinct fifth category; the distinction emphasized here (rule-based configuration engine vs. simple percentage-based planning BOM) reflects common industry usage but terminology is not fully standardized across sources.

### The Combinatorial Problem CTO Solves

CTO exists because some products have option counts so large that even a planning BOM with enumerated percentages becomes impractical. Consider a product with $n$ independent option groups, each with $k_i$ possible values:

$$\text{Total Possible Configurations} = \prod_{i=1}^{n} k_i$$

A vehicle with 8 option groups averaging 4 values each yields $4^8 = 65{,}536$ theoretical combinations — far too many to maintain as discrete BOMs or forecast individually. CTO addresses this by never enumerating all combinations; instead, it stores:

1. A **generic/super BOM** containing every possible component across all configurations.
2. A set of **characteristics** (e.g., Engine Type, Trim Level, Wheel Size) with valid **values**.
3. A set of **dependency rules** (selection conditions, constraints, procedures) that determine which components are included, excluded, or required based on the characteristic values chosen.

The actual finished-good BOM and routing for a specific order are **resolved at order entry time** by evaluating these rules against the customer's selections — never stored as a static master BOM per combination.

### Core Configuration Engine Concepts

- **Characteristics**: Named attributes with a domain of allowed values (e.g., `Color` ∈ {Red, Blue, Black}; `Engine` ∈ {2.0L, 3.0L, Hybrid}).
- **Classes**: Groupings of characteristics used to classify configurable materials and enable characteristic reuse across product families.
- **Dependencies / Constraints**: Rules governing valid combinations, typically expressed as:
  - **Selection conditions**: "IF Engine = Hybrid THEN Battery_Pack is required."
  - **Exclusion constraints**: "IF Trim = Base THEN Sunroof is not available."
  - **Procedures**: Computed or derived values (e.g., automatically setting `Max_Towing_Capacity` based on `Engine` + `Drivetrain` selections).
- **Variant pricing / variant conditions**: Price surcharges or discounts attached to specific characteristic values or combinations, resolved at order entry alongside the BOM/routing resolution.
- **Interface design (configuration UI/CPQ)**: Customer-facing or sales-facing tools (often a **CPQ — Configure, Price, Quote** system) that walk the user through valid selections, dynamically restricting subsequent choices based on prior ones to prevent invalid configurations from ever being entered.

```mermaid
flowchart TD
    A[Customer/Sales Selects Characteristics] --> B[CPQ / Configuration Engine]
    B --> C{Dependency Rules Evaluated}
    C -->|Valid Combination| D[Resolved Order-Specific BOM]
    C -->|Invalid Combination| E[Selection Rejected/Restricted in UI]
    D --> F[Resolved Order-Specific Routing]
    D --> G[Variant Pricing Calculated]
    F --> H[Production/Final Assembly Order Released]
    G --> H
```

### MRP Mechanics Under CTO

1. **Order entry with configuration**: Sales order line item is created against a **configurable material/item**; the configurator captures characteristic values, validating against dependency rules in real time.
2. **BOM/routing resolution**: At save (or at MRP run, depending on system design), the generic super BOM is filtered by the resolved configuration to produce the specific components and quantities required for that order — this becomes the order-specific BOM used for MRP explosion and production.
3. **Two-level (or multi-level) planning**, similar in principle to ATO:
   - Upstream components/subassemblies common across many configurations may be forecast-driven (planning at an aggregate/class level).
   - Configuration-specific components and final assembly are order-driven, exploded only once the specific configuration is resolved.
4. **Sales-order segregated stock**: As in MTO, WIP and components specific to a configured order are frequently tracked against that sales order (individual/collective requirements settings) to prevent cross-consumption between differently configured orders.
5. **Variant pricing propagation**: Cost and price calculations use variant conditions tied to the resolved configuration, feeding both the customer quote and, on the costing side, product cost estimates specific to that configuration.

### Item Master and System Configuration

- **Configurable material/item flag**: The finished item is flagged as configurable (e.g., material type with configuration active) rather than a normal stocked material; it typically cannot be produced or stocked directly — only configured instances of it can be ordered and built.
- **Class and characteristic assignment**: The configurable item is assigned to a classification containing the relevant characteristics for that product family.
- **Super BOM**: A single BOM structure containing the union of all components across all configurations, each line item tagged with a selection condition referencing characteristic values.
- **Variant configuration profile / object dependencies**: The rule set (constraints, procedures, preconditions) governing valid combinations, typically maintained by a configuration/product management team rather than production planners.
- **Planning strategy**: Frequently a variant of the ATO strategy groups but explicitly enabled for variant configuration (e.g., in SAP, strategy groups used with the material's configuration indicator active, commonly paired with planning materials representing characteristic-value combinations for aggregate forecasting).

**[Inference]** Terminology such as "object dependencies," "classes," and specific strategy group numbers is SAP-centric; other platforms (Oracle Configurator/CPQ, Salesforce CPQ integrated with an ERP, Infor CPQ, Tacton, Configit) implement functionally equivalent rule-based configuration engines under different naming conventions, and CPQ functionality is frequently delivered by a specialized bolt-on system integrated with the core ERP/MRP rather than natively built into the MRP module itself.

### CPQ Integration

In modern implementations, CTO logic is very commonly split across two systems:

- **CPQ (Configure, Price, Quote)**: Front-end system (sales-facing) that manages the configuration UI, guided selling, dependency validation, and pricing/quoting — often a separate platform (Salesforce CPQ, Oracle CPQ, Tacton CPQ) integrated to the ERP via API.
- **ERP/MRP**: Back-end system that receives the resolved configuration (as a finalized BOM/routing or as a set of characteristic values plus a reference to the object dependencies) and executes planning, procurement, and production execution.

**[Unverified]** The precise division of responsibility between a standalone CPQ tool and native ERP variant configuration varies significantly by vendor stack and implementation choice; some organizations perform all configuration natively within the ERP with no separate CPQ layer, particularly where variant complexity is moderate.

### When CTO Is the Appropriate Strategy

CTO is typically selected when:

- **The combinatorial option space is too large** to be handled by discrete SKUs (MTS) or a simple percentage-based planning BOM (ATO).
- **Complex interdependencies exist between options** — some combinations are invalid, mutually exclusive, or require additional derived components, which a rules engine can enforce but a flat option list cannot.
- **Pricing is combination-dependent** in complex, non-additive ways requiring calculated/derived pricing logic.
- **A guided, self-service or sales-assisted selling process** improves customer experience and reduces order errors (common in B2B capital goods and B2C mass-customization).

Typical industries: automotive (trim/option packages), industrial machinery with extensive option catalogs, computer/server hardware with deep configuration options, elevators, HVAC systems, furniture systems with modular components, software/SaaS bundle configuration (functionally analogous even though non-physical).

### Advantages

- **Scales to option complexity that ATO/MTS cannot handle** — thousands of valid combinations managed via a compact rule set rather than enumerated BOMs.
- **Prevents invalid orders at entry** — dependency rules block impossible or unsupported combinations before they reach production, reducing costly downstream errors and rework.
- **Consistent, auditable pricing** for complex products via variant pricing conditions tied directly to the configuration logic.
- **Improved sales experience** when paired with a guided CPQ interface, reducing quote turnaround time and quoting errors.

### Disadvantages and Risks

- **High implementation and maintenance complexity** — building and maintaining the characteristic/class/dependency rule set requires specialized configuration expertise and rigorous change control as the product line evolves.
- **Rule set can become a bottleneck** — as products add options over time, dependency logic can grow unwieldy, slowing configuration resolution or introducing rule conflicts.
- **Testing burden**: validating that all reachable combinations produce correct BOMs, routings, and pricing is combinatorially harder than testing a fixed SKU list.
- **Integration risk** when CPQ and ERP are separate systems — synchronization issues between the CPQ's configuration model and the ERP's super BOM/object dependencies can produce mismatched or invalid orders reaching production.

### Key Performance Indicators

- **Configuration error rate**: proportion of orders requiring rework or correction due to invalid or ambiguous configuration at entry.
- **Quote-to-order cycle time**: elapsed time from configuration/quote request to confirmed order, a primary CPQ-driven metric.
- **Order-specific BOM resolution accuracy**: rate at which the automatically resolved BOM matches the intended configuration without manual correction.
- **On-time delivery** and **final assembly lead time**, as in ATO.
- **Rule set maintenance lag**: time between a product/option change and its reflection in the configuration rule base.

### Worked Example (Simplified Dependency Logic)

A configurable industrial pump has three characteristics: `Motor_Power` ∈ {5kW, 10kW, 15kW}, `Seal_Type` ∈ {Standard, Chemical-Resistant}, and `Control_Panel` ∈ {Basic, Smart}.

Dependency rules:

- IF `Motor_Power` = 15kW THEN `Seal_Type` must = Chemical-Resistant (high-power operation requires the upgraded seal).
- IF `Control_Panel` = Smart THEN an additional component `IoT_Sensor_Kit` is automatically added to the resolved BOM.

$$\text{Valid Configurations} = \big(3 \times 2 \times 2\big) - \big(\text{combinations violating Rule 1}\big)$$

Raw combinations without constraints: $3 \times 2 \times 2 = 12$. Rule 1 eliminates the combination {15kW, Standard} for both values of `Control_Panel`, removing 2 invalid combinations, leaving 10 valid configurations — each resolvable to a distinct, correct BOM without a human maintaining 10 separate master BOMs.

### Common Pitfalls

- Allowing the dependency rule set to drift out of sync with actual engineering/manufacturing capability, permitting orders for configurations that cannot actually be built as specified.
- Insufficiently testing rule interactions as new options are added, causing silent BOM resolution errors (missing or extra components) that surface only in production.
- Treating CTO as purely a front-end (CPQ) concern and neglecting the back-end MRP/planning implications of configuration-specific component demand.
- Failing to align variant pricing logic with actual cost-to-produce for complex configurations, eroding margin on specific combinations.

**Next Steps**

- Assemble to Order (ATO)
- Variant Configuration: Classes, Characteristics, and Object Dependencies
- CPQ (Configure, Price, Quote) Systems and ERP Integration
- Super BOMs and Order-Specific BOM Resolution
- Engineer to Order (ETO)
- Sales Order Segregated Stock and Individual Requirements
- Variant Pricing and Cost Estimation for Configured Products