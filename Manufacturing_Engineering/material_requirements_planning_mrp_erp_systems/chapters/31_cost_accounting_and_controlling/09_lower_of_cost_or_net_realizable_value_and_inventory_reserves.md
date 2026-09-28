## Lower of Cost or Net Realizable Value and Inventory Reserves

### Overview

Lower of Cost or Net Realizable Value (LCNRV) — and its US GAAP predecessor concept, Lower of Cost or Market (LCM) — is the accounting principle requiring inventory to be written down when its recoverable value falls below its recorded cost, ensuring assets are not carried on the balance sheet above what they can actually generate. Inventory reserves are the corresponding ERP mechanism for recognizing and tracking these write-downs, particularly for slow-moving, obsolete, or excess inventory that MRP planning parameters may have generated but market or demand conditions have since rendered unsellable at cost.

### Core Concepts

#### Net Realizable Value (NRV)

NRV represents the estimated selling price in the ordinary course of business, less reasonably predictable costs of completion, disposal, and transportation:

$$NRV = Estimated\ Selling\ Price - Estimated\ Costs\ to\ Complete - Estimated\ Costs\ to\ Sell$$

#### The LCNRV Rule (IFRS and Current US GAAP)

Following ASU 2015-11, US GAAP converged substantially with IFRS on this specific measurement for inventory valued under FIFO or weighted average (though LIFO and retail inventory method still use the older Lower of Cost or Market rule with its separate ceiling/floor mechanics):

$$Inventory\ Carrying\ Value = MIN(Cost, NRV)$$



$$Write\text{-}Down = MAX(0, Cost - NRV)$$

If NRV falls below cost, inventory is written down to NRV, and the loss is recognized immediately in the period identified — inventory is never written back up above original cost if NRV subsequently recovers under US GAAP, though IFRS permits reversal of a previously recognized write-down (up to the original cost) if circumstances that caused the write-down no longer exist, mirroring the asymmetric reversal treatment seen in fixed asset impairment discussed elsewhere in this material.

#### Lower of Cost or Market (LCM) — Legacy US GAAP for LIFO/Retail Method

For inventory still valued under LIFO or the retail inventory method, US GAAP retains the older LCM rule, which compares cost against "market" defined as replacement cost, bounded by a ceiling and floor:

$$Ceiling = NRV$$



$$Floor = NRV - Normal\ Profit\ Margin$$



$$Market = MEDIAN(Replacement\ Cost,\ Ceiling,\ Floor)$$



$$Inventory\ Carrying\ Value = MIN(Cost, Market)$$

This more complex three-way comparison reflects an older accounting tradition and applies only to the narrower population of LIFO/retail-method inventory that was carved out when the broader LCNRV simplification was adopted for FIFO/average-cost inventory.

### Why This Matters in MRP-Driven Environments

MRP systems generate purchase and production orders based on forecasted demand, planning parameters, and lot-sizing rules. When actual demand diverges from forecast — a common and expected occurrence — inventory can accumulate beyond what can be sold or consumed at a value covering its cost, particularly for:

- **Slow-moving items**: Inventory with declining but non-zero demand, where NRV may still exceed cost but at a shrinking margin.
- **Obsolete items**: Inventory for discontinued products, superseded engineering revisions, or products with no remaining demand — NRV may approach zero (scrap value only).
- **Excess inventory**: Quantities beyond any reasonable forecast horizon, often resulting from lot-sizing decisions, minimum order quantities, or forecast errors — NRV may remain at full market price, but the *quantity* exposed to eventual obsolescence risk grows the longer it remains unsold.

### Inventory Reserve Mechanics

Rather than writing down inventory value directly at the transaction level, ERP systems typically maintain a **contra-asset reserve account** (inventory obsolescence reserve, excess and obsolete reserve) that offsets the gross inventory value on the balance sheet without altering the underlying unit cost records used for ongoing transactions:

$$Net\ Inventory\ Reported = Gross\ Inventory\ at\ Cost - Inventory\ Reserve$$

This approach preserves the integrity of the underlying costing system (standard cost, actual cost, etc.) for ongoing transaction posting while still achieving the required balance sheet presentation at the lower of cost or NRV.

### Reserve Calculation and Aging-Based Policy

A common ERP-supported methodology ties reserve percentage to inventory aging — the longer inventory sits without movement, the higher the presumed obsolescence risk and the larger the reserve percentage applied:

$$Reserve\ Amount = \sum_i (Inventory\ Value_i \times Reserve\%_{aging\ bucket_i})$$

**Example aging policy** (illustrative, not a universal standard — actual policies are entity-specific and require judgment):

| Age Bucket | Reserve % |
| --- | --- |
| 0–90 days | 0% |
| 91–180 days | 10% |
| 181–365 days | 35% |
| 366+ days, no forecasted demand | 75–100% |

### Process Flow

```mermaid
flowchart TD
    A[Periodic Inventory Aging Analysis] --> B[Classify Items by Days Since Last Movement/Receipt]
    B --> C[Cross-Reference Against Forecasted/Open Demand]
    C --> D{Demand Exists for Quantity on Hand?}
    D -- Yes, within reasonable horizon --> E[No Reserve or Low Reserve]
    D -- No / Excess Quantity --> F[Apply Aging-Based Reserve Percentage]
    F --> G[Calculate NRV for Item - Selling Price Less Disposal Costs]
    G --> H{Cost vs NRV Comparison}
    H -- Cost <= NRV --> I[No Additional NRV-Driven Write-Down]
    H -- Cost > NRV --> J[Write Down to NRV]
    F --> K[Aggregate Reserve Requirement]
    J --> K
    K --> L[Compare to Existing Reserve Balance]
    L --> M{Reserve Adjustment Needed?}
    M -- Increase --> N[Post Additional Reserve Expense]
    M -- Decrease/Release --> O[Reverse Excess Reserve - Subject to Framework Rules]
    N --> P[Updated Balance Sheet Net Inventory Value]
    O --> P
```

### Worked Example — Aging-Based Reserve

**Scenario**: A company's inventory of a discontinued component shows the following aging profile at period-end:

| Age Bucket | Quantity | Unit Cost | Gross Value | Reserve % | Reserve Amount |
| --- | --- | --- | --- | --- | --- |
| 0–90 days | 50 | $20 | $1,000 | 0% | $0 |
| 91–180 days | 120 | $20 | $2,400 | 10% | $240 |
| 181–365 days | 300 | $20 | $6,000 | 35% | $2,100 |
| 366+ days | 200 | $20 | $4,000 | 100% | $4,000 |
| **Total** | **670** |  | **$13,400** |  | **$6,340** |

$$Net\ Inventory\ Value = \$13{,}400 - \$6{,}340 = \$7{,}060$$

**Prior period reserve balance**: $5,800

**Required adjustment**:

$$Reserve\ Adjustment = \$6{,}340 - \$5{,}800 = \$540\ (additional\ reserve\ expense)$$

**Journal entry**: Debit Inventory Reserve Expense $540 / Credit Inventory Reserve (contra-asset) $540 — increasing the cumulative reserve to $6,340 and reducing net reported inventory accordingly.

### NRV Comparison Example (Direct Write-Down)

**Scenario**: A finished good has a standard cost of $45/unit. Due to a market price decline, the current estimated selling price has fallen to $38/unit, with estimated selling costs (commission, freight) of $3/unit.

$$NRV = \$38 - \$3 = \$35$$



$$Cost\ (\$45) > NRV\ (\$35) \rightarrow Write\text{-}Down\ Required$$



$$Write\text{-}Down\ per\ Unit = \$45 - \$35 = \$10$$

For 500 units on hand:

$$Total\ Write\text{-}Down = 500 \times \$10 = \$5{,}000$$

This $5,000 write-down would typically be posted directly against inventory value (or through the reserve mechanism, depending on the ERP's configured approach) and recognized as a loss/expense in the current period — unlike a standard cost variance, this reflects a genuine external market condition rather than an internal production cost deviation, and under US GAAP this loss is not reversible even if the market price later recovers.

### Interaction with MRP Planning

Inventory reserve analysis often feeds back into MRP planning parameters, creating a feedback loop between financial accounting and operational planning:

$$Reserve\ Trend \rightarrow Signal\ for\ Review\ of\ Safety\ Stock,\ Lot\text{-}Sizing,\ and\ Forecast\ Accuracy$$

A chronically growing obsolescence reserve for a specific item family often indicates that MRP lot-sizing policies (minimum order quantities, fixed lot sizes) or forecast models are systematically generating more inventory than actual demand supports, making the reserve calculation a useful, if lagging, quality signal for planning parameter review — connecting financial reporting outcomes back to the supply lead time and safety stock topics covered elsewhere in this material.

### Module Implementation by ERP System

- **SAP S/4HANA**: Slow-moving/obsolete inventory analysis via inventory aging reports (`MB5B`, `MC.9`/`MC.5` and related range-of-coverage analyses); reserve postings typically executed through manual or semi-automated valuation adjustment processes, often supplemented by custom aging-bucket logic tailored to company policy, since the aging bucket percentages themselves are a judgment-based accounting policy choice rather than a system-delivered standard.
- **Oracle Fusion Cloud SCM**: Inventory valuation and obsolescence analysis available through Supply Chain Planning demand/inventory analytics combined with Cost Accounting adjustments for reserve posting.
- **Microsoft Dynamics 365 Supply Chain Management**: On-hand inventory aging reports combined with manual or Power BI-supplemented reserve calculation, since native automated aging-bucket reserve policy engines are less standardized out-of-box [Unverified — capability varies by version and configured extensions; verify against current Microsoft documentation].
- **NetSuite**: Inventory valuation reports combined with manual journal entries or SuiteScript-based automation for reserve calculation, since aging-bucket reserve policy is typically an organization-specific configuration rather than a native out-of-box feature.

Because reserve calculation methodology (aging buckets, percentages, NRV estimation approach) is fundamentally a company-specific accounting policy judgment rather than a standardized system calculation, most ERP platforms provide the underlying aging and valuation data but expect the specific reserve policy logic to be configured, customized, or supplemented with spreadsheet/BI tooling; validate against current vendor documentation for native capability in the specific version deployed.

### Common Pitfalls

- **Reserve Policy Not Systematically Applied**: Relying on ad hoc, subjective write-down decisions rather than a consistent, documented aging-based or NRV-based policy, creating audit risk and inconsistent period-over-period treatment.
- **Ignoring Open Demand Before Reserving**: Applying aging-based reserves purely on last-movement date without cross-referencing open sales orders, forecasts, or engineering bulletins indicating genuine future demand, over-reserving healthy inventory.
- **NRV Estimation Not Updated**: Using stale selling price assumptions in NRV calculations, understating required write-downs when market prices have declined further than the last review.
- **Reserve Release Not Permitted Under the Applicable Framework**: Reversing a US GAAP inventory write-down when demand later improves, which is not permitted under US GAAP even though it is under IFRS in defined circumstances — a common area of confusion in dual-reporting organizations.
- **Disconnected from MRP Parameter Review**: Treating the reserve calculation purely as a period-end accounting exercise without feeding the underlying obsolescence signal back into safety stock, lot-sizing, or forecast model review, allowing the same root causes to regenerate excess inventory indefinitely.

### Related Topics

- Inventory Valuation: FIFO, LIFO, Weighted Average, and Standard
- Safety Stock and Safety Time Calculation Methods
- Lot Sizing Policies in MRP (EOQ, Fixed Order Quantity, Lot-for-Lot)
- Financial Statements Under IFRS and US GAAP
- Fixed Asset Accounting and Depreciation Methods
- Demand Forecasting and Forecast Accuracy Measurement
- Excess and Obsolete Inventory Management
- Product Costing: Standard, Actual, and Average