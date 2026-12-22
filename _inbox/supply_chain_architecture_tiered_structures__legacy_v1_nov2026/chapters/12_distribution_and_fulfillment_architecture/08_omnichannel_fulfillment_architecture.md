## Omnichannel Fulfillment Architecture


### Overview

**Omnichannel fulfillment architecture** is the set of systems, data models, network nodes, and decision rules that lets an organization accept an order through any channel and fulfill it from any eligible location. It relies on one view of inventory and one customer promise.

Key terms:

- **Channel:** a customer touchpoint, such as a website, mobile app, store, marketplace, call center, or B2B portal.
- **Node:** a physical or contractual location that holds stock or performs fulfillment work. Examples are a distribution center (DC), fulfillment center (FC), store, dark store, third-party logistics provider (3PL), drop-ship supplier, or pickup point.
- **Tier (echelon):** a layer of the supply network between the source of goods and the customer. In omnichannel networks, the tiers that replenish stores (central DC, regional DC) also fulfill customer orders directly. This blurs the traditional split between the "store replenishment network" and the "e-commerce network."
- **Order management system (OMS):** the system that captures orders, decides where and how to fulfill them, and tracks them to completion. It is also called a distributed order management (DOM) system.
- **Available-to-promise (ATP):** the quantity of an item that can be committed to new orders without breaking existing commitments.

#### Maturity of Channel Integration

| Stage | Characteristics | Inventory | Fulfillment |
| --- | --- | --- | --- |
| Single-channel | One selling channel | One pool | One flow |
| Multichannel | Several channels run independently | Separate pools per channel | Separate flows |
| Cross-channel | Some shared services, such as a pickup-in-store pilot | Partially shared | Limited cross-use of nodes |
| Omnichannel | Unified inventory, promise, and orchestration | One logical pool with policy-based segmentation | Any node can serve any channel |
| Adaptive | Policies tuned by data and optimization | Dynamic allocation and probabilistic buffers | Continuously rebalanced routing |

**Key Points**

- The architecture separates **what the customer is promised** (promising), **where the order is served from** (sourcing and routing), and **how it is executed** (node systems and carriers).
- A reliable unified inventory view is the foundation. A promise built on inaccurate stock data creates cancellations, split shipments, and lost trust.
- Every fulfillment model trades cost, speed, inventory risk, and operational complexity. No single model dominates.
- Store inventory is the largest lever and the largest risk. It adds proximity and avoids extra stock, but it competes with in-store customers and has lower record accuracy than a DC.
- Reservation and payment steps need strong consistency. Browsing and tracking can tolerate eventual consistency.
- Costs, thresholds, and service targets in this reference are illustrative. Behavior varies by retailer, product category, geography, and carrier market.

---

### Reference Architecture

(svg_diagram) The diagram shows the layers from customer channels to physical execution. Each layer exposes interfaces upward and publishes events to a shared backbone.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 520" role="img" aria-labelledby="ofa1">
<title id="ofa1">Omnichannel Fulfillment Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="520" fill="#ffffff" />
<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Omnichannel Fulfillment Reference Architecture (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#374151">
<text x="12" y="80">Channels</text>
<text x="12" y="150">Experience</text>
<text x="12" y="222">Orchestration</text>
<text x="12" y="300">Inventory</text>
<text x="12" y="376">Execution</text>
<text x="12" y="450">Transport</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#111827" text-anchor="middle">
<rect x="140" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="194" y="80">Web</text>
<rect x="262" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="316" y="80">Mobile app</text>
<rect x="385" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="439" y="80">Store POS</text>
<rect x="507" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="561" y="80">Marketplace</text>
<rect x="630" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="684" y="80">Call center</text>
<rect x="752" y="50" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="806" y="80">B2B and EDI</text>
</g>
<g stroke="#374151" stroke-width="2">
<line x1="250" y1="100" x2="250" y2="123" marker-end="url(#ofaArrow)" />
<line x1="500" y1="100" x2="500" y2="123" marker-end="url(#ofaArrow)" />
<line x1="750" y1="100" x2="750" y2="123" marker-end="url(#ofaArrow)" />
<line x1="250" y1="165" x2="250" y2="188" marker-end="url(#ofaArrow)" />
<line x1="500" y1="165" x2="500" y2="188" marker-end="url(#ofaArrow)" />
<line x1="750" y1="165" x2="750" y2="188" marker-end="url(#ofaArrow)" />
<line x1="250" y1="245" x2="250" y2="268" marker-end="url(#ofaArrow)" />
<line x1="500" y1="245" x2="500" y2="268" marker-end="url(#ofaArrow)" />
<line x1="750" y1="245" x2="750" y2="268" marker-end="url(#ofaArrow)" />
<line x1="250" y1="320" x2="250" y2="343" marker-end="url(#ofaArrow)" />
<line x1="500" y1="320" x2="500" y2="343" marker-end="url(#ofaArrow)" />
<line x1="750" y1="320" x2="750" y2="343" marker-end="url(#ofaArrow)" />
<line x1="250" y1="400" x2="250" y2="423" marker-end="url(#ofaArrow)" />
<line x1="500" y1="400" x2="500" y2="423" marker-end="url(#ofaArrow)" />
<line x1="750" y1="400" x2="750" y2="423" marker-end="url(#ofaArrow)" />
</g>
<rect x="140" y="125" width="720" height="40" rx="6" fill="#e0e7ff" stroke="#3730a3" stroke-width="2" />
<text x="500" y="150" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Experience services and API gateway: cart, checkout, order status, store apps</text>
<g font-family="sans-serif" text-anchor="middle" fill="#111827">
<rect x="140" y="190" width="130" height="55" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="205" y="213" font-size="12" font-weight="bold">Order management</text>
<text x="205" y="231" font-size="10" fill="#374151">lifecycle, OMS</text>
<rect x="288" y="190" width="130" height="55" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="353" y="213" font-size="12" font-weight="bold">Promising</text>
<text x="353" y="231" font-size="10" fill="#374151">ATP, delivery dates</text>
<rect x="435" y="190" width="130" height="55" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="500" y="213" font-size="12" font-weight="bold">Sourcing and routing</text>
<text x="500" y="231" font-size="10" fill="#374151">node selection, splits</text>
<rect x="583" y="190" width="130" height="55" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="648" y="213" font-size="12" font-weight="bold">Payments and fraud</text>
<text x="648" y="231" font-size="10" fill="#374151">authorize, capture</text>
<rect x="730" y="190" width="130" height="55" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="795" y="213" font-size="12" font-weight="bold">Returns</text>
<text x="795" y="231" font-size="10" fill="#374151">authorize, disposition</text>
</g>
<rect x="140" y="270" width="720" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="500" y="291" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Unified inventory ledger and event backbone</text>
<text x="500" y="309" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#374151">on hand, allocated, reserved, inbound, safety stock, by node and SKU</text>
<g font-family="sans-serif" text-anchor="middle" fill="#111827">
<rect x="140" y="345" width="130" height="55" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="205" y="368" font-size="12" font-weight="bold">DC and FC</text>
<text x="205" y="386" font-size="10" fill="#374151">WMS, each-pick</text>
<rect x="288" y="345" width="130" height="55" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="353" y="368" font-size="12" font-weight="bold">Stores</text>
<text x="353" y="386" font-size="10" fill="#374151">ship, pick up, return</text>
<rect x="435" y="345" width="130" height="55" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="500" y="368" font-size="12" font-weight="bold">3PL</text>
<text x="500" y="386" font-size="10" fill="#374151">contract fulfillment</text>
<rect x="583" y="345" width="130" height="55" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="648" y="368" font-size="12" font-weight="bold">Drop-ship</text>
<text x="648" y="386" font-size="10" fill="#374151">supplier-held stock</text>
<rect x="730" y="345" width="130" height="55" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="795" y="368" font-size="12" font-weight="bold">Pickup points</text>
<text x="795" y="386" font-size="10" fill="#374151">curbside, lockers</text>
</g>
<rect x="140" y="425" width="720" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="500" y="450" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827">Transport and last mile: TMS, carrier rate shopping, labels, tracking</text>
<rect x="880" y="50" width="110" height="415" rx="6" fill="#f3f4f6" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" />
<g font-family="sans-serif" text-anchor="middle" fill="#111827">
<text x="935" y="190" font-size="12" font-weight="bold">Cross-cutting</text>
<text x="935" y="215" font-size="11">Master data</text>
<text x="935" y="238" font-size="11">Analytics</text>
<text x="935" y="261" font-size="11">Observability</text>
<text x="935" y="284" font-size="11">Security</text>
<text x="935" y="307" font-size="11">Rules and config</text>
</g>

<text x="500" y="495" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Arrows show requests and events moving between layers. Every layer publishes state changes to the backbone.</text>

</svg>

#### Layer Responsibilities

| Layer | Responsibility | Typical interfaces |
| --- | --- | --- |
| Channels | Capture demand and present options | Storefront, app, POS, marketplace connectors |
| Experience and API gateway | Authenticate, route, aggregate, and rate-limit calls | REST or GraphQL APIs, webhooks |
| Order management | Own the order record, lifecycle, splits, cancellations, and amendments | Order APIs, events |
| Promising | Compute availability and delivery options before commitment | Promise API |
| Sourcing and routing | Choose node, shipment grouping, and fulfillment method | Internal service called by the OMS |
| Payments and fraud | Authorize, capture, refund, and screen orders | Payment provider APIs |
| Inventory ledger | Maintain stock by node and SKU, support reservations | Reserve, release, adjust APIs, event stream |
| Execution systems | Pick, pack, stage, ship, hand over, and receive returns | WMS, store app, EDI, supplier APIs |
| Transport | Select carriers, buy labels, track shipments, and manage last mile | Carrier APIs, TMS |
| Cross-cutting | Master data, analytics, security, configuration | Data platform, policy store |

#### Design Principles

1. **One inventory truth.** Every unit has a node, a state, and a provenance. Channels never keep private stock counts.
2. **Promise first, commit second.** The promise service is read-optimized and advisory. The reservation step is authoritative.
3. **Node-agnostic orders.** An order is a customer-facing object. It is decomposed into **fulfillment requests**, one per node and shipment, so a single order can span several nodes and methods.
4. **Channel-agnostic services.** Promising, sourcing, and returns are shared services, not per-channel code.
5. **Policy as data.** Sourcing weights, thresholds, cutoffs, and eligibility rules are configuration, so operations can change them without a software release.
6. **Event-driven integration with idempotency.** Consumers tolerate duplicates and out-of-order events.
7. **Graceful degradation.** If a node or service fails, the system falls back to cached availability, alternate nodes, or longer promises instead of failing checkout.
8. **Closed feedback loop.** Promise accuracy, pick failures, and cancellations feed back into buffers and routing weights.

#### Composable Versus Monolithic OMS

| Aspect | Suite or monolithic platform | Composable services |
| --- | --- | --- |
| Time to first capability | Often faster | Slower initially |
| Flexibility | Constrained by the vendor roadmap | High, services are replaceable |
| Integration burden | Lower inside the suite | Higher, many contracts and events |
| Operational complexity | Lower | Higher, needs strong platform engineering |
| Scaling at peak | Scaled as a unit | Scale hot services (promise, inventory) independently |

The choice is organization-specific. Many companies combine a core OMS with specialized inventory and promising services.

---

### Fulfillment Network Tiers

(svg_diagram) The diagram shows how the same tiered network supports replenishment and several customer-facing fulfillment paths.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 430" role="img" aria-labelledby="ofa2">
<title id="ofa2">Tiered Fulfillment Network and Paths (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="430" fill="#ffffff" />
<text x="500" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Tiered Fulfillment Network and Paths (svg_diagram)</text>
<g font-family="sans-serif" text-anchor="middle" fill="#111827">
<rect x="20" y="175" width="140" height="80" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="90" y="210" font-size="13" font-weight="bold">Suppliers</text>
<text x="90" y="230" font-size="11" fill="#374151">manufacturers</text>
<rect x="215" y="175" width="140" height="80" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="285" y="210" font-size="13" font-weight="bold">Central DC</text>
<text x="285" y="230" font-size="11" fill="#374151">bulk and import</text>
<rect x="410" y="175" width="140" height="80" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="480" y="210" font-size="13" font-weight="bold">Regional FC</text>
<text x="480" y="230" font-size="11" fill="#374151">each-pick, parcels</text>
<rect x="605" y="175" width="140" height="80" rx="8" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="675" y="210" font-size="13" font-weight="bold">Stores</text>
<text x="675" y="230" font-size="11" fill="#374151">shelf and backroom</text>
<rect x="830" y="175" width="150" height="80" rx="8" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="905" y="210" font-size="13" font-weight="bold">Customer</text>
<text x="905" y="230" font-size="11" fill="#374151">home or pickup</text>
</g>
<g stroke="#374151" stroke-width="2" fill="none">
<line x1="160" y1="215" x2="213" y2="215" marker-end="url(#ofbArrow)" />
<line x1="355" y1="215" x2="408" y2="215" marker-end="url(#ofbArrow)" />
<line x1="550" y1="215" x2="603" y2="215" marker-end="url(#ofbArrow)" />
<line x1="745" y1="215" x2="828" y2="215" marker-end="url(#ofbArrow)" />
</g>
<g font-family="sans-serif" font-size="11" fill="#374151" text-anchor="middle">
<text x="187" y="207">replenish</text>
<text x="382" y="207">replenish</text>
<text x="577" y="207">replenish</text>
<text x="787" y="207">store sale</text>
</g>
<g stroke="#9a3412" stroke-width="2" fill="none" stroke-dasharray="6 4">
<path d="M90 173 L90 60 L935 60 L935 173" marker-end="url(#ofbArrowAlt)" />
<path d="M860 173 L860 110 L675 110 L675 173" marker-end="url(#ofbArrowAlt)" />
<path d="M675 257 L675 320 L875 320 L875 257" marker-end="url(#ofbArrowAlt)" />
<path d="M480 257 L480 365 L935 365 L935 257" marker-end="url(#ofbArrowAlt)" />
</g>
<g font-family="sans-serif" font-size="12" fill="#9a3412" text-anchor="middle">
<text x="500" y="50">Drop-ship: supplier ships direct to customer</text>
<text x="767" y="102">BOPIS and curbside: customer collects at store</text>
<text x="780" y="312">Ship from store or same-day courier</text>
<text x="700" y="357">Ship from FC by parcel or courier</text>
</g>

<text x="500" y="402" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Solid arrows: replenishment and in-store sales. Dashed arrows: customer fulfillment paths.</text>

<text x="500" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">One order and inventory layer decides which path each order line takes.</text>

</svg>

The same network, shown with the orchestration layer and the return flow:

```mermaid
flowchart LR
    SUP["Suppliers"] --> DC["Central DC"]
    SUP -.->|"Drop-ship"| CUS["Customer"]
    DC --> FC["Regional FC or 3PL"]
    DC --> STO["Stores"]
    FC --> STO
    FC -->|"Parcel"| CUS
    STO -->|"Ship from store or same-day"| CUS
    CUS -->|"BOPIS or curbside"| STO
    CUS -->|"Returns"| STO
    STO -->|"Returns consolidation"| FC
    OMS["Order and inventory orchestration"] -.-> DC
    OMS -.-> FC
    OMS -.-> STO
    OMS -.-> SUP
```

#### Node Types

| Node type | Typical role | Inventory profile | Pick method | Strengths | Constraints |
| --- | --- | --- | --- | --- | --- |
| Central or import DC | Bulk storage, replenishes downstream, may ship parcels | Deep, broad assortment | Pallet and case, sometimes each-pick | Scale economies, lowest unit handling cost | Distance from customers |
| Regional FC | E-commerce each-pick and parcel induction | Medium to deep | Each-pick, often with automation | Fast pick, carrier integration | Fixed cost, peak capacity limits |
| Store | Local stock, pickup, ship-from-store, returns | Shallow per SKU, wide range | Associate picking from shelf or backroom | Proximity, no extra stock needed | Labor competes with customers, lower inventory accuracy |
| Dark store or micro-fulfillment center | Non-public local node for fast delivery | Shallow, curated | Aisle or automated pick | Speed in dense areas | Needs order density, local rent |
| 3PL | Outsourced warehousing and fulfillment | Contracted | Varies | Elastic capacity | Integration effort, less direct control |
| Drop-ship supplier | Supplier fulfills on demand | Supplier-owned | Supplier-defined | No inventory carrying cost | Variable quality, stock data latency |
| Pickup point or locker | Final handoff location | None, transit only | Not applicable | Convenience, fewer failed deliveries | Capacity and dwell limits |

---

### Fulfillment Models

| Model | Description | Inventory source | Key architectural requirement |
| --- | --- | --- | --- |
| Ship from DC or FC | Standard parcel e-commerce | Central or regional node | Rate shopping, cutoff handling |
| Ship from store (SFS) | Store associates pick and ship online orders | Store stock | Reliable store inventory, pick-task app, capacity limits |
| Buy online, pick up in store (BOPIS) | Customer collects at the store | Store stock, or stock transferred to store | Reservation, ready-notification, handover verification |
| Ship to store | DC or FC ships to a store for pickup | Upstream node | Inbound tracking, store receiving, pickup SLA |
| Curbside | Pickup variant with staff bringing the order to the vehicle | Store stock | Arrival detection, curbside task queue |
| Same-day or on-demand delivery | Delivery within hours from a nearby node | Store or dark store | Real-time inventory, local courier integration, short cutoffs |
| Endless aisle | Associate orders an item the store lacks from elsewhere in the network | Any node | Associate-facing network availability, ship-to-customer or ship-to-store |
| Reserve online, pay in store | Item held, payment at pickup | Store stock | Hold expiration and release logic |
| Drop-ship | Supplier ships to the customer | Supplier | Supplier API or EDI, SLA monitoring |
| Marketplace | Third-party seller listed on the retailer's site, fulfilled by seller or platform | Seller or platform node | Seller onboarding, order feed, performance monitoring |
| Omni returns (BORIS) | Online purchase returned in store, or in-store purchase returned by mail | Return destination node | Cross-channel order lookup, refund rules, disposition routing |

**Common Segmentation Rule of Thumb (judgment-based, varies by context)**

- High-velocity, small items with dense demand favor store-based models.
- Bulky, fragile, or restricted items favor DC or FC fulfillment.
- Long-tail items favor central stock or drop-ship.
- Perishable and urgent items favor local nodes with short cutoffs.

---

### Inventory Visibility and Allocation

#### Inventory States

| State | Meaning | Visible to promise? |
| --- | --- | --- |
| On hand ($OH$) | Physically present and recorded | Starting point |
| Allocated ($A$) | Committed to an order, not yet picked | Subtracted |
| Reserved ($R$) | Soft or hard hold, such as a cart or pickup hold | Subtracted |
| Safety stock ($SS$) | Buffer withheld from sale to absorb record errors and demand variability | Subtracted |
| Inbound confirmed ($I$) | Stock with a confirmed receipt date | Added for dates on or after arrival |
| Held or unsellable | Damaged, quarantined, or on QA hold | Excluded |

$$ATP = \max(0,\; OH - A - R - SS + I_{confirmed})$$

A time-phased view accumulates inbound and committed quantities through each period $t$:

$$ATP_t = \max\Big(0,\; OH_0 + \sum_{\tau \le t} I_\tau - \sum_{\tau \le t} C_\tau - SS\Big)$$

**Example**

```python
def atp(on_hand, allocated, reserved, safety, inbound=0):
    return max(0, on_hand - allocated - reserved - safety + inbound)

def atp_by_period(on_hand, safety, inbound, committed):
    out, cum_in, cum_out = [], 0, 0
    for i, c in zip(inbound, committed):
        cum_in += i
        cum_out += c
        out.append(max(0, on_hand + cum_in - cum_out - safety))
    return out

print(atp(120, 35, 15, 10, 40))
print(atp_by_period(100, 10, [0, 50, 0], [30, 20, 45]))
```

**Output**

```text
100
[60, 90, 45]
```

The first call yields $120 - 35 - 15 - 10 + 40 = 100$. In the second, week 2 shows $100 + 50 - 50 - 10 = 90$, which reflects the inbound replenishment.

#### Reservations

- **Soft reservation:** a short-lived hold during checkout, released automatically after a time-to-live (TTL).
- **Hard reservation (allocation):** a commitment attached to a confirmed order and a specific node.
- **Consumption:** the reservation is converted to an inventory decrement at pick or shipment.
- **Release:** triggered by cancellation, timeout, reroute, or pickup expiry.

Reservations must be atomic per node and SKU. A conditional update that only succeeds if sufficient availability exists prevents overselling without locking the whole network.

#### Source of Truth by Node

| Node | Authoritative source | Typical update path |
| --- | --- | --- |
| DC, FC | Warehouse management system | Event on each receipt, pick, adjustment |
| Store | Store inventory system, POS, and cycle counts | Transaction feeds, scheduled count adjustments |
| 3PL | 3PL's WMS | EDI or API inventory advice |
| Drop-ship supplier | Supplier feed | Periodic or event-based stock feeds |

#### Store Exposure Thresholds

Store records are less accurate than DC records because of theft, mis-picks, misplaced stock, and unrecorded damage. Exposing the last unit of a store item to online channels is risky. A simple model assumes each recorded unit physically exists independently with probability $a$ (record accuracy). The probability that at least one real unit exists, given $n$ recorded units, is:

$$P(\text{at least one}) = 1 - (1-a)^n$$

| Recorded units $n$ | $a=0.95$ | $a=0.90$ |
| --- | --- | --- |
| 1 | 0.9500 | 0.9000 |
| 2 | 0.9975 | 0.9900 |
| 3 | 0.999875 | 0.9990 |

With $a=0.95$, exposing only items with at least two recorded units raises the chance of a successful pick from 95.00% to 99.75%. Units are not independent in practice, because errors cluster by location and category, so treat this as a directional model.

#### Cached Availability Buffer

When displayed availability is refreshed on an interval and the sale itself does not reserve stock, overselling can occur during the refresh lag. With sales arrival rate $\lambda$ per minute and refresh lag $\Delta$ minutes, a Poisson approximation suggests a buffer of:

$$B \approx \lambda\Delta + z\sqrt{\lambda\Delta}$$

**Example:** $\lambda=2$ units per minute, $\Delta=5$ minutes, $z=1.65$. The buffer is $10 + 1.65\sqrt{10} = 10 + 5.22 = 15.22$, so about 16 units. Synchronous reservation at checkout removes most of this need.

#### Channel Allocation Policies

| Policy | Description | Advantage | Drawback |
| --- | --- | --- | --- |
| Shared pool | All channels draw from one pool | Highest utilization, lowest stockouts | Fast channels can starve others without limits |
| Dedicated pools | Stock ring-fenced by channel | Predictable per channel | Duplicate safety stock, stranded inventory |
| Hybrid (protection levels) | Shared pool with reserves for priority channels or segments | Balances fairness and utilization | Needs tuning and monitoring |

A reserve for a priority channel can be set with a newsvendor critical ratio. If $c_u$ is the cost of an unmet unit (lost margin) and $c_o$ the cost of an excess unit, the reserve $Q^{*}$ satisfies:

$$F(Q^{*}) = \frac{c_u}{c_u + c_o}$$

**Example:** demand is normal with mean 200 and standard deviation 40, $c_u = 18$, and $c_o = 6$. The critical ratio is $18/24 = 0.75$, so $z = 0.6745$ and $Q^{*} = 200 + 0.6745 \times 40 \approx 227$ units.

#### Risk Pooling Across Nodes

Treating many stores' stock as one virtual pool reduces the safety stock needed for the same service level, because aggregate demand variability grows with $\sqrt{n}$ rather than $n$:

$$SS_{pooled} = z\,\sigma\sqrt{n}\sqrt{L}, \qquad SS_{separate} = n\,z\,\sigma\sqrt{L}$$

**Example:** 40 stores, weekly demand standard deviation $\sigma=3$ units per store, lead time $L=1$ week, $z=1.65$.

- Separate: each store holds $1.65 \times 3 = 4.95$ units, so $40 \times 4.95 = 198$ in total.
- Pooled: $\sigma_{pool} = 3\sqrt{40} \approx 18.97$, so $SS \approx 1.65 \times 18.97 \approx 31.3$.

The ideal reduction is about 84%. Real savings are smaller, because stock in different stores cannot be pooled for free. Cross-store shipping adds cost and delay, and demand is not fully independent.

---

### Order Promising

**Order promising** answers two questions before commitment: *can this be delivered*, and *by when, at what price, and by which method?*

#### Promise Inputs

- Real-time or near-real-time availability by node (ATP)
- Node calendars, cutoffs, and remaining capacity
- Processing time (pick, pack, stage) by node and method
- Carrier service levels and transit-time distributions by origin and destination
- Delivery address, service level, and customer or item restrictions
- Holiday calendars and surge capacity limits

#### Promise Date Calculation

$$D_{promise} = t_{ship} + T_{transit} + b$$

where $t_{ship}$ is the earliest carrier handoff after the node cutoff, $T_{transit}$ is transit time, and $b$ is an optional buffer. If carrier transit time is a random variable $T$ with cumulative distribution $F_T$, a promise at confidence level $\alpha$ uses:

$$T_{promise} = F_T^{-1}(\alpha)$$

**Example:** transit times from a given node and zone are 1 day 20% of the time, 2 days 55%, 3 days 20%, and 4 days 5%. The cumulative distribution is 20%, 75%, 95%, 100%. A 95% confidence promise is therefore 3 days.

#### Cutoff Logic

**Example**

```python
from datetime import datetime, date, time, timedelta

def next_business_day(d: date) -> date:
    d += timedelta(days=1)
    while d.weekday() >= 5:      # 5 = Saturday, 6 = Sunday
        d += timedelta(days=1)
    return d

def add_business_days(d: date, n: int) -> date:
    for _ in range(n):
        d = next_business_day(d)
    return d

def promise(order_ts: datetime, cutoff=time(15, 0), transit_days=2):
    ship_day = order_ts.date()
    if ship_day.weekday() >= 5 or order_ts.time() > cutoff:
        ship_day = next_business_day(ship_day)
    return ship_day, add_business_days(ship_day, transit_days)

for ts in (datetime(2026, 11, 10, 14, 30),
           datetime(2026, 11, 10, 15, 30),
           datetime(2026, 11, 13, 16, 0)):
    ship, deliver = promise(ts)
    print(f"{ts:%a %Y-%m-%d %H:%M} -> ships {ship:%a %m-%d}, delivers {deliver:%a %m-%d}")
```

**Output**

```text
Tue 2026-11-10 14:30 -> ships Tue 11-10, delivers Thu 11-12
Tue 2026-11-10 15:30 -> ships Wed 11-11, delivers Fri 11-13
Fri 2026-11-13 16:00 -> ships Mon 11-16, delivers Wed 11-18
```

A production version also needs node-specific cutoffs, time zones, holiday calendars, and carrier pickup schedules.

#### Promise Types

| Type | Description |
| --- | --- |
| ATP promise | Stock exists now, deliver by a computed date |
| Capable-to-promise (CTP) | Stock does not exist yet, but production or replenishment capacity can create it |
| Slot-based promise | Delivery or pickup window reserved against finite capacity |
| Pickup-ready promise | Order will be ready at the store within a stated time |
| Conditional promise | Date depends on a replenishment event or approval |

#### Capacity-Aware Promising

Nodes have finite labor, door, and carrier-pickup capacity. When a node nears its limit, the promise service should reduce the options it offers (later dates, higher fees, or removal of same-day) instead of accepting orders it cannot ship. Capacity can be modeled per time slot, with each accepted order consuming slot capacity.

---

### Sourcing and Routing

**Sourcing** decides which node or nodes fulfill each order line. **Routing** decides how the shipment travels (carrier, service, pickup, or delivery method).

```mermaid
flowchart TD
    A["Order received with lines and promise"] --> B["Filter nodes by availability and ship method"]
    B --> C["Filter by capacity, cutoff, and eligibility rules"]
    C --> D{"Any single node covers all lines?"}
    D -->|"Yes"| E["Score single-node candidates by total cost"]
    D -->|"No"| F["Evaluate split combinations with split penalty"]
    E --> G["Select lowest-scoring remaining candidate"]
    F --> G
    G --> H{"Atomic reservation succeeds?"}
    H -->|"Yes"| I["Release fulfillment request to node"]
    H -->|"No"| J{"Other candidates remain?"}
    J -->|"Yes"| G
    J -->|"No"| N["Backorder, substitute, or cancel with notice"]
    I --> K{"Node confirms pick?"}
    K -->|"Yes"| L["Ship or stage for pickup"]
    K -->|"Short or failed"| M["Reroute remaining quantity"]
    M --> B
```

#### Common Sourcing Strategies

| Strategy | Objective | Typical use |
| --- | --- | --- |
| Nearest node | Minimize distance and transit time | Same-day, perishable |
| Lowest landed cost | Minimize shipping plus handling plus opportunity cost | Standard orders |
| Single-shipment preference | Minimize the number of parcels | Customer experience and cost control |
| Inventory balancing | Use overstocked or aging stock first, protect scarce stock | Markdown avoidance |
| Capacity-aware | Respect node and carrier capacity | Peak periods |
| Priority and service-level | Favor premium customers or expedited tiers | Loyalty programs, SLAs |
| Margin-aware | Weigh product margin and markdown risk | High-value items |

Rules-based waterfalls are simple and transparent but become hard to maintain as exceptions multiply. Optimization models handle trade-offs more consistently but require good cost data and explainability. Many organizations use rules for eligibility and an optimizer or scoring function for selection.

#### Optimization Formulation

Let $x_{lk}=1$ if order line $l$ is sourced from node $k$. Let $y_k=1$ if node $k$ ships anything for the order, $c_{lk}$ the cost of serving line $l$ from node $k$, $q_l$ the quantity, $a_{lk}$ the available quantity at node $k$, $w_l$ the work content, and $Cap_k$ the remaining capacity. Let $\lambda$ be a penalty per additional shipment.

$$\begin{aligned}
\min \; & \sum_{l}\sum_{k} c_{lk}\,x_{lk} + \lambda \sum_{k} y_k \\
\text{s.t. } & \sum_{k} x_{lk} = 1 \quad \forall l \\
& q_l\,x_{lk} \le a_{lk} \quad \forall l,k \\
& \sum_{l} w_l\,x_{lk} \le Cap_k \quad \forall k \\
& x_{lk} \le y_k, \quad x_{lk},\,y_k \in \{0,1\}
\end{aligned}$$

This version assigns each line wholly to one node. Allowing a line to be split across nodes requires integer or continuous quantity variables. Checkout latency budgets are tight, so production systems often use heuristics, pre-filtering, or precomputed candidate lists instead of solving a full model per order.

#### Cost Components

The cost of serving a line from a node is typically:

$$c_{lk} = c^{ship}_{lk} + c^{handle}_{lk} + c^{opp}_{lk} + p^{fail}_{k}\,c^{reroute}$$

where $c^{opp}$ is opportunity cost (for example, the margin from a possible in-store sale of that unit before it is replenished), and $p^{fail}_{k}$ is the node's pick-failure probability.

**Example:** a store holds a unit with 15% chance of selling in-store before replenishment, at $18 margin. Opportunity cost is $0.15 \times 18 = \$2.70$.

**Example**

```python
from dataclasses import dataclass

@dataclass
class Node:
    name: str
    ship: float
    handle: float
    opportunity: float
    transit_days: int
    p_fail: float

REROUTE_COST = 7.50

def score(n):
    return n.ship + n.handle + n.opportunity + n.p_fail * REROUTE_COST

nodes = [
    Node("DC East",     9.40, 1.80, 0.40, 3, 0.02),
    Node("Regional FC", 6.20, 2.10, 0.60, 2, 0.02),
    Node("Store 114",   4.30, 5.20, 2.70, 1, 0.06),
]

def choose(nodes, max_days):
    eligible = [n for n in nodes if n.transit_days <= max_days]
    return sorted(eligible, key=score)

for days in (3, 2, 1):
    print(f"Promise <= {days} day(s):")
    for n in choose(nodes, days):
        print(f"  {n.name:<12} cost={score(n):>6.2f}")
```

**Output**

```text
Promise <= 3 day(s):
  Regional FC  cost=  9.05
  DC East      cost= 11.75
  Store 114    cost= 12.65
Promise <= 2 day(s):
  Regional FC  cost=  9.05
  Store 114    cost= 12.65
Promise <= 1 day(s):
  Store 114    cost= 12.65
```

The cheapest node under a 3-day promise is the regional FC. The store becomes the only eligible node once the customer chooses next-day delivery, and it is then selected despite higher cost because the promise constrains the choice.

#### Split Shipments

A split shipment fulfills one order from several nodes and creates several parcels.

**Example:** a two-item order.

| Option | Calculation | Cost |
| --- | --- | --- |
| Single node (regional FC has both items) | 7.10 shipping + 3.40 handling | $10.50 |
| Split: item A from store, item B from FC | (4.30 + 5.20) + (6.20 + 2.10) | $17.80 |

The split costs $7.30 more (about 69.5\%). The penalty $\lambda$ in the optimization model makes the router avoid splits unless the single-node option violates the promise, or splitting is much cheaper overall. Splits also hurt customer experience through multiple deliveries and returns.

---

### Execution at the Nodes

#### DC and FC Operations

- Orders arrive from the OMS as fulfillment requests and are released into waves or continuous batches.
- Picking is by each-pick, batch, zone, or automated systems.
- Packing includes carton selection, void fill, labeling, and carrier manifesting.
- Shipment confirmation and inventory decrements flow back as events.

#### Store Fulfillment

- Orders appear in a store task app, which provides pick lists, location hints, and substitution rules.
- Pickers work from shelves or backroom. Dedicated fulfillment staff or time-boxed windows reduce conflicts with shoppers.
- Short picks (an item not found) trigger an inventory flag, a cycle count, and a reroute.
- Packed orders go to a pickup shelf, a locker, a curbside bay, or a ship-from-store carrier handoff.
- Handover verifies identity through an order code, ID, or authorized-pickup rules.

**Store Pick Capacity**

$$Cap = \left\lfloor \frac{H \cdot 60 \cdot u}{t_{order}} \right\rfloor$$

where $H$ is hours of labor allocated per day, $u$ is target utilization, and $t_{order}$ is minutes per order.

**Example:** a pick-and-pack time of 9 items $\times$ 45 s picking + 120 s packing + 45 s labeling = 570 s = 9.5 min. With $H=3$ and $u=0.85$:

$$Cap = \left\lfloor \frac{3 \times 60 \times 0.85}{9.5} \right\rfloor = \lfloor 16.1 \rfloor = 16 \text{ orders per day}$$

The router uses such caps to avoid overloading a store.

#### BOPIS Flow

```mermaid
sequenceDiagram
    participant C as Customer
    participant W as Storefront
    participant O as OMS
    participant I as Inventory service
    participant S as Store system
    participant P as Payments
    C->>W: Checkout with pickup at Store 114
    W->>O: Create order with idempotency key
    O->>I: Reserve units at Store 114
    I-->>O: Reservation confirmed
    O->>P: Authorize payment
    P-->>O: Authorization approved
    O->>S: Release pick task
    S->>O: Picked and staged event
    O->>C: Ready for pickup notification
    C->>S: Arrives and shows order code
    S->>O: Handover confirmed
    O->>P: Capture payment
    O->>I: Consume reservation
```

Retailers typically commit to a ready-for-pickup window of a few hours and a hold period after which unclaimed orders are restocked and refunded. The exact windows vary by retailer.

#### Ship-from-Store with Failover

```mermaid
sequenceDiagram
    participant O as OMS
    participant S1 as Store A
    participant I as Inventory service
    participant F as Regional FC
    participant T as TMS
    O->>S1: Fulfillment request for 2 units
    S1-->>O: Short pick, 1 unit found
    O->>I: Flag store A record and adjust quantity
    O->>I: Reserve 1 unit at Regional FC
    I-->>O: Reservation confirmed
    O->>F: Fulfillment request for 1 unit
    F-->>O: Packed
    S1-->>O: Packed 1 unit
    O->>T: Rate shop and book carriers
    T-->>O: Labels and tracking numbers
    O->>O: Update promise and notify customer
```

#### Drop-Ship and 3PL Integration

- **Purchase order or fulfillment instruction:** sent by EDI or API with ship-to details, service level, and packing requirements.
- **Acknowledgment and ASN or tracking:** returned by the supplier with ship date and tracking number.
- **SLA monitoring:** acceptance time, ship time, cancellation rate, and stock-data accuracy per supplier.
- **Inventory feeds:** supplier availability is usually less reliable than owned stock, so apply higher safety buffers.

---

### Transport and Last Mile

- **Rate shopping:** choose a carrier and service by cost, transit time, and reliability, subject to the promise.
- **Label and manifest:** generated at pack time, with carrier APIs returning tracking numbers.
- **Delivery options:** standard parcel, expedited, scheduled window, same-day courier, pickup point, locker, and store collection.
- **Tracking and exception events:** carrier scans update order status and trigger customer notifications.
- **Failed delivery handling:** redelivery, reroute to a pickup point, or return to sender.

#### Route Density

Last-mile cost per stop falls as stop density rises, because fixed driving time is shared:

$$c_{stop} = \frac{c_{hr}\,(t_{drive} + n\,t_{service})}{n}$$

**Example:** vehicle and driver cost $c_{hr}=\$38$ per hour, driving time $t_{drive}=2.0$ h, service time 4 min per stop.

- 30 stops: $38 \times (2.0 + 30 \times 0.0667) / 30 = 38 \times 4.0 / 30 \approx \$5.07$ per stop
- 20 stops: $38 \times (2.0 + 20 \times 0.0667) / 20 = 38 \times 3.333 / 20 \approx \$6.33$ per stop

Delivery-slot pricing, order batching windows, and zone-based same-day cutoffs are common ways to raise density.

---

### Order Lifecycle and Exceptions

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Validated: Payment and fraud checks pass
    Created --> Cancelled: Validation fails
    Validated --> Sourced: Node and method selected
    Sourced --> Reserved: Inventory reserved
    Sourced --> Backordered: No eligible node
    Backordered --> Sourced: Stock arrives
    Reserved --> Released: Sent to node
    Released --> Picking
    Picking --> Packed: Pick complete
    Picking --> Rerouting: Short or failed pick
    Rerouting --> Sourced: Re-sourced
    Packed --> Shipped: Carrier scan
    Packed --> ReadyForPickup: Staged at store
    Shipped --> Delivered: Delivery scan
    ReadyForPickup --> PickedUp: Customer handover
    ReadyForPickup --> Expired: Pickup window lapses
    Expired --> Returned: Restock and refund
    Delivered --> ReturnRequested: Customer return
    PickedUp --> ReturnRequested
    ReturnRequested --> Returned: Received and dispositioned
    Cancelled --> [*]
    Delivered --> [*]
    PickedUp --> [*]
    Returned --> [*]
```

#### Common Exceptions

| Exception | Typical handling |
| --- | --- |
| Short pick or failed pick | Flag inventory record, trigger cycle count, reroute to the next candidate node |
| Node outage or capacity breach | Remove the node from eligibility, rebalance to alternates |
| Payment decline or fraud hold | Pause fulfillment, re-authorize or cancel, release reservations |
| Address failure | Validate at checkout, contact the customer, hold shipment |
| Carrier delay or loss | Re-ship or refund by policy, update the customer promise |
| Pickup no-show | Hold for the window, then restock and refund |
| Partial availability | Offer substitution, partial shipment, or backorder per customer choice |
| Damaged in transit | Claim with carrier, reship from the best node |

Long-running multi-step flows use **sagas**: a sequence of local transactions with compensating actions (release reservation, void authorization, notify customer) if a later step fails.

---

### Returns

```mermaid
flowchart TD
    R["Return initiated"] --> Q{"Return channel"}
    Q -->|"Store"| S["Inspect at store"]
    Q -->|"Mail or carrier drop-off"| H["Receive at returns center"]
    S --> G{"Condition"}
    H --> G
    G -->|"Resalable"| RS["Restock at nearest node with demand"]
    G -->|"Repairable"| RF["Refurbish and regrade"]
    G -->|"Vendor-claimable"| RV["Return to vendor"]
    G -->|"Unsellable"| LQ["Liquidate, donate, or recycle"]
    RS --> U["Update inventory ledger and refund"]
    RF --> U
    RV --> U
    LQ --> U
```

- **Cross-channel returns (BORIS and return by mail)** require the return service to look up orders from any channel and apply a single policy.
- **Refund timing** depends on policy: at carrier scan, at receipt, or after inspection.
- **Disposition routing** should send resalable stock to the node where it will sell fastest, which may be neither the origin node nor the receiving store.
- **Fraud controls** include return-rate limits per customer, serial or lot checks, and condition grading.
- **Inventory effects:** a restocked unit is re-added to the correct node state (sellable, held, or refurbish queue).

---

### Event-Driven Data Architecture

#### Core Events

| Event | Producer | Typical consumers |
| --- | --- | --- |
| OrderCreated, OrderValidated, OrderCancelled | OMS | Inventory, payments, analytics |
| InventoryAdjusted, InventoryReceived | WMS, store system | Inventory ledger, promise cache |
| ReservationCreated, ReservationReleased | Inventory service | OMS, promise service |
| FulfillmentRequested, ItemShortPicked, FulfillmentPacked | Node systems | OMS, customer notifications |
| ShipmentShipped, ShipmentDelivered, ShipmentException | TMS, carriers | OMS, customer service |
| PickupReady, PickupCompleted, PickupExpired | Store system | OMS, notifications |
| ReturnReceived, ReturnDispositioned | Returns service | Inventory, finance |

#### Event Envelope

```json
{
  "event_id": "evt-000123",
  "event_type": "ReservationCreated",
  "occurred_at": "2026-11-05T09:14:22Z",
  "source": "inventory-service",
  "correlation_id": "order-8841",
  "idempotency_key": "order-8841-line-2-node-114",
  "version": 3,
  "payload": {
    "node_id": "STORE-114",
    "sku": "SKU-77120",
    "qty": 2,
    "state": "HARD"
  }
}
```

#### Patterns

- **Transactional outbox:** write the business change and the outgoing event in one database transaction, then publish asynchronously, so state and events never diverge.
- **Idempotent consumers:** deduplicate by event ID or idempotency key so retries do not double-reserve or double-ship.
- **Versioned records:** use a version number or timestamp to ignore stale out-of-order updates.
- **CQRS:** keep a write-optimized ledger and a read-optimized availability view for fast promising.
- **Sagas:** coordinate multi-service workflows with compensation steps.

#### Consistency Needs

| Operation | Consistency need | Typical approach |
| --- | --- | --- |
| Browsing availability | Eventual | Cached view with safety thresholds |
| Checkout promise | Near-real-time | Short-TTL cache, confirmed at reservation |
| Inventory reservation | Strong per node and SKU | Atomic conditional update |
| Payment authorization | Strong and idempotent | Provider idempotency keys |
| Tracking | Eventual | Event stream |
| Financial posting | Eventual with reconciliation | Ledger events and periodic reconciliation |

#### API Sketch

Request a promise:

```json
POST /v1/promises
{
  "lines": [{"sku": "SKU-77120", "qty": 2}],
  "destination": {"postal_code": "50000", "country": "PH"},
  "methods": ["PARCEL", "PICKUP"]
}
```

Possible response:

```json
{
  "options": [
    {"method": "PARCEL", "service": "STANDARD", "deliver_by": "2026-11-12", "fee": 3.50},
    {"method": "PICKUP", "node_id": "STORE-114", "ready_by": "2026-11-05T15:00:00+08:00", "fee": 0.00}
  ],
  "valid_until": "2026-11-05T09:30:00Z"
}
```

Create an order (the idempotency key makes retries safe):

```json
POST /v1/orders
Idempotency-Key: 5e2a-91c0
{
  "channel": "WEB",
  "customer_id": "C-5521",
  "selected_option": "PICKUP",
  "lines": [{"sku": "SKU-77120", "qty": 2, "price": 18.00}]
}
```

---

### Data Model

The relational sketch below shows the core entities. Real networks are graphs, so a node's replenishment source is shown as a single parent here for simplicity, and many implementations use a link table.

```sql
CREATE TABLE fulfillment_node (
    node_id             VARCHAR(20) PRIMARY KEY,
    node_type           VARCHAR(20) NOT NULL
        CHECK (node_type IN ('CENTRAL_DC','REGIONAL_FC','STORE','DARK_STORE',
                             'THREE_PL','DROPSHIP_SUPPLIER','PICKUP_POINT')),
    parent_node_id      VARCHAR(20) REFERENCES fulfillment_node(node_id),
    tier_level          SMALLINT NOT NULL,
    ships_parcel        BOOLEAN NOT NULL DEFAULT FALSE,
    supports_pickup     BOOLEAN NOT NULL DEFAULT FALSE,
    daily_pick_capacity INTEGER,
    cutoff_local_time   TIME,
    time_zone           VARCHAR(40)
);

CREATE TABLE inventory_position (
    node_id      VARCHAR(20) NOT NULL REFERENCES fulfillment_node(node_id),
    sku          VARCHAR(40) NOT NULL,
    on_hand      INTEGER NOT NULL CHECK (on_hand >= 0),
    allocated    INTEGER NOT NULL DEFAULT 0,
    reserved     INTEGER NOT NULL DEFAULT 0,
    safety_stock INTEGER NOT NULL DEFAULT 0,
    version      BIGINT NOT NULL DEFAULT 0,
    updated_at   TIMESTAMP NOT NULL,
    PRIMARY KEY (node_id, sku)
);

CREATE TABLE inventory_reservation (
    reservation_id BIGINT PRIMARY KEY,
    node_id        VARCHAR(20) NOT NULL,
    sku            VARCHAR(40) NOT NULL,
    qty            INTEGER NOT NULL CHECK (qty > 0),
    order_ref      VARCHAR(40),
    state          VARCHAR(10) NOT NULL
        CHECK (state IN ('SOFT','HARD','RELEASED','CONSUMED','EXPIRED')),
    expires_at     TIMESTAMP,
    FOREIGN KEY (node_id, sku) REFERENCES inventory_position(node_id, sku)
);

CREATE TABLE sales_order (
    order_id     BIGINT PRIMARY KEY,
    channel      VARCHAR(20) NOT NULL,
    customer_id  VARCHAR(40),
    status       VARCHAR(20) NOT NULL,
    created_at   TIMESTAMP NOT NULL
);

CREATE TABLE order_line (
    order_id   BIGINT NOT NULL REFERENCES sales_order(order_id),
    line_no    INTEGER NOT NULL,
    sku        VARCHAR(40) NOT NULL,
    qty        INTEGER NOT NULL,
    method     VARCHAR(20) NOT NULL
        CHECK (method IN ('PARCEL','PICKUP','CURBSIDE','SAME_DAY','DROP_SHIP')),
    PRIMARY KEY (order_id, line_no)
);

CREATE TABLE fulfillment_request (
    request_id  BIGINT PRIMARY KEY,
    order_id    BIGINT NOT NULL,
    line_no     INTEGER NOT NULL,
    node_id     VARCHAR(20) NOT NULL REFERENCES fulfillment_node(node_id),
    qty         INTEGER NOT NULL,
    status      VARCHAR(15) NOT NULL
        CHECK (status IN ('RELEASED','PICKING','PACKED','SHIPPED','READY','FAILED','CANCELLED')),
    attempt_no  SMALLINT NOT NULL DEFAULT 1,
    FOREIGN KEY (order_id, line_no) REFERENCES order_line(order_id, line_no)
);
```

Atomic reservation at a node (zero rows updated means insufficient availability, and the caller tries the next candidate):

```sql
UPDATE inventory_position
SET reserved   = reserved + :qty,
    version    = version + 1,
    updated_at = CURRENT_TIMESTAMP
WHERE node_id = :node
  AND sku     = :sku
  AND on_hand - allocated - reserved - safety_stock >= :qty;
```

Network-wide availability for one SKU (syntax varies by database):

```sql
SELECT p.sku,
       SUM(CASE WHEN p.on_hand - p.allocated - p.reserved - p.safety_stock > 0
                THEN p.on_hand - p.allocated - p.reserved - p.safety_stock
                ELSE 0 END) AS network_atp
FROM inventory_position p
JOIN fulfillment_node n ON n.node_id = p.node_id
WHERE n.node_type IN ('CENTRAL_DC','REGIONAL_FC','STORE')
  AND p.sku = :sku
GROUP BY p.sku;
```

---

### Integration Standards and Interfaces

| Purpose | ANSI X12 | EDIFACT | Notes |
| --- | --- | --- | --- |
| Purchase order or order instruction | 850 | ORDERS | Used with suppliers and drop-ship partners |
| Order acknowledgment | 855 | ORDRSP | Confirms acceptance |
| Advance ship notice | 856 | DESADV | Shipment contents and tracking |
| Invoice | 810 | INVOIC | Billing |
| Warehouse shipping order | 940 | no universal equivalent | Instruction to a 3PL |
| Warehouse shipping advice | 945 | no universal equivalent | 3PL confirms shipment |
| Inventory inquiry or advice | 846 | INVRPT | Stock position |
| Carrier shipment status | 214 | IFTSTA | Tracking events |
| Return authorization | 180 | RETANN | Returns notices |

Message usage and mappings vary by trading partner and system version. API and event-streaming integrations increasingly replace or supplement EDI for inventory, order status, and carrier tracking.

**Identification standards (GS1):**

- **GTIN:** identifies a trade item.
- **GLN:** identifies locations such as stores, FCs, and dock doors.
- **SSCC:** identifies a logistic unit such as a pallet or carton.
- **EPCIS:** a standard for sharing event data (what, where, when, why) between partners.

Consistent product and location identifiers across nodes prevent unit-of-measure errors and mismatched stock records.

---

### Economics

#### Cost to Serve by Fulfillment Model

The table below uses illustrative per-order costs for a $85 basket. Actual values depend on labor rates, carrier contracts, density, and order profile.

| Model | Pick and pack | Packaging or bag | Transport or handoff | Total cost |
| --- | --- | --- | --- | --- |
| Ship from DC or FC | $3.20 | $1.10 | $8.40 | $12.70 |
| Ship from store | $5.60 | $1.10 | $6.20 | $12.90 |
| BOPIS | $4.80 | $0.40 | $0.90 | $6.10 |
| Same-day from store | $5.60 | $1.10 | $9.80 | $16.50 |
| Drop-ship | $2.50 supplier fee | $0.00 | $8.90 | $11.40 |

**Contribution per order** equals gross margin minus fulfillment cost. Assume 40% gross margin on own stock ($34.00) and 28\% on drop-ship ($23.80):

| Model | Gross margin | Fulfillment cost | Contribution |
| --- | --- | --- | --- |
| Ship from DC or FC | $34.00 | $12.70 | $21.30 |
| Ship from store | $34.00 | $12.90 | $21.10 |
| BOPIS | $34.00 | $6.10 | $27.90 |
| Same-day from store | $34.00 | $16.50 | $17.50 |
| Drop-ship | $23.80 | $11.40 | $12.40 |

The BOPIS cost excludes customer-borne travel and any store labor that is not allocated per order. The comparison also omits returns, payment fees, and shrink. BOPIS can also lift in-store add-on purchases, which this table does not credit.

#### Economic Levers

- **Reduce splits:** each avoidable split adds a parcel and handling.
- **Use existing store stock:** shipping from store avoids moving stock back to a DC, but costs labor and lost in-store sales.
- **Increase density:** zoned same-day windows and slot pricing reduce cost per stop.
- **Pool inventory virtually:** lowers safety stock while accepting higher average transport cost.
- **Price service levels:** charge for speed so customers choose slower, cheaper paths when they can.
- **Network design trade-off:** more nodes shorten distance but raise fixed cost and fragment inventory. Fewer nodes pool risk but lengthen transit.

#### Network Cost Trade-Off

For $N$ nodes, total cost can be framed as:

$$TC(N) = F\,N + C_{inv}(N) + C_{trans}(N) + C_{handle}$$

where $F$ is the fixed cost per node, $C_{inv}$ rises with $N$ (less pooling), and $C_{trans}$ falls with $N$ (shorter average distance). The minimum of $TC(N)$ gives the cost-optimal node count for a given service target.

---

### Resilience and Peak Management

- **Throttle and prioritize:** under overload, protect checkout and reservation services first, defer analytics and non-critical updates.
- **Capacity gates:** cap orders per node and slot, and reflect remaining capacity in promises.
- **Fallback nodes:** keep alternates for every region so a single node failure shifts load predictably.
- **Cached fallbacks:** if the inventory service is degraded, use the last known availability with a higher safety buffer.
- **Surge labor and carriers:** pre-negotiate capacity for known peaks.
- **Chaos and load testing:** test node outages, delayed events, and burst demand before peak season.
- **Backpressure:** event consumers should apply queue limits and dead-letter handling so one failing consumer does not stall the pipeline.

---

### Security, Privacy, and Compliance

- **Payment data:** card data handling follows the payment card industry standard (PCI DSS). Tokenization keeps raw card numbers out of order and fulfillment systems.
- **Personal data:** customer addresses and contact details are subject to data-protection laws such as the EU GDPR and California privacy law. Limit access by role and retain data only as long as needed.
- **Restricted goods:** age-restricted, hazardous, and export-controlled items need eligibility checks at promise and sourcing time.
- **Tax and duties:** sales tax, VAT, and cross-border duties depend on origin node, destination, and product. Rules vary by jurisdiction.
- **Pickup security:** verify identity and authorized pickers to prevent fraud.
- **Access control and audit:** inventory adjustments and order changes need audit trails.

---

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Promise accuracy | Orders delivered or ready by the promised date ÷ total orders |
| Availability accuracy | Units promised as available that were physically found ÷ units promised |
| Phantom inventory rate | Recorded units not physically present ÷ recorded units |
| Order cycle time | Time from order to ship, to ready, or to delivery |
| Perfect order rate | Orders on time, in full, undamaged, with correct documents |
| Split shipment rate | Orders shipped in more than one parcel ÷ total orders |
| Post-commit cancellation rate | Orders cancelled after reservation ÷ total orders |
| Store pick failure rate | Short or failed store picks ÷ store pick attempts |
| Ship-from-store share | Orders shipped from stores ÷ total shipped orders |
| BOPIS ready-time compliance | Pickup orders ready within the promised time ÷ total pickup orders |
| Pickup no-show or expiry rate | Orders restocked after the hold window ÷ pickup orders |
| Cost per order by model | Fulfillment cost ÷ orders, by model |
| Node utilization | Work done ÷ available capacity, by node |
| Return cycle time | Time from return initiation to inventory availability or refund |
| In-stock rate | Share of demand occasions where the item was available |
| Inventory days of supply | On-hand stock ÷ average daily demand |

---

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| Phantom inventory and overselling | Records show stock that does not exist | Store thresholds, cycle counting, RFID or scan discipline, short-pick feedback loop |
| Over-reliance on store labor | Online picking degrades in-store service | Capacity caps, dedicated pickers, time-boxed picking windows |
| Promise inaccuracy | Dates missed because of stale data or optimistic transit | Confidence-based promises, carrier performance feedback |
| Split shipment cost growth | Router favors cheap nodes and fragments orders | Split penalty, consolidation rules, monitoring split rate |
| Peak overload | Nodes or carriers exceed capacity | Capacity-aware promising, surge plans, throttling |
| Data latency | Events arrive late or out of order | Versioning, idempotency, reconciliation jobs |
| Central OMS failure | Single point of failure halts ordering | Redundancy, degraded modes, regional failover |
| Rules sprawl | Overlapping rules become unmaintainable | Rule governance, tests, optimization for selection |
| Fraud | Pickup fraud, return abuse, payment fraud | Identity checks, return limits, fraud screening |
| Carrier disruption | Strikes, weather, capacity shortages | Multi-carrier contracts, alternate services |
| Cannibalization | Online orders consume units that stores would sell | Opportunity-cost term, protect low-stock items |
| Inconsistent master data | Mismatched units, pack sizes, identifiers | GTIN and GLN governance, validation at integration |
| Vendor lock-in | Tight coupling to one platform | Open APIs, event contracts, modular design |

---

### Implementation Roadmap

1. **Baseline the current state:** map channels, nodes, systems, and promise accuracy, and quantify inventory record accuracy by node type.
2. **Fix inventory foundations:** improve receiving accuracy, adjust processes, cycle counting, and identifier standards before exposing stock to new channels.
3. **Define the target network and models:** choose which fulfillment models to support (ship from store, BOPIS, same-day), and by product and region.
4. **Design the services:** inventory ledger, promising, sourcing and routing, and order lifecycle, with clear APIs and events.
5. **Set policies as configuration:** thresholds, cutoffs, capacity caps, sourcing weights, and eligibility rules.
6. **Integrate nodes and carriers:** connect WMS, store apps, 3PLs, suppliers, and TMS with event contracts and reconciliation.
7. **Pilot:** start with a limited set of stores, SKUs, and one or two models. Measure promise accuracy, pick failures, and cost per order.
8. **Scale and tune:** widen coverage, adjust buffers and routing weights, and add capacity-aware promising and automation.
9. **Operate and improve:** monitor metrics, run peak-readiness tests, and review the network design as demand and carrier costs change.

**Conclusion**

Omnichannel fulfillment architecture turns a tiered supply network into a single pool of capacity that any channel can draw on. It does this with a unified inventory ledger, a promising service that commits only what the network can deliver, and a sourcing layer that chooses nodes by cost, speed, and risk. The benefits are faster delivery, higher in-stock rates, and better use of store and DC inventory. Those gains depend on accurate stock data, disciplined reservation logic, capacity-aware promises, and strong exception handling. Costs, thresholds, and service targets vary by industry, geography, and carrier market, so each design should be validated with local data, simulation, and a staged pilot.

**Related Topics**

- Distributed order management and sourcing optimization
- Inventory accuracy programs, cycle counting, and RFID
- Multi-echelon inventory optimization and virtual pooling
- Last-mile delivery design, route optimization, and delivery slot management
- Micro-fulfillment centers and dark store design
- Reverse logistics, returns disposition, and refurbishment networks
- Marketplace and drop-ship seller integration
- Event-driven architecture, sagas, and idempotent integration patterns
- Warehouse automation and each-pick fulfillment design
- Demand forecasting and inventory allocation across channels