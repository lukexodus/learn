## Consumer Packaged Goods


### Conceptual Foundations

Consumer Packaged Goods (CPG) ERP/MRP is shaped primarily by **high SKU proliferation and packaging variant complexity**, **trade promotion and retailer-driven demand volatility**, **omnichannel fulfillment requirements** (large-format retail, e-commerce direct-to-consumer, club/wholesale channels each with distinct requirements), and **retailer compliance/chargeback exposure** that ties operational execution directly to commercial financial risk. Where F&B and chemicals center on process/formula manufacturing characteristics, CPG spans both process manufacturing (personal care, household chemicals, packaged food) and discrete/light-assembly manufacturing, but its defining ERP challenge is less about the production process itself and more about **managing demand volatility and channel complexity downstream of production** — planning that must reconcile promotional demand spikes, retailer-specific packaging/labeling requirements, and multi-channel fulfillment against a shared production and inventory base.

### SKU Proliferation and Packaging Variant Management

CPG companies typically manage extensive SKU counts driven by multiple dimensions of variation layered on a smaller set of underlying formulas/base products:

- **Size variants**: The same base formula packaged in multiple sizes (travel, standard, value/bulk sizes)
- **Retailer-specific packaging**: Different retailers may require distinct packaging, labeling, or even minor formula variants (private-label formulations, retailer-exclusive pack configurations) for what is substantially the same underlying product
- **Promotional/seasonal packaging**: Limited-time packaging variants (holiday editions, promotional bundle packs) that exist for defined periods, requiring MRP/master data lifecycle management for time-bounded SKUs distinct from standard ongoing items
- **Multi-pack and bundle configurations**: Retail multi-packs or bundles assembled from standard base units, requiring a light-assembly BOM layer (bundling finished goods into a new sellable unit) even when the underlying product itself involves no further manufacturing transformation

```mermaid
flowchart TB
    BASE[Base Formula/Product] --> SIZE1[Size Variant - Travel]
    BASE --> SIZE2[Size Variant - Standard]
    BASE --> SIZE3[Size Variant - Value Pack]
    SIZE2 --> RETAIL1[Retailer A Packaging]
    SIZE2 --> RETAIL2[Retailer B Private Label]
    SIZE2 --> PROMO[Seasonal Promotional Pack]
    SIZE2 & SIZE2 --> BUNDLE[Retail Multi-Pack Bundle SKU]
```

This variant structure typically requires **configurable/template BOM management** — a shared base formula linked to multiple packaging-specific finished-good SKUs, so that a formula change propagates correctly across all its packaging variants without requiring independent maintenance of each variant's full BOM, and so that demand across variants can, where appropriate, be aggregated at the base-formula/component level for more accurate raw material and capacity planning than treating each SKU as fully independent.

### Trade Promotion and Demand Volatility

CPG demand is heavily shaped by retailer trade promotions (temporary price reductions, featured displays, promotional events), which create significant, often short-notice demand spikes that standard statistical demand forecasting handles poorly if promotional activity isn't explicitly modeled:

- **Promotional demand uplift modeling**: MRP/demand planning must incorporate promotional calendar data (planned promotion timing, discount depth, display type) as an explicit forecast input/uplift factor distinct from baseline demand, since a promotional period can multiply baseline demand by a significant factor for a short window — treating it as ordinary trend/seasonality would badly under- or over-forecast
- **Forward-buy and pipeline-fill effects**: Retailers often increase orders ahead of a promotion (building promotional display inventory) and may reduce orders immediately following (working down elevated inventory), creating a demand pattern that doesn't match actual sell-through timing — sophisticated demand planning distinguishes retailer **order** patterns from underlying **consumer takeaway** (point-of-sale) patterns to avoid bullwhip amplification through the supply chain
- **Cannibalization and halo effects across the portfolio**: A promoted SKU's demand spike may partly represent shifted demand from a related non-promoted SKU (cannibalization) or may lift adjacent product demand (halo effect) — mature demand planning models these portfolio-level interaction effects rather than forecasting each SKU in isolation

```mermaid
sequenceDiagram
    participant Retailer as Retailer
    participant Demand as Demand Planning
    participant MRP as MRP Engine
    participant Prod as Production
    Retailer->>Demand: Promotional Calendar (Discount, Display, Timing)
    Demand->>Demand: Apply Uplift Model to Baseline Forecast
    Demand->>MRP: Adjusted Demand Signal
    MRP->>Prod: Planned Orders Incorporating Promotional Build
    Retailer->>Demand: Actual POS Sell-Through Data (Post-Promotion)
    Demand->>Demand: Reconcile Forecast Accuracy, Refine Uplift Model
```

### Retailer Compliance and Chargeback Risk

CPG manufacturers selling through large retail channels typically face **retailer compliance programs** with contractually defined operational requirements (on-time delivery windows, case-pack/pallet configuration standards, EDI transaction requirements, labeling/barcode standards) backed by financial penalties (**chargebacks**) for non-compliance — creating a direct, quantifiable financial consequence tied to ERP-driven order fulfillment execution accuracy that is less pronounced in sectors with less concentrated, less operationally demanding retail customer bases.

- **On-time-in-full (OTIF) performance tracking**: Many large retailers measure and penalize suppliers against OTIF delivery performance thresholds, requiring the ERP's order promising, production scheduling, and logistics execution to be tightly coordinated to reliably hit narrow delivery windows
- **EDI transaction compliance**: Purchase orders, advance ship notices, and invoices are typically exchanged via standardized EDI transaction sets with retailer-specific implementation requirements — errors or non-compliance in EDI transaction handling can themselves trigger chargebacks independent of physical delivery performance
- **Case-pack and pallet configuration standards**: Retailers often specify required case-pack quantities and pallet configurations (items per case, cases per pallet, pallet stacking pattern) that must be reflected in the ERP's packaging/logistics unit-of-measure master data and enforced during order fulfillment and shipping documentation generation

### Omnichannel Fulfillment Complexity

Modern CPG operations typically fulfill demand across multiple distinct channels simultaneously, each with different order profiles and fulfillment requirements:

| Channel | Order Characteristics | Fulfillment Implications |
| --- | --- | --- |
| **Large-format retail** | High volume, full-pallet/truckload orders, strict compliance requirements | Bulk logistics, OTIF performance critical, EDI-heavy |
| **E-commerce/direct-to-consumer** | High order frequency, small quantities (often single units), rapid fulfillment expectations | Pick-pack-ship logistics distinct from bulk retail, often requiring different warehouse/fulfillment infrastructure or 3PL integration |
| **Club/wholesale** | Bulk pack sizes distinct from standard retail, membership-channel-specific packaging | Often requires club-specific SKUs/pack configurations separate from standard retail variants |
| **Food service/institutional** | Bulk institutional pack sizes, different ordering cadence | Distinct SKU set, often lower packaging/branding requirements than consumer retail |

This channel diversity means a single underlying product may require multiple distinct fulfillment paths and, frequently, multiple distinct SKU/packaging configurations, all planned against a shared production and raw-material base — requiring MRP to aggregate demand appropriately across channels at the component level while managing channel-specific finished-goods complexity, a planning challenge structurally similar to the automotive/aerospace variant configuration challenge but driven by channel/customer packaging requirements rather than product engineering options.

### Key Points

- SKU proliferation driven by size, retailer-specific packaging, and promotional variants requires configurable/template BOM management linking a shared base formula to many packaging-specific finished-good SKUs.
- Trade promotion demand planning must explicitly model promotional uplift, forward-buy/pipeline-fill distortion, and portfolio cannibalization/halo effects — standard statistical forecasting without promotional modeling systematically misforecasts CPG demand.
- Retailer compliance programs (OTIF performance, EDI transaction standards, case-pack/pallet configuration requirements) create direct financial chargeback exposure tied to ERP-driven fulfillment execution accuracy, elevating operational execution to a quantifiable commercial risk.
- Distinguishing retailer order patterns from underlying point-of-sale consumer takeaway data is essential to avoid bullwhip-effect demand amplification through the supply chain.
- Omnichannel fulfillment (large retail, e-commerce/DTC, club, food service) typically requires multiple distinct SKU/packaging configurations and fulfillment paths for a shared underlying product, planned against common production and raw-material capacity.
- CPG's defining planning challenge is generally downstream demand/channel complexity more than production process complexity itself, in contrast to sectors like pharma or chemicals where process/regulatory complexity in manufacturing itself is the primary driver.

### Sector-Specific Challenges

- **Promotional forecast accuracy**: Even sophisticated promotional uplift modeling carries meaningful forecast error, and the cost of both under-forecasting (stockouts during high-visibility promotional periods, damaging retailer relationships) and over-forecasting (excess inventory, potential markdown/write-off cost) creates persistent tension in balancing forecast conservatism against service-level risk.
- **Chargeback dispute management overhead**: [Inference] Given the financial materiality of retailer chargebacks, CPG organizations often require dedicated processes and data (delivery confirmation records, EDI transaction logs) to dispute chargebacks believed to be incorrectly assessed — a reactive administrative burden layered on top of the proactive compliance effort, whose scale varies by retailer relationship and order volume.
- **Private label and co-manufacturing complexity**: Many CPG manufacturers produce both branded and retailer-private-label versions of similar products, sometimes on shared production lines, requiring careful master data and scheduling separation to manage differing packaging, labeling, and potentially formula requirements without cross-contamination risk (both physical and commercial/confidentiality).
- **Channel conflict in inventory allocation**: When supply is constrained, allocating limited inventory or production capacity fairly and strategically across large-retail, e-commerce, and other channels — each with different margin profiles and strategic importance — requires allocation logic and governance beyond simple first-come-first-served order fulfillment, a commercial planning challenge intersecting with, but extending beyond, pure MRP/production planning.

### Related Topics

- Configurable/template BOM design for multi-variant packaging management
- Trade promotion demand planning and point-of-sale data integration
- OTIF (On-Time-In-Full) performance measurement and retailer EDI compliance
- Omnichannel fulfillment architecture for CPG distribution networks
- Private label and co-manufacturing production scheduling separation
- Demand-constrained inventory allocation across sales channels