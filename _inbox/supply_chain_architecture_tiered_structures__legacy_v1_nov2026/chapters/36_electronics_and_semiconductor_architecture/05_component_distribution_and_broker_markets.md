## Component Distribution and Broker Markets


### Overview

Component distribution is the set of intermediaries that move electronic components (integrated circuits, discretes, passives, connectors, electromechanical parts, and modules) from the manufacturers that make them to the companies that use them. It sits between the semiconductor and component manufacturing tiers and the downstream electronics manufacturing services (EMS) providers, original equipment manufacturers (OEMs), and original design manufacturers (ODMs).

The distribution layer is not a single market. It is a stack of channels with different risk, price, and traceability profiles:

- **Franchised (authorized) distribution:** Distributors with a contractual relationship with the component manufacturer, selling genuine product with manufacturer-backed warranty and traceability.
- **Independent distribution and brokers (the "open market" or "gray market"):** Intermediaries without a franchise agreement, who source stock from surplus inventory, excess holdings, other distributors, and sometimes unknown origins. They are used mainly during shortages and for obsolete parts.
- **Direct sales:** Manufacturers selling directly to large strategic customers.
- **Online and catalog marketplaces:** Digital platforms offering a mix of franchised and independent inventory.

**Key Points**

- Franchised distribution is the default channel for production supply and provides authenticity assurance, technical support, and warranty pass-through.
- The broker and independent market provides liquidity during shortages and for end-of-life (EOL) parts, but carries elevated counterfeit, quality, and traceability risk.
- Distributors perform functions beyond resale: inventory buffering, credit, logistics, kitting, programming, design-in support, and demand aggregation.
- Counterfeit avoidance depends on channel selection, supplier qualification, incoming inspection, and traceability, not on any single control.

### Terminology Refresher

| Term | Concise Definition |
| --- | --- |
| OCM (original component manufacturer) | The company that designs and makes the component and owns its specification and warranty. |
| Franchised or authorized distributor | A distributor with a written agreement with the OCM to sell its products, typically with price protection, return rights, and OCM-backed traceability. |
| Independent distributor / broker | A reseller without OCM authorization. A broker typically holds little or no inventory and matches buyers to sellers. An independent distributor may hold stock and perform inspection. |
| Open market / gray market | The market for components sold outside authorized channels. "Gray market" also describes genuine goods sold outside the OCM's intended channel or territory. |
| Excess inventory | Surplus stock held by OEMs, EMS firms, or distributors that exceeds planned demand. |
| EOL / PCN / LTB | End of life, product change notification, and last time buy: the lifecycle events that trigger obsolescence purchasing. |
| Obsolescence | The state in which a part is no longer manufactured or supported by the OCM. |
| Counterfeit | A part that is misrepresented as to source, identity, or quality. Forms include recycled, remarked, cloned, and fabricated parts. |
| Lead time | The elapsed time from order placement to delivery. |
| MOQ, SPQ | Minimum order quantity and standard pack quantity. |
| Design-in / design-win | The process (and outcome) of a component being selected for a customer's product design. |
| Price protection | A distributor's right to credit when the OCM lowers prices on stock the distributor already holds. |
| Stock rotation | A contractual right to return a limited portion of inventory for credit or exchange. |
| Ship and debit | A pricing mechanism in which the OCM grants a distributor a special price for a specific customer or project after the sale. |
| Allocation | Rationing of scarce supply by an OCM across customers and channels. |
| Bill of materials (BOM) | The list of components required to build a product. |
| Approved vendor list (AVL) / approved manufacturer list (AML) | Lists of approved suppliers and manufacturers for each BOM line. |

### Position in the Supply Network

With the OEM as the focal firm, the component supply chain has the following tier structure. The numbering is relative to the focal firm and may differ by company.

| Tier | Role | Participants |
| --- | --- | --- |
| Downstream | End products | OEMs, ODMs, EMS providers |
| Channel tier | Distribution | Franchised distributors, independent distributors, brokers, online marketplaces |
| Tier 1 (component) | Component makers | OCMs (semiconductor firms, passive makers, connector makers) |
| Tier 2 and below | Foundries, OSATs, materials suppliers | Manufacturing and materials layers |

```mermaid
flowchart TD
    OCM["OCM: component manufacturer"]
    FD["Franchised distributor"]
    DIR["Direct sales to strategic accounts"]
    ONL["Online catalog marketplace"]
    IND["Independent distributor"]
    BRK["Broker"]
    EMS["EMS or ODM"]
    OEM["OEM"]
    EXC["Excess inventory holders: OEMs, EMS, distributors"]
    UNK["Unverified sources: recyclers, secondary sellers"]
    OCM --> FD
    OCM --> DIR
    FD --> ONL
    FD --> EMS
    FD --> OEM
    DIR --> OEM
    DIR --> EMS
    EMS --> OEM
    EXC --> IND
    EXC --> BRK
    UNK -.->|"counterfeit entry risk"| BRK
    UNK -.->|"counterfeit entry risk"| IND
    IND --> EMS
    BRK --> IND
    BRK --> EMS
    FD -->|"surplus"| EXC
```

### Channel Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="100%" role="img" aria-labelledby="svgTitleDist">
<title id="svgTitleDist">Component Distribution Channel Architecture (svg_diagram)</title>
<rect width="960" height="470" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Component Distribution Channel Architecture (svg_diagram)</text>
<rect x="340" y="46" width="280" height="50" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="480" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">OCM</text>
<text x="480" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Original component manufacturer</text>
<rect x="20" y="150" width="270" height="76" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="155" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Franchised Distribution</text>
<text x="155" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Authorized, warranty-backed,</text>
<text x="155" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">OCM traceability</text>
<rect x="345" y="150" width="270" height="76" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="480" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Direct Sales</text>
<text x="480" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Strategic accounts, long-term</text>
<text x="480" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">agreements, allocation</text>
<rect x="670" y="150" width="270" height="76" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="805" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Independent and Broker Market</text>
<text x="805" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Surplus, shortage, obsolete parts,</text>
<text x="805" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">elevated authenticity risk</text>
<line x1="420" y1="96" x2="200" y2="148" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<line x1="480" y1="96" x2="480" y2="148" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<line x1="780" y1="226" x2="780" y2="226" stroke="#374151" stroke-width="1" />
<rect x="20" y="276" width="270" height="60" rx="8" fill="#f0fdf4" stroke="#166534" />
<text x="155" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Value-Added Services</text>
<text x="155" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Kitting, programming, VMI, design support</text>
<rect x="670" y="276" width="270" height="60" rx="8" fill="#fefce8" stroke="#854d0e" />
<text x="805" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Risk Controls</text>
<text x="805" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Testing, inspection, provenance records</text>
<line x1="155" y1="226" x2="155" y2="274" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<line x1="805" y1="226" x2="805" y2="274" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<rect x="250" y="376" width="460" height="56" rx="8" fill="#ffedd5" stroke="#9a3412" stroke-width="2" />
<text x="480" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">EMS, ODM, and OEM Buyers</text>
<text x="480" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Production, repair, and sustaining demand</text>
<line x1="155" y1="336" x2="340" y2="374" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<line x1="480" y1="226" x2="480" y2="374" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
<line x1="805" y1="336" x2="620" y2="374" stroke="#374151" stroke-width="2" marker-end="url(#svgArrowDist)" />
</svg>

### Channel Comparison

| Dimension | Franchised Distributor | Independent Distributor | Broker | Direct from OCM |
| --- | --- | --- | --- | --- |
| OCM authorization | Yes | No | No | Is the OCM |
| Typical product | Active production parts | Shortage, excess, EOL parts | Shortage, EOL parts | Strategic, high-volume parts |
| Inventory held | Yes, often large | Yes, usually moderate | Usually none, or minimal | OCM inventory and build plan |
| Authenticity assurance | Strong, with OCM traceability | Varies, depends on testing and sourcing controls | Weak to varies, depends on the broker's verification | Strong |
| Warranty | OCM warranty passes through | Distributor warranty only, often limited | Limited, often broker-defined | OCM warranty |
| Pricing | List and negotiated, with price protection | Market-driven, can spike in shortages | Market-driven, can spike sharply | Contract-based |
| Return rights | Often with stock rotation terms | Negotiated, often restricted | Often restricted | Contract-based |
| Technical support | Strong (field application engineers) | Limited | Minimal | Strong |
| Traceability | Lot and date code from OCM | Partial, depends on source | Often limited | Strong |
| Best use | Production supply | Bridging shortages, legacy repair | Last-resort sourcing | Large programs |

### Functions of Distribution

#### Core Functions

- **Inventory buffering and risk pooling.** Distributors hold stock to absorb demand variability that individual buyers and OCMs would otherwise bear. By aggregating many customers' demand, they reduce total safety stock required compared with each customer buffering independently.
- **Demand aggregation and breaking bulk.** OCMs ship in large lots (reels, trays, full-wafer or full-reel quantities). Distributors repack and sell in smaller quantities to prototypers and low-volume users.
- **Credit and financing.** Distributors extend payment terms to customers, effectively financing working capital, and carry inventory on their own balance sheets.
- **Logistics and global reach.** Regional warehouses, import and export handling, and local currency pricing.
- **Design-in and technical support.** Field application engineers help customers select parts, supply reference designs, evaluation kits, and software support, which generates design wins for OCMs.
- **Market intelligence.** Aggregated sell-through data provides OCMs with demand signals, and gives customers visibility into lead times and lifecycle changes.

#### Value-Added Services

| Service | Description |
| --- | --- |
| Kitting | Assembling all BOM components for a production run into a single shipment |
| Device programming and labeling | Loading firmware, configuring parts, and applying customer-specific marking |
| Vendor-managed inventory (VMI) and consignment | Distributor holds stock at or near the customer site, with replenishment managed by distributor |
| Tape-and-reel and repackaging | Converting packaging format to match assembly equipment |
| BOM management and lifecycle monitoring | Tracking part status, alternates, and obsolescence alerts |
| Supply chain and logistics integration | EDI and API links, demand planning, and inventory visibility |
| Quality services | Incoming inspection, testing, and failure analysis support |
| Obsolescence and EOL management | Last-time-buy planning, long-term storage, and aftermarket supply |

### Franchised Distribution Mechanics

#### Contract Structure

A franchise agreement between an OCM and a distributor typically specifies:

- **Authorized product lines and territory.** Which products, in which regions, the distributor may sell.
- **Pricing and rebate programs.** Distributor cost, resale pricing guidance, volume rebates, and ship-and-debit mechanisms for competitive or project-specific pricing.
- **Price protection.** Credits to the distributor when the OCM reduces prices on held stock.
- **Stock rotation.** The right to return a limited share of inventory (often tied to purchase volume) for credit against new purchases.
- **Lifecycle protection.** Return rights or credits for parts discontinued by the OCM, subject to notification timelines.
- **Quality and traceability obligations.** Handling, storage, lot code retention, and complaint processes.
- **Sell-through reporting.** Distributors report point-of-sale data and inventory positions to the OCM.
- **Termination terms.** Conditions and notice periods, including buy-back or inventory disposition.

Specific terms vary widely by OCM, distributor, and product class.

#### Distributor Types

| Type | Characteristics |
| --- | --- |
| Broadline distributors | Wide portfolio across many OCMs and part categories, global footprint |
| Specialty or focused distributors | Narrow focus (for example specific product families, regions, or verticals such as automotive or military) |
| Catalog and e-commerce distributors | Online-first, high SKU counts, rapid fulfillment for prototype and low-volume customers |
| Value-added or design-focused distributors | Emphasis on engineering support, modules, and custom solutions |
| Regional distributors | Local-language support and logistics tailored to specific countries |

Market structure, shares, and mergers change over time, so verify current data before using specific names or figures.

#### Order-to-Delivery Flow

```mermaid
sequenceDiagram
    participant BU as Buyer (EMS or OEM)
    participant FD as Franchised Distributor
    participant OCM as OCM
    BU->>FD: Request for quote (part, quantity, need date)
    FD-->>BU: Quote with price, lead time, MOQ
    BU->>FD: Purchase order
    alt Stock on hand
        FD-->>BU: Ship from distributor warehouse
    else Not in stock
        FD->>OCM: Replenishment or backlog order
        OCM-->>FD: Confirm ship date
        FD-->>BU: Confirmed schedule
        OCM->>FD: Ship components
        FD->>BU: Ship with certificate of conformance
    end
    FD->>OCM: Sell-through and inventory report
```

### Independent Distributors and Brokers

#### Why the Open Market Exists

- **Shortages and allocation.** When OCM lead times extend and allocation limits supply, buyers without allocation seek alternative sources.
- **Obsolete and EOL parts.** Products discontinued by the OCM remain needed for long-life equipment (industrial, medical, aerospace, defense, rail, infrastructure). The open market may be the only remaining source.
- **Excess inventory liquidation.** OEMs and EMS providers that over-ordered can recover cost by selling surplus.
- **Price arbitrage and liquidity.** Parts available in one region or channel at lower prices can be moved to where demand is higher.
- **Urgent line-down needs.** Production stoppages create willingness to pay premiums for quick delivery.

#### Broker vs Independent Distributor

| Feature | Independent Distributor | Broker |
| --- | --- | --- |
| Inventory | Holds stock, often with a warehouse | Usually holds little or none, acts as an intermediary |
| Verification | May run in-house inspection and testing | May rely on partner labs or the upstream seller |
| Accountability | Direct responsibility for parts shipped | Depends on the broker's business model |
| Source transparency | Often documented | Often limited or layered through multiple intermediaries |
| Typical business model | Margin on inventory, value-added testing | Margin on arbitrage between buyer and seller |

In practice, firms exist along a continuum, and market participants use these terms inconsistently.

#### Price Behavior

Open-market prices can diverge sharply from franchised list prices:

- In shortages, prices can rise severalfold or more, reflecting scarcity, risk premium, and the willingness of desperate buyers to pay.
- In oversupply, open-market prices can fall below franchised prices as excess stock is liquidated.
- Price spikes may attract additional sellers, including those with questionable provenance, which raises counterfeit risk. [Inference] The correlation between price spikes and counterfeit incidence is plausible but varies by market and period.

### Counterfeit and Quality Risk

#### Counterfeit Types

| Type | Description | Typical Detection Methods |
| --- | --- | --- |
| Recycled / reclaimed | Used parts removed from boards, cleaned, and resold as new | Visual inspection, solderability checks, X-ray, decapsulation, electrical testing |
| Remarked | Parts relabeled with a higher grade, speed, or date code | Surface inspection (marking permanence, solvent tests), electrical test against datasheet limits |
| Cloned or fabricated | Unauthorized copies or fabricated devices with different internals | X-ray, decapsulation, die inspection, functional and curve-trace testing |
| Out-of-spec or rejected | Parts that failed OCM test or qualification, diverted rather than scrapped | Electrical test at full temperature range, reliability screening |
| Overrun / unauthorized production | Genuine devices made beyond authorization | Hard to detect, relies on lot traceability |
| Repackaged or tampered | Genuine die in different packaging or with altered contents | X-ray, decapsulation, firmware verification |

#### Risk Drivers

- Shortage-driven urgency and price pressure that reduce buyers' scrutiny
- Long, layered intermediary chains that break provenance records
- Obsolete parts with no authorized source for verification
- Unauthorized use of OCM trademarks and fabricated packaging
- Insufficient incoming inspection capacity at the buyer

#### Standards and Frameworks

Several standards and practices address counterfeit risk, including SAE AS5553 (counterfeit electronic parts avoidance and mitigation), SAE AS6081 (distributor counterfeit avoidance), AS6171 (test methods for suspect counterfeit parts), and IDEA-STD-1010 (visual inspection of electronic components). Government programs, including US Department of Defense regulations on counterfeit parts, also impose requirements on defense suppliers. Confirm current revisions and applicability before relying on them.

#### Mitigation Layers

```mermaid
flowchart TD
    A["Need identified: part, quantity, date"] --> B{"Available from franchised or OCM channel?"}
    B -->|Yes| C["Buy from authorized channel with certificate of conformance"]
    B -->|No| D{"Alternate or substitute qualified?"}
    D -->|Yes| E["Use qualified alternate via authorized channel"]
    D -->|No| F["Open-market sourcing with approved suppliers only"]
    F --> G["Supplier vetting and AVL check"]
    G --> H["Document provenance and chain of custody"]
    H --> I["Incoming inspection and testing per risk level"]
    I --> J{"Pass?"}
    J -->|Yes| K["Release to production, retain records"]
    J -->|No| L["Quarantine, report, and dispose per policy"]
```

**Practical controls:**

1. **Channel preference.** Default to OCM and franchised sources. Use the open market only when authorized supply cannot meet the need.
2. **Supplier qualification.** Maintain a vetted list of independent distributors audited for quality systems, traceability, test capability, and conformance to counterfeit-avoidance standards.
3. **Provenance documentation.** Require purchase history, original purchase records, and chain-of-custody data back to the OCM or authorized channel where possible.
4. **Risk-based inspection and testing.** Escalate test rigor with the criticality of the application, the risk of the source, and the part's counterfeit susceptibility. Methods range from visual and marking inspection to X-ray, decapsulation, and full electrical test.
5. **Contract terms.** Include return and remedy rights, liability for counterfeit parts, and notification obligations.
6. **Reporting.** Report suspect parts to relevant industry or government reporting systems and to the OCM.
7. **Traceability.** Record lot, date code, and supplier on every received lot to enable targeted containment.
8. **Authentication technologies.** Where available, use OCM-supported authentication such as secure identifiers, unique device IDs, or cryptographic authentication. Availability varies by product.

### Market Dynamics

#### Demand and Supply Cycles

Component markets follow cycles in which lead times, inventory, and prices amplify one another:

1. **Demand spike or supply shock** causes lead times to extend.
2. **Customers respond** by ordering earlier, ordering more, and placing duplicate orders with multiple distributors (double ordering).
3. **Visible backlog inflates**, signaling stronger demand than actual consumption.
4. **OCMs add capacity or allocate.** Capacity responds slowly.
5. **Demand normalizes** or supply catches up. Duplicate orders are cancelled, and customers are left with excess inventory.
6. **Excess flows to the open market**, pushing prices down and distributor inventory up.

This is the bullwhip effect: order variability grows as it moves upstream. The distribution layer both smooths demand (by buffering) and, through order batching and phantom orders, can amplify it.

#### Allocation and Priority

In shortages, OCMs ration supply according to factors such as strategic importance, historical purchases, forecast reliability, contractual commitments, and end-market priority. Customers that submit accurate, committed forecasts generally receive better treatment. Distributors may receive allocation for their customer base, and OCMs may require visibility into end customers to prevent diversion to the gray market.

#### Lead-Time and Price Signals

| Signal | Interpretation |
| --- | --- |
| Rising quoted lead times across multiple OCMs | Tightening supply, potential allocation |
| Distributor inventory days rising | Excess supply or weakening demand |
| Open-market premium over franchised price | Scarcity intensity and buyer urgency |
| Increase in cancellations and push-outs | Demand softening or earlier over-ordering |
| Rising frequency of PCNs and EOL notices | Product rationalization, which creates obsolescence demand |

### Quantitative Analysis

#### Risk Pooling Through Distribution

If $n$ customers each face independent demand with standard deviation $\sigma$ per period and each holds its own safety stock for a service level factor $z$, total safety stock is:

$$SS_{individual} = n \cdot z \cdot \sigma \cdot \sqrt{L}$$

If a distributor pools the demand, aggregate standard deviation is $\sqrt{n}\,\sigma$ (assuming independence), and safety stock becomes:

$$SS_{pooled} = z \cdot \sqrt{n}\,\sigma \cdot \sqrt{L}$$

where $L$ is the replenishment lead time in periods. The reduction ratio is $1/\sqrt{n}$. Correlated demand reduces the benefit, and the formula assumes independent, identically distributed demand.

**Example**

Twenty customers each have weekly demand standard deviation of 400 units for a part. Lead time is 8 weeks, and the service level factor is $z = 1.65$ (about 95% cycle service).

```python
import math

n = 20
sigma = 400      # units per week, per customer
L = 8            # weeks
z = 1.65         # about 95% service level

ss_individual = n * z * sigma * math.sqrt(L)
ss_pooled = z * math.sqrt(n) * sigma * math.sqrt(L)

print(f"Individual safety stock (total) : {ss_individual:,.0f} units")
print(f"Pooled safety stock             : {ss_pooled:,.0f} units")
print(f"Reduction                       : {(1 - ss_pooled / ss_individual):.1%}")

# Effect of demand correlation rho on pooled variance
for rho in (0.0, 0.3, 0.6, 0.9):
    var = n * sigma**2 + n * (n - 1) * rho * sigma**2
    ss = z * math.sqrt(var) * math.sqrt(L)
    print(f"rho={rho:.1f} | pooled SS = {ss:,.0f} units | saving = {(1 - ss / ss_individual):.1%}")
```

**Output**

```plaintext
Individual safety stock (total) : 149,230 units
Pooled safety stock             : 33,369 units
Reduction                       : 77.6%
rho=0.0 | pooled SS = 33,369 units | saving = 77.6%
rho=0.3 | pooled SS = 82,617 units | saving = 44.6%
rho=0.6 | pooled SS = 109,056 units | saving = 26.9%
rho=0.9 | pooled SS = 130,176 units | saving = 12.8%
```

With independent demand, pooling cuts total safety stock by about 78%. As correlation among customers rises (as in industry-wide shortages where many buyers respond the same way), the pooling benefit shrinks substantially. This is one reason distributors' buffers can be depleted at the same time in a market-wide shortage.

#### Open-Market Expected Cost

When a buyer purchases from the open market, the expected cost includes the quoted price and the risk of counterfeit or non-conforming parts. Let $P_{o}$ be the open-market unit price, $p_c$ the probability that a part is counterfeit or non-conforming (not detected before use), $C_f$ the failure cost per affected unit (rework, field failure, recall exposure), and $C_t$ the per-unit test cost:

$$E[C_{unit}] = P_{o} + C_t + p_c' \cdot C_f$$

where $p_c'$ is the residual defect probability after testing. If testing detects defects with probability $d$, then $p_c' = p_c(1 - d)$.

**Example**

```python
def expected_cost(price, test_cost, p_c, detect, fail_cost):
    p_resid = p_c * (1 - detect)
    return price + test_cost + p_resid * fail_cost

# Illustrative values only
price_franchised = 4.00
price_open = 12.00
fail_cost = 500.0

scenarios = [
    ("Franchised, no extra test", price_franchised, 0.00, 0.0000, 0.0),
    ("Open market, no test",      price_open,      0.00, 0.02,   0.0),
    ("Open market, basic test",   price_open,      0.50, 0.02,   0.70),
    ("Open market, full test",    price_open,      2.50, 0.02,   0.98),
]

for name, price, tc, pc, det in scenarios:
    e = expected_cost(price, tc, pc, det, fail_cost)
    print(f"{name:<28} | expected cost per unit = ${e:,.2f}")
```

**Output**

```plaintext
Franchised, no extra test    | expected cost per unit = $4.00
Open market, no test         | expected cost per unit = $22.00
Open market, basic test      | expected cost per unit = $15.50
Open market, full test       | expected cost per unit = $15.20
```

The values are illustrative, not benchmarks. In this scenario the largest cost driver is the unscreened failure exposure. Testing reduces expected cost even after its own cost is added, but the open-market route remains more expensive than the franchised route. Real decisions must also weigh schedule impact, since a line-down event may make the premium acceptable.

#### Inventory Carrying Cost

$$C_{carry} = I \cdot h$$

where $I$ is average inventory value and $h$ is the annual holding cost rate (capital cost, storage, obsolescence risk, handling). For parts with high obsolescence risk, $h$ can be significantly larger, which affects buy-ahead and last-time-buy decisions.

### Obsolescence and End-of-Life Management

Long-life products (industrial, medical, aerospace, defense, rail, utilities) often outlast the production life of their components. Typical management options:

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| Last-time buy (LTB) | Purchase projected lifetime demand when the OCM announces EOL | Capital tied up, storage and aging risk, forecast error risk |
| Lifetime-buy via distributor | Distributor stores parts under controlled conditions | Storage cost, contractual complexity |
| Form-fit-function (FFF) replacement | Qualify a drop-in substitute | Requalification effort, regulatory re-approval |
| Redesign | Update the board or product | Highest cost, longest timeline |
| Aftermarket and authorized legacy sources | Companies licensed by the OCM to make or supply discontinued parts | Higher price, limited range |
| Open-market sourcing | Buy remaining stock from independent distributors | Elevated counterfeit and quality risk |
| Emulation or reverse engineering | Recreate the function (for example in an FPGA) | Engineering effort, IP and certification considerations |

**Proactive practices:** Monitor lifecycle status for every BOM line, qualify alternates early, favor components with long-term supply commitments (often offered under longevity programs), and design with parts available from multiple OCMs where feasible.

### Digital Platforms and Data

- **Aggregators and search engines.** Platforms that consolidate stock and pricing from many distributors give buyers visibility across franchised and independent sources. They differ in whether listings are verified.
- **Marketplaces with independent sellers.** Open marketplaces may mix authorized and unauthorized sellers, so buyers should check seller status per listing.
- **Application programming interfaces (APIs) and EDI.** Large buyers integrate distributor inventory, pricing, and lead-time data directly into planning systems.
- **BOM tools and risk analytics.** Software maps BOM lines to lifecycle status, alternates, lead-time trends, and risk scores.
- **Serialization and authentication.** Some OCMs apply unique identifiers or secure authentication to parts, with verification through the OCM or an authorized channel. [Inference] Adoption is expected to grow, but coverage across component types remains partial and uneven.
- **Blockchain and shared-ledger provenance pilots.** Several initiatives explore tamper-evident provenance records. Practical adoption and effectiveness vary and require verification against current deployments.

### Regulatory, Trade, and Compliance Considerations

- **Export controls and sanctions.** Distributors and brokers must screen customers and destinations. Rules vary by jurisdiction and change often. Brokers moving controlled items through multiple parties face heightened compliance risk.
- **Anti-diversion obligations.** OCMs and distributors may be required to monitor for diversion of sensitive components to restricted end users.
- **Customs and origin.** Country-of-origin marking, tariff classification, and trade measures affect landed cost and sourcing options.
- **Product compliance.** Directives and regulations on hazardous substances, chemicals, and conflict minerals apply to components regardless of channel, and broker-sourced parts may lack complete compliance documentation.
- **Sector-specific rules.** Defense, aerospace, medical, and automotive customers impose supplier-approval and traceability rules that often restrict or prohibit open-market purchase without special approval.

Confirm current requirements for the specific jurisdiction, product, and end use.

### Worked Scenario: Line-Down Shortage

A hypothetical industrial controller manufacturer faces a shortage of a specific power management IC. Franchised distributors quote lead times of 50 weeks, and production will stop in three weeks.

1. **Triage.** Quantify the exposure: units at risk, revenue per day of delay, and inventory on hand across sites and contract manufacturers.
2. **Authorized options first.** Check all franchised distributors and the OCM for stock, request allocation, and escalate through the OCM account team with accurate demand data.
3. **Alternates.** Engineering evaluates pin-compatible or functionally equivalent alternates, including parts that require minor layout or firmware changes.
4. **Open-market sourcing as contingency.** If authorized supply cannot close the gap, purchase only from pre-approved independent distributors, with provenance documentation required.
5. **Verification.** Apply escalated testing (visual, X-ray, decapsulation sampling, and full electrical test) before release, and quarantine lots until results are accepted.
6. **Risk-based release.** For safety-critical products, require stricter evidence or decline the open-market lot altogether.
7. **Post-event actions.** Document lessons learned, update the AML to include alternates, and reassess safety stock policy for the part.

This sequence prioritizes authenticity and traceability over speed, and escalates controls as the source moves away from OCM-authorized channels.

### Resilience Practices

| Practice | Description |
| --- | --- |
| Channel strategy | Define when each channel (OCM, franchised, independent) is permitted, by product criticality |
| Long-term agreements and forecast sharing | Provide OCMs and distributors with committed, credible forecasts to secure allocation |
| Dual sourcing and alternates | Qualify alternate parts and sources before shortages |
| Strategic buffer stock | Hold safety stock for long-lead and single-source parts, balanced against obsolescence risk |
| VMI and consignment | Shift inventory positioning to the distributor while preserving supply assurance |
| Approved supplier program | Audit and score independent distributors on traceability, testing, and quality systems |
| In-house or third-party testing capability | Establish test labs able to detect counterfeits per recognized standards |
| BOM risk monitoring | Continuously track lead times, lifecycle status, and supply risk per part |
| Design-for-supply | Choose parts available from multiple OCMs, avoid sole-source devices, and plan lifecycle early |
| Cross-functional governance | Engineering, procurement, quality, and compliance share decision rights on open-market purchases |

### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Share of spend with franchised or OCM sources | Portion of component spend through authorized channels |
| Open-market spend and premium | Spend through independent channels and price premium over franchised price |
| Counterfeit incident rate | Detected suspect parts per lots received or per million parts |
| Incoming inspection pass rate | Share of lots passing inspection and test |
| Supplier on-time delivery | Share of orders delivered by committed date |
| Lead-time variance | Difference between quoted and actual lead time |
| Inventory days by criticality | Days of supply for critical, long-lead, and EOL parts |
| Excess and obsolete (E&O) inventory | Value of inventory with no forecast demand |
| Single-source share | Portion of BOM lines with one qualified source |
| Line-down events attributable to components | Production stoppages caused by component shortages |
| Time to qualify an alternate | Elapsed time from decision to approved use |

### Common Pitfalls

- Treating the open market as an equivalent to franchised supply, and basing decisions on price alone.
- Failing to require provenance documentation or accepting certificates of conformance that merely restate the seller's claims.
- Inspecting only visually when the risk warrants electrical, X-ray, or destructive analysis.
- Double ordering during shortages, which inflates backlog and worsens the subsequent excess.
- Ignoring lifecycle signals until an EOL notice arrives, leaving no time for alternates or last-time buys.
- Relying on a single channel or distributor for critical parts.
- Assuming that a pooled distributor buffer covers all customers equally when demand is correlated.
- Overlooking export-control and sanctions screening in multi-intermediary brokered transactions.
- Allowing procurement and engineering to decide open-market purchases without quality and compliance review.

**Key Points**

- Distribution is a layered channel system in which franchised distributors provide authenticity, support, and traceability, while independent distributors and brokers provide liquidity and access to obsolete or shortage parts at higher risk.
- Risk pooling, credit, logistics, and design-in support are core distributor value functions. The pooling benefit declines when customer demand is highly correlated.
- Counterfeit risk rises with channel opacity, shortage pricing, and obsolescence, and must be managed through channel policy, supplier vetting, provenance records, risk-based testing, and contract terms.
- Shortage cycles amplify order variability through double ordering, so forecast discipline and allocation relationships matter.
- Obsolescence planning and design-for-supply reduce reliance on open-market sourcing.

**Conclusion**

Component distribution and broker markets form the commercial and logistical bridge between component manufacturers and the companies that build products. Franchised channels carry the bulk of production supply with warranty and traceability protection, while independent distributors and brokers serve as a pressure valve during shortages and a lifeline for obsolete parts, at the cost of greater authenticity and quality risk. Effective supply chain architecture assigns each channel a defined role, applies escalating verification as sourcing moves away from OCM-authorized supply, plans for lifecycle and demand volatility in advance, and builds governance that balances speed, cost, and risk.

**Related Topics**

- Counterfeit electronic parts prevention standards and inspection methods
- Electronic component obsolescence and lifecycle management
- Allocation, shortage dynamics, and the bullwhip effect in electronics
- Electronics manufacturing services (EMS) procurement and AVL/AML management
- Vendor-managed inventory, consignment, and e-commerce integration in component supply
- Export controls, anti-diversion, and sanctions compliance for distributors
- Part authentication, serialization, and provenance technologies
- Excess inventory management and surplus markets
- Long-term supply agreements and forecast collaboration with OCMs
- Design-for-supply and multi-source component strategy