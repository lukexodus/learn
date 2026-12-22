## Resale and Buy Sell Arrangements

### Overview

A **resale arrangement** is a commercial structure in which one party buys goods from an upstream source and sells them downstream, usually without substantial transformation, at a price that may include a markup or handling fee. A **buy sell arrangement** is a specific form in which a customer (typically an OEM) purchases components on terms it has negotiated, sells them to its supplier (a Tier 1 or contract manufacturer), and then buys the finished assembly back from that supplier. Title and invoices change hands twice.

These structures let a buyer control the price, source, and quality of selected components deep in the supply chain while still using a Tier 1 supplier to integrate, assemble, or process them.

Terminology refresher used throughout:

- **Tiering:** Tier 1 suppliers sell directly to the OEM, Tier 2 suppliers sell to Tier 1, Tier 3 suppliers sell to Tier 2, and so on.
- **Privity of contract:** Only parties to a contract can ordinarily enforce it. The OEM has no direct contract with Tier 2 or Tier 3 unless it creates one, for example through a supply agreement, directed-buy agreement, or tripartite agreement.
- **Directed buy (customer-nominated source):** The OEM selects the sub tier supplier and instructs the Tier 1 supplier to purchase from it.
- **Consignment or free-issue:** The customer supplies materials to the processor and retains title to them throughout.
- **Turnkey:** The integrator sources all materials itself and sells the finished product as a single transaction.
- **Flow-down clause:** A provision requiring a supplier to impose equivalent requirements on its own suppliers.

### Why These Arrangements Exist

| Driver | Rationale |
| --- | --- |
| Purchasing leverage | A buyer with large volume negotiates better component prices than a smaller integrator can |
| Price transparency | The buyer sees and controls the actual component cost rather than a bundled assembly price |
| Source control | Critical, regulated, or technology-sensitive components come from approved or strategic suppliers |
| Quality ownership | The buyer manages the supplier it considers critical or holds the qualification for |
| Supply assurance | Allocation, long lead times, and shortages are handled by the party with the strongest supplier relationship |
| Financial structure | The party with cheaper capital or better credit carries the inventory |
| Tax and customs | Title and transfer points can be arranged to manage VAT, duties, and bonded processing. This varies by jurisdiction |
| Commodity management | Raw materials such as steel, resin, or copper are bought in bulk and resold to converters at managed prices |
| Intellectual property protection | Sensitive components are not exposed to unvetted channels |

### Arrangement Taxonomy

| Arrangement | Who Negotiates Component Price | Who Orders and Pays the Sub Tier | Title to Components During Production | Invoices Produced | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Turnkey purchase | Integrator | Integrator | Integrator | One (assembly) | Standard sourcing with integrator-controlled supply chain |
| Directed buy resale | OEM | Tier 1 (places PO and pays) | Tier 1 | One (assembly with directed component at agreed price, possibly plus handling fee) | OEM-nominated sub tier components |
| Buy sell | OEM | OEM, or Tier 1 or contract manufacturer on OEM's behalf | Contract manufacturer after material sale | Two (material sale, assembly sale) | Electronics contract manufacturing, automotive and industrial assemblies |
| Consigned or free-issue | OEM | OEM | OEM | One (conversion or value-add only) | Customer-furnished material, government-furnished property |
| Distributor resale | Manufacturer or distributor | Distributor buys, then resells | Distributor | Distributor invoice | Components bought through authorized channels |
| Material resale program | Buyer or lead Tier 1 with the mill or producer | Buyer or lead Tier 1 | Reseller, then converter | Material resale invoice, then part invoice | Steel, aluminum, resin, and other commodity inputs resold to downstream converters |

In Japanese manufacturing practice, paid supply of materials from a customer to a supplier (yūshō shikyū) corresponds to buy sell, and free supply (muryō shikyū) corresponds to consignment.

**Key Points**

- The core distinction is *who owns the goods and who bears credit, inventory, and quality risk while the goods are in the supplier's hands*.
- Buy sell and directed buy resale both preserve buyer-negotiated pricing, but they allocate title, financing, and liability differently.
- The labels vary by industry and company, so contracts should define the mechanics explicitly rather than rely on the name.

### Material, Money, and Title Flows

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Buy Sell Flow Between Sub Tier, OEM, and Contract Manufacturer (svg_diagram)</text>
<rect x="20" y="70" width="150" height="80" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="95" y="102" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Sub Tier Supplier</text>
<text x="95" y="122" text-anchor="middle" font-size="11" fill="#111111">Component source</text>
<rect x="315" y="70" width="150" height="80" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="390" y="102" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">OEM</text>
<text x="390" y="122" text-anchor="middle" font-size="11" fill="#111111">Negotiates price and terms</text>
<rect x="610" y="70" width="150" height="80" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="685" y="102" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Contract Manufacturer</text>
<text x="685" y="122" text-anchor="middle" font-size="11" fill="#111111">Tier 1 integrator</text>
<line x1="172" y1="110" x2="313" y2="110" stroke="#333333" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="242" y="102" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1</text>
<line x1="467" y1="95" x2="608" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="537" y="87" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2</text>
<line x1="608" y1="130" x2="467" y2="130" stroke="#b00020" stroke-width="1.5" marker-end="url(#arr4b)" />
<text x="537" y="150" text-anchor="middle" font-size="12" font-weight="bold" fill="#b00020">3</text>
<polyline points="95,152 95,215 685,215 685,152" fill="none" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr4)" />
<text x="390" y="207" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">4</text>
<text x="20" y="262" font-size="12" fill="#111111">1 OEM negotiates price, quality, and delivery terms with the component supplier</text>
<text x="20" y="282" font-size="12" fill="#111111">2 OEM sells the components to the contract manufacturer (material invoice, title passes)</text>
<text x="20" y="302" font-size="12" fill="#b00020">3 Contract manufacturer sells the finished assembly to the OEM (invoice includes material value)</text>
<text x="20" y="322" font-size="12" fill="#111111">4 Components ship physically from the supplier to the contract manufacturer (dashed path)</text>
<text x="20" y="352" font-size="12" fill="#111111">Goods move directly from supplier to contract manufacturer, while price authority and the</text>
<text x="20" y="370" font-size="12" fill="#111111">commercial documents run through the OEM. Under consignment, step 2 has no sale and step 3 covers conversion only.</text>
</svg>

### Pricing Mechanics

#### Resale Price Structure

The most common resale price formula is:

$$P_r = C_s(1 + m) + H$$

where $P_r$ is the resale price, $C_s$ is the price paid to the supplier, $m$ is a percentage markup, and $H$ is a fixed handling fee per unit (either may be zero).

| Pricing Model | Description | Considerations |
| --- | --- | --- |
| Pure pass-through | Resale price equals supplier price with no markup | Reseller bears financing, handling, and risk without compensation, so it is usually unsustainable except for intra-group transfers |
| Percentage markup | Fixed percentage over supplier price | Simple, but the reseller's compensation scales with price rather than effort |
| Fixed handling fee | Flat fee per unit or per order | Predictable, and decouples reseller income from commodity or price swings |
| Tiered markup | Percentage declines as volume or value rises | Aligns with scale economies |
| Cost-plus with open book | Reseller shows actual costs and receives an agreed margin | Transparent, but requires audit rights |
| Indexed pass-through | Price moves with a published index | Common for commodities |

#### Break-Even Handling Compensation

A reseller's markup should at least cover its financing cost $F$, administrative cost $A$, and risk allowance $R$:

$$m^{*} \ge \frac{F + A + R}{C_s}, \qquad F = C_s \cdot r \cdot \frac{t}{365}$$

where $r$ is the annual cost of capital and $t$ is the average days the material is financed.

**Illustrative example:** For $C_s = 108.00$ per unit, $r = 0.09$, and $t = 60$ days, the financing cost is $F \approx 1.60$ per unit. With administrative cost of 0.80 and a risk allowance of 0.84, the break-even markup is $m^{*} = 3.24/108 = 0.03$, or 3 percent. [Inference: the cost components are illustrative and vary widely by business.]

#### Margin Stacking

When each tier applies its own markup to the goods it passes on, the final price compounds:

$$P_{OEM} = C_0 \prod_{i=1}^{k}(1 + m_i)$$

where $C_0$ is the base cost at the originating sub tier and $m_i$ is the markup applied at each of $k$ downstream tiers. For example, a Tier 3 base cost of $100.00 with an 8 percent Tier 2 markup and a 6 percent Tier 1 markup yields $100.00 \times 1.08 \times 1.06 = 114.48$. If the OEM negotiates the Tier 2 price of $108.00 and the Tier 1 supplier resells it at a 3 percent handling markup, the price is $111.24, a saving of $3.24 per unit versus the full Tier 1 markup. This is a primary financial motive for directed buy resale.

#### Commodity Indexation and Scrap Credit

For raw material resale, the price often follows an index:

$$P_t = P_0 + \lambda (I_t - I_0)$$

where $P_0$ is the base part price, $I_t$ and $I_0$ are the index values at the current and base dates, and $\lambda$ is the material content per part in index units.

When the converter returns engineered scrap, the net material cost per part is:

$$C_{net} = m_g P_m - m_s P_s$$

where $m_g$ is gross material mass per part, $P_m$ is the material price, $m_s$ is the returned scrap mass, and $P_s$ is the scrap credit price. For example, 1.50 kg at $1.00 per kg, with 0.40 kg of scrap credited at $0.20 per kg, gives $1.50 - 0.08 = 1.42$ dollars per part.

### Ownership, Risk, and Liability Allocation

| Aspect | Buy Sell | Consigned | Directed Buy Resale |
| --- | --- | --- | --- |
| Title to components at the processor | Processor, after the material sale | Customer | Tier 1, after purchase from the sub tier |
| Risk of loss at the processor | Processor, typically from transfer | Often processor as bailee, though contracts vary | Tier 1 |
| Inventory financing | Processor (partly offset by payment terms) | Customer | Tier 1 |
| Credit exposure | Customer to processor on the material sale receivable | Customer holds goods at a third party site | Sub tier to Tier 1, and Tier 1 to OEM |
| Insolvency of the processor | Customer is an unsecured creditor for unpaid material, and the processor's lenders may hold liens on inventory | Customer must be able to prove and recover its title (see legal notes) | OEM generally has no claim on the goods |
| Scrap and yield loss | Processor bears loss beyond agreed allowances, as it owns the material | Allowance agreed, and excess scrap is usually charged to the processor | Tier 1 |
| Excess and obsolete material | Negotiated, often shared or buy-back | Customer owns, so the customer bears it, though forecast liabilities are often contractual | Negotiated, commonly OEM underwrites directed parts |

Rights and remedies depend on governing law and contract wording. This is not legal advice.

### Quality, Warranty, and Cascading Responsibility

When the OEM chooses the source, the Tier 1 supplier's willingness to be accountable for that source is a negotiated point. A practical responsibility matrix:

| Responsibility | Typical Positions |
| --- | --- |
| Qualification of the nominated source | OEM leads, Tier 1 supports integration validation |
| Incoming inspection and acceptance | Tier 1 or processor, per agreed sampling plan |
| Defect arising from the component's design or manufacture | Nominated supplier is responsible, and Tier 1 passes the claim back (back-to-back warranty) |
| Defect arising from handling, storage, or assembly | Tier 1 or processor |
| Defect of uncertain origin | Joint root cause analysis, and a pre-agreed sharing formula |
| Warranty to the end customer | OEM faces the end customer, and recovers from the party at fault |
| Recall and field action cost | Allocated by fault, and subject to liability caps |
| Change approval | OEM approves the nominated supplier's changes, and Tier 1 assesses integration impact |
| Traceability records | Each party records component lots and the assembly lots that consume them |

Three recurring positions on liability for directed sources exist, and the choice should be explicit:

1. **Full responsibility with Tier 1:** Tier 1 gives the same warranty it would for self-sourced parts and holds back-to-back rights. This is simple for the OEM but Tier 1 usually charges more.
2. **Shared or limited responsibility:** Tier 1 is liable only for its own handling and integration, and the OEM or the nominated supplier is liable for component conformity.
3. **OEM-assumed responsibility:** The OEM bears component risk and accepts a relief clause for Tier 1 when a directed part causes the failure.

Back-to-back means that obligations the Tier 1 supplier owes upward are matched by obligations the sub tier owes to Tier 1. Gaps in this matching create stranded liability at the middle tier.

#### Pay-When-Paid and Pay-If-Paid

Some Tier 1 purchase agreements condition payment to the sub tier on receiving payment from the OEM. Such clauses shift the OEM's credit risk onto the sub tier, and their enforceability differs by jurisdiction. Sub tiers with thin finances may refuse nominated-source business under these terms.

### Interaction with Change Control, Audit, and Traceability

| Control Area | How It Applies to Resale and Buy Sell |
| --- | --- |
| Change notification and approval | A nominated source's changes in site, process, material, or ownership must notify both the OEM (approval authority) and the Tier 1 supplier (integration impact). *Change notification rights* are obligations on suppliers to inform the buyer of defined changes within defined timeframes before they take effect |
| Audit and assurance | Audit rights should cover the nominated supplier, the reseller's handling of material, and the pricing records that prove pass-through |
| Traceability | Component lot numbers must be linked to the assembly lots that consume them, across both invoices in a buy sell flow |
| Inventory records | Consigned and owned stock must be physically and systemically segregated, with regular reconciliation |
| Capability development | The OEM often funds or leads improvement of nominated sources, while Tier 1 supports through its integration data |

### Inventory and Planning Terms

| Term | Purpose |
| --- | --- |
| Forecast and commitment window | Defines how far ahead the processor can rely on demand when ordering long-lead material |
| Minimum order quantity and lot size | Determines who absorbs rounding quantities |
| Buffer stock | Specifies who funds and owns safety stock, and where it sits |
| Excess and obsolete liability | Defines when the OEM must buy back unconsumed material (for example, after a demand cancellation or engineering change) |
| Last-time-buy rules | Covers discontinued components and who funds the final purchase |
| Attrition and yield allowance | A percentage of material loss accepted in the process before cost shifts to the processor |
| Shelf-life management | Responsibility for expiry-sensitive materials |
| Consumption reporting | Periodic reports to reconcile issued, consumed, scrapped, and on-hand quantities |

The exposure to excess and obsolete material can be expressed as:

$$L_{E\&O} = \sum_{i} q_i^{excess} \, c_i$$

where $q_i^{excess}$ is the quantity of component $i$ beyond forecast demand and $c_i$ is its unit cost.

### Financial and Accounting Considerations

**Credit exposure under buy sell.** The OEM's exposure to the processor on unpaid material sales is approximately:

$$E = \frac{S_m}{365} \times d$$

where $S_m$ is annual material sales and $d$ is the average days the receivable remains outstanding. For example, annual material sales of $18,000,000 with an average of 45 days outstanding gives $E \approx$ $2.22 million.

**Financing gap under buy sell.** If the processor pays for material $d_p$ days after receipt but collects on the finished assembly $d_c$ days after receipt, its financing cost is:

$$F = V_m \cdot r \cdot \frac{d_c - d_p}{365}$$

Many buy sell agreements address this by **netting**, which means offsetting the material payable against the assembly receivable so that only the difference is settled.

**Accounting judgments.** Whether each party records the arrangement gross (as principal) or net (as agent, or as a fee for service) depends on whether it controls the goods before transferring them. Questions typically considered include whether the processor takes title and risk, whether the processor has an obligation or option to sell back to the customer, whether the processor has latitude in pricing and sourcing, and whether the customer retains price and quality control. The conclusion affects reported revenue, inventory, and margins. Accounting standards (such as US GAAP and IFRS) differ in detail, and these judgments should be confirmed with accounting specialists and auditors. [Unverified: treatment of specific buy sell structures is fact-dependent and may differ between standards.]

A resold component also changes gross margin percentages. If the OEM sells materials at cost and the processor invoices material plus value-add, the processor's revenue rises while its margin percentage falls, even if absolute profit is unchanged.

### Tax, Customs, and Trade Compliance

| Topic | Consideration |
| --- | --- |
| Sales tax and VAT | A material sale creates a taxable supply, whereas consignment may avoid one at the transfer step. Simplification schemes for stock held at a customer site exist in some regions, so treatment varies |
| Customs duties | Title transfer location, customs value, and whether goods are imported for processing and re-exported determine duty exposure. Bonded processing, free trade zones, and inward processing relief programs may apply |
| Transfer pricing | Resale between related entities in different jurisdictions must follow arm's length principles |
| Export controls and sanctions | Resale or re-export of controlled components requires screening of the end user and end use |
| Country of origin | A resold component keeps its origin, but the assembly's origin follows its own rules |
| Documentation | Commercial invoices, certificates of origin, and proof of re-export need to align with the actual flow |

Tax and customs outcomes depend on jurisdiction and facts. Tax advisors and customs specialists should review each structure.

### Legal and Contractual Foundations

| Clause | Purpose |
| --- | --- |
| Definitions of the arrangement type | Prevents confusion between consigned, buy sell, and directed-buy flows |
| Price authority and price schedule | States who sets component prices, how prices change, and how disputes are resolved |
| Title and risk of loss | Specifies the transfer point and who insures the goods |
| Handling fee or markup | Defines the compensation and how it adjusts |
| Open-book and audit rights | Allows verification that supplier price reductions and rebates are passed through |
| Rebate and price-down pass-through | Stops intermediaries from retaining negotiated savings |
| Warranty and back-to-back obligations | Aligns upstream and downstream warranties |
| Liability allocation for directed parts | Sets responsibility and caps |
| Excess and obsolete and buy-back | Defines when unconsumed material returns to the customer |
| Segregation and labeling | Requires separate storage and identification of customer-owned or reserved goods |
| Anti-diversion and resale restrictions | Prohibits use or resale of customer-priced components for other customers |
| Change notification and approval | Applies the buyer's change rules to the nominated source and the reseller |
| Insolvency and security interests | Protects the customer's interest in goods and tooling at the processor |
| Payment terms and netting | Defines due dates and offset rules |
| Dispute escalation | Provides a path when the three parties disagree |

**Illustrative clause structure** (not a drop-in clause, and counsel should adapt it):

```text
Contract Manufacturer shall purchase the Designated Components only from the
Designated Source at the prices set out in Buyer's Component Price Schedule,
as amended by Buyer from time to time on written notice. Contract Manufacturer
shall not add any charge to the Designated Component price other than the
Handling Fee defined in Schedule [X]. Contract Manufacturer shall pass through
in full any rebate, credit, or price reduction received from the Designated
Source within [N] days of receipt. Buyer may audit Contract Manufacturer's
records relating to Designated Components upon [N] days' notice. Designated
Components shall not be used for any product other than the Buyer's Products
or resold to any third party without Buyer's prior written consent.
```

**Consignment and security interests.** In some jurisdictions, including the United States under UCC Article 9, certain consignments are treated as security interests that require a filing to protect the consignor's ownership against the consignee's creditors. Retention-of-title clauses and their effect in insolvency also vary by country. Counsel should confirm the steps needed to protect goods held at a processor.

### Choosing the Arrangement

```mermaid
flowchart TD
    A["Need to control price or source of a sub tier component"] --> B{"Does the buyer have stronger pricing power than the integrator?"}
    B -->|"No"| C["Turnkey purchase by the integrator"]
    B -->|"Yes"| D{"Can the integrator carry inventory and credit risk?"}
    D -->|"Yes"| E["Directed buy resale: integrator purchases and resells at agreed price plus handling fee"]
    D -->|"No"| F{"Does the buyer need to retain title or avoid transfer-point taxes and duties?"}
    F -->|"Yes"| G["Consigned or free-issue: buyer retains title, integrator charges conversion only"]
    F -->|"No"| H["Buy sell: buyer sells materials and buys back the assembly"]
    E --> I["Define quality, warranty, change control, pricing, and excess and obsolete terms"]
    G --> I
    H --> I
    I --> J["Verify through audits, reconciliations, and traceability tests"]
```

### Buy Sell Transaction Flow

```mermaid
sequenceDiagram
    participant S as Sub Tier Supplier
    participant O as OEM
    participant C as Contract Manufacturer
    O->>S: Price and supply agreement for designated components
    O->>C: Buy sell agreement with material price schedule
    C->>S: Purchase order for components, or OEM-issued order
    S->>C: Ship components with certificates and lot data
    O->>C: Material sale invoice at OEM price
    C->>C: Build assembly, record lot genealogy, scrap, and yield
    C->>O: Assembly invoice including material value
    O->>C: Netting statement and payment of the difference
    C->>O: Periodic consumption and inventory reconciliation
    O->>S: Pay supplier, or settle through the agreed party
```

### Worked Example

**Scenario:** An OEM buys a motor controller module from a contract manufacturer (Tier 1). A power semiconductor, bought from a Tier 2 manufacturer through an authorized distributor, accounts for most of the module's material cost. The OEM negotiates the semiconductor price directly because of its volume and because it has qualified the part.

1. **Structure selection:** The contract manufacturer has limited credit capacity, and the OEM wants to keep its negotiated pricing visible. They adopt buy sell for the designated components.
2. **Cost build:** Material per module is $62.00, conversion (labor, overhead, and profit) is $9.00, and the agreed handling fee on material is 2 percent.
3. **Invoices:** The OEM invoices the contract manufacturer $62.00 for material. The contract manufacturer invoices the OEM $62.00 \times 1.02 + 9.00 = 72.24$ for the assembly. Net cash from OEM to contract manufacturer is $72.24 - 62.00 = 10.24$, which equals conversion plus the handling fee of $1.24.
4. **Financing check:** If the contract manufacturer pays for material at day 30 and collects on the assembly at day 90, then with a 9 percent cost of capital its financing cost is $62.00 \times 0.09 \times 60/365 \approx 0.92$ per module. The handling fee covers this with a small remainder for administration.
5. **Quality event:** Incoming inspection finds a lot of semiconductors with marking inconsistencies. The contract manufacturer quarantines the lot, and the OEM and nominated supplier lead the root cause investigation. Because the defect originated in the component, the cost goes back to the supplier. The contract manufacturer recovers only its documented handling and sorting costs, under the back-to-back clause.
6. **Change event:** The semiconductor supplier notifies the OEM of a wafer fab site transfer. As a Class A change under the OEM's change rules, it requires prior approval. The contract manufacturer receives a copy and performs its own integration validation.
7. **Reconciliation:** Monthly consumption reports show scrap above the agreed attrition allowance for one lot. The excess is charged to the contract manufacturer under the agreement.
8. **Excess and obsolete event:** The OEM cancels a program variant. The excess semiconductors in the contract manufacturer's stock are bought back by the OEM at the original material price, per the agreement.

**Output** (illustrative commercial summary)

```text
Material sale (OEM to CM):        62.00 per module
Assembly sale (CM to OEM):        72.24 per module
Net cash to CM:                   10.24 per module
CM financing cost:                 0.92 per module
Directed-buy resale benchmark:    111.24 vs 114.48 under stacked markup
Status: Attrition overage invoiced, E&O buy-back executed
```

### Data Record and Automation

**Buy sell price schedule record**

```json
{
  "agreement_id": "BS-2027-0045",
  "structure": "buy_sell",
  "parties": {
    "customer": "OEM",
    "processor": "Contract Manufacturer",
    "designated_source": "Semiconductor Supplier (Tier 2)"
  },
  "component": {
    "part_number": "PWR-4410",
    "customer_price": 62.00,
    "currency": "USD",
    "price_basis": "fixed_with_quarterly_review"
  },
  "handling_fee_pct": 0.02,
  "title_transfer_point": "on_shipment_to_processor",
  "payment_terms": { "material_days": 30, "assembly_days": 90, "netting": true },
  "attrition_allowance_pct": 0.015,
  "eo_buyback": { "trigger": "demand_cancellation", "price_basis": "original_material_price" },
  "change_approval_authority": "customer",
  "audit_rights": ["price_pass_through", "inventory", "traceability"],
  "status": "active"
}
```

**Python sketch** for pricing and financing checks (rates and values are illustrative):

```python
def resale_price(cost, markup_pct=0.0, handling_fee=0.0):
    return round(cost * (1 + markup_pct) + handling_fee, 2)

def carrying_cost(value, annual_rate, days):
    return round(value * annual_rate * days / 365, 2)

def stacked_price(base, markups):
    price = base
    for m in markups:
        price *= 1 + m
    return round(price, 2)

def buy_sell_summary(material, conversion, handling_pct,
                     annual_rate, pay_days, collect_days):
    assembly_invoice = material * (1 + handling_pct) + conversion
    net_cash = assembly_invoice - material
    gap_cost = material * annual_rate * (collect_days - pay_days) / 365
    return round(assembly_invoice, 2), round(net_cash, 2), round(gap_cost, 2)

directed = resale_price(108.00, markup_pct=0.03)
stacked = stacked_price(100.00, [0.08, 0.06])
print(f"Directed-buy resale price: {directed:.2f}")
print(f"Margin-stacked price: {stacked:.2f}")
print(f"Saving per unit: {stacked - directed:.2f}")
print(f"Carrying cost (60 days): {carrying_cost(108.00, 0.09, 60):.2f}")

invoice, net, gap = buy_sell_summary(62.00, 9.00, 0.02, 0.09, 30, 90)
print(f"Buy-sell assembly invoice: {invoice:.2f}")
print(f"Net OEM cash per assembly: {net:.2f}")
print(f"Financing gap cost: {gap:.2f}")
```

**Output**

```text
Directed-buy resale price: 111.24
Margin-stacked price: 114.48
Saving per unit: 3.24
Carrying cost (60 days): 1.60
Buy-sell assembly invoice: 72.24
Net OEM cash per assembly: 10.24
Financing gap cost: 0.92
```

### Risks and Controls

| Risk | Description | Control |
| --- | --- | --- |
| Margin stacking | Each tier adds a markup, inflating the OEM's cost | Fixed handling fees, caps, or open-book terms |
| Price leakage | Reseller keeps rebates or price reductions | Pass-through clause, audit of invoices and supplier credits |
| Price arbitrage and diversion | Processor uses OEM-priced components for other customers or resells them | Anti-diversion clause, consumption reconciliation, serialization where feasible |
| Gray market and counterfeit exposure | Components enter through unauthorized brokers during shortages | Authorized-channel requirement, source documentation, counterfeit prevention procedures |
| Stranded liability | Middle-tier warranty is not matched by an upstream remedy | Back-to-back warranties, explicit allocation for directed parts |
| Credit risk | Processor insolvency leaves unpaid material or inaccessible goods | Credit limits, netting, security interests, title protection, inventory audits |
| Inventory misstatement | Customer-owned and processor-owned stock are mixed up | Segregation, labeling, regular counts, system flags |
| Excess and obsolete disputes | No agreed trigger for who bears surplus | Pre-agreed buy-back rules and forecast commitments |
| Unreported changes | Nominated source changes process without informing the integrator | Dual notification to OEM and Tier 1, and flow-down of change obligations |
| Traceability breaks | Material invoice and assembly records do not link | Lot-level genealogy across both transactions, with traceability tests |
| Tax and customs error | Title transfer or origin treated incorrectly | Early review by tax and customs specialists, with documented flows |
| Over-dependence on a nominated source | Single-source exposure the integrator cannot mitigate | Joint continuity planning and approved alternates |

### Governance and Metrics

**RACI Summary**

| Activity | Procurement | Supplier Quality | Finance and Tax | Legal | Operations |
| --- | --- | --- | --- | --- | --- |
| Select arrangement structure | A/R | C | C | C | C |
| Negotiate component price and terms | A/R | C | C | C | I |
| Draft title, liability, and E&O clauses | C | C | C | A/R | I |
| Maintain price schedule and fees | R | I | A | I | C |
| Inventory segregation and reconciliation | C | C | R | I | A/R |
| Manage nominated supplier quality | C | A/R | I | I | C |
| Audit pass-through and diversion | C | R | A | C | I |

(R = responsible, A = accountable, C = consulted, I = informed)

| KPI | Definition |
| --- | --- |
| Price pass-through accuracy | Share of invoices where resale price matches the agreed schedule |
| Rebate pass-through compliance | Credits passed through divided by credits received from suppliers |
| Effective markup | Actual resale price divided by supplier price, minus one |
| Inventory reconciliation variance | Difference between book and physical quantities of designated components |
| Attrition rate | Material scrap relative to the agreed allowance |
| Excess and obsolete exposure | $L_{E\&O}$ and its trend |
| Receivable days on material sales | Average days outstanding for material invoices |
| Back-to-back claim recovery rate | Recovered amounts divided by claims raised on nominated sources |
| Traceability test performance | Time and completeness of lot genealogy across both transactions |
| Unauthorized-source purchase count | Instances where designated components came from unapproved channels |

### Common Pitfalls

- **Unclear labels:** calling an arrangement "consigned" or "buy sell" without defining title, payment, and risk transfer.
- **Negotiated price without order authority:** the OEM sets price, but nobody is obligated to buy at it.
- **No pass-through or audit rights:** savings are captured by the intermediary.
- **Mismatched warranties:** the integrator gives full warranty but receives only limited recourse from the nominated source.
- **Ignoring the E&O liability:** the processor is left holding material created by OEM forecast changes.
- **Weak segregation:** customer-owned material cannot be identified in an insolvency or audit.
- **Overlooking taxes and customs:** title transfer creates unexpected duty or VAT effects.
- **Treating accounting as an afterthought:** gross versus net reporting alters margins and covenants.
- **No dual notification of changes:** the nominated source informs only one of the two parties.
- **Pay-when-paid terms for thin-margin sub tiers:** suppliers refuse or fail under the credit risk.
- **Resale without channel control:** shortages push buyers into unauthorized brokers.
- **One-way netting:** payments are netted without reconciling the underlying quantities.

### Implementation Checklist

1. Identify the components and part families where buyer-controlled sourcing adds value.
2. Choose the structure (turnkey, directed buy resale, buy sell, consigned, or material resale program) using risk, credit, and tax criteria.
3. Define title transfer, risk of loss, and insurance responsibilities.
4. Set price authority, handling compensation, indexation, and pass-through rules.
5. Draft back-to-back warranty, liability, and recall allocation terms for nominated sources.
6. Flow down change notification, approval, and audit obligations to the nominated supplier and the reseller.
7. Agree on forecast, attrition, buffer stock, and excess and obsolete rules.
8. Establish segregation, labeling, and inventory reconciliation procedures.
9. Obtain tax, customs, transfer pricing, and accounting review of the structure.
10. Protect ownership interests through the legal steps appropriate to the jurisdiction.
11. Configure systems for dual invoices, netting, and lot genealogy across both transactions.
12. Audit pass-through, diversion, inventory, and traceability, and track the KPIs.
13. Review the arrangement periodically against volume, risk, and cost changes.

**Key Points**

- Resale and buy sell structures let a buyer control price and source for sub tier components while a Tier 1 supplier integrates them.
- The arrangements differ mainly in title, financing, credit risk, liability, and invoice flow, so each should be defined by its mechanics rather than its label.
- Margin stacking, price leakage, and diversion are the main commercial risks, and fixed fees, pass-through clauses, and open-book audit rights address them.
- Back-to-back warranties, explicit liability for directed sources, and dual change notification keep accountability from falling into gaps between tiers.
- Excess and obsolete rules, segregation of owned stock, and reconciliation determine whether the structure works in practice.
- Tax, customs, legal, and accounting treatment vary by jurisdiction and facts, and each structure needs specialist review.

**Conclusion**

Resale and buy sell arrangements let a buyer exercise cascading control over components it does not purchase directly, by retaining price authority and source selection while delegating integration to a Tier 1 supplier. They work when title, payment, liability, change control, inventory, and audit terms are explicit, when handling compensation is fair and transparent, and when records link both commercial transactions and physical flows through lot-level traceability. Contract, tax, and accounting outcomes vary by industry and jurisdiction, so each structure should be validated with procurement, legal, finance, and tax specialists.

**Related Topics**

- Directed buy and customer-nominated source agreements
- Consignment, free-issue, and customer-furnished material controls
- Tripartite and quality agreements
- Sub tier approval and change notification rights
- Sub tier audit and assurance programs
- Flow-down clause drafting and verification
- Commodity indexation and raw material resale programs
- Excess and obsolete inventory liability allocation
- Authorized distribution channels and counterfeit prevention
- Supplier credit risk, supply chain finance, and payment terms
- Transfer pricing, customs, and bonded processing for supply chains
- Revenue recognition for principal and agent supply arrangements