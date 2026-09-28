## Cost Allocation and the Overhead Distortion Problem


### Overview

Cost allocation is the process by which traditional cost accounting distributes indirect (overhead) costs across products, departments, or activities using a chosen allocation base. While necessary because overhead costs cannot be directly traced to individual units of output, the allocation process is inherently arbitrary — it substitutes a proxy measure (labor hours, machine hours, units produced) for a true causal relationship. As manufacturing environments have shifted toward higher overhead and greater product diversity, this arbitrariness has grown from a minor approximation into a significant source of distorted management information, a problem Throughput Accounting was explicitly developed to bypass.

### Key Points

- Overhead costs are, by definition, not directly traceable to a single unit or product — allocation is always an approximation, never a measurement
- The choice of allocation base materially changes reported product costs, even though the underlying economics haven't changed
- As overhead's share of total cost has grown, the consequences of allocation error have grown proportionally
- Activity-Based Costing (ABC) attempted to refine allocation accuracy but did not eliminate the fundamental problem of assigning shared, indivisible costs to individual products
- Throughput Accounting's response is not a better allocation method — it is to stop allocating fixed costs to units at all

### The Mechanics of Traditional Cost Allocation

Traditional cost accounting classifies costs into three categories for product costing purposes: direct material, direct labor, and manufacturing overhead. The first two are directly traceable to units of production. Overhead, by contrast, is a pooled cost that must be spread across output using an allocation formula:

$$\text{Predetermined Overhead Rate} = \frac{\text{Estimated Total Overhead Cost}}{\text{Estimated Total Allocation Base}}$$



$$\text{Overhead Applied to Product} = \text{Predetermined Overhead Rate} \times \text{Actual Allocation Base Consumed by Product}$$

Common allocation bases include direct labor hours, machine hours, direct labor cost, and units produced. The selection of the base is a judgment call, not a scientific derivation — and different reasonable choices produce different reported costs for the identical product.

### Why the Allocation Base Choice Distorts Cost

The allocation base implicitly assumes overhead cost is *caused by* consumption of that base. This assumption grows weaker as manufacturing becomes more automated and diverse, because most modern overhead (engineering support, quality assurance, equipment depreciation, facility costs, logistics coordination) is not actually driven proportionally by labor or machine hours — it's driven by product complexity, batch size, setup frequency, and engineering demands that have no simple linear relationship to any single volume-based measure.

#### Example: Same Data, Different Allocation Base, Different Cost

A factory has $200,000 in monthly overhead. It produces two products:

|  | Product X | Product Y |
| --- | --- | --- |
| Units Produced | 4,000 | 1,000 |
| Direct Labor Hours (total) | 2,000 | 2,000 |
| Machine Hours (total) | 1,000 | 4,000 |

**Allocation by direct labor hours** (total 4,000 hrs, rate = $50/hr):

- Product X: 2,000 hrs × $50 = $100,000 → $25.00/unit
- Product Y: 2,000 hrs × $50 = $100,000 → $100.00/unit

**Allocation by machine hours** (total 5,000 hrs, rate = $40/hr):

- Product X: 1,000 hrs × $40 = $40,000 → $10.00/unit
- Product Y: 4,000 hrs × $40 = $160,000 → $160.00/unit

The same $200,000 in actual overhead spending, applied to the same physical production, produces per-unit overhead costs for Product Y that differ by 60% ($100.00 vs $160.00) depending purely on which allocation base is selected. Neither number represents a directly *measured* cost — both are modeling choices, yet each would be treated as an objective "fact" in a standard cost report and could drive different pricing, discontinuation, or mix decisions.

### Growth of Overhead's Share of Total Cost

The distortion problem has intensified historically because overhead has grown from a minor share of total manufacturing cost to, in many industries, the dominant share, while direct labor has shrunk due to automation.

| Era | Approx. Direct Labor Share | Approx. Overhead Share |
| --- | --- | --- |
| Early 20th century | ~35–40% | ~10–15% |
| Late 20th century (automated) | ~10–15% | ~35–50%+ |

[Inference] These figures are commonly cited as illustrative directional trends in cost-accounting and Throughput Accounting literature discussing the shift toward capital-intensive, automated manufacturing; exact percentages vary significantly by industry, and no single universal dataset applies across all manufacturing sectors.

As this shift occurred, the traditional practice of allocating overhead using a shrinking base (direct labor hours) means the overhead rate itself becomes enormous and highly sensitive to small changes in labor consumption — a small product that happens to use slightly more labor time can absorb a disproportionate share of overhead that has nothing to do with that product's actual demands on the business.

### Batch-Size and Complexity Distortion

A related distortion arises because many overhead costs are driven by the *number of batches or setups*, not by volume at all. A traditional volume-based allocation spreads these costs evenly per unit, systematically undercosting low-volume, high-variety products (which require proportionally more setups per unit produced) and overcosting high-volume, standardized products.

#### Example: Setup-Driven Overhead Undercosted by Volume Allocation

|  | Product Low-Volume | Product High-Volume |
| --- | --- | --- |
| Units per Batch | 50 | 2,000 |
| Setups Required (for 10,000 units total) | 200 | 5 |
| Setup Cost per Batch | $500 | $500 |
| True Setup Cost (Total) | $100,000 | $2,500 |

If setup cost is instead allocated by unit volume rather than by number of setups, Product Low-Volume — which actually drives $100,000 in setup activity — would be assigned a tiny fraction of that cost, while Product High-Volume would be overcosted for setup activity it barely uses. This is precisely the distortion that motivated the development of Activity-Based Costing.

### Activity-Based Costing: A Partial Refinement, Not a Solution

Activity-Based Costing (ABC), developed in the 1980s, attempted to address allocation distortion by identifying multiple "cost pools" tied to specific activities (setups, inspections, material handling, engineering changes) and allocating each pool using a cost driver more causally related to that activity, rather than a single, plant-wide volume base.

ABC represented a genuine improvement in allocation accuracy for many operations. However, from the Throughput Accounting perspective, ABC does not resolve the underlying conceptual problem — it only refines it:

- ABC still allocates costs that are fundamentally *fixed and indivisible* (a portion of an engineer's monthly salary, a share of facility depreciation) down to the level of individual units, implying a false precision and a false sense that these costs vary with production decisions
- ABC is significantly more expensive and time-consuming to implement and maintain, requiring detailed activity tracking across the organization
- Even a "more accurate" allocation is still an allocation — it answers "how should we divide this shared cost?" rather than the question Throughput Accounting considers decision-relevant: "does this decision change our actual total cash spending?"

### The Throughput Accounting Response

Throughput Accounting resolves the overhead distortion problem not by improving the allocation method, but by declining to allocate fixed costs to units at all. Operating Expense (all costs other than Totally Variable Cost, including all overhead, whether "fixed" or not by traditional classification) is treated as a single period cost, deducted once from total system Throughput:

$$\text{Net Profit} = T - OE$$

Under this model, a unit's cost for decision-making purposes is only its Totally Variable Cost (essentially raw materials and other costs that scale directly and immediately with each additional unit). No allocation base, no cost pool, and no activity driver is required, because no attempt is made to assign a share of indivisible overhead to an individual unit or product. This sidesteps the entire allocation distortion problem rather than attempting to solve it with progressively more sophisticated (and expensive) allocation schemes.

### Diagram: Two Approaches to the Same Overhead Problem

```mermaid
flowchart TD
    OH[Shared Overhead Pool] --> Q{How to handle
    for decision-making?}

    Q --> TRAD[Traditional Approach]
    TRAD --> BASE["Choose an allocation base
    (labor hrs, machine hrs, ABC drivers)"]
    BASE --> ALLOC["Allocate overhead
    per unit"]
    ALLOC --> DIST["Per-unit 'full cost'
    varies with allocation choice"]

    Q --> TA[Throughput Accounting Approach]
    TA --> NOALLOC["Do not allocate
    to units"]
    NOALLOC --> PERIOD["Treat as single
    period Operating Expense"]
    PERIOD --> CLEAR["Deducted once from
    total system Throughput"]
```

### Practical Consequence for Decision-Making

| Question | Traditional Allocation Approach | Throughput Accounting Approach |
| --- | --- | --- |
| "What does this product cost?" | Full cost = TVC + allocated overhead (varies by base) | Totally Variable Cost only (objective, unambiguous) |
| "Should we accept this special order?" | Compare price to full allocated cost | Compare price to TVC; any excess is Throughput gained |
| "Which allocation method is correct?" | Ongoing methodological debate (volume-based vs. ABC) | Not applicable — no allocation performed |
| "Does producing more reduce our per-unit cost?" | Yes, mechanically, regardless of real cash spending | No — TVC per unit is constant regardless of volume |

**Related Topics**

- Limitations of Absorption Costing for Decision Making
- Activity-Based Costing (ABC) — Methodology and Critique
- Totally Variable Cost (TVC) as the Basis for Decision-Making
- Throughput, Inventory, and Operating Expense (T, I, OE) — Core Definitions
- The History and Original Purpose of Cost Accounting