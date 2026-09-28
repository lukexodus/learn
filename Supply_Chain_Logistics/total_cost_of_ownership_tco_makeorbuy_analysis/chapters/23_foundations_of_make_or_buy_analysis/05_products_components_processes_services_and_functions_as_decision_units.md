## Products, Components, Processes, Services, and Functions as Decision Units


### Definition and Scope

Products, Components, Processes, Services, and Functions as Decision Units addresses a foundational question that must be resolved before any make-or-buy analysis can proceed: *what, precisely, is being evaluated?* Make-or-buy analysis cannot be applied meaningfully without first defining the boundary and granularity of the decision unit under consideration, since the same underlying activity can be analyzed at multiple levels of aggregation with materially different conclusions at each level. A decision correctly scoped at the wrong granularity — too broad, too narrow, or drawn along the wrong boundary — frequently produces a technically rigorous analysis that nonetheless answers the wrong question.

This discipline establishes a taxonomy of five distinct decision-unit types, each carrying different analytical implications, typical decision owners, and characteristic tradeoffs.

### The Five Decision Unit Types

**1. Products (Finished Goods)**

A complete, sellable end item delivered to an external customer. Make-or-buy analysis at the product level asks whether the organization should manufacture the entire finished product internally or source it complete from a contract manufacturer or private-label supplier.

- **Characteristic scope**: broadest decision unit, typically carrying the highest strategic weight since it often determines whether the organization is fundamentally a manufacturer or a brand/design/distribution entity
- **Example**: a consumer electronics company deciding whether to manufacture an entire device in-house or engage a contract manufacturer to produce the complete finished product under the company's brand

**2. Components (Subassemblies and Parts)**

An individual part or subassembly that becomes an input to a larger product, rather than being sold directly to an end customer. Component-level make-or-buy is the most commonly discussed granularity in manufacturing contexts, since a single finished product typically comprises dozens to thousands of individual components, each independently eligible for its own make-or-buy evaluation.

- **Characteristic scope**: narrower and more numerous than product-level decisions; a single product's bill of materials may contain hundreds of components each warranting individual make-or-buy consideration, though in practice organizations typically apply full rigorous analysis only to higher-value or higher-risk components
- **Example**: an automotive manufacturer deciding whether to produce its own wiring harnesses, seating assemblies, or electronic control modules versus purchasing them from Tier 1 suppliers

**3. Processes (Manufacturing or Business Process Steps)**

A discrete operational step or capability — not itself a physical part or finished product, but an activity applied to transform inputs into outputs. Process-level make-or-buy asks whether a specific processing step should be performed internally or contracted to a specialist external processor.

- **Characteristic scope**: cuts across products and components; the same process capability (e.g., heat treatment, electroplating, precision grinding) may be relevant to many different components across the product portfolio, making process-level decisions potentially more consequential than any single component decision despite appearing narrower in isolation
- **Example**: a manufacturer deciding whether to operate its own heat-treatment furnace versus sending parts to an external heat-treatment specialist, a decision applicable across many different component types that all require this processing step

**4. Services (Ongoing Support Activities)**

A recurring support or operational activity that does not result in a discrete physical output but provides ongoing capability — IT infrastructure management, facilities maintenance, logistics/transportation, customer support, or professional services such as legal or accounting functions.

- **Characteristic scope**: typically evaluated on a relationship/contract basis rather than a per-unit cost basis, given the continuous nature of service delivery; this is the decision-unit type most commonly associated with the term "outsourcing" in general business usage
- **Example**: a company deciding whether to maintain an internal IT help desk versus contracting a managed service provider for that function

**5. Functions (Organizational Capabilities)**

An entire organizational capability or business function, broader than any single service or process — encompassing the full scope of activity an organizational department performs, potentially including multiple services and processes bundled together. Function-level make-or-buy is the broadest and most strategically consequential decision-unit type, often overlapping substantially with strategic-tier decisions.

- **Characteristic scope**: broadest and least granular; a decision to outsource an entire function (e.g., "the finance function" or "the entire manufacturing function") represents a fundamental restructuring of organizational boundaries rather than a discrete sourcing choice
- **Example**: a company deciding whether to maintain an internal manufacturing organization at all, transitioning to a fully "fabless" or asset-light business model where the entire production function is performed by external contract manufacturers

### Decision Unit Hierarchy and Relationship

```mermaid
flowchart TD
    A["FUNCTION<br/>e.g. 'Manufacturing Function'<br/>Broadest, most strategic"] --> B["PROCESS<br/>e.g. 'Heat Treatment'<br/>Cuts across many products"]
    A --> C["PRODUCT<br/>e.g. 'Complete Widget X'<br/>Sellable end item"]
    C --> D["COMPONENT<br/>e.g. 'Widget X Circuit Board'<br/>Input to the product"]
    D --> B
    A --> E["SERVICE<br/>e.g. 'IT Infrastructure Support'<br/>Ongoing, not physical output"]
```

The diagram illustrates that these decision units are not a strict linear hierarchy but rather overlapping categorizations: a Process (heat treatment) may serve multiple Components across multiple Products, while a Function (manufacturing) encompasses many Products, which in turn are built from many Components, some of which require shared Processes — meaning a decision at one level has implications that ripple across the others.

### Why Decision-Unit Boundary Selection Matters

**The Aggregation Problem**

Analyzing make-or-buy at too aggregated a level (e.g., "should we outsource all manufacturing?") can obscure the reality that different components or processes within that broad category have very different cost, risk, and strategic profiles — some genuinely favor Make, others clearly favor Buy, and a single blanket decision applied uniformly across all of them is almost certainly suboptimal for at least some subset.

**The Fragmentation Problem**

Conversely, analyzing make-or-buy at too granular a level (evaluating each individual low-value component in isolation) can miss shared-cost and shared-capability effects that only become visible at a higher aggregation level — a process (e.g., precision machining capability) might be uneconomical to bring in-house for any single low-volume component, but economical when the shared capability serves many components simultaneously across the product portfolio.

TCO_{shared\ process} = C_{capital}_{shared} + \sum_{t=1}^{n} \frac{OpEx_t}{(1+r)^t}


$$Cost_{allocated\ per\ component} = \frac{TCO_{shared\ process}}{\sum_{components} Volume_{component}}$$

Evaluating the shared process capability in isolation (aggregated across all components using it) versus evaluating each component's process needs independently can produce different make-or-buy conclusions, since the shared-capability framing captures scale economics invisible at the individual-component level.

### Decision Unit Selection Framework

```mermaid
flowchart TD
    A[Activity under<br/>make-or-buy consideration] --> B{Does it result in a<br/>discrete, sellable<br/>finished item?}
    B -- Yes --> C[Analyze as<br/>Product-level decision]
    B -- No --> D{Is it a physical input<br/>to a larger product,<br/>not sold separately?}
    D -- Yes --> E[Analyze as<br/>Component-level decision]
    D -- No --> F{Is it a discrete<br/>transformation step<br/>applicable across<br/>multiple items?}
    F -- Yes --> G[Analyze as<br/>Process-level decision;<br/>aggregate volume across<br/>all applicable components]
    F -- No --> H{Is it an ongoing support<br/>activity without physical<br/>output?}
    H -- Yes --> I[Analyze as<br/>Service-level decision]
    H -- No --> J{Does it encompass an<br/>entire organizational<br/>capability/department?}
    J -- Yes --> K[Analyze as<br/>Function-level decision;<br/>treat as strategic-tier]
    E --> L{Does this component<br/>share a process step<br/>with many other components?}
    L -- Yes --> G
    L -- No --> M[Proceed with<br/>component-specific<br/>TCO analysis]
```

### Worked Example: Multi-Level Decision Unit Analysis for a Single Product Line

A manufacturer of industrial control panels illustrates how the same overall business area decomposes into distinct decision units, each warranting separate make-or-buy treatment:

| Decision Unit Level | Specific Example | Make-or-Buy Question | Typical Analytical Approach |
| --- | --- | --- | --- |
| Function | "Should we operate an internal manufacturing organization at all, or transition to a fabless model?" | Entire manufacturing capability | Strategic-tier, board-level, multi-year scenario analysis |
| Product | "Should we contract-manufacture the complete control panel assembly, or build it ourselves?" | Whole finished product | Strategic-to-tactical tier, full TCO with capacity/capital modeling |
| Component | "Should we build our own custom PCB, or purchase from a PCB supplier?" | Individual component within the product | Tactical tier, should-cost modeling and supplier RFQ |
| Process | "Should we operate our own powder-coating line, or send panels to an external coating specialist?" | Shared process step used across multiple product lines | Tactical tier, aggregated volume analysis across all products using the process |
| Service | "Should we maintain an internal field-service team, or contract a third-party service provider for installation support?" | Ongoing support service, no physical output | Tactical tier, service-level agreement and relationship-based evaluation |

[Inference] Organizations commonly find that different decision units within the same product line yield different make-or-buy conclusions — for instance, retaining the Product-level assembly in-house while buying the Component-level PCB and outsourcing the Process-level powder coating — since each level's economics and strategic weight are genuinely independent rather than uniformly determined by a single organizational philosophy; a blanket "we make everything" or "we buy everything" policy applied without this decomposition frequently leaves value on the table at one or more levels.

### Relationship to Broader Make-or-Buy Framework

- **Strategic, Tactical, and Operational Sourcing Decisions** interacts directly with decision-unit selection: Function-level and often Product-level decisions align with the strategic tier, Component and Process-level decisions typically align with the tactical tier, and specific purchase-order-level execution within an established Component or Service decision aligns with the operational tier
- **Value Analysis and Value Engineering** operates most naturally at the Component and Process level, where function-cost analysis (as opposed to organizational-function analysis, a distinct use of the word "function") can be applied to specific parts and manufacturing steps
- **Specification Rationalization** depends on correctly identifying which Components across a portfolio are functionally interchangeable, a decision-unit-boundary question that must be resolved before rationalization analysis can proceed
- **Total Cost Reduction Roadmaps** typically sequence initiatives across multiple decision-unit levels simultaneously, requiring the roadmap to track which analytical approach and ownership structure applies to each initiative based on its decision-unit type

### Common Pitfalls in Decision Unit Selection

- Analyzing a make-or-buy question at the wrong aggregation level — evaluating a shared Process capability using only a single Component's volume, understating the true economics available when aggregated across all components using that process
- Applying a Function-level or Product-level blanket policy ("we will insource all manufacturing") without decomposing into Component and Process-level analysis, missing cases where the blanket direction is suboptimal for specific sub-elements
- Confusing "function" as an organizational capability decision unit with "function" as used in Value Engineering's function-cost analysis (a required product/component capability) — the terminology overlap can cause genuine confusion in cross-disciplinary discussion and should be disambiguated explicitly when both concepts are in play
- Treating Service-level decisions with the same unit-cost-per-item analytical framework appropriate to Components, when services typically require relationship- and SLA-based evaluation criteria that a pure per-unit cost model does not capture well
- Failing to recognize when a Component-level decision is actually better analyzed as part of a broader Process-level decision due to shared capability effects across the product portfolio
- Assuming decision-unit boundaries are fixed and universal across the organization, when in practice different business units or product lines may reasonably define the same underlying activity at different granularities depending on their specific context

### **Related Topics**

- Definition and Scope of Make or Buy Decisions
- Strategic, Tactical, and Operational Sourcing Decisions
- Value Analysis and Value Engineering (Function-Cost Optimization)
- Specification Rationalization and Standardization
- Bill of Materials Analysis and Component Categorization
- Shared Services and Process Capability Aggregation Analysis
- Total Cost Reduction Roadmaps
- Fabless and Asset-Light Business Model Strategy