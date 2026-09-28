## Energy, Oil, and Gas


### Conceptual Foundations

Energy, Oil, and Gas ERP/MRP spans a distinctive value chain segmentation — **upstream** (exploration and extraction), **midstream** (transportation, storage), and **downstream** (refining, distribution) — each with materially different planning characteristics, unified by **continuous process production at industrial scale**, **complex, multi-jurisdictional regulatory and royalty obligations**, **joint venture and partner accounting structures** distinctive to the industry, and **commodity price exposure** integrated deeply into operational decision-making, similar in principle to the metals/mining pattern but with its own segment-specific structures. This sector shares meaningful structural overlap with the metals/mining and chemicals/process industries sectors discussed elsewhere — continuous process production, commodity pricing, capital-intensive long-horizon assets — but introduces distinctive requirements around joint venture accounting and multi-segment value chain integration.

### Upstream, Midstream, Downstream Segmentation

```mermaid
flowchart LR
    subgraph Upstream["Upstream"]
        EXPLORE[Exploration] --> EXTRACT[Extraction/Production]
    end
    subgraph Midstream["Midstream"]
        GATHER[Gathering] --> TRANSPORT[Pipeline/Transport]
        TRANSPORT --> STORE[Storage]
    end
    subgraph Downstream["Downstream"]
        REFINE[Refining] --> DIST[Distribution]
        DIST --> RETAIL[Retail/End Customer]
    end
    EXTRACT --> GATHER
    STORE --> REFINE
```

Each segment requires materially different ERP/MRP treatment:

- **Upstream**: Shares substantial planning similarity with the mining sector — extraction planning against reserve estimates, well/field production forecasting, and joint venture partner accounting (see below) are the dominant planning concerns, with relatively little conventional "manufacturing" MRP logic
- **Midstream**: Primarily asset-utilization and capacity/scheduling planning for pipeline, storage, and transport infrastructure — closer to a capacity/logistics scheduling problem (analogous in some respects to distribution network planning) than to material requirements planning, since midstream typically doesn't transform the product, only moves and stores it
- **Downstream**: Refining is a continuous process manufacturing operation sharing substantial structural similarity with the chemicals/process industries sector — continuous flow production, complex multi-stage separation processes, co-product/by-product economics (a barrel of crude yields multiple simultaneous refined products), and campaign-style scheduling for product-mix changes

### Joint Venture and Partner Accounting

A structurally distinctive characteristic of the oil and gas industry, particularly upstream, is that assets (wells, fields, production facilities) are frequently owned and operated under **joint venture** arrangements among multiple partner companies, each holding a defined percentage **working interest** — requiring ERP financial and operational data structures capable of allocating costs, revenue, and production volumes across partners according to their ownership percentages, and often requiring one partner to act as **operator** managing day-to-day activity on behalf of all partners.

- **Joint Interest Billing (JIB)**: The operator incurs costs on behalf of the joint venture and must bill non-operating partners for their proportional share — requiring the ERP to track costs at the joint venture/well level, calculate each partner's share according to the governing joint operating agreement, and generate partner billing documentation, a cost-allocation and billing discipline with limited direct parallel in wholly-owned single-entity manufacturing operations
- **Authorization for Expenditure (AFE) and partner approval workflows**: Significant capital expenditures on a joint venture asset typically require partner approval via a formal AFE process before the operator commits funds, requiring workflow and approval tracking integrated with the ERP's capital project/procurement processes, with partner-specific approval status tracked against the AFE
- **Production and revenue allocation by working interest**: Produced volumes and resulting revenue must be allocated across partners according to their working interest percentages (and, in some structures, further complicated by **net revenue interest**, which accounts for royalty obligations reducing the working-interest partners' effective share) — requiring the ERP's production accounting module to maintain accurate, auditable interest allocation calculations at the well/field level

```mermaid
flowchart TB
    WELL[Well/Field - Joint Venture Asset] --> COST[Operating Costs Incurred by Operator]
    WELL --> PROD[Production Volume]
    COST --> JIB[Joint Interest Billing - Allocated by Working Interest %]
    PROD --> REVALLOC[Revenue Allocation by Net Revenue Interest]
    JIB --> PARTNER1[Partner A - 40% WI]
    JIB --> PARTNER2[Partner B - 35% WI]
    JIB --> PARTNER3[Partner C - Operator - 25% WI]
    REVALLOC --> PARTNER1 & PARTNER2 & PARTNER3
```

### Royalty and Severance Tax Obligations

Oil and gas production is typically subject to **royalty** payments (to mineral rights owners, government, or landowners, depending on jurisdiction and lease structure) and **severance taxes** (production-based taxes levied by many jurisdictions on extracted resources) calculated based on produced volume and, often, realized sale price — requiring the ERP's production accounting to calculate and track these obligations accurately at a granular, auditable level:

- **Royalty calculation complexity**: Royalty rates and calculation methods can vary by specific lease agreement, jurisdiction, and sometimes by production volume tier (sliding-scale royalty structures), requiring master data and calculation logic capable of applying lease-specific royalty terms rather than a single uniform rate across all production
- **Severance tax jurisdiction variation**: Given multi-jurisdictional operations, severance tax rates and calculation rules vary by the specific jurisdiction where production occurs, requiring the ERP's tax calculation logic to apply jurisdiction-specific rules accurately, connecting to broader multi-jurisdictional regulatory compliance requirements common to natural resource extraction generally

### Refining and Downstream Process Planning

Downstream refining operations, while structurally similar to general chemical process manufacturing (continuous process, co-product economics), carry industry-specific planning characteristics:

- **Crude slate optimization**: Refineries process varying blends ("slates") of different crude oil types, each with different yield characteristics (the relative proportion of gasoline, diesel, jet fuel, and other products obtainable from a given crude type) — requiring optimization logic (often linear programming-based, similar in spirit to the chemical industry's co-product optimization but at the scale and complexity typical of major refinery operations) to determine the most economically advantageous crude slate and processing configuration given current crude availability, cost, and product price signals
- **Refinery yield and product mix planning**: Given a selected crude slate and processing unit configuration, the refinery's product mix (relative output of different refined products) is significantly determined by process configuration decisions, requiring production planning to model this yield relationship rather than treating output product mix as an independently adjustable planning variable, similar in structure to but more complex than the co-product allocation patterns discussed in chemicals and metals/mining
- **Product specification and blending**: Many refined products (different gasoline grades, for example) are produced through final blending of intermediate refinery streams to meet defined product specifications, requiring blending optimization logic conceptually similar to the mining sector's grade-blending pattern but applied to liquid fuel product specifications rather than ore grade

### Key Points

- The upstream/midstream/downstream segmentation requires materially different planning approaches within a single integrated energy company — extraction/reserve planning, asset-utilization/logistics scheduling, and continuous process refining respectively — rather than a single unified planning methodology across the value chain.
- Joint venture structures, common particularly in upstream operations, require Joint Interest Billing, Authorization for Expenditure partner-approval workflows, and working-interest/net-revenue-interest allocation capability largely unique to this sector among those discussed in this chapter.
- Royalty and severance tax obligations, calculated at a granular, often lease-specific and jurisdiction-specific level, require specialized production accounting calculation logic beyond standard tax/cost accounting configuration.
- Downstream refining shares core structural similarity with general chemical process manufacturing (continuous process, co-product economics) while introducing industry-specific crude slate optimization and product blending planning.
- Crude slate optimization and refinery yield planning require linear-programming-style optimization capability to determine economically optimal processing configuration given current crude costs and product price signals — closely related in method to the multi-objective optimization approaches discussed under autonomous planning.
- Commodity price exposure integrates into operational decisions throughout the value chain, from upstream extraction economics to downstream crude slate and product mix optimization, echoing but extending the metals/mining sector's commodity-price-responsive planning pattern.

### Sector-Specific Challenges

- **Multi-partner data governance and dispute risk**: Joint venture cost and revenue allocation accuracy is both an operational accounting requirement and a source of potential partner dispute if allocation calculations are inaccurate or non-transparent, requiring auditable, well-documented allocation methodology and, often, partner-accessible reporting to maintain trust across the joint venture relationship.
- **Reserve estimation and long-horizon planning uncertainty**: Similar to the mining sector's grade uncertainty challenge, upstream production planning depends on reserve estimates that carry inherent geological uncertainty, requiring long-horizon capital and production planning to accommodate this estimation risk rather than treating reserve figures as fixed, precisely known quantities.
- **Commodity price volatility across an integrated value chain**: [Inference] Because upstream, midstream, and downstream segments can have different, sometimes offsetting, sensitivities to commodity price movements (a vertically integrated company's downstream refining margin can behave differently than its upstream extraction margin under the same crude price movement), integrated energy companies face a more complex price-risk management challenge than single-segment operators, requiring planning and hedging strategies that account for these cross-segment interactions rather than treating each segment's price exposure independently.
- **Regulatory complexity across multiple jurisdictions and value chain segments**: Given operations frequently spanning multiple regulatory jurisdictions and distinct regulatory frameworks per value chain segment (extraction permits, pipeline/transport regulation, refining environmental permits), maintaining compliant ERP configuration across this regulatory breadth requires more extensive multi-framework compliance architecture than single-segment, single-jurisdiction operations.

### Related Topics

- Joint Interest Billing (JIB) and working interest allocation system design
- Authorization for Expenditure (AFE) partner approval workflow integration
- Royalty and severance tax calculation for multi-jurisdictional production
- Crude slate optimization and linear programming for refinery planning
- Product blending optimization for refined fuel specification compliance
- Cross-segment commodity price risk management for integrated energy companies