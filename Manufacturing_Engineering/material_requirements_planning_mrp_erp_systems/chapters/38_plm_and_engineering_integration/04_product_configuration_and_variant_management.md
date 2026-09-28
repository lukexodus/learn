## Product Configuration and Variant Management


### Overview

**Key Points**

- Product configuration and variant management is the discipline of enabling a single engineering/product definition to yield many valid, sellable, and buildable end-item variations — without maintaining a fully separate BOM, routing, and item master for every possible combination
- Spans three domains that must stay synchronized: **engineering configuration logic** (PLM — which combinations are technically valid), **commercial configuration** (CPQ/sales — which combinations are sellable and how they're priced), and **manufacturing execution** (ERP/MRP — how a specific configured order actually gets planned, procured, and built)
- The central technical problem is **combinatorial explosion**: a product with even a modest number of independent options can generate millions of theoretical variants, making a flat "one item number per variant" approach unworkable beyond trivial option counts

### Configuration Complexity Spectrum

Not all variant products require the same level of configuration sophistication. Understanding where a product sits on this spectrum determines the appropriate BOM and system strategy.

| Complexity Level | Description | Typical BOM Approach |
| --- | --- | --- |
| Standard/Fixed | No options; one BOM per item | Single fixed BOM |
| Optional/Selectable | Discrete options (color, size) from a limited catalog | Variant BOMs or option-based BOM |
| Configure-to-Order (CTO) | Options combine into a large but bounded solution space | Generic/configurable BOM with rules |
| Engineer-to-Order (ETO) | Each order requires unique engineering, not just selection | Template BOM + manual engineering per order |

### Core Configuration Modeling Approaches

#### 1. Variant BOM (Discrete Item Approach)

Each valid combination is pre-defined and stored as its own complete BOM/item number. Practical only for low option counts.

- **Advantages**: simple to plan, cost, and manufacture — MRP treats each variant as an ordinary discrete item
- **Limitations**: does not scale; a product with 5 independent binary options already yields 32 combinations, each requiring its own maintained BOM

#### 2. Option-Based/Modular BOM

The BOM contains all possible modules/components with selection flags; MRP-facing systems select the applicable subset at order entry based on chosen options.

- **150% BOM (also called "super BOM" or "max BOM")** — a single BOM structure containing all possible components across all option combinations (summing to more than 100% of what any single unit actually contains, hence "150%"); order-specific selection logic filters this down to the actual buildable set for a given configuration
- Requires the ERP/configuration engine to resolve, at order entry, exactly which subset of the 150% BOM applies

#### 3. Generative/Rules-Based Configuration (CTO)

Rather than storing every variant, a rules engine generates the specific BOM, routing, and pricing dynamically based on selected option values and validation constraints.

```mermaid
flowchart TB
    A[Customer selects options] --> B{Configuration Rules Engine}
    B --> C[Constraint Validation - valid combinations only]
    C --> D{Valid?}
    D -- No --> E[Prompt for compatible options]
    D -- Yes --> F[Generate order-specific BOM]
    F --> G[Generate order-specific Routing]
    F --> H[Calculate Price - CPQ]
    G --> I[Release to ERP as Sales/Manufacturing Order]
    H --> I
```

### The Three-System Configuration Architecture

```mermaid
flowchart LR
    subgraph PLM["PLM - Engineering Rules"]
        A[Master/Generic EBOM]
        B[Design Validity Rules]
    end
    subgraph CPQ["CPQ - Commercial Rules"]
        C[Sellable Option Catalog]
        D[Pricing Rules]
        E[Compatibility/Constraint Rules]
    end
    subgraph ERP["ERP/MRP - Execution"]
        F[Order-Specific MBOM]
        G[Order-Specific Routing]
        H[MRP Planning]
    end
    A --> B
    B --> E
    C --> E
    D --> E
    E --> F
    F --> G
    F --> H
```

- **PLM layer**: defines the master/generic engineering structure and the technical constraint rules (which combinations are physically/functionally valid — e.g., a high-power motor option requires the reinforced frame option)
- **CPQ layer**: defines what is commercially sellable (a technically valid combination may still be commercially restricted — discontinued, region-restricted, or bundled only with certain packages) and computes price based on selected options
- **ERP/MRP layer**: takes the fully resolved, validated configuration from CPQ/order entry and generates the specific, buildable order BOM and routing that MRP will actually plan against

### Configuration Rules and Constraint Types

- **Inclusion/requires rules** — selecting option A requires option B (e.g., selecting the industrial motor requires the reinforced mounting bracket)
- **Exclusion/incompatibility rules** — selecting option A prohibits option B (e.g., the compact enclosure is incompatible with the extended battery pack)
- **Conditional/derived rules** — a selection automatically determines another value rather than requiring explicit customer choice (e.g., selecting a specific voltage automatically determines the required power cord type)
- **Quantity-dependent rules** — some options alter quantities of shared components rather than adding distinct components (e.g., a larger tank size option changes fastener quantity, not fastener type)
- **Cardinality constraints** — minimum/maximum number of selections from an option group (e.g., select exactly one color, select 0-3 accessory packages)

### Order-to-BOM Resolution Process

**Example**

A customer configures an industrial pump through a CPQ-enabled sales channel: motor size = "15kW", mounting = "wall-mount", control panel = "advanced with remote monitoring".

1. CPQ validates the combination against constraint rules — confirms "advanced control panel" is compatible with "15kW motor" (some smaller motor sizes may not support the advanced panel's throughput requirements) and that "wall-mount" doesn't conflict with the panel's cable routing requirements
2. Upon validation, CPQ calculates price using option-specific price adders and any bundle discount rules
3. The validated configuration is passed to ERP as a structured order with selected option codes
4. ERP's configuration/variant engine resolves the option codes against the 150% BOM (or generative rule set) to produce a specific, order-linked MBOM containing only the components applicable to this exact configuration
5. MRP plans this order-specific BOM identically to how it would plan a standard fixed-BOM item — net requirements, component availability, and routing/capacity are calculated against the resolved structure

### Matrix/Variant Item Management

For products with a bounded, well-understood option matrix (e.g., apparel: size × color), many ERP systems provide dedicated "matrix item" or "variant item" functionality distinct from full CTO configuration engines:

- A parent/style item defines shared attributes; child variants are generated across a defined attribute matrix (e.g., 5 sizes × 8 colors = 40 SKUs)
- Each generated variant typically still receives its own item master record for inventory and planning purposes, but shares a common template for attributes, costing structure, and often BOM/routing pattern
- This approach sits between pure variant BOM and full generative configuration — practical for retail/consumer goods with bounded, low-complexity option sets, less suited to industrial CTO products with large interacting option spaces

### Engineer-to-Order (ETO) Considerations

For products where configuration complexity exceeds what rules-based generation can handle — genuinely unique engineering per order — the configuration/variant management approach shifts:

- A **template or reference BOM/routing** provides a starting structure, but requires manual engineering review and modification per order
- Integration with PLM's change/release workflow (see prior modules) is heavier, since each ETO order effectively triggers a mini design cycle
- MRP planning for ETO typically ties more closely to project-based planning (see related topics) than to standard discrete-item MRP, since the "item" being planned may not exist as a stable master record until the order-specific engineering is complete

### Data Synchronization Challenges

- **Rule consistency across systems**: PLM's technical validity rules and CPQ's commercial validity rules must not contradict each other; a combination CPQ allows the customer to sell but PLM's engineering rules would reject as invalid is a common and costly implementation defect, typically prevented by having CPQ's constraint engine directly reference (rather than independently re-author) PLM-sourced technical constraints
- **150% BOM maintenance discipline**: as new options are introduced, the 150% BOM must be updated consistently across all systems referencing it; a stale 150% BOM in ERP relative to an updated PLM generic structure produces silently incorrect order-specific BOM resolution
- **Costing and pricing synchronization**: standard costing for configurable products is inherently more complex than for fixed items, since cost depends on the specific resolved configuration; ERP costing logic must be able to roll up cost dynamically per configuration rather than relying on a single static standard cost record

### Implementation Considerations

- **Match modeling approach to actual complexity**: over-engineering a generative CTO rules engine for a product that really only has a handful of valid discrete variants adds unnecessary complexity; conversely, forcing genuinely high-combinatorial products into a flat variant-BOM approach leads to unmaintainable BOM proliferation
- **Single authoritative constraint source**: technical (PLM) and commercial (CPQ) constraint rules should reference a shared rule definition where possible rather than being independently maintained, to avoid the PLM/CPQ contradiction risk noted above [Inference: this is widely recommended practice in configuration management literature, though the specific technical mechanism for rule-sharing depends heavily on the specific PLM/CPQ/ERP platform combination in use]
- **MRP performance at scale**: order-specific BOM resolution for CTO products generates a proliferation of unique, order-linked BOM structures; ERP/MRP systems must be evaluated for whether they handle this pattern efficiently at the transaction volumes the business expects, since some MRP engines are optimized primarily for stable, repeating BOM structures
- **Testing configuration rule completeness**: incomplete constraint rules (missing an incompatibility that should have been blocked) surface as manufacturing-floor exceptions rather than order-entry errors, making rule validation testing a significant and easily underestimated implementation effort

### Related Topics

- PLM and PDM Fundamentals
- EBOM-to-MBOM Transformation Rules
- Configure-Price-Quote (CPQ) Integration
- Bill of Materials Structures in MRP
- Engineer-to-Order Project Planning
- Standard Costing for Configurable Products
- Engineering Change Workflow Between PLM and ERP