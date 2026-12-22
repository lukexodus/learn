## Customer Side Tiers and Downstream Echelons


### Overview

A supply network can be read in two directions from a **focal firm**, the organization from whose perspective the network is described (a manufacturer, brand owner, or retailer).

- **Upstream** (supply side) runs toward raw materials. Suppliers are numbered by distance from the focal firm: a **direct supplier** (Tier 1) sells to the focal firm under its own contract, and **indirect suppliers** (Tier 2 and deeper) sell to it only through other suppliers.
- **Downstream** (demand side) runs toward the end consumer. Buyers are described as **customer tiers** and **downstream echelons**.

Two terms are central here:

- **Customer tier:** an ordinal label for how many transactional or contractual steps separate a buyer from the focal firm. A **direct customer** (Customer Tier 1) buys from the focal firm. An **indirect customer** (Customer Tier 2 and beyond) buys from a direct customer or from another indirect customer. The **end customer** or **ultimate consumer** is the final user of the product.
- **Echelon:** a stage or level in a physical, inventory, or information network, such as a plant warehouse, a central distribution center (DC), a regional DC, a wholesaler, or a store. The term comes from multi-echelon inventory theory, where each echelon is a stocking stage that holds inventory and places replenishment orders on the stage above it.

Customer tiers and echelons describe the same downstream network from different angles, and they do not map one-to-one. A single retailer is one customer tier but may contain two or more echelons (its own DC and its stores).

**Key Points**

- Downstream numbering mirrors upstream numbering, but no single standard defines it. State the focal firm, the counting origin, the basis (contract path, stocking stage, or channel level), and the multi-path rule whenever a downstream tier or echelon number is quoted.
- Customer tier (legal or transactional distance), echelon (stocking or processing stage), and channel level (number of intermediary levels) are three different measures.
- The supply side of one firm is the customer side of another. Every firm is the focal firm of its own network.
- Downstream demand signals distort as they move upstream (the bullwhip effect), so downstream structure directly affects upstream variability, inventory, and service.
- The focal firm usually has contracts, transactional data, and payment terms with direct customers, but limited visibility of indirect customers. Sell-through data, collaboration programs, and traceability fill the gap.
- Unrelated concepts also use "tier" on the customer side (customer segmentation such as gold, silver, and bronze, or price tiers). They must be stored in separate fields.

### Terminology and Distinctions

| Term | What it measures | Typical question answered | Example |
| --- | --- | --- | --- |
| **Customer tier** (network position) | Contractual or transactional distance downstream from the focal firm | Who buys from whom, and how far is the buyer from us? | A retailer buying from a distributor that buys from the manufacturer is Customer Tier 2 |
| **Echelon** | A stage in the physical or inventory network | Where is stock held and where are replenishment decisions made? | Plant DC, regional DC, retail DC, store |
| **Channel level** | Number of intermediary levels between producer and consumer | How many intermediaries sit in the route to market? | Zero-level (direct to consumer), one-level (retailer), two-level (wholesaler and retailer) |
| **Customer segment or service tier** | Importance or service class of a customer | Which customers get priority terms or allocation? | "Gold" account, key account |
| **Support or SLA tier** | Escalation or service level | Who handles this ticket? | Tier 1 support, Tier 2 support |
| **Logistics party level** | Degree of outsourced logistics integration | Who runs the logistics? | 3PL, 4PL |

**Distinguishing customer tier from echelon.** Suppose a brand sells to a large retailer. The retailer is one legal entity, so it is one customer tier (Customer Tier 1). Its goods flow through a retailer DC and then to stores, so there are two echelons inside the single customer. Conversely, a distributor and a retailer are two customer tiers and also two echelons. Counting by legal entity gives tiers, and counting by stocking stage gives echelons.

**Marketing channel levels.** Channel level counts intermediaries between the producer and the consumer:

| Channel level | Route | Intermediaries |
| --- | --- | --- |
| Zero-level (direct) | Producer → consumer | 0 |
| One-level | Producer → retailer → consumer | 1 |
| Two-level | Producer → wholesaler → retailer → consumer | 2 |
| Three-level | Producer → wholesaler → jobber → retailer → consumer | 3 |

### Both Directions Around a Focal Firm

The diagram places a focal firm in the center, with supplier tiers on the left and customer tiers on the right. Solid arrows show the direction of goods flow. Orders and demand signals travel in the opposite direction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Upstream Supplier Tiers and Downstream Customer Tiers Around a Focal Firm (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Upstream and Downstream Tiers Around a Focal Firm (svg_diagram)</text>
<rect x="5" y="70" width="385" height="240" fill="#fff3e0" stroke="#ffcc80" />
<rect x="395" y="70" width="110" height="240" fill="#e3f2fd" stroke="#90caf9" />
<rect x="515" y="70" width="380" height="240" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="197" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#e65100">UPSTREAM: supply side</text>
<text x="450" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#0d47a1">FOCAL</text>
<text x="705" y="90" text-anchor="middle" font-size="12" font-weight="bold" fill="#1b5e20">DOWNSTREAM: demand side</text>
<line x1="110" y1="200" x2="140" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="110" y1="200" x2="140" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="240" y1="130" x2="270" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="240" y1="270" x2="270" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="370" y1="130" x2="400" y2="190" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="370" y1="270" x2="400" y2="210" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="500" y1="190" x2="530" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="500" y1="210" x2="530" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="630" y1="130" x2="660" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="630" y1="130" x2="660" y2="200" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="630" y1="270" x2="660" y2="200" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="630" y1="270" x2="660" y2="270" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="760" y1="130" x2="790" y2="190" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="760" y1="200" x2="790" y2="200" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<line x1="760" y1="270" x2="790" y2="210" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<rect x="10" y="180" width="100" height="40" rx="5" fill="#ffffff" stroke="#bf360c" stroke-width="2" />
<text x="60" y="198" text-anchor="middle" font-size="11" fill="#111111">Supplier</text>
<text x="60" y="212" text-anchor="middle" font-size="11" fill="#111111">Tier 3</text>
<rect x="140" y="110" width="100" height="40" rx="5" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="190" y="128" text-anchor="middle" font-size="11" fill="#111111">Supplier</text>
<text x="190" y="142" text-anchor="middle" font-size="11" fill="#111111">Tier 2</text>
<rect x="140" y="250" width="100" height="40" rx="5" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="190" y="268" text-anchor="middle" font-size="11" fill="#111111">Supplier</text>
<text x="190" y="282" text-anchor="middle" font-size="11" fill="#111111">Tier 2</text>
<rect x="270" y="110" width="100" height="40" rx="5" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="320" y="128" text-anchor="middle" font-size="11" fill="#111111">Supplier</text>
<text x="320" y="142" text-anchor="middle" font-size="11" fill="#111111">Tier 1 (direct)</text>
<rect x="270" y="250" width="100" height="40" rx="5" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="320" y="268" text-anchor="middle" font-size="11" fill="#111111">Supplier</text>
<text x="320" y="282" text-anchor="middle" font-size="11" fill="#111111">Tier 1 (direct)</text>
<rect x="400" y="175" width="100" height="50" rx="6" fill="#ffffff" stroke="#0d47a1" stroke-width="3" />
<text x="450" y="197" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Focal firm</text>
<text x="450" y="213" text-anchor="middle" font-size="11" fill="#111111">(Tier 0)</text>
<rect x="530" y="110" width="100" height="40" rx="5" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="580" y="128" text-anchor="middle" font-size="11" fill="#111111">Customer</text>
<text x="580" y="142" text-anchor="middle" font-size="11" fill="#111111">Tier 1 (direct)</text>
<rect x="530" y="250" width="100" height="40" rx="5" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="580" y="268" text-anchor="middle" font-size="11" fill="#111111">Customer</text>
<text x="580" y="282" text-anchor="middle" font-size="11" fill="#111111">Tier 1 (direct)</text>
<rect x="660" y="110" width="100" height="40" rx="5" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="710" y="128" text-anchor="middle" font-size="11" fill="#111111">Customer</text>
<text x="710" y="142" text-anchor="middle" font-size="11" fill="#111111">Tier 2</text>
<rect x="660" y="180" width="100" height="40" rx="5" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="710" y="198" text-anchor="middle" font-size="11" fill="#111111">Customer</text>
<text x="710" y="212" text-anchor="middle" font-size="11" fill="#111111">Tier 2</text>
<rect x="660" y="250" width="100" height="40" rx="5" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="710" y="268" text-anchor="middle" font-size="11" fill="#111111">Customer</text>
<text x="710" y="282" text-anchor="middle" font-size="11" fill="#111111">Tier 2</text>
<rect x="790" y="175" width="100" height="50" rx="6" fill="#ffffff" stroke="#4a148c" stroke-width="2" />
<text x="840" y="197" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">End customer</text>
<text x="840" y="213" text-anchor="middle" font-size="11" fill="#111111">(consumer)</text>
<line x1="60" y1="335" x2="840" y2="335" stroke="#37474f" stroke-width="2" marker-end="url(#arrowSolid)" />
<text x="450" y="329" text-anchor="middle" font-size="12" fill="#111111">Goods flow (downstream)</text>
<line x1="840" y1="375" x2="60" y2="375" stroke="#6a1b9a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowDash)" />
<text x="450" y="369" text-anchor="middle" font-size="12" fill="#111111">Orders and demand signals (upstream)</text>
<text x="450" y="403" text-anchor="middle" font-size="11" fill="#111111">Illustrative roles: Customer Tier 1 = distributor or key account, Customer Tier 2 = retailer or dealer.</text>
</svg>

### Perspective Inversion: Every Firm Is a Focal Firm

The same network yields different tier labels depending on whose perspective is used. A raw-material supplier sees a long customer chain that passes through the focal firm, while the focal firm sees that supplier as a distant upstream node.

| Firm (automotive example) | Direct customer (Customer Tier 1) | Customer Tier 2 | Customer Tier 3 |
| --- | --- | --- | --- |
| Steel producer (Tier 3 for the OEM) | Component maker (Tier 2 for the OEM) | System supplier (Tier 1 for the OEM) | Vehicle OEM |
| Component maker (Tier 2 for the OEM) | System supplier | Vehicle OEM | Dealer |
| System supplier (Tier 1 for the OEM) | Vehicle OEM | Dealer | Vehicle owner |
| Vehicle OEM (focal firm) | Dealer | Vehicle owner | n/a |

If an analyst compares "Customer Tier 2" labels from different firms' reports, the underlying entities will differ. Every label needs its focal firm attached.

### Downstream Numbering Conventions

**Counting origin and direction.** The focal firm is Tier 0. Suppliers are numbered upstream as 1, 2, 3, and so on. Customers are numbered downstream the same way. Some analyses combine both directions with signed tiers (suppliers at $+k$, customers at $-k$). This is an analytical convention, not a standard [Inference].

**Contract-path downstream tier.** Let $\mathcal{P}^{\downarrow}(f,v)$ be the set of directed seller-to-customer paths from the focal firm $f$ to node $v$, and $\ell(p)$ the number of edges in path $p$. The shortest-path and longest-path customer tiers are:

$$D_{\min}(v)=\min_{p\in\mathcal{P}^{\downarrow}(f,v)}\ell(p)$$



$$D_{\max}(v)=\max_{p\in\mathcal{P}^{\downarrow}(f,v)}\ell(p)$$

The spread $\Delta^{\downarrow}(v)=D_{\max}(v)-D_{\min}(v)$ is nonzero when a customer buys both directly and through intermediaries (for example, a key account that purchases direct while also buying through a distributor). Longest-path tiers are well defined only when the reachable downstream network has no cycles.

**Signed tier.** A single signed value places any node on one axis:

$$s(v)=\begin{cases}+T_{\min}(v) & \text{if } v \text{ is upstream of } f\\ 0 & \text{if } v=f\\ -D_{\min}(v) & \text{if } v \text{ is downstream of } f\end{cases}$$

**Nodes on both sides.** A firm can be both a supplier and a customer of the focal firm (for example, in toll processing, co-manufacturing, or component exchange). Such nodes appear on both axes, so each relationship should be stored per flow and per item rather than as a single label per firm.

### Typical Downstream Structures by Industry

The structures below are illustrative. Specific companies and programs differ.

| Industry | Typical downstream chain (from the focal firm) | Common quirks |
| --- | --- | --- |
| **Consumer packaged goods** | Plant → central DC → regional DC → retailer DC → store → consumer | Retailer DC and stores are one customer tier but separate echelons. Promotions drive forward buying. |
| **Pharmaceuticals** | Manufacturer → wholesaler → pharmacy or hospital → patient | Wholesalers hold much of the channel stock. Serialization and verification regimes track product to dispensing (verify the current rules of each jurisdiction). |
| **Automotive (new vehicles)** | OEM → dealer → vehicle owner | Dealers are independent businesses, so the OEM has limited transactional visibility beyond sell-in without retail reporting. |
| **Automotive (aftermarket)** | Manufacturer → distributor → repair shop or retailer → vehicle owner | Multiple distribution layers; part numbers cross-reference several brands. |
| **Consumer electronics** | Brand → carrier, retailer, or distributor → consumer; or brand → consumer online | Mixed direct and indirect channels create channel conflict. |
| **Industrial and electrical products** | Manufacturer → distributor → contractor or OEM customer → end user | Distributors may hold regional stock, and project orders bypass distribution stock. |
| **Apparel** | Brand → wholesale account or own retail → consumer | Wholesale and direct-to-consumer run in parallel with different echelon structures. |
| **Food and agriculture** | Processor → distributor or retailer → foodservice or consumer | Perishability shortens the useful echelon depth. |
| **Software and digital goods** | Vendor → reseller or marketplace → end user | No physical echelons, but customer tiers (reseller, sub-reseller) exist contractually. |

### Channel Structure Variants

```mermaid
flowchart LR
    F["Focal firm - Tier 0"] -->|zero-level channel| E0["End customer"]
    F -->|one-level channel| R1["Retailer - Customer Tier 1"]
    R1 --> E1["End customer"]
    F -->|two-level channel| W["Wholesaler - Customer Tier 1"]
    W --> R2["Retailer - Customer Tier 2"]
    R2 --> E2["End customer"]
    E2 -.->|returns| R2
    R2 -.->|returns| W
    W -.->|returns| F
    R2 -.->|sell-out data| W
    W -.->|sell-through data| F
```

Solid arrows show forward goods flow. Dashed arrows show returns (reverse logistics) and information flow. A firm that uses several routes at once (direct sales and distributors) has a **multi-channel** or **hybrid** structure, and the same end customer can be reached by different route lengths.

### Three Views of the Same Downstream Network

| View | Unit of analysis | Question | Data source |
| --- | --- | --- | --- |
| **Contractual or relationship view** | Legal entity and agreement | Who pays us and who do they sell to? | Contracts, order and invoice data |
| **Physical or inventory view** | Stocking location (echelon) | Where is stock and how long is it in the pipeline? | Inventory, shipment, and warehouse data |
| **Information view** | Reporting node | Who can see consumption and who can only see orders? | EDI, POS (point of sale), sell-through reports |

**Information flows commonly used downstream.** In ANSI X12 EDI (electronic data interchange), transaction set 850 carries purchase orders, 856 carries advance ship notices, 810 carries invoices, 830 carries planning schedules, 852 carries product activity data (inventory and sales at the customer), and 867 carries product transfer and resale reports. Other standards (EDIFACT, GS1 messaging) provide equivalents.

### Sell-In, Sell-Through, and Sell-Out

Three quantities describe where a product has moved on the downstream side:

| Term | Definition | Visibility to the focal firm |
| --- | --- | --- |
| **Sell-in** | Shipments from the focal firm to its direct customers | Complete (own transactions) |
| **Sell-through** | Sales from a direct customer to its own customers | Depends on reporting by the direct customer |
| **Sell-out** | Sales to the end consumer | Depends on POS or panel data |

Channel inventory changes by the gap between sell-in and sell-out. Let $I_{ch}(t)$ be channel inventory at the end of period $t$:

$$I_{ch}(t)=I_{ch}(t-1)+\text{SellIn}(t)-\text{SellOut}(t)$$

Channel **weeks of supply** (WOS) divides channel inventory by average weekly sell-out $\bar d$:

$$\text{WOS}=\frac{I_{ch}}{\bar d}$$

**Example (illustrative):** If a month shows sell-in of 10,000 units and sell-out of 8,500 units, channel inventory rose by 1,500 units. If channel inventory stands at 12,000 units and average sell-out is 3,000 units per week, WOS is 4 weeks. Persistent growth of WOS signals that sell-in is outrunning real demand, which will eventually force lower sell-in. Revenue recognition for sell-in versus sell-through depends on contract terms and accounting policy, so confirm treatment with accounting and audit professionals.

### Multi-Echelon Inventory Concepts

**Echelon stock.** In a multi-echelon system, the **echelon stock** of a stage is the inventory at that stage plus all inventory downstream of it, including units in transit to downstream stages. It is a measure of total stock "in or beyond" a stage.

For a serial chain with stages numbered $1,\dots,N$ from the customer-facing stage upstream, let $I_i$ be on-hand inventory at stage $i$, $Tr_i$ the units in transit into stage $i$ from stage $i+1$, $B$ the backorders at stage 1, and $O_j$ the outstanding orders placed by stage $j$ and not yet received. The **echelon inventory position** of stage $j$ is:

$$IP^{e}_{j}=\sum_{i=1}^{j}I_i+\sum_{i=1}^{j-1}Tr_i-B+O_j$$

**Echelon base-stock policy.** Each stage orders enough to restore its echelon inventory position to a target $S^{e}_j$. Clark and Scarf (1960) showed that echelon base-stock policies are optimal for a serial system under specific assumptions (periodic review, stationary demand, linear holding and backorder costs, no fixed ordering costs). Real distribution networks that branch (one DC feeding many stores) usually require approximations or heuristics, and the exact optimality result does not carry over [Inference: depends on the network and the cost structure].

**Risk pooling.** Holding stock at an upstream echelon that serves many downstream locations reduces total safety stock because independent demand fluctuations partly offset each other. For $n$ identical locations with independent demand of standard deviation $\sigma$ per period, lead time $L$ (in periods), and service factor $z$, the safety stock comparison is:

$$SS_{\text{decentralized}}=n\,z\,\sigma\sqrt{L}\qquad SS_{\text{centralized}}=z\,\sigma\sqrt{nL}$$



$$\frac{SS_{\text{centralized}}}{SS_{\text{decentralized}}}=\frac{1}{\sqrt{n}}$$

**Example (illustrative):** For $n=4$, centralization cuts safety stock to $1/\sqrt{4}=50\%$ of the decentralized level. This assumes independent, identically distributed demand and equal lead times, and it ignores the longer final-mile lead time and extra transport cost of serving customers from a central point.

**End-to-end responsiveness.** Customer-facing lead time compounds across echelons. If $L_j$ is the replenishment lead time of echelon $j$, the time to replenish the whole chain from the farthest upstream stage is the sum of the stage lead times:

$$L_{\text{chain}}=\sum_{j=1}^{N}L_j$$

Adding echelons usually raises $L_{\text{chain}}$ and the number of places where safety stock must be held, which is why direct-to-consumer models seek to remove echelons.

### Demand Signal Distortion Across Downstream Echelons

The **bullwhip effect** is the amplification of order variability as orders move upstream from customers toward raw-material suppliers. Each echelon sees only its immediate customer's orders and responds with forecasting, batching, and safety stock, which magnifies variance.

For a single stage using an order-up-to policy with a moving-average forecast over $p$ periods, lead time $L$, and independent and identically distributed demand, the variance of orders $q$ relative to demand $D$ satisfies a lower bound (Chen et al., 2000):

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)}\ge 1+\frac{2L}{p}+\frac{2L^{2}}{p^{2}}$$

For $k$ stages with stage lead times $L_1,\dots,L_k$:

- **Decentralized information** (each stage sees only its customer's orders):

$$\frac{\operatorname{Var}(q^{k})}{\operatorname{Var}(D)}\ge\prod_{i=1}^{k}\left(1+\frac{2L_i}{p}+\frac{2L_i^{2}}{p^{2}}\right)$$

- **Centralized information** (every stage sees end-customer demand):

$$\frac{\operatorname{Var}(q^{k})}{\operatorname{Var}(D)}\ge 1+\frac{2\sum_i L_i}{p}+\frac{2\left(\sum_i L_i\right)^{2}}{p^{2}}$$

**Example (illustrative):** With $k=3$ stages, each $L_i=2$ and $p=5$, one stage gives $1+0.8+0.32=2.12$. Decentralized information gives $2.12^3\approx 9.53$. Centralized information with $\sum L_i=6$ gives $1+2.4+2.88=6.28$. Sharing end-demand data does not remove the distortion, but in this model it lowers the lower bound substantially. These values follow from the model's assumptions, and real systems depend on demand patterns, ordering policies, batching, pricing, and information sharing.

**Observed bullwhip ratio.** A common empirical measure at echelon $k$ divides the variance of orders placed by that echelon by the variance of end-customer demand:

$$BW_k=\frac{\operatorname{Var}(q_k)}{\operatorname{Var}(D)}$$

Some practitioners compare coefficients of variation instead, so the metric definition should be recorded.

**Classical causes** (Lee, Padmanabhan, and Whang, 1997): demand signal processing, order batching, price fluctuation (promotions and forward buying), and rationing and shortage gaming. Downstream echelons are the origin of each, which is why downstream structure and incentives matter for upstream stability.

### Customer-Side Visibility

Define a downstream visibility ratio for customer tier $k$, where $C_k^{\text{known}}$ is the set of identified customers and $C_k$ is the (partly unknown) complete set:

$$V^{\downarrow}_k=\frac{|C_k^{\text{known}}|}{|C_k|}$$

A focal firm typically has $V^{\downarrow}_1\approx 1$ (its own invoices identify direct customers) but lower values for indirect customers. The denominators for deeper tiers are estimates, so the ratios are approximations.

**Visibility mechanisms:**

| Mechanism | What it provides | Limitation |
| --- | --- | --- |
| **Sell-through and POS reporting** (EDI 852 or 867, retailer portals) | Sales and inventory by product at direct customers or their customers | Depends on partner willingness, data quality, and timeliness |
| **Distributor registration and deal tracking** | Identifies project-level end customers | Self-reported; administrative burden |
| **Warranty and product registration** | Identifies end users of durable goods | Low registration rates [Inference: varies by product] |
| **Serialization and traceability** | Tracks individual units through the channel | Requires adoption and data-sharing across partners |
| **Syndicated consumer panels and market data** | Estimates category sell-out | Sampled, aggregated, and licensed |
| **Collaboration programs** (CPFR, VMI) | Shared forecasts and replenishment decisions | Needs trust and integration with partners |

CPFR (Collaborative Planning, Forecasting, and Replenishment) is a process framework in which trading partners share forecasts and resolve exceptions. VMI (vendor-managed inventory) lets the supplier decide replenishment of stock at the customer's location based on shared inventory and demand data.

### Customer-Side Risk and Governance

**Concentration.** Let $R_c$ be revenue from customer $c$. The revenue share and the Herfindahl-Hirschman Index (HHI, a standard concentration measure) are:

$$s_c=\frac{R_c}{\sum_j R_j}\qquad HHI_{\text{cust}}=\sum_c\left(100\,s_c\right)^2$$

For four direct customers with shares of 45, 25, 20, and 10 percent: $HHI=2025+625+400+100=3150$. High values indicate dependence on few buyers. Concentration also hides downstream exposure. Several direct customers may depend on the same indirect customer or end-market, so the exposure analysis should trace volume through to the end customer where data permits.

**Risk categories:**

| Risk | Where it arises | Mitigation |
| --- | --- | --- |
| **Customer concentration** | Few direct customers account for most revenue | Diversify, secure long-term agreements, monitor dependency |
| **Credit and payment** | Direct customers (and distributors who finance indirect customers) | Credit limits, insurance, payment terms, factoring |
| **Channel inventory overhang** | Sell-in exceeds sell-out | Sell-through tracking, allocation controls, shipment pacing |
| **Channel conflict** | Direct sales compete with distributors and retailers | Clear channel rules, pricing governance, territory and account assignments |
| **Disintermediation** | Intermediaries removed or bypassed | Value-added services, partner agreements |
| **Diversion and gray market** | Products resold outside intended markets | Serialization, authorized-reseller programs, audits |
| **Regulatory end-use exposure** | Sanctions and export controls reach beyond direct customers to end users | Customer screening, end-use certificates, distributor compliance clauses |
| **Recall and product liability** | Defects require reaching downstream holders of the product | Forward traceability, lot and serial records |

**Regulatory notes.** Requirements vary by jurisdiction and change over time, so verify with legal counsel.

- **Food safety traceability:** U.S. FDA rules under the FSMA Section 204 traceability rule define required recordkeeping for foods on a Food Traceability List, including forward ("one step forward") information. The compliance date has been subject to extension [Unverified current date].
- **Pharmaceutical track and trace:** U.S. Drug Supply Chain Security Act (DSCSA) requirements phase in electronic, interoperable tracing of prescription drug packages among trading partners, and the EU Falsified Medicines Directive requires verification at dispensing [Unverified current status of exemptions and enforcement].
- **Export controls and sanctions:** Exporters are generally expected to know the end use and end user and to watch for diversion through intermediaries.

### Segmentation Within Customer Tiers

A focal firm often layers a **segmentation tier** on top of network position. These labels must stay separate from customer tier numbers.

| Dimension | Network tier (Customer Tier 1, 2, ...) | Segmentation tier (gold, silver, bronze) |
| --- | --- | --- |
| Based on | Position in the network | Value, strategic fit, or growth potential |
| Changes when | Channel structure changes | Customer performance or strategy changes |
| Typical use | Visibility, risk, flow-down, planning scope | Service levels, pricing, allocation, account management |
| "Higher" means | Farther from the focal firm | More important to the focal firm (convention varies) |

**Pareto (ABC) segmentation.** Rank customers by revenue and mark cumulative shares (commonly about 70 to 80 percent as class A) to focus coverage. The thresholds are a convention, not a rule.

### Canonical Data Model for Downstream Nodes

| Field | Type | Purpose |
| --- | --- | --- |
| `focal_firm_id` | identifier | Reference point of the labels |
| `customer_id` | identifier | Node being labeled |
| `legal_entity_id` | identifier | Groups sites of the same legal customer, needed to count tiers by entity |
| `source_label` | string | Verbatim label received ("first-tier customer", "wholesale account") |
| `tier_basis` | enum | `path`, `echelon`, `channel_level`, or `segmentation` |
| `customer_tier_min` | integer | Shortest-path downstream tier $D_{\min}$ |
| `customer_tier_max` | integer or null | Longest-path tier $D_{\max}$; null if cycles exist |
| `path_count` | integer | Distinct seller-to-customer paths |
| `echelon_level` | integer | Stocking stage index from the focal firm |
| `echelon_type` | enum | `plant`, `central_dc`, `regional_dc`, `wholesaler`, `retailer_dc`, `store`, `end_user` |
| `channel_level` | integer | Number of intermediaries on the route |
| `flow_type` | enum | `forward`, `return`, `information` |
| `item_scope` | string | Item, product family, or program |
| `sellout_reporting` | boolean | Whether sell-through data is received |
| `as_of_date` | date | Validity date of the relationship |

### Practical Example: Customer Tiers and Echelon Cover

The script labels downstream customers with shortest- and longest-path tiers, computes echelon inventory and weeks of cover for each node, and shows why echelon stock cannot simply be summed across branches that share a downstream node.

**Example**

```python
from collections import defaultdict, deque

FOCAL = "Factory"

# (seller, customer) relationships. Retailer_C buys directly and via DC_South.
edges = [
    ("Factory", "DC_North"), ("Factory", "DC_South"), ("Factory", "Retailer_C"),
    ("DC_North", "Retailer_A"), ("DC_North", "Retailer_B"), ("DC_North", "WholesalerX"),
    ("DC_South", "Retailer_B"), ("DC_South", "Retailer_C"),
    ("WholesalerX", "Retailer_D"),
]

on_hand = {"Factory": 500, "DC_North": 300, "DC_South": 200, "WholesalerX": 120,
           "Retailer_A": 80, "Retailer_B": 60, "Retailer_C": 40, "Retailer_D": 30}

# Units per week sold to end consumers at each retail node
weekly_end_demand = {"Retailer_A": 40, "Retailer_B": 30,
                     "Retailer_C": 20, "Retailer_D": 10}

graph = defaultdict(list)
indegree = defaultdict(int)
nodes = set()
for seller, customer in edges:
    graph[seller].append(customer)
    indegree[customer] += 1
    nodes.update((seller, customer))

# Topological order (Kahn's algorithm); a cycle leaves nodes unprocessed.
indeg = {n: indegree[n] for n in nodes}
queue = deque(n for n in nodes if indeg[n] == 0)
order = []
while queue:
    n = queue.popleft()
    order.append(n)
    for c in graph[n]:
        indeg[c] -= 1
        if indeg[c] == 0:
            queue.append(c)
if len(order) != len(nodes):
    raise ValueError("Cycle detected: longest-path tiers are undefined")

d_min, d_max, paths = {FOCAL: 0}, {FOCAL: 0}, {FOCAL: 1}
for n in order:
    if n not in d_min:
        continue
    for c in graph[n]:
        d_min[c] = min(d_min.get(c, float("inf")), d_min[n] + 1)
        d_max[c] = max(d_max.get(c, 0), d_max[n] + 1)
        paths[c] = paths.get(c, 0) + paths[n]

def downstream(node):
    seen, stack = set(), [node]
    while stack:
        cur = stack.pop()
        for c in graph.get(cur, []):
            if c not in seen:
                seen.add(c)
                stack.append(c)
    return seen

others = sorted((n for n in d_min if n != FOCAL), key=lambda x: (d_min[x], x))

print(f"{'customer':<13}{'c_min':>6}{'c_max':>6}{'paths':>6}  classification")
for n in others:
    cls = "direct customer" if d_min[n] == 1 else "indirect customer"
    note = " (multi-depth)" if d_min[n] != d_max[n] else ""
    print(f"{n:<13}{d_min[n]:>6}{d_max[n]:>6}{paths[n]:>6}  {cls}{note}")

echelon_inv = {}
print(f"\n{'node':<13}{'ech_inv':>9}{'ech_dem':>9}{'wks_cover':>11}")
for n in [FOCAL] + others:
    members = {n} | downstream(n)
    inv = sum(on_hand[m] for m in members)
    dem = sum(weekly_end_demand.get(m, 0) for m in members)
    echelon_inv[n] = inv
    print(f"{n:<13}{inv:>9}{dem:>9}{inv / dem:>11.1f}")

dcs = ["DC_North", "DC_South"]
summed = sum(echelon_inv[d] for d in dcs)
union = set(dcs).union(*(downstream(d) for d in dcs))
unique = sum(on_hand[n] for n in union)
print(f"\nDC echelon inventories summed = {summed}, unique stock = {unique}")
```

**Output**

```text
customer      c_min c_max paths  classification
DC_North          1     1     1  direct customer
DC_South          1     1     1  direct customer
Retailer_C        1     2     2  direct customer (multi-depth)
Retailer_A        2     2     1  indirect customer
Retailer_B        2     2     2  indirect customer
WholesalerX       2     2     1  indirect customer
Retailer_D        3     3     1  indirect customer

node           ech_inv  ech_dem  wks_cover
Factory           1330      100       13.3
DC_North           590       80        7.4
DC_South           300       50        6.0
Retailer_C          40       20        2.0
Retailer_A          80       40        2.0
Retailer_B          60       30        2.0
WholesalerX        150       10       15.0
Retailer_D          30       10        3.0

DC echelon inventories summed = 890, unique stock = 830
```

**Interpretation**

- `Retailer_C` is a direct customer ($D_{\min}=1$) that also buys through `DC_South` ($D_{\max}=2$). As with suppliers on several paths, both values should be stored and the multi-path rule stated.
- `WholesalerX` has 15.0 weeks of echelon cover against a single downstream retailer selling 10 units per week. Stock sits far from demand, and a node-level view of its own on-hand inventory alone would not reveal how slowly its channel turns.
- `Retailer_B` is fed by both DCs, so the DCs' echelon inventories overlap. Adding them gives 890, but the unique stock is 830, with the difference equal to `Retailer_B`'s 60 units. Echelon stock is additive only along a serial chain.
- Weeks of cover here assume each node's own end-demand is attributed fully to every echelon that contains it, and that demand is stable. Real planning would add in-transit stock, variability, and allocation rules.

### Design Choices That Change the Number of Echelons

| Design choice | Effect on echelons and customer tiers | Typical trade-off |
| --- | --- | --- |
| **Direct-to-consumer (D2C) channel** | Removes intermediaries; fewer tiers and echelons for those sales | Takes on fulfillment, returns, and customer service cost; may cause channel conflict |
| **Cross-docking** | Keeps a physical echelon but removes stock holding there | Needs tight inbound-outbound coordination |
| **Drop shipping** | Retailer remains a customer tier but holds no stock echelon | Less control over delivery experience |
| **Consignment or VMI** | Stock at the customer remains owned by the supplier, so inventory ownership and echelon cut differ from invoicing tier | Changes revenue recognition, risk, and accounting [verify treatment] |
| **Distributor stocking** | Adds an echelon and a customer tier | Wider reach and credit absorption versus reduced visibility |
| **Postponement** | Delays final configuration to a later echelon | Lower inventory variety upstream, added work downstream |
| **Reverse logistics network** | Adds return echelons (collection, refurbishment, resale) | Recovers value; needs separate flow modeling |

**Reverse flows.** Returns, recalls, repairs, and recycling move product back upstream through echelons that may differ from the forward network. Model them as separate flows with their own echelons rather than assuming the forward structure applies in reverse.

### Planning and Control Across Downstream Echelons

1. **Plan from end-demand.** Use sell-out or the best available proxy as the base signal, and translate it into replenishment at each echelon.
2. **Align policies.** Use consistent forecasting and ordering policies, and limit batching and promotional distortion through pricing governance.
3. **Share information.** Provide partners with forecasts and share promotion calendars, and request sell-through data in return.
4. **Allocate scarce supply with transparent rules.** Rationing that rewards over-ordering encourages gaming, so base allocations on historical sell-through where possible.
5. **Segment customers.** Match service levels, terms, and coverage to customer value, separately from network position.
6. **Monitor channel health.** Track WOS, sell-in to sell-out ratio, returns, and aged channel stock by customer.
7. **Review structure regularly.** Channel structures change as customers consolidate, new channels appear, and distributors enter or leave.

### Common Pitfalls

- **Equating a customer tier with an echelon.** One customer can contain several echelons, and one echelon can serve several customer tiers.
- **Treating direct customers as end demand.** Direct-customer orders reflect forecasts, batching, and inventory policy, not necessarily consumption.
- **Adding echelon inventories across branches.** Shared downstream nodes are counted more than once.
- **Mixing network tiers with segmentation tiers.** A "Tier 1 customer" in a service program may be a Customer Tier 3 by network position.
- **Ignoring perspective.** Tier labels copied from another firm's report refer to that firm as the focal firm.
- **Dropping return flows.** Reverse logistics networks differ from forward networks.
- **Assuming reported sell-through is complete.** Reporting coverage, definitions, and timing differ across partners.
- **Using sell-in as a proxy for consumption.** Channel stocking, promotions, and quarter-end effects can distort it.
- **Ignoring compliance at deeper customer tiers.** Export controls, sanctions, and product traceability obligations can extend beyond the direct customer.

### Best Practices

1. Store the focal firm, counting origin, basis, and multi-path rule with every downstream label.
2. Keep $D_{\min}$, $D_{\max}$, and path count, rather than a single integer.
3. Track `legal_entity_id` so tiers can be counted by entity and echelons by site.
4. Keep customer segmentation tiers in a separate field from network tiers.
5. Maintain sell-in, sell-through, and sell-out series per customer and product so channel inventory can be reconciled.
6. Define written policies for edge cases: distributors, consignment, customers that are also suppliers, and returns.
7. Version downstream structure with as-of dates, since channel design changes.

**Conclusion**

Customer-side tiers describe how far a buyer sits from the focal firm by transaction or contract, while downstream echelons describe where product is stocked and where replenishment decisions are made. Treating them as separate measures prevents common errors, including confusing a retailer's DC and stores with separate customers, adding overlapping echelon stock across branches, and mixing network position with customer importance. The downstream side also determines the quality of the demand signal that every upstream tier receives, so visibility into sell-through and sell-out, aligned policies, and an explicit data model are central to managing the full tiered supply structure.

**Related Topics**

- Direct versus indirect supplier classification and dual-role firms
- Tier numbering conventions and multi-path rules
- Multi-echelon inventory optimization and base-stock policies
- Bullwhip effect measurement and mitigation
- Sell-through, POS data, and demand sensing
- CPFR, VMI, and consignment arrangements
- Channel design, channel conflict, and direct-to-consumer strategy
- Reverse logistics and closed-loop supply chains
- Customer concentration, credit risk, and segmentation
- Product traceability, serialization, and recall management