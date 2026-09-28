## Core principles of Activity Based Costing

### Overview

Activity Based Costing (ABC) is a cost accounting methodology that assigns overhead and indirect costs to products, services, or customers based on the activities they actually consume, rather than allocating costs using arbitrary volume-based measures such as direct labor hours or machine hours. ABC was developed by Robert Kaplan and Robin Cooper in the late 1980s as a response to the distortions created by traditional absorption costing in increasingly automated, overhead-heavy manufacturing environments.

The central premise of ABC is that **activities consume resources, and products consume activities**. Cost is therefore traced through a two-stage process: resources are assigned to activities via resource cost drivers, and activities are assigned to cost objects (products, services, customers) via activity cost drivers.

### Core Principles

**1. Activities, not products, consume resources**

Traditional costing assumes products directly consume overhead in proportion to volume. ABC rejects this assumption. Instead, it holds that overhead resources (utilities, indirect labor, equipment depreciation, quality inspection) are consumed by discrete activities — setting up a machine, processing a purchase order, inspecting a batch — and products only consume cost indirectly, by requiring those activities to be performed.

**2. Cost hierarchy classification**

ABC classifies activities into four levels, a framework introduced by Cooper (1990):

- **Unit-level activities**: performed each time a unit is produced (e.g., direct material insertion, per-unit machining). Cost varies with production volume.
- **Batch-level activities**: performed each time a batch is processed (e.g., machine setup, batch inspection, purchase order processing). Cost varies with number of batches, not units.
- **Product-level (product-sustaining) activities**: performed to support a specific product line regardless of units or batches produced (e.g., engineering change orders, product specification maintenance).
- **Facility-level (facility-sustaining) activities**: support the general manufacturing or organizational process and cannot be meaningfully traced to any specific product (e.g., plant management, building depreciation, security).

This hierarchy is significant because it explains why traditional volume-based allocation systematically **overcosts high-volume products and undercosts low-volume, high-complexity products** — batch- and product-level costs get smeared across units as if they were unit-level costs.

**3. Cost drivers link activities to cost objects**

A **cost driver** is a factor that causes a change in the cost of an activity. ABC distinguishes:

- **Resource cost drivers**: allocate resource costs to activity cost pools (e.g., percentage of floor space, headcount, or time spent by a resource on an activity).
- **Activity cost drivers**: allocate activity cost pool costs to cost objects, and are further divided into:
  - *Transaction drivers*: count of times an activity occurs (e.g., number of setups). Simplest, least accurate.
  - *Duration drivers*: time required to perform an activity (e.g., setup hours). More accurate, more costly to measure.
  - *Intensity drivers*: direct charging of resources actually used for a specific activity instance. Most accurate, most costly to implement.

**4. Two-stage allocation process**

$$\text{Cost of Activity Pool} = \sum_{i=1}^{n} \text{Resource Cost}_i \times \text{Resource Driver Rate}_i$$



$$\text{Cost Assigned to Object} = \text{Activity Driver Rate} \times \text{Activity Driver Quantity Consumed by Object}$$

Where:

$$\text{Activity Driver Rate} = \frac{\text{Total Cost in Activity Pool}}{\text{Total Activity Driver Volume}}$$

**5. Causal (not arbitrary) cost assignment**

ABC's defining philosophical claim is that cost assignment should reflect **cause-and-effect relationships** between activities and cost consumption, in contrast to traditional costing's reliance on a single volume-based allocation base (typically direct labor hours) applied to a plant-wide or departmental overhead pool.

**6. Non-value-added activity visibility**

Because ABC decomposes overhead into discrete, named activities, it exposes activities that do not add customer value (e.g., excess material handling, rework, inspection) — data that volume-based systems obscure inside a single overhead rate. This makes ABC a natural feeder system for process improvement initiatives, including [Inference] frameworks that emphasize activity/process visibility such as Lean and the Theory of Constraints, though ABC's static per-unit cost logic diverges sharply from TOC's dynamic constraint-based view, addressed in the comparative chapter.

### Worked Example

A furniture manufacturer has two products: **Standard Chair** (50,000 units/year, produced in 100 large batches) and **Custom Chair** (2,000 units/year, produced in 200 small batches).

Total annual **Setup Activity Cost Pool** = $300,000 (batch-level activity).

Traditional costing (direct labor hours, 1 hour/unit for both products):

- Standard Chair: 50,000 hours → allocation rate = $300,000 / 52,000 hours ≈ $5.77/hour → $5.77 setup cost per unit
- Custom Chair: 2,000 hours → same $5.77/hour → $5.77 setup cost per unit

ABC costing (activity driver = number of setups, 300 total setups):

- Activity Driver Rate = $300,000 / 300 setups = $1,000 per setup
- Standard Chair: 100 setups × $1,000 = $100,000 → $100,000 / 50,000 units = **$2.00 per unit**
- Custom Chair: 200 setups × $1,000 = $200,000 → $200,000 / 2,000 units = **$100.00 per unit**

**Key Point**: Traditional costing understated the Custom Chair's true setup burden by a factor of over 17x, because it ignored that batch-level costs scale with batch count, not unit volume. This is the canonical demonstration of **cost distortion** that motivated ABC's development.

### ABC Cost Flow Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="sans-serif">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">ABC Two-Stage Cost Assignment (svg_diagram)</text>
<rect x="40" y="70" width="180" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="130" y="100" text-anchor="middle" font-size="13" fill="#1e3a8a">Indirect Labor</text>
<rect x="40" y="140" width="180" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="130" y="170" text-anchor="middle" font-size="13" fill="#1e3a8a">Utilities</text>
<rect x="40" y="210" width="180" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="130" y="240" text-anchor="middle" font-size="13" fill="#1e3a8a">Equipment Depreciation</text>

<text x="260" y="160" text-anchor="middle" font-size="12" fill="`#374151`">Resource</text>

<text x="260" y="176" text-anchor="middle" font-size="12" fill="`#374151`">Cost Drivers</text>

<line x1="220" y1="95" x2="340" y2="150" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<line x1="220" y1="165" x2="340" y2="165" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<line x1="220" y1="235" x2="340" y2="180" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<rect x="340" y="80" width="200" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="440" y="110" text-anchor="middle" font-size="13" fill="#78350f">Setup Activity Pool</text>
<rect x="340" y="150" width="200" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="440" y="180" text-anchor="middle" font-size="13" fill="#78350f">Inspection Activity Pool</text>
<rect x="340" y="220" width="200" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="440" y="250" text-anchor="middle" font-size="13" fill="#78350f">Order Processing Pool</text>

<text x="620" y="140" text-anchor="middle" font-size="12" fill="`#374151`">Activity</text>

<text x="620" y="156" text-anchor="middle" font-size="12" fill="`#374151`">Cost Drivers</text>

<line x1="540" y1="105" x2="700" y2="170" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<line x1="540" y1="175" x2="700" y2="200" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<line x1="540" y1="245" x2="700" y2="230" stroke="`#6b7280`" stroke-width="1.5" marker-end="url(#arrow)" />

<rect x="700" y="150" width="160" height="60" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="780" y="175" text-anchor="middle" font-size="13" fill="#14532d">Standard Chair</text>
<text x="780" y="195" text-anchor="middle" font-size="11" fill="#14532d">(Cost Object)</text>
<rect x="700" y="230" width="160" height="60" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="780" y="255" text-anchor="middle" font-size="13" fill="#14532d">Custom Chair</text>
<text x="780" y="275" text-anchor="middle" font-size="11" fill="#14532d">(Cost Object)</text>
<line x1="540" y1="110" x2="700" y2="260" stroke="#6b7280" stroke-width="1" />
<line x1="540" y1="245" x2="700" y2="180" stroke="#6b7280" stroke-width="1" />

<text x="450" y="340" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a1a1a`">Stage 1: Resources → Activities</text>

<text x="450" y="360" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a1a1a`">Stage 2: Activities → Cost Objects</text>

<rect x="150" y="390" width="600" height="70" rx="6" fill="#f3f4f6" stroke="#9ca3af" stroke-width="1" />
<text x="450" y="415" text-anchor="middle" font-size="12" fill="#374151">Cost Hierarchy: Unit-level → Batch-level → Product-level → Facility-level</text>
<text x="450" y="435" text-anchor="middle" font-size="11" fill="#6b7280">Each level uses a distinct driver type; facility-level costs remain unallocated or use arbitrary bases</text>
</svg>

### ABC Implementation Process Flow

```mermaid
flowchart TD
    A[Identify major activities performed] --> B[Assign resource costs to activities via resource drivers]
    B --> C[Group activities into cost pools by cost hierarchy level]
    C --> D{Determine activity cost driver for each pool}
    D --> E[Compute activity driver rate: pool cost / driver volume]
    E --> F[Measure driver consumption per cost object]
    F --> G[Assign activity costs to cost objects]
    G --> H[Aggregate direct costs + assigned activity costs = product/service cost]
    H --> I[Compare to traditional volume-based allocation]
    I --> J[Identify cost distortion and cross-subsidization]
```

### Comparison: ABC vs Traditional Volume-Based Costing

| Dimension | Traditional Costing | Activity Based Costing |
| --- | --- | --- |
| Allocation base | Single volume measure (labor/machine hours) | Multiple activity-specific drivers |
| Cost pools | Usually one plant-wide or few departmental pools | Many activity-defined pools |
| Accuracy for diverse product mix | Low — distorts low-volume, high-complexity products | High — traces cost to actual consumption |
| Implementation cost | Low | Higher (data collection, driver measurement) |
| Visibility into non-value-added work | Minimal | High |
| Best suited for | Homogeneous product lines, low overhead ratio | Diverse product mix, high overhead ratio |

### Limitations

- **Implementation cost and complexity**: identifying activities, measuring drivers, and maintaining the model requires significant data collection effort, which [Inference] often leads organizations to adopt simplified variants such as Time-Driven ABC (Kaplan & Anderson, 2004) to reduce maintenance burden.
- **Arbitrary allocation still occurs at facility-sustaining level**: costs that cannot be causally traced to any activity (e.g., CEO salary, general plant security) still require an allocation convention, reintroducing a degree of arbitrariness ABC otherwise seeks to eliminate.
- **Static, historical cost focus**: ABC calculates average unit costs based on historical resource consumption; it does not model system throughput, capacity constraints, or short-term decision relevance — a limitation directly contrasted with Throughput Accounting's constraint-focused approach in the comparative analysis for this chapter.
- **Behavioral risk**: because ABC produces precise-looking per-unit costs, organizations may over-rely on these figures for pricing or product-mix decisions without accounting for fixed-cost behavior and capacity constraints; actual decision impact varies by organizational context and is not guaranteed by the methodology itself.

**Next Steps**

- Time-Driven Activity Based Costing (TDABC) as a simplified alternative
- Cost hierarchy and its role in avoiding volume-based cost distortion
- Activity cost drivers: transaction, duration, and intensity drivers compared
- Contrast with Throughput Accounting's treatment of fixed operating expense
- Product-mix decision-making under ABC versus under the Theory of Constraints