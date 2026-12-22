## Vendor Managed Inventory and Consignment

<syllabot_broad_topic/>

### Overview

**Vendor Managed Inventory (VMI)** is an arrangement in which the supplier decides when and how much to replenish at the customer's stocking point, using inventory and demand data the customer shares, within limits both parties have agreed. **Consignment** is an arrangement in which the supplier keeps legal title to goods placed at the customer's site until the customer consumes, sells, or withdraws them. The two ideas are independent. VMI changes who makes the replenishment decision. Consignment changes who owns and finances the stock. They are often combined as **consignment VMI (CVMI)**.

Both mechanisms redistribute information, decision rights, cost, and risk across two adjacent tiers of a supply chain. They are tools for positioning inventory within a multi-tier network.

**Key Points**

- VMI moves **decision rights**. Consignment moves **title, financing, and obsolescence risk**.
- VMI's main value is **visibility**: the supplier replenishes from actual consumption rather than from the customer's batched orders. This shortens the effective review period and reduces order-variability amplification (the bullwhip effect).
- Consignment transfers carrying cost to the supplier. It creates net value only when the supplier has a lower cost of capital, better pooling, or better control of the stock than the customer, or when the supplier is paid a fee that exceeds its added cost.
- Each arrangement creates a predictable **incentive bias**. For example, a supplier whose title passes at delivery tends to push stock toward the agreed maximum. A supplier that owns the stock tends to under-stock. Contracts need controls for these biases.
- Data accuracy (stock counts, units of measure, item identifiers, consumption postings) is the main operational failure point.
- Accounting, tax, and legal treatment of consigned stock varies by jurisdiction and should be confirmed with qualified advisers.

### Terminology and Taxonomy

| Term | Meaning |
| --- | --- |
| **VMI** | Supplier makes replenishment decisions for the customer's stock using shared data |
| **Consignment** | Supplier-owned stock held at the customer location. Title transfers at consumption, sale, or withdrawal |
| **CVMI** | Supplier decides replenishment and retains title until consumption |
| **Co-managed inventory (CMI)** | Customer keeps the decision. Supplier gets visibility and proposes orders |
| **Call-off stock** | Consigned stock the customer draws on demand, often formalized by a call-off agreement |
| **Supplier hub** | Stock held at a nearby facility (often run by a third-party logistics provider) that the supplier owns until the customer pulls it |
| **Min/max (reorder point / order-up-to)** | Lower trigger and upper target levels that bound the supplier's replenishment decisions |
| **Pay-on-use / bill-on-use** | Invoicing triggered by consumption, not by delivery |
| **Par level** | A target stock quantity per item per location, common in healthcare and industrial supply |

**Decision-rights and ownership matrix**

|  | Title passes at delivery | Title passes at consumption |
| --- | --- | --- |
| **Customer decides replenishment** | Traditional replenishment | Consignment (call-off stock) |
| **Vendor decides replenishment** | VMI | CVMI |

### Origins and Industry Practice

VMI was popularized in the late 1980s and 1990s by retailer and consumer-goods partnerships, with the Walmart and Procter & Gamble relationship the most widely cited example. Barilla's Just-in-Time Distribution program is a standard case study of supplier-driven replenishment of distributors.

Common applications include:

- **Retail and consumer goods:** supplier-managed shelf and warehouse replenishment from point-of-sale data.
- **Healthcare:** consigned implants, surgical sets, and par-level supply cabinets, where usage is uncertain and items are high-value.
- **Industrial and maintenance, repair, and operations (MRO) supply:** vendor-stocked bins, vending, and tool cribs for fasteners and consumables.
- **Automotive and aerospace:** supplier hubs and line-side stock replenished to production schedules.
- **Energy and process industries:** consigned tubulars, chemicals, and spare parts.

### Operating Model

#### Data and Document Flows

VMI needs a recurring feed of customer stock and consumption data. Typical ANSI X12 EDI transactions are:

| Transaction | Name | Role |
| --- | --- | --- |
| 852 | Product Activity Data | Customer on-hand and sales or usage reported to vendor |
| 846 | Inventory Inquiry/Advice | Inventory levels exchanged in either direction |
| 830 | Planning Schedule with Release Capability | Forecasts and planning releases |
| 856 | Advance Ship Notice | Shipment contents sent ahead of arrival |
| 867 | Product Transfer and Resale Report | Consumption or transfer reports, widely used for consignment settlement |
| 810 | Invoice | Billing at receipt (VMI) or at consumption (consignment) |
| 997 | Functional Acknowledgment | Receipt confirmation |

EDIFACT equivalents (for example INVRPT, SLSRPT, and DESADV) and REST or file-based APIs are common alternatives.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" role="img">
<text x="360" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">VMI and Consignment Information and Material Flows (svg_diagram)</text>
<rect x="30" y="60" width="210" height="160" rx="8" fill="#4f81bd" fill-opacity="0.3" stroke="currentColor" />
<text x="135" y="86" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Vendor</text>
<text x="135" y="112" text-anchor="middle" font-size="12" fill="currentColor">Replenishment engine</text>
<text x="135" y="130" text-anchor="middle" font-size="11" fill="currentColor">forecast, min/max,</text>
<text x="135" y="146" text-anchor="middle" font-size="11" fill="currentColor">order-up-to, allocation</text>
<text x="135" y="172" text-anchor="middle" font-size="11" fill="currentColor">Plans production and supply</text>
<rect x="480" y="60" width="210" height="160" rx="8" fill="#9bbb59" fill-opacity="0.35" stroke="currentColor" />
<text x="585" y="86" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Customer site</text>
<text x="585" y="112" text-anchor="middle" font-size="12" fill="currentColor">Stock room, shelf or bin</text>
<text x="585" y="130" text-anchor="middle" font-size="11" fill="currentColor">Consumes or sells stock</text>
<text x="585" y="146" text-anchor="middle" font-size="11" fill="currentColor">Counts and reports stock</text>
<text x="585" y="172" text-anchor="middle" font-size="11" fill="currentColor">Provides space and handling</text>
<text x="360" y="94" text-anchor="middle" font-size="11" fill="currentColor">Stock levels and consumption</text>
<text x="360" y="108" text-anchor="middle" font-size="11" fill="currentColor">(EDI 852/846 or API)</text>
<line x1="480" y1="115" x2="244" y2="115" stroke="currentColor" stroke-width="1.5" marker-end="url(#vmiarrow)" />
<line x1="240" y1="175" x2="476" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#vmiarrow)" />
<text x="360" y="195" text-anchor="middle" font-size="11" fill="currentColor">Replenishment shipments</text>
<text x="360" y="209" text-anchor="middle" font-size="11" fill="currentColor">(ASN, EDI 856)</text>
<line x1="135" y1="220" x2="135" y2="255" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="585" y1="220" x2="585" y2="255" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="135" y1="255" x2="585" y2="255" stroke="currentColor" stroke-dasharray="4 3" />
<text x="360" y="278" text-anchor="middle" font-size="12" fill="currentColor">Invoice trigger: receipt (VMI) or consumption (consignment)</text>
<text x="360" y="298" text-anchor="middle" font-size="12" fill="currentColor">Title transfer: delivery (VMI) or consumption (consignment)</text>
</svg>

#### Replenishment Cycle

1. The customer system posts on-hand stock, consumption, and receipts to the vendor on an agreed schedule (daily is typical).
2. The vendor computes inventory position (on-hand plus on-order minus backorders) for each item and location.
3. If inventory position is at or below the trigger, the vendor creates a replenishment quantity up to the order-up-to level, subject to pack, pallet, and truck constraints.
4. The vendor ships and sends an advance ship notice. The customer receives, scans, and puts away.
5. Settlement occurs on receipt (VMI with title at delivery) or on consumption reports (consignment).
6. Both parties review KPIs and exceptions, and recalibrate parameters on a set cadence.

### Replenishment Policies and Parameter Setting

A periodic-review **order-up-to policy** reviews inventory position every $R$ time units and orders up to level $S$. With mean demand $\mu$ and standard deviation $\sigma$ per time unit (independent across periods), replenishment lead time $L$, and service factor $z$ (the standard normal quantile of the target cycle service level):

$$S=\mu(L+R)+z\,\sigma\sqrt{L+R}$$

The safety stock is $SS=z\,\sigma\sqrt{L+R}$, and average on-hand stock is approximately $SS+\mu R/2$. The quantity ordered at each review is $q_t=S-IP_t$, where $IP_t$ is inventory position.

For continuous review with a fixed cost per order, a **min/max** pair maps to the reorder point $s=\mu L+z\,\sigma\sqrt{L}$ and the order-up-to level $S=s+Q$. In practice the vendor's effective maximum is also capped by physical capacity and agreed inventory ceilings, so the working target is $\min(S,\text{cap})$.

Visibility lets the vendor review more often (smaller $R$), which lowers both safety stock and cycle stock. A higher shipment frequency also raises transportation cost. If $K$ is the fixed cost per shipment, $h$ the holding cost per unit per day, and $\mu$ daily demand, the cost-minimizing shipment interval from the economic order quantity model is

$$T^*=\sqrt{\frac{2K}{h\mu}}$$

**Example**

Daily demand has $\mu=100$ and $\sigma=30$. Lead time is $L=3$ days and the target cycle service level is 95% ($z=1.645$). Compare the customer reviewing and ordering weekly ($R=7$) with the vendor reviewing daily ($R=1$).

| Review period $R$ | $S$ | Safety stock | Average on-hand |
| --- | --- | --- | --- |
| 1 day | 498.7 | 98.7 | 148.7 |
| 2 days | 610.4 | 110.4 | 210.4 |
| 3 days | 720.9 | 120.9 | 270.9 |
| 7 days | 1,156.1 | 156.1 | 506.1 |

```python
import math

mu, sigma, L, z = 100.0, 30.0, 3, 1.645

for R in [1, 2, 3, 7]:
    horizon = L + R
    ss = z * sigma * math.sqrt(horizon)
    S = mu * horizon + ss
    avg_on_hand = ss + mu * R / 2
    print(f"R={R:>2} d  order-up-to={S:8.1f}  safety={ss:6.1f}  avg_on_hand={avg_on_hand:7.1f}")

avg1 = z * sigma * math.sqrt(L + 1) + mu * 1 / 2
avg7 = z * sigma * math.sqrt(L + 7) + mu * 7 / 2
print(f"Average on-hand reduction, R=7 to R=1: {100 * (1 - avg1 / avg7):.1f}%")
```

**Output**

```text
R= 1 d  order-up-to=   498.7  safety=  98.7  avg_on_hand=  148.7
R= 2 d  order-up-to=   610.4  safety= 110.4  avg_on_hand=  210.4
R= 3 d  order-up-to=   720.9  safety= 120.9  avg_on_hand=  270.9
R= 7 d  order-up-to=  1156.1  safety= 156.1  avg_on_hand=  506.1
Average on-hand reduction, R=7 to R=1: 70.6%
```

The daily-review program cuts average stock by about 70.6% for the same service level. This ignores transportation cost, which rises with shipment count. With a fixed cost of $120 per shipment, $h=\$0.02$ per unit-day, and $\mu=100$, the cost-minimizing interval is $T^*=\sqrt{2(120)/(0.02\times100)}\approx11.0$ days, so the inventory-only optimum of daily shipments is not cost-optimal overall. Consolidating loads (multi-item or multi-customer milk runs) shifts the balance. Figures are approximations that assume independent normal demand, and results may vary in practice.

### Information Sharing and Variance Amplification

The **bullwhip effect** is the growth of order variability moving upstream in a supply chain. Under an order-up-to policy with a $p$-period moving-average forecast, i.i.d. demand, and lead time $L$, the variance of orders relative to demand variance is bounded below (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)}\ge1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

For $L=2$ and $p=5$ the bound is $1+0.8+0.32=2.12$. A supplier who receives the customer's orders sees this amplified signal. A VMI supplier who observes consumption directly sees the underlying demand, so that interface contributes no ordering-noise amplification. The supplier's own upstream ordering can still amplify variability [Inference: the net effect depends on the supplier's forecasting and ordering rules].

Analytical studies of two-level chains with autocorrelated demand (Lee, So, and Tang, 2000) find that the value of sharing demand information is larger when demand is more strongly autocorrelated, demand variance is higher, and lead times are longer. VMI therefore tends to pay off most for items with persistent trends and long supply lead times.

### Economics of Coordinated Ordering

When a supplier controls lot sizes, it can choose a shipment quantity that minimizes combined cost. Consider a simple lot-for-lot vendor model with annual demand $D$, customer fixed cost per order $A$, vendor fixed cost per shipment $S_v$, and customer holding cost $h_b$ per unit-year. The vendor holds no stock.

- Customer-decided quantity: $Q_b=\sqrt{2DA/h_b}$
- Coordinated quantity: $Q_j=\sqrt{2D(A+S_v)/h_b}$

**Example**

$D=12{,}000$ units per year, $A=\$50$, $S_v=\$150$, $h_b=\$4$ per unit-year.

| Quantity | Customer-decided $Q_b$ | Coordinated $Q_j$ |
| --- | --- | --- |
| Order quantity | 547.7 | 1,095.4 |
| Shipments per year | 21.9 | 11.0 |
| Customer annual cost | $2,190.9 | $2,738.6 |
| Vendor annual cost | $3,286.3 | $1,643.2 |
| System annual cost | $5,477.2 | $4,381.8 |

Coordination saves about $1,095 per year (20.0\%) but shifts cost: the customer is worse off by about $547.7, and the vendor is better off by about $1,643.2. Any side payment between those two amounts makes both parties better off. An equal split of the surplus has the vendor paying the customer about $1,095, so each gains about $547.7. This is the classic **incentive alignment** problem in joint lot-sizing. A VMI contract must share the savings, or the party who loses has no reason to participate. In real VMI programs the customer's order cost $A$ usually falls, since no purchase order is raised per replenishment, which reduces the shortfall. The model is deterministic and simplified, and vendor production-batch extensions (for example Banerjee, 1986) give different quantities.

### Consignment Mechanics

#### Title, Risk, and Settlement

In a true consignment:

- The supplier holds title, and usually carries the financial risk of obsolescence, until the customer consumes the item.
- The customer holds physical custody, and is usually responsible for storage, safekeeping, and (by contract) loss or damage while in its care.
- Consumption events (a pick, a production issue, a patient use, a point-of-sale scan) trigger title transfer and an invoice, a self-billing entry, or an evaluated-receipt-settlement record.
- Periodic physical counts reconcile the consignment ledger with actual stock.

```mermaid
flowchart TD
    A["Agreement: SKUs, min/max, aging limit, price, fees"] --> B["Vendor ships stock to customer site; title stays with vendor"]
    B --> C["Customer receives, puts away, and records in consignment ledger"]
    C --> D["Customer consumes or sells item"]
    D --> E["Title transfers at consumption; usage record created"]
    E --> F["Consumption report to vendor via EDI 867 or API"]
    F --> G["Invoice or self-billing entry generated"]
    G --> H["Payment per terms counted from consumption date"]
    C --> I{"Inventory position at or below trigger?"}
    I -- "Yes" --> J["Vendor replenishes up to order-up-to level"]
    J --> B
    I -- "No" --> C
    C --> K{"Aged beyond limit or obsolete?"}
    K -- "Yes" --> L["Return, buy-back, or customer purchase per contract"]
```

#### Cost of Capital Transfer

Consignment moves the capital cost of average inventory $\bar I$ from the customer to the vendor. Let $c_b$ be the unit price the customer would pay, $c_v$ the vendor's unit cost, $i_b$ and $i_v$ the two parties' annual cost-of-capital rates, and $D$ annual demand. The customer's annual capital saving is $i_b c_b \bar I$, and the vendor's added financing cost is $i_v c_v \bar I$. A per-unit consignment premium $f$ makes both parties better off when

$$\frac{i_v c_v \bar I+\text{other vendor costs}}{D}\le f\le\frac{i_b c_b \bar I}{D}$$

"Other vendor costs" include obsolescence, shrink, insurance, and administration.

**Example**

$\bar I=2{,}000$ units, $D=24{,}000$ units per year, $c_b=\$25$, $c_v=\$18$, $i_b=12\%$, $i_v=8\%$.

- Customer capital saving: $0.12\times25\times2000=\$6{,}000$ per year.
- Vendor financing cost: $0.08\times18\times2000=\$2{,}880$ per year.
- Per-unit premium window (before other vendor costs): $0.12 to $0.25.

The window shows consignment creates net value when the vendor's capital cost and risk are lower than the customer's. If other vendor costs exceed about $3,120 per year, the window closes and consignment does not pay.

#### Accounting, Tax, and Legal Notes

Treatment varies by jurisdiction and contract, and this section is not legal, tax, or accounting advice.

- **Revenue recognition:** US GAAP (ASC 606) and IFRS 15 contain consignment-specific guidance. Where the vendor keeps control of the goods until a specified event such as consumption or sale, revenue is generally recognized at that event, not on delivery.
- **Customer balance sheet:** consigned stock typically stays off the customer's inventory records until consumption, with memo tracking for control purposes.
- **Secured-transaction law:** in the United States, certain consignments fall under UCC Article 9. To protect its interest against the customer's creditors, the consignor may need to file a financing statement and notify existing secured creditors [Unverified: thresholds and requirements vary by state and facts, so confirm with counsel].
- **Cross-border stock:** holding consigned goods abroad can raise customs, VAT or GST registration, and permanent-establishment questions. Some jurisdictions offer simplified call-off stock rules [Unverified: current local rules should be checked].

#### Single-Period Consignment with Revenue Sharing

Consider a one-period (seasonal or perishable) item. Retail price is $p$, vendor unit cost is $c$, salvage value is $v$ ($c>v$), and demand is random. The vendor owns the stock and decides the quantity $Q$. The retailer keeps a revenue share $\varphi$ of each sale and bears no inventory cost. The vendor earns $(1-\varphi)p$ per unit sold and absorbs the loss on unsold units. The vendor's newsvendor critical ratio is

$$CR_v=\frac{(1-\varphi)p-c}{(1-\varphi)p-v}$$

The integrated-channel optimum has critical ratio $CR=\dfrac{p-c}{p-v}$. Since $(x-c)/(x-v)$ increases with $x$ when $c>v$, and $(1-\varphi)p<p$, the vendor's ratio is lower, so the vendor stocks less than the channel optimum. This is the under-stocking bias of vendor-owned inventory (related contract analyses include Wang, Jiang, and Shen, 2004).

**Example**

$p=\$40$, $c=\$18$, $v=\$6$, $\varphi=0.25$, and normal demand with $\mu=1{,}000$ and $\sigma=300$.

| Case | Critical ratio | $z$ | Stock quantity $Q$ |
| --- | --- | --- | --- |
| Integrated channel | 0.647 | 0.378 | 1,113 |
| Vendor-owned, $\varphi=0.25$ | 0.500 | 0.000 | 1,000 |

The vendor stocks about 113 fewer units than the channel optimum. Evaluating the normal loss function gives a channel expected-profit shortfall of roughly $280 per period, or about 1.5\% [Inference: rounded from hand evaluation of the loss function]. Replacing the revenue share with a lump-sum shelf-space fee ($\varphi=0$) makes the vendor's critical ratio equal the integrated one in this simple model. The model assumes demand does not depend on stocking depth and ignores retailer handling costs.

### Incentives and Contract Design

Each arrangement leaves one party exposed to the cost of the other's decisions. The pattern of bias is predictable.

| Arrangement | Who bears holding and obsolescence cost | Natural bias | Common controls |
| --- | --- | --- | --- |
| **VMI, title at delivery** | Customer | Vendor ships toward the maximum, pushing inventory downstream | Maximum caps, days-of-supply limits, vendor buy-back of excess, turns KPIs |
| **Customer-managed consignment** | Vendor | Customer treats stock as free, hoards, or delays withdrawals | Aging limits, minimum-turn commitments, holding fees, cycle-count audits |
| **CVMI** | Vendor | Vendor under-stocks to protect its own cost | Service-level penalties, minimum stock floors, fill-rate agreements |

For a vendor with backorder-penalty rate $b$ and holding-cost rate $h_v$ (both per unit per period), the cost-minimizing base-stock level under periodic review with backorders satisfies

$$P\big(D_{L+1}\le S^*\big)=\frac{b}{b+h_v}$$

where $D_{L+1}$ is demand over the lead time plus one review period. The service level the vendor will rationally provide is set by the contract penalties it faces relative to its holding cost.

**Example**

Vendor holding cost of $0.05 per unit-day under CVMI:

| Contract penalty $b$ (per unit-day short) | Critical fractile | $z$ |
| --- | --- | --- |
| $0.20 | 0.800 | 0.84 |
| $2.00 | 0.976 | 1.97 |
| $20.00 | 0.998 | 2.81 |

A weak penalty produces a low rational service level. A contract that sets a high fill-rate target without a matching penalty or fee will tend to be violated in practice [Inference].

**Typical contract clauses**

- Scope: items, locations, and units of measure.
- Min/max levels, maximum value ceilings, and who may change them.
- Data obligations: formats, frequency, accuracy tolerances, and system uptime.
- Service level (fill rate, in-stock rate) and remedies.
- Title and risk of loss, insurance, and customer duty of care.
- Pricing, consignment fees, and payment terms (for example, net 30 from consumption).
- Aging and obsolescence rules: return, buy-back, or customer purchase after a set period.
- Audit and counting rights, shrink tolerance and who absorbs it.
- Termination and stock buy-out.
- Confidentiality and handling of competitor information (supplier information firewalls to avoid antitrust exposure).

### Allocation Under Scarcity

When one vendor serves several customers and available stock $A$ cannot cover every shortfall, the vendor needs an allocation rule. Common rules include proportional to need, proportional to forecast, and **equalizing projected days of supply**. The last allocates so that every customer ends at the same days-of-supply level $\lambda$:

$$\sum_i\max\big(0,\;\lambda\mu_i-I_i\big)=A$$

where $\mu_i$ is customer $i$'s daily demand rate and $I_i$ its current on-hand stock. The left side increases with $\lambda$, so the equation is solved by bisection.

**Example**

Available stock $A=600$ units. Customers: C1 ($\mu=50$, on-hand 100, 2 days of supply), C2 ($\mu=100$, on-hand 100, 1 day), C3 ($\mu=30$, on-hand 150, 5 days).

```python
def equalize_days_of_supply(A, mu, onhand):
    lo, hi = 0.0, (A + sum(onhand)) / min(mu) + 1.0
    for _ in range(200):
        mid = (lo + hi) / 2
        used = sum(max(0.0, mid * m - i) for m, i in zip(mu, onhand))
        if used > A:
            hi = mid
        else:
            lo = mid
    alloc = [max(0.0, lo * m - i) for m, i in zip(mu, onhand)]
    return lo, alloc

mu = [50.0, 100.0, 30.0]
onhand = [100.0, 100.0, 150.0]
lam, alloc = equalize_days_of_supply(600.0, mu, onhand)

print(f"Equalized days of supply: {lam:.2f}")
for name, x in zip(["C1", "C2", "C3"], alloc):
    print(f"{name}: {x:6.1f} units")
print(f"Total allocated: {sum(alloc):.1f}")
```

**Output**

```text
Equalized days of supply: 5.28
C1:  163.9 units
C2:  427.8 units
C3:    8.3 units
Total allocated: 600.0
```

C2, the customer closest to a stockout, receives most of the stock, while C3 (already holding five days) receives almost none. The rule ignores pack sizes, truck constraints, and customer priority tiers, which a real allocation engine would add. Contracts should state the allocation rule in advance so customers know what to expect during shortages.

### Multi-Tier Positioning and Risk Pooling

VMI gives the vendor a view of stock across the whole downstream echelon. The **echelon inventory position** of the vendor is its own on-hand stock plus all stock at downstream locations plus units in transit, minus backorders. Planning from echelon position avoids double-counting stock already pushed to customers.

Pooling matters here. **Risk pooling** is the reduction in relative demand uncertainty when demands from several locations are aggregated. For independent demands, pooled safety stock is $z\sqrt{\sum_i\sigma_i^2}$, versus $z\sum_i\sigma_i$ when each site is covered separately.

**Example**

Five customers each have independent daily demand standard deviation 30. Separate coverage scales as $5\times30=150$. Pooled coverage scales as $\sqrt{5\times30^2}=67.1$. Safety stock falls by $1-\sqrt5/5\approx55.3\%$ for the same service factor.

The caveat: stock already placed at a customer site (VMI or consignment) is **dedicated** and does not pool unless the vendor can redeploy it. Pooling is preserved when the vendor holds the shared buffer at a hub or distribution center and ships to customer sites in small frequent lots, or when consigned stock can be rebalanced between customers by agreement. A common design is a small dedicated buffer at each site, backed by a larger pooled buffer upstream.

### Comparison of Arrangements

| Dimension | Traditional replenishment | VMI | Customer-managed consignment | CVMI |
| --- | --- | --- | --- | --- |
| **Replenishment decision** | Customer | Vendor | Customer | Vendor |
| **Title transfer** | Delivery | Delivery | Consumption | Consumption |
| **Who funds inventory** | Customer | Customer | Vendor | Vendor |
| **Invoice trigger** | Order or receipt | Receipt | Consumption | Consumption |
| **Data needs** | Orders | Stock and consumption feed | Consumption reports | Stock feed and consumption reports |
| **Main benefit** | Customer control | Shorter review period, less order noise, coordinated lots | Lower customer capital and obsolescence risk | Combined benefits |
| **Main risk** | Order batching and bullwhip | Vendor pushes stock, data failures | Customer hoarding, stock disputes | Vendor under-stocking, shrink and aging disputes |

### Suitability and Selection

| Item or situation | Better fit |
| --- | --- |
| Stable, high-volume items, many customers, reliable data | VMI |
| High-value, slow or sporadic usage, uncertain demand (implants, spares, tubulars) | Consignment or CVMI |
| Low-value, high-count consumables (fasteners, MRO) | Bin or cabinet VMI, often vendor-owned |
| Customer cost of capital clearly above vendor's | Consignment |
| Perishable or dated items | VMI with first-expired-first-out rules and clear expiry ownership |
| Weak data, unreliable counts, or no system integration | Co-managed inventory until data improves |

```mermaid
flowchart TD
    A["Item or item family"] --> B{"Demand stable and data reliable?"}
    B -- "No" --> C["Customer-managed ordering with shared forecasts (CMI)"]
    B -- "Yes" --> D{"Customer cost of capital higher than vendor's, or usage uncertain?"}
    D -- "No" --> E["VMI with title at delivery"]
    D -- "Yes" --> F{"Vendor can control shrink and obsolescence?"}
    F -- "Yes" --> G["CVMI"]
    F -- "No" --> H["Customer-managed consignment with aging limits and audits"]
```

### Performance Metrics

| Metric | Definition |
| --- | --- |
| **Fill rate** | Units shipped from stock divided by units demanded |
| **In-stock rate** | Share of time (or SKU-location checks) with stock available |
| **Days of supply** | $DOS=I/\bar d$, on-hand $I$ divided by average daily demand $\bar d$ |
| **Inventory turns** | $\text{COGS}/\bar I$, annual cost of goods sold over average inventory at cost |
| **GMROI** | Gross margin divided by average inventory at cost |
| **Forecast accuracy (WAPE)** | $\sum_t|A_t-F_t|/\sum_tA_t$, where $A_t$ is actual and $F_t$ is forecast |
| **Min/max adherence** | Share of days with inventory within agreed bounds |
| **Consignment aging** | Value of stock held beyond the aging limit |
| **Shrink rate** | Count variance as a share of consigned stock value |
| **Data timeliness** | Share of stock and consumption feeds received on schedule and within tolerance |

### Risks and Failure Modes

- **Data errors:** wrong unit-of-measure mapping, delayed consumption postings, and phantom stock cause bad replenishment decisions.
- **Vendor over-shipping:** with title passing at delivery, the vendor's incentive is to ship up to the maximum, inflating customer inventory.
- **Vendor under-stocking:** under consignment, weak service penalties let the vendor shave stock.
- **Customer hoarding and misuse:** free-looking consigned stock may be over-withdrawn, stored without care, or withheld from consumption to delay payment.
- **Counting and settlement disputes:** poor audit practice leads to disputed shrink, aging, and invoices.
- **Lock-in and loss of control:** customers lose skills and leverage in ordering, and switching suppliers becomes costly.
- **Concentrated supply risk:** relying on one vendor's replenishment engine and systems creates a single point of failure.
- **Demand shocks and promotions:** if promotion or production-plan information does not reach the vendor, forecasts lag actual demand.
- **Antitrust and confidentiality:** if one vendor manages several competing customers, demand data must be protected by firewalls.
- **Legal and tax exposure:** title, insolvency, and cross-border treatment of consigned stock can create unexpected liabilities.

### Implementation Guidance

1. **Segment items** by volume, variability, value, and shelf life to decide which items suit VMI, consignment, CVMI, or neither.
2. **Align master data:** item identifiers, units of measure, pack sizes, locations, and lead times.
3. **Integrate data flows:** choose EDI or API feeds, set frequency and tolerances, and define exception handling for missing or inconsistent data.
4. **Set initial parameters:** compute min/max or order-up-to levels from demand variability, lead time, and review period, then apply physical and financial caps.
5. **Define the commercial model:** pricing, consignment fees or premiums, title transfer, payment terms, aging and buy-back rules, and a method for sharing coordination savings.
6. **Write service-level and incentive terms** that counter the arrangement's natural bias, such as caps against over-shipping or penalties against under-stocking.
7. **Pilot** with a limited set of items and locations, and run parallel records until counts reconcile.
8. **Audit regularly:** count consigned stock, reconcile consumption, and review aging.
9. **Review parameters and KPIs** on a fixed cadence, and re-segment items when demand patterns change.
10. **Plan the exit:** agree how stock is returned, bought out, or transferred if the arrangement ends.

### Limitations and Assumptions

- Formulas assume independent, roughly normal demand and fixed lead times. Intermittent or lumpy demand needs empirical or count-based methods.
- The coordination, capital-cost, and consignment examples are deliberately simplified single-vendor, single-customer or single-period models. Real programs involve many items, shared capacity, and multi-party contracts.
- The base-stock fractile result is a standard backorder-case formula. Lost-sales settings, batch constraints, and non-stationary demand change it.
- Accounting, tax, and legal points are general orientation only. Treatment varies by jurisdiction, contract, and facts.
- Numerical results are rounded and may vary slightly with library version and floating-point handling. Real-world behavior may differ from model predictions.

**Conclusion**

VMI and consignment re-allocate decisions, cost, and risk between adjacent tiers. VMI converts consumption visibility into shorter review periods, less order noise, and coordinated lot sizes. Consignment shifts financing and obsolescence risk to the supplier, and creates value when the supplier's cost of capital, pooling ability, or control of stock is better than the customer's. Each arrangement carries a predictable incentive bias: over-shipping, hoarding, or under-stocking. Sound programs pair accurate data and well-chosen parameters with contracts that share savings and counter that bias.

**Related Topics**

- Risk pooling and centralization effects
- Multiechelon inventory theory and echelon base-stock policies
- Bullwhip effect and demand information sharing
- Joint economic lot sizing and supply chain coordination contracts
- Revenue-sharing, buy-back, and quantity-flexibility contracts
- Supplier hubs, call-off stock, and third-party logistics models
- Inventory allocation and fair-share rules under scarcity
- Collaborative planning, forecasting, and replenishment (CPFR)
- Consignment accounting, revenue recognition, and secured-transaction law
- Inventory KPIs: fill rate, days of supply, turns, and GMROI