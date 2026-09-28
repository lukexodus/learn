## Joint Product and By-Product Costing

### Overview

Joint Product and By-Product Costing addresses the accounting challenge of allocating shared production costs incurred before multiple distinguishable outputs emerge from a single production process — the **split-off point** — after which each output can be identified separately but must still carry a portion of the costs incurred jointly on their behalf. This scenario is common in process industries such as chemicals, petroleum refining, food processing, and metals/mining, where a single input stream or process yields multiple outputs that cannot be individually costed before separation.

### Core Concepts

#### The Split-Off Point

The split-off point is the specific stage in production where joint products become separately identifiable:

$$Joint\ Costs\ (pre\text{-}split\text{-}off) \rightarrow SPLIT\text{-}OFF\ POINT \rightarrow Separable\ Costs\ (post\text{-}split\text{-}off,\ per\ product)$$

Costs incurred before this point cannot be traced to any individual output — they are inherently joint and must be allocated using one of several accepted methods. Costs incurred after this point (further processing, packaging, finishing operations specific to one output) are directly traceable and require no allocation.

#### Joint Products vs. By-Products vs. Scrap

- **Joint Products**: Two or more outputs of significant, comparable relative sales value emerging from the same process — each is a primary output the process is run to produce (e.g., gasoline, diesel, and jet fuel from crude oil refining).
- **By-Products**: Outputs of relatively minor sales value compared to the main product(s), incidentally produced alongside the primary output rather than being a primary production objective (e.g., sawdust from lumber milling, whey from cheese production).
- **Scrap**: Residual material with minimal or negligible value, sometimes with a disposal cost rather than a recovery value — generally not allocated any joint cost at all, with proceeds (if any) typically credited against the main product's cost when sold.

$$Relative\ Sales\ Value\ Continuum: Joint\ Products \gg By\text{-}Products \gg Scrap$$

### Joint Cost Allocation Methods

#### Physical Measure Method

Allocates joint costs based on a physical quantity metric (weight, volume, units) common to all joint products at the split-off point:

$$Allocated\ Cost_i = Total\ Joint\ Cost \times \frac{Physical\ Quantity_i}{Total\ Physical\ Quantity}$$

This method is simple but can produce economically misleading results, since physical quantity has no necessary relationship to relative economic value — a process yielding equal weights of a high-value and low-value output would allocate identical joint cost to both, potentially making the low-value product appear unprofitable and the high-value product appear artificially profitable.

#### Sales Value at Split-Off Method

Allocates joint costs in proportion to each product's sales value at the split-off point (before any further processing), directly tying cost allocation to relative economic value:

$$Allocated\ Cost_i = Total\ Joint\ Cost \times \frac{Sales\ Value\ at\ Split\text{-}off_i}{\sum Sales\ Value\ at\ Split\text{-}off}$$

This method is generally preferred when a market price exists for each product at the split-off point, since it aligns cost allocation with relative revenue-generating capability.

#### Net Realizable Value (NRV) Method

Used when one or more joint products require further processing after split-off before they can be sold (no market price exists exactly at split-off), allocating joint costs based on each product's *estimated* sales value at split-off, calculated by working backward from final sales value minus separable further-processing costs:

$$Estimated\ NRV\ at\ Split\text{-}off_i = Final\ Sales\ Value_i - Separable\ Further\ Processing\ Costs_i$$



$$Allocated\ Joint\ Cost_i = Total\ Joint\ Cost \times \frac{Estimated\ NRV_i}{\sum Estimated\ NRV}$$

#### Constant Gross-Margin Percentage NRV Method

A more complex variant that forces every joint product to report the same overall gross margin percentage, working backward from total final sales value and total costs (joint plus separable) across all products to derive a single target gross margin, then allocating joint cost as the residual needed to achieve that uniform margin on each product.

### Allocation Process Flow

```mermaid
flowchart TD
    A[Joint Production Process Begins] --> B[Joint Costs Incurred - Shared, Not Traceable]
    B --> C[Split-Off Point Reached]
    C --> D[Product A Emerges]
    C --> E[Product B Emerges]
    C --> F[By-Product C Emerges]
    D --> G{Market Price at Split-Off Available?}
    E --> G
    G -- Yes --> H[Sales Value at Split-Off Method]
    G -- No, Further Processing Required --> I[Net Realizable Value Method]
    D --> J[Further Processing - Separable Costs]
    E --> K[Further Processing - Separable Costs]
    J --> L[Final Product A Cost = Allocated Joint Cost + Separable Cost]
    K --> M[Final Product B Cost = Allocated Joint Cost + Separable Cost]
    F --> N[By-Product Accounting Method Applied]
    N --> O[Proceeds Offset Against Main Product Cost, or Separately Recognized]
    H --> J
    H --> K
    I --> J
    I --> K
    L --> P[Inventory Valuation and COGS]
    M --> P
    O --> P
```

### Worked Example — Sales Value at Split-Off Method

**Scenario**: A refining process incurs $100,000 in joint costs to produce three outputs, all sellable at split-off with no further processing required.

| Product | Units Produced | Price/Unit at Split-Off | Sales Value at Split-Off |
| --- | --- | --- | --- |
| Product X | 2,000 | $30 | $60,000 |
| Product Y | 1,500 | $40 | $60,000 |
| Product Z | 3,000 | $10 | $30,000 |
| **Total** |  |  | **$150,000** |

$$Allocated\ Cost_X = \$100{,}000 \times \frac{\$60{,}000}{\$150{,}000} = \$40{,}000$$



$$Allocated\ Cost_Y = \$100{,}000 \times \frac{\$60{,}000}{\$150{,}000} = \$40{,}000$$



$$Allocated\ Cost_Z = \$100{,}000 \times \frac{\$30{,}000}{\$150{,}000} = \$20{,}000$$

**Verification**: $\$40{,}000 + \$40{,}000 + \$20{,}000 = \$100{,}000$ ✓

Note that Product X and Product Y receive identical joint cost allocation ($40,000 each) despite very different unit volumes (2,000 vs. 1,500 units) and different unit prices ($30 vs. $40), because their *total* sales value at split-off happens to be equal — illustrating that this method allocates based on aggregate economic value, not unit count or unit price alone.

### Worked Example — Net Realizable Value Method

**Scenario**: Same $100,000 joint cost, but now Product Z requires further processing (costing $8,000) before it can be sold at $15/unit (versus no market at split-off).

| Product | Units | Final Sales Value | Separable Costs | Estimated NRV at Split-Off |
| --- | --- | --- | --- | --- |
| Product X | 2,000 | $60,000 (sold at split-off) | $0 | $60,000 |
| Product Y | 1,500 | $60,000 (sold at split-off) | $0 | $60,000 |
| Product Z | 3,000 | 3,000 × $15 = $45,000 | $8,000 | $45,000 − $8,000 = $37,000 |
| **Total** |  |  |  | **$157,000** |

$$Allocated\ Cost_X = \$100{,}000 \times \frac{\$60{,}000}{\$157{,}000} = \$38{,}217$$



$$Allocated\ Cost_Y = \$100{,}000 \times \frac{\$60{,}000}{\$157{,}000} = \$38{,}217$$



$$Allocated\ Cost_Z = \$100{,}000 \times \frac{\$37{,}000}{\$157{,}000} = \$23{,}567$$

**Final total cost of Product Z** (allocated joint cost plus its own separable processing cost):

$$Total\ Cost_Z = \$23{,}567 + \$8{,}000 = \$31{,}567$$

This demonstrates why the NRV method is necessary whenever any joint product requires further processing before sale — the allocation must work backward from eventual sales value net of the *additional* costs required to get there, rather than using a split-off market price that doesn't exist for that product.

### By-Product Accounting Approaches

By-products, due to their relatively minor value, are typically accounted for using simpler methods than the full joint cost allocation methods above:

- **Net Realizable Value Offset Method** (most common): The estimated NRV of the by-product is subtracted from the main product's joint cost, effectively treating the by-product as a cost reduction rather than allocating it a share of joint cost directly.

$$Main\ Product\ Joint\ Cost_{net} = Total\ Joint\ Cost - NRV\ of\ By\text{-}Product$$

- **Other Income/Sales Method**: By-product proceeds are recognized as other income or additional revenue when sold, without reducing the main product's cost at all — simpler but less matching-consistent than the offset method.

**Example**: If the $100,000 joint cost scenario above also yielded a by-product with estimated NRV of $4,000, the NRV offset method would reduce the joint cost pool allocated to the main products to $96,000 before applying the sales-value or NRV allocation methods among Products X, Y, and Z.

### Relevance to Inventory Valuation and Decision-Making

Joint cost allocation directly determines the per-unit inventory value of each joint product, which flows into COGS upon sale and into any lower-of-cost-or-NRV assessment discussed elsewhere in this material. It's important to note that joint cost allocation is fundamentally a **financial reporting and inventory valuation exercise**, not a basis for operational decisions such as whether to sell a product at split-off or process it further — that decision should be made using only the incremental (separable) costs and incremental revenue from further processing, since the joint cost is a sunk cost by the time the split-off decision is evaluated:

$$Sell\ vs.\ Process\ Further\ Decision: \quad Compare\ (Incremental\ Revenue\ from\ Further\ Processing)\ vs.\ (Separable\ Processing\ Cost)\ ONLY$$

Joint cost allocation, regardless of method chosen, should never influence this decision, since the joint cost has already been incurred and is identical under either choice.

### Module Implementation by ERP System

- **SAP S/4HANA**: Joint production supported via co-product and by-product indicators on the BOM/routing, with joint cost apportionment structures (equivalence numbers or percentage-based split) configured at the production order or process order level within Product Cost Controlling; by-products typically modeled with negative quantities in the BOM, crediting the main product's cost.
- **Oracle Fusion Cloud SCM**: Co-product and by-product cost allocation supported within Cost Accounting/Manufacturing, using percentage-based or physical-measure allocation rules configured on the work definition.
- **Microsoft Dynamics 365 Supply Chain Management**: Co-product and by-product formulas within process manufacturing configuration, with allocation keys (percentage, physical quantity) defined per formula version.
- **Process industry-specific solutions**: Sales-value and NRV-based joint costing methods often require more detailed configuration or custom logic beyond default co-product percentage splits, particularly in industries (refining, chemicals) where split-off economics change frequently and require dynamic rather than fixed percentage allocation.

Specific configuration terminology (co-products, joint products, equivalence numbers), allocation method support, and by-product credit mechanics vary meaningfully by platform, release, and industry solution; validate against current vendor documentation for the specific version and process industry configuration in use.

### Common Pitfalls

- **Physical Measure Method Misapplied to Dissimilar-Value Products**: Using weight or volume allocation when products have significantly different market values, producing allocated costs that make a high-value product appear more profitable than it should and a low-value product appear to be a loss-maker.
- **Joint Cost Allocation Used for Sell-or-Process-Further Decisions**: Incorrectly incorporating allocated joint cost into the further-processing decision analysis, when only separable costs and incremental revenue are relevant to that decision.
- **By-Product Value Threshold Not Reviewed**: A by-product growing in relative value over time (due to market changes) without being reclassified as a joint product, understating its true cost allocation and distorting main product profitability.
- **Inconsistent Method Application Across Periods**: Switching between physical measure, sales value, and NRV methods without a documented policy rationale, complicating period-over-period profitability comparison for each joint product.
- **Fixed Allocation Percentages Not Updated**: Using static equivalence numbers or percentage splits configured at implementation time without periodic review, even as relative market prices between joint products shift materially over time.

### Related Topics

- Product Costing: Standard, Actual, and Average
- Overhead Allocation and Activity Based Costing
- Lower of Cost or Net Realizable Value and Inventory Reserves
- Process Manufacturing and Formula/Recipe Management
- Standard Cost Estimates and Roll-Up
- Make-vs-Buy Cost Comparison Analysis
- Profitability Analysis and Contribution Margin Reporting
- Production Variances: Price, Usage, Efficiency, Lot Size, and Mix