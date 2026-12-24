## Supply Chain Versus Value Chain Versus Value Network

### Overview

"Supply chain," "value chain," and "value network" are often used interchangeably, but each is a distinct analytical lens with its own unit of analysis, boundary, and objective.

- A **supply chain** describes the *flow of materials, information, and money* between organizations, from the origin of inputs to the final customer.
- A **value chain** describes the *internal activities* a firm performs to turn inputs into a product that customers value more than it costs to produce.
- A **value network** describes the *web of relationships* among many participants (suppliers, customers, partners, regulators, platforms, service providers) who exchange both tangible and intangible value.

In short: the supply chain asks *how things move*, the value chain asks *how value is created within a firm*, and the value network asks *who exchanges what with whom*.

**Key Points**

- Supply chain = inter-firm, flow-oriented, typically linear or tiered.
- Value chain = intra-firm (extendable to an industry), activity-oriented, focused on margin.
- Value network = multi-party, relationship-oriented, non-linear, includes intangible exchanges.
- The three lenses are complementary views of the same economic system, not competing definitions.

---

### Definitions

#### Supply Chain

A supply chain is the set of organizations, resources, activities, and technologies involved in producing and delivering a product or service, from the extraction or acquisition of raw materials to consumption by the end customer. It is usually described through three flows:

- **Physical flow:** goods and materials moving downstream (and returns moving upstream).
- **Information flow:** orders, forecasts, inventory status, and shipment notices moving in both directions.
- **Financial flow:** payments, credit terms, and invoices, typically moving upstream.

The classic structure is a sequence of tiers:

- **Tier 1:** direct suppliers to the focal firm.
- **Tier 2:** suppliers to Tier 1.
- **Tier n:** progressively deeper suppliers, ending at raw material sources.
- **Downstream tiers:** distributors, wholesalers, retailers, and customers.

#### Value Chain

The value chain, popularized by Michael Porter in *Competitive Advantage* (1985), disaggregates a firm into strategically relevant activities to understand sources of cost and differentiation.

- **Primary activities:** inbound logistics, operations, outbound logistics, marketing and sales, service.
- **Support activities:** firm infrastructure, human resource management, technology development, procurement.
- **Margin:** the difference between total value (what customers pay) and the total cost of performing the activities.

The value chain can also be extended to an **industry value chain** (sometimes called a *value system*), linking the value chains of suppliers, the firm, distributors, and buyers.

#### Value Network

A value network treats an enterprise or ecosystem as a dynamic graph of participants who exchange value through transactions and relationships. The term has several lineages:

- **Verna Allee's value network analysis:** maps *tangible* exchanges (goods, services, revenue) and *intangible* exchanges (knowledge, benefits, strategic information) between roles.
- **Clayton Christensen's value network:** the context of suppliers, customers, and competitors within which a firm identifies and responds to customer needs. This is used in disruptive-innovation theory.
- **Stabell and Fjeldstad's value network configuration (1998):** a business logic in which the firm *mediates* between clients (for example banks, telecom operators, marketplaces), distinct from the "value chain" and "value shop" configurations.
- **Industry usage (for example "demand-driven value network"):** a supply chain re-framed as an adaptive, multi-directional network. Exact definitions vary by author and vendor.

When using the term, state which lineage applies, because the meanings differ.

---

### Origins and Intellectual Lineage

| Concept | Origin | Core Contribution |
| --- | --- | --- |
| Supply chain management | Term attributed to Keith Oliver (1982) | Integrated planning of flows across organizational boundaries |
| Value chain | Michael Porter (1985) | Activity-based analysis of cost and differentiation |
| Value network (Christensen) | *The Innovator's Dilemma* (1997) | Context that shapes a firm's definition of value and its innovation path |
| Value network (Stabell and Fjeldstad) | 1998 | Third configuration alongside value chain and value shop |
| Value network analysis | Verna Allee (2000s) | Mapping tangible and intangible exchanges between roles |

---

### Comparative Analysis

| Dimension | Supply Chain | Value Chain | Value Network |
| --- | --- | --- | --- |
| **Primary question** | How do goods, information, and money move? | Which activities create value and margin? | Who exchanges what value with whom? |
| **Unit of analysis** | Flows between organizations | Activities within a firm (or industry) | Participants (nodes) and exchanges (edges) |
| **Topology** | Linear or tiered; directed | Sequential activities plus support layer | General graph; cycles and many-to-many links |
| **Boundary** | Raw material source to consumer | Firm boundary (or industry value system) | Open ecosystem; fuzzy boundary |
| **Value concept** | Service level, cost, delivery performance | Margin: value minus cost | Tangible plus intangible value, including trust and knowledge |
| **Typical metrics** | Lead time, fill rate, inventory turns, OTIF, cost-to-serve | Gross margin, activity cost, value-added per activity | Network density, centrality, partner dependency, exchange balance |
| **Typical decisions** | Sourcing, inventory, logistics, network design | Make-or-buy, differentiation, activity configuration | Partnering, platform strategy, ecosystem governance |
| **Optimization target** | Flow efficiency and resilience | Competitive advantage | Ecosystem health and shared value |
| **Time orientation** | Operational and tactical | Strategic | Strategic and relational |
| **Weakness** | Underrepresents intangible exchange and non-chain actors | Underrepresents external relationships | Harder to quantify; less standardized |

---

### Structural Topology

The three constructs differ in shape. A supply chain is a directed path (with branching in deeper tiers). A value chain is a sequence of activities with a support layer underneath. A value network is a general graph that can contain cycles and bidirectional links.

```mermaid
flowchart LR
    subgraph SC[Supply Chain - flows between firms]
        direction LR
        T2[Tier 2 Supplier] --> T1[Tier 1 Supplier]
        T1 --> FIRM[Focal Firm]
        FIRM --> DIST[Distributor]
        DIST --> RET[Retailer]
        RET --> CUST[Customer]
    end

    subgraph VC[Value Chain - activities inside the firm]
        direction LR
        IL[Inbound Logistics] --> OP[Operations]
        OP --> OL[Outbound Logistics]
        OL --> MS[Marketing and Sales]
        MS --> SV[Service]
    end

    subgraph VN[Value Network - exchanges among many parties]
        direction LR
        N1[Supplier] <--> N0[Focal Firm]
        N2[Logistics Provider] <--> N0
        N3[Platform or App Partner] <--> N0
        N4[Regulator] -.-> N0
        N0 <--> N5[Customer]
        N3 <--> N5
    end

    SC --> VC
    VC --> VN
```

(svg_diagram) rendering of the same three lenses:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 570" width="860" height="570" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="860" height="570" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#212121">Supply Chain vs Value Chain vs Value Network (svg_diagram)</text>

<text x="20" y="58" font-size="13" font-weight="bold" fill="`#1565c0`">1. Supply Chain: flow of goods, information, and money between firms</text>

<rect x="20" y="70" width="130" height="44" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="85" y="97" text-anchor="middle" font-size="12">Tier 2 Supplier</text>

<rect x="190" y="70" width="130" height="44" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="255" y="97" text-anchor="middle" font-size="12">Tier 1 Supplier</text>

<rect x="360" y="70" width="130" height="44" rx="6" fill="`#bbdefb`" stroke="`#1565c0`" stroke-width="2" />

<text x="425" y="97" text-anchor="middle" font-size="12" font-weight="bold">Focal Firm</text>

<rect x="530" y="70" width="130" height="44" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="595" y="97" text-anchor="middle" font-size="12">Distributor</text>

<rect x="700" y="70" width="130" height="44" rx="6" fill="`#e3f2fd`" stroke="`#1565c0`" />

<text x="765" y="97" text-anchor="middle" font-size="12">Retailer / Customer</text>

<line x1="150" y1="92" x2="188" y2="92" stroke="`#37474f`" stroke-width="2" marker-end="url(#arr)" />

<line x1="320" y1="92" x2="358" y2="92" stroke="`#37474f`" stroke-width="2" marker-end="url(#arr)" />

<line x1="490" y1="92" x2="528" y2="92" stroke="`#37474f`" stroke-width="2" marker-end="url(#arr)" />

<line x1="660" y1="92" x2="698" y2="92" stroke="`#37474f`" stroke-width="2" marker-end="url(#arr)" />

<text x="430" y="140" text-anchor="middle" font-size="11" fill="`#546e7a`">Goods move downstream; orders and payments move upstream</text>

<text x="20" y="188" font-size="13" font-weight="bold" fill="`#2e7d32`">2. Value Chain: activities inside the firm that build margin</text>

<rect x="20" y="200" width="810" height="34" rx="6" fill="`#c8e6c9`" stroke="`#2e7d32`" />

<text x="425" y="222" text-anchor="middle" font-size="12">Support: Firm Infrastructure | HR Management | Technology Development | Procurement</text>

<rect x="20" y="244" width="150" height="56" rx="6" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="95" y="276" text-anchor="middle" font-size="12">Inbound Logistics</text>

<rect x="180" y="244" width="150" height="56" rx="6" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="255" y="276" text-anchor="middle" font-size="12">Operations</text>

<rect x="340" y="244" width="150" height="56" rx="6" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="415" y="276" text-anchor="middle" font-size="12">Outbound Logistics</text>

<rect x="500" y="244" width="150" height="56" rx="6" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="575" y="276" text-anchor="middle" font-size="12">Marketing and Sales</text>

<rect x="660" y="244" width="110" height="56" rx="6" fill="`#e8f5e9`" stroke="`#2e7d32`" />

<text x="715" y="276" text-anchor="middle" font-size="12">Service</text>

<polygon points="775,244 830,272 775,300" fill="`#a5d6a7`" stroke="`#2e7d32`" />

<text x="800" y="276" text-anchor="middle" font-size="11" font-weight="bold">Margin</text>

<text x="425" y="322" text-anchor="middle" font-size="11" fill="`#546e7a`">Margin = Total Value minus Total Cost of Activities</text>

<text x="20" y="372" font-size="13" font-weight="bold" fill="`#e65100`">3. Value Network: multi-party exchange of tangible and intangible value</text>

<line x1="110" y1="430" x2="430" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="110" y1="530" x2="430" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="280" y1="420" x2="430" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="280" y1="540" x2="430" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="430" y1="480" x2="610" y2="420" stroke="`#e65100`" stroke-width="2" />

<line x1="430" y1="480" x2="610" y2="540" stroke="`#e65100`" stroke-width="2" stroke-dasharray="6,4" />

<line x1="430" y1="480" x2="760" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="610" y1="420" x2="760" y2="480" stroke="`#e65100`" stroke-width="2" />

<line x1="110" y1="430" x2="280" y2="420" stroke="`#e65100`" stroke-width="2" />

<line x1="110" y1="530" x2="280" y2="540" stroke="`#e65100`" stroke-width="2" />

<circle cx="110" cy="430" r="30" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="110" y="434" text-anchor="middle" font-size="11">Supplier A</text>

<circle cx="110" cy="530" r="30" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="110" y="534" text-anchor="middle" font-size="11">Supplier B</text>

<circle cx="280" cy="420" r="32" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="280" y="424" text-anchor="middle" font-size="11">Logistics</text>

<circle cx="280" cy="540" r="30" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="280" y="544" text-anchor="middle" font-size="11">Finance</text>

<circle cx="430" cy="480" r="38" fill="`#ffcc80`" stroke="`#e65100`" stroke-width="3" />

<text x="430" y="484" text-anchor="middle" font-size="12" font-weight="bold">Focal Firm</text>

<circle cx="610" cy="420" r="34" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="610" y="424" text-anchor="middle" font-size="11">Platform</text>

<circle cx="610" cy="540" r="30" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="610" y="544" text-anchor="middle" font-size="11">Regulator</text>

<circle cx="760" cy="480" r="34" fill="`#ffe0b2`" stroke="`#e65100`" />

<text x="760" y="484" text-anchor="middle" font-size="11">Customers</text>

<text x="820" y="560" text-anchor="end" font-size="11" fill="`#546e7a`">Dashed = oversight or compliance relationship</text>

</svg>

---

### Flows Across the Three Lenses

| Flow Type | Supply Chain | Value Chain | Value Network |
| --- | --- | --- | --- |
| **Physical goods** | Primary subject | Appear as inbound and outbound logistics activities | One exchange type among many |
| **Information** | Orders, forecasts, ASNs, inventory visibility | Embedded in technology development and procurement | Strategic information is an explicit value type |
| **Money** | Payment terms, working capital, invoicing | Revenue and cost that produce margin | Revenue and fee exchanges, mapped alongside other flows |
| **Knowledge and know-how** | Rarely modeled | Technology development, HR | Explicit intangible exchange (co-design, training, IP licensing) |
| **Goodwill and trust** | Not modeled | Not modeled | Explicit intangible exchange (brand, reputation, loyalty) |
| **Services and benefits** | Aftermarket and returns only | Service activity | First-class exchange (support, financing, analytics) |

---

### Mapping the Tiered Structure

Tier terminology belongs mainly to the supply chain lens, but each lens treats tiers differently.

| Tier | Supply Chain View | Value Chain View | Value Network View |
| --- | --- | --- | --- |
| **Customer or end user** | Demand origin | Buyer value chain (the "buyer's chain") | Node with many relationships, not only purchase |
| **Focal firm** | Orchestrator of flows | The firm's own chain | Hub or participant, depending on governance |
| **Tier 1** | Direct supplier with contractual visibility | Supplier's value chain linked to the firm's inbound logistics and procurement | Strategic partner; may exchange design knowledge |
| **Tier 2 and below** | Often opaque; source of hidden risk | Supplier's supplier value chains in the industry value system | Often reachable through relationship mapping rather than contracts |
| **Non-tier actors** (regulators, standards bodies, logistics platforms, financiers) | Outside the tier model | Treated as external environment | Full participants with defined roles |

The final row is the main structural difference. A strict tier model has no place for actors that do not buy or sell physical goods in sequence, but a value network does.

---

### Worked Example: Smartphone Manufacturer

**Example**

Consider a smartphone brand (the focal firm) viewed through each lens.

**Supply chain view (flows):**

1. Lithium and cobalt are mined (Tier 4 or deeper).
2. Cathode materials are produced (Tier 3).
3. Battery cells are manufactured (Tier 2).
4. Battery packs and modules are assembled (Tier 1).
5. The brand integrates components; a contract manufacturer typically performs final assembly.
6. Phones move through distributors and carriers to retail and online channels.
7. Customers receive devices; returns and repairs flow back upstream.

**Value chain view (activities of the brand):**

- *Inbound logistics:* receiving and qualifying components.
- *Operations:* final assembly oversight, testing, firmware loading.
- *Outbound logistics:* distribution to channels.
- *Marketing and sales:* brand building, carrier negotiations, pricing.
- *Service:* warranty, repair, trade-in.
- *Support:* chip and software R&D (technology development), strategic sourcing (procurement), talent (HR).

**Value network view (relationships):**

- Component suppliers exchange *volume commitments for design specifications and co-development knowledge*.
- App developers exchange *content and engagement for platform access and distribution*.
- Carriers exchange *subsidies and channel reach for exclusive features and marketing support*.
- Payment providers, repair networks, accessory makers, regulators, and certification bodies each hold defined roles.
- Customers contribute data, reviews, and loyalty, and receive ecosystem services.

**Conclusion of the example:** a project that only maps the supply chain would miss the app ecosystem and its influence on device demand. A project that only maps the value chain would miss the supplier dependencies that cause component shortages. Using all three lenses gives a complete picture.

---

### Quantitative Perspectives

#### Value Added Along a Chain

For stage $i$ with revenue $R_i$ and external purchases $C_i$, the value added is:

$$VA_i = R_i - C_i$$

For a linear chain where each stage buys only from the previous stage, the total value added telescopes. Summing over all $n$ stages gives:

$$\sum_{i=1}^{n} VA_i = P_{final} - C_{raw}$$

where $P_{final}$ is the price paid by the end customer and $C_{raw}$ is the cost of inputs from outside the chain. This is the quantitative link between the supply chain (sequence of transactions) and the value chain (value created at each step).

**Example**

| Stage | Purchases ($C_i$) | Revenue ($R_i$) | $VA_i$ |
| --- | --- | --- | --- |
| Component maker | $0 (raw inputs treated as free) | $20 | $20 |
| Assembler | $20 | $55 | $35 |
| Distributor | $55 | $70 | $15 |
| Retailer | $70 | $100 | $30 |
| **Total** |  |  | **$100** |

The total of $100 equals $P_{final} - C_{raw} = 100 - 0$.

#### Margin at the Firm Level

$$Margin = \sum_{j \in \text{activities}} \left( V_j - C_j \right)$$

where $V_j$ is the value attributable to activity $j$ and $C_j$ is its cost. Attributing $V_j$ to a single activity is difficult in practice, so the formula is mainly conceptual.

#### Graph Density: Chain Versus Network

Model participants as vertices $V$ and relationships as directed edges $E$. Density is:

$$D = \frac{|E|}{|V|\,(|V|-1)}$$

For a pure linear chain with $n$ nodes, $|E| = n-1$, so:

$$D_{chain} = \frac{n-1}{n(n-1)} = \frac{1}{n}$$

A value network with the same $n$ typically has a higher density because it includes non-sequential links, though the actual value depends on the ecosystem.

#### Bullwhip Effect (Supply Chain Dynamics)

Order variability amplifies upstream in supply chains. Define the bullwhip ratio for a stage as:

$$BWE = \frac{\mathrm{Var}(q)}{\mathrm{Var}(D)}$$

where $q$ is the order quantity placed upstream and $D$ is demand observed by the stage. For a single stage using an order-up-to policy with a moving average of $p$ periods and replenishment lead time $L$, a known lower bound (Chen, Drezner, Ryan, and Simchi-Levi) is:

$$BWE \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

Amplification compounds multiplicatively across stages. This is a supply chain phenomenon that neither the value chain nor value network lens models directly, which illustrates why the lenses answer different questions.

---

### Modeling Example

The following Python snippet represents a chain and a network as graphs and compares structural properties. It requires the `networkx` package.

**Example**

```python
import networkx as nx

# Linear supply chain (flow of goods)
chain = nx.DiGraph()
chain.add_edges_from([
    ("Raw", "Comp"),
    ("Comp", "Assy"),
    ("Assy", "Dist"),
    ("Dist", "Retail"),
])

# Value network (goods, demand signals, finance, logistics services)
network = nx.DiGraph()
network.add_edges_from([
    ("A", "MFG"),        # material
    ("B", "MFG"),        # material
    ("MFG", "DC"),       # finished goods
    ("DC", "RET"),       # finished goods
    ("RET", "MFG"),      # demand signal (creates a cycle)
    ("LSP", "MFG"),      # inbound logistics service
    ("LSP", "DC"),       # outbound logistics service
    ("BANK", "MFG"),     # financing
    ("BANK", "A"),       # supplier financing
    ("RET", "BANK"),     # payment settlement
])

for name, g in [("chain", chain), ("network", network)]:
    print(
        name,
        g.number_of_nodes(),
        g.number_of_edges(),
        round(nx.density(g), 3),
        nx.is_directed_acyclic_graph(g),
    )

print(nx.degree_centrality(network)["MFG"])
print(nx.dag_longest_path_length(chain))
```

**Output**

```text
chain 5 4 0.2 True
network 7 10 0.238 False
1.0
4
```

The chain is a directed acyclic graph with density $1/n = 0.2$. The network contains a cycle (the demand-signal loop) and a hub node, `MFG`, connected to every other participant. Exact output formatting may vary by `networkx` version.

---

### Choosing the Right Lens

| Business Question | Best Lens | Why |
| --- | --- | --- |
| Why are deliveries late and inventory too high? | Supply chain | Flow, lead time, and buffer analysis |
| Where do we make money and where do we lose it? | Value chain | Activity-level cost and margin analysis |
| Should we make or buy a component? | Value chain, then supply chain | Evaluate activity cost and advantage, then assess flow and risk impact |
| Which Tier 2 supplier failure would halt production? | Supply chain (multi-tier mapping) | Dependency and criticality analysis |
| How should we structure a partner ecosystem or platform? | Value network | Role, exchange, and governance design |
| How do we compete when a rival changes the rules of the market? | Value network (Christensen) | Context of customers and suppliers shapes what counts as value |
| How do we assess end-to-end sustainability or compliance? | Supply chain plus value network | Flow traceability plus non-chain stakeholders such as regulators and NGOs |

A SCOR-style process view (Plan, Source, Make, Deliver, Return, Enable; later versions add Orchestrate) is a practical way to structure the supply chain lens. The exact process set and metric attributes (Reliability, Responsiveness, Agility, Costs, Asset Management Efficiency) vary by SCOR version.

---

### Evolution Toward Networked Models

Several forces push organizations from chain thinking toward network thinking:

- **Multi-sided platforms** where value comes from interactions among participants rather than from sequential transformation.
- **Digital integration** (APIs, EDI, control towers, shared data platforms) that reduces the cost of connecting many parties.
- **Resilience requirements** that favor multiple sourcing paths and alternative routes over single linear dependencies.
- **Circular economy models** that create loops (take-back, refurbishment, recycling) in what was once a one-way chain.
- **Servitization**, where manufacturers sell outcomes and ongoing services and so depend on many service partners.

[Inference] As digital connectivity lowers the cost of coordination, a growing share of supply chains is likely to be managed as networks, though most organizations still run a mix of chain-style execution and network-style strategy.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Supply chain and value chain are synonyms." | They differ in unit of analysis. Supply chains span firms and track flows; the classical value chain is intra-firm and tracks activities and margin. |
| "A value chain is just a longer supply chain." | The value chain is defined by *value-adding activities*, not by the number of organizations. |
| "A value network is a supply chain drawn as a web." | A value network includes intangible exchanges and non-supply roles (regulators, platforms, standards bodies) that a supply chain model omits. |
| "Tier 1 visibility equals supply chain visibility." | Risk often resides at Tier 2 or deeper, which many firms cannot see contractually. |
| "Linear chains no longer exist." | Many physical flows remain linear or tiered. The network lens adds context; it does not replace flow modeling. |
| "Value network means the same thing everywhere." | The term has distinct meanings (Allee, Christensen, Stabell and Fjeldstad, industry usage). Always state which one is intended. |

---

### Practical Guidelines

1. **Define the boundary first.** State whether the analysis covers a single firm (value chain), a flow across firms (supply chain), or an ecosystem (value network).
2. **Map flows separately.** Document physical, information, and financial flows as distinct layers.
3. **Map beyond tiers.** For each critical supplier, record non-supply relationships such as financing, certification, and technology licensing.
4. **Assign metrics per lens.** Use service and flow metrics for the supply chain, margin and activity cost for the value chain, and dependency and exchange metrics for the value network.
5. **Revisit periodically.** Networks and supplier relationships change, so maps and metrics need refreshing.

Actual behavior of any real system depends on contracts, geography, industry, and technology, so the examples above are illustrative and not universal.

**Conclusion**

The supply chain, value chain, and value network are three complementary models of the same economic reality. The supply chain models *movement* across organizations, the value chain models *value creation* within an organization, and the value network models the *relationships and exchanges* of a wider ecosystem. Mature supply chain architecture uses all three: flow models for execution, activity models for strategy and margin, and network models for partnership and ecosystem design.

**Related Topics**

- Multi-tier supply chain mapping and visibility
- Porter's value system and industry value chains
- Supply network design and topology
- Demand chain and demand-driven value networks
- SCOR model and process-based architecture
- Ecosystem and platform governance
- Bullwhip effect and information sharing
- Supply chain resilience and risk propagation
- Circular supply chains and closed-loop networks
- Digital supply networks and control towers