## Inventory and Asset Metrics


### Overview

Inventory and asset metrics quantify how much capital a supply chain ties up in stock and physical assets, and how effectively that capital converts into service and revenue. In a tiered supply chain, where a focal firm (OEM or brand owner) sources from Tier-1, Tier-2, and Tier-3 suppliers, these metrics serve two purposes:

- **Node-level performance:** how efficiently each firm manages its own balance sheet, such as stock, plant, warehouses, and fleet.
- **Network-level performance:** how inventory, capacity, and cash are distributed across tiers, where buffers sit, and who funds them.

The metric families covered here are:

| Family | Question answered | Representative metrics |
| --- | --- | --- |
| Inventory efficiency | How fast does stock move? | Turnover, DIO, days/weeks of supply |
| Inventory effectiveness | Is the right stock available? | Fill rate, stockout rate, service level, inventory accuracy |
| Inventory health | How much stock is at risk? | Excess and obsolete (E&O) %, aging, shrinkage |
| Inventory economics | What does holding stock cost and earn? | Carrying cost, GMROI |
| Working capital | How quickly does cash cycle? | DSO, DPO, cash-to-cash cycle |
| Asset productivity | How well are fixed assets used? | Asset turnover, fixed asset turnover, ROA, ROIC, capacity utilization, OEE |
| Network structure | Where is stock held across tiers, and how resilient is it? | Echelon inventory, bullwhip ratio, time-to-survive |

### Why These Metrics Matter in Tiered Structures

1. **Capital is distributed across tiers.** Each tier carries inventory and assets on its own balance sheet. Pushing stock upstream improves the focal firm's reported turns but may raise total chain cost, which reappears in supplier pricing.
2. **Demand distortion amplifies upstream.** Order variability tends to grow at each upstream tier (the bullwhip effect), inflating safety stock requirements at Tier-2 and Tier-3.
3. **Visibility decreases with depth.** Tier-1 data is usually available through contracts and EDI/portal integrations. Tier-2 and Tier-3 inventory and capacity data are often incomplete.
4. **Ownership boundaries are blurry.** Consignment, vendor-managed inventory (VMI), tolling, and bonded stock change which entity reports inventory, which affects every ratio.

**Key Points**

- A metric is only comparable across nodes when its definition (numerator, denominator, averaging period, valuation basis) is standardized.
- Optimizing one node's ratio in isolation can degrade the network (for example, shifting inventory to suppliers).
- Efficiency metrics (turnover) must be paired with effectiveness metrics (fill rate) so that cost reduction is not achieved by sacrificing service.

### Metric Taxonomy

```mermaid
flowchart TD
    A[Inventory and Asset Metrics] --> B[Inventory Metrics]
    A --> C[Working Capital Metrics]
    A --> D[Asset Metrics]
    A --> E[Network and Tier Metrics]

    B --> B1[Efficiency: Turnover, DIO, Days of Supply]
    B --> B2[Effectiveness: Fill Rate, Stockout Rate, Accuracy]
    B --> B3[Health: E and O, Aging, Shrinkage]
    B --> B4[Economics: Carrying Cost, GMROI]

    C --> C1[DSO]
    C --> C2[DPO]
    C --> C3[Cash-to-Cash Cycle]

    D --> D1[Asset Turnover]
    D --> D2[Fixed Asset Turnover]
    D --> D3[ROA and ROIC]
    D --> D4[Capacity Utilization and OEE]

    E --> E1[Echelon Inventory]
    E --> E2[Bullwhip Ratio]
    E --> E3[Time to Survive and Recover]
    E --> E4[Tier Visibility Coverage]
```

### Core Inventory Metrics

#### Inventory Turnover

Inventory turnover measures how many times inventory is sold and replaced in a period.

$$\text{Inventory Turnover} = \frac{\text{COGS}}{\text{Average Inventory}}$$

Average inventory is typically $\frac{\text{Beginning} + \text{Ending}}{2}$. For seasonal businesses, an average of monthly or weekly snapshots reduces distortion.

- **Higher** turnover generally indicates leaner stock but may signal stockout risk.
- **Lower** turnover generally indicates excess stock, slow movers, or protective buffering.
- Use COGS (not revenue) in the numerator so that numerator and denominator are both at cost. Using revenue inflates turns by the margin.

#### Days Inventory Outstanding (DIO)

$$\text{DIO} = \frac{\text{Average Inventory}}{\text{COGS}} \times 365 = \frac{365}{\text{Inventory Turnover}}$$

DIO converts turnover into time. Some firms use 360 days, or 90/30 for quarters or months. The convention must be fixed across tiers when comparing.

#### Days of Supply and Weeks of Supply

Days of supply is a forward-looking measure based on expected demand rather than historical COGS:

$$\text{Days of Supply} = \frac{\text{On-hand Inventory (units)}}{\text{Average Daily Forecast Demand (units)}}$$



$$\text{Weeks of Supply} = \frac{\text{Days of Supply}}{7}$$

Days of supply is preferred operationally (planning and replenishment), while DIO is preferred financially (reporting and benchmarking).

#### Inventory-to-Sales Ratio

$$\text{Inventory-to-Sales} = \frac{\text{Average Inventory Value}}{\text{Net Sales}}$$

This ratio is common in retail and distribution, where it is used as a quick health check against industry norms.

#### Inventory Carrying Cost

$$\text{Carrying Cost} = \text{Average Inventory Value} \times (r_{capital} + r_{storage} + r_{service} + r_{risk})$$

| Component | Examples |
| --- | --- |
| Capital cost ($r_{capital}$) | Cost of capital or WACC, financing interest |
| Storage cost ($r_{storage}$) | Rent, utilities, handling, racking |
| Service cost ($r_{service}$) | Insurance, taxes |
| Risk cost ($r_{risk}$) | Obsolescence, shrinkage, damage, deterioration |

Total annual carrying rates are often quoted in the range of 15% to 30% of inventory value, but the rate is highly industry- and firm-specific [Inference: treat any quoted range as an illustrative starting point, not a benchmark].

#### Inventory Accuracy and Cycle Count Accuracy

$$\text{Inventory Accuracy} = \frac{\text{Count Records Matching Physical Count}}{\text{Total Records Counted}} \times 100\%$$

Define the tolerance explicitly (exact match, ±1 unit, or ±2% of value). High accuracy is a prerequisite for reliable planning, ATP/CTP promising, and automated replenishment.

#### Service-Level Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Cycle Service Level (Type 1) | Probability of no stockout during a replenishment cycle | $\Phi(z)$ for normally distributed lead-time demand |
| Fill Rate (Type 2) | Fraction of demand (units) met directly from stock | Usually more meaningful to customers |
| Line Fill Rate | Order lines shipped complete ÷ lines ordered | Common in distribution |
| Stockout Rate | Stockout events or lost-sale occasions ÷ demand occasions | Track by SKU class |
| Backorder Rate | Backordered lines ÷ total lines | Indicates deferral rather than loss |
| Perfect Order Rate | Product of on-time, in-full, damage-free, and document-accurate rates | Multiplicative, so it falls quickly |

For normally distributed demand over lead time with standard deviation $\sigma_L$, order quantity $Q$, and safety factor $z$, the expected fill rate is approximated by:

$$\beta \approx 1 - \frac{\sigma_L \, G(z)}{Q}$$

where $G(z)$ is the standard normal loss function, $G(z) = \phi(z) - z\,[1 - \Phi(z)]$.

#### Safety Stock Coverage

With fixed lead time $L$ and daily demand standard deviation $\sigma_d$:

$$SS = z \, \sigma_d \sqrt{L}$$

With variable lead time (standard deviation $\sigma_L$ in days) and mean daily demand $\bar{d}$:

$$SS = z \sqrt{L\,\sigma_d^2 + \bar{d}^2\,\sigma_L^2}$$

**Example**

A component has $\sigma_d = 40$ units/day, $L = 9$ days, and a target cycle service level of 95% ($z \approx 1.65$):

$$SS = 1.65 \times 40 \times \sqrt{9} = 1.65 \times 120 = 198 \text{ units}$$

If supplier lead-time variability is added with $\bar{d} = 500$ units/day and $\sigma_L = 2$ days:

$$SS = 1.65\sqrt{9 \times 1600 + 250000 \times 4} = 1.65\sqrt{1{,}014{,}400} \approx 1.65 \times 1007.2 \approx 1662 \text{ units}$$

The example shows how lead-time variability, which is often driven by upstream tiers, can dominate safety stock requirements.

#### Excess and Obsolete (E&O) and Aging

$$\text{E\&O Ratio} = \frac{\text{Value of Excess and Obsolete Inventory}}{\text{Total Inventory Value}} \times 100\%$$

Excess is typically defined as stock beyond a threshold of forecast demand coverage (for example, more than 12 months of supply), and obsolete as stock with no forecast demand or a discontinued item. Thresholds are policy choices.

Aging analysis groups inventory value by time since receipt or last movement, such as 0–30, 31–90, 91–180, 181–365, and over 365 days.

```sql
-- PostgreSQL syntax; date arithmetic varies by database
SELECT
  sku_id,
  SUM(CASE WHEN age_days <= 30  THEN on_hand_value ELSE 0 END) AS bucket_0_30,
  SUM(CASE WHEN age_days BETWEEN 31 AND 90  THEN on_hand_value ELSE 0 END) AS bucket_31_90,
  SUM(CASE WHEN age_days BETWEEN 91 AND 180 THEN on_hand_value ELSE 0 END) AS bucket_91_180,
  SUM(CASE WHEN age_days BETWEEN 181 AND 365 THEN on_hand_value ELSE 0 END) AS bucket_181_365,
  SUM(CASE WHEN age_days > 365 THEN on_hand_value ELSE 0 END) AS bucket_365_plus
FROM (
  SELECT sku_id,
         on_hand_qty * unit_cost AS on_hand_value,
         (CURRENT_DATE - receipt_date) AS age_days
  FROM inventory_lots
  WHERE on_hand_qty > 0
) t
GROUP BY sku_id;
```

#### Shrinkage

$$\text{Shrinkage Rate} = \frac{\text{Book Inventory} - \text{Physical Inventory}}{\text{Book Inventory}} \times 100\%$$

Shrinkage covers theft, damage, administrative error, and vendor fraud. It is particularly relevant at distribution and retail nodes.

#### Gross Margin Return on Inventory Investment (GMROI)

$$\text{GMROI} = \frac{\text{Gross Margin}}{\text{Average Inventory at Cost}}$$

GMROI states how many currency units of gross margin are earned per unit of inventory investment. A value above 1.0 means the inventory generates more margin than its cost, though firms generally need a value well above 1.0 to cover operating and carrying costs.

#### Little's Law

For a stable flow system, the average inventory (WIP) $I$, throughput $\lambda$, and average flow time $W$ are related by:

$$I = \lambda \, W$$

This identity explains why shortening flow time (cycle time, lead time) lowers inventory at constant throughput. It applies at every tier and also to the chain as a whole.

### Working Capital and Cash Metrics

$$\text{DSO} = \frac{\text{Average Accounts Receivable}}{\text{Revenue}} \times 365$$



$$\text{DPO} = \frac{\text{Average Accounts Payable}}{\text{COGS}} \times 365$$



$$\text{Cash-to-Cash Cycle} = \text{DIO} + \text{DSO} - \text{DPO}$$

The cash-to-cash (C2C) cycle is the number of days between paying suppliers and collecting from customers. In a tiered network:

- A focal firm that extends DPO (pays Tier-1 later) shortens its C2C but lengthens the Tier-1 firm's C2C, increasing Tier-1's financing cost, which can resurface in price or risk.
- Supply chain finance (SCF) programs let upstream tiers monetize receivables earlier at the buyer's credit rating, which can reduce chain-wide financing cost.

### Asset Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Total Asset Turnover | $\frac{\text{Revenue}}{\text{Average Total Assets}}$ | Revenue generated per unit of assets |
| Fixed Asset Turnover | $\frac{\text{Revenue}}{\text{Average Net Fixed Assets}}$ | Productivity of plant, equipment, and facilities |
| Return on Assets (ROA) | $\frac{\text{Net Income}}{\text{Average Total Assets}}$ | Profit per unit of assets |
| ROIC | $\frac{\text{NOPAT}}{\text{Invested Capital}}$ | Return on capital that funds operations |
| Return on Working Capital | $\frac{\text{Operating Profit}}{\text{Net Working Capital}}$ | Profit relative to working-capital funding |
| Capacity Utilization | $\frac{\text{Actual Output}}{\text{Design or Effective Capacity}}$ | Share of capacity in use |
| Warehouse Space Utilization | $\frac{\text{Occupied Storage Positions}}{\text{Available Storage Positions}}$ | Storage density and slotting efficiency |
| Fleet Utilization | $\frac{\text{Loaded or Productive Hours}}{\text{Available Hours}}$ | Transportation asset productivity |

#### Overall Equipment Effectiveness (OEE)

$$\text{OEE} = \text{Availability} \times \text{Performance} \times \text{Quality}$$

- **Availability** = run time ÷ planned production time
- **Performance** = (ideal cycle time × total count) ÷ run time
- **Quality** = good count ÷ total count

OEE is typically measured at Tier-1 through Tier-3 manufacturing plants. A low OEE at an upstream tier often explains persistent lead-time variability and buffer inflation downstream.

#### DuPont View of Asset Productivity

$$\text{ROA} = \underbrace{\frac{\text{Net Income}}{\text{Revenue}}}_{\text{Margin}} \times \underbrace{\frac{\text{Revenue}}{\text{Average Total Assets}}}_{\text{Asset Turnover}}$$

This decomposition shows whether low ROA stems from thin margins or from idle assets and excess stock.

### Multi-Echelon and Tier-Specific Metrics

#### Installation Stock vs Echelon Stock

- **Installation stock:** inventory physically at a single node.
- **Echelon stock:** inventory at a node plus all downstream inventory it supports (including in-transit), expressed in consistent end-item equivalents.

$$IP_k^{ech} = \text{On-hand}_k + \text{In-transit to } k + \sum_{j \in \text{downstream}(k)} \text{Stock}_j - \text{Backorders}$$

Echelon-based policies avoid double counting and allow more coordinated base-stock decisions across tiers.

#### Echelon Days of Supply

$$\text{Echelon DoS}_k = \frac{\text{Echelon Stock}_k \text{ (end-item equivalents)}}{\text{Final Customer Daily Demand}}$$

Each firm's DIO uses its own COGS base, so simply summing DIO across tiers is not rigorous. Converting each tier's stock to a common demand basis (final customer demand) gives a comparable chain-level view.

#### Bullwhip Ratio

$$BW_k = \frac{\text{Var}(\text{Orders placed by tier } k)}{\text{Var}(\text{Demand observed by tier } k)}$$

A value above 1 indicates amplification. Common drivers include demand signal processing (forecast updating), order batching, rationing and shortage gaming, and price fluctuations.

**Example**

| Tier | Variance of demand received | Variance of orders placed | $BW_k$ |
| --- | --- | --- | --- |
| OEM | 100 | 150 | 1.5 |
| Tier-1 | 150 | 260 | 1.7 |
| Tier-2 | 260 | 480 | 1.8 |

Cumulatively, upstream order variance is $480 / 100 = 4.8$ times end demand variance (illustrative values), which would translate into much larger safety stock at upstream tiers.

#### Time to Survive and Time to Recover

These resilience metrics come from published supply-chain risk-exposure methodologies:

- **Time to Recover (TTR):** how long a supply node (supplier site, lane, or facility) takes to return to full function after a disruption.
- **Time to Survive (TTS):** how long the chain can keep matching supply to demand, using inventory buffers and alternative sources, after that node fails.

A node is considered high risk when $TTR > TTS$. Inventory metrics feed TTS directly. For example, days of supply of a critical Tier-3 material at downstream nodes sets a floor on TTS for that material.

#### Tier Visibility Coverage

$$\text{Visibility Coverage}_k = \frac{\text{Spend or Parts Covered by Tier } k \text{ Data}}{\text{Total Spend or Parts at Tier } k}$$

This measures how much of each tier is visible with usable inventory, capacity, and status data. Low coverage means the other metrics are computed on incomplete data.

### Tiered Inventory Flow and Metric Measurement Points

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 340" width="960" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Tiered Inventory Buffers and Metric Points (svg_diagram)</title>
<rect x="0" y="0" width="960" height="340" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Tiered Inventory Buffers and Metric Points (svg_diagram)</text>
<rect x="20" y="60" width="160" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="100" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Tier-3</text>
<text x="100" y="118" text-anchor="middle" font-size="12" fill="#0f172a">Raw Materials</text>
<rect x="210" y="60" width="160" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="290" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Tier-2</text>
<text x="290" y="118" text-anchor="middle" font-size="12" fill="#0f172a">Components</text>
<rect x="400" y="60" width="160" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="480" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Tier-1</text>
<text x="480" y="118" text-anchor="middle" font-size="12" fill="#0f172a">Modules / Subassemblies</text>
<rect x="590" y="60" width="160" height="90" rx="8" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="670" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">OEM</text>
<text x="670" y="118" text-anchor="middle" font-size="12" fill="#0f172a">Focal Firm</text>
<rect x="780" y="60" width="160" height="90" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="860" y="98" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Distribution</text>
<text x="860" y="118" text-anchor="middle" font-size="12" fill="#0f172a">and Customer</text>
<line x1="182" y1="90" x2="208" y2="90" stroke="#1e3a8a" stroke-width="2" marker-end="url(#matArrow)" />
<line x1="372" y1="90" x2="398" y2="90" stroke="#1e3a8a" stroke-width="2" marker-end="url(#matArrow)" />
<line x1="562" y1="90" x2="588" y2="90" stroke="#1e3a8a" stroke-width="2" marker-end="url(#matArrow)" />
<line x1="752" y1="90" x2="778" y2="90" stroke="#1e3a8a" stroke-width="2" marker-end="url(#matArrow)" />
<line x1="208" y1="125" x2="182" y2="125" stroke="#b45309" stroke-width="2" marker-end="url(#ordArrow)" />
<line x1="398" y1="125" x2="372" y2="125" stroke="#b45309" stroke-width="2" marker-end="url(#ordArrow)" />
<line x1="588" y1="125" x2="562" y2="125" stroke="#b45309" stroke-width="2" marker-end="url(#ordArrow)" />
<line x1="778" y1="125" x2="752" y2="125" stroke="#b45309" stroke-width="2" marker-end="url(#ordArrow)" />
<rect x="20" y="175" width="160" height="105" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="30" y="197" font-size="11" fill="#0f172a">Raw material DIO</text>
<text x="30" y="217" font-size="11" fill="#0f172a">Supplier OTIF</text>
<text x="30" y="237" font-size="11" fill="#0f172a">Capacity utilization</text>
<text x="30" y="257" font-size="11" fill="#0f172a">Lead-time variability</text>
<rect x="210" y="175" width="160" height="105" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="220" y="197" font-size="11" fill="#0f172a">WIP + FG DIO</text>
<text x="220" y="217" font-size="11" fill="#0f172a">Inventory accuracy</text>
<text x="220" y="237" font-size="11" fill="#0f172a">OEE</text>
<text x="220" y="257" font-size="11" fill="#0f172a">Bullwhip ratio</text>
<rect x="400" y="175" width="160" height="105" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="410" y="197" font-size="11" fill="#0f172a">VMI / consignment stock</text>
<text x="410" y="217" font-size="11" fill="#0f172a">Fill rate to OEM</text>
<text x="410" y="237" font-size="11" fill="#0f172a">Asset turnover</text>
<text x="410" y="257" font-size="11" fill="#0f172a">C2C cycle</text>
<rect x="590" y="175" width="160" height="105" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="600" y="197" font-size="11" fill="#0f172a">DIO, GMROI, C2C</text>
<text x="600" y="217" font-size="11" fill="#0f172a">E and O ratio</text>
<text x="600" y="237" font-size="11" fill="#0f172a">Perfect order rate</text>
<text x="600" y="257" font-size="11" fill="#0f172a">Time to survive</text>
<rect x="780" y="175" width="160" height="105" rx="6" fill="#f8fafc" stroke="#64748b" />
<text x="790" y="197" font-size="11" fill="#0f172a">Days of supply</text>
<text x="790" y="217" font-size="11" fill="#0f172a">Stockout rate</text>
<text x="790" y="237" font-size="11" fill="#0f172a">Warehouse utilization</text>
<text x="790" y="257" font-size="11" fill="#0f172a">Shrinkage</text>
<text x="20" y="312" font-size="12" fill="#1e3a8a">Blue arrows (top): material flow downstream</text>
<text x="400" y="312" font-size="12" fill="#b45309">Orange arrows (bottom): orders and demand signals upstream</text>
</svg>

### Worked Example: Focal Firm Metrics

Assume a focal firm (annual figures in millions of USD):

| Item | Value |
| --- | --- |
| Revenue | $600 |
| COGS | $480 |
| Average inventory | $80 |
| Average receivables | $76 |
| Average payables | $66 |
| Average total assets | $400 |
| Average net fixed assets | $150 |
| Net income | $30 |
| Carrying cost rate | 22% |

**Calculations**

- Inventory turnover = $480 / 80 = 6.0$
- DIO = $365 / 6.0 \approx 60.8$ days
- Weeks of supply (historical basis) $\approx 60.8 / 7 \approx 8.7$
- Inventory-to-sales = $80 / 600 \approx 0.133$
- DSO = $(76 / 600) \times 365 \approx 46.2$ days
- DPO = $(66 / 480) \times 365 \approx 50.2$ days
- C2C = $60.8 + 46.2 - 50.2 \approx 56.9$ days (computed from unrounded values)
- GMROI = $(600 - 480) / 80 = 1.5$
- Asset turnover = $600 / 400 = 1.5$
- Fixed asset turnover = $600 / 150 = 4.0$
- ROA = $30 / 400 = 7.5\%$
- Annual carrying cost = $80 \times 0.22 = \$17.6$ million

**Perfect order rate (illustrative):** with on-time 95%, in-full 96%, damage-free 99%, and documentation-accurate 98%:

$$0.95 \times 0.96 \times 0.99 \times 0.98 \approx 0.885$$

So individual components in the high 90s still yield a perfect order rate of about 88.5%.

#### Reference Implementation

```python
from dataclasses import dataclass

@dataclass
class Snapshot:
    revenue: float
    cogs: float
    avg_inventory: float
    avg_receivables: float
    avg_payables: float
    avg_total_assets: float
    avg_net_fixed_assets: float
    net_income: float
    carrying_rate: float = 0.22

def compute_metrics(s: Snapshot, days: int = 365) -> dict:
    turnover = s.cogs / s.avg_inventory
    dio = s.avg_inventory / s.cogs * days
    dso = s.avg_receivables / s.revenue * days
    dpo = s.avg_payables / s.cogs * days
    return {
        "inventory_turnover": turnover,
        "dio": dio,
        "dso": dso,
        "dpo": dpo,
        "cash_to_cash": dio + dso - dpo,
        "gmroi": (s.revenue - s.cogs) / s.avg_inventory,
        "asset_turnover": s.revenue / s.avg_total_assets,
        "fixed_asset_turnover": s.revenue / s.avg_net_fixed_assets,
        "roa": s.net_income / s.avg_total_assets,
        "carrying_cost": s.avg_inventory * s.carrying_rate,
    }

snap = Snapshot(
    revenue=600.0, cogs=480.0, avg_inventory=80.0,
    avg_receivables=76.0, avg_payables=66.0,
    avg_total_assets=400.0, avg_net_fixed_assets=150.0,
    net_income=30.0,
)
m = compute_metrics(snap)
print(f"Inventory turnover    : {m['inventory_turnover']:.2f}x")
print(f"DIO                   : {m['dio']:.2f} days")
print(f"DSO                   : {m['dso']:.2f} days")
print(f"DPO                   : {m['dpo']:.2f} days")
print(f"Cash-to-cash          : {m['cash_to_cash']:.2f} days")
print(f"GMROI                 : {m['gmroi']:.2f}")
print(f"Asset turnover        : {m['asset_turnover']:.2f}x")
print(f"Fixed asset turnover  : {m['fixed_asset_turnover']:.2f}x")
print(f"ROA                   : {m['roa'] * 100:.2f}%")
print(f"Carrying cost (USD M) : {m['carrying_cost']:.2f}")
```

**Output**



```
Inventory turnover    : 6.00x
DIO                   : 60.83 days
DSO                   : 46.23 days
DPO                   : 50.19 days
Cash-to-cash          : 56.88 days
GMROI                 : 1.50
Asset turnover        : 1.50x
Fixed asset turnover  : 4.00x
ROA                   : 7.50%
Carrying cost (USD M) : 17.60
```

Exact formatting may vary slightly across Python versions and platforms for edge-case rounding.

### Tier-Level Comparison

Illustrative values for one chain (annual, USD millions):

| Node | Average inventory | COGS | DIO (days) |
| --- | --- | --- | --- |
| OEM | $80 | $480 | 60.8 |
| Tier-1 | $28 | $250 | 40.9 |
| Tier-2 | $22 | $120 | 66.9 |
| Tier-3 | $15 | $60 | 91.3 |

**Reading the table**

- The OEM's DIO of 60.8 days understates the stock supporting its demand, because meaningful buffers sit at Tier-2 and Tier-3.
- Upstream tiers often hold more days of stock because of longer lead times, larger lot sizes, and amplified demand variability, though patterns vary by industry [Inference].
- DIO values across tiers are not additive because each uses a different COGS base. For a chain-wide view, convert stock to end-item equivalents and divide by final demand (Echelon DoS).

### Data Architecture and Sources

| Metric group | Typical sources | Common integration mechanisms |
| --- | --- | --- |
| Inventory levels, aging, accuracy | ERP, WMS, MES | Database extracts, APIs, event streams |
| Supplier-held or consigned stock | Supplier portals, VMI systems | EDI 846 (Inventory Inquiry/Advice), API, flat files |
| Point-of-sale and channel demand | Retailer or distributor feeds | EDI 852 (Product Activity Data) |
| In-transit stock | TMS, carrier visibility platforms | EDI 856 (Advance Ship Notice), carrier APIs |
| Financial metrics (DSO, DPO, assets) | General ledger, AR/AP subledgers | ERP financial modules, data warehouse |
| Asset utilization, OEE | MES, SCADA, IoT sensors | Time-series historians, MQTT/OPC-UA gateways |

**Design considerations**

1. **Common metric dictionary:** fix formulas, time basis (365 vs 360 days), averaging method, and valuation (standard cost, FIFO, weighted average).
2. **Master data harmonization:** align SKU identifiers, units of measure, and bill-of-materials mappings across tiers so that echelon roll-ups are valid.
3. **Latency tiers:** operational metrics (days of supply, stockouts) need daily or intraday refresh; financial ratios can be monthly or quarterly.
4. **Snapshot vs flow data:** inventory is a stock (point in time), and turnover requires flows, so maintain periodic snapshots to compute proper averages.
5. **Alerting:** set threshold bands (for example, days of supply below a minimum or above a maximum) by ABC/XYZ segment rather than a single global target.

### Segmentation and Target Setting

- **ABC analysis** classifies items by value contribution (A = highest value). A items usually warrant tighter control and higher service levels.
- **XYZ analysis** classifies items by demand variability (X = stable, Z = erratic).
- **Combining ABC and XYZ** yields policies, such as low safety stock and high turns for AX items versus make-to-order or postponement for CZ items.
- Targets should be set per segment and per tier, reflecting lead time, criticality, and substitutability.

### Common Pitfalls

1. **Gaming through cost shifting:** improving own DIO by forcing suppliers to hold buffer stock, or by extending DPO, does not remove cost from the chain.
2. **Mixing bases:** using revenue instead of COGS for turnover, or mixing period-end and average inventory, makes tiers incomparable.
3. **Ignoring seasonality:** a year-end snapshot can understate or overstate typical inventory.
4. **Single-metric optimization:** pushing turnover without monitoring fill rate and stockout rate can raise lost sales and expediting costs.
5. **Valuation distortions:** costing method, currency translation, and transfer pricing change reported inventory value without any change in physical stock.
6. **Incomplete upstream data:** metrics for Tier-2 and Tier-3 based on partial visibility can be misleading, so report visibility coverage alongside them.
7. **Assuming benchmarks transfer:** target values from one industry or tier role (distributor, assembler, process manufacturer) may not apply to another.

### Governance and Continuous Improvement

- Assign metric owners per node and tier with a defined review cadence (for example, weekly operational reviews, monthly S&OP, quarterly executive review).
- Use sales and operations planning (S&OP) to reconcile inventory targets with service and financial goals.
- Include inventory and asset metrics in supplier scorecards and contract terms (for example, VMI min/max levels, consignment ownership transfer points).
- Run root-cause analysis on outliers: aging stock, repeated stockouts, low OEE, and large bullwhip ratios.

**Conclusion**

Inventory and asset metrics are most useful when they are defined consistently, measured with enough granularity to reveal where capital and buffers actually sit, and balanced against service and resilience measures. In tiered structures the focal firm's own ratios tell only part of the story. Echelon-based measures, bullwhip analysis, cash-cycle comparisons across tiers, and visibility coverage together give a more reliable picture of network performance.

**Related Topics**

- Multi-Echelon Inventory Optimization (base-stock and (s, S) policies)
- Bullwhip Effect Mitigation and Information Sharing
- Supply Chain Finance and Working Capital Optimization
- Vendor-Managed Inventory and Consignment Models
- Supply Chain Risk Exposure (Time to Survive and Time to Recover analysis)
- Perfect Order and Delivery Performance Metrics
- ABC/XYZ Segmentation and Differentiated Service Policies
- Warehouse and Transportation Productivity Metrics
- SCOR Model Performance Attributes (Reliability, Responsiveness, Agility, Costs, Asset Management Efficiency)
- Supplier Scorecards and Tier-N Visibility Programs