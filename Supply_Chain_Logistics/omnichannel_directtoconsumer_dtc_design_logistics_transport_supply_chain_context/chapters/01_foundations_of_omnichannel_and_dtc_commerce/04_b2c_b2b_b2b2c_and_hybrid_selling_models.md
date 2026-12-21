## B2C, B2B, B2B2C, and Hybrid Selling Models


### Overview and Scope

A **selling model** defines who buys, who pays, who receives the goods, and who owns the customer relationship. Four models matter most in omnichannel and Direct-to-Consumer (DTC) design:

- **B2C (Business to Consumer):** a business sells to individual end customers.
- **B2B (Business to Business):** a business sells to another business that consumes or resells the goods.
- **B2B2C (Business to Business to Consumer):** a business sells to or through a partner business that serves the end consumer, so two customer relationships exist in one transaction chain.
- **Hybrid:** one company runs two or more of these models at once, usually from a shared inventory pool and shared commerce platform.

The model determines the order profile (lines and units per order), pricing logic, payment terms, fulfillment method, transport mode, documents, returns process, and data ownership. A supply chain designed for one model often performs badly when another is added without redesign.

### Definitions and Working Vocabulary

| Term | Meaning |
| --- | --- |
| **DTC** | A brand selling its own products directly to consumers through channels it owns or controls. DTC is a form of B2C. |
| **Omnichannel** | An approach in which channels share inventory, orders, and customer data to give a consistent customer experience. |
| **Account** | A B2B customer entity, often with a hierarchy (parent company, subsidiaries, buyers, ship-to and bill-to locations). |
| **MOQ (Minimum Order Quantity)** | The smallest quantity a seller accepts per order or per line. |
| **Net terms** | Payment due a set number of days after invoice, such as net 30. |
| **EDI (Electronic Data Interchange)** | Standardized electronic exchange of business documents, such as purchase orders and invoices. |
| **ASN (Advance Ship Notice)** | An electronic notice sent before delivery that describes what is in a shipment. |
| **Drop-ship** | The seller or supplier ships directly to the end consumer on behalf of a partner, who never handles the goods. |
| **MAP / MSRP** | Minimum Advertised Price and Manufacturer's Suggested Retail Price, price-governance references used with resellers. |
| **3PL** | Third-party logistics provider performing warehousing and fulfillment. |

### Model Profiles

#### B2C

- **Buyer:** an individual making a personal decision, usually with a short decision cycle.
- **Order profile:** few lines and few units per order.
- **Price:** published list price with promotions and coupons; tax-inclusive display is common in some jurisdictions.
- **Payment:** card, wallet, or buy-now-pay-later at checkout, so cash is received quickly.
- **Fulfillment:** each-picking, individual parcels, last-mile delivery, home or pickup-point delivery.
- **Returns:** high volume in some categories, consumer-friendly windows, refund to original tender.
- **Customer service:** many low-value contacts, largely self-service and chat.

#### B2B

- **Buyer:** a procurement team or authorized buyers acting for a company, often within approval workflows.
- **Order profile:** many lines, higher units per line, ordered in cases or pallets, often repeat or scheduled orders.
- **Price:** contract prices, customer-specific price lists, volume tiers, quotes, and negotiated discounts.
- **Payment:** net terms with credit limits and credit checks; invoicing replaces card at checkout.
- **Fulfillment:** case and pallet picking, Less-than-Truckload (LTL) or Full Truckload (FTL) freight, appointment-based delivery, and labeling or documentation that the receiving company requires.
- **Returns:** authorization (RMA), restocking fees, credit memos, damage and shortage claims.
- **Customer service:** account managers, self-service portals, order-status and reorder tools.

Common B2B documents and standards:

- EDI X12 transaction sets: 850 (purchase order), 855 (purchase order acknowledgment), 856 (ASN), 810 (invoice), 997 (functional acknowledgment). The UN/EDIFACT equivalents are ORDERS, DESADV, and INVOIC.
- GS1 identifiers: the **SSCC (Serial Shipping Container Code, 18 digits)** on GS1-128 labels identifies each pallet or carton for receiving.
- **Retailer compliance requirements ("routing guides"):** large retail buyers specify labels, carton and pallet standards, carrier choice, and delivery windows, and may issue chargebacks for non-compliance or missed **OTIF (On Time In Full)** targets.
- **Punch-out catalogs (cXML, OCI):** let a buyer's procurement system browse the seller's catalog and return a cart.
- **Tax treatment:** B2B sales commonly involve tax exemption certificates or, in cross-border European trade, reverse-charge VAT. Rules vary by jurisdiction.

#### B2B2C

B2B2C sells to or through a partner that owns the final customer interaction, or serves the end consumer on the partner's behalf. Common patterns:

| Pattern | Description | Logistics consequence |
| --- | --- | --- |
| **Wholesale to retailer** | Brand sells to a retailer, who sells to consumers | Bulk flows to retailer; the brand has limited consumer data |
| **Marketplace seller** | Seller supplies goods to a platform's consumers; platform owns checkout and often the customer relationship | Seller ships to consumers (or to platform warehouses) under platform service levels |
| **Drop-ship partnership** | Partner lists the brand's products; the brand ships each order to the partner's customer | Each-pick and parcel flows with partner-branded paperwork and tracking feeds |
| **White-label or embedded commerce** | Brand's products or service appear inside a partner's site or app under the partner's brand | Partner-facing APIs, branded packaging options, partner-level settlement |
| **Dealer or franchise network** | Manufacturer sells to dealers who sell to end consumers | Bulk and service-parts flows to dealers; warranty and returns across two parties |
| **Corporate or benefits programs** | A business buys on behalf of its employees or members, who receive goods individually | Single contract and billing, many individual consumer shipments |

Key B2B2C questions to settle by contract:

- Who owns the end-consumer data and what consent covers it?
- Whose brand appears on packaging, packing slips, and tracking messages?
- Who handles customer service and returns, and how are refunds settled?
- Who holds inventory, and who bears loss, damage, and markdown risk?
- What delivery service levels apply, and who pays when they are missed?

#### Hybrid

A hybrid company sells through several models from one inventory pool: for example, a manufacturer that runs a DTC store, wholesales to retailers, supplies drop-ship partners, and serves business accounts through a portal. The hybrid challenge is operating different order profiles, prices, and service promises without duplicating stock or creating internal conflict.

### Comparison Across Models

| Dimension | B2C | B2B | B2B2C |
| --- | --- | --- | --- |
| Buyer | Individual | Business account | Partner, then end consumer |
| Typical unit of flow | Each | Case or pallet | Each (drop-ship) or bulk to partner |
| Typical order profile (illustrative) | 1 to 3 lines, few units | Many lines, many units | Consumer-size orders under partner rules |
| Pricing | List and promotion | Contract, tiered, quoted | Partner cost or transfer price, plus partner retail price |
| Payment | At checkout | Net terms, credit limit | Partner settlement, often periodic |
| Cash cycle | Fast | Slower (accounts receivable) | Depends on partner terms |
| Transport | Parcel, last mile | LTL, FTL, parcel | Parcel (drop-ship) or freight to partner |
| Documents | Packing slip, receipt | PO, ASN, BOL, invoice | Partner-branded slip, tracking feed, settlement report |
| Returns | Consumer returns | RMA, credit memo, claims | Routed per contract, to partner or brand |
| Customer data | Brand owns | Brand owns the account | Often shared or held by partner |
| Main risks | Acquisition cost, returns, shipping cost | Credit risk, compliance penalties, price pressure | Dependence on partner, data and brand control |

### Hybrid Operating Model Diagram

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 345" width="760" height="345" role="img">
<title>Hybrid Selling Model: Shared Inventory Serving Three Lanes (svg_diagram)</title>
<rect width="760" height="345" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hybrid Selling Model: Shared Inventory Serving Three Lanes (svg_diagram)</text>
<rect x="20" y="110" width="190" height="120" rx="8" fill="#3b82f6" stroke="#1e3a8a" />
<text x="115" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">Shared inventory</text>
<text x="115" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">and commerce platform</text>
<text x="115" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">One stock position</text>
<text x="115" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Allocation rules</text>
<line x1="210" y1="170" x2="298" y2="80" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<line x1="210" y1="170" x2="298" y2="170" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<line x1="210" y1="170" x2="298" y2="260" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<rect x="300" y="50" width="280" height="60" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="440" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B2C lane</text>
<text x="440" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Eaches, parcel, pay at checkout</text>
<rect x="300" y="140" width="280" height="60" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="440" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B2B lane</text>
<text x="440" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cases and pallets, LTL/FTL, EDI, net terms</text>
<rect x="300" y="230" width="280" height="60" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="440" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B2B2C lane</text>
<text x="440" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Partner-branded drop-ship, tracking feed</text>
<line x1="580" y1="80" x2="618" y2="80" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<line x1="580" y1="170" x2="618" y2="170" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<line x1="580" y1="260" x2="618" y2="260" stroke="#1e3a8a" stroke-width="2" marker-end="url(#arr2)" />
<rect x="620" y="50" width="120" height="60" rx="6" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="680" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Consumer</text>
<rect x="620" y="140" width="120" height="60" rx="6" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="680" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Business buyer</text>
<rect x="620" y="230" width="120" height="60" rx="6" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="680" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Partner, then</text>
<text x="680" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">end consumer</text>
<text x="380" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">One stock pool, three order profiles: each lane has its own pricing, documents, transport, and returns rules.</text>
</svg>

### Order Routing by Selling Model

```mermaid
flowchart TD
    A["Incoming order"] --> B{"Buyer type"}
    B -->|"Individual consumer"| C["B2C profile<br/>each-pick, parcel, pay at checkout"]
    B -->|"Business account"| D["B2B profile<br/>contract price, credit check, case or pallet"]
    B -->|"Partner order for end consumer"| E["B2B2C profile<br/>partner SKU mapping, drop-ship, partner branding"]
    C --> F["Allocate inventory"]
    D --> F
    E --> F
    F --> G["Select node and carrier"]
    G --> H["Ship, track, invoice or settle"]
    H --> I["Returns and claims handled by model"]
```

### B2B Quote-to-Cash Cycle

```mermaid
flowchart LR
    A["Quote or purchase order<br/>EDI 850, portal, punch-out"] --> B["Price and terms validation"]
    B --> C["Credit check"]
    C --> D["Order acknowledgment<br/>EDI 855"]
    D --> E["Pick, pack, label<br/>SSCC, GS1-128"]
    E --> F["ASN sent<br/>EDI 856"]
    F --> G["Ship and deliver<br/>LTL, FTL, parcel"]
    G --> H["Invoice<br/>EDI 810"]
    H --> I["Payment on terms<br/>net 30, net 60"]
    I --> J["Cash application and claims"]
```

### Quantitative Foundations

**Working capital and receivables.** B2C revenue is typically collected within days, while B2B revenue sits in receivables for the payment term. Days Sales Outstanding (DSO) is:

$$DSO = \frac{AR}{Revenue} \times \text{days in period}$$

The cash conversion cycle combines inventory, receivables, and payables:

$$CCC = DIO + DSO - DPO$$

where $DIO$ is days of inventory outstanding and $DPO$ is days payable outstanding.

**Example.** A B2B line with monthly sales of $1,000,000 and a DSO of 45 days has average daily sales of about $33,333, so receivables are roughly $1.5 million. A B2C line with the same sales and about 3 days of card settlement ties up only about $100,000.

**Cost of skipping early-payment discounts.** For terms of "d/t net N" (discount $d$ if paid within $t$ days, otherwise full amount due at day $N$), the approximate annualized cost of not taking the discount is:

$$r_{annual} \approx \frac{d}{1-d} \times \frac{365}{N-t}$$

**Example.** For terms 2/10 net 30: $\frac{0.02}{0.98} \times \frac{365}{20} \approx 0.372$, or about 37% annualized. This is why buyers often take early-pay discounts and why sellers weigh them against their own cost of capital.

**Inventory allocation between lanes.** When one stock pool serves a high-margin lane and a lower-margin lane, and the lower-margin orders arrive first, Littlewood's rule gives the quantity to protect for the high-margin lane. With demand $D_H$ for the high-margin lane and unit margins $m_H > m_L$, protect $y^*$ units where:

$$P(D_H > y^*) = \frac{m_L}{m_H}$$

**Example.** B2C contribution is $45 per unit and B2B contribution is $30 per unit. B2C demand over the planning window is normal with mean 200 and standard deviation 40.

- $P(D_C > y^*) = \frac{30}{45} \approx 0.667$, so $z \approx -0.43$.
- $y^* = 200 - 0.43 \times 40 \approx 183$ units protected for B2C.
- The remainder can be committed to B2B orders as they arrive.

The rule assumes a single period, independent demand, and no contractual priority. Contract commitments, service-level penalties, and strategic accounts often override margin-based protection.

**Cost-to-serve view.** A per-order cost model works across models:

$$C_{order} = C_{handling} + \sum_{i} \left(c_{line} + q_i \cdot c_{unit}\right) + C_{freight} + C_{admin}$$

where $q_i$ is units on line $i$, $c_{line}$ and $c_{unit}$ are per-line and per-unit handling costs, and $C_{admin}$ covers documents, credit, claims, and invoicing. B2C orders are dominated by $C_{freight}$ and $C_{handling}$ per small order, while B2B orders carry larger line and unit counts plus $C_{admin}$.

### Implementation Sketch: Routing, Pricing, and Protection Levels

```python
from dataclasses import dataclass
from enum import Enum
from statistics import NormalDist

class Model(Enum):
    B2C = "B2C"
    B2B = "B2B"
    B2B2C = "B2B2C"

@dataclass
class OrderLine:
    sku: str
    qty: int
    uom: str = "EA"          # EA, CASE, PALLET

@dataclass
class Order:
    order_id: str
    buyer_type: str          # "consumer", "business", "partner"
    lines: list
    account_id: str | None = None
    partner_id: str | None = None

PROFILES = {
    Model.B2C:   {"unit": "each", "carrier": "parcel",
                  "payment": "card at checkout", "docs": ["packing slip"]},
    Model.B2B:   {"unit": "case or pallet", "carrier": "LTL/FTL or parcel",
                  "payment": "net terms with credit check",
                  "docs": ["PO", "ASN", "BOL", "invoice"]},
    Model.B2B2C: {"unit": "each", "carrier": "parcel, partner-branded",
                  "payment": "partner settlement",
                  "docs": ["partner packing slip", "tracking feed"]},
}

def classify(order: Order) -> Model:
    return {"consumer": Model.B2C,
            "business": Model.B2B,
            "partner": Model.B2B2C}[order.buyer_type]

def credit_ok(order_value, credit_limit, open_ar) -> bool:
    return open_ar + order_value <= credit_limit

def resolve_b2b_price(list_price, qty, tiers, customer_price=None):
    # Customer-specific contract price overrides tier discounts
    if customer_price is not None:
        return customer_price
    discount = 0.0
    for min_qty, d in sorted(tiers):
        if qty >= min_qty:
            discount = d
    return round(list_price * (1 - discount), 2)

def protection_level(mean, sd, margin_low, margin_high):
    ratio = margin_low / margin_high
    z = NormalDist().inv_cdf(1 - ratio)
    return mean + z * sd

tiers = [(1, 0.00), (50, 0.05), (200, 0.10)]
print(resolve_b2b_price(20.00, 120, tiers))                       # 19.0
print(resolve_b2b_price(20.00, 120, tiers, customer_price=17.5))  # 17.5
print(round(protection_level(200, 40, 30, 45)))                   # 183
```

**Output**: `19.0`, `17.5`, and `183`. A 120-unit order at a $20.00 list price earns a 5% tier discount, a contract price overrides the tier, and 183 units are protected for the higher-margin lane.

### Data Model Differences

| Entity | B2C | B2B | B2B2C |
| --- | --- | --- | --- |
| Customer | Individual with one or more addresses | Account hierarchy: parent, child accounts, buyers, bill-to and ship-to locations | Partner account plus end-consumer record |
| Price source | List price and promotions | Customer price list, contract, tier, quote | Partner price list, plus partner retail price if shared |
| Order header | Consumer, payment token | PO number, approver, terms, credit status | Partner order ID, end-consumer ship-to, branding flags |
| Identifiers | Email, phone, loyalty ID | Account number, tax ID, DUNS or similar | Partner ID, partner SKU mapping |

**Example** B2B2C drop-ship order:

```json
{
  "order_id": "PRT-558201",
  "model": "B2B2C",
  "partner_id": "PARTNER-042",
  "partner_order_ref": "P042-99381",
  "ship_to": {"name": "End Consumer", "address": "address on file"},
  "lines": [{"partner_sku": "P042-JKT-BLK-M", "brand_sku": "JKT-BLK-M", "qty": 1}],
  "branding": {"packing_slip": "partner", "packaging": "neutral"},
  "returns": {"route": "partner_return_center", "credit_to": "partner"},
  "settlement": {"basis": "partner_cost_price", "cycle": "monthly"}
}
```

### Fulfillment and Transport Design for Hybrid Operations

- **Dual-mode warehouse layout:** reserve storage in pallet or case form, a forward-pick area for each-picking, and pack stations configured for parcel and for B2B labeling and palletizing.
- **Replenishment from reserve to forward pick** keeps each-pick faces stocked without disrupting case-pick or pallet flows.
- **Separate pick strategies:** batch or zone picking for small B2C orders, line or pallet picking for B2B orders.
- **Carrier mix:** parcel carriers for B2C and drop-ship, LTL and FTL for B2B, with appointment scheduling for large receivers.
- **Compliance controls:** label verification, ASN accuracy, and carton and pallet standards to avoid chargebacks.
- **Allocation rules:** priority tiers, protect levels, and contractual commitments applied before orders release to pick.
- **Labor planning:** B2B batch arrivals and B2C peaks occur at different times, so shared labor pools need cross-training and shift planning.
- **Returns lanes:** consumer returns, B2B RMA returns, and partner returns follow different inspection, credit, and disposition paths.

### Pricing and Channel Conflict Governance

- **Price integrity:** a brand selling DTC at list price while wholesaling at a discount to retailers may use MSRP and MAP policies to limit undercutting. Legal treatment of pricing policies varies by jurisdiction and should be reviewed locally.
- **Assortment separation:** reserving some SKUs, bundles, or pack sizes for specific channels reduces direct price comparison.
- **Promotion calendar coordination:** DTC promotions timed against retailer promotions can trigger complaints or margin support claims.
- **Partner data sharing:** agreements define which end-consumer data flows to which party, and under which consent.
- **Service-level consistency:** if DTC receives faster delivery than wholesale partners, partners may escalate; allocation priorities should be explicit.

### Decision Factors for Choosing and Combining Models

| Factor | Points toward B2C or DTC | Points toward B2B | Points toward B2B2C |
| --- | --- | --- | --- |
| Customer relationship value | High value in owning data and lifecycle | Account relationships matter more than individual users | Partner reach is worth sharing the relationship |
| Order profile | Small orders at scale | Large recurring orders | Mixed, driven by partner |
| Capital and credit tolerance | Low tolerance for receivables | Able to fund terms | Depends on partner credit |
| Marketing capability | Strong direct acquisition capability | Sales team and account management | Partner marketing and platform traffic |
| Operational readiness | Parcel and returns capability | Freight, EDI, compliance capability | Integration and partner management capability |
| Brand control priority | High | Moderate | Lower, unless contract protects it |

### Risks and Common Failure Modes

- **Shared stock without allocation rules:** B2C demand spikes consume stock committed to B2B customers, causing missed commitments and penalties.
- **B2C systems stretched to B2B:** missing account hierarchies, customer pricing, credit checks, and EDI.
- **B2B processes stretched to B2C:** slow, document-heavy flows applied to consumer orders.
- **Compliance penalties:** retailer chargebacks for label, ASN, and OTIF failures.
- **Credit exposure:** concentrated receivables from a few large accounts.
- **Partner dependence:** loss of customer data and brand control in B2B2C arrangements.
- **Reverse logistics confusion:** unclear responsibility for returns, refunds, and claims across parties.
- **Tax and regulatory mistakes:** wrong treatment of B2B versus B2C taxes and consumer protection rules; requirements vary by jurisdiction.

### Key Performance Indicators by Model

| Model | Selected KPIs |
| --- | --- |
| B2C | Conversion rate, AOV, cost per order shipped, delivery on time, return rate, customer acquisition cost |
| B2B | OTIF, fill rate, order accuracy, compliance chargeback rate, DSO, credit loss, quote-to-order time, share of orders via self-service or EDI |
| B2B2C | Partner SLA attainment, drop-ship cycle time, tracking-feed accuracy, partner return rate, settlement accuracy and timing |
| Hybrid | Allocation conflicts, stockouts by lane, margin by lane, shared labor utilization, cross-lane service-level gaps |

**Key Points**

- Selling models differ in buyer, price logic, payment terms, unit of flow, documents, returns, and data ownership, and each pushes supply chain design in a different direction.
- B2C is parcel-oriented with fast cash collection; B2B is freight- and document-oriented with credit and compliance exposure; B2B2C adds a partner who shares or controls the end-consumer relationship.
- Hybrid operations share inventory but need lane-specific rules for pricing, allocation, fulfillment, and returns.
- Working capital differs sharply: receivables, DSO, and early-pay terms matter in B2B, while shipping and returns dominate B2C economics.
- Allocation between lanes can use margin-based protection levels, such as Littlewood's rule, subject to contractual commitments.
- Governance of price, data, and service levels is as important as the technical architecture in hybrid and B2B2C setups.

**Conclusion**

Choosing and combining selling models is a supply chain design decision as much as a commercial one. B2C, B2B, B2B2C, and hybrid models each define a different order profile and a different set of obligations. A hybrid design works when shared inventory is paired with explicit allocation rules, lane-specific fulfillment and compliance processes, and clear partner agreements on data, branding, and returns.

**Related Topics**

- B2B ecommerce portals, punch-out, and EDI integration
- Contract pricing, tiered pricing, and quote management
- Credit management, payment terms, and working capital
- Retailer compliance, GS1 labeling, and chargeback avoidance
- Drop-ship program design and partner integration
- Marketplace seller operations and platform fulfillment programs
- Inventory allocation and demand prioritization across channels
- Dual-mode warehouse design for each, case, and pallet picking
- Channel conflict management and price governance
- Returns and reverse logistics across consumer, business, and partner flows