## Component and Subassembly Make or Buy

### Definition and Purpose

Component and subassembly make-or-buy is the manufacturing-specific application of make-or-buy analysis to individual parts, components, or partially assembled units that go into a finished product, rather than to entire functions or processes. It addresses the granular, often recurring decision of whether each specific component in a product's bill of materials (BOM) should be manufactured internally or purchased from an external supplier — a decision that, unlike broader functional insourcing/outsourcing decisions, is typically made at the individual part-number level and revisited regularly as product designs, volumes, and supplier markets evolve.

Within Total Cost of Ownership (TCO) analysis, component-level make-or-buy is distinctive because it operates at high decision volume (a complex product may have hundreds or thousands of components, each a candidate decision) and requires cost models that account for shared manufacturing infrastructure, since the "make" cost of one component is rarely independent of the facility, equipment, and labor capacity already committed to other components.

### Relationship to Broader Make-or-Buy Analysis

Component-level decisions differ from functional/process-level make-or-buy decisions (such as insourcing an entire IT function) in several structural ways:

| Dimension | Functional/Process Make-or-Buy | Component/Subassembly Make-or-Buy |
| --- | --- | --- |
| Decision granularity | Whole function or process | Individual part number or subassembly |
| Decision frequency | Infrequent, strategic | Frequent, often reviewed each product generation or sourcing cycle |
| Shared infrastructure | Typically dedicated to the function | Often shares equipment/facility with other components |
| Volume sensitivity | Moderate | High — small volume changes can shift the make/buy economics significantly |
| Engineering interdependency | Lower | Higher — component design and manufacturing process are often co-developed |

### Core Decision Framework

$$TCO_{make,component} = C_{materials} + C_{direct labor} + C_{allocated overhead} + C_{tooling,amortized} + C_{quality/scrap}$$



$$TCO_{buy,component} = P_{purchase} + C_{procurement admin} + C_{inbound logistics} + C_{incoming inspection} + C_{inventory carrying}$$

The component is typically made internally when $TCO_{make} < TCO_{buy}$ at the relevant production volume, though — as with broader make-or-buy analysis — strategic factors beyond pure unit cost comparison frequently override a marginal cost advantage in either direction.

### The Component Make-or-Buy Analysis Process

```mermaid
flowchart TD
    A[Component Identification and BOM Review] --> B[Strategic Classification]
    B --> C[Cost Estimation - Make Scenario]
    C --> D[Cost Estimation - Buy Scenario]
    D --> E[Capacity and Capability Check]
    E --> F[Quantitative Comparison]
    F --> G[Qualitative and Strategic Factor Review]
    G --> H[Decision and Documentation]
    H --> I[Periodic Re-Evaluation Trigger]
    I --> A
```

#### 1. Component Identification and BOM Review

Systematically reviews the product's bill of materials to identify candidate components for make-or-buy evaluation — typically prioritized by cost significance (high-value components warrant more rigorous analysis), strategic importance (components embodying core intellectual property or competitive differentiation), and complexity/risk (components with significant technical or supply risk).

#### 2. Strategic Classification

Components are commonly classified using a framework similar to the Kraljic matrix used in broader vendor segmentation, adapted to the manufacturing context:

| Classification | Characteristics | Typical Make/Buy Lean |
| --- | --- | --- |
| Core/proprietary | Embodies unique IP, competitive differentiation | Strong bias toward make, to protect IP and control quality |
| Critical/high-risk | Essential to product function, few qualified suppliers, or long lead times | Case-by-case; may favor make for supply security, or dual-sourcing if buy |
| Standard/commodity | Widely available, standardized specifications, many qualified suppliers | Strong bias toward buy, to leverage supplier scale economics |
| Low-value/simple | Low unit cost, simple manufacturing process | Generally buy, since internal manufacturing overhead rarely justifies the volume |

This classification frames the quantitative analysis that follows — a core/proprietary component analysis will weight strategic and IP-protection factors more heavily even if the marginal cost comparison is close, while a standard/commodity component decision is typically driven primarily by unit cost.

#### 3. Cost Estimation — Make Scenario

Building the internal manufacturing cost estimate requires:

- **Materials cost**: Raw material and purchased sub-component costs feeding into internal production.
- **Direct labor cost**: Fully loaded labor cost for the specific manufacturing operations, informed by process design and, for components requiring new capability, the learning curve dynamics discussed in ramp-up planning.
- **Overhead allocation**: A critical and often contentious element — allocating shared facility, equipment depreciation, and indirect labor overhead to the specific component using a defined allocation methodology (e.g., machine-hours, direct labor hours), since this allocation can materially shift the calculated make cost depending on methodology choice.
- **Tooling and equipment amortization**: Component-specific tooling (molds, dies, fixtures) is typically amortized over the expected production volume, meaning the per-unit tooling cost is highly sensitive to volume assumptions.

$$C_{tooling,per unit} = \frac{C_{tooling,total}}{Volume_{expected life}}$$

- **Quality/scrap cost**: Expected internal defect and scrap rates, consistent with the cost of quality framework used in broader quality systems planning.

#### 4. Cost Estimation — Buy Scenario

Building the external purchase cost estimate requires:

- **Quoted purchase price**: Typically obtained through a request for quotation (RFQ) process with qualified suppliers, ideally reflecting the same volume assumptions used in the make scenario for a valid comparison.
- **Procurement administration cost**: PO processing, supplier management, and contract administration overhead.
- **Inbound logistics cost**: Freight, customs/duties (for international suppliers), and handling.
- **Incoming inspection cost**: Quality verification of purchased components before use in production.
- **Inventory carrying cost**: Cost of holding safety stock to buffer against supplier lead-time variability, often higher for externally sourced components than internally made ones due to longer and less controllable lead times.

$$C_{inventory carrying} = Inventory Value \times Carrying Cost Rate$$

#### 5. Capacity and Capability Check

Before finalizing a "make" recommendation, verifies that internal capacity (equipment, facility, workforce skill) is genuinely available or can be acquired within the required timeline — a make decision that looks favorable on a marginal cost basis is not viable if it would displace higher-value production or require capital investment not accounted for in the cost estimate. This directly connects component-level decisions back to the broader capacity planning discipline.

#### 6. Quantitative Comparison

Compares the fully built-up make and buy cost estimates at the relevant production volume(s), typically incorporating sensitivity analysis across a plausible volume range, since — as tooling amortization illustrates — the make/buy economics for many components are volume-dependent rather than fixed.

$$Breakeven Volume: TCO_{make}(V) = TCO_{buy}(V)$$

Below the breakeven volume, buying is typically favored (fixed tooling/overhead cost not justified); above it, making becomes increasingly favorable as fixed costs are spread over more units.

#### 7. Qualitative and Strategic Factor Review

Even where the quantitative comparison favors one option, qualitative factors are formally reviewed before finalizing the decision:

| Factor | Consideration |
| --- | --- |
| Intellectual property protection | Does making internally protect proprietary design/process knowledge that buying would expose to a supplier? |
| Supply security | Does the component have few qualified alternative suppliers, creating buy-side supply risk? |
| Quality control | Does the component require tolerances or quality control best achieved through direct internal oversight? |
| Flexibility/responsiveness | Does internal manufacturing provide faster design-change responsiveness than an external supplier relationship? |
| Capital allocation priority | Does the required "make" investment compete with other capital priorities for the organization? |

#### 8. Decision and Documentation

The final decision, along with the supporting quantitative and qualitative analysis, is documented — both to support the specific component decision and to build an institutional record that improves the accuracy of future component-level make-or-buy analyses.

#### 9. Periodic Re-Evaluation Trigger

Component make-or-buy decisions are not permanent; defined triggers (e.g., significant volume change, new product generation redesign, material supplier market shift, technology change enabling new manufacturing methods) should prompt periodic re-evaluation rather than allowing legacy decisions to persist indefinitely without review.

### Common Analytical Techniques

- **Breakeven volume analysis**: As shown above, identifying the production volume at which make and buy costs are equal, given the fixed/variable cost structure of each option.
- **Should-cost modeling**: Building an independent internal estimate of what a component *should* cost to manufacture (based on materials, process, and reasonable margin assumptions), used both to inform the make decision and as a negotiating benchmark against supplier quotes in the buy scenario.
- **Total cost of ownership sensitivity analysis**: Testing the make/buy conclusion against variation in key assumptions (volume, labor rate, material cost, supplier price), since a decision that is only favorable under a narrow set of assumptions carries higher decision risk than one that is robust across a wider range.

### Example

A consumer electronics manufacturer evaluates whether to make or buy a custom injection-molded plastic housing component for a new product, with an expected annual volume of 150,000 units over a 3-year product life.

**Make scenario**:

- Materials: $1.85/unit
- Direct labor (existing molding line, incremental capacity available): $0.60/unit
- Allocated overhead: $0.45/unit
- Tooling (custom mold, $180,000 total, amortized over 450,000 units total expected life volume): $0.40/unit
- Quality/scrap (estimated 2% scrap rate): $0.06/unit

$$TCO_{make} = \$1.85 + \$0.60 + \$0.45 + \$0.40 + \$0.06 = \$3.36/unit$$

**Buy scenario** (based on RFQ from a qualified plastics supplier):

- Purchase price: $2.95/unit
- Procurement admin (allocated): $0.08/unit
- Inbound logistics: $0.12/unit
- Incoming inspection: $0.05/unit
- Inventory carrying (safety stock for 6-week supplier lead time vs. 1-week internal lead time): $0.14/unit

$$TCO_{buy} = \$2.95 + \$0.08 + \$0.12 + \$0.05 + \$0.14 = \$3.34/unit$$

The quantitative comparison is essentially a statistical tie ($3.36 make vs. $3.34 buy). Qualitative review notes that the component's housing design incorporates a proprietary latch mechanism considered a minor but meaningful competitive differentiator, and that internal manufacturing provides faster design-iteration capability during the product's early production ramp when design refinements are still anticipated. Based on these strategic factors outweighing the marginal $0.02/unit cost difference, the component is made internally — illustrating how, at a near-breakeven cost point, qualitative and strategic factors become the deciding input rather than the quantitative comparison alone.

### Common Pitfalls

- **Comparing buy price against make cost without fully loading overhead**, understating the true make cost by omitting allocated facility/equipment overhead and producing a biased "make" recommendation.
- **Using outdated or volume-mismatched supplier quotes**, comparing a buy price quoted at a different volume than the make cost estimate, producing an invalid comparison.
- **Ignoring tooling amortization volume risk**, assuming the full expected production volume will materialize and understating per-unit tooling cost if actual volume falls short.
- **Treating the decision as permanent**, failing to re-evaluate component sourcing as volumes, technology, or supplier markets change over a product's multi-year life.
- **Over-weighting a narrow cost difference without adequate qualitative review**, defaulting to whichever option is marginally cheaper without considering IP protection, supply security, or capacity allocation implications.
- **Neglecting capacity displacement cost**, treating internal manufacturing capacity as a free resource without accounting for the opportunity cost of using that capacity for this component versus a higher-margin alternative use.

**Related Topics**

- Capacity Planning for In-House Production
- Vendor Consolidation and Rationalization
- Should-Cost Modeling and Supplier Price Benchmarking
- Bill of Materials (BOM) Management
- Tooling Investment and Amortization Strategy
- Supply Risk Assessment for Critical Components
- Total Cost of Ownership Sensitivity Analysis