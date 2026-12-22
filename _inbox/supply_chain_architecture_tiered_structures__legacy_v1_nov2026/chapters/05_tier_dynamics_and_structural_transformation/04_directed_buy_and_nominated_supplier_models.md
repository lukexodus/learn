## Directed Buy and Nominated Supplier Models


### Introduction and Scope

A **tiered supply structure** organizes suppliers by transactional distance from a focal firm (an OEM, brand owner, retailer, or project owner). Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on to the source. Normally each supplier chooses and prices its own sub-tier sources, so the focal firm's influence fades with depth.

**Directed buy** is an arrangement in which the focal firm negotiates price, capacity, quality terms, or the choice of supplier for a lower-tier part or material, while a higher-tier supplier (usually Tier-1 or a contract manufacturer) purchases, receives, and incorporates it. The selected sub-tier firm is the **nominated supplier** (or nominee). Many industries use different names for the same idea, including customer-directed sourcing, resale or buy-sell programs, consigned or free-issue parts, buyer-furnished equipment, and nominated subcontractors. Terminology and contract mechanics vary by industry and company.

**Tier compression** is the reduction of sequential intermediary layers between a focal firm and the source of a good or service. Directed buy is a commercial form of compression: it shortens the chain of negotiation and control while the physical flow of goods often stays deep. This topic covers definitions, model variants, quantitative economics, selection, contracts, governance, sector patterns, risks, and failure modes. Dollar figures and probabilities are stylized for illustration. Actual outcomes vary with industry, contract terms, jurisdiction, and market conditions. Nothing here is legal, tax, or accounting advice.

### Core Definitions and Terminology

| Term | Definition | Changes Physical Tier? | Changes Commercial Tier? |
| --- | --- | --- | --- |
| Directed buy | Focal firm negotiates price, terms, capacity, or supplier choice for a sub-tier part that a higher-tier supplier purchases | No (usually) | Yes |
| Nominated supplier (nominee) | The sub-tier firm the focal firm selects or requires | No | Yes (direct commercial link) |
| Buy-sell / resale | Tier-1 buys the part at the agreed price, takes title, and resells it embedded in or alongside its product, often adding a handling fee | No | Yes |
| Consigned / free-issue | The focal firm (or its designee) buys and owns the part and supplies it to the Tier-1, which holds it in custody for incorporation | Sometimes (OEM becomes the buyer of record) | Yes |
| Tripartite agreement | Contract or linked contracts among the focal firm, the Tier-1, and the nominee that allocate price, quality, liability, forecasting, and payment | Not applicable | Not applicable |
| Approved vendor / manufacturer list (AVL / AML) | List of eligible suppliers or manufacturers; the Tier-1 chooses among them | No | Weakly (eligibility only) |
| Handling fee | Fee (often a percentage of part price) paid to the Tier-1 for buying, receiving, holding, and paying for a directed part | Not applicable | Not applicable |
| Pass-through pricing | Price changes from the nominee flow to the focal firm through the Tier-1 without Tier-1 markup | Not applicable | Not applicable |
| Nominated subcontractor (construction) | Subcontractor selected by the employer or its design team, which the main contractor must engage | No | Yes |
| Buyer-furnished equipment (BFE) | Aerospace term for equipment the airline or buyer selects and supplies for installation by the manufacturer | Sometimes | Yes |
| Commercial tier $t_c$ | Hop distance in the graph of contractual and pricing relationships | Not applicable | Not applicable |
| Physical tier $t_p$ | Hop distance in the graph of goods custody | Not applicable | Not applicable |
| Dual sourcing | Maintaining two qualified nominees for one part | Not applicable | Not applicable |

**Key Points**

- Directed buy decouples **commercial tier** from **physical tier**. A nominee can sit at physical Tier-2 and commercial Tier-1 at the same time.
- Directed buy moves control, not functions. The Tier-1 still performs purchasing, receiving, inspection, inventory, and payment unless the contract assigns them elsewhere.
- A nominee relationship is a three-party system. Its stability depends on the Tier-1's incentives as much as on the focal firm's negotiating power.
- Naming a supplier does not by itself decide who owns liability for defects, delays, or insolvency. The contract must.

### Why Directed Buy Exists

Directed buy appears where the cost of leaving sub-tier decisions to Tier-1 suppliers exceeds the cost of the focal firm intervening.

- **Price harmonization and leverage:** the focal firm aggregates volume that is otherwise split across several Tier-1 suppliers, so no single Tier-1 can achieve the same price.
- **Capacity security:** critical or scarce parts (semiconductors, battery materials, special alloys) can be secured through direct allocation agreements. Shortage periods have commonly prompted such arrangements.
- **Technology and design control:** a part may embed proprietary technology, certified processes, or specified performance that only certain suppliers can meet.
- **Quality and regulatory consistency:** a single approved source simplifies validation, traceability, and change control (for example, qualified sources named in regulatory filings in some regulated industries).
- **Margin stacking:** removing Tier-1 markup on a high-cost sub-tier part reduces the focal firm's embedded cost.
- **Standardization across a platform:** identical parts across many models and Tier-1 suppliers reduce complexity.
- **Visibility and risk management:** a direct commercial link gives forecasts, risk data, and audit access to a tier that would otherwise be opaque.
- **Compliance and origin requirements:** origin rules, traceability duties, or sanctions screening may require a specific source or documented chain.
- **Cost-sharing of tooling and development:** the focal firm may own or fund tooling and nominate the supplier that holds it.

**Transaction cost economics (TCE)** explains the boundary: the focal firm accepts the added coordination cost of nomination when part-specific asset risk, strategic importance, or leverage makes Tier-1 sourcing decisions costly to the focal firm. Where parts are standard and low-value, Tier-1 autonomy is usually cheaper.

### Taxonomy of Directed Buy and Nominated Supplier Models

These are common patterns. Actual contract terms can change which party takes title, bears risk, or holds liability.

| Model | Who Negotiates Price/Terms | Who Places Orders and Pays the Nominee | Who Takes Title and Holds Inventory | Typical Warranty Position for the Part | Typical Setting |
| --- | --- | --- | --- | --- | --- |
| AVL / AML restriction | Tier-1 (within an approved list) | Tier-1 | Tier-1 | Tier-1 | Electronics, regulated products, general manufacturing |
| Price-only directed buy | Focal firm | Tier-1 | Tier-1 | Allocated by agreement; often nominee for part defects, Tier-1 for integration | Automotive sub-tier components |
| Buy-sell (resale) with handling fee | Focal firm | Tier-1 | Tier-1, then resold to the focal firm | As above | Automotive, electronics manufacturing services |
| Consigned / free-issue | Focal firm | Focal firm | Focal firm (Tier-1 holds custody) | Nominee for part; Tier-1 for custody, loss, and process yield | Contract manufacturing, aerospace BFE, defense furnished equipment |
| Nominated supplier with direct contract (tripartite) | Focal firm | Tier-1 or focal firm per agreement | Per agreement | Explicit three-way allocation | Strategic components, complex systems |
| Index-linked commodity pool | Focal firm sets base price and index | Tier-1 | Tier-1 | Tier-1 | Steel, resin, copper, and other indexed inputs |
| Specified-source (design-in) | Focal firm (specification and supplier named in design) | Tier-1 | Tier-1 | Mixed; the focal firm bears specification risk | IP-protected parts, certified processes |
| Nominated subcontractor (construction) | Employer or its designers | Main contractor | Not applicable (services) | Depends on the contract form and jurisdiction | Building and infrastructure projects |

#### Control Versus Exposure Spectrum

Moving down the table below increases the focal firm's control and also its exposure.

| Posture | Focal Firm Control | Focal Firm Exposure |
| --- | --- | --- |
| Tier-1 free choice | Lowest | Lowest direct exposure; high opacity |
| AVL / AML restriction | Low | Low |
| Index or price directive | Moderate | Moderate (price disputes, handling fees) |
| Directed buy / nominated supplier | High | High (nominee failure, liability disputes) |
| Consigned / free-issue | Very high | Very high (inventory, custody, credit) |
| Vertical integration | Highest | Highest (capital, capability) |

#### Three Dimensions of a Directed Relationship

| Dimension | What the Focal Firm Controls | Mechanism |
| --- | --- | --- |
| Commercial | Price, terms, capacity, volume allocation | Negotiated price schedule, framework agreement |
| Physical | Custody of the goods | Usually remains with Tier-1; consigned models shift ownership but not necessarily custody |
| Liability and quality | Who answers for defects and delays | Tripartite warranty, flow-down clauses, audit rights |

### Structural Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-label="Conventional sourcing versus directed buy (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Conventional Sourcing vs Directed Buy (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Conventional Sourcing vs Directed Buy (svg_diagram)</text>
<line x1="450" y1="30" x2="450" y2="320" stroke="#bbbbbb" stroke-dasharray="4 4" />
<text x="225" y="42" text-anchor="middle" font-weight="bold" fill="#111111">Conventional: Tier-1 Selects Its Own Source</text>
<text x="675" y="42" text-anchor="middle" font-weight="bold" fill="#111111">Directed Buy: OEM Nominates the Source</text>
<line x1="225" y1="89" x2="90" y2="125" stroke="#555555" />
<line x1="225" y1="89" x2="225" y2="125" stroke="#555555" />
<line x1="225" y1="89" x2="360" y2="125" stroke="#555555" />
<line x1="90" y1="155" x2="90" y2="195" stroke="#555555" />
<line x1="225" y1="155" x2="225" y2="195" stroke="#555555" />
<line x1="360" y1="155" x2="360" y2="195" stroke="#555555" />
<rect x="165" y="55" width="120" height="34" rx="4" fill="#1f4e79" />
<text x="225" y="76" text-anchor="middle" fill="#ffffff">OEM (focal firm)</text>
<rect x="40" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="90" y="145" text-anchor="middle" fill="#ffffff">Tier-1 A</text>
<rect x="175" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="225" y="145" text-anchor="middle" fill="#ffffff">Tier-1 B</text>
<rect x="310" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="360" y="145" text-anchor="middle" fill="#ffffff">Tier-1 C</text>
<rect x="40" y="195" width="100" height="40" rx="4" fill="#9dc3e6" />
<text x="90" y="212" text-anchor="middle" fill="#111111">Source A</text>
<text x="90" y="228" text-anchor="middle" fill="#111111">(own terms)</text>
<rect x="175" y="195" width="100" height="40" rx="4" fill="#9dc3e6" />
<text x="225" y="212" text-anchor="middle" fill="#111111">Source B</text>
<text x="225" y="228" text-anchor="middle" fill="#111111">(own terms)</text>
<rect x="310" y="195" width="100" height="40" rx="4" fill="#9dc3e6" />
<text x="360" y="212" text-anchor="middle" fill="#111111">Source C</text>
<text x="360" y="228" text-anchor="middle" fill="#111111">(own terms)</text>
<text x="225" y="262" text-anchor="middle" fill="#333333">Each Tier-1 negotiates its own price for the part</text>
<text x="225" y="280" text-anchor="middle" fill="#333333">Three sources, three price points</text>
<text x="225" y="298" text-anchor="middle" fill="#333333">OEM has no commercial leverage on the part</text>
<line x1="540" y1="125" x2="675" y2="89" stroke="#555555" />
<line x1="675" y1="125" x2="675" y2="89" stroke="#555555" />
<line x1="810" y1="125" x2="675" y2="89" stroke="#555555" />
<line x1="675" y1="195" x2="540" y2="155" stroke="#555555" />
<line x1="675" y1="195" x2="675" y2="155" stroke="#555555" />
<line x1="675" y1="195" x2="810" y2="155" stroke="#555555" />
<rect x="615" y="55" width="120" height="34" rx="4" fill="#1f4e79" />
<text x="675" y="76" text-anchor="middle" fill="#ffffff">OEM (focal firm)</text>
<rect x="490" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="540" y="145" text-anchor="middle" fill="#ffffff">Tier-1 A</text>
<rect x="625" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="675" y="145" text-anchor="middle" fill="#ffffff">Tier-1 B</text>
<rect x="760" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="810" y="145" text-anchor="middle" fill="#ffffff">Tier-1 C</text>
<rect x="605" y="195" width="140" height="40" rx="4" fill="#d5f5e3" stroke="#1e8449" />
<text x="675" y="212" text-anchor="middle" fill="#111111">Nominated</text>
<text x="675" y="228" text-anchor="middle" fill="#111111">sub-tier supplier</text>
<polyline points="735,72 870,72 870,215 747,215" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<text x="675" y="262" text-anchor="middle" fill="#333333">Parts still ship to each Tier-1 and are invoiced to it</text>
<text x="675" y="280" text-anchor="middle" fill="#333333">OEM negotiates price, capacity, and terms with the nominee</text>
<text x="675" y="298" text-anchor="middle" fill="#333333">Tier-1 buys at agreed terms and earns a handling fee</text>
<rect x="15" y="325" width="870" height="76" rx="6" fill="#f7f7f7" stroke="#cccccc" />
<text x="30" y="347" fill="#111111">Nominee physical tier: 2 | Nominee commercial tier: 1 | Physical depth unchanged, commercial depth reduced</text>
<text x="30" y="367" fill="#111111">Trade-offs: higher OEM governance load, concentration on one source, Tier-1 margin and incentive effects</text>
<text x="30" y="387" fill="#111111">Functions the Tier-1 still performs: purchasing, receiving, inspection, inventory, and payment</text>
<text x="450" y="420" text-anchor="middle" font-size="11" fill="#333333">Gray solid: physical and invoice flow | Red dashed: OEM commercial link to the nominee (tripartite agreement) | Light blue: sub-tier source</text>
</svg>

### Transaction Flow and Lifecycle

The diagram below shows the typical buy-sell directed buy. The OEM negotiates directly with the nominee, but goods and invoices flow through the Tier-1.

```mermaid
sequenceDiagram
    participant OEM as OEM (focal firm)
    participant NS as Nominated supplier
    participant T1 as Tier-1 integrator
    OEM->>NS: Qualify nominee and negotiate price, capacity, quality terms
    OEM->>T1: Issue nomination and directed-buy instruction
    OEM->>T1: Sign tripartite agreement (handling fee, liability, payment)
    OEM-->>NS: Share demand forecasts and change notices
    T1->>NS: Place purchase orders at agreed price
    NS->>T1: Ship parts and invoice at agreed price
    T1->>OEM: Deliver module with nominated part
    T1->>NS: Pay per agreed terms
    OEM->>T1: Pay module price plus handling fee
    Note over OEM,NS: Commercial link is direct while physical flow stays via Tier-1
```

### Operating Mechanics

#### Process Stages

1. **Identify candidates:** use spend analytics and a Kraljic classification (see the decision framework below) to find parts where leverage, risk, or margin stacking justify intervention.
2. **Qualify and select the nominee:** gate on technical qualification, capacity, financial health, and compliance, then score on weighted criteria.
3. **Negotiate with the nominee:** price schedule, capacity reservation, quality plan, forecast rules, allocation among Tier-1 suppliers, exit and continuity terms.
4. **Agree on terms with each Tier-1:** handling fee, payment timing, inventory policy, warranty split, and obligations when the nominee underperforms.
5. **Set up systems:** part-number cross-references, price files synchronized to Tier-1 purchasing systems, EDI or API forecasts and shipping notices.
6. **Run and govern:** performance reviews, engineering change control, price reviews, allocation decisions in shortages.
7. **Review and exit:** periodic re-tests of the business case, re-bid or dual-source triggers, and transition terms.

#### Money, Title, and Inventory Flows

| Aspect | Buy-Sell (Resale) | Consigned / Free-Issue |
| --- | --- | --- |
| Buyer of record for the part | Tier-1 | Focal firm |
| Title and inventory risk | Tier-1 until resale or incorporation | Focal firm; Tier-1 liable for custody losses per contract |
| Tier-1 compensation | Handling fee on part price | Handling or storage fee; sometimes none |
| Working capital burden | Tier-1 funds the part until paid by the focal firm | Focal firm funds the part |
| Price visibility to Tier-1 | Full (Tier-1 pays the nominee) | May be limited |
| Typical accounting and tax issues | Revenue and inventory treatment, VAT or sales tax on resale | Consignment inventory records, customs and tax treatment |

Accounting, tax, and customs treatment depends on jurisdiction and company policy, so finance and tax teams should confirm it before launch.

### Pricing Mechanisms

| Mechanism | Description | Main Risk |
| --- | --- | --- |
| Fixed price with periodic review | Price held for a period (for example, 12 months), then renegotiated | Mismatch with input-cost movements; disputes at renewal |
| Index-linked with collar | Price adjusts with a published index beyond a threshold | Index basis risk; formula complexity |
| Cost-plus, open book | Price = documented cost plus agreed margin | Audit burden; weak cost-reduction incentive |
| Volume-tiered across Tier-1 suppliers | Price steps down as aggregated volume across all Tier-1 suppliers rises | Disputes over how volume is counted |
| Price-down roadmap | Scheduled annual reductions tied to learning curves or design changes | Nominee squeezed below viable margin |
| Currency-adjusted | Price adjusts for exchange-rate bands | Basis and timing disputes |

For an index-linked price with a fixed (non-indexed) share $\alpha$, base price $P_0$, and index values $I_t$ and $I_0$:

$$P_t = P_0\left[\alpha + (1-\alpha)\frac{I_t}{I_0}\right]$$

With $P_0 = 5.75$, $\alpha = 0.4$, and a 10% index rise: $P_t = 5.75 \times [0.4 + 0.6 \times 1.10] = 5.75 \times 1.06 = 6.095$. A collar (adjust only when the index moves beyond a threshold such as 3%) reduces administrative churn.

### Quantitative Foundations

#### Commercial and Physical Tier Graphs

Model the network as two directed graphs over the same node set $V$. The **physical graph** $G_p = (V, E_p)$ has an edge $(u, v)$ when $u$ ships goods to $v$. The **commercial graph** $G_c = (V, E_c)$ has an edge $(u, v)$ when $u$ and $v$ have a contract or price relationship. With focal firm $f$:

$$t_p(v) = d_{G_p}(v, f), \qquad t_c(v) = d_{G_c}(v, f)$$

Directed buy adds an edge $(s, f)$ to $E_c$ for nominee $s$ without changing $E_p$, so $t_c(s) = 1$ while $t_p(s)$ stays unchanged. The **decoupling index** measures the average gap:

$$DI = \frac{1}{|V \setminus \{f\}|}\sum_{v \ne f}\left(t_p(v) - t_c(v)\right)$$

The focal firm's **span** (number of direct commercial relationships) rises by one for each nominee. Compression of commercial depth therefore comes at the cost of wider span.

#### Net Benefit of a Directed Buy

$$\Delta NB = V\left(C_{base} - C_{dir}\right) - F_{gov} - \Delta L$$

| Term | Meaning |
| --- | --- |
| $V$ | Annual volume of the directed part |
| $C_{base}$ | Per-unit cost embedded in the focal firm's price before the program (supplier price plus Tier-1 markup) |
| $C_{dir}$ | Per-unit cost after the program (nominee price plus handling fee) |
| $F_{gov}$ | Added governance cost (sourcing resources, contracts, audits, systems) |
| $\Delta L$ | Incremental expected loss from added concentration or liability gaps |

Break-even volume, assuming the per-unit saving $s = C_{base} - C_{dir}$ holds at lower volume:

$$V^* = \frac{F_{gov} + \Delta L}{s}$$

Because the negotiated price usually depends on aggregated volume, the constant-$s$ assumption is optimistic at lower volumes.

#### Scale Economies From Aggregation

A stylized supplier cost curve is $c(V) = c_0\,(V/V_0)^{-\beta}$, where $\beta$ is the scale elasticity. With $\beta = 0.1$, tripling volume gives $3^{-0.1} \approx 0.896$, about a 10.4% unit cost reduction. [Inference] The elasticity depends on fixed-cost share, capacity, and learning effects, and real negotiated discounts also reflect bargaining power and commitment terms.

#### Tier-1 Participation Constraint

A Tier-1 supplier will cooperate only if the handling fee covers the cost of the functions it still performs. With part price $p$, handling-cost per unit $c_h$, and fee rate $h$:

$$h\,p \ge c_h \quad \Rightarrow \quad h^* = \frac{c_h}{p}$$

With $c_h = \$0.12$ and $p = \$5.75$, $h^* \approx 2.09\%$. Below that fee the Tier-1 loses money on each unit it handles. In practice the Tier-1 compares the new margin with the margin it earned under conventional sourcing, which is a stricter test than break-even.

#### Capacity Allocation Among Tier-1 Suppliers

When the nominee's capacity $K$ is less than total Tier-1 demand $\sum_j D_j$, a common proportional rule allocates:

$$a_i = K\,\frac{D_i}{\sum_j D_j}$$

With $K = 360{,}000$ and demands of 200,000, 150,000, and 100,000, the fill rate is $360/450 = 80\%$ and allocations are 160,000, 120,000, and 80,000. The OEM may instead prioritize by end-product margin, customer commitments, or line-down risk, and the contract should state the rule in advance.

#### Concentration

The Herfindahl–Hirschman Index over supplier spend shares $s_i$ (as fractions) is:

$$HHI = \sum_i s_i^2$$

Values near 1 indicate near-single sourcing. If three current sources hold shares of 44.4%, 33.3%, and 22.2%, then $HHI \approx 0.358$. A single nominee gives $HHI = 1.0$, and a 70/30 two-nominee split gives $HHI = 0.58$.

#### Deep-Tier Exposure

Let $w_i$ be the OEM's spend share with Tier-1 supplier $i$ and $\phi_{i,s}$ the fraction of $i$'s supplied value that depends on supplier $s$:

$$E_s = \sum_{i \in V_1} w_i\,\phi_{i,s}$$

Directed buy raises $\phi_{i,s}$ for the nominee across all Tier-1 suppliers. The exposure is now known and contractually managed, but it is also larger.

#### Information and Bullwhip

The **bullwhip effect** is the amplification of order variability as orders move upstream. For a stage using an order-up-to policy with a $p$-period moving-average forecast and lead time $L$, the order-variance amplification has this lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For two serial stages that each see only the next stage's orders (decentralized information), the bounds multiply. When the nominee also sees end-demand forecasts (centralized information), the bound uses the summed lead time:

$$1 + \frac{2\sum_i L_i}{p} + \frac{2\left(\sum_i L_i\right)^2}{p^2}$$

With $p = 5$ and $L_i = 2$: the decentralized two-stage bound is about 4.49, and the centralized bound is about 3.88, a reduction of roughly 14%. The bounds assume stationary i.i.d. demand and a specific policy, and real-world amplification varies. Direct forecast sharing from the OEM to the nominee is one of the lower-cost benefits of directed buy.

#### Expected Disruption Loss From Concentration

If a single nominee raises the annual probability of a disruption event by $\Delta p$ and the event costs $C$, the expected incremental loss is $\Delta L = \Delta p \cdot C$. With $\Delta p = 2.5\%$ and $C = \$3{,}000{,}000$, $\Delta L = \$75{,}000$ per year. Both inputs are assumptions. The estimate omits correlated failures and reputational harm, so treat it as a floor for planning.

### Worked Example: Directed Buy Economics

**Example**

An OEM uses a sensor component supplied through three Tier-1 module suppliers. Each Tier-1 buys from a different Tier-2 source at a different price and adds an 8% markup on the component when pricing its module to the OEM.

| Tier-1 | Annual Volume | Tier-2 Price per Unit | Embedded Cost to OEM (price × 1.08) |
| --- | --- | --- | --- |
| A | 200,000 | $6.20 | $6.696 |
| B | 150,000 | $6.60 | $7.128 |
| C | 100,000 | $6.90 | $7.452 |
| **Total / weighted** | **450,000** | **$6.4889** | **$7.008** |

The OEM negotiates a consolidated agreement with one nominee at $5.75 per unit for the combined 450,000 units. Tier-1 suppliers buy at that price and receive a 3% handling fee ($0.1725 per unit). Assumed OEM governance cost is $180,000 per year, and assumed incremental expected disruption loss is $75,000 per year.

| Item | Calculation | Result |
| --- | --- | --- |
| Baseline embedded cost | 2,920,000 × 1.08 | $3,153,600 |
| Directed-buy cost | 450,000 × $5.75 × 1.03 | $2,665,125 |
| Gross annual saving | $3,153,600 − $2,665,125 | $488,475 |
| Governance cost | Assumed | $180,000 |
| Incremental expected disruption loss | Assumed | $75,000 |
| **Net annual benefit** | $488,475 − $180,000 − $75,000 | **$233,475** |

**Source of the saving:** the supplier price falls from a weighted $6.4889 to $5.75, worth $332,500 per year. The remaining $155,975 (about 32% of the gross saving) comes from replacing the Tier-1 markup ($233,600) with the handling fee ($77,625). This transfer of margin from the Tier-1 suppliers is why they often resist directed buy.

**Break-even volume:** the per-unit saving is $488,475 / 450,000 = $1.0855, so $V^* = 255{,}000 / 1.0855 \approx 234{,}900$ units per year.

**Sensitivity to the negotiated price** (3% fee, same governance and risk assumptions):

| Nominee Price | OEM Unit Cost | Gross Saving | Net Benefit |
| --- | --- | --- | --- |
| $6.25 | $6.4375 | $256,725 | $1,725 |
| $6.00 | $6.1800 | $372,600 | $117,600 |
| $5.75 | $5.9225 | $488,475 | $233,475 |
| $5.50 | $5.6650 | $604,350 | $349,350 |

The program breaks even at a nominee price of about $6.25 in this model.

**Sensitivity to the handling fee** (price $5.75, assumed Tier-1 handling cost $0.12 per unit):

| Handling Fee | OEM Unit Cost | OEM Gross Saving | Tier-1 Margin per Unit After Handling Cost |
| --- | --- | --- | --- |
| 2% | $5.8650 | $514,350 | −$0.0050 |
| 3% | $5.9225 | $488,475 | $0.0525 |
| 5% | $6.0375 | $436,725 | $0.1675 |
| 8% | $6.2100 | $359,100 | $0.3400 |

Before the program a Tier-1 earned about $0.52 per unit of markup on the component (8% on the weighted price), or about $0.40 after the same handling cost. A 3% fee leaves it with $0.0525. Without a better fee or another concession, expect the Tier-1 to recover the lost margin elsewhere, for example through higher module prices or reduced cooperation. [Inference] This pattern is commonly reported, but its extent varies by relationship and market.

### Worked Example: Tier Metrics and Economics in Python

The first snippet compares physical and commercial tiers before and after nomination. Edge direction is supplier to buyer. The "after" network is a stylized consolidation. Behavior may vary slightly across `networkx` versions.

```python
import networkx as nx

def tiers(edges, focal="OEM"):
    G = nx.DiGraph(edges)  # edge direction: supplier -> buyer
    dist = nx.shortest_path_length(G, target=focal)
    return {n: d for n, d in dist.items() if n != focal}

def summary(t):
    return {
        "depth": max(t.values()),
        "avg_tier": round(sum(t.values()) / len(t), 2),
        "direct": sum(1 for d in t.values() if d == 1),
        "nodes": len(t),
    }

def hhi(shares):
    total = sum(shares)
    return sum((s / total) ** 2 for s in shares)

before_physical = [
    ("T1A", "OEM"), ("T1B", "OEM"), ("T1C", "OEM"),
    ("S_A", "T1A"), ("S_B", "T1B"), ("S_C", "T1C"),
    ("RM1", "S_A"), ("RM2", "S_B"), ("RM3", "S_C"),
]
after_physical = [
    ("T1A", "OEM"), ("T1B", "OEM"), ("T1C", "OEM"),
    ("NS", "T1A"), ("NS", "T1B"), ("NS", "T1C"),
    ("RM1", "NS"),
]
after_commercial = after_physical + [("NS", "OEM")]  # tripartite price/terms link

tp_b = tiers(before_physical)
tp_a = tiers(after_physical)
tc_a = tiers(after_commercial)

print("Before (physical):", summary(tp_b))
print("After (physical):", summary(tp_a))
print("After (commercial):", summary(tc_a))
decoupling = sum(tp_a[n] - tc_a[n] for n in tp_a) / len(tp_a)
print("Decoupling index:", round(decoupling, 2))
print("Nominee tier, physical vs commercial:", tp_a["NS"], tc_a["NS"])
print("HHI before:", round(hhi([200_000, 150_000, 100_000]), 3))
print("HHI after, single nominee:", round(hhi([450_000]), 3))
print("HHI after, 70/30 split:", round(hhi([70, 30]), 3))
```

**Output**

```text
Before (physical): {'depth': 3, 'avg_tier': 2.0, 'direct': 3, 'nodes': 9}
After (physical): {'depth': 3, 'avg_tier': 1.6, 'direct': 3, 'nodes': 5}
After (commercial): {'depth': 2, 'avg_tier': 1.2, 'direct': 4, 'nodes': 5}
Decoupling index: 0.4
Nominee tier, physical vs commercial: 2 1
HHI before: 0.358
HHI after, single nominee: 1.0
HHI after, 70/30 split: 0.58
```

**Interpretation:** physical depth stays at 3, but the nominee moves from physical Tier-2 to commercial Tier-1, and the OEM's direct commercial relationships rise from 3 to 4. The drop in physical average tier from 2.0 to 1.6 comes from consolidating several sources into one, not from directed buy itself. The decoupling index of 0.4 isolates the commercial effect. Concentration rises from an HHI of 0.358 to 1.0, or 0.58 with a 70/30 dual-source split.

The second snippet reproduces the economics.

```python
vols = {"A": 200_000, "B": 150_000, "C": 100_000}
price = {"A": 6.20, "B": 6.60, "C": 6.90}   # current Tier-2 price paid by each Tier-1
markup = 0.08            # Tier-1 markup on the component today
new_price, fee = 5.75, 0.03
handling_cost = 0.12     # Tier-1 cost per unit to buy, receive, hold, and pay
F, dL = 180_000, 75_000  # OEM governance cost and incremental expected disruption loss

V = sum(vols.values())
base_spend = sum(vols[k] * price[k] for k in vols)
base_embedded = base_spend * (1 + markup)
new_embedded = V * new_price * (1 + fee)
gross = base_embedded - new_embedded
net = gross - F - dL
unit_saving = gross / V
t1_before = base_spend * markup - V * handling_cost
t1_after = V * new_price * fee - V * handling_cost

print("Volume:", V)
print("Baseline embedded cost:", round(base_embedded))
print("Directed-buy cost:", round(new_embedded))
print("Gross saving:", round(gross))
print("Net annual benefit:", round(net))
print("Break-even volume:", round((F + dL) / unit_saving))
print("Tier-1 net margin change:", round(t1_after - t1_before))
print("Tier-1 break-even handling fee:", f"{handling_cost / new_price:.2%}")

for f in (0.02, 0.03, 0.05, 0.08):
    unit_cost = new_price * (1 + f)
    saving = base_embedded - V * unit_cost
    margin = new_price * f - handling_cost
    print(f"fee={f:.0%} oem_unit_cost={unit_cost:.4f} "
          f"oem_gross_saving={round(saving)} tier1_margin_per_unit={margin:.4f}")
```

**Output**

```text
Volume: 450000
Baseline embedded cost: 3153600
Directed-buy cost: 2665125
Gross saving: 488475
Net annual benefit: 233475
Break-even volume: 234915
Tier-1 net margin change: -155975
Tier-1 break-even handling fee: 2.09%
fee=2% oem_unit_cost=5.8650 oem_gross_saving=514350 tier1_margin_per_unit=-0.0050
fee=3% oem_unit_cost=5.9225 oem_gross_saving=488475 tier1_margin_per_unit=0.0525
fee=5% oem_unit_cost=6.0375 oem_gross_saving=436725 tier1_margin_per_unit=0.1675
fee=8% oem_unit_cost=6.2100 oem_gross_saving=359100 tier1_margin_per_unit=0.3400
```

Floating-point formatting may vary slightly by Python version and platform. The break-even volume assumes the unit saving holds at lower volume.

### Nominee Selection

#### Gating Criteria

Before scoring, a candidate must pass gating checks. Common gates are technical qualification, minimum capacity, sanctions and restricted-party screening, financial viability, and regulatory or certification requirements. Candidates that fail a gate are excluded rather than scored.

#### Weighted Scoring

$$S_j = \sum_{k} w_k\, s_{jk}, \qquad \sum_k w_k = 1$$

| Criterion | Weight | Candidate X | Candidate Y | Candidate Z |
| --- | --- | --- | --- | --- |
| Total cost | 0.35 | 4 | 5 | 3 |
| Quality performance | 0.25 | 5 | 3 | 4 |
| Capacity and delivery | 0.20 | 3 | 4 | 5 |
| Financial health | 0.10 | 4 | 3 | 5 |
| Compliance and sustainability | 0.10 | 4 | 3 | 4 |
| **Weighted score** | **1.00** | **4.05** | **3.90** | **3.95** |

Scores use a 1 to 5 scale. The ranking depends on the weights, so test sensitivity (for example, a higher cost weight lifts Candidate Y). A close result is a reason to qualify a second nominee rather than rely on a narrow ranking.

### Industry Patterns

| Sector | Typical Directed-Buy Pattern | Caveats |
| --- | --- | --- |
| Automotive | OEMs negotiate prices or supply for sub-tier steel, resin, semiconductors, and battery materials, often through resale or buy-sell programs with Tier-1 suppliers | Liability allocation for nominated parts and handling-fee disputes are recurring issues |
| Electronics manufacturing | OEMs negotiate component prices with AVL suppliers; contract manufacturers buy (buy-sell) or receive consigned parts | Authenticity, inventory ownership, and obsolescence need explicit terms |
| Aerospace and defense | Buyer-furnished or government-furnished equipment (engines, seats, avionics); customer-selected sub-tier suppliers | Long qualification cycles; the buyer carries interface and delivery risk |
| Apparel and footwear | Brands nominate fabric mills, trims, and component suppliers that cut-and-sew factories must use | Compliance and lead-time risk moves to the brand; the factory loses material-sourcing margin |
| Pharmaceuticals and medical devices | Designated sources for active ingredients or critical components, sometimes tied to regulatory filings | Changing a source may require regulatory notification or approval; rules vary by market |
| Construction and infrastructure | Nominated or named subcontractors selected by the employer or designers | Responsibility for delay and defects depends on the contract form and jurisdiction; some standard forms have moved away from nomination toward named specialists, so verify current terms |
| Energy and process plants | Owner-nominated vendors for critical equipment, and approved vendor lists for EPC contractors | Interface management among owner, EPC contractor, and vendor |
| Food and packaging | Brand-specified packaging or ingredients sourced from named suppliers | Co-packers lose purchasing leverage; supply-failure responsibility needs allocation |

### Decision Framework

**Kraljic matrix** refresher: it classifies purchased items on two axes, profit impact and supply risk, into non-critical, leverage, bottleneck, and strategic categories. It is a common starting point for choosing sourcing posture.

| Kraljic Category | Directed-Buy Posture |
| --- | --- |
| Strategic | Strong candidate for nomination with direct contract or tripartite agreement, dual sourcing where feasible |
| Bottleneck | Candidate for capacity-allocation agreements and consigned or directed supply; secure a second source |
| Leverage | Candidate for price-only directed buy or volume aggregation where margin stacking is large |
| Non-critical | Usually leave to Tier-1 or use an AVL; administrative cost exceeds benefit |

```mermaid
flowchart TD
    S["Candidate sub-tier part"] --> K{"Strategic, bottleneck, or high margin stacking?"}
    K -- "No" --> A["Leave sourcing to Tier-1<br/>Use AVL or catalog controls"]
    K -- "Yes" --> V{"Net benefit positive across volume range?<br/>Include governance and risk cost"}
    V -- "No" --> A
    V -- "Yes" --> T{"Will Tier-1 participate?<br/>Fee covers handling cost and margin loss"}
    T -- "No" --> R["Redesign terms<br/>Adjust fee, gainshare, or scope"]
    T -- "Yes" --> C{"Is single-source concentration acceptable?"}
    C -- "No" --> D["Dual nominee or secondary source<br/>Allocation rules"]
    C -- "Yes" --> L{"Can liability be allocated clearly?"}
    L -- "No" --> R
    L -- "Yes" --> G["Implement directed buy<br/>Tripartite agreement, data feeds, KPIs"]
    D --> G
    R --> V
    A --> M["Re-test at review cadence"]
    G --> M
```

### Governance, Contract, and Data Design

#### Tripartite Agreement Elements

- **Roles and flows:** who negotiates, who orders, who receives and inspects, who pays, who holds title and bears risk of loss at each step.
- **Pricing mechanism:** fixed schedule, index-linked formula, collar, review dates, and how aggregated volume is counted.
- **Handling fee:** rate, base, and what it covers (purchasing, receiving, inventory, payment risk, administration).
- **Payment terms:** terms for Tier-1 to nominee and OEM to Tier-1. Align them so the Tier-1 does not finance the part, or compensate it if it does. Check local rules on pay-when-paid clauses.
- **Quality and warranty allocation:** nominee responsible for part conformance, Tier-1 for integration, handling, and incoming inspection, OEM for specification errors.
- **Delay and shortage allocation:** who bears line-stoppage cost caused by the nominee, and how allocation works when capacity is short.
- **Capacity and forecast commitments:** reservation fees, take-or-pay, forecast horizons, and flexibility bands.
- **Engineering change control:** who may propose, approve, and pay for changes to the nominated part.
- **Continuity terms:** second-source rights, tooling ownership and access, last-time-buy rights, escrow, and step-in rights if the nominee becomes insolvent.
- **Flow-down and audit rights:** code of conduct, traceability, and audit access that bind the nominee directly.
- **Information firewalls:** controls on what pricing and volume information each Tier-1 can see about its competitors.
- **Exit terms:** notice, transition support, inventory buy-back, and treatment of open orders.

#### Illustrative Liability Allocation Matrix

This matrix is illustrative only; contract terms and governing law control.

| Failure Event | Typical Primary Responsibility | Common Supporting Clause |
| --- | --- | --- |
| Nominated part fails its specification | Nominee | Direct or tripartite warranty; OEM claim path |
| Defect not caught despite agreed incoming inspection | Shared (nominee and Tier-1) | Inspection scope and acceptance criteria |
| Tier-1 integration or handling damage | Tier-1 | Standard supplier warranty |
| Nominee late or short delivery halts the line | Nominee (to the extent contract allows) | Delay remedies, allocation rules, expedite cost sharing |
| Fault arises from the OEM's specification | OEM | Specification responsibility and change control |
| Consigned stock lost or damaged in Tier-1 custody | Tier-1 | Custody and insurance terms |
| Nominee insolvency | Commonly the OEM bears the time and sourcing cost | Second-source, tooling access, and step-in rights |

#### Illustrative Policy Record

```yaml
part: sensor-assembly-xyz
kraljic_class: strategic
model: buy_sell_directed
current_path: [source_a, tier1_a, oem]
target_path:
  primary:   [nominee_1, tier1_abc, oem]
  secondary: [nominee_2, tier1_abc, oem]   # qualified second source
pricing:
  mechanism: index_linked_with_collar
  base_price: 5.75
  fixed_share: 0.40
  index_threshold_pct: 3
  review_months: 12
handling:
  fee_pct_of_part_price: 3.0
  covers: [purchasing, receiving, inventory, payment]
allocation:
  rule: proportional_to_demand
  shortage_priority_override: oem_line_down_risk
constraints:
  max_share_single_nominee: 0.70
  min_qualified_sources: 2
  safety_stock_weeks: 4
governance:
  contract_type: tripartite
  quality_owner: nominee_for_part, tier1_for_integration
  review_cadence_days: 90
triggers:
  - nominee_otif_below_95_pct
  - effective_price_variance_over_2_pct
  - tier1_handling_cost_above_fee
```

#### Data and Systems

- **Price synchronization:** a controlled price file feeds the Tier-1 purchasing systems so purchase-order price, invoice price, and agreed price match (three-way match).
- **Part and supplier master data:** consistent part numbers and entity identifiers (for example, GS1 Global Location Numbers, Legal Entity Identifiers, or D-U-N-S numbers) across all three parties.
- **Forecast and shipment feeds:** EDI or API forecasts and advance shipping notices shared with both the Tier-1 and the nominee.
- **Traceability:** lot and serial genealogy, ideally with event-based standards such as GS1 EPCIS, so a nominee defect can be traced to affected modules.
- **Spend analytics:** separate tracking of nominee spend, handling fees, and variance against baseline.

#### Roles and Responsibilities

The matrix below is illustrative (R = Responsible, A = Accountable, C = Consulted, I = Informed).

| Activity | OEM Procurement | OEM Engineering and Quality | Tier-1 | Nominee | Legal and Finance |
| --- | --- | --- | --- | --- | --- |
| Nomination decision and qualification | A | R | C | C | C |
| Price and capacity negotiation | A/R | C | C | R | C |
| Tripartite agreement | C | C | C | C | A/R |
| Purchase order issuance | I | I | A/R | C | I |
| Incoming inspection | I | C | A/R | C | I |
| Part-defect escalation | C | A | R | R | I |
| Engineering change | C | A | R | R | I |
| Forecast sharing | A | C | R | R | I |
| Invoice, payment, and fee settlement | C | I | R | R | A |
| Performance review and audit | A | R | C | C | I |

### KPIs

| KPI | Definition | Desired Direction |
| --- | --- | --- |
| Effective price variance | Actual price paid versus agreed schedule | Near zero |
| Total cost of ownership | Part price, handling fee, logistics, inventory, quality, and coordination cost | Down |
| Realized saving versus plan | Net benefit actually achieved versus business case | At or above plan |
| Commercial depth and decoupling index | $t_c$ statistics and $DI$ | Commercial depth down |
| Nominee on-time in-full (OTIF) | Delivery performance of the nominee | Stable or up |
| Part defect rate (PPM) | Defective parts per million at incoming and in the field | Down |
| Dependence share and HHI | Share of volume through the largest nominee and $HHI$ | Within policy cap |
| Fill rate under allocation | Delivered share of demand during constrained periods | Up |
| Tier-1 handling cost versus fee | Actual handling cost per unit compared with the fee paid | Fee at or above cost |
| Forecast accuracy | Forecast versus actual demand shared with the nominee | Up |
| Change lead time | Days from engineering change request to implementation across all three parties | Down |
| Time-to-recover and time-to-survive | Days to restore a failed nominee; days operations continue without it | Recover down; survive up |
| Dispute and claim count | Open liability or fee disputes | Down |

### Risks, Failure Modes, and Anti-Patterns

- **Ignoring the Tier-1's economics.** A fee below the Tier-1's handling cost, or one that removes most of its margin, produces disengagement, hidden recovery through module price, or quality shortcuts.
- **Liability ambiguity.** Nominating a supplier without allocating responsibility for defects, delays, and integration issues leads to blame-shifting between the Tier-1 and the nominee.
- **Single-source concentration.** One nominee raises HHI and creates a single point of failure. Qualify a second source for strategic parts.
- **Price-only business case.** Comparing unit prices while ignoring governance, inventory, risk, and Tier-1 reaction overstates savings.
- **Price file drift.** Purchase-order prices diverge from the negotiated schedule, so savings leak or invoices are disputed.
- **Forecast mismatch.** The OEM forecasts to the nominee while Tier-1 build plans differ, creating shortages or excess stock and unclear responsibility for obsolescence.
- **Lost Tier-1 cost-reduction incentive.** The Tier-1 no longer benefits from reducing the part's cost. Gainshare or joint cost-reduction targets can restore it.
- **Capability gap.** The OEM lacks the resources to qualify, audit, and manage nominees at the added span.
- **Capacity conflicts.** Competing Tier-1 suppliers contest scarce nominee capacity without an agreed allocation rule.
- **Nominee hold-up.** After tooling and qualification investments, the nominee gains leverage at renewal. Tooling ownership, second-source rights, and price-review terms limit this.
- **Innovation loss.** Tier-1 integrators may stop contributing design improvements to a part they no longer control.
- **Competition-law exposure.** Information exchange among competing Tier-1 suppliers about prices or volumes can create risk. Use firewalls and legal review.
- **Over-nomination.** Applying directed buy to low-value parts adds administration that exceeds the saving.
- **Reversibility ignored.** Programs can be unwound, so define exit and re-test triggers up front.

### Legal, Regulatory, and Constraint Considerations

Rules vary by jurisdiction and change over time, so verify current status before relying on any of them.

- **Competition and antitrust law:** vertical arrangements, joint purchasing, and exchange of pricing information among competing suppliers can be sensitive. Take legal advice on structure and information flows.
- **Public procurement law:** public purchasers in some regimes must avoid naming a specific make or source unless justified, typically with an "or equivalent" provision. Verify local rules.
- **Construction law:** the effects of nominated or named subcontractors on liability, extensions of time, and payment depend on the contract form and jurisdiction, and some regimes include statutory payment protections for subcontractors.
- **Product liability and warranty law:** allocation between contracting parties does not remove statutory liability to end customers.
- **Customs, tax, and importer of record:** who buys and who takes title can change duty, tax, and compliance responsibility, particularly for cross-border consigned goods.
- **Sanctions and export controls:** nominating a foreign source requires screening and may create licensing duties.
- **Regulated-industry change control:** where qualified sources are named in regulatory filings, changing or adding a nominee may require notification or approval.
- **Supply chain due diligence and traceability laws:** a direct commercial link to a sub-tier supplier can support due diligence duties. These laws generally require visibility, not a specific structure.

### Emerging Developments

- **Direct allocation agreements for scarce inputs:** focal firms increasingly sign capacity or offtake agreements with chip, battery-material, and critical-mineral producers, with Tier-1 suppliers purchasing under those terms. Arrangements and terms change quickly.
- **Data spaces and digital product passports:** standardized, permissioned data exchange across tiers can give the focal firm direct sub-tier data without moving the physical flow. Verify current scope and adoption before relying on them.
- **Control towers and digital twins:** simulation of nominee, allocation, and disruption scenarios before committing.
- **Should-cost modeling and analytics:** cost-driver models support price negotiation with nominees. [Inference] Accuracy depends on the quality of input data and the product's complexity.
- **Smart contracts and automated price files:** programmatic price updates and payment triggers may reduce price file drift. [Speculation] Adoption in supplier contracts remains limited and varies by sector.
- **Trade-policy-driven nomination:** tariffs and origin rules can push focal firms to nominate compliant-origin sources for sub-tier parts.

**Key Points**

- Directed buy separates commercial tier from physical tier: the focal firm negotiates with the nominee while the Tier-1 keeps purchasing, receiving, and integration roles.
- The business case rests on aggregated volume, removed Tier-1 markup, capacity security, and direct visibility, weighed against governance cost, concentration risk, and Tier-1 reaction.
- A material part of the saving can come from Tier-1 margin rather than lower supplier price (about 32% in the worked example), so the handling fee must cover Tier-1 costs and the program should address Tier-1 incentives.
- Break-even volume and break-even price are sensitive to the negotiated price, governance cost, and assumed incremental risk, so use ranges.
- Contract design decides outcomes: tripartite roles, warranty and delay allocation, allocation rules, change control, continuity rights, and exit terms.
- Concentration needs active management through dual nominees, allocation rules, and monitoring of HHI.
- Legal constraints (competition, procurement, construction, tax, and regulated-industry rules) can restrict or reshape nomination.

**Conclusion**

Directed buy and nominated supplier models let a focal firm exert commercial control over sub-tier parts without taking on the physical flow. They suit strategic or high-leverage parts where aggregation, capacity security, or technology control outweigh the added governance and concentration risk. Effective programs quantify net benefit with sensitivity ranges, test whether the Tier-1 will participate under the proposed fee, allocate liability explicitly in a tripartite agreement, plan for capacity allocation and continuity, synchronize price and forecast data across all three parties, and revisit the structure as volume, risk, and regulation change. For low-value or low-risk parts, leaving sourcing to the Tier-1 under an approved supplier list is usually more efficient.

**Related Topics**

- Tier compression and flattening strategies
- Disintermediation and reintermediation dynamics
- Tripartite agreement and supply contract design
- Kraljic portfolio analysis and supplier segmentation
- Consigned inventory and free-issue material management
- Supplier selection, qualification, and scorecards
- Capacity allocation and shortage management
- Buyer-furnished and government-furnished equipment
- Nominated and named subcontractors in construction
- Index-linked pricing and commodity pass-through clauses
- Supplier concentration and resilience metrics
- Competition law and information exchange in multi-tier supply chains