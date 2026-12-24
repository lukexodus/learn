## Fast Moving Consumer Goods Distribution Tiers


### Overview and Scope

Fast Moving Consumer Goods (FMCG) are high-volume, low-unit-value, frequently purchased products with short replenishment cycles and, often, short shelf lives. Examples are packaged food, beverages, home care, personal care, and over-the-counter health products. Distribution tiers are the sequence of intermediaries and facilities that move these products from the manufacturer to millions of purchase points. Each tier takes inventory, bears working-capital cost, provides service such as breaking bulk and delivery, and earns a margin or fee for doing so.

The structure follows from three conditions. Unit margins are thin, so cost-to-serve has to be very low. Demand is fragmented across a huge and often informal outlet universe. Product freshness (expiry, FEFO rotation) and promotions force fast, accurate flow. A distribution architecture is therefore a trade-off among reach (how many outlets), responsiveness (service level and lead time), cost, and control (visibility, price integrity, traceability).

Terms used throughout:

- **Primary sales:** manufacturer to its first-tier buyer (distributor, retailer DC, or wholesaler).
- **Secondary sales:** the first-tier buyer to the next tier (usually retailers or sub-distributors).
- **Tertiary sales:** retailer to shopper (point-of-sale data).
- **Route-to-market (RTM):** the full set of channels, tiers, and commercial rules a manufacturer uses to reach shoppers.
- **Numeric distribution (ND) and weighted distribution (WD):** the share of outlets, and of category volume, that stock a product (defined formally below).
- **FEFO:** First-Expired-First-Out, a stock-picking rule that releases the earliest-expiring batch first.

**Key Points**

- Tiers exist because **breaking bulk, credit, and local delivery** are cheaper to provide through specialists than through a single manufacturer network. They persist only while each tier's value-add exceeds its margin.
- The tier count (echelons) differs by market and channel. Large modern-trade retailers are often served directly, while fragmented traditional trade is served through two or more intermediary tiers.
- **Information distortion compounds across tiers**, so order variability amplifies upstream (the bullwhip effect). Promotions and period-end targets make this worse.
- Distributor economics depend on **drop size, route density, and working-capital turns**. A distributor margin that looks adequate can fail to cover cost-to-serve.
- **Primary-versus-secondary sales visibility** is the central control problem. Without it, manufacturers overload the channel or miss real consumer demand.
- Tier design is a continuous optimization. Digital ordering, quick commerce, and retailer consolidation keep compressing or reshaping tiers.

### Tier Anatomy

(svg_diagram) The following diagram shows a generic FMCG tier structure with its primary channel flows. Specific markets drop, add, or merge tiers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, sans-serif" font-size="13">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#111111">FMCG Distribution Tiers (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" rx="6" fill="#eaf1fb" stroke="#334466" />
<text x="80" y="76" text-anchor="middle" fill="#111111">Manufacturing</text>
<text x="80" y="94" text-anchor="middle" fill="#111111">plants, co-packers</text>
<rect x="170" y="50" width="120" height="60" rx="6" fill="#eaf1fb" stroke="#334466" />
<text x="230" y="76" text-anchor="middle" fill="#111111">Mother / regional</text>
<text x="230" y="94" text-anchor="middle" fill="#111111">DC or depot</text>
<rect x="320" y="50" width="120" height="60" rx="6" fill="#fdf3e1" stroke="#664422" />
<text x="380" y="76" text-anchor="middle" fill="#111111">Distributor /</text>
<text x="380" y="94" text-anchor="middle" fill="#111111">super-stockist</text>
<rect x="470" y="50" width="120" height="60" rx="6" fill="#fdf3e1" stroke="#664422" />
<text x="530" y="76" text-anchor="middle" fill="#111111">Wholesaler /</text>
<text x="530" y="94" text-anchor="middle" fill="#111111">sub-distributor</text>
<rect x="620" y="50" width="120" height="60" rx="6" fill="#e9f6ec" stroke="#225533" />
<text x="680" y="76" text-anchor="middle" fill="#111111">General trade</text>
<text x="680" y="94" text-anchor="middle" fill="#111111">retail outlets</text>
<line x1="140" y1="80" x2="168" y2="80" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="290" y1="80" x2="318" y2="80" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="440" y1="80" x2="468" y2="80" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="590" y1="80" x2="618" y2="80" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="620" y="170" width="120" height="60" rx="6" fill="#e9f6ec" stroke="#225533" />
<text x="680" y="196" text-anchor="middle" fill="#111111">Modern trade</text>
<text x="680" y="214" text-anchor="middle" fill="#111111">DCs and stores</text>
<path d="M230,110 L230,200 L618,200" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="425" y="193" text-anchor="middle" fill="#111111" font-size="12">Key-account direct supply</text>
<rect x="620" y="260" width="120" height="60" rx="6" fill="#e9f6ec" stroke="#225533" />
<text x="680" y="286" text-anchor="middle" fill="#111111">E-commerce and</text>
<text x="680" y="304" text-anchor="middle" fill="#111111">quick commerce</text>
<path d="M200,110 L200,290 L618,290" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="410" y="283" text-anchor="middle" fill="#111111" font-size="12">Online fulfilment (3PL, dark stores)</text>
<rect x="620" y="330" width="120" height="50" rx="6" fill="#e9f6ec" stroke="#225533" />
<text x="680" y="360" text-anchor="middle" fill="#111111">DSD stores</text>
<path d="M80,110 L80,355 L618,355" fill="none" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="350" y="348" text-anchor="middle" fill="#111111" font-size="12">Direct store delivery (snacks, beverages, bakery)</text>
<text x="380" y="408" text-anchor="middle" fill="#111111" font-size="12">Primary: manufacturer to first-tier buyer | Secondary: distributor to retailer | Tertiary: retailer to shopper</text>
</svg>

The same structure as a flow, with the replenishment direction made explicit:

```mermaid
flowchart LR
    P["Plants and co-packers"] --> M["Mother DC"]
    M --> R["Regional DC or depot"]
    R --> D["Distributor or super-stockist"]
    D --> W["Wholesaler or sub-distributor"]
    D --> GT["General trade outlets via sales routes"]
    W --> GT
    R --> MT["Modern trade DCs and stores"]
    R --> EC["E-commerce and dark stores"]
    P --> DSD["Direct store delivery fleet"]
    DSD --> RET["Retail outlets"]
    GT --> C["Shopper"]
    MT --> C
    EC --> C
    RET --> C
```

#### Tier Roles

| Tier | Typical owner | Core functions | Typical inventory held (illustrative) | Primary risk |
| --- | --- | --- | --- | --- |
| Manufacturing plant / co-packer | Manufacturer or contract manufacturer | Production, quality release, finished goods staging | Finished goods days of cover tied to production cycle | Production-plan rigidity |
| Mother DC / central warehouse | Manufacturer or 3PL | Bulk consolidation, national buffer, export/inbound cross-dock | Several days to a few weeks | Capital tied in national buffer |
| Regional DC / depot | Manufacturer, 3PL, or sometimes the distributor | Regional buffer, FEFO pick, line-haul break-down | About one to two weeks | Network imbalance across regions |
| Distributor / super-stockist | Independent business (franchise-like) | Local stock, credit to retailers, delivery, claims handling | Often one to three weeks | Working capital, thin margin, claims delays |
| Sub-distributor / redistribution stockist / wholesaler | Independent | Bulk break into small lots, serve outlets the distributor does not reach cost-effectively | Days to a couple of weeks | Credit exposure to small outlets |
| Retail outlet (traditional or modern) | Independent or chain | Shelf, assortment, price to shopper | Days to weeks, varies by format | Space, cash flow, stock-outs |
| E-commerce / quick-commerce operator | Marketplace or retailer | Order aggregation, picking, last-mile | Hours to days at dark-store level | Fill rate and perishability |

Inventory figures above are illustrative orders of magnitude, not benchmarks. Actual values depend on category, shelf life, geography, and service targets.

### Channel Archetypes and Tier Count

The number of echelons between manufacturer and shopper differs by channel:

| Channel | Typical tiers between manufacturer and outlet | Distinguishing features |
| --- | --- | --- |
| Modern trade (hypermarket, supermarket, convenience chains) | 0 to 1 (retailer DC receives directly, sometimes via a consolidator) | EDI ordering, negotiated trade terms, scan-based or planogram-driven, centralized retailer replenishment |
| General / traditional trade (independent shops, kiosks, market stalls) | 1 to 3 (distributor, sub-distributor, wholesaler) | Many small outlets, cash or short credit, frequent small drops, visit-based ordering |
| Wholesale / cash-and-carry | 0 to 1 | Outlets and institutions buy in bulk and pick up |
| Foodservice / HoReCa / institutional | 1 to 2 (specialist distributors) | Different pack sizes, rebates, delivery windows |
| E-commerce marketplaces | 0 to 2 | Marketplace fulfilment or seller-managed warehousing |
| Quick commerce | 1 (dark-store operator buys from distributor or manufacturer) | Small-assortment urban micro-fulfilment, high replenishment frequency |
| Direct store delivery (DSD) | 0 | Manufacturer or franchisee fleet restocks shelf directly; common for short-shelf-life and high-velocity items |

Regional patterns differ in practice. Markets with dense informal retail, such as South Asia, Southeast Asia, Africa, and parts of Latin America, rely heavily on multi-tier distributor and wholesaler structures. Consolidated retail markets in North America and Western Europe lean on retailer DCs, wholesalers for independents, brokers, and DSD for specific categories. These are broad generalizations, and individual companies and categories deviate from them.

### Route-to-Market Models

| Model | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Distributor-led (indirect) | Manufacturer sells primary to distributors; distributors serve retailers | Low manufacturer capital, local knowledge, credit provision | Limited secondary visibility, uneven service quality |
| Direct to retail (DTR) | Manufacturer's own sales and delivery to retailers | Control, data, price integrity | High fixed cost, poor economics for tiny outlets |
| Hybrid | Direct for key accounts and dense areas; distributors for the rest | Balances reach and control | Channel conflict, complex incentives |
| DSD | Delivery and merchandising by the manufacturer or contracted route sales | Freshness, shelf execution | High cost per drop, fleet complexity |
| Wholesaler-led | Wholesalers take bulk and resell to retailers | Reach into very small outlets | Weak control over price and stock, limited data |
| Digital B2B ordering (retailer apps, marketplaces) | Retailers order through an app; fulfilment through distributor, 3PL, or platform | Lower order-capture cost, richer outlet data | Credit management, last-mile cost, platform dependence |

#### Pre-Sell versus Van Sell

| Attribute | Pre-sell | Van sell (truck sales) |
| --- | --- | --- |
| Sequence | Rep visits and books the order; delivery follows (often the next day) | Rep sells and delivers from the truck in the same visit |
| Order capture | SFA device (offline-capable) | SFA or handheld with load-out stock |
| Fill-rate control | Higher (order is picked and loaded against stock) | Lower variability in assortment, depends on load plan |
| Best fit | Dense routes, broad assortment | Fast-moving, limited assortment, small retailers needing immediate replenishment |
| Key risk | Order-to-delivery lag, cancellations | Truck stock-outs, cash handling, returns |

### Margin Stack (Price Waterfall)

A tier earns a margin on the price it sells at. The same percentage can be quoted on selling price (margin) or on purchase cost (markup), and confusing the two is a frequent source of errors in channel P&Ls. The calculation below works backward from the printed retail price using margin on selling price at each tier.

**Example**

```python
mrp = 100.0                      # printed consumer price, excluding taxes (illustrative)
margins = {"retailer": 0.15, "wholesaler": 0.06, "distributor": 0.04}  # on each tier's selling price
cogs = 55.0                      # manufacturer's landed cost of goods per unit (illustrative)

price = mrp
print(f"{'tier':12s} {'sells_at':>9s} {'buys_at':>9s} {'margin':>8s}")
for tier in ["retailer", "wholesaler", "distributor"]:
    buy = price * (1 - margins[tier])
    print(f"{tier:12s} {price:9.2f} {buy:9.2f} {price - buy:8.2f}")
    price = buy

net_price = price                # manufacturer's net price to distributor, before trade schemes
gm = net_price - cogs
print(f"manufacturer net price: {net_price:.2f}, gross margin: {gm:.2f} ({gm / net_price:.1%})")
print(f"total channel margin: {mrp - net_price:.2f} ({(mrp - net_price) / mrp:.1%} of MRP)")
```

**Output**

| Tier | Sells at | Buys at | Margin |
| --- | --- | --- | --- |
| Retailer | 100.00 | 85.00 | 15.00 |
| Wholesaler | 85.00 | 79.90 | 5.10 |
| Distributor | 79.90 | 76.70 | 3.20 |

The manufacturer's net price is 76.70, so gross margin is 21.70 (about 28.3% of net price), and total channel margin is 23.30 (23.3% of the printed price). Trade schemes, rebates, and distributor incentives paid on top reduce the manufacturer's realized margin further.

All margin and cost values in this example are illustrative. Real structures also include taxes, which sit outside this simplified waterfall.

### Cost-to-Serve and Tier Viability

Cost-to-serve for a route is the cost of reaching outlets divided by the value delivered:

$$CTS = \frac{C_{route}}{N_{drops} \times V_{drop}}$$

Here $C_{route}$ is daily route cost (rep, vehicle, fuel, overhead), $N_{drops}$ is deliveries per day, and $V_{drop}$ is average drop value.

**Example**

With a route cost of $60 per day, 45 drops, and an average drop value of $40, daily revenue is $1,800, so $CTS = 60 / 1800 \approx 3.3\%$ of revenue.

If the distributor's gross margin is 4% of its selling price (as in the previous waterfall), only about 0.7% remains to cover warehousing, financing cost of inventory and receivables, claims leakage, and profit. That is thin, which explains why distributors push for higher margins, scheme income, or larger drop sizes, and why tiny outlets are often served by a wholesaler or sub-distributor tier that aggregates them.

The levers that improve viability are increasing drop size (minimum order values, bundled assortment), increasing drop density per route, lowering delivery frequency for low-velocity outlets, and shifting order capture to digital channels so reps spend more time on high-value outlets.

### Network Design Principles

#### Inventory Consolidation and Risk Pooling

Holding safety stock centrally instead of at many nodes reduces total safety stock when demand at the nodes is not perfectly correlated. For safety stock at one node with service factor $z$, mean daily demand $d$, daily demand standard deviation $\sigma_d$, mean lead time $L$ days, and lead-time standard deviation $\sigma_L$:

$$SS = z\sqrt{L\,\sigma_d^2 + d^2\,\sigma_L^2}$$

When independent node demands are pooled, the demand term benefits from the square-root effect, so consolidating $n$ identical independent nodes cuts the demand-driven safety stock by a factor of $\sqrt{n}$. Lead-time variability does not pool the same way, because the same delay hits all nodes together.

**Example**

```python
from math import sqrt
from statistics import NormalDist

z = NormalDist().inv_cdf(0.95)          # about 1.645 for a 95% cycle service level

def safety_stock(d, sd, L, sL):
    return z * sqrt(L * sd**2 + (d * sL) ** 2)

n, d, sd, L = 4, 200, 40, 4
for sL in (1.0, 0.0):
    per_node = safety_stock(d, sd, L, sL)
    pooled = safety_stock(n * d, sd * sqrt(n), L, sL)   # independent demand, shared lead time
    print(f"sigma_L={sL}: per node={per_node:.1f}, sum of {n} nodes={n * per_node:.1f}, "
          f"pooled={pooled:.1f}, saving={(1 - pooled / (n * per_node)):.1%}")
```

**Output**

- With lead-time deviation of 1 day: per-node safety stock is about 354 units, four nodes sum to about 1,417, and the pooled figure is about 1,342 units, a saving of roughly 5%.
- With no lead-time variability: the sum of four nodes is about 526 units, the pooled figure is about 263 units, and the saving is 50%, matching the $\sqrt{4}$ effect.

The practical conclusion is that centralizing stock pays off most when demand variability is the dominant uncertainty, and much less when unreliable transport or supply lead times dominate. Reliability improvements (carrier performance, appointment scheduling) can then be worth more than additional consolidation. Results depend on the independence and normality assumptions, which weaken for promoted items with correlated demand.

#### Echelon Placement Heuristics

- **Place buffer stock where demand uncertainty is highest and holding cost lowest.** For many FMCG networks that is the regional DC, not the distributor.
- **Push stable, high-velocity SKUs deeper** (closer to outlets) and keep slow movers centralized, a pattern often called inventory stratification.
- **Align tier count with outlet economics.** An extra tier is justified only when its handling and credit cost is below the cost of the manufacturer or distributor serving those outlets directly.
- **Separate fast-moving and slow-moving flows** physically (pick faces, lanes) and by replenishment frequency.
- **Use cross-docking** for promoted or perishable lines to cut dwell time at DCs.

### Replenishment Across Tiers

Each tier replenishes from the tier above using one of several policies:

| Policy | Description | Typical tier |
| --- | --- | --- |
| (s, S) / min-max | Order up to S when stock falls to s | Distributor to manufacturer |
| Periodic review, order-up-to | Review at fixed intervals, order to a target | Regional DC, wholesaler |
| Distribution Requirements Planning (DRP) | Time-phased netting of forecast, stock, and receipts down the network | DC network |
| Vendor-managed inventory (VMI) | Supplier sets replenishment using customer stock and sales data | Retailer DC, large distributor |
| Continuous replenishment / POS-driven | Orders generated from sell-through and shelf targets | Modern trade |
| Pull-based quick-commerce replenishment | Dark-store reorders several times per day against thresholds | Quick commerce |

#### Bullwhip Amplification Across Tiers

The bullwhip effect is the amplification of order variability as orders move upstream. Lee, Padmanabhan, and Whang (1997) identified four causes: demand signal processing, rationing and shortage gaming, order batching, and price fluctuations. FMCG adds a fifth practical driver, trade promotions and period-end sales targets that cause forward buying and pipeline loading.

For a multi-stage chain under the Chen, Drezner, Ryan, and Simchi-Levi (2000) assumptions (order-up-to policy, moving-average forecast over $p$ periods, lead time $L_i$ at stage $i$), a lower bound on order variance amplification relative to end-demand variance is:

$$\frac{Var(q^{k})}{Var(D)} \ge \prod_{i=1}^{k}\left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$

With $L_i = 2$ and $p = 5$ at each of three tiers, each stage contributes a factor of $1 + 0.8 + 0.32 = 2.12$, so amplification is at least about $2.12^3 \approx 9.5$ in this model. The bound is a theoretical illustration under stated assumptions and real chains differ. The implication is robust: shorter lead times, shared point-of-sale data, and smaller order batches reduce amplification, and each added tier multiplies it.

### Primary versus Secondary Sales and Channel Inventory

Manufacturers record primary sales as revenue, but demand only becomes real at secondary and tertiary level. The gap between them is channel inventory. A simple tracking identity per distributor or region:

$$I^{channel}_t = I^{channel}_{t-1} + P_t - S_t$$

Here $P_t$ is primary sales (distributor receipts) and $S_t$ is secondary sales in period $t$. Days of channel inventory is then $I^{channel}_t / \overline{S}_{daily}$.

Warning signs include primary sales persistently exceeding secondary sales, rising channel days of inventory before period-end, claims and returns spiking after promotions, and near-expiry stock aging at distributors. Period-end loading raises reported revenue temporarily but moves inventory risk, expiry, and financing cost into the channel, which later returns as claims or lost trust.

#### Distribution Coverage Metrics

Numeric distribution is the share of outlets that stock a product, and weighted distribution weights each outlet by its category sales:

$$ND = \frac{O_{stock}}{O_{total}} \times 100\%, \qquad WD = \frac{\sum_{o \in stock} V_o}{\sum_{o} V_o} \times 100\%$$

If 400 of 1,000 outlets stock a SKU, $ND = 40\%$. If those 400 outlets account for 70% of category volume, $WD = 70\%$. Large gaps between WD and ND mean the product is in the important outlets but absent from the long tail, which is often a deliberate tier-cost decision.

```sql
WITH universe AS (
    SELECT region_id,
           COUNT(*)             AS total_outlets,
           SUM(category_volume) AS total_volume
    FROM outlet_master
    WHERE status = 'ACTIVE'
    GROUP BY region_id
),
stocking_outlets AS (
    SELECT DISTINCT s.outlet_id
    FROM secondary_sales s
    WHERE s.sku_id = :sku
      AND s.invoice_date >= :period_start
      AND s.invoice_date <  :period_end
),
stocking AS (
    SELECT o.region_id,
           COUNT(*)             AS stocking_outlets,
           SUM(o.category_volume) AS stocking_volume
    FROM outlet_master o
    JOIN stocking_outlets so ON so.outlet_id = o.outlet_id
    GROUP BY o.region_id
)
SELECT u.region_id,
       100.0 * COALESCE(s.stocking_outlets, 0) / u.total_outlets AS numeric_distribution,
       100.0 * COALESCE(s.stocking_volume, 0)  / u.total_volume  AS weighted_distribution
FROM universe u
LEFT JOIN stocking s ON s.region_id = u.region_id;
```

Table and column names are illustrative. The query counts an outlet as stocking when it was invoiced in the period, which is a proxy, since a store audit measures actual shelf presence.

### Order-to-Cash Flow Across Tiers

```mermaid
sequenceDiagram
    participant Out as Retail outlet
    participant SR as Sales rep with SFA
    participant Dist as Distributor with DMS
    participant Mfr as Manufacturer ERP
    participant DC as Regional DC with WMS
    Out->>SR: Order at visit
    SR->>Dist: Secondary order via SFA sync
    Dist->>Dist: Check stock, credit limit, scheme eligibility
    Dist->>Out: Invoice and next-day delivery
    Dist->>Mfr: Replenishment order (primary)
    Mfr->>DC: Release delivery order
    DC->>Dist: Ship with FEFO batch allocation
    Dist->>Mfr: Submit claims for schemes, damages, expiry
    Mfr->>Dist: Credit note settlement
```

### Working Capital and Credit Across Tiers

Each tier finances inventory and receivables, and the cash-to-cash cycle at a tier is:

$$C2C = DIO + DSO - DPO$$

where $DIO$ is days of inventory outstanding, $DSO$ is days sales outstanding, and $DPO$ is days payable outstanding. A distributor with $DIO = 20$, $DSO = 12$, and $DPO = 7$ has a 25-day cycle, so each additional day of manufacturer credit or faster collection directly lowers financing needs.

Distributor return on invested working capital is a common viability metric:

$$ROI_d = \frac{\text{Net operating profit}}{\text{Average inventory} + \text{Receivables} - \text{Payables}}$$

Low ROI drives distributors to exit categories, delay payments, or push less profitable SKUs aside. Manufacturers influence it through credit terms, claim settlement speed, assortment mix, return policies, and margin design. Claim settlement lag is often the largest hidden working-capital drain, since distributors fund scheme discounts until reimbursed.

### Trade Terms and Promotions Through the Tiers

| Mechanism | Description | Tier impact |
| --- | --- | --- |
| Volume discount | Lower price for larger order quantities | Encourages forward buying and larger drops |
| Retailer scheme (price-off, buy X get Y) | Discount funded by the manufacturer, passed through the distributor | Requires accurate claim verification |
| Display and merchandising payments | Fees for shelf space or visibility | Retailer-level, audited by photos or visits |
| Bill-back / rebate | Post-period payment based on performance | Delays cash, requires secondary-sales data |
| Scan-based trading | Payment when a unit is sold through POS | Shifts inventory ownership risk upstream |
| Distributor incentive | Payment for coverage, growth, or fill rate | Aligns tier behavior with strategy |

Promotion design must consider tier mechanics. A discount passed through three tiers can leak, so pass-through monitoring and claim validation are core controls.

### Product Flow Constraints Specific to FMCG

- **Shelf life and FEFO.** Batch and expiry must be tracked at every stocking tier, and stock transfer rules should limit how much remaining shelf life a customer must receive (many retailers set minimum-remaining-life requirements).
- **Cold chain.** Dairy, chilled, and some health products require temperature-controlled storage and delivery, and the temperature record needs to follow the goods through every tier.
- **Traceability and recall.** Product recalls require forward tracing by lot through each tier to outlets. GS1 identifiers support this: the GTIN identifies the trade item, the SSCC identifies a logistic unit such as a pallet, and the GLN identifies locations. EPCIS is the GS1 standard for sharing event data. Distributors that cannot trace lots to the outlet become the weak link in a recall.
- **Packaging hierarchy.** Each tier handles different units (consumer unit, inner pack, case, layer, pallet). Master data must define conversions so orders, invoices, and stock stay consistent.
- **Returns and expiry.** Returns policy (who bears expiry loss, what remaining shelf life triggers return) is part of the commercial contract and flows through claims.

### System Architecture

| Capability | Typical system | Key data |
| --- | --- | --- |
| Order capture, outlet visits | Sales Force Automation (SFA) | Orders, visit logs, outlet photos, GPS |
| Distributor operations | Distributor Management System (DMS) | Stock, invoices, claims, receivables |
| Manufacturer core | ERP | Primary orders, pricing, finance |
| Demand and supply planning | Forecasting and DRP/APS | Forecasts, network stock, supply plans |
| Warehouse operations | WMS | Batch, expiry, location, pick and pack |
| Transport | TMS, fleet and route optimization | Loads, routes, proof of delivery |
| Trade promotion | Trade Promotion Management (TPM) | Scheme definition, accruals, claims |
| Outlet and market data | Outlet master, retail audit, POS feeds | Outlet universe, ND/WD, shelf compliance |
| Retailer integration | EDI, portals, APIs | Purchase orders, ASN, invoices, sell-through |

The integration pattern that works best is a canonical master data layer (product, outlet, location, price) feeding every system, plus event streams for secondary orders, deliveries, and stock changes so the manufacturer sees secondary sales close to real time. In practice many markets still use daily file sync from distributors, and data quality at that interface is a persistent weakness.

#### Tier Policy as Configuration

```yaml
distribution_network:
  tiers:
    - id: DC_REGIONAL
      type: regional_dc
      owner: manufacturer_or_3pl
      replenished_from: [PLANT_A, MOTHER_DC]
      serves: [DISTRIBUTOR, MODERN_TRADE_DC, DARK_STORE]
      review_period_days: 2
      target_days_of_supply: {min: 7, max: 14}
      fefo: true
      min_remaining_shelf_life_pct: 70
    - id: DISTRIBUTOR
      type: distributor
      owner: independent
      replenished_from: [DC_REGIONAL]
      serves: [WHOLESALER, GENERAL_TRADE]
      replenishment_policy: min_max
      credit_days: 7
      claim_settlement_sla_days: 14
      reports: {secondary_sales: daily, stock: daily}
    - id: WHOLESALER
      type: sub_distributor
      replenished_from: [DISTRIBUTOR]
      serves: [GENERAL_TRADE]
      min_order_value: 150
  service_targets:
    fill_rate_pct: 97
    otif_pct: 95
```

Values are placeholders for illustration. Targets and policies should be derived from category economics, service data, and contracts.

### KPIs and Governance

| KPI | Definition | Purpose |
| --- | --- | --- |
| Fill rate | Units shipped ÷ units ordered | Service to the next tier |
| OTIF | Orders delivered on time and in full ÷ orders | Reliability |
| Days of supply (DOS) | On-hand units ÷ average daily demand | Stock adequacy |
| Channel days of inventory | Channel stock ÷ average daily secondary sales | Pipeline loading |
| Numeric / weighted distribution | See formulas above | Coverage and depth |
| Secondary-to-primary ratio | Secondary sales ÷ primary sales | Demand realism |
| Cost-to-serve | Route and handling cost ÷ delivered value | Tier economics |
| Distributor ROI | See formula above | Distributor sustainability |
| Near-expiry share | Stock within a set remaining-life threshold ÷ total | Freshness risk |
| Claims aging | Average days from claim to settlement | Distributor cash drain |
| Strike rate / lines per call | Orders booked ÷ visits, SKUs per order | Field productivity |

Governance typically includes monthly distributor business reviews, regional S&OP linking primary supply with secondary demand, and periodic route-to-market reviews that test whether each tier and territory still pays its way.

### Tier Design Decision Framework

| Factor | Pushes toward more tiers | Pushes toward fewer tiers |
| --- | --- | --- |
| Outlet density and size | Many small, dispersed outlets | Few, large, concentrated outlets |
| Road and transport quality | Poor access, long transit | Good infrastructure, fast lines |
| Credit environment | Retailers need credit, informal finance | Formal payments, electronic settlement |
| Order digitization | Phone or paper orders | App or EDI ordering |
| Product characteristics | Low value, bulky, ambient | High value, perishable, high velocity |
| Manufacturer scale | Small footprint in a market | Dominant share enabling direct fleets |
| Regulatory regime | Licensing or territorial rules for wholesalers | Open competition |

#### Trends Reshaping Tiers

- **Digital B2B ordering** lets manufacturers and platforms capture orders directly from small retailers, which can bypass wholesale tiers or turn distributors into fulfilment partners.
- **Quick commerce and dark stores** add a high-frequency, small-lot channel that pulls inventory forward into urban micro-nodes.
- **Retail consolidation** concentrates volume in fewer buyers, who demand direct supply, data sharing, and on-shelf availability commitments.
- **Distributor professionalization**, through DMS adoption, route optimization, and financing support, raises the value a distributor tier can offer.
- **Fewer, larger distributors** in some markets, reducing the number of nodes to manage but raising dependence on each one [Inference, since the pace varies by market].

### Common Failure Modes

- **Channel stuffing:** pushing primary sales to hit targets creates inventory, expiry, and claims problems that surface later.
- **Opaque secondary data:** weak distributor reporting hides stock-outs, near-expiry stock, and diversion.
- **Margin that ignores cost-to-serve:** distributors cut service or drop categories when real route costs exceed margin.
- **Unreliable scheme pass-through:** retailer promotions fail to reach shoppers, undermining their intent.
- **Over-tiering:** each extra tier adds margin, handling, and delay, with little value for outlets that could be served more directly.
- **Under-investing in claims processes:** slow settlement drains distributor cash and damages the relationship.
- **Poor lot traceability at the distributor tier:** this turns a recall into a broad, costly withdrawal.
- **Inconsistent master data:** mismatched pack hierarchies and outlet IDs break reporting across systems.
- **Grey-market and price arbitrage:** cross-territory diversion distorts distributor economics.

**Conclusion**

FMCG distribution tiers are an economic and informational architecture as much as a physical one. Each tier justifies itself by lowering cost-to-serve through bulk breaking, local delivery, credit, or reach, and each adds margin, delay, and distortion. Sound design matches tier count to outlet economics, positions buffer stock where uncertainty is highest, keeps distributor returns viable, and makes secondary sales and stock visible in near real time. Manufacturers that connect primary supply to secondary demand, and that treat distributors as partners with their own working-capital constraints, avoid the loading and bullwhip dynamics that dominate poorly governed multi-tier channels.

**Related Topics**

- Route-to-market strategy and outlet segmentation
- Distributor Management Systems and secondary sales integration
- Distribution Requirements Planning and multi-echelon inventory optimization
- Trade promotion management and claims automation
- Direct store delivery operations and merchandising
- Modern trade collaboration (EDI, VMI, CPFR, scan-based trading)
- Quick commerce and dark-store replenishment
- Cold chain and perishable FMCG distribution
- Lot traceability, recall management, and GS1 identifiers
- Bullwhip effect measurement and mitigation
- Cost-to-serve analytics and channel profitability
- Contract manufacturing and co-packer tier management