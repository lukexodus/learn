## Distributor, Wholesaler, Agent and Retailer Tiers


### Overview

A **distribution channel** is the set of organizations that move a product from its producer to the end customer. Each organization that adds a distinct layer between producer and customer forms a **tier** (also called a *channel level* or *echelon*). These downstream channel tiers are different from *supplier tiers* (Tier 1, Tier 2, Tier 3 suppliers), which describe the upstream supply base that feeds a manufacturer. This topic covers the downstream side: the four most common intermediary roles between a manufacturer and its end customers.

- **Agent (and broker):** negotiates or facilitates sales on behalf of a principal and does not take legal title to goods.
- **Wholesaler:** buys in bulk, takes title, stores, breaks bulk, and resells mainly to retailers and other businesses.
- **Distributor:** holds a contractual relationship with one or more manufacturers, takes title, and typically adds services such as technical support, credit, kitting, warranty handling, and local marketing.
- **Retailer:** buys for resale and sells in small quantities to end consumers or end users.

Terminology varies by industry and region. "Distributor" and "wholesaler" are often used interchangeably, and some companies perform several roles at once.

**Key Points**

- Tiers exist because intermediaries reduce transaction counts, aggregate and break bulk, absorb inventory and credit risk, and provide local market access.
- Every added tier adds margin, lead time, and information distortion, so it must replace cost the manufacturer would otherwise incur.
- The roles are defined by what they *do* (title, inventory, credit, selling, service), not by what they are called.
- Architecture decisions cover structure (how many tiers), contracts (who owns title and risk), pricing (how margin cascades), and data (how orders, inventory, and sell-through move).

---

### Position in the Network

(svg_diagram) The diagram below shows the common paths a product can take. Solid arrows move goods and title. Dashed lines show commission-based introduction by agents, which moves orders but not title.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 400" role="img" aria-labelledby="t1">
<title id="t1">Distribution Tiers (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="400" fill="#ffffff" />
<text x="500" y="20" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Distribution Tiers (svg_diagram)</text>
<rect x="20" y="170" width="130" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="85" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Manufacturer</text>
<rect x="230" y="170" width="130" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="295" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Distributor</text>
<rect x="440" y="170" width="130" height="60" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="505" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Wholesaler</text>
<rect x="650" y="170" width="130" height="60" rx="8" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="715" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Retailer</text>
<rect x="860" y="170" width="120" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="920" y="205" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">End Customer</text>
<rect x="440" y="50" width="130" height="60" rx="8" fill="#ffedd5" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" />
<text x="505" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Agent / Broker</text>
<line x1="150" y1="200" x2="228" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="360" y1="200" x2="438" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="200" x2="648" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="780" y1="200" x2="858" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<path d="M85 170 L85 80 L438 80" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<path d="M570 80 L715 80 L715 168" fill="none" stroke="#9a3412" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="262" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#9a3412">Commission-based introduction (no title)</text>
<path d="M120 230 L120 300 L715 300 L713 232" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="417" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Direct to key accounts</text>
<path d="M50 230 L50 360 L920 360 L920 232" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="485" y="352" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Direct-to-consumer (D2C)</text>

<text x="295" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Title, credit, service</text>

<text x="505" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Bulk, break-bulk</text>

<text x="715" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Assortment, access</text>

</svg>

The same structure can be written as Mermaid for text-based tooling:

```mermaid
flowchart LR
    M["Manufacturer"] -->|"Sells, transfers title"| D["Distributor"]
    D -->|"Sells, transfers title"| W["Wholesaler"]
    W -->|"Sells, transfers title"| R["Retailer"]
    R -->|"Retail sale"| C["End Customer"]
    M -.->|"Commission"| A["Agent or Broker"]
    A -.->|"Introduces orders"| R
    M -->|"Direct account"| R
    M -->|"D2C"| C
```

---

### Tier Definitions

#### Agent and Broker

An **agent** acts on behalf of a principal, usually the manufacturer or seller, to solicit and negotiate sales. A **broker** typically intermediates between buyer and seller without a long-term representation relationship with either.

- **Does not take title** to the goods, so no inventory sits on its balance sheet.
- **Paid by commission**, usually a percentage of net invoiced sales. Rates vary widely by industry and product complexity.
- **Provides** market coverage, relationships, and local knowledge at low fixed cost to the principal.
- **Variants:** manufacturers' representatives (often multi-line), sales agents (often exclusive), selling agents (sell a principal's whole output), commission merchants (take physical possession, sell in their own name, and remit proceeds), and import/export agents.
- **Legal considerations:** agency law differs by jurisdiction. For example, the EU Commercial Agents Directive (86/653/EEC) gives agents rights to commission and to indemnity or compensation on termination. A dependent agent that habitually concludes contracts for a foreign principal can create a *permanent establishment* for tax purposes under many tax treaties. Verify with qualified counsel for each market.

#### Wholesaler

A **wholesaler** buys goods in large quantities, takes title, warehouses them, and resells in smaller lots to retailers, institutions, and other businesses.

- **Takes title and inventory risk** and often extends trade credit to downstream customers.
- **Breaks bulk:** converts pallet or truckload quantities into case or each quantities.
- **Aggregates assortment:** combines products from many manufacturers into one order for the retailer.
- **Typically non-exclusive**, with less manufacturer-specific technical service than a distributor.
- **Common forms:** full-service (stock, deliver, finance, merchandise), cash-and-carry, drop-ship wholesalers (take title but ship direct from the manufacturer), rack jobbers (stock and service shelves), and cooperative or buying-group wholesalers.

#### Distributor

A **distributor** is an intermediary with a defined contractual relationship, often with territory, exclusivity, or authorized-reseller status, that sells a manufacturer's products and adds value-added services.

- **Takes title and inventory risk**, usually under a written distribution agreement.
- **Adds services:** technical pre-sales support, configuration or kitting, local warranty and returns handling, credit and financing, training, demand generation, and compliance support.
- **Variants:** master or national distributor, regional and sub-distributor, broadline versus specialty (line-specific) distributor, and value-added distributor (VAD) in technology channels.
- **Channel position:** in industrial, technology, and healthcare channels the distributor often sells to resellers, installers, or contractors rather than directly to consumers.

#### Retailer

A **retailer** purchases or otherwise sources goods for sale in small quantities to end consumers or end users.

- **Formats:** brick-and-mortar stores, e-commerce sites, marketplace sellers, catalogs, and omnichannel combinations.
- **Sourcing models:** owned inventory, consignment, drop-ship, and marketplace "agency" models where the marketplace facilitates but the third-party seller owns the product.
- **Functions:** assortment curation, merchandising, pricing to the consumer, financing and payment acceptance, returns, and customer service.
- **Data position:** the retailer holds the richest demand signal (point-of-sale), which upstream tiers see only through reporting.

---

### Tier Comparison

| Attribute | Agent / Broker | Wholesaler | Distributor | Retailer |
| --- | --- | --- | --- | --- |
| Takes legal title | No | Yes | Yes | Yes (or consignment) |
| Holds inventory | No | Yes, bulk | Yes, authorized lines | Yes, assortment |
| Main customers | Buyers on principal's behalf | Retailers, institutions | Resellers, contractors, OEMs, retailers | End consumers or users |
| Compensation | Commission | Resale margin | Resale margin plus program incentives | Retail margin |
| Credit risk | Not carried | Carried both ways | Carried both ways | Carried by suppliers |
| Manufacturer relationship | Principal-agent | Often transactional | Contractual, often authorized | Account or via upstream tier |
| Value-added services | Selling, negotiation | Breaking bulk, delivery | Technical, kitting, warranty, financing | Merchandising, service |
| Typical order size | Varies | Pallet or case | Case to pallet | Each |
| Exclusivity | Often by territory | Rare | Common in selective models | Rare |

### Functional Allocation

Channel theory distributes the tasks of getting a product to market across tiers. The allocation can shift between tiers, but the tasks cannot be eliminated.

Legend: ● primary, ◐ partial, ○ not typical.

| Function | Manufacturer | Agent | Distributor | Wholesaler | Retailer |
| --- | --- | --- | --- | --- | --- |
| Physical storage and handling | ● | ○ | ● | ● | ● |
| Title ownership | ● | ○ | ● | ● | ● |
| Promotion and selling | ● | ● | ◐ | ◐ | ● |
| Negotiation | ● | ● | ● | ◐ | ◐ |
| Financing and credit | ◐ | ○ | ● | ● | ◐ |
| Risk bearing (inventory, obsolescence) | ● | ○ | ● | ● | ● |
| Order processing and fulfillment | ● | ○ | ● | ● | ● |
| Payment collection | ● | ○ | ● | ● | ● |
| Technical and after-sales support | ● | ◐ | ● | ○ | ◐ |

---

### Channel Structures

Channel length is the number of intermediary levels between manufacturer and end customer.

| Structure | Path | Typical fit |
| --- | --- | --- |
| Zero-level (direct) | Manufacturer → Customer | Enterprise sales, D2C, high-value or custom goods |
| One-level | Manufacturer → Retailer → Customer | Large retailers buying direct, such as big-box and national chains |
| Two-level | Manufacturer → Wholesaler or Distributor → Retailer → Customer | Fragmented retail base, broad geography |
| Three-level | Manufacturer → Distributor → Wholesaler/Sub-distributor → Retailer → Customer | Highly fragmented markets, emerging regions, long-tail SKUs |
| Agent-assisted | Any of the above with an agent introducing or closing orders | Export markets, specialized industrial goods, new market entry |

**Channel intensity** is a separate dimension:

- **Intensive:** as many outlets as possible (convenience goods).
- **Selective:** a limited set of qualified partners (appliances, apparel).
- **Exclusive:** one partner per territory (specialty, luxury, capital equipment).

#### Why Intermediaries Reduce Transactions

If $m$ manufacturers each sell to $n$ retailers directly, the number of contacts is:

$$T_{direct} = m \cdot n$$

With a single intermediary layer connecting all parties:

$$T_{intermediated} = m + n$$

**Example:** 10 manufacturers and 1,000 retailers need $10 \times 1000 = 10{,}000$ direct relationships, versus $10 + 1000 = 1{,}010$ through one distributor tier. The saving comes from standardized ordering, consolidated shipments, and one credit relationship per retailer instead of ten.

---

### Pricing and Margin Architecture

#### Margin Stacking

Each tier adds a markup. With manufacturer price $P_m$ and tier markups $k_i$ (expressed on purchase cost), the end-customer price is:

$$P_{c} = P_m \prod_{i=1}^{n} (1 + k_i)$$

Markup and margin differ: markup is on cost, while margin is on selling price.

$$\text{Margin}_i = \frac{k_i}{1 + k_i}$$

#### Trade Discount Chains

Price lists often use a series of discounts off list price, such as 40/10/5, where discounts apply sequentially:

$$P_{net} = P_{list}(1 - d_1)(1 - d_2)(1 - d_3)$$

**Example:** list price $100 with a 40/10/5 chain gives $100 \times 0.60 \times 0.90 \times 0.95 = \$51.30$, an equivalent single discount of 48.7%.

#### Price Waterfall

A typical waterfall from list price to realized price for a distribution tier:

1. List (published) price
2. Less tier or trade discount
3. Less volume or contract price adjustment
4. Less up-front rebates or promotional allowances
5. Less back-end rebates and growth incentives
6. Less cash discount for early payment
7. Equals net-net (pocket) price

#### Agent Commission

$$\text{Commission} = r \times S_{net}$$

where $r$ is the commission rate and $S_{net}$ is net invoiced sales (commonly net of returns, taxes, and freight, but contract-defined).

**Example:** an agent at an 8% rate on $250,000 of net sales earns $20,000. A tiered structure may pay 6% up to $200,000 and 10\% above that: $0.06 \times 200{,}000 + 0.10 \times 50{,}000 = \$17{,}000$.

#### Double Marginalization

When two independent tiers each set a margin to maximize their own profit, the total channel profit is lower than a single integrated firm would earn. A stylized derivation uses linear demand $q = a - bp$ and marginal production cost $c$ (assumptions: one manufacturer, one retailer, full information, and no other channel costs).

Integrated channel price and quantity:

$$p^{*} = \frac{a + bc}{2b}, \qquad q^{*} = \frac{a - bc}{2}$$

Decentralized channel (manufacturer sets wholesale price $w$, retailer sets $p$):

$$w = \frac{a + bc}{2b}, \qquad p = \frac{3a + bc}{4b}, \qquad q = \frac{a - bc}{4}$$

Total decentralized profit equals 75% of integrated profit in this model. **Example:** with $a = 100$, $b = 1$, $c = 20$:

| Metric | Integrated | Decentralized |
| --- | --- | --- |
| Consumer price | $60 | $80 |
| Quantity | 40 | 20 |
| Manufacturer profit | n/a | $800 |
| Retailer profit | n/a | $400 |
| Total profit | $1,600 | $1,200 |

Real channels violate these assumptions, so treat the result as directional. Contract mechanisms such as quantity discounts, revenue sharing, buy-back agreements, and two-part tariffs are used to reduce the loss.

---

### Worked Example: Price Cascade

**Example**

```python
from dataclasses import dataclass

@dataclass
class Tier:
    name: str
    markup: float                  # on purchase cost
    handling_cost_per_unit: float  # warehousing, picking, delivery

def price_cascade(manufacturer_price, tiers):
    price = manufacturer_price
    rows = []
    for t in tiers:
        buy = price
        sell = round(buy * (1 + t.markup), 2)
        gross = sell - buy
        net = gross - t.handling_cost_per_unit
        rows.append((t.name, buy, sell, gross, net, gross / sell))
        price = sell
    return price, rows

tiers = [
    Tier("Distributor", 0.20, 3.00),
    Tier("Wholesaler", 0.15, 2.50),
    Tier("Retailer",   0.50, 8.00),
]

manufacturer_price = 60.00
final, rows = price_cascade(manufacturer_price, tiers)

for name, buy, sell, gross, net, gm in rows:
    print(f"{name:<12} buy={buy:>7.2f} sell={sell:>7.2f} gross={gross:>6.2f} net={net:>6.2f} gm={gm:>6.1%}")
print(f"Consumer price: {final:.2f} ({final/manufacturer_price:.2f}x manufacturer price)")
```

**Output**

```text
Distributor  buy=  60.00 sell=  72.00 gross= 12.00 net=  9.00 gm= 16.7%
Wholesaler   buy=  72.00 sell=  82.80 gross= 10.80 net=  8.30 gm= 13.0%
Retailer     buy=  82.80 sell= 124.20 gross= 41.40 net= 33.40 gm= 33.3%
Consumer price: 124.20 (2.07x manufacturer price)
```

A 20% and 15% markup at the upstream tiers combined with a 50% retail markup produces a cumulative markup of $1.20 \times 1.15 \times 1.50 - 1 = 107\%$ over the manufacturer's price. Removing the wholesaler tier would lower the consumer price only if the distributor or retailer can absorb the wholesaler's functions at lower cost than the wholesaler's $10.80 gross margin.

---

### Commercial and Contractual Architecture

| Element | Agent agreement | Wholesale / distribution agreement | Retail supply agreement |
| --- | --- | --- | --- |
| Parties | Principal and agent | Manufacturer and distributor or wholesaler | Supplier and retailer |
| Title and risk transfer | Title stays with principal | Defined by Incoterms or contract terms | Defined by delivery terms (for example, FOB origin or destination) |
| Territory and exclusivity | Often exclusive by territory or account | Exclusive, selective, or open | Usually non-exclusive |
| Compensation | Commission, sometimes with retainer | Resale margin, rebates, incentives | Trade terms, promotional funding |
| Minimums | Sales quota | Purchase commitments, stocking requirements | Order minimums, case-pack rules |
| Returns | Not applicable | Stock rotation, defective returns | Returns allowances, markdown support |
| Termination | Notice, indemnity where statutory | Notice, buy-back of inventory, transition | Notice, sell-off period |
| Compliance | Anti-bribery, tax | Authorized-channel, anti-diversion, traceability | Labeling, safety, vendor compliance |

#### Common Program Mechanisms

- **Stock rotation:** the distributor may return a limited percentage of inventory in exchange for new orders, commonly capped as a percentage of recent purchases.
- **Price protection:** when the manufacturer lowers the price, it credits the channel for on-hand inventory. Credit equals $(P_{old} - P_{new}) \times Q_{on\ hand}$. **Example:** 1,200 units on hand and a price cut from $60 to $55 yields a $6,000 credit.
- **Ship-and-debit (special pricing authorization):** the distributor buys at standard cost, sells at a manufacturer-approved lower price to win a specific deal, and claims the difference. **Example:** cost $60, approved price $52, 500 units yields a $4,000 claim.
- **Volume and growth rebates:** back-end payments for hitting purchase targets.
- **Market development funds (MDF) and co-op:** funds for joint marketing, tied to proof of performance.
- **Consignment and vendor-managed inventory (VMI):** the supplier keeps title until the retailer or downstream tier sells or consumes goods.
- **Drop-ship:** a downstream tier sells the product and the manufacturer or an upstream tier ships directly to the customer.

#### Pricing Governance and Legal Caution

- **Minimum advertised price (MAP)** policies are widely used to protect price integrity, while **resale price maintenance (RPM)** is treated differently across jurisdictions. For instance, fixed or minimum resale prices are heavily restricted in the EU, while US federal treatment of minimum RPM follows a rule-of-reason approach and some US states differ.
- Exclusive territories, non-compete clauses, and online sales restrictions raise competition-law questions. This is general information, not legal advice; consult counsel for each market.

---

### Inventory and Demand Dynamics

#### Channel Inventory

Total channel inventory is the sum across tiers, including in-transit stock:

$$I_{channel} = \sum_{i} \left( I_{on\ hand,i} + I_{in\ transit,i} \right)$$

**Inventory turns and days of inventory:**

$$\text{Turns} = \frac{COGS}{\text{Average inventory}}, \qquad DIO = \frac{365}{\text{Turns}}$$

**Cash-to-cash cycle** for a tier:

$$C2C = DIO + DSO - DPO$$

where $DSO$ is days sales outstanding and $DPO$ is days payable outstanding. Distributors and wholesalers often finance the channel by absorbing inventory and extending credit, so their working capital needs scale with their position.

#### Safety Stock and Risk Pooling

For demand mean $d$ with standard deviation $\sigma_d$ per period and replenishment lead time $L$ with standard deviation $\sigma_L$:

$$SS = z \sqrt{L \sigma_d^2 + d^2 \sigma_L^2}$$

where $z$ is the service-level factor. If $n$ locations with independent, identically distributed demand are pooled into one stocking point, aggregate demand variability scales with $\sqrt{n}$ rather than $n$, so safety stock falls by a factor of about $\sqrt{n}$ for the same service level. This is the economic rationale for a regional distributor or wholesaler holding stock on behalf of many retailers.

#### Bullwhip Effect

The **bullwhip effect** is the amplification of order-variability as orders move upstream from retailer to manufacturer. For a single stage using an order-up-to policy with moving-average forecasting over $p$ periods and lead time $L$, a known lower bound on variance amplification is:

$$\frac{Var(q)}{Var(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

The bound is derived under stylized assumptions (stationary demand, specific forecasting and ordering rules), and in multi-tier chains the amplification compounds multiplicatively across tiers. Causes include demand signal processing, order batching, price fluctuation and promotions, and rationing and shortage gaming. Mitigations include sharing point-of-sale data, shortening lead times, smoothing promotions, vendor-managed inventory, and collaborative planning.

---

### Information and Data Architecture

#### Flows Between Tiers

```mermaid
sequenceDiagram
    participant R as Retailer
    participant W as Wholesaler
    participant D as Distributor
    participant M as Manufacturer
    R->>W: Purchase order (X12 850)
    W-->>R: PO acknowledgment (855)
    W->>D: Replenishment PO (850)
    D->>M: Replenishment PO (850)
    M-->>D: Advance ship notice (856)
    D-->>W: Advance ship notice (856)
    W-->>R: Advance ship notice (856)
    W-->>R: Invoice (810)
    R-->>W: Sell-through report (852)
    W-->>D: Resale report (867)
    D-->>M: Resale report and claim (867, 844)
```

Common electronic messages (implementation details vary by trading partner, ERP version, and region):

| Purpose | ANSI X12 | EDIFACT |
| --- | --- | --- |
| Purchase order | 850 | ORDERS |
| Order acknowledgment | 855 | ORDRSP |
| Advance ship notice | 856 | DESADV |
| Invoice | 810 | INVOIC |
| Inventory inquiry/advice | 846 | INVRPT |
| Product activity (sales and stock) | 852 | SLSRPT |
| Resale/transfer report | 867 | not a direct standard equivalent in all cases |
| Price/sales catalog | 832 | PRICAT |
| Chargeback or claim adjustment | 844 | varies |

API-based integrations (REST or event streaming) increasingly complement or replace EDI, particularly for inventory availability, order status, and marketplace connections.

#### Identification Standards

- **GTIN:** identifies a trade item (product and packaging level).
- **GLN:** identifies legal entities, ship-to locations, and warehouses.
- **SSCC:** identifies a logistic unit such as a pallet or carton, enabling ASN-to-receipt reconciliation.
- **EPCIS:** a GS1 standard for sharing supply chain event data (what, where, when, why) between tiers.

#### Master and Transactional Data Model

The following relational sketch represents tier partners, their supply relationships, contracts, and channel inventory. A link table is used instead of a single parent column because real channels are graphs: a retailer may buy from several wholesalers and a wholesaler from several distributors.

```sql
CREATE TABLE channel_partner (
    partner_id    BIGINT PRIMARY KEY,
    gln           CHAR(13) UNIQUE,
    legal_name    VARCHAR(200) NOT NULL,
    partner_type  VARCHAR(20) NOT NULL
        CHECK (partner_type IN ('AGENT','BROKER','WHOLESALER','DISTRIBUTOR',
                                'MASTER_DISTRIBUTOR','SUB_DISTRIBUTOR','RETAILER')),
    tier_level    SMALLINT NOT NULL,
    takes_title   BOOLEAN NOT NULL,
    country_code  CHAR(2) NOT NULL
);

CREATE TABLE partner_supply_link (
    supplier_id   BIGINT NOT NULL REFERENCES channel_partner(partner_id),
    customer_id   BIGINT NOT NULL REFERENCES channel_partner(partner_id),
    is_primary    BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (supplier_id, customer_id)
);

CREATE TABLE partner_contract (
    contract_id        BIGINT PRIMARY KEY,
    partner_id         BIGINT NOT NULL REFERENCES channel_partner(partner_id),
    territory          VARCHAR(100),
    exclusivity        VARCHAR(12) CHECK (exclusivity IN ('EXCLUSIVE','SELECTIVE','OPEN')),
    payment_terms_days SMALLINT,
    price_list_id      BIGINT,
    commission_rate    NUMERIC(5,4),       -- agents only
    stock_rotation_pct NUMERIC(5,4),
    effective_from     DATE NOT NULL,
    effective_to       DATE
);

CREATE TABLE channel_inventory_snapshot (
    partner_id   BIGINT NOT NULL REFERENCES channel_partner(partner_id),
    gtin         VARCHAR(14) NOT NULL,
    on_hand      INTEGER NOT NULL,
    in_transit   INTEGER NOT NULL DEFAULT 0,
    snapshot_ts  TIMESTAMP NOT NULL,
    PRIMARY KEY (partner_id, gtin, snapshot_ts)
);
```

Roll up downstream channel inventory from a root partner (the recursive query uses `UNION` rather than `UNION ALL` so cyclic links do not loop indefinitely; syntax varies by database):

```sql
WITH RECURSIVE downstream(partner_id) AS (
    SELECT :root_partner_id
    UNION
    SELECT l.customer_id
    FROM partner_supply_link l
    JOIN downstream d ON l.supplier_id = d.partner_id
)
SELECT p.tier_level, s.gtin, SUM(s.on_hand + s.in_transit) AS channel_units
FROM downstream d
JOIN channel_partner p ON p.partner_id = d.partner_id
JOIN channel_inventory_snapshot s ON s.partner_id = d.partner_id
GROUP BY p.tier_level, s.gtin;
```

In practice, restrict the snapshot join to the latest snapshot per partner and SKU.

---

### Industry Patterns

| Industry | Typical tiers | Notes |
| --- | --- | --- |
| Pharmaceuticals | Manufacturer → wholesale distributor → pharmacy or hospital | Traceability and authorized-trading-partner rules apply (for example, the US Drug Supply Chain Security Act), with phased compliance dates that should be verified |
| Consumer packaged goods | Manufacturer → retailer DC, or → wholesaler/distributor → independent retailer | Large chains often self-distribute; wholesalers serve small and independent retailers |
| Electronics and IT | Manufacturer → broadline or value-added distributor → reseller → customer | Resale reporting, ship-and-debit, and price protection are prominent |
| Industrial and MRO | Manufacturer → distributor → contractor or end user | Technical advice, local stock, and credit are the main distributor value |
| Automotive aftermarket | Manufacturer → warehouse distributor → jobber → installer | Multi-tier with high SKU counts and fast-delivery expectations |
| Publishing | Publisher → wholesaler → retailer; agency model for some e-books | Returns and consignment are significant |
| Insurance and travel | Provider → agent or broker → customer | Pure agency; no inventory title |

---

### Governance and Channel Conflict

- **Channel conflict:** arises when tiers compete for the same customer (manufacturer direct sales versus distributor, retailer online versus distributor's resellers). Mitigation: account ownership rules, deal registration, differentiated assortments, and transparent pricing tiers.
- **Disintermediation and re-intermediation:** direct-to-consumer and marketplace models bypass tiers, while intermediaries move into new functions such as fulfillment, financing, and data services.
- **Gray market and diversion:** authorized-channel stock sold outside its intended territory or tier. Mitigation: serialized tracking, territory-linked price lists, and audit rights.
- **Partner program tiers:** programs often assign partners to levels (for example, Silver, Gold, Platinum) with benefits tied to performance and certification. This is a *partner-status* tier, distinct from the structural channel tiers covered here.
- **Revenue recognition:** whether a sale is recognized on sell-in (shipment to the distributor) or sell-through depends on contract terms such as return rights, consignment, and price protection, and is governed by accounting standards such as ASC 606 and IFRS 15. Consult finance and audit teams.
- **Credit and concentration risk:** a large distributor failure can strand receivables and inventory in the channel. Credit limits, insurance, and diversification of partners reduce exposure.

---

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Fill rate | Fraction of ordered units shipped complete and on time |
| Perfect order rate | Orders delivered on time, in full, undamaged, with correct documentation |
| Channel inventory weeks of supply | Channel units ÷ average weekly sell-through |
| Sell-through rate | Units sold to end customers ÷ units shipped into the tier |
| Gross margin return on inventory (GMROI) | Gross margin ÷ average inventory cost |
| Claim and chargeback rate | Value of claims ÷ value of sales |
| Cost to serve | Total fulfillment, service, and admin cost per order or per customer |
| Partner share of wallet | Partner's purchases of the manufacturer's lines ÷ partner's total category purchases |
| Forecast accuracy by tier | Error between tier forecasts and realized demand |
| Cash-to-cash cycle | $DIO + DSO - DPO$ |

---

### Design Decision Framework

Selecting and sizing tiers is a trade-off between reach, cost, control, and information.

1. **Segment customers** by size, location, order frequency, and service needs.
2. **Identify required functions** (storage, bulk breaking, credit, technical support, local presence) and the volume of each.
3. **Compare cost to serve** for a direct model versus each tier configuration. Add a tier only when $c_{tier} < c_{self}$ for the functions it takes over, after margin.
4. **Choose intensity:** intensive, selective, or exclusive, based on product complexity and brand control.
5. **Decide title and risk allocation:** who owns inventory, who funds receivables, and who bears obsolescence.
6. **Define contracts and incentives** that align margins with desired behaviors (stocking depth, reporting accuracy, service levels).
7. **Specify data requirements:** sell-through reporting frequency, inventory visibility, and claim documentation.
8. **Plan governance:** conflict rules, audit rights, and exit mechanics.
9. **Pilot and measure** before scaling, and review structure periodically.

**Rule-of-thumb guidance (judgment-based, varies by context)**

- High-value, technically complex products with few buyers favor direct sales or agents.
- Low-value, high-volume, widely dispersed demand favors wholesalers and retailers.
- Technical products needing local service favor distributors with value-added capability.
- New or foreign markets often start with agents or distributors to limit fixed investment.

---

### Risks and Failure Modes

- **Margin stacking and price erosion:** too many tiers push consumer prices up or squeeze partner margins until service quality drops.
- **Data opacity:** missing sell-through data causes overstock, stockouts, and misdirected promotions.
- **Channel stuffing:** pushing excess inventory into the channel to inflate current-period sales, which leads to returns, price-protection claims, and audit exposure.
- **Over-dependence:** a single distributor or agent controls customer relationships.
- **Legal exposure:** termination indemnities, competition-law violations, anti-corruption risk with agents, and tax exposure from agent-created permanent establishments.
- **Counterfeit and diversion:** unauthorized sellers inserting products into legitimate tiers.
- **Operational mismatch:** inconsistent product identifiers, unit-of-measure conversions, and pack-size definitions across tiers cause order errors.

**Conclusion**

Distributors, wholesalers, agents, and retailers each hold a different combination of title, inventory, credit, selling, and service responsibilities. A sound architecture matches the number and type of tiers to the product, customer base, and geography, then aligns contracts, pricing, and data flows so margin, risk, and information are shared deliberately rather than accumulating unnoticed at each hand-off. Behavior and legal treatment vary by industry, contract, and jurisdiction, so validate assumptions locally.

**Related Topics**

- Direct-to-consumer and omnichannel fulfillment models
- Third-party logistics, cross-docking, and drop-ship fulfillment
- Vendor-managed inventory and consignment programs
- Multi-echelon inventory optimization
- Bullwhip effect mitigation and collaborative planning (CPFR)
- Channel conflict resolution and partner program design
- Trade promotion management and price waterfall analytics
- EDI, API integration, and GS1 standards for channel data
- Distribution agreement drafting and termination law
- Serialization and track-and-trace for regulated products