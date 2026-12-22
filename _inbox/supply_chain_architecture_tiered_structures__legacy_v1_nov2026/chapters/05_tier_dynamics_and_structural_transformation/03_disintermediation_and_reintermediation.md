## Disintermediation and Reintermediation


### Introduction and Scope

A **tiered supply structure** organizes suppliers by transactional distance from a focal firm (an OEM, brand owner, or retailer). Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on to the source. An **intermediary** is a firm that mediates exchange between a buyer and a seller by performing one or more functions: matching, aggregation, inventory holding, financing, logistics, quality assurance, or compliance.

**Disintermediation** removes or bypasses an intermediary so that buyer and seller transact directly. **Reintermediation** is the emergence or reinsertion of intermediaries after a bypass, usually of a different type, such as digital platforms, aggregators, logistics integrators, financiers, or data and compliance brokers. Together they form a cycle that repeatedly reshapes tier structure.

**Tier compression** is the reduction of sequential intermediary layers between a focal firm and the source of a good or service. Disintermediation is one of its principal levers, and reintermediation is a main reason compression is often partial or temporary.

This topic covers definitions, intermediary functions, drivers, patterns, theory, quantitative models, worked examples, governance, legal constraints, and failure modes. Dollar figures and probabilities are stylized for illustration. Actual outcomes vary with industry, contracts, jurisdiction, and market conditions. Nothing here is legal advice.

### Core Definitions and Terminology

| Term | Definition | Effect on Tier Depth | Typical Effect on Visibility |
| --- | --- | --- | --- |
| Intermediary | Firm that mediates exchange by performing one or more functions between buyer and seller | Adds a hop | Neutral to negative |
| Disintermediation | Removal or bypass of an intermediary so buyer and seller transact directly | Decreases | Increases (direct data) |
| Partial disintermediation (dual channel) | Some volume flows direct while the rest stays intermediated | Decreases for part of the flow | Mixed |
| Unbundling | Splitting an intermediary's functions and sourcing each separately | Neutral | Mixed; coordination load rises |
| Reintermediation | Emergence or reinsertion of intermediaries, often of a new type, after a bypass | Increases or neutral | Varies |
| Cybermediary / platform | Digital intermediary that matches, transacts, and holds data | Adds a transactional hop; may add no physical hop | Platform holds the data |
| Countermediation | An incumbent intermediary or producer builds its own digital intermediary to counter bypass | Varies | Varies |
| Platform leakage (circumvention) | Parties matched by a platform transact off-platform to avoid its fees | Reduces platform's role | Platform loses visibility |
| Multi-homing | Using several platforms or channels at once | Varies | Fragmented |
| Directed buy | Focal firm negotiates price, terms, or supplier selection for a lower-tier part while a higher-tier supplier buys and assembles it | Commercial layer only | Increases |
| GMV and take rate | Gross merchandise value, and the share of GMV a platform retains | Not applicable | Not applicable |
| Seller of record | The legal entity that sells the goods and bears related obligations | Not applicable | Not applicable |

**Key Points**

- Disintermediation removes a firm, not the functions that firm performed. Each function must be reassigned, replaced, or deliberately dropped. This long-standing channel-management principle explains why reintermediation recurs.
- A **transactional hop** (a contract or invoice relationship) is different from a **physical hop** (goods change custody). An agent or marketplace can add a transactional hop while goods ship directly from producer to buyer.
- Depth and span are different quantities. Disintermediation usually lowers depth while raising the number of direct relationships the focal firm manages.

### Intermediary Functions: The Unit of Analysis

| Function | Typical Holder in an Intermediated Chain | Replacement After Bypass | Replacement via Reintermediation |
| --- | --- | --- | --- |
| Search and matching | Agent, distributor, broker | Procurement team, supplier qualification | Marketplace, sourcing platform |
| Aggregation and assortment | Distributor, wholesaler | Blanket orders, consolidated contracts | Aggregator, catalog or punch-out platform |
| Breaking bulk | Distributor | Larger order lots, buyer-side repackaging | Fulfillment provider |
| Buffer inventory | Distributor | Buyer safety stock, vendor-managed inventory, consignment | Third-party warehouse, aggregator stock |
| Logistics and customs | Forwarder, trading company | In-house logistics, customs broker | Third-party or fourth-party logistics |
| Credit and financing | Distributor, Tier-1 | Direct payment terms, supply chain finance | Financier, embedded platform finance |
| Quality assurance | Distributor, agent | Buyer audits, incoming inspection | Inspection and certification firms |
| Risk bearing (demand, credit, obsolescence) | Distributor | Buyer or producer contract terms | Insurance, platform guarantees |
| Price discovery | Broker, trader | Direct negotiation, index-linked pricing | Auctions, marketplace price signals |
| Trust and dispute resolution | Reputation of intermediary | Contracts, direct audits | Escrow, ratings, platform arbitration |
| Compliance (origin, sanctions, product safety) | Importer of record, distributor, agent | Internal trade compliance | Compliance brokers, traceability platforms |
| After-sales service and returns | Distributor | Direct service organization | Service provider networks |

### Why Intermediaries Form, Disappear, and Return

**Transaction cost economics (TCE)** compares the cost of using a market, intermediary, or internal hierarchy for each function. An intermediary persists while its cost (margin plus delay plus opacity) is lower than the cost to the buyer or producer of performing the same function. Disintermediation happens when that inequality reverses. Reintermediation happens when the bypassing party finds the functions costly, risky, or hard to scale.

#### Drivers of Disintermediation

- **Margin pressure:** large markups on value-add that is no longer needed.
- **Lower transaction costs:** digital connectivity (EDI, APIs, portals, e-procurement) reduces search, negotiation, and monitoring cost.
- **Buyer scale:** high-volume buyers can absorb fixed costs of direct relationships.
- **Control and visibility:** need for traceability, allocation priority, technical collaboration, and direct demand or sell-through data.
- **Disruption experience:** shortages expose how little a buyer knows or controls beyond its immediate intermediary.
- **Regulatory traceability:** due diligence and origin-tracing duties favor direct relationships or direct data access.
- **Producer motives:** producers pursue direct-to-customer models to capture margin, brand control, and customer data.

#### Drivers of Reintermediation

- **Complexity and scale limits:** direct management of many small suppliers or customers exceeds organizational capacity.
- **Search-cost explosion:** more available suppliers means more qualification effort, which creates demand for curators and matchers.
- **Trust deficits:** unfamiliar counterparties need reputation, escrow, or certification.
- **Specialization:** logistics, customs, financing, and compliance are cheaper when pooled.
- **Risk transfer:** firms pay intermediaries to absorb inventory, credit, or regulatory risk.
- **Network effects:** platforms become more valuable as participation grows, which makes bypassing them costly. This is the logic of two-sided markets (Rochet and Tirole, 2003).
- **Regulatory and trade-policy complexity:** new rules and tariffs create demand for brokers, importers of record, and compliance services.

### Intermediary Business Models and Their Tier Effects

These are common patterns. Contract terms vary and can change which party takes title or bears risk.

| Model | Takes Title? | Bears Inventory Risk? | Typical Seller of Record | Adds Physical Hop? | Adds Transactional Hop? |
| --- | --- | --- | --- | --- | --- |
| Merchant distributor / wholesaler | Yes | Yes | Distributor | Yes | Yes |
| Agent / broker | No | No | Producer | No (goods ship direct) | Yes (commission relationship) |
| Marketplace (agency model) | No | No, unless fulfillment is used | Third-party seller | Depends on fulfillment | Yes (platform contract) |
| Marketplace with fulfillment | No | Partly (custody, not title) | Third-party seller | Yes | Yes |
| Aggregator / reseller | Yes | Yes | Aggregator | Yes | Yes |
| Third-party / fourth-party logistics | No | Custody only | Not applicable | Yes | Yes |
| Financial intermediary (factoring, reverse factoring) | No | Credit risk | Not applicable | No | Payment hop |
| Data / compliance intermediary | No | No | Not applicable | No | Information hop |

### Structural Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-label="Intermediation, disintermediation, and reintermediation (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Intermediation, Disintermediation, and Reintermediation (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Intermediation Cycle: Three Structures (svg_diagram)</text>
<text x="15" y="62" font-weight="bold" fill="#111111">A. Intermediated chain</text>
<text x="15" y="80" fill="#333333">Distributor performs the functions</text>
<rect x="300" y="50" width="130" height="44" rx="4" fill="#9dc3e6" />
<text x="365" y="76" text-anchor="middle" fill="#111111">Producer</text>
<rect x="470" y="50" width="130" height="44" rx="4" fill="#fdebd0" stroke="#c77c00" />
<text x="535" y="76" text-anchor="middle" fill="#111111">Distributor</text>
<rect x="640" y="50" width="130" height="44" rx="4" fill="#1f4e79" />
<text x="705" y="76" text-anchor="middle" fill="#ffffff">Buyer</text>
<line x1="432" y1="72" x2="468" y2="72" stroke="#555555" marker-end="url(#arrI)" />
<line x1="602" y1="72" x2="638" y2="72" stroke="#555555" marker-end="url(#arrI)" />
<text x="300" y="116" fill="#333333">Bundled: aggregation, buffer stock, credit, local service. Margin added on price.</text>
<text x="15" y="152" font-weight="bold" fill="#111111">B. Disintermediated</text>
<text x="15" y="170" fill="#333333">Buyer absorbs the functions</text>
<rect x="300" y="140" width="130" height="44" rx="4" fill="#9dc3e6" />
<text x="365" y="166" text-anchor="middle" fill="#111111">Producer</text>
<rect x="470" y="140" width="200" height="44" rx="4" fill="#fadbd8" stroke="#c0392b" />
<text x="570" y="160" text-anchor="middle" fill="#111111">Buyer</text>
<text x="570" y="176" text-anchor="middle" fill="#111111">(inventory, credit, QA, compliance)</text>
<line x1="432" y1="162" x2="468" y2="162" stroke="#555555" marker-end="url(#arrI)" />
<text x="300" y="206" fill="#333333">Margin removed, but buyer adds fixed and variable cost. Depth falls by one hop.</text>
<text x="15" y="242" font-weight="bold" fill="#111111">C. Reintermediated</text>
<text x="15" y="260" fill="#333333">New intermediary type emerges</text>
<rect x="300" y="230" width="130" height="44" rx="4" fill="#9dc3e6" />
<text x="365" y="256" text-anchor="middle" fill="#111111">Producer</text>
<rect x="470" y="230" width="130" height="44" rx="4" fill="#d5f5e3" stroke="#1e8449" />
<text x="535" y="250" text-anchor="middle" fill="#111111">Platform /</text>
<text x="535" y="266" text-anchor="middle" fill="#111111">aggregator</text>
<rect x="640" y="230" width="130" height="44" rx="4" fill="#1f4e79" />
<text x="705" y="256" text-anchor="middle" fill="#ffffff">Buyer</text>
<line x1="432" y1="252" x2="468" y2="252" stroke="#555555" marker-end="url(#arrI)" />
<line x1="602" y1="252" x2="638" y2="252" stroke="#555555" marker-end="url(#arrI)" />
<line x1="535" y1="274" x2="440" y2="290" stroke="#c77c00" stroke-dasharray="4 3" />
<line x1="535" y1="274" x2="570" y2="290" stroke="#c77c00" stroke-dasharray="4 3" />
<line x1="535" y1="274" x2="700" y2="290" stroke="#c77c00" stroke-dasharray="4 3" />
<rect x="380" y="290" width="120" height="28" rx="4" fill="#fff8e1" stroke="#c77c00" />
<text x="440" y="308" text-anchor="middle" font-size="11" fill="#111111">Payments, finance</text>
<rect x="510" y="290" width="120" height="28" rx="4" fill="#fff8e1" stroke="#c77c00" />
<text x="570" y="308" text-anchor="middle" font-size="11" fill="#111111">Logistics (3PL, 4PL)</text>
<rect x="640" y="290" width="120" height="28" rx="4" fill="#fff8e1" stroke="#c77c00" />
<text x="700" y="308" text-anchor="middle" font-size="11" fill="#111111">Compliance, data</text>
<text x="300" y="340" fill="#333333">Functions return as services. Hops can rise again, with new fees and dependency.</text>
<rect x="15" y="355" width="870" height="62" rx="6" fill="#f7f7f7" stroke="#cccccc" />
<text x="30" y="377" fill="#111111">Cycle: cost and visibility pressure -&gt; bypass -&gt; orphaned functions -&gt; new intermediary type -&gt; fees and dependence -&gt; renewed pressure</text>
<text x="30" y="397" fill="#333333">Legend: orange = incumbent intermediary | red outline = buyer absorbing functions | green = new platform intermediary</text>
</svg>

### The Disintermediation–Reintermediation Cycle

```mermaid
flowchart TD
    A["Intermediated chain<br/>Functions bundled in intermediary"] --> B{"Pressure to bypass?<br/>Margin, visibility, control, lower transaction cost"}
    B -- "Yes" --> C["Disintermediation<br/>Direct contract, D2C, directed buy"]
    B -- "No" --> A
    C --> D["Orphaned functions<br/>Inventory, credit, QA, compliance, search"]
    D --> E{"Can buyer or producer perform functions at lower cost?"}
    E -- "Yes" --> F["Stable direct structure<br/>Partial or full bypass"]
    E -- "No" --> G["Reintermediation<br/>Platform, aggregator, 3PL, finance, compliance broker"]
    C --> H["Countermediation<br/>Incumbent builds its own digital channel"]
    H --> G
    G --> I["New dependency and fees<br/>Concentration, data control, take-rate drift"]
    I --> B
    F --> J["Re-test when scale, risk, or regulation changes"]
    J --> B
```

Foundational literature includes work on middlemen (Rubinstein and Wolinsky, 1987), market microstructure and intermediation (Spulber, 1996), buyer search costs in electronic markets (Bakos, 1997), cybermediaries (Sarkar, Butler, and Steinfield, 1995), and the intermediation, disintermediation, and reintermediation cycle (Chircu and Kauffman, 1999). Verify citations before formal use.

### Patterns of Disintermediation

#### Direct Sourcing (Supply-Side Bypass)

- **Mechanism:** a buyer contracts directly with the producer and bypasses a distributor, agent, or trading company.
- **Fits when:** the intermediary's margin is large relative to its value-add and the buyer has the volume and capability to transact directly.
- **Benefits:** margin removal, direct technical contact, and commonly (not universally) better allocation priority in shortages.
- **Risks:** minimum order quantities, loss of buffer stock and credit terms, added procurement workload, and loss of the intermediary's local compliance role.

#### Directed Buy (Commercial Bypass)

- **Mechanism:** the focal firm negotiates price, capacity, or supplier choice for a lower-tier component, while a higher-tier supplier still buys and assembles it.
- **Effect:** commercial depth falls while physical flow often stays deep.
- **Risks:** ambiguous warranty liability for nominated parts, handling fees, and reduced Tier-1 incentive to reduce cost.

#### Direct-to-Consumer and Direct-to-Customer Models

- **Mechanism:** a producer or brand sells to end customers and bypasses wholesalers and retailers.
- **Effect:** captures margin and customer data but transfers fulfillment, returns, and demand-risk functions to the producer.
- **Constraint:** channel conflict with existing distributors and, in some sectors, dealer or franchise laws that restrict direct sales.

#### Document and Process Disintermediation

- **Mechanism:** electronic transferable records and digital trade documents reduce reliance on paper handling by couriers and document intermediaries. Examples include the UNCITRAL Model Law on Electronic Transferable Records (2017) and the UK Electronic Trade Documents Act 2023.
- **Caveat:** legal recognition and industry adoption vary by jurisdiction and trade lane.

#### Vertical Integration

- **Mechanism:** the focal firm or a Tier-1 supplier acquires or builds the upstream or downstream capability, replacing a market transaction with an internal one.
- **Risks:** capital intensity and capability gaps.

#### Platform Leakage (Disintermediating the Platform)

- **Mechanism:** after a platform makes the match, repeat counterparties move transactions off-platform to avoid fees.
- **Platform countermeasures:** anti-circumvention clauses, bundling of payments, escrow, insurance, logistics, and financing so that leaving costs more than the fee saved, and restricting direct contact details before payment.
- **Note:** some platform rules on steering and anti-circumvention are subject to regulatory scrutiny in certain jurisdictions.

### Patterns of Reintermediation

#### Marketplaces and Sourcing Platforms

- **Mechanism:** digital matching with ratings, escrow, and transaction tooling lowers search and trust costs.
- **Effect:** can replace agent and trader layers but introduces fees, rules, data control, and dependency.

#### Aggregators and Consolidators

- **Mechanism:** an aggregator buys from many small producers and sells standardized volume to larger buyers (or the reverse).
- **Effect:** restores aggregation and assortment functions with a different cost structure.

#### Logistics Integrators (Third-Party and Fourth-Party Logistics)

- **Mechanism:** specialists coordinate transport, warehousing, customs, and multi-carrier management after shippers bypass forwarders or distributors.
- **Risk:** handoff errors, unclear custody, and double brokering (a recognized freight fraud and risk pattern in which a contracted party re-brokers a load to an undisclosed carrier).

#### Financial Intermediaries

- **Mechanism:** reverse factoring, dynamic discounting, and embedded platform finance replace the credit function of the removed intermediary.
- **Effect:** relieves supplier working capital but adds a financing spread and can mask supplier distress in reported metrics.

#### Compliance, Certification, and Traceability Intermediaries

- **Mechanism:** inspection firms, certification bodies, customs brokers, and traceability platforms replace the compliance function of agents and importers.
- **Risk:** reliance on third-party attestations without direct audit rights.

#### Data and Visibility Intermediaries

- **Mechanism:** control-tower, risk-monitoring, and multi-tier mapping providers give focal firms sub-tier visibility without altering physical flows.
- **Risk:** dependency on the provider's data coverage and quality.

#### Countermediation

- **Mechanism:** incumbent distributors build their own e-commerce and procurement-integration channels. Producers sometimes operate or sponsor their own marketplaces.
- **Effect:** the intermediary role persists in digital form and often adds services that bypassing parties still need.

#### Agentic and Automated Procurement

- **Mechanism:** software agents that search, compare, and transact on behalf of buyers could create a new matching layer or reduce the need for human-operated ones.
- **Status:** [Speculation] The effect on tier structure is not yet established. Intermediary roles may shift to whoever controls the agent platform and its data.

### Quantitative Foundations

#### Graph Representation

Model the network as a directed graph $G = (V, E)$ where an edge $(u, v)$ means $u$ supplies $v$, and $f$ is the focal firm. The shortest-path tier of node $v$ is $t(v) = d(v, f)$. Depth is $D = \max_v t(v)$.

Disintermediating intermediary $i$ with suppliers $U$ and customers $W$ replaces the edges $(u, i)$ and $(i, w)$ with $(u, w)$. The shortest-path tier of upstream nodes falls by 1 where no alternative shorter path exists. Reintermediation by a hub $h$ connecting a set of producers $U'$ to a set of buyers $W$ adds 1 to the path length for those flows.

**Betweenness centrality** measures how much traffic passes through an intermediary:

$$C_B(i) = \sum_{s \ne i \ne t} \frac{\sigma_{st}(i)}{\sigma_{st}}$$

Here $\sigma_{st}$ is the number of shortest paths from $s$ to $t$ and $\sigma_{st}(i)$ is the number of those passing through $i$. High betweenness signals dependence and bypass opportunity. A simpler **dependence share** is the fraction of total spend routed through the intermediary.

#### Bilateral Links Versus Hub Links

If $m$ producers must each reach $n$ buyers, fully bilateral connections number $mn$. A single hub needs $m + n$. With $m = 50$ and $n = 200$: 10,000 bilateral links versus 250 hub links, a 40-fold reduction. This is the structural basis for marketplaces and aggregators. The model assumes every buyer needs access to every producer and each link has comparable cost. Real networks are sparser, so the advantage is smaller in practice.

#### Markup Versus Margin

If an intermediary adds markup $m$ to its purchase price $p_0$, its gross margin as a share of its selling price is:

$$\frac{m}{1 + m}$$

A 15% markup corresponds to a gross margin of $0.15 / 1.15 \approx 13.0\%$ of the selling price. Comparing a distributor's markup to a platform's take rate requires converting both to the same base.

#### Bypass Break-Even Volume

Let $p_0$ be the producer's direct price, $m$ the intermediary's markup, $v$ the buyer's added variable cost per unit of absorbing the functions (carrying cost, handling, extra freight, payment processing), and $F$ the buyer's added fixed annual cost (procurement staff, systems, quality, compliance). Annual volume is $V$. Direct sourcing wins when:

$$V\,(p_0 m - v) > F \quad \Rightarrow \quad V^* = \frac{F}{p_0 m - v}, \quad p_0 m > v$$

Adding an expected-loss differential $\Delta L$ for the added risk of direct operation:

$$V^* = \frac{F + \Delta L}{p_0 m - v}$$

With $p_0 = \$20$, $m = 15\%$ (so $p_0 m = \$3.00$), $v = \$1.20$, and $F = \$900{,}000$:

$$V^* = \frac{900{,}000}{3.00 - 1.20} = 500{,}000 \text{ units per year}$$

| Added Variable Cost $v$ | Break-Even $V^*$ (units per year) |
| --- | --- |
| $0.80 | 409,091 |
| $1.20 | 500,000 |
| $1.80 | 750,000 |
| $2.40 | 1,500,000 |

With an expected-loss differential of $150,000 and $v = \$1.20$, $V^* = 1{,}050{,}000 / 1.80 \approx 583{,}333$. The break-even volume is much more sensitive to $v$ than to modest changes in $F$, so estimating the absorbed variable cost carefully matters most.

#### Unbundling Condition

A buyer may keep an intermediary for some functions and source others separately. Full unbundling pays when the sum of separately sourced function costs plus the coordination cost is below the intermediary's bundled margin:

$$\sum_{f \in \mathcal{F}} c_f + C_{coord} < M$$

Here $c_f$ is the cost of obtaining function $f$ by the cheapest alternative route (internal or external), $C_{coord}$ is the added cost of managing several providers, and $M$ is the intermediary's margin. Coordination cost is the term most often underestimated.

#### Risk Pooling and Inventory

An intermediary serving $n$ buyers with independent demand of daily standard deviation $\sigma$ can hold pooled safety stock. With service factor $z$ and lead time $L$:

$$SS_{ind} = n \, z \, \sigma \sqrt{L}, \qquad SS_{pool} = z \, \sigma \sqrt{n L}, \qquad \frac{SS_{pool}}{SS_{ind}} = \frac{1}{\sqrt{n}}$$

With $z = 1.65$, $\sigma = 40$ units per day, $L = 10$ days, and $n = 16$: individual stocks sum to about 3,339 units, while pooled stock is about 835 units, a 75% reduction. A buyer that bypasses the distributor therefore holds roughly four times its share of pooled stock. At $20 per unit this is small, but it can dominate for high-value or highly variable items. Correlated demand across buyers reduces the pooling benefit, so this is an upper bound.

#### Effective Platform Take Rate

Platform costs often include several components. Suppose a platform charges 8% referral fees, 2.5% payment processing, and 4% advertising spend, all as a share of GMV:

$$\tau_{eff} = 0.08 + 0.025 + 0.04 = 0.145$$

The seller keeps $1 - 0.145 = 85.5\%$ of GMV. As a markup on the seller's net, this equals $0.145 / 0.855 \approx 17.0\%$, which is higher than a 15% distributor markup even though the headline fee looks lower. The comparison depends on which functions each option bundles. A platform that provides no inventory holding or credit delivers fewer functions per dollar.

#### Platform Leakage Incentive

A matched pair has an incentive to move off-platform when the present value of avoided fees exceeds the cost of losing the platform's ongoing services:

$$\sum_{t=1}^{T} \frac{\tau \cdot GMV_t}{(1 + r)^t} > C_{bypass}$$

With $\tau = 10\%$, annual GMV of $200,000, $T = 3$ years, and $r = 10\%$:

$$20{,}000 \times \left(\tfrac{1}{1.1} + \tfrac{1}{1.21} + \tfrac{1}{1.331}\right) \approx \$49{,}737$$

If the pair values escrow, dispute handling, insurance, and financing at less than about $49,700 over the horizon, leakage is rational. Platforms respond by raising $C_{bypass}$ through bundled services.

#### Intermediary Concentration

The Herfindahl–Hirschman Index over spend shares $s_i$ is:

$$HHI = \sum_i s_i^2$$

Five equal distributors give $HHI = 5 \times 0.2^2 = 0.20$. After a platform captures 70% of spend and four others share 7.5% each, $HHI = 0.49 + 4 \times 0.075^2 = 0.5125$. Reintermediation can reduce the number of layers while raising dependence on a single dominant one.

#### Bullwhip and Direct Demand Visibility

The **bullwhip effect** is the amplification of order variability as orders move upstream. For one stage using an order-up-to policy with a $p$-period moving-average forecast and lead time $L$, the order-variance amplification has this lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

The bound assumes stationary independent demand and a specific policy, and real amplification varies. Disintermediation gives the producer direct sell-through data, which can reduce demand-signal distortion. Reintermediation by a data-sharing platform can deliver a similar effect without removing the physical intermediary.

#### Net Benefit of an Intermediary

$$\Delta NB_{int} = S_{func} + S_{search} + S_{risk} - M - C_{lead} - C_{vis} - C_{dep}$$

| Term | Meaning |
| --- | --- |
| $S_{func}$ | Savings from functions the intermediary performs (aggregation, inventory, logistics, financing) |
| $S_{search}$ | Savings in search, qualification, and matching cost |
| $S_{risk}$ | Value of risk absorbed (demand, credit, compliance) |
| $M$ | Intermediary margin, commission, or take |
| $C_{lead}$ | Carrying cost of added lead time |
| $C_{vis}$ | Cost of restoring visibility lost through the layer |
| $C_{dep}$ | Expected cost of dependence and lock-in (fee drift, rule changes, data control) |

Retain or add the intermediary when $\Delta NB_{int} > 0$ and risk constraints hold, such as maximum dependence share and minimum number of qualified alternatives.

### Worked Example: Channel Choice by Volume

**Example**

A buyer needs a component whose producer price is $20.00. Three channels are available:

| Channel | Unit Price | Added Variable Cost per Unit | Fixed Cost per Year | Notes |
| --- | --- | --- | --- | --- |
| Distributor | $23.00 | $0.00 | $0 | $20.00 × 1.15; functions bundled |
| Direct | $20.00 | $1.20 | $900,000 | Buyer absorbs inventory, QA, procurement, compliance |
| Platform / aggregator | $21.60 | $0.60 | $150,000 | 8% aggregator markup; some functions retained by buyer |

Total annual cost is $V(p + v) + F$.

| Annual Volume | Distributor | Direct | Platform | Lowest |
| --- | --- | --- | --- | --- |
| 100,000 | $2,300,000 | $3,020,000 | $2,370,000 | **Distributor** |
| 200,000 | $4,600,000 | $5,140,000 | $4,590,000 | **Platform** |
| 400,000 | $9,200,000 | $9,380,000 | $9,030,000 | **Platform** |
| 800,000 | $18,400,000 | $17,860,000 | $17,910,000 | **Direct** |
| 1,000,000 | $23,000,000 | $22,100,000 | $22,350,000 | **Direct** |

**Crossover volumes** (units per year), from setting two total-cost lines equal:

- Distributor versus platform: $V = 150{,}000 / 0.80 = 187{,}500$
- Distributor versus direct: $V = 900{,}000 / 1.80 = 500{,}000$
- Platform versus direct: $V = 750{,}000 / 1.00 = 750{,}000$

**Interpretation:** the distributor is cheapest at low volume, the platform in the mid-range, and direct sourcing at high volume. A buyer that grows through these ranges would move through all three structures. The model is stylized. It ignores risk, service levels, switching cost, and the possibility that platform fees rise after lock-in ([Inference] fee drift is a commonly cited concern but varies by platform and market).

### Worked Example: Computing Channel Crossovers and Hub Effects in Python

The first snippet reproduces the channel table and crossover points. The second compares bilateral and hub link counts and intermediary concentration. Floating-point formatting may vary slightly by Python version and platform.

```python
channels = {
    "Distributor": {"p": 23.00, "v": 0.00, "F": 0},
    "Direct":      {"p": 20.00, "v": 1.20, "F": 900_000},
    "Platform":    {"p": 21.60, "v": 0.60, "F": 150_000},
}

def total_cost(name, volume):
    c = channels[name]
    return volume * (c["p"] + c["v"]) + c["F"]

def crossover(a, b):
    ca, cb = channels[a], channels[b]
    slope_gap = (ca["p"] + ca["v"]) - (cb["p"] + cb["v"])
    return (cb["F"] - ca["F"]) / slope_gap

for v in (100_000, 200_000, 400_000, 800_000, 1_000_000):
    costs = {k: round(total_cost(k, v)) for k in channels}
    best = min(costs, key=costs.get)
    print(v, costs, "->", best)

print("Distributor vs Direct:  ", round(crossover("Distributor", "Direct")))
print("Distributor vs Platform:", round(crossover("Distributor", "Platform")))
print("Platform vs Direct:     ", round(crossover("Platform", "Direct")))
```

**Output**

```text
100000 {'Distributor': 2300000, 'Direct': 3020000, 'Platform': 2370000} -> Distributor
200000 {'Distributor': 4600000, 'Direct': 5140000, 'Platform': 4590000} -> Platform
400000 {'Distributor': 9200000, 'Direct': 9380000, 'Platform': 9030000} -> Platform
800000 {'Distributor': 18400000, 'Direct': 17860000, 'Platform': 17910000} -> Direct
1000000 {'Distributor': 23000000, 'Direct': 22100000, 'Platform': 22350000} -> Direct
Distributor vs Direct:   500000
Distributor vs Platform: 187500
Platform vs Direct:      750000
```

```python
def hhi(shares):
    total = sum(shares)
    return sum((s / total) ** 2 for s in shares)

before = [20, 20, 20, 20, 20]       # five distributors, equal share of spend (%)
after  = [70, 7.5, 7.5, 7.5, 7.5]   # one platform dominates

m, n = 50, 200
print("Bilateral links:", m * n)
print("Hub links:", m + n)
print("HHI before:", round(hhi(before), 4))
print("HHI after: ", round(hhi(after), 4))
```

**Output**

```text
Bilateral links: 10000
Hub links: 250
HHI before: 0.2
HHI after:  0.5125
```

**Interpretation:** the hub cuts connection count by a factor of 40, which explains why reintermediation by marketplaces is economically persistent. The same hub raises concentration from 0.20 to 0.5125, so reintermediation can trade fewer layers for higher dependence.

### Industry Patterns

| Sector | Disintermediation Pattern | Reintermediation Pattern | Caveats |
| --- | --- | --- | --- |
| Electronics components | Large buyers contract directly with manufacturers; directed buy of strategic parts | Authorized and independent distributors, brokers, and online component marketplaces | Independent brokers raise authenticity and counterfeit risk in shortages |
| Apparel and footwear | Direct factory sourcing that bypasses agents and trading companies | Sourcing platforms, compliance and inspection firms, consolidators | Compliance burden moves to the brand when agents are removed |
| Automotive | Directed buy of sub-tier components; direct agreements with chip and materials producers | Tier-1 module integrators, data spaces, logistics integrators | Liability allocation for nominated parts must be explicit |
| Food and agriculture | Direct trade and farm-to-retailer programs | Cooperatives, traders, aggregators, traceability platforms | Smallholder fragmentation raises direct-management cost |
| Pharmaceuticals and healthcare | Direct-to-pharmacy and direct-to-provider supply | Wholesalers, group purchasing organizations, specialty distributors | Regulated distribution and supply-chain-security rules vary by market |
| Freight and logistics | Shipper-carrier direct contracts | Digital freight brokers, forwarders, third-party and fourth-party logistics | Double brokering and unclear custody |
| Industrial MRO | Direct contracts for high-volume items | Distributors, punch-out catalogs, e-procurement aggregators | Transaction cost often exceeds margin savings for low-value items |
| Commodities and energy | Direct offtake and long-term supply agreements | Trading houses, exchanges, price-reporting and clearing intermediaries | Intermediaries provide financing, blending, and risk management |
| Consumer goods | Direct-to-consumer brand sales | Marketplaces, aggregators of marketplace sellers, fulfillment networks | Channel conflict and dependence on marketplace rules |

### Decision Framework

**Kraljic matrix** refresher: it classifies purchased items on two axes, profit impact and supply risk, into non-critical, leverage, bottleneck, and strategic categories. It is a common starting point for choosing channel posture.

| Kraljic Category | Disintermediation Posture | Reintermediation Posture |
| --- | --- | --- |
| Strategic | Strong candidate for direct contracts or directed buy, with sub-tier visibility | Retain specialist intermediaries for functions the buyer cannot economically perform |
| Bottleneck | Direct allocation agreements plus secondary sources | Keep a distributor or broker as a buffer and second channel |
| Leverage | Direct where margin stacking is large and alternatives exist | Marketplaces and competitive bidding are effective |
| Non-critical | Rarely worth the fixed cost of direct management | Catalogs, aggregators, and e-procurement reduce transaction cost |

```mermaid
flowchart TD
    S["Candidate intermediary or channel"] --> F{"Inventory the functions it performs"}
    F --> V{"Intermediary margin greater than cost of performing functions elsewhere?"}
    V -- "No" --> K["Retain intermediary<br/>Negotiate margin, improve visibility"]
    V -- "Yes" --> C{"Does buyer have scale and capability to transact directly?"}
    C -- "No" --> P["Reintermediate<br/>Platform, aggregator, 3PL, finance provider"]
    C -- "Yes" --> R{"Does direct model create unacceptable risk or channel conflict?"}
    R -- "Yes" --> D["Partial bypass<br/>Dual channel or unbundled functions"]
    R -- "No" --> X["Full bypass<br/>Direct contract or integration"]
    P --> L{"Dependence and lock-in acceptable?"}
    L -- "No" --> M["Multi-home across platforms<br/>Keep exit and portability rights"]
    L -- "Yes" --> G["Implement governance"]
    K --> G
    D --> G
    X --> G
    M --> G
    G --> E["Monitor KPIs and re-test at review cadence"]
```

### Implementation Roadmap

#### Step 1: Baseline and Function Inventory

- Map the current chain and record, for each intermediary, its spend share, margin, and the functions it performs.
- Distinguish transactional hops from physical hops.

#### Step 2: Quantify the Alternatives

- Estimate $V^*$, the multi-channel cost curves, and $\Delta NB_{int}$ with sensitivity ranges.
- Include risk and dependence costs, not only price.

#### Step 3: Select the Archetype

- Choose among full bypass, partial bypass (dual channel), unbundling, and reintermediation through a platform or aggregator.
- Consider informational flattening (shared data, control tower) as a lower-risk first step.

#### Step 4: Reassign Every Function

- Name a replacement for each function in the inventory, or document the decision to drop it.

#### Step 5: Design Contracts and Governance

- See the next section.

#### Step 6: Pilot

- Pilot on one commodity, region, or customer segment. Define success KPIs and rollback triggers before launch.

#### Step 7: Monitor and Re-Test

- Review on a fixed cadence, and whenever volume, risk, or regulation changes materially.

### Governance and Contract Design

#### Contract Elements for Bypass and Transition

- **Incumbent transition terms:** notice periods, inventory buy-back, price protection, and handling of open orders.
- **Exclusivity and territory clauses:** check whether existing agreements restrict direct purchase or sale.
- **Direct supply terms:** forecast sharing, allocation rights, capacity reservation, and index-linked pricing where relevant.
- **Quality and warranty allocation:** responsibility for defects, returns, and recalls once the intermediary is removed.
- **Importer-of-record and compliance responsibility:** who performs customs, sanctions screening, and product-safety duties.

#### Contract Elements for Platforms and New Intermediaries

- **Fee schedule and change control:** notice and caps on fee changes, and definition of all fee components (referral, payment, advertising, fulfillment).
- **Data rights and portability:** ownership of transaction data, export rights, and limits on platform reuse.
- **Exit and non-lock-in terms:** transition support and no penalty for multi-homing, where lawful.
- **Service levels and dispute handling:** escrow, arbitration process, and liability for fulfillment failures.
- **Anti-circumvention clauses:** understand what is restricted, for how long, and under which jurisdiction's law.

#### Illustrative Channel Policy Record

```yaml
commodity: power-management-ic
kraljic_class: strategic
current_path: [producer, distributor, buyer]
target_path:
  primary: [producer, buyer]           # direct contract
  secondary: [producer, distributor, buyer]  # retained as buffer and second channel
functions:
  buffer_inventory: buyer_safety_stock_4_weeks
  credit_terms: net_45_direct
  quality_assurance: buyer_incoming_inspection
  customs_compliance: customs_broker
constraints:
  max_share_single_intermediary: 0.60
  min_qualified_channels: 2
platform_terms:
  fee_change_notice_days: 90
  data_export_required: true
  multi_homing_allowed: true
review:
  cadence_days: 90
  triggers: [volume_below_breakeven, fee_increase_over_2_pct, otif_below_95_pct]
```

#### Data and Systems

- **Integration:** EDI or API feeds for forecasts, advance shipping notices, and inventory with direct suppliers.
- **Master data:** common identifiers across channels (for example, GS1 Global Location Numbers, Legal Entity Identifiers, or D-U-N-S numbers).
- **Spend analytics:** category-level tracking of margin captured by each intermediary.
- **Visibility:** event-based traceability (for example, GS1 EPCIS) so removing a layer does not remove sight of custody.

### KPIs

| KPI | Definition | Desired Direction |
| --- | --- | --- |
| Intermediary margin captured | Spend paid as intermediary margin, as a share of total spend | Down where margin exceeds value-add |
| Total cost of ownership | Price plus logistics, inventory, quality, financing, and coordination cost | Down |
| Dependence share | Share of spend through the largest single intermediary | Within policy cap |
| Intermediary HHI | $\sum_i s_i^2$ over intermediary spend shares | Watch for increases |
| Direct data coverage | Share of volume with direct transaction or sell-through data | Up |
| End-to-end lead time | Order-to-receipt | Down |
| Inventory days | Days of supply held by the buyer | Monitor for increase after bypass |
| On-time in-full (OTIF) | Delivery performance | Stable or up |
| Off-platform leakage rate | Share of platform-matched volume transacting outside the platform (platform-side KPI) | Context dependent |
| Platform fee drift | Change in effective take rate over time | Stable or down |
| Compliance exceptions | Customs, origin, and product-safety findings | Down |
| Channel conflict incidents | Disputes with incumbent distributors or dealers | Down |
| Time-to-recover and time-to-survive | Days to restore a failed channel; days operations continue without it | Recover down; survive up |

### Risks, Failure Modes, and Anti-Patterns

- **Removing the firm but not the function.** Without a replacement for inventory, credit, quality, or compliance, risk shifts to the focal firm.
- **Price-only business case.** Comparing unit prices while ignoring inventory, coordination, and risk cost leads to wrong decisions, especially below break-even volume.
- **Markup versus margin confusion.** Mixing the two bases misstates intermediary cost and take rates.
- **Capability gap.** The buyer lacks the technical or logistics skill to manage direct relationships.
- **Span overload.** Direct relationships multiply faster than governance capacity.
- **Replacing a distributor with a more powerful intermediary.** A dominant platform can raise concentration and later raise fees. [Inference] This pattern is commonly reported, but the degree varies by platform and market.
- **Platform dependence and data lock-in.** Without portability and exit rights, switching costs rise over time.
- **Channel conflict.** Producers selling direct can trigger retaliation, reduced support, or legal claims from incumbent channel partners.
- **Supplier financial strain.** Small producers lose a financing intermediary and face longer payment cycles from a large direct customer.
- **Liability ambiguity.** Seller-of-record and importer-of-record responsibilities become unclear after restructuring.
- **Counterfeit and authenticity exposure.** Unauthorized brokers can enter the chain during shortages.
- **One-way thinking.** Disintermediation is reversible. Firms often re-add intermediaries after disruptions or capability shortfalls.

### Legal, Regulatory, and Constraint Considerations

Rules vary by jurisdiction and change often, so verify current status before relying on any of them.

- **Competition law on vertical restraints:** limits on resale price maintenance, exclusive territories, and dual-distribution practices.
- **Dealer and franchise laws:** some jurisdictions restrict manufacturers from selling direct, or require notice and compensation when terminating dealers or distributors.
- **Platform regulation:** rules on large platforms (for example, the EU Digital Markets Act) and on platform-to-business fairness and transparency can affect fees, steering, and data access.
- **Importer-of-record and product-safety duties:** removing a distributor can transfer legal responsibility for customs, labeling, and product conformity to the buyer or producer.
- **Sanctions and export controls:** intermediaries often perform screening, so bypassing them moves that duty in-house.
- **Trade-policy changes:** tariff and duty-exemption rules for low-value shipments differ by country and have changed repeatedly, which affects the economics of direct cross-border models.
- **Supply chain due diligence and traceability laws:** often push firms toward direct relationships or direct data access. They generally require visibility rather than a specific structure.

### Emerging Developments

- **B2B marketplaces and embedded finance:** platforms bundle payments, credit, and logistics to raise the cost of leaving.
- **Data spaces and digital product passports:** standardized, permissioned data exchange can give brands sub-tier access without bilateral integrations, though adoption and scope vary.
- **Electronic trade documents:** legal recognition of electronic transferable records reduces document-handling intermediation where adopted.
- **Control towers and digital twins:** simulate channel structures to test bypass and platform options before committing.
- **Nearshoring and regionalization:** shorter chains reduce some logistics layers but can increase reliance on local brokers and compliance providers.
- **Agentic procurement:** [Speculation] automated buying agents may shift intermediary power toward whoever controls the agent platform and its data.

**Key Points**

- Disintermediation removes an intermediary, and reintermediation reinserts one. The cycle recurs because the functions intermediaries perform do not disappear.
- Analyze at the function level: inventory the functions, cost each alternative, and reassign every function explicitly.
- Break-even volume depends heavily on the buyer's added variable cost, so estimate it carefully. Channel choice often changes with volume: distributor at low volume, platform or aggregator in the mid-range, direct at high volume.
- Hubs cut connection count dramatically (here 10,000 links to 250) but concentrate dependence, so track the dependence share and HHI.
- Compare costs on a common base: markup versus margin, and headline fee versus effective take rate.
- Reintermediation changes who bears cost and whether it is visible. It does not automatically lower cost.
- Contracts matter: transition terms for incumbents, fee-change control, data portability, and exit rights for new intermediaries.
- Legal constraints (competition law, dealer laws, importer-of-record duties) can restrict or reshape bypass strategies.

**Conclusion**

Disintermediation and reintermediation are two phases of one structural process. Bypassing an intermediary is justified when its margin exceeds the cost of performing its functions elsewhere, and the saving depends on volume, absorbed variable cost, and risk. Because the functions persist, new intermediaries such as platforms, aggregators, logistics integrators, financiers, and data providers frequently emerge, sometimes with greater concentration than the layer they replaced. Effective programs inventory functions, model multi-channel costs across volume ranges, keep alternatives available, bind new intermediaries with fee, data, and exit terms, and re-test the structure as scale, risk, and regulation change.

**Related Topics**

- Tier compression and flattening strategies
- Tier elongation, layering, and hidden subcontracting
- Transaction cost economics and make-versus-buy analysis
- Two-sided markets, network effects, and platform strategy
- Kraljic portfolio analysis and supplier segmentation
- Directed buy and tripartite agreement design
- Channel conflict management and dual-distribution strategy
- Vendor-managed inventory and risk-pooling models
- Supply chain finance and supplier working capital
- Third-party and fourth-party logistics structures
- Bullwhip effect quantification and mitigation
- Competition law, dealer law, and platform regulation in supply chains