## Inventory Costing and Valuation under IAS 2 and ASC 330


### Foundations and Scope

**Inventory** is a central asset and cost-of-sales driver for manufacturers, distributors, and retailers. IAS 2 (*Inventories*, IFRS) and ASC 330 (*Inventory*, US GAAP) govern how inventory cost is determined, how cost flows to cost of goods sold (COGS), and how inventory is written down when its value falls below cost.

Refresher on foundational terms:

- **Inventories** (IAS 2.6) are assets held for sale in the ordinary course of business, in the process of production for such sale, or in the form of materials or supplies to be consumed in production or in rendering services. ASC 330 defines inventory similarly as tangible personal property, so IAS 2 additionally reaches work in progress of service providers.
- **Cost** is the amount of expenditure incurred in bringing inventory to its present location and condition.
- **Net realisable value (NRV)** is the estimated selling price in the ordinary course of business, less estimated costs of completion and estimated costs necessary to make the sale. US GAAP describes it as estimated selling prices less reasonably predictable costs of completion, disposal, and transportation. NRV is entity-specific and differs from **fair value**, which is a market-participant price.
- **Cost flow assumption** (IFRS: **cost formula**) is the convention used to assign cost to units sold and units remaining, such as FIFO, LIFO, or weighted average.
- **Normal capacity** is the production expected to be achieved on average over a number of periods or seasons under normal circumstances, taking into account planned maintenance.

Primary references (section level; confirm exact wording against the current text):

| Topic | IAS 2 | ASC 330 |
| --- | --- | --- |
| Definitions and scope | 1–8 | 330-10-15, 330-10-20 |
| Measurement principle | 9 | 330-10-30-1, 330-10-35-1A to 35-1C |
| Cost of purchase, conversion, other costs | 10–22 | 330-10-30 |
| Abnormal costs and fixed overhead allocation | 13, 16 | 330-10-30-7 |
| Cost formulas and cost flow assumptions | 23–27 | 330-10-30-9 to 30-13 |
| NRV and lower of cost and NRV or market | 28–33 | 330-10-35 |
| Recognition as an expense | 34–35 | 330-10-35 (write-downs), 705-20 (vendor consideration) |
| Disclosure | 36–39 | 330-10-50; SEC Regulation S-X Rule 5-02 and SAB Topic 11.F (public entities) |

**Key Points**

- Both frameworks start from **cost** and then subsequently measure inventory at the lower of cost and a value measure. The value measure and the reversal rules differ.
- Cost includes purchase costs, conversion costs, and other costs required to bring inventory to its present location and condition. It excludes abnormal waste, selling costs, general administrative costs, and most storage costs.
- Fixed production overhead is allocated on the basis of **normal capacity**. Unallocated overhead from low production is expensed, and in periods of abnormally high production the rate is reduced so that inventory is not carried above cost.
- **LIFO is prohibited under IFRS** (IAS 2.25 requires FIFO, weighted average, or specific identification) and **permitted under US GAAP**, where tax conformity rules in the US make it a tax-driven choice for many entities.
- US GAAP uses **lower of cost and NRV** for FIFO, average cost, and specific identification, and **lower of cost or market** for LIFO and the retail inventory method. IFRS uses lower of cost and NRV for all methods.
- IFRS **requires reversal** of a write-down when NRV recovers (limited to the original write-down). US GAAP **prohibits** reversal, because a write-down creates a new cost basis.
- Inventory is a recurring target for financial statement manipulation. The main vectors are existence (fictitious counts), valuation (overhead capitalization, missing write-downs), and cutoff.
- Paragraph references are at section level. Application behavior may vary by standard version, jurisdiction, and entity facts, so confirm against the current text.

```mermaid
flowchart TD
    A["Item held for sale, in production, or to be consumed in production"] --> B{"Within scope of IAS 2 or ASC 330?"}
    B -- No --> C["Apply other standard: IFRS 15 or ASC 606 for contract work in progress, IAS 16 or ASC 360 for PP&E, IAS 41 for biological assets"]
    B -- Yes --> D["Step 1: Determine cost = purchase + conversion + other costs to bring to present location and condition"]
    D --> E["Exclude abnormal waste, selling costs, general administration, non-production storage"]
    E --> F["Step 2: Apply cost formula or cost flow assumption"]
    F --> G["Step 3: Test at each reporting date against NRV or market"]
    G --> H["Step 4: Recognize carrying amount as expense when related revenue is recognized"]
    H --> I["Step 5: Disclose policies, classes, write-downs, reversals, pledges"]
```

### Scope and Exclusions

| Area | IAS 2 | ASC 330 |
| --- | --- | --- |
| Work in progress under construction and service contracts | Excluded (accounted for under the revenue standard), but IAS 2 covers service providers' costs not yet recognized as revenue | Excluded where accounted for under ASC 606 or ASC 605-35 |
| Financial instruments | Excluded | Excluded |
| Biological assets and agricultural produce at harvest | Excluded from IAS 2 scope (IAS 41), though produce after harvest is inventory at fair value less costs to sell at harvest, which becomes its cost | Agricultural inventory may be at sales price where cost is difficult to determine (ASC 330-10-35-16) |
| Producers of agricultural and forest products, minerals | Measurement exception: NRV may be used where established industry practice | Similar practice permitted for mineral ores and precious metals meeting certain conditions |
| Commodity broker-traders | Fair value less costs to sell is permitted | Fair value or similar treatment permitted by industry guidance |
| Spare parts and servicing equipment | Inventory if consumed in the ordinary course. PP&E if the item meets the PP&E definition (expected use during more than one period) | Judgment based on the nature and expected use |

### Determining Cost

#### Cost of Purchase

Under IAS 2.11, the cost of purchase comprises:

- The purchase price
- Import duties and other taxes that are **not recoverable** from the taxing authority (recoverable VAT or GST is excluded)
- Transport, handling, and other costs directly attributable to the acquisition of finished goods, materials, and services
- Less **trade discounts, rebates, and similar items**

ASC 330 reaches a similar result and treats freight-in, insurance in transit, and duties as part of cost. Cash received from vendors (rebates, allowances) generally reduces inventory cost under ASC 705-20 unless it is payment for a distinct good or service or reimbursement of a specific, incremental, identifiable cost.

**Deferred settlement.** When inventory is purchased on terms extending beyond normal credit terms, the difference between the purchase price for normal credit terms and the amount paid is **recognized as interest expense** over the financing period, and is not part of inventory cost (IAS 2.18).

#### Cost of Conversion

Conversion costs are costs directly related to units of production (direct labor) plus a **systematic allocation** of fixed and variable production overheads (IAS 2.12–13):

| Component | Nature | Allocation basis |
| --- | --- | --- |
| Direct materials | Traceable to the product | Actual cost via cost formula |
| Direct labor | Traceable to the product | Actual or standard hours and rates |
| Variable production overhead | Varies directly or nearly directly with volume (indirect materials, indirect labor) | **Actual use** of production facilities |
| Fixed production overhead | Remains relatively constant regardless of volume (depreciation and maintenance of factory buildings and equipment, factory management and administration) | **Normal capacity** of production facilities |

The allocation rate for fixed overhead is:

$$\text{Fixed overhead rate} = \frac{\text{Budgeted fixed production overhead}}{\text{Normal capacity (units or hours)}}$$

- **Low production:** overhead not absorbed (fixed overhead of idle capacity) is **expensed in the period**.
- **Abnormally high production:** the rate is decreased (actual fixed overhead divided by actual production) so inventory is not measured above cost.
- Where several periods' production fluctuates around a normal level, actual volume may approximate normal capacity.

US GAAP requires the same principle. Abnormal amounts of idle facility expense, freight, handling costs, and wasted material (spoilage) are current-period charges, and fixed overhead allocation is based on normal capacity (ASC 330-10-30-3 to 30-7).

#### Other Costs

Other costs are included only to the extent they are incurred in bringing the inventory to its present location and condition (IAS 2.15). Examples are design costs for specific customers or pre-production tooling that is not PP&E.

**Excluded costs** (IAS 2.16; ASC 330-10-30-7 and related guidance):

| Excluded cost | Reason |
| --- | --- |
| Abnormal waste of materials, labor, or other production costs | Not part of the cost of bringing the item to its condition |
| Storage costs, unless necessary in the production process before a further production stage | Period cost. Aging of wine or whisky, or storage between production stages, can qualify |
| General and administrative overheads not contributing to bringing inventory to location and condition | Period cost |
| Selling costs | Period cost |
| Foreign exchange differences on purchases | Treated under the foreign currency standard (IAS 21 or ASC 830) |
| Borrowing costs, except for qualifying assets (IAS 23) or qualifying capitalized interest (ASC 835-20) | Interest capitalization applies only to inventory that takes a substantial period to get ready, and under US GAAP not to inventory routinely manufactured in large quantities on a repetitive basis |

#### Worked Example: Fixed Overhead Absorption at Different Production Levels

**Example**

A manufacturer has budgeted fixed production overhead of $500,000 and a normal capacity of 100,000 units. Direct materials are $12.00 per unit, direct labor is $8.00 per unit, and variable overhead is $3.00 per unit.

Fixed overhead rate at normal capacity:

$$\frac{500{,}000}{100{,}000} = 5.00 \text{ per unit}$$

**Scenario A: production of 80,000 units (below normal capacity)**

- Unit cost: $12.00 + 8.00 + 3.00 + 5.00 = 28.00$
- Fixed overhead absorbed: $80{,}000 \times 5.00 = \$400{,}000$
- Unabsorbed fixed overhead: $500{,}000 - 400{,}000 = \$100{,}000$, expensed as a period cost

**Scenario B: production of 120,000 units (above normal capacity)**

- The rate is reduced to actual overhead divided by actual production: $\frac{500{,}000}{120{,}000} = 4.1667$ per unit
- Unit cost: $12.00 + 8.00 + 3.00 + 4.1667 = 27.1667$
- All $500,000 of fixed overhead is absorbed into inventory, and none is left unallocated

**Output**

| Scenario | Units produced | Unit cost | Fixed overhead capitalized | Fixed overhead expensed immediately |
| --- | --- | --- | --- | --- |
| A | 80,000 | $28.00 | $400,000 | $100,000 |
| B | 120,000 | $27.17 | $500,000 | $0 |

#### Joint Products and By-Products

When a production process yields more than one product simultaneously, costs of conversion are allocated on a **rational and consistent basis** (IAS 2.14). Common allocation bases are relative sales value at split-off, physical units, or net realizable value. **By-products** (immaterial relative to main products) are often measured at NRV, and that value is deducted from the cost of the main product (IAS 2.14).

**Example**

Joint processing costs of $100,000 yield Product X (sales value at split-off of $150,000) and Product Y (sales value at split-off of $50,000).

$$\text{Allocated to X} = 100{,}000 \times \frac{150{,}000}{200{,}000} = \$75{,}000$$



$$\text{Allocated to Y} = 100{,}000 \times \frac{50{,}000}{200{,}000} = \$25{,}000$$

If a by-product with NRV of $4,000 also results, $4,000 is credited against the main product costs, so the joint cost allocated to X and Y is reduced to $96,000 before allocation.

#### Service Providers

A service provider's inventory (work in progress) consists of the costs of the service for which revenue has not yet been recognized. Costs are labor and other costs of personnel directly engaged in providing the service, including supervisory personnel, and attributable overheads. Selling and general administration costs are excluded, and profit margins are not included (IAS 2.19).

#### Cost Measurement Techniques

| Technique | Description | Conditions |
| --- | --- | --- |
| **Standard cost** | Costs based on normal levels of materials, supplies, labor, efficiency, and capacity | Regularly reviewed and revised. Variances are allocated to inventory and COGS when standards diverge from actual cost |
| **Retail method** | Cost is determined by reducing the sales value of inventory by an appropriate percentage gross margin | Used for large numbers of rapidly changing items with similar margins, where other methods are impractical. The percentage must consider inventory marked down below original price |

For the **conventional retail method** (lower of cost or market approximation under US GAAP):

$$\text{Cost-to-retail ratio} = \frac{\text{Cost of goods available}}{\text{Retail value of goods available including net markups, excluding markdowns}}$$

**Example**

|  | Cost | Retail |
| --- | --- | --- |
| Beginning inventory | $40,000 | $60,000 |
| Purchases | $160,000 | $240,000 |
| Net markups |  | $20,000 |
| Goods available (before markdowns) | $200,000 | $320,000 |
| Net markdowns |  | ($10,000) |
| Goods available at retail after markdowns |  | $310,000 |
| Sales |  | ($250,000) |
| Ending inventory at retail |  | $60,000 |

- Conventional ratio: $\frac{200{,}000}{320{,}000} = 62.5\%$
- Ending inventory at cost: $60{,}000 \times 0.625 = \$37{,}500$
- COGS: $200{,}000 - 37{,}500 = \$162{,}500$

If markdowns were also included in the denominator, the ratio would be $\frac{200{,}000}{310{,}000} = 64.52\%$ and ending inventory $\approx \$38{,}710$. The difference shows how the treatment of markdowns drives valuation toward lower of cost or market.

### Cost Formulas and Cost Flow Assumptions

| Method | IAS 2 | ASC 330 | Description |
| --- | --- | --- | --- |
| Specific identification | Required for items not ordinarily interchangeable and for goods or services produced and segregated for specific projects | Permitted | Actual cost of each identified unit |
| FIFO | Permitted | Permitted | Oldest costs flow to COGS first, so ending inventory reflects the most recent costs |
| Weighted average (periodic or moving) | Permitted | Permitted (average cost) | Average cost of units available, recalculated per period or after each receipt |
| LIFO | **Prohibited** | **Permitted** | Most recent costs flow to COGS first, so ending inventory reflects the oldest cost layers |

IAS 2.25–26 requires the **same cost formula for all inventories having a similar nature and use** to the entity. Inventories of a different nature or use may justify different formulas. A different geographical location, or different tax rules, does not by itself justify a different formula. US GAAP is more flexible, and entities commonly use LIFO for some domestic pools and FIFO or average cost for others, with consistency and disclosure.

#### Periodic versus Perpetual Systems

- **Periodic:** cost is assigned at period-end to ending inventory based on a physical count, and COGS is derived. FIFO gives the same result under periodic and perpetual systems. LIFO and weighted average can differ.
- **Perpetual:** inventory and COGS are updated at each transaction. Perpetual weighted average is a **moving average**.

#### Worked Example: FIFO, LIFO, and Weighted Average (Periodic)

**Example**

| Date | Units | Unit cost | Total |
| --- | --- | --- | --- |
| Beginning inventory | 100 | $10 | $1,000 |
| March purchase | 100 | $11 | $1,100 |
| June purchase | 200 | $12 | $2,400 |
| September purchase | 100 | $13 | $1,300 |
| **Goods available** | **500** |  | **$5,800** |

During the year 350 units are sold at $20 each (revenue of $7,000). Ending inventory is 150 units.

- **FIFO:** ending inventory is the latest 150 units, which is $100 \times 13 + 50 \times 12 = \$1{,}900$. COGS is $5{,}800 - 1{,}900 = \$3{,}900$.
- **LIFO (periodic):** ending inventory is the earliest 150 units, which is $100 \times 10 + 50 \times 11 = \$1{,}550$. COGS is $5{,}800 - 1{,}550 = \$4{,}250$.
- **Weighted average:** average cost is $\frac{5{,}800}{500} = 11.60$ per unit. Ending inventory is $150 \times 11.60 = \$1{,}740$ and COGS is $350 \times 11.60 = \$4{,}060$.

**Output**

| Method | COGS | Ending inventory | Gross profit |
| --- | --- | --- | --- |
| FIFO | $3,900 | $1,900 | $3,100 |
| Weighted average | $4,060 | $1,740 | $2,940 |
| LIFO | $4,250 | $1,550 | $2,750 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>COGS and Ending Inventory by Cost Flow Method (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">COGS and Ending Inventory by Cost Flow Method (svg_diagram)</text>
<text x="30" y="55" font-size="13" font-weight="bold" fill="currentColor">Cost of goods sold (USD)</text>
<text x="130" y="82" text-anchor="end" font-size="12" fill="currentColor">FIFO</text>
<rect x="140" y="65" width="195" height="22" fill="#2b6cb0" />
<text x="345" y="82" font-size="12" fill="currentColor">3,900</text>
<text x="130" y="112" text-anchor="end" font-size="12" fill="currentColor">Weighted average</text>
<rect x="140" y="95" width="203" height="22" fill="#38a169" />
<text x="353" y="112" font-size="12" fill="currentColor">4,060</text>
<text x="130" y="142" text-anchor="end" font-size="12" fill="currentColor">LIFO</text>
<rect x="140" y="125" width="212.5" height="22" fill="#dd6b20" />
<text x="362" y="142" font-size="12" fill="currentColor">4,250</text>
<line x1="30" y1="165" x2="610" y2="165" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" />
<text x="30" y="190" font-size="13" font-weight="bold" fill="currentColor">Ending inventory (USD)</text>
<text x="130" y="217" text-anchor="end" font-size="12" fill="currentColor">FIFO</text>
<rect x="140" y="200" width="95" height="22" fill="#2b6cb0" />
<text x="245" y="217" font-size="12" fill="currentColor">1,900</text>
<text x="130" y="247" text-anchor="end" font-size="12" fill="currentColor">Weighted average</text>
<rect x="140" y="230" width="87" height="22" fill="#38a169" />
<text x="237" y="247" font-size="12" fill="currentColor">1,740</text>
<text x="130" y="277" text-anchor="end" font-size="12" fill="currentColor">LIFO</text>
<rect x="140" y="260" width="77.5" height="22" fill="#dd6b20" />
<text x="227" y="277" font-size="12" fill="currentColor">1,550</text>
<text x="320" y="312" text-anchor="middle" font-size="12" fill="currentColor">Rising prices: LIFO gives the highest COGS and lowest inventory. FIFO gives the opposite.</text>
</svg>

#### Effects of Cost Flow Assumptions

| Price environment | FIFO | LIFO | Weighted average |
| --- | --- | --- | --- |
| Rising prices | Lowest COGS, highest income and inventory | Highest COGS, lowest income and inventory | Between the two |
| Falling prices | Highest COGS, lowest income | Lowest COGS, highest income | Between the two |
| Balance sheet realism | Inventory near current cost | Inventory can be far below current cost | Moderate |
| Income statement realism | COGS reflects older costs | COGS reflects near-current costs | Moderate |

Under IFRS, cost formula choice affects financial position and performance, and entities must apply the same formula to similar inventories. LIFO's effects on tax and financial statements are the main reason for the policy difference between frameworks.

#### LIFO Specifics under US GAAP

- **LIFO layers:** each year in which units purchased exceed units sold creates a new layer. A year in which units sold exceed units purchased **liquidates** layers, newest first.
- **LIFO pools and dollar-value LIFO:** items are grouped in pools, and dollar-value LIFO measures inventory in base-year dollars using a price index.
- **LIFO conformity rule (US tax):** an entity that uses LIFO for federal income tax purposes must also use LIFO for financial reporting to external parties (IRC Section 472(c)). Disclosure of a supplemental FIFO or current-cost figure is permitted and common.
- **LIFO reserve:** the difference between FIFO (or current cost) inventory and LIFO inventory.
- **LIFO liquidation:** reduction of inventory quantities below prior levels charges old, lower costs to COGS, which inflates earnings. SEC guidance (SAB Topic 11.F) calls for disclosure of material liquidation effects.

**LIFO reserve and FIFO-equivalent COGS:**

$$\text{FIFO inventory} = \text{LIFO inventory} + \text{LIFO reserve}$$



$$\text{FIFO COGS} = \text{LIFO COGS} - \Delta\text{LIFO reserve}$$

**Example**

LIFO COGS is $4,250, the beginning LIFO reserve is $120, and the ending LIFO reserve is $350.

- Change in reserve: $350 - 120 = \$230$
- FIFO-equivalent COGS: $4{,}250 - 230 = \$4{,}020$

The $230 is the extra pre-tax expense LIFO recognized in the year relative to FIFO. At a 21% US federal tax rate the cumulative tax deferral on the total $350 reserve would be $0.21 \times 350 = \$73.50$ (illustrative, ignoring state taxes).

**Dollar-value LIFO example**

Base-year (index 1.00) inventory at the beginning of Year 2 is $500,000. At the end of Year 2, inventory at current-year cost is $630,000 and the price index is 1.20.

- Ending inventory at base-year cost: $\frac{630{,}000}{1.20} = \$525{,}000$
- Real increase in base-year dollars: $525{,}000 - 500{,}000 = \$25{,}000$
- New layer at current-year cost: $25{,}000 \times 1.20 = \$30{,}000$
- Dollar-value LIFO inventory: $500{,}000 + 30{,}000 = \$530{,}000$

**LIFO liquidation example**

An old LIFO layer carries 10,000 units at $20. Current replacement cost is $50. During the year the entity sells 4,000 more units than it purchases, so 4,000 units of the old layer flow to COGS.

- Understatement of COGS relative to current cost: $(50 - 20) \times 4{,}000 = \$120{,}000$
- Pre-tax income boost from liquidation: $120,000
- Incremental tax at 21%: $0.21 \times 120{,}000 = \$25{,}200$ (illustrative)

### Subsequent Measurement: Lower of Cost and NRV, or Market

```mermaid
flowchart TD
    S["Period-end measurement of inventory"] --> F{"Framework and cost method?"}
    F -- "IFRS, any cost formula" --> I1["Carry at lower of cost and NRV"]
    F -- "US GAAP: FIFO, average cost, specific identification" --> U1["Carry at lower of cost and NRV"]
    F -- "US GAAP: LIFO or retail inventory method" --> U2["Carry at lower of cost or market. Market = median of replacement cost, NRV ceiling, NRV less normal margin floor"]
    I1 --> R1{"Circumstances causing write-down no longer exist, or NRV has increased?"}
    R1 -- Yes --> R2["IFRS: reverse write-down, limited to original write-down amount"]
    R1 -- No --> R4["Keep written-down carrying amount"]
    U1 --> R3["US GAAP: no reversal. Written-down amount is the new cost basis"]
    U2 --> R3
```

#### IFRS: Lower of Cost and NRV (IAS 2.28–33)

- Cost may not be recoverable when inventory is damaged, wholly or partly obsolete, selling prices have declined, or estimated costs of completion or sale have increased.
- The write-down is normally determined **item by item**. It may be appropriate to **group similar or related items** (for example, items in the same product line with similar purpose and geographical market that cannot practicably be evaluated separately). Writing down an entire class (such as all finished goods) is not appropriate.
- Estimates of NRV are based on the **most reliable evidence available** at the time and consider price or cost changes after the reporting date to the extent they confirm conditions existing at the reporting date.
- **Firm sales contracts:** NRV of inventory covered by a firm sales contract is based on the contract price. Excess inventory above contract quantities uses general selling prices.
- **Materials and other supplies** held for use in production are not written down below cost if the finished products in which they will be incorporated are expected to be sold at or above cost. If a decline in material price indicates the finished goods' cost will exceed NRV, materials are written down to NRV, and **replacement cost** may be the best available measure of NRV of materials.
- **Reversal (IAS 2.33):** when circumstances that caused the write-down no longer exist, or there is clear evidence of an increase in NRV because of changed economic circumstances, the amount of the write-down is **reversed**, limited to the amount of the original write-down, so the new carrying amount is the lower of cost and the revised NRV. The reversal reduces the inventories expense in the period.

#### US GAAP: Lower of Cost and NRV, or Lower of Cost or Market

After the update to ASC 330 (ASU 2015-11, effective for public business entities for fiscal years beginning after December 15, 2016, and for other entities a year later), the guidance splits by cost method:

| Cost method | Subsequent measurement | Write-down measure |
| --- | --- | --- |
| FIFO, average cost, specific identification | Lower of **cost and NRV** | NRV (selling price less reasonably predictable completion, disposal, and transportation costs) |
| LIFO, retail inventory method | Lower of **cost or market** | Market is the **median** of replacement cost, NRV (ceiling), and NRV less normal profit margin (floor) |

**Market for LIFO and retail methods:**

- **Ceiling:** market shall not exceed NRV.
- **Floor:** market shall not be less than NRV reduced by an allowance for an approximately normal profit margin.
- **Replacement cost** is used when it falls between the floor and ceiling.

**No reversal:** a write-down to lower of cost and NRV (or market) **creates a new cost basis** that cannot subsequently be marked up if circumstances change (ASC 330-10-35-14). Gains from recovery are realized only through sale.

**Interim reporting.** ASC 270 addresses interim treatment. Inventory losses from market declines are not deferred beyond the interim period in which they occur, and recoveries within the same fiscal year are recognized as gains in the later interim period up to previously recognized losses. Temporary LIFO liquidations expected to be replaced by year-end are treated specially. IAS 34 has related guidance. Confirm the current interim text.

**Firm purchase commitments.** Losses on firm, non-cancelable commitments to purchase inventory at fixed prices are recognized when the purchase price exceeds market price and the loss would be measured as for inventory (ASC 330-10-35-17 to 35-18). Material losses are disclosed. IFRS treats such commitments under the onerous contract provisions (IAS 37).

#### Worked Example: Lower of Cost and NRV by Item

**Example**

| Item | Units | Unit cost | Estimated selling price | Costs to complete | Costs to sell |
| --- | --- | --- | --- | --- | --- |
| A (finished) | 1,000 | $100 | $130 | $0 | $15 |
| B (finished) | 500 | $80 | $70 | $0 | $5 |
| C (work in process) | 200 | $150 | $200 | $40 | $20 |

Unit NRV calculation: $NRV = \text{Selling price} - \text{Costs to complete} - \text{Costs to sell}$

| Item | NRV per unit | Lower of cost and NRV | Write-down per unit | Total write-down |
| --- | --- | --- | --- | --- |
| A | 130 − 0 − 15 = $115 | $100 (cost) | $0 | $0 |
| B | 70 − 0 − 5 = $65 | $65 (NRV) | $15 | $7,500 |
| C | 200 − 40 − 20 = $140 | $140 (NRV) | $10 | $2,000 |

**Output**

- Total cost: $100{,}000 + 40{,}000 + 30{,}000 = \$170{,}000$
- Total write-down: $7{,}500 + 2{,}000 = \$9{,}500$
- Carrying amount: $170{,}000 - 9{,}500 = \$160{,}500$

```text
Recognize write-down
Dr Cost of sales (inventory write-down)     9,500
   Cr Inventory (or inventory allowance)             9,500
```

**Reversal comparison (Item B).** Assume 500 units remain on hand a year later and NRV has recovered to $85 per unit because of changed economic circumstances.

- **IFRS:** the reversal is limited to the original write-down. The carrying amount returns to cost of $80 per unit, so the reversal is $15 \times 500 = \$7,500$, which reduces the inventories expense in the period.
- **US GAAP:** no reversal. The carrying amount stays at $65 per unit, and the $15 per unit is recognized as higher margin only when the goods are sold.

```text
IFRS reversal
Dr Inventory (or inventory allowance)       7,500
   Cr Cost of sales (reversal of write-down)         7,500
```

#### Worked Example: Lower of Cost or Market (LIFO or Retail Method)

**Example**

An item has a cost of $65. The estimated selling price is $80 and costs of completion and disposal are $10, so NRV is $70 (ceiling). The normal profit margin is 15% of selling price, or $12, so the floor is $70 - 12 = \$58$.

| Replacement cost | Ceiling (NRV) | Floor | Market (median) | Lower of cost ($65) or market |
| --- | --- | --- | --- | --- |
| $62 | $70 | $58 | $62 | $62 |
| $52 | $70 | $58 | $58 (floor applies) | $58 |
| $75 | $70 | $58 | $70 (ceiling applies) | $65 (cost) |

**Output**

When replacement cost is $52, market is the floor of $58, so the write-down is $7 per unit. When replacement cost is $75, market is capped at $70, which exceeds cost, so inventory stays at cost.

#### Worked Example: Excess and Obsolete Inventory

**Example**

An entity holds 10,000 units at a unit cost of $25. Forecast demand over the next 12 months is 6,000 units, and the excess units can be sold to a liquidator for 30% of cost.

- Excess units: $10{,}000 - 6{,}000 = 4{,}000$
- Recoverable amount per excess unit: $0.30 \times 25 = \$7.50$
- Write-down per unit: $25 - 7.50 = \$17.50$
- Required allowance: $4{,}000 \times 17.50 = \$70{,}000$

The same result is obtained using $4{,}000 \times 25 \times (1 - 0.30) = \$70{,}000$.

[Judgment] The forecast demand horizon, liquidation recovery rate, and aging thresholds are estimates. They should be supported by sales history, product lifecycle data, and subsequent disposals, and applied consistently.

### Recognition as an Expense and Presentation

- When inventories are sold, the **carrying amount is recognized as an expense** (cost of sales) in the period in which the related revenue is recognized (IAS 2.34).
- Write-downs to NRV and **losses of inventories** are recognized as expenses in the period of the write-down or loss. IFRS reversals reduce the inventories expense in the period of reversal.
- Inventories used as components of other assets (for example, self-constructed PP&E) are recognized as an expense through the depreciation or other expense of that asset.
- Entities may present expenses **by function** (cost of sales) or **by nature** (changes in inventories, raw materials consumed). Under IFRS, an entity presenting expenses by nature discloses cost of sales information in the notes.
- Presentation of inventory classes (raw materials, work in process, finished goods, supplies) is required or common in the notes.
- Income tax effects: inventory valuation and cost flow methods can create temporary differences (for example, LIFO tax conformity is not a difference, but book write-downs not yet deductible, and uniform capitalization (UNICAP) adjustments for tax, can). Deferred tax is recognized under IAS 12 or ASC 740.

### IFRS versus US GAAP

| Area | IFRS (IAS 2) | US GAAP (ASC 330) |
| --- | --- | --- |
| LIFO | Prohibited | Permitted |
| Subsequent measurement | Lower of cost and NRV for all inventories | Lower of cost and NRV (FIFO, average cost, specific identification). Lower of cost or market (LIFO, retail) |
| Reversal of write-downs | **Required** when NRV recovers, limited to the original write-down | **Prohibited**, since the write-down creates a new cost basis |
| Consistency of cost formula | Same formula for inventories of similar nature and use | More flexibility. Different methods may be used for different inventories, with disclosure |
| Interest capitalization | Qualifying assets under IAS 23, including inventories that take a substantial period to ready | Limited to discrete projects. Not for inventories routinely manufactured in large quantities |
| Service provider work in progress | Included in IAS 2 | Generally covered by other guidance |
| Agricultural and mineral inventories | NRV or fair value less costs to sell in specified cases | Sales price or similar treatment permitted in specified industry cases |
| Unit of write-down | Item by item or by similar group | Item, group, or total, depending on circumstances and cost method |
| Firm purchase commitments | Onerous contract provisions (IAS 37) | Loss recognition under ASC 330 |
| Supplemental disclosure | IAS 2 disclosure requirements | SEC LIFO reserve disclosures and Regulation S-X Rule 5-02 for public entities |

### Disclosure Requirements

**IFRS (IAS 2.36–39):**

- The accounting policies, including the cost formula used
- Total carrying amount of inventories and amounts by classification appropriate to the entity (merchandise, production supplies, materials, work in progress, finished goods)
- Carrying amount of inventories carried at fair value less costs to sell
- Amount of inventories recognized as an expense during the period
- Amount of any write-down recognized as an expense, and the amount of any reversal recognized as a reduction of expense, with the circumstances that led to the reversal
- Carrying amount of inventories pledged as security for liabilities

**US GAAP and SEC (public entities):**

- Basis of stating inventories and the cost flow assumption (ASC 330-10-50 and ASC 235)
- Major classes of inventory (Regulation S-X Rule 5-02)
- Significant or unusual losses on firm purchase commitments
- LIFO reserve or the difference between LIFO and current cost, and effects of material LIFO liquidations (SAB Topic 11.F)
- Significant estimates and unusual write-downs affecting results

### Forensic Accounting Perspective

Inventory manipulation affects **existence** (do the items exist), **ownership and cutoff** (are they the entity's, in the right period), **valuation** (is cost properly determined and written down), and **presentation**. Because COGS equals beginning inventory plus purchases minus ending inventory, any overstatement of ending inventory flows directly into overstated gross profit and net income in the period, and reverses in the following period.

$$COGS = \text{Beginning inventory} + \text{Purchases (or production costs)} - \text{Ending inventory}$$

#### Manipulation Schemes

**Existence and count**

- **Fictitious inventory:** fake count sheets, inflated quantities, empty boxes, or product that is not what it is stated to be.
- **Double counting** items in transit, at multiple locations, or in both warehouse and "held for customers" records.
- **Count tampering** when the physical count is announced and auditors do not independently test counts.
- **Phantom locations:** inventory recorded at third-party warehouses or consignment sites that do not exist or have not been confirmed.

**Ownership and cutoff**

- **Incorrect treatment of shipping terms** (FOB shipping point versus destination), so goods in transit are included or excluded in the wrong period.
- **Inclusion of consigned goods** held for others, and exclusion of the entity's goods held by consignees.
- **Bill-and-hold and parking transactions** that remove inventory from the books without transfer of control.

**Valuation**

- **Over-capitalization of overhead:** abnormal waste, idle capacity, or selling and administrative costs included in inventory cost.
- **Manipulated normal capacity:** setting normal capacity at actual (low) production so all fixed overhead is absorbed.
- **Capitalization of variances** under standard costing without support.
- **Missing or understated write-downs** for obsolescence, damage, and slow-moving stock, and failure to compare NRV to cost at the item level.
- **"Cookie jar" reserves:** excess inventory reserves built in good years and released to boost later income. Under US GAAP this is also inconsistent with the no-reversal rule for write-downs.
- **Cost flow manipulation:** unjustified changes in cost formula, or **LIFO liquidations** timed to boost earnings.
- **Intercompany profit** not eliminated from consolidated inventory.
- **Inflated unit costs** in the costing system or standard cost updates that do not reflect actual purchase prices.

Publicly reported cases involving inventory misstatement have included fictitious or non-existent inventory, falsified count records, and hiding shortfalls through unsupported inventory entries (cases frequently cited include MiniScribe, Crazy Eddie, and Phar-Mor). Verify details against primary regulatory releases and court records before relying on them.

#### Worked Forensic Example: Overhead Absorption Using an Understated Normal Capacity

**Example**

Using the earlier fixed overhead figures (budgeted fixed overhead of $500,000, normal capacity of 100,000 units, actual production of 80,000 units), management sets "normal capacity" at 80,000 units, equal to actual output, so that all fixed overhead is absorbed. At year-end 30,000 of the 80,000 units produced remain in inventory.

- Supportable rate: $5.00$ per unit. Fixed overhead capitalized in ending inventory: $30{,}000 \times 5.00 = \$150{,}000$
- Manipulated rate: $\frac{500{,}000}{80{,}000} = 6.25$ per unit. Fixed overhead in ending inventory: $30{,}000 \times 6.25 = \$187{,}500$

**Output**

Ending inventory is overstated by $187{,}500 - 150{,}000 = \$37{,}500$, and pre-tax income is overstated by the same amount. The overstatement grows when production is below normal capacity for longer, because more idle-capacity cost is deferred in the balance sheet. Red flags include per-unit cost rising while volume falls, and capacity assumptions that differ from engineering and planning documents.

#### Worked Forensic Example: Fictitious Count Quantities

**Example**

A distributor reports the following (amounts in millions):

| Item | Prior year | Current year (reported) | Current year (supportable) |
| --- | --- | --- | --- |
| Revenue | $72.0 | $80.0 | $80.0 |
| COGS | $54.0 | $60.0 | $61.5 |
| Ending inventory | $9.0 | $12.0 | $10.5 |

Investigation shows $1.5 million of ending inventory is unsupported by physical existence.

- Inventory growth: $\frac{12.0 - 9.0}{9.0} = 33.3\%$, against COGS growth of $\frac{60.0 - 54.0}{54.0} = 11.1\%$
- Reported gross margin: $\frac{80.0 - 60.0}{80.0} = 25.0\%$. Supportable gross margin: $\frac{80.0 - 61.5}{80.0} = 23.1\%$
- Days inventory outstanding (using ending inventory), prior year: $\frac{9.0}{54.0} \times 365 \approx 60.8$ days
- Reported: $\frac{12.0}{60.0} \times 365 = 73.0$ days. Supportable: $\frac{10.5}{61.5} \times 365 \approx 62.3$ days

**Output**

Pre-tax income is overstated by $1.5 million, gross margin is overstated by about 1.9 percentage points, and the reported inventory days jump of about 12 days relative to the prior year reverses once the unsupported amount is removed. The error reverses next year as an unexplained shrinkage or write-off, unless the scheme continues and grows.

#### Red Flags and Analytical Procedures

| Indicator | Why it matters |
| --- | --- |
| Inventory growing faster than sales or COGS | Overstated quantities, obsolescence, or production ahead of demand |
| Rising days inventory outstanding or falling turnover | Slow-moving or fictitious stock |
| Gross margin rising while industry peers decline | Inventory overstatement or understated COGS |
| Gross margin or inventory changes concentrated in the fourth quarter | Year-end count or cutoff manipulation |
| Small physical count variances year after year, or unusually large "book-to-physical" adjustments | Weak controls or hidden shrinkage |
| Unit costs rising while purchase prices or volume fall | Over-capitalization of overhead |
| Declining inventory reserves as a percentage of aged inventory | Under-reserving |
| Reserve releases that boost earnings near targets | Cookie jar reserves, or reversal inconsistent with US GAAP |
| LIFO reserve shrinking materially in a year of stable prices | LIFO liquidation or cost layer manipulation |
| Large inventory at third-party or foreign locations, or "in transit" at year-end | Existence and ownership risk |
| Receivables and inventory both growing without cash flow support | Accrual-driven earnings |
| Journal entries to inventory and COGS late in the period, by senior personnel, or without support | Management override |
| Revenue and inventory records that do not reconcile to shipping and receiving documents | Cutoff or fictitious activity |

Quantitative screens:

$$DIO = \frac{\text{Average inventory}}{COGS} \times 365$$



$$\text{Inventory turnover} = \frac{COGS}{\text{Average inventory}}$$

The **Gross Margin Index (GMI)** from the Beneish M-Score model compares prior-year to current-year gross margin:

$$GMI = \frac{(Sales_{t-1} - COGS_{t-1}) / Sales_{t-1}}{(Sales_t - COGS_t) / Sales_t}$$

A value above 1 indicates deteriorating margin. Unusually favorable margins or large inventory movements relative to peers are screening indicators, and they do not prove manipulation.

#### Audit and Investigation Procedures

1. **Observe the physical count.** Attend counts, perform test counts both from the floor to the records and from the records to the floor, inspect for obsolete, damaged, or mislabeled items, and control count sheets and tags.
2. **Rollforward testing.** If counts are done before year-end, test the rollforward of movements to the balance sheet date.
3. **Cutoff testing.** Match receiving reports, shipping documents, and bills of lading to the period of recording, and review shipping terms and goods in transit.
4. **Third-party confirmations.** Confirm inventory held by consignees and public warehouses, and inspect those sites for significant balances.
5. **Costing tests.** Vouch purchase costs to invoices, test labor and overhead rates, and recompute standard-cost to actual-cost reconciliations. Recompute fixed overhead absorption using normal capacity supported by capacity and planning data.
6. **Exclusion testing.** Identify abnormal waste, idle capacity, and selling or general costs included in inventory cost.
7. **NRV and obsolescence testing.** Compare cost to subsequent selling prices, obtain aging reports, test the reserve model with sales history and disposals, and perform retrospective review of prior reserves.
8. **Cost formula consistency.** Confirm consistent application of the cost formula (IFRS) or cost flow method, and inspect changes in method, LIFO pools, and layers.
9. **Analytical review.** Compare gross margin, inventory turnover, and shrinkage by location and period, and against peers and budgets.
10. **Journal entry and communications review.** Search for late or manual entries to inventory and COGS, reclassifications between inventory and expense, and email or messages with language such as "adjust the count," "inflate," "ship but hold," "release reserve," and "capitalize overhead."

#### Data Analytics Illustration

The following Python sketch recomputes the required NRV write-down by SKU and flags differences from the booked write-down. Behavior depends on the data structure and should be adapted to the engagement's data.

```python
import pandas as pd

def nrv_writedown_screen(df: pd.DataFrame, tolerance: float = 0.02) -> pd.DataFrame:
    """
    Expected columns:
      sku, qty, unit_cost, selling_price, cost_to_complete, cost_to_sell, booked_writedown
    """
    df = df.copy()
    df["nrv_unit"] = df["selling_price"] - df["cost_to_complete"] - df["cost_to_sell"]
    df["writedown_unit"] = (df["unit_cost"] - df["nrv_unit"]).clip(lower=0)
    df["required_writedown"] = df["writedown_unit"] * df["qty"]
    df["shortfall"] = df["required_writedown"] - df["booked_writedown"]
    df["cost_value"] = df["unit_cost"] * df["qty"]
    df["shortfall_pct_of_cost"] = df["shortfall"] / df["cost_value"]
    df["flag"] = df["shortfall_pct_of_cost"] > tolerance
    return df

data = pd.DataFrame({
    "sku": ["SKU-1", "SKU-2", "SKU-3"],
    "qty": [1000, 500, 200],
    "unit_cost": [100, 80, 150],
    "selling_price": [130, 70, 200],
    "cost_to_complete": [0, 0, 40],
    "cost_to_sell": [15, 5, 20],
    "booked_writedown": [0, 2000, 2000],
})

print(nrv_writedown_screen(data)[
    ["sku", "required_writedown", "booked_writedown", "shortfall", "flag"]
])
```

**Output** (illustrative): SKU-2 requires a write-down of $7,500 but has $2,000 booked, a shortfall of $5,500 (13.75% of its $40,000 cost value), which exceeds the 2% tolerance and is flagged. SKU-1 needs no write-down, and SKU-3 matches the booked amount. The shortfall is a screening result, and the conclusion depends on supportable selling price and cost estimates.

### Policy Choices, Estimates, and Judgments

| Area | Judgment or estimate | Evidence to support |
| --- | --- | --- |
| Normal capacity | Level of production expected over several periods | Capacity studies, production plans, history, maintenance schedules |
| Cost formula or cost flow assumption | Choice and consistency | Physical flow, tax, and reporting objectives. Consistency across similar inventories |
| Standard costs | Revisions and variance allocation | Comparison to actual costs, periodic reviews |
| Joint cost allocation | Allocation basis | Relative sales value, physical measures, consistent application |
| NRV estimation | Selling price, completion, and selling costs | Post-period sales, price lists, contracts, market data |
| Excess and obsolete reserve | Demand horizon, recovery rate, aging | Sales history, forecasts, product lifecycle, disposal data |
| LIFO pools and indices | Pool definition, price index | Internal or external indices, consistent methodology |
| Reversal (IFRS) | Whether circumstances changed | Documented change in economic circumstances and NRV evidence |

### Common Errors

- Including abnormal waste, selling costs, or general administration in inventory cost.
- Allocating fixed overhead on actual production in a low-volume period rather than normal capacity.
- Failing to reduce the fixed overhead rate in abnormally high production.
- Including recoverable VAT or GST in inventory cost, or failing to reduce cost for rebates.
- Using LIFO under IFRS, or using different cost formulas for similar inventories without justification.
- Writing down inventory by class or in total when item-level or similar-group evaluation is required.
- Ignoring costs to complete and costs to sell when estimating NRV.
- Writing materials down because of a price decline without considering whether the finished goods will sell above cost.
- Reversing a write-down under US GAAP, or failing to reverse one under IFRS when conditions improve.
- Not accounting for firm purchase commitments or onerous contracts.
- Counting consigned goods, goods in transit, or bill-and-hold items in the wrong period or entity.
- Failing to disclose LIFO reserve, material LIFO liquidations, or write-downs and reversals.

**Conclusion**

Inventory costing and valuation under IAS 2 and ASC 330 follow a common structure: determine cost (purchase, conversion, and other costs bringing inventory to its present location and condition), apply a cost formula, test against NRV or market, and recognize the carrying amount as an expense when related revenue is recognized. The frameworks diverge on LIFO (prohibited under IFRS, permitted under US GAAP), on the valuation test for LIFO and retail method inventories (market versus NRV), and on reversals (required under IFRS, prohibited under US GAAP). Estimates of normal capacity, NRV, and excess and obsolete reserves make valuation highly judgmental. From a forensic standpoint, inventory risk concentrates in existence and count integrity, cutoff and ownership, overhead capitalization, and understated write-downs, and any ending inventory error flows directly into COGS and gross profit. Effective review combines physical observation, third-party confirmation, independent recomputation of cost and NRV, analytical comparison of turnover, margin, and reserves, and scrutiny of unusual period-end entries.

**Related Topics**

- Revenue cutoff, bill-and-hold, and consignment arrangements
- Standard costing and variance analysis
- Absorption costing versus variable costing
- Retail inventory method and markdown accounting
- LIFO liquidation analysis and the LIFO reserve
- Interest capitalization on inventory and qualifying assets
- Inventory valuation allowances and excess and obsolete reserve modeling
- Intercompany profit elimination in inventory
- Physical inventory count procedures and perpetual inventory controls
- Earnings quality models and accrual-based indicators
- Inventory fraud case studies and SEC enforcement patterns
- Property, plant, and equipment recognition and measurement