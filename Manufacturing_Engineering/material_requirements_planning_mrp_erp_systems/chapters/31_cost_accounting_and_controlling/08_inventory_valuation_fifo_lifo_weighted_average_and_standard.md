## Inventory Valuation: FIFO, LIFO, Weighted Average, and Standard


### Overview

Inventory valuation methods determine the monetary value assigned to inventory on the balance sheet and the cost of goods sold on the income statement when units are consumed or sold. FIFO, LIFO, Weighted Average, and Standard represent the four principal costing flow assumptions available in ERP systems, each producing materially different financial results from identical physical inventory movements, particularly during periods of price volatility. The chosen method directly affects reported gross margin, tax liability, and the inventory values that MRP-driven costing and variance calculations build upon.

### Core Concepts

#### FIFO (First-In, First-Out)

Assumes the oldest inventory units (by receipt date) are consumed or sold first, so cost of goods sold reflects older, potentially lower costs while ending inventory reflects the most recent, potentially higher costs:

$$COGS_{FIFO} = \sum(Units\ Sold \times Cost\ of\ Oldest\ Available\ Layers,\ in\ order)$$



$$Ending\ Inventory_{FIFO} = \sum(Remaining\ Units \times Cost\ of\ Most\ Recent\ Layers)$$

FIFO is permitted under both US GAAP and IFRS, and is the only layer-based method allowed under IFRS.

#### LIFO (Last-In, First-Out)

Assumes the most recently received inventory units are consumed or sold first, so COGS reflects recent (often higher, in inflationary environments) costs while ending inventory reflects older, potentially lower costs:

$$COGS_{LIFO} = \sum(Units\ Sold \times Cost\ of\ Most\ Recent\ Layers,\ in\ reverse\ order)$$



$$Ending\ Inventory_{LIFO} = \sum(Remaining\ Units \times Cost\ of\ Oldest\ Layers)$$

LIFO is permitted under US GAAP but **prohibited under IFRS**, making it operationally relevant primarily for US-domestic tax and GAAP reporting purposes, often requiring a parallel FIFO valuation layer for any IFRS reporting obligation, as previously discussed in financial statement framework comparisons.

#### Weighted Average Cost

Blends the cost of all units available during the period (or continuously, in a moving average variant) into a single average cost per unit, applied uniformly to both COGS and ending inventory:

$$Weighted\ Average\ Cost = \frac{Total\ Cost\ of\ Goods\ Available\ for\ Sale}{Total\ Units\ Available\ for\ Sale}$$

Two implementation variants exist:

- **Periodic Weighted Average**: Recalculated once at period-end using all receipts and beginning inventory for the period as a whole.
- **Moving (Perpetual) Weighted Average**: Recalculated after every individual receipt transaction throughout the period, as detailed in the product costing methodology comparison.

#### Standard Cost

Uses a fixed, predetermined cost per unit set in advance, with all transactions valued at this constant rate throughout the period regardless of actual purchase or production cost — differences between actual and standard are isolated as variances rather than affecting the inventory valuation directly, as detailed extensively in standard costing and variance analysis topics elsewhere in this material.

### Comparative Financial Impact

```mermaid
flowchart TD
    A[Same Physical Inventory Movements] --> B{Valuation Method Applied}
    B -- FIFO --> C[COGS = Oldest Costs]
    B -- LIFO --> D[COGS = Newest Costs]
    B -- Weighted Average --> E[COGS = Blended Costs]
    B -- Standard --> F[COGS = Fixed Predetermined Cost]
    C --> G{Rising Price Environment}
    D --> G
    E --> G
    F --> G
    G -- FIFO --> H[Lower COGS, Higher Ending Inventory, Higher Reported Profit]
    G -- LIFO --> I[Higher COGS, Lower Ending Inventory, Lower Reported Profit]
    G -- Weighted Average --> J[Moderate COGS, Smoothed Between FIFO and LIFO]
    G -- Standard --> K[COGS Fixed; Variance Isolated Separately from Inventory Value]
```

### Worked Example — Side-by-Side Comparison

**Scenario**: A company has the following inventory activity for a single item during the period:

- Beginning inventory: 100 units @ $10.00 = $1,000
- Receipt 1: 200 units @ $11.00 = $2,200
- Receipt 2: 150 units @ $12.50 = $1,875
- Total available: 450 units, $5,075 total cost
- Units sold during period: 350 units (100 units remain in ending inventory)

**FIFO Calculation:**

COGS draws from oldest layers first: 100 units @ $10.00 + 200 units @ $11.00 + 50 units @ $12.50

$$COGS_{FIFO} = \$1{,}000 + \$2{,}200 + \$625 = \$3{,}825$$



$$Ending\ Inventory_{FIFO} = 100\ units \times \$12.50 = \$1{,}250$$

**LIFO Calculation:**

COGS draws from newest layers first: 150 units @ $12.50 + 200 units @ $11.00

$$COGS_{LIFO} = \$1{,}875 + \$2{,}200 = \$4{,}075$$



$$Ending\ Inventory_{LIFO} = 100\ units \times \$10.00 = \$1{,}000$$

**Weighted Average Calculation:**

$$Weighted\ Average\ Cost = \frac{\$5{,}075}{450} = \$11.2778/unit$$



$$COGS_{Weighted\ Avg} = 350 \times \$11.2778 = \$3{,}947.22$$



$$Ending\ Inventory_{Weighted\ Avg} = 100 \times \$11.2778 = \$1{,}127.78$$

**Standard Cost Calculation** (assuming standard cost was set at $11.00/unit):

$$COGS_{Standard} = 350 \times \$11.00 = \$3{,}850$$



$$Ending\ Inventory_{Standard} = 100 \times \$11.00 = \$1{,}100$$



$$Total\ Variance\ (vs.\ actual\ weighted\ cost) = \$5{,}075 - (450 \times \$11.00) = \$5{,}075 - \$4{,}950 = \$125\ (unfavorable,\ isolated\ separately)$$

**Summary comparison**:

| Method | COGS | Ending Inventory | Gross Profit Impact (rising prices) |
| --- | --- | --- | --- |
| FIFO | $3,825.00 | $1,250.00 | Highest reported profit |
| Weighted Average | $3,947.22 | $1,127.78 | Middle ground |
| Standard | $3,850.00 | $1,100.00 | Depends on standard vs. actual proximity |
| LIFO | $4,075.00 | $1,000.00 | Lowest reported profit |

Note that all four methods sum consistently: COGS + Ending Inventory should reconcile to total cost of goods available for sale under FIFO, LIFO, and Weighted Average ($3,825 + $1,250 = $5,075; $4,075 + $1,000 = $5,075; $3,947.22 + $1,127.78 = $5,075.00), while Standard Cost's $3,850 + $1,100 = $4,950 total leaves the $125 variance to be separately accounted for, since standard costing does not force the two figures to reconcile to actual total cost available.

### Tax and Reporting Implications

In a period of rising prices (the typical scenario used for illustration, though the relationships reverse in a falling-price environment):

$$LIFO \rightarrow Higher\ COGS \rightarrow Lower\ Taxable\ Income \rightarrow Lower\ Tax\ Liability\ (in\ jurisdictions\ permitting\ LIFO)$$



$$FIFO \rightarrow Lower\ COGS \rightarrow Higher\ Taxable\ Income \rightarrow Higher\ Tax\ Liability$$

This tax-minimization incentive is a primary reason US companies historically adopted LIFO despite its prohibition under IFRS, creating the dual-valuation burden discussed in the IFRS/US GAAP comparison for any organization with both US tax/GAAP obligations and IFRS reporting requirements. [Inference: whether LIFO actually produces a lower tax liability depends on sustained rising-price conditions over time; in a falling-price or highly volatile environment, the relationship can reverse or become inconsistent period to period.]

### LIFO Conformity Rule (US-Specific)

A distinctive US tax regulation requirement: if a company uses LIFO for federal income tax purposes, it must also use LIFO for external financial reporting (the "LIFO conformity rule") — a company cannot report higher FIFO-based profits to shareholders while claiming lower LIFO-based profits to tax authorities. This regulatory constraint is part of why the LIFO reserve disclosure (the difference between FIFO and LIFO valuation) becomes financially significant, allowing analysts to compare LIFO-reporting companies against FIFO-reporting peers on a consistent basis.

### Method Selection Considerations for ERP Configuration

- **FIFO**: Appropriate for perishable goods, industries with genuine physical FIFO flow (food, pharmaceuticals with expiration dates), and any organization requiring IFRS compliance.
- **LIFO**: Relevant primarily for US-domestic tax optimization in inflationary environments; requires acceptance of the administrative burden of the conformity rule and potential dual-valuation maintenance for non-US reporting.
- **Weighted Average**: Suited to commodity-like inventory where individual unit cost identification isn't meaningful or achievable (bulk chemicals, fungible raw materials), and where administrative simplicity is prioritized over the analytical precision of layer-based methods.
- **Standard Cost**: Preferred in manufacturing environments prioritizing budgetary control, variance analysis, and cost predictability, as detailed extensively in the standard costing methodology topics — the tradeoff being that reported inventory value diverges from actual cost until reconciled through variance analysis or actual costing.

### Module Implementation by ERP System

- **SAP S/4HANA**: Price control field on the material master (`S` for standard, `V` for moving average) determines the base valuation approach; FIFO/LIFO valuation available as period-end valuation runs for specific reporting/tax requirements (particularly relevant for US LIFO reporting) rather than the primary transactional valuation method, which is typically standard or moving average.
- **Oracle Fusion Cloud SCM**: Cost method configured per cost organization/cost book (Standard, Average, FIFO, LIFO), with the ability to maintain multiple cost books using different methods in parallel for the same physical inventory.
- **Microsoft Dynamics 365 Supply Chain Management**: Item model group configuration directly supports FIFO, LIFO, Weighted Average, and Standard Cost as selectable inventory valuation methods per item.
- **NetSuite**: Item-level costing method selection among FIFO, Average Cost, LIFO (where applicable), and Standard Cost, with standard cost variance reporting available for items using that method.

Exact configuration field names, parallel valuation layer support, and which methods are available as primary transactional valuation versus period-end reporting overlays vary meaningfully by platform and release; validate against current vendor documentation for the specific version and localization deployed, particularly given LIFO's jurisdiction-specific permissibility.

### Common Pitfalls

- **LIFO Layer Liquidation Risk**: If inventory quantities decline below prior years' LIFO layers, older (often much lower) historical costs flow into COGS, producing an unusual and sometimes materially distortive one-time profit spike — a known risk requiring careful monitoring in LIFO environments with declining inventory levels.
- **Inconsistent Method Application Across Related Entities**: Using different valuation methods across subsidiaries or divisions without a clear consolidation reconciliation process, complicating group-level margin analysis.
- **Standard Cost Variance Ignored as a "Rounding" Issue**: Treating the reconciling variance between standard cost and actual weighted cost as immaterial without periodic review, potentially masking systematic cost trends.
- **Method Change Without Proper Disclosure**: Switching valuation methods without the required accounting policy change disclosure and, in many jurisdictions, retrospective restatement considerations.
- **Physical Flow vs. Costing Flow Confusion**: Assuming FIFO or LIFO costing assumption must match actual physical inventory rotation — costing flow assumptions are accounting conventions and do not need to correspond to how units are physically picked or shipped.

### Related Topics

- Product Costing: Standard, Actual, and Average
- Material Ledger and Actual Costing
- Financial Statements Under IFRS and US GAAP
- Production Variances: Price, Usage, Efficiency, Lot Size, and Mix
- Lot Genealogy and Forward/Backward Traceability
- Foreign Currency Translation and Revaluation
- Tax Management: VAT, GST, and Sales Tax
- Standard Cost Estimates and Roll-Up