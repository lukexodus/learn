## Brand Owner and Retailer Structures


### Definitions and Scope

A **brand owner** controls a brand's intellectual property (trademarks, designs, formulations, trade dress) and decides what products carry that brand. A **retailer** controls access to the consumer: stores, e-commerce sites, marketplaces, and the assortment and price decisions that go with them. In consumer goods, retail and apparel, one company can hold both roles (a vertically integrated specialty retailer) or the roles can sit in separate companies linked by wholesale, licensing, franchising or marketplace contracts.

The structure determines four things:

- **Who designs and specifies the product.**
- **Who takes legal title and physical custody at each stage.** Title and custody can change hands at the factory gate, the port, a distribution center, or the store shelf.
- **Who carries inventory, markdown and compliance risk.**
- **How far down the supplier tiers the company can see and exert influence.**

This reference covers the structural archetypes, the tiered supplier architecture beneath them, entity and contract structures, commercial flows, economics, planning mechanics, data identifiers and compliance allocation.

### Core Roles in the Network

| Role | Primary function | Typical assets | Typical decision rights |
| --- | --- | --- | --- |
| Brand owner | Owns brand IP, defines product, sets positioning and price architecture | Trademarks, design studios, product lifecycle data, sometimes factories | Product specification, brand standards, supplier approval |
| Retailer | Aggregates assortments, sells to consumers | Stores, e-commerce platform, distribution centers, customer data | Assortment, shelf space, retail price, promotions |
| Wholesaler / distributor | Buys from brands, resells to retailers or regions | Warehouses, credit lines, customer relationships | Regional allocation, pricing to trade |
| Licensee | Manufactures and sells a category under licensed brand rights | Category expertise, factories or sourcing network | Category design within brand guidelines |
| Franchisee | Operates branded stores or bottling or distribution under contract | Store leases, local operations | Local operations within franchise standards |
| Buying agent / sourcing company | Intermediates between buyers and factories | Factory networks, QC staff, consolidated logistics | Factory selection, production follow-up (as contracted) |
| Marketplace operator | Provides a platform where third-party sellers reach consumers | Platform, payments, optional fulfilment network | Listing rules, fees, buy-box logic |
| Tier 1 supplier | Produces finished goods (cut-and-sew factory, contract manufacturer, co-packer) | Production lines, labor, quality systems | Production scheduling, sub-tier purchasing (unless nominated) |

### Structural Archetypes

| Archetype | Design and IP | Manufacturing | Primary selling channel | Inventory risk | Illustrative examples |
| --- | --- | --- | --- | --- | --- |
| Vertically integrated specialty retailer | Retailer | Own plants plus close-by contract factories | Own stores and e-commerce | Retailer | Inditex (Zara), Fast Retailing (Uniqlo) |
| Asset-light brand owner (wholesale + direct-to-consumer) | Brand owner | Contract factories | Wholesale accounts and own DTC | Shared between brand and wholesale customer | Nike, Adidas, VF Corporation |
| Retailer private label / owned brand | Retailer | Contract factories | Retailer's own stores | Retailer | Kirkland Signature (Costco), Great Value (Walmart), Aldi owned brands |
| Licensing | Licensor sets brand rules; licensee designs within them | Licensee or licensee's factories | Licensee's channels | Licensee; licensor receives royalties and often minimum guarantees | Brand-management and licensing companies |
| Franchise / concession | Brand owner | Brand-approved suppliers or franchise manufacturers | Franchisee stores, shop-in-shop concessions | Franchisee (concession operators may share risk) | Beverage concentrate and bottler systems, some fashion franchise networks |
| Marketplace seller | Third-party seller | Third-party seller | Marketplace platform | Seller (platform-fulfilled models shift custody, not necessarily title) | Third-party sellers on large e-commerce marketplaces |
| CPG brand manufacturer | Brand owner | Own plants plus co-packers | Retailer distribution centers, direct store delivery, distributors | Mixed | Large multinational consumer packaged goods companies |

**Key Points**

- Archetypes are not exclusive. A single group commonly runs wholesale, DTC, private label and licensing at once, each with different inventory and compliance exposure.
- The same factory often serves several archetypes, such as a brand's wholesale line and a retailer's private label, which makes factory capacity and compliance a shared dependency.
- The structure sets the **importer of record**, the entity legally responsible for customs declarations and duty. This choice drives tax, liability and system design.

### Tiered Supplier Architecture

Supply networks in apparel, footwear, home goods and packaged consumer goods are usually described by tiers counted outward from the brand owner or retailer (Tier 0). Tier boundaries are conventions, not standards, and companies define them differently. A common apparel interpretation follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 580" width="900" height="580" role="img" aria-label="Tiered supply network of a brand owner and retailer">
<title>Tiered Supply Network: Brand Owner and Retailer (svg_diagram)</title>
<rect width="900" height="580" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Tiered Supply Network: Brand Owner and Retailer (svg_diagram)</text>
<text x="60" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Demand</text>
<text x="110" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Goods</text>
<line x1="60" y1="56" x2="60" y2="505" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="110" y1="505" x2="110" y2="56" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="190" y="55" width="460" height="44" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="420" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Consumers and end customers</text>
<text x="670" y="73" font-family="Arial, sans-serif" font-size="11" fill="#333333">POS data, online orders,</text>
<text x="670" y="87" font-family="Arial, sans-serif" font-size="11" fill="#333333">returns, reviews</text>
<rect x="190" y="121" width="460" height="44" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="420" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Channels: stores, e-commerce, marketplaces, wholesale</text>
<text x="670" y="139" font-family="Arial, sans-serif" font-size="11" fill="#333333">Sell-through, allocation,</text>
<text x="670" y="153" font-family="Arial, sans-serif" font-size="11" fill="#333333">replenishment, pricing</text>
<rect x="190" y="187" width="460" height="56" rx="6" fill="#fde68a" stroke="#334155" />
<text x="420" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier 0: Brand owner / retailer HQ</text>
<text x="420" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">design, IP, merchandising, sourcing, quality, compliance</text>
<text x="670" y="211" font-family="Arial, sans-serif" font-size="11" fill="#333333">Owns specs, brand standards</text>
<text x="670" y="225" font-family="Arial, sans-serif" font-size="11" fill="#333333">and accountability to regulators</text>
<rect x="190" y="265" width="460" height="44" rx="6" fill="#bbf7d0" stroke="#334155" />
<text x="420" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 1: finished-goods factories (CMT, FOB, ODM, co-packers)</text>
<text x="670" y="283" font-family="Arial, sans-serif" font-size="11" fill="#333333">Direct contract, audits,</text>
<text x="670" y="297" font-family="Arial, sans-serif" font-size="11" fill="#333333">vendor portal, scorecards</text>
<rect x="190" y="331" width="460" height="44" rx="6" fill="#a7f3d0" stroke="#334155" />
<text x="420" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 2: fabric mills, trims, components, packaging</text>
<text x="670" y="349" font-family="Arial, sans-serif" font-size="11" fill="#333333">Sometimes nominated or</text>
<text x="670" y="363" font-family="Arial, sans-serif" font-size="11" fill="#333333">mandated by the brand</text>
<rect x="190" y="397" width="460" height="44" rx="6" fill="#fbcfe8" stroke="#334155" />
<text x="420" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 3: yarn spinners, dye houses, chemical processors</text>
<text x="670" y="415" font-family="Arial, sans-serif" font-size="11" fill="#333333">Limited visibility,</text>
<text x="670" y="429" font-family="Arial, sans-serif" font-size="11" fill="#333333">chemical management focus</text>
<rect x="190" y="463" width="460" height="44" rx="6" fill="#fed7aa" stroke="#334155" />
<text x="420" y="490" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 4: raw materials (cotton, wool, rubber, leather, crops)</text>
<text x="670" y="481" font-family="Arial, sans-serif" font-size="11" fill="#333333">Traceability, land use,</text>
<text x="670" y="495" font-family="Arial, sans-serif" font-size="11" fill="#333333">forced-labor risk screening</text>
<line x1="420" y1="99" x2="420" y2="121" stroke="#94a3b8" stroke-width="1.5" />
<line x1="420" y1="165" x2="420" y2="187" stroke="#94a3b8" stroke-width="1.5" />
<line x1="420" y1="243" x2="420" y2="265" stroke="#94a3b8" stroke-width="1.5" />
<line x1="420" y1="309" x2="420" y2="331" stroke="#94a3b8" stroke-width="1.5" />
<line x1="420" y1="375" x2="420" y2="397" stroke="#94a3b8" stroke-width="1.5" />
<line x1="420" y1="441" x2="420" y2="463" stroke="#94a3b8" stroke-width="1.5" />
<text x="60" y="538" font-family="Arial, sans-serif" font-size="11" fill="#333333">Left arrow: demand signals, purchase orders, specifications, compliance requirements.</text>
<text x="60" y="556" font-family="Arial, sans-serif" font-size="11" fill="#333333">Right arrow: materials, finished goods, shipment and traceability data.</text>
</svg>

**Terminology by sector**

- **Apparel and footwear:** Tier 1 is the cut-make-trim (CMT) or full-package factory. Tier 2 covers fabric mills and trim suppliers. Tier 3 covers spinning, dyeing and chemical inputs. Tier 4 covers fibre and raw material production.
- **Packaged consumer goods:** Tier 1 may be the brand's own plant or a co-packer. Tier 2 supplies ingredients and primary packaging. Tier 3 supplies ingredient processors. Tier 4 covers agricultural or commodity origin.
- **Electronics and hard goods:** Tier 1 is an assembly contract manufacturer, Tier 2 supplies components, and Tier 3 and below cover materials and sub-components.

**Key Points**

- A supplier can appear at more than one tier at once, for example a vertically integrated mill-and-garment group, so tier is better modeled as a property of a relationship than of a company.
- Contractual and audit reach usually weakens below Tier 1. Most brand-owner programs control Tier 1 directly and influence deeper tiers through nominated suppliers, mandatory disclosure and chemical or material standards.

### Corporate and Legal Entity Structures

Large brand owners and retailers rarely run as a single legal entity. Typical building blocks follow; the exact design depends on tax, customs and liability planning, and professional advice is required for any real structure.

```mermaid
flowchart TD
    HC["Ultimate parent / holding company"]
    IP["IP holding entity: trademarks, designs, formulations"]
    SRC["Sourcing and trading entity: principal buyer from factories"]
    RD["Regional distribution entities: limited-risk distributors"]
    RET["Retail operating companies: stores and e-commerce"]
    LIC["Licensees and franchisees: third parties"]
    WS["Wholesale accounts: third-party retailers"]
    F["Tier 1 factories: third parties"]
    HC --> IP
    HC --> SRC
    HC --> RD
    HC --> RET
    IP -->|"royalties"| HC
    IP -->|"licence"| LIC
    F -->|"goods and invoices"| SRC
    SRC -->|"resale of goods"| RD
    SRC -->|"resale of goods"| RET
    RD -->|"wholesale supply"| WS
    RD -->|"supply to franchise stores"| LIC
```

**Common entity roles**

- **IP holding entity:** owns trademarks and design rights and licenses them to operating entities for royalties.
- **Sourcing / trading entity:** buys from factories as principal and resells to group distributors and retailers. It often sits in a sourcing hub to be near factories.
- **Sourcing office (service entity):** employs merchandisers, quality staff and compliance auditors who act on behalf of the buyer and are paid a service fee rather than owning goods.
- **Limited-risk distributor:** a regional entity that buys and resells under group transfer-pricing rules with a defined, stable margin.
- **Retail operating company:** employs store staff, leases property and holds store inventory.

**Behavior and legal treatment of these structures vary by jurisdiction. This is general reference material, not tax or legal advice.**

### Commercial Models and Flow of Title, Risk and Cash

Three flows move in parallel through any structure: the physical flow of goods, the information flow of orders, forecasts and status, and the financial flow of invoices, payments and royalties. The commercial model decides where title and risk transfer.

| Model | Description | Where title and risk typically transfer | Who holds the stock |
| --- | --- | --- | --- |
| Wholesale (buy-sell) | Retailer buys goods outright from the brand | Per Incoterms or contract: factory, port, or retailer DC | Retailer after transfer |
| Consignment | Brand places goods at the retailer but keeps title until sale | At point of sale | Brand owner (financially), retailer (physically) |
| Concession / shop-in-shop | Brand staffs and merchandises a space inside a retailer's store, with the retailer taking a commission | At point of sale, with the brand often retaining title and employing staff | Brand owner |
| Drop-ship | Retailer sells, supplier ships directly to the consumer | Typically at consumer delivery, or supplier-to-retailer then to consumer | Supplier |
| Vendor-managed inventory (VMI) | Supplier monitors retailer stock and decides replenishment | Per contract, often on receipt | Varies |
| Direct store delivery (DSD) | Supplier delivers directly to stores, bypassing retailer DCs | On delivery | Retailer after delivery |
| Private label | Retailer commissions goods under its own brand | Per purchase terms, often at the factory (FOB) or at the port | Retailer |

**Incoterms 2020 usage in supply contracts (reference)**

- **EXW (Ex Works):** buyer collects at the seller's premises and bears nearly all risk and cost from there.
- **FCA (Free Carrier):** seller hands goods to the buyer's carrier at a named place. It is often preferred for containerised cargo because the handover typically occurs before loading on a vessel.
- **FOB (Free On Board):** seller delivers goods on board a vessel at the named port of shipment. It is meant for non-containerised sea freight, but "FOB" is used loosely in apparel to describe a full-package purchase where the factory sources materials and the buyer pays for finished goods at the port.
- **CIF / CIP:** seller arranges and pays main carriage and minimum insurance.
- **DAP / DDP:** seller delivers to a named destination; under DDP the seller also handles import clearance and duty.

### End-to-End Order Lifecycle

```mermaid
sequenceDiagram
    autonumber
    participant MER as Merchandising
    participant BRD as Brand owner sourcing
    participant FAC as Tier 1 factory
    participant FWD as Freight forwarder
    participant DC as Distribution center
    participant STR as Store or e-commerce
    MER->>BRD: Buy plan and style list
    BRD->>FAC: Purchase order (EDI 850) with tech pack and BOM
    FAC-->>BRD: Purchase order acknowledgment (EDI 855)
    FAC->>FAC: Tier 2 material purchasing, production, inline QC
    BRD->>FAC: Final inspection and shipment release
    FAC->>FWD: Cargo handover under agreed Incoterm
    FWD->>DC: Main carriage, customs clearance, ASN (EDI 856)
    DC->>STR: Allocation and replenishment
    STR-->>MER: Sell-through, returns and stock data
```

**Typical stages and control points**

1. **Line planning and buy plan:** merchandising sets assortment, quantities by channel and target margin.
2. **Product development:** designers produce a technical package (tech pack) containing measurements, construction details, bill of materials (BOM), artwork and packaging requirements. Samples are approved in sequence (for example fit, pre-production and top-of-production).
3. **Costing and supplier selection:** target costs are negotiated against a costed BOM, labor minutes and overheads.
4. **Purchase order and production calendar:** a time-and-action (T&A) calendar tracks material booking, approvals, production start, inspection and ship dates.
5. **Production and inspection:** inline and final inspections typically use acceptance quality limit (AQL) sampling plans such as those in ISO 2859-1 [Inference: AQL levels such as 2.5 for major defects are common in apparel, but each buyer sets its own].
6. **Logistics and customs:** consolidation, ocean or air freight, customs entry and duty payment.
7. **DC receipt, allocation and replenishment:** goods are received against an advance ship notice (ASN), then allocated to stores or e-commerce fulfilment.
8. **Sell-through and feedback:** point-of-sale data drives reorders, markdowns and the next season's plan.

### Sourcing Models

| Model | Who sources materials | Who bears material risk | Typical use |
| --- | --- | --- | --- |
| CMT (cut-make-trim) | Buyer supplies fabric and trims | Buyer | Buyer wants full control of materials, or has volume leverage over mills |
| FOB / full-package | Factory sources materials and delivers finished goods | Factory until handover | Most apparel and footwear programs |
| ODM (original design manufacturer) | Factory designs and sources, buyer selects from catalogs and customizes | Factory | Private label and fast-moving categories |
| OEM (original equipment manufacturer) | Factory builds to the buyer's design | Factory (production), buyer (design) | Brand-designed products, hard goods, electronics |
| Co-packing / contract manufacturing | Brand supplies formulas and specifications, co-packer may buy ingredients | Contract-defined | Food, beverage, beauty, household |
| Nominated supplier | Buyer designates Tier 2 or 3 suppliers that Tier 1 must use | Shared by contract | Performance fabrics, branded ingredients, chemical compliance |
| Agent-managed | Buying agent selects and manages factories | Contract-defined | Retailers with broad assortments and many small factories |

**Key Points**

- Nominating a Tier 2 supplier improves visibility and quality control but shifts commercial and delay risk onto the brand, because the factory can attribute late deliveries to the nominated source.
- Direct sourcing from factories removes agent commission but requires the buyer to staff merchandising, quality and compliance teams.

### Margin and Landed Cost Economics

**Landed cost** is the full cost of getting a unit to the buyer's receiving dock:

$$LC = FOB + F + D + H$$

where $FOB$ is the factory price at handover, $F$ is freight and insurance, $D$ is customs duty (customs value multiplied by the duty rate, plus any applicable taxes), and $H$ is inbound handling and other charges.

**Gross margin percentage:**

$$GM = \frac{P - LC}{P}$$

where $P$ is the selling price at that level of the chain.

**Initial markup (IMU) at a retailer:**

$$IMU = \frac{R - C}{R}$$

where $R$ is retail price and $C$ is the retailer's cost.

**Example**

A garment is bought at an FOB price of $10.00. Freight and insurance are $0.80, the duty rate is an illustrative 16.5% of FOB value, and inbound handling is $0.35. The brand sells it wholesale at $25.00, and the retailer prices it at $50.00. In a second scenario the retailer commissions the same garment as private label and sells at $30.00.

```python
fob = 10.00
freight = 0.80
duty_rate = 0.165          # illustrative rate, actual duty depends on classification and origin
handling = 0.35

duty = fob * duty_rate
landed = fob + freight + duty + handling

wholesale_price = 25.00
retail_price_branded = 50.00
retail_price_private_label = 30.00

brand_gm = (wholesale_price - landed) / wholesale_price
retailer_imu_branded = (retail_price_branded - wholesale_price) / retail_price_branded
private_label_gm = (retail_price_private_label - landed) / retail_price_private_label
dtc_gm_before_costs = (retail_price_branded - landed) / retail_price_branded

print(f"Duty: ${duty:.2f}")
print(f"Landed cost: ${landed:.2f}")
print(f"Brand gross margin (wholesale): {brand_gm:.1%}")
print(f"Retailer IMU (branded, 2x wholesale): {retailer_imu_branded:.1%}")
print(f"Private label gross margin: {private_label_gm:.1%}")
print(f"DTC gross margin before fulfilment and marketing: {dtc_gm_before_costs:.1%}")
```

**Output**

```plaintext
Duty: $1.65
Landed cost: $12.80
Brand gross margin (wholesale): 48.8%
Retailer IMU (branded, 2x wholesale): 50.0%
Private label gross margin: 57.3%
DTC gross margin before fulfilment and marketing: 74.4%
```

**Interpretation**

- The private label structure earns a higher gross margin per unit than the wholesale arrangement for the retailer, but the retailer takes on design, quality, compliance and inventory risk.
- The DTC margin looks high but excludes fulfilment, returns, payment fees, customer acquisition and store operating costs, so it is not directly comparable.
- Doubling the wholesale price to get the retail price is called **keystone pricing**. It is a convention, not a rule, and actual markups vary by category and market.

### Planning and Inventory Mechanics

**Open-to-buy (OTB)** is the retailer's remaining purchasing budget for a period, usually expressed at retail value:

$$OTB = S_p + MD_p + EOM_p - BOM_a - OO$$

where $S_p$ is planned sales, $MD_p$ is planned markdowns, $EOM_p$ is planned end-of-month stock, $BOM_a$ is actual beginning-of-month stock and $OO$ is merchandise already on order.

**Example:** planned sales $100,000, planned markdowns $10,000, planned end-of-month stock $150,000, beginning-of-month stock $120,000 and on-order $20,000 give $OTB = 100000 + 10000 + 150000 - 120000 - 20000 = 120000$, so $120,000 at retail remains available to buy.

**Safety stock** under variable demand and variable lead time:

$$SS = z\sqrt{L\sigma_d^2 + d^2\sigma_L^2}$$

where $z$ is the service-level factor, $L$ is mean lead time, $\sigma_d$ is the standard deviation of demand per period, $d$ is mean demand per period and $\sigma_L$ is the standard deviation of lead time.

**Example:** with $z = 1.65$ (about 95% cycle service level), $d = 200$ units per week, $\sigma_d = 50$, $L = 8$ weeks and $\sigma_L = 1$ week, $SS = 1.65\sqrt{8 \cdot 2500 + 40000 \cdot 1} = 1.65\sqrt{60000} \approx 404$ units.

**Bullwhip effect:** order variability amplifies as it moves upstream from retailer to brand to factory to material supplier. For an order-up-to policy with a moving-average forecast over $p$ periods and lead time $L$, a published lower bound on the variance ratio is:

$$\frac{\mathrm{Var}(Q)}{\mathrm{Var}(D)} \geq 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $L = 4$ and $p = 4$ the bound equals $1 + 2 + 2 = 5$. This holds under the model's assumptions (independent demand, a specific forecasting method); real networks differ.

**Sell-through and productivity metrics**

$$ST = \frac{U_s}{U_s + U_e}$$

where $U_s$ is units sold in the period and $U_e$ is ending on-hand units.

$$GMROI = \frac{\text{gross margin}}{\text{average inventory at cost}}$$

**Planning timelines.** Seasonal categories such as apparel and footwear commonly plan 6 to 12 months ahead and may need 90 to 180 days or more of lead time from order to store. Replenishment categories such as packaged goods plan in weeks. [Inference: these ranges are indicative; actual lead times depend on category, origin and mode.]

### Data, Identifiers and Systems Landscape

**GS1 identifiers**

| Identifier | Identifies | Typical use |
| --- | --- | --- |
| GTIN | A trade item (a style-color-size SKU at point of sale) | Barcodes, product catalogs, EDI |
| GLN | A legal entity or physical location | Ship-from, ship-to, supplier and store identification |
| SSCC | A logistic unit (carton, pallet) | Carton labels, ASN to receiving reconciliation |
| GDSN | Network for synchronizing product master data | Sharing item attributes between brand and retailer |
| EPCIS | Event data standard for "what, where, when, why" of item movement | Traceability events across partners |

**Common EDI transactions (ANSI X12 / EDIFACT equivalent)**

| Business document | X12 | EDIFACT |
| --- | --- | --- |
| Purchase order | 850 | ORDERS |
| Purchase order acknowledgment | 855 | ORDRSP |
| Purchase order change | 860 | ORDCHG |
| Advance ship notice | 856 | DESADV |
| Invoice | 810 | INVOIC |
| Inventory advice | 846 | INVRPT |
| Product activity (sales and stock) | 852 | SLSRPT |
| Functional acknowledgment | 997 | CONTRL |

**Typical system landscape**

| System | Primary role | Key data objects |
| --- | --- | --- |
| PLM (product lifecycle management) | Design, specification, BOM, sample approvals | Styles, tech packs, BOMs, colorways, sample status |
| ERP | Purchasing, finance, inventory valuation | POs, vendor master, costing, invoices |
| Merchandise financial planning / OTB | Assortment and budget planning | Plans by department, class, channel and season |
| Supplier portal / SRM | Onboarding, compliance documents, scorecards | Audits, certificates, corrective actions |
| TMS / forwarder platforms | Booking, tracking, customs | Shipments, containers, milestones |
| WMS | DC receiving, putaway, pick and pack | ASNs, license plates, stock locations |
| OMS | Orders across channels, inventory availability, fulfilment routing | Customer orders, allocation, returns |
| POS / e-commerce platform | Consumer transactions | Sales, returns, loyalty |

**Product hierarchy** differs by owner. Brand owners usually model style, color and size (style-color-size). Retailers add a merchandise hierarchy such as department, class and subclass, and map brand styles into it. Reconciling these hierarchies is a standard data-integration task.

### Multi-Tier Visibility and Traceability

Tier 1 relationships are usually known from purchase orders. Tier 2 and below often have to be collected from suppliers, inferred from material declarations, or discovered through audits. A relational model for supplier relationships helps compute tier depth and exposure.

```sql
CREATE TABLE facility (
  facility_id   BIGINT PRIMARY KEY,
  legal_name    TEXT NOT NULL,
  country_code  CHAR(2) NOT NULL,
  process_type  TEXT NOT NULL   -- e.g. BRAND, CUT_SEW, FABRIC_MILL, SPINNING, FARM
);

CREATE TABLE supply_link (
  buyer_id      BIGINT NOT NULL REFERENCES facility(facility_id),
  supplier_id   BIGINT NOT NULL REFERENCES facility(facility_id),
  material_cat  TEXT NOT NULL,
  is_declared   BOOLEAN NOT NULL DEFAULT FALSE,  -- disclosed by supplier vs inferred
  PRIMARY KEY (buyer_id, supplier_id, material_cat)
);

-- Count facilities by minimum tier depth from a given brand (PostgreSQL syntax)
WITH RECURSIVE chain AS (
  SELECT sl.supplier_id, 1 AS tier, ARRAY[sl.buyer_id, sl.supplier_id] AS path
  FROM supply_link sl
  WHERE sl.buyer_id = :brand_id
  UNION ALL
  SELECT sl.supplier_id, c.tier + 1, c.path || sl.supplier_id
  FROM supply_link sl
  JOIN chain c ON sl.buyer_id = c.supplier_id
  WHERE NOT sl.supplier_id = ANY(c.path)   -- cycle guard
    AND c.tier < 6
), min_tier AS (
  SELECT supplier_id, MIN(tier) AS tier FROM chain GROUP BY supplier_id
)
SELECT m.tier, f.process_type, COUNT(*) AS facilities
FROM min_tier m
JOIN facility f ON f.facility_id = m.supplier_id
GROUP BY m.tier, f.process_type
ORDER BY m.tier, f.process_type;
```

Recursive query syntax and array functions vary across database engines.

**Visibility practices**

- **Factory disclosure lists:** many large apparel and footwear brands publish Tier 1 factory lists, and shared platforms such as Open Supply Hub aggregate them.
- **Supplier-declared sub-tiers:** Tier 1 suppliers report their fabric mills and yarn sources against each PO, with the `is_declared` flag recording evidence quality.
- **Material-level traceability:** certificates (for example organic or recycled content) and transaction certificates follow material lots, and isotopic or DNA testing can verify cotton origin in high-risk cases.
- **Unauthorized subcontracting controls:** audits check whether production moved to unapproved facilities, a known failure mode when factories overflow capacity.

### Compliance and Accountability Allocation

Legal responsibility can rest with several parties at once, such as manufacturer, importer, distributor and retailer. The table shows the party that typically carries primary operational accountability.

| Topic | Brand-led wholesale | Retailer private label | Marketplace seller |
| --- | --- | --- | --- |
| Product safety and testing | Brand owner | Retailer (as brand owner and often importer) | Seller, with platform policy enforcement |
| Labelling (fibre content, care, origin) | Brand owner | Retailer | Seller |
| Importer of record | Brand entity or wholesale customer, per Incoterm | Retailer entity | Seller or fulfilment partner |
| Social and environmental audits | Brand owner for its supplier base | Retailer, often through agent or shared audits | Seller, platform may require attestations |
| Restricted substances (RSL/MRSL) | Brand owner defines, factories and chemical suppliers comply | Retailer defines | Seller |
| Recalls | Brand owner leads, retailer executes at shelf | Retailer leads | Seller, platform assists |

**Regulatory themes relevant to these structures** (details and dates change, so verify current status):

- **Product safety and chemicals:** EU REACH and the EU General Product Safety Regulation, the US Consumer Product Safety Improvement Act for children's products, and California Proposition 65 warnings.
- **Textile labelling and care:** EU Textile Labelling Regulation, US Textile Fiber Products Identification Act and the FTC Care Labeling Rule.
- **Forced labor import controls:** the US Uyghur Forced Labor Prevention Act creates a rebuttable presumption against goods linked to specified regions, which pushes brands to trace inputs deep into Tier 3 and Tier 4. The EU Forced Labour Regulation adopted in 2024 introduces a prohibition on such goods, with application scheduled for late 2027 [Unverified: confirm the current application date].
- **Corporate due diligence:** the EU Corporate Sustainability Due Diligence Directive and national laws such as Germany's Supply Chain Due Diligence Act require risk analysis across value chains. [Unverified: the EU directive's scope and timeline have been subject to legislative amendment, so check the latest text.]
- **Product transparency and circularity:** the EU Ecodesign for Sustainable Products Regulation establishes a framework for digital product passports, with product-group rules, including for textiles, being phased in. [Unverified: product-specific timelines.]

### Channel Conflict and Governance

**Common friction points**

- **Price conflict:** brand DTC prices versus wholesale customers' retail prices. Brands may publish minimum advertised price (MAP) policies, whose legality varies by jurisdiction.
- **Allocation conflict:** scarce products split between DTC and wholesale accounts, and between key retailers.
- **Private label versus brand:** retailers that stock a brand and also sell a competing private label control shelf placement and may use brand sales data to guide private-label development.
- **Markdown responsibility:** disputes over who funds end-of-season price cuts, settled through markdown allowances, return-to-vendor rights or margin guarantees.
- **Vendor compliance chargebacks:** retailers fine suppliers for late, short or mislabeled shipments, and typical rules cover ASN accuracy, carton labels, routing and on-time in-full (OTIF) performance.

**Governance instruments**

- **Master supply agreement:** pricing, payment terms, Incoterms, quality standards, liability, intellectual property and termination.
- **Quality assurance agreement:** inspection standards, defect classification, corrective action and recall cooperation.
- **Supplier code of conduct:** labor, health and safety, environmental and anti-corruption requirements, usually with audit and subcontracting clauses.
- **Retailer vendor manual / routing guide:** operational requirements for EDI, labeling, packaging, appointments and chargebacks.
- **Licensing agreement:** territory, product categories, royalty rate, minimum guarantee, approval rights and quality control.

**Key performance indicators**

| KPI | What it shows |
| --- | --- |
| OTIF / fill rate | Supplier reliability against order dates and quantities |
| Sell-through rate | Product and assortment productivity |
| Weeks of supply | Inventory coverage relative to demand |
| GMROI | Margin return on inventory investment |
| Landed cost variance | Gap between planned and actual cost to the dock |
| Inspection pass rate / defect rate | Quality at Tier 1 |
| Share of volume with mapped Tier 2 and Tier 3 | Depth of supply chain visibility |
| Corrective action closure time | Effectiveness of compliance programs |

### Design Decision Framework

| Question | Leans toward | Trade-off |
| --- | --- | --- |
| Is speed to market the main differentiator? | Vertical integration or near-shore sourcing | Higher capital intensity and fixed cost |
| Is brand equity more valuable than manufacturing scale? | Asset-light brand owner with contract factories | Dependence on supplier performance and compliance |
| Is the retailer large enough to command its own design and sourcing? | Private label | Inventory, quality and liability risk move to the retailer |
| Does the brand lack local market capability? | Licensing, franchising or distributor | Less control over presentation and data |
| Is control over customer data critical? | DTC and owned retail | Fulfilment, returns and acquisition costs |
| Are deep-tier risks (forced labor, chemicals, deforestation) material? | Nominated suppliers, mandatory sub-tier disclosure, traceability tooling | Higher administrative cost and supplier friction |

### Common Failure Modes

- **Blind sub-tier dependency:** a Tier 1 factory outsources a process to an unapproved subcontractor, creating hidden compliance or quality exposure.
- **Master data mismatch:** brand style hierarchy and retailer merchandise hierarchy do not reconcile, causing wrong allocations and reporting gaps.
- **Single-factory concentration:** one factory or region supplies a large share of volume for several brands and retailers, so a disruption propagates widely.
- **Misaligned incentives:** buyers push lower prices and shorter lead times while the code of conduct requires fair wages and reasonable hours.
- **Bullwhip amplification:** retailer reorder swings become larger at the brand and factory, leading to overtime, excess material or stock-outs.
- **Unclear importer of record:** missing or wrong customs responsibility causes duty disputes and shipment holds.
- **Chargeback leakage:** unmanaged retailer penalties erode margin and are rarely traced back to root causes.
- **Label and data errors:** mismatched GTINs, SSCCs or ASNs cause receiving delays.

### Implementation Checklist

1. Map the commercial model for each product line (wholesale, DTC, private label, licensing) and record where title, risk and importer-of-record responsibility sit.
2. Define the tier taxonomy used internally and the evidence standard for each tier (contractual, declared, audited).
3. Establish the legal entity design with finance and legal teams, including IP ownership, sourcing, distribution and retail entities.
4. Build supplier onboarding: legal identity (GLN), capability review, compliance documents, code-of-conduct acceptance and audit schedule.
5. Standardize product and partner identifiers (GTIN, GLN, SSCC) and agree EDI documents with each trading partner.
6. Implement a PLM-to-ERP-to-WMS data chain with a single source of truth for style, BOM, cost and compliance attributes.
7. Set planning cadences: seasonal buy plan, OTB reviews, in-season replenishment and end-of-season markdown decisions.
8. Create a sub-tier disclosure process and load the results into a supplier relationship graph.
9. Define KPIs, review cycles and corrective-action escalation paths with named owners.
10. Test disruption scenarios (factory closure, port delay, regulatory import ban) against the mapped network.

**Key Points**

- Brand owner and retailer structures decide where design authority, inventory risk, legal accountability and data ownership sit, and the supplier tiers beneath them inherit those decisions.
- Tier 1 is contractually controlled, while deeper tiers require disclosure, nomination and traceability mechanisms.
- Landed cost, margin structure and planning mechanics differ sharply across wholesale, private label and DTC, so cross-structure comparisons need consistent cost bases.
- Shared standards (GS1 identifiers, EDI documents, compliance frameworks) reduce friction between brand owners, retailers and suppliers.

**Conclusion**

A brand owner and retailer structure is a bundle of design rights, commercial terms, legal entities and data flows that sits on top of a multi-tier supplier network. Choosing and operating the structure deliberately, with clear title and risk transfer, aligned incentives, shared identifiers and sub-tier visibility, lets a company balance speed, margin, control and compliance.

**Related Topics**

- Private label development and retailer-owned sourcing organizations
- Licensing and royalty accounting models
- Vendor compliance programs, routing guides and chargeback management
- Multi-tier supplier mapping and traceability platforms
- Customs, Incoterms and importer-of-record planning
- Digital product passports and EPCIS event data
- Omnichannel inventory and order management architecture
- Assortment, allocation and open-to-buy planning systems
- Sustainable sourcing standards and chemical management programs
- Nearshoring, dual sourcing and supply chain resilience design