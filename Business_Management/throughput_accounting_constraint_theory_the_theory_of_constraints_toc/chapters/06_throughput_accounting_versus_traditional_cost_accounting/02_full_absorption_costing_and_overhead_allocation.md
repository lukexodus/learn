## Full Absorption Costing and Overhead Allocation

### Definition

Full absorption costing (also called "full costing" or "absorption costing") is an accounting method that assigns all manufacturing costs — direct materials, direct labor, variable manufacturing overhead, and fixed manufacturing overhead — to individual units of production. Every unit "absorbs" a portion of fixed overhead, regardless of how that unit was actually produced or sold. This is the costing method required by Generally Accepted Accounting Principles (GAAP) and International Financial Reporting Standards (IFRS) for external financial reporting and inventory valuation.

### Core Components

Under full absorption costing, unit product cost is built from four elements:

$$\text{Unit Cost} = \text{Direct Materials} + \text{Direct Labor} + \text{Variable Overhead} + \text{Allocated Fixed Overhead}$$

**Direct Materials** — raw materials traceable directly to a unit (e.g., steel in a machined part).

**Direct Labor** — labor hours directly tied to producing the unit.

**Variable Manufacturing Overhead** — indirect costs that fluctuate with production volume (e.g., machine power, indirect supplies).

**Fixed Manufacturing Overhead (Allocated)** — indirect costs that do not change with volume (e.g., factory rent, equipment depreciation, supervisor salaries), spread across units using an allocation base.

### The Overhead Allocation Process

Fixed overhead cannot be traced directly to a unit, so it must be *allocated* using a predetermined overhead rate (POHR):

$$\text{POHR} = \frac{\text{Estimated Total Fixed Manufacturing Overhead}}{\text{Estimated Total Allocation Base}}$$

The allocation base is typically direct labor hours, machine hours, or direct labor cost. This rate is calculated in advance (usually annually) and applied to actual production throughout the period.

**Example:**

A factory budgets $500,000 in fixed manufacturing overhead for the year and expects 100,000 machine hours.

$$\text{POHR} = \frac{\$500{,}000}{100{,}000 \text{ machine hours}} = \$5 \text{ per machine hour}$$

If Product A requires 2 machine hours per unit, it absorbs $2 \times \$5 = \$10$ of fixed overhead per unit, added on top of its direct materials, direct labor, and variable overhead.

### Worked Example — Full Unit Cost Build-Up

| Cost Component | Amount per Unit |
| --- | --- |
| Direct Materials | $25.00 |
| Direct Labor | $15.00 |
| Variable Overhead | $5.00 |
| Allocated Fixed Overhead (2 MH × $5) | $10.00 |
| **Total Absorption Cost per Unit** | **$55.00** |

This $55.00 figure becomes the inventory value on the balance sheet for every unsold unit, and the Cost of Goods Sold (COGS) figure on the income statement for every unit sold.

### Multi-Stage Allocation: Cost Pools and Cost Drivers

In more complex environments, overhead is grouped into **cost pools** (e.g., machining, quality inspection, material handling) and allocated using different **cost drivers** for each pool — this is the foundation of Activity-Based Costing (ABC), a refinement of traditional absorption costing.

```mermaid
flowchart LR
    A[Fixed Overhead Costs] --> B{Allocation Base}
    B -->|Machine Hours| C[Cost Pool: Machining]
    B -->|Labor Hours| D[Cost Pool: Assembly]
    B -->|Inspections| E[Cost Pool: Quality Control]
    C --> F[Unit Product Cost]
    D --> F
    E --> F
    F --> G[Inventory Valuation / COGS]
```

Traditional single-rate absorption (as in the worked example above) uses one plant-wide POHR; ABC uses multiple pool-specific rates for more granular accuracy but adds administrative overhead.

### Fixed Overhead Absorption and Production Volume

A defining — and, from a Theory of Constraints (TOC) perspective, problematic — feature of absorption costing is that **unit cost varies inversely with production volume**. Because fixed overhead is spread across however many units are produced, producing more units "absorbs" more total overhead and lowers the per-unit fixed cost component, even though nothing about the actual cash outlay for rent or depreciation has changed.

**Example:**

Using the $500,000 fixed overhead pool above, but now varying production volume:

| Units Produced | Fixed OH per Unit |
| --- | --- |
| 50,000 | $10.00 |
| 100,000 | $5.00 |
| 200,000 | $2.50 |

This mechanical relationship creates a reported profit effect: producing more units than are sold defers a portion of fixed overhead into ending inventory (as an asset on the balance sheet) rather than expensing it in the current period through COGS. Net income under absorption costing can therefore increase simply because inventory was built up, independent of any change in sales or market demand. [Inference: the magnitude of this effect is company- and period-specific, and depends on how much production exceeds sales volume in a given reporting period.]

### Diagram — Absorption Costing Income Effect

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="Helvetica, Arial, sans-serif">
<title>Absorption Costing: Production vs. Sales Effect on Reported Income (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="25" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Fixed Overhead Deferred into Inventory (svg_diagram)</text>

<line x1="80" y1="250" x2="580" y2="250" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="250" x2="80" y2="60" stroke="#333" stroke-width="1.5" />
<text x="330" y="280" font-size="12" text-anchor="middle" fill="#333">Units Produced (exceeds Units Sold)</text>
<text x="30" y="155" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 30 155)">Reported Net Income</text>

<rect x="140" y="150" width="70" height="100" fill="#6699cc" />
<text x="175" y="270" font-size="11" text-anchor="middle" fill="#333">Units = Units</text>
<text x="175" y="140" font-size="11" text-anchor="middle" fill="#333">Sold</text>
<rect x="280" y="110" width="70" height="140" fill="#3366aa" />
<text x="315" y="270" font-size="11" text-anchor="middle" fill="#333">Produced &gt;</text>
<text x="315" y="283" font-size="11" text-anchor="middle" fill="#333">Sold</text>
<text x="315" y="100" font-size="11" text-anchor="middle" fill="#333">Higher Income</text>
<rect x="420" y="170" width="70" height="80" fill="#99bbdd" />
<text x="455" y="270" font-size="11" text-anchor="middle" fill="#333">Produced &lt;</text>
<text x="455" y="283" font-size="11" text-anchor="middle" fill="#333">Sold</text>
<text x="455" y="160" font-size="11" text-anchor="middle" fill="#333">Lower Income</text>

<text x="320" y="30" font-size="10" text-anchor="middle" fill="#666" />

</svg>

### Absorption Costing vs. Variable (Direct) Costing

| Aspect | Full Absorption Costing | Variable Costing |
| --- | --- | --- |
| Fixed manufacturing overhead | Allocated to units (product cost) | Expensed in full as period cost |
| Required for external reporting (GAAP/IFRS) | Yes | No |
| Effect of overproduction on net income | Increases reported income | No effect from overproduction alone |
| Use in internal decision-making | Limited — can distort marginal decisions | Better aligned to short-term decisions |
| Alignment with Throughput Accounting | Conflicting | Closer (though still distinct) |

### Why This Matters for Throughput Accounting and TOC

The Theory of Constraints treats full absorption costing as a source of systematically misleading signals for operational decision-making, for several interrelated reasons:

**Overhead allocation creates false unit "profitability."** Because fixed costs are spread across units via an arbitrary allocation base (machine hours, labor hours), two products can show different "full costs" and different reported margins even though neither consumes fundamentally different scarce capacity. This can lead managers to deprioritize or drop products that are actually strong contributors to the system's overall Throughput (defined in Throughput Accounting as Sales Revenue minus Totally Variable Cost).

**It rewards overproduction.** As shown above, producing more units than can be sold defers fixed cost into inventory and inflates reported income — creating a perverse local incentive to build excess Work-In-Process (WIP) and finished-goods inventory even when it does not help the system's constraint (bottleneck) or increase actual cash-generating sales.

**It obscures the constraint.** Absorption costing allocates overhead uniformly (or by a generic driver) rather than by scarce capacity at the constraint. A product that consumes a large amount of time on the bottleneck resource may appear cheap under standard allocation if it requires little labor or machine time elsewhere, masking its true drag on system throughput.

**Throughput Accounting's alternative.** Instead of allocating fixed overhead into unit costs, Throughput Accounting treats virtually all operating expense (labor, overhead, depreciation) as a lump-sum period cost — Operating Expense ($OE$) — and evaluates products by:

$$T = \text{Sales Price} - \text{Totally Variable Cost}$$

and, critically, by Throughput *per unit of constraint time* ($T/CU$), which correctly identifies which products best exploit the bottleneck, something full absorption costing structurally cannot do because it never isolates the constraint as a distinct variable in the cost model.

### Common Pitfalls

- Treating "fully absorbed cost" as equivalent to the true economic cost of producing one more unit; it is not — allocated fixed overhead does not change with a single incremental unit.
- Using absorption-costed product margins to make short-term pricing, product-mix, or capacity decisions, when these costs contain arbitrary allocations that vary with the chosen allocation base and budgeted volume.
- Assuming increased reported profit under absorption costing after a production increase reflects genuine value creation, when it may simply reflect inventory buildup. [Inference: whether this materially misleads a specific decision depends on the size of the inventory swing relative to total reported income.]

### Related Topics

- Throughput Accounting core metrics: Throughput ($T$), Investment/Inventory ($I$), Operating Expense ($OE$)
- Variable (direct) costing and contribution margin analysis
- Activity-Based Costing (ABC) as a refinement of overhead allocation
- The Theory of Constraints Five Focusing Steps
- Throughput per constraint unit ($T/CU$) and product-mix optimization under a bottleneck
- Cost-Volume-Profit (CVP) analysis versus Throughput-Volume-Profit thinking
- Inventory valuation distortions and their effect on financial statement comparability