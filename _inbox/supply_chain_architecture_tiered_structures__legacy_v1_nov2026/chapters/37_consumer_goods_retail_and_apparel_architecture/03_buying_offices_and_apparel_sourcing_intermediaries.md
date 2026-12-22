## Buying Offices and Apparel Sourcing Intermediaries


### Definitions and Scope

An **apparel sourcing intermediary** is any organization that sits between a brand owner or retailer (the buyer) and the factories that make its garments, and performs part of the work of finding, qualifying, contracting, monitoring or moving product. The main forms are buying offices, independent buying agents, trading companies and sourcing platforms, each described below.

- **Buying office (sourcing office):** an overseas or regional team that works on behalf of one buyer. It is either a subsidiary or service entity owned by that buyer, or a dedicated team inside a third party.
- **Buying agent (buying house):** an independent firm that acts on the buyer's behalf, selects and manages factories, and is paid a commission or fee. The agent normally does not take title to the goods.
- **Trading company (merchant, export house):** a firm that buys from factories as a principal and resells to the buyer at a marked-up price. It takes title, credit risk and often inventory risk.
- **Tier 1 factory:** the facility that cuts and sews or otherwise produces the finished garment. Tier 2 and below are fabric mills, trim makers, yarn spinners, dye houses and raw material producers.
- **Full-package (FOB) purchase:** the factory sources materials and delivers finished goods at the port of shipment for one price. **Cut-make-trim (CMT)** means the buyer supplies the materials and the factory only cuts, sews and finishes.
- **Tech pack:** the technical specification of a style (measurements, construction details, bill of materials (BOM), artwork, labeling and packaging).

Intermediaries exist because a buyer must solve several problems at once. These include factory discovery and capacity, language, time zone and cultural distance, costing, sample development, production follow-up, quality, social and environmental compliance, consolidation of small orders and, sometimes, trade finance. The intermediary model determines who does that work, who is liable for it, what it costs and how much the buyer can see into the supply network.

This reference covers the intermediary taxonomy, legal and customs treatment, organization of a buying office, fee and cost economics, the order workflow, quality control, compliance, contract terms, data modeling, governance and model selection.

### Intermediary Taxonomy

| Intermediary type | Acts as | Takes title to goods | Typical remuneration | Typical customers |
| --- | --- | --- | --- | --- |
| Retailer-owned buying office | Employee team of the buyer | No (the buyer contracts the factory) | Buyer's fixed cost, sometimes charged internally as a service fee | Large retailers and brands |
| Independent buying agent | Agent of the buyer | No | Commission on FOB value, fixed fee or hybrid | Mid-sized brands and retailers, large retailers for long-tail categories |
| Trading company / merchant | Principal (seller) | Yes | Margin embedded in the selling price | Small buyers, one-off or fragmented orders, buyers needing consolidation or credit |
| Factory-owned trading arm / export house | Principal or agent, depending on the contract | Often yes | Margin or commission | Buyers working with a manufacturing group |
| Sourcing platform / marketplace | Platform | No (the platform matches buyers and sellers) | Subscription, listing or transaction fees | Small brands and start-ups |
| Third-party inspection and testing firm | Service provider | No | Per-inspection or per-test fee | All buyer types |
| Freight forwarder / consolidator | Logistics service provider | No (carries goods under the transport contract) | Freight and handling charges | All buyer types |
| Sub-agent or fixer | Agent of the agent | No | Share of the agent's commission or a per-introduction fee | Often invisible to the buyer |

**Key Points**

- The legal label matters less than the facts. A firm called an "agent" that quotes a delivered price, takes title and carries credit risk is behaving as a principal, and customs authorities and courts look at the actual relationship.
- Large firms commonly offer more than one model. Hong Kong-headquartered sourcing groups such as Li & Fung are historic examples of groups that blended agency, trading and supply chain management services. Names here are illustrative only.
- A **sub-agent chain** (an agent subcontracting to another agent) reduces transparency and complicates audit rights, so contracts typically require disclosure of any such arrangement.

### Structural Models

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 510" width="940" height="510" role="img" aria-label="Three apparel sourcing intermediary structures compared">
<title>Apparel Sourcing Intermediary Structures (svg_diagram)</title>
<rect width="940" height="510" fill="#ffffff" />
<text x="470" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">Apparel Sourcing Intermediary Structures (svg_diagram)</text>
<text x="160" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">A. Buyer-owned buying office</text>
<rect x="70" y="80" width="180" height="40" rx="6" fill="#fde68a" stroke="#334155" />
<text x="160" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buyer HQ (Tier 0)</text>
<rect x="60" y="190" width="200" height="50" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="160" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Own overseas office</text>
<text x="160" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(subsidiary or service entity)</text>
<rect x="70" y="310" width="180" height="40" rx="6" fill="#bbf7d0" stroke="#334155" />
<text x="160" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 1 factory</text>
<line x1="160" y1="120" x2="160" y2="190" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<line x1="160" y1="240" x2="160" y2="310" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<text x="170" y="158" font-family="Arial, sans-serif" font-size="11" fill="#333333">specs, targets</text>
<text x="170" y="278" font-family="Arial, sans-serif" font-size="11" fill="#333333">PO, follow-up, QC</text>
<text x="30" y="385" font-family="Arial, sans-serif" font-size="11" fill="#111111">Staff on buyer payroll</text>
<text x="30" y="403" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buyer contracts factories directly</text>
<text x="30" y="421" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fixed overhead, no commission</text>
<text x="30" y="439" font-family="Arial, sans-serif" font-size="11" fill="#111111">Highest control and visibility</text>
<text x="465" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">B. Independent buying agent</text>
<rect x="375" y="80" width="180" height="40" rx="6" fill="#fde68a" stroke="#334155" />
<text x="465" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buyer HQ (Tier 0)</text>
<rect x="365" y="190" width="200" height="50" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="465" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Independent buying agent</text>
<text x="465" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(commission or fee)</text>
<rect x="375" y="310" width="180" height="40" rx="6" fill="#bbf7d0" stroke="#334155" />
<text x="465" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 1 factory</text>
<line x1="440" y1="120" x2="440" y2="190" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<line x1="440" y1="240" x2="440" y2="310" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<path d="M555,100 L585,100 L585,330 L555,330" fill="none" stroke="#334155" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ibArrow)" />
<text x="450" y="158" font-family="Arial, sans-serif" font-size="11" fill="#333333">RFQ, specs</text>
<text x="450" y="278" font-family="Arial, sans-serif" font-size="11" fill="#333333">follow-up, QC</text>
<text x="591" y="212" font-family="Arial, sans-serif" font-size="10" fill="#333333">PO,</text>
<text x="591" y="225" font-family="Arial, sans-serif" font-size="10" fill="#333333">pay</text>
<text x="335" y="385" font-family="Arial, sans-serif" font-size="11" fill="#111111">Independent firm acting for buyer</text>
<text x="335" y="403" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buyer is usually the contracting party</text>
<text x="335" y="421" font-family="Arial, sans-serif" font-size="11" fill="#111111">Agent does not take title</text>
<text x="335" y="439" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable cost scales with volume</text>
<text x="770" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">C. Trading company (principal)</text>
<rect x="680" y="80" width="180" height="40" rx="6" fill="#fde68a" stroke="#334155" />
<text x="770" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buyer HQ (Tier 0)</text>
<rect x="670" y="190" width="200" height="50" rx="6" fill="#fed7aa" stroke="#334155" />
<text x="770" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Trading company</text>
<text x="770" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(buys and resells, takes title)</text>
<rect x="680" y="310" width="180" height="40" rx="6" fill="#bbf7d0" stroke="#334155" />
<text x="770" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 1 factory</text>
<line x1="770" y1="120" x2="770" y2="190" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<line x1="770" y1="240" x2="770" y2="310" stroke="#334155" stroke-width="2" marker-end="url(#ibArrow)" />
<text x="780" y="152" font-family="Arial, sans-serif" font-size="11" fill="#333333">PO at marked-up price</text>
<text x="780" y="278" font-family="Arial, sans-serif" font-size="11" fill="#333333">trader's own PO</text>
<text x="640" y="385" font-family="Arial, sans-serif" font-size="11" fill="#111111">Trader is the seller of record</text>
<text x="640" y="403" font-family="Arial, sans-serif" font-size="11" fill="#111111">Margin is embedded in unit price</text>
<text x="640" y="421" font-family="Arial, sans-serif" font-size="11" fill="#111111">Trader carries credit and stock risk</text>
<text x="640" y="439" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lowest visibility into the factory</text>
<text x="30" y="478" font-family="Arial, sans-serif" font-size="11" fill="#333333">Solid arrows: orders and specifications flow down. Goods flow in the opposite direction.</text>
<text x="30" y="496" font-family="Arial, sans-serif" font-size="11" fill="#333333">Dashed arrow (B): the buyer places the purchase order and pays the factory directly.</text>
</svg>

**Comparison of the three structures**

| Dimension | Buying office | Independent buying agent | Trading company |
| --- | --- | --- | --- |
| Contracting party with the factory | Buyer | Usually the buyer (agent negotiates and administers) | The trader |
| Title and risk transfer | Factory to buyer | Factory to buyer | Factory to trader, then trader to buyer |
| Cost behavior | Mostly fixed | Mostly variable (percentage of FOB or per-style fee) | Embedded margin on each unit |
| Cost transparency to buyer | Highest | Medium to high if open-book terms apply | Low |
| Speed to start in a new origin | Slow (needs staff and entity) | Fast | Fast |
| Suitability for small or fragmented orders | Low | Medium | High |
| Liability allocation for quality and compliance failures | Buyer, as brand owner | Agent's contractual duties, but the buyer remains the brand owner | Trader as seller, but the buyer remains the brand owner toward consumers and regulators |
| Customs valuation basis | Price paid to factory | Price paid to factory, with a bona fide buying commission excluded (see below) | Price paid to the trader, unless a qualifying multi-tier valuation applies |

**Key Points**

- A buyer brand owner stays accountable to regulators and consumers regardless of the intermediary model. An intermediary can carry out tasks and take on contractual liability, but it cannot remove the buyer's legal responsibility as the company that markets the product.
- Buyers often use different models for different categories and origins, and many combine an owned office in a core origin with agents in secondary ones.

### Services Provided

| Service area | Typical activities | Primarily performed by |
| --- | --- | --- |
| Factory discovery and qualification | Capability review, capacity check, financial screening, social and environmental audit coordination | Office or agent |
| Product development support | Pattern and sample making, fit session logistics, material sourcing, prototype follow-up | Office, agent or factory |
| Costing and negotiation | Costed bill of materials, labor minutes, overhead and margin review, quote comparison | Office or agent |
| Order management | Purchase order confirmation, time-and-action (T&A) calendar, material booking | Office or agent |
| Production follow-up | Merchandiser visits, progress reports, bottleneck escalation | Office or agent |
| Quality assurance | Inline and final inspections, defect reports, corrective action tracking | Office, agent or third-party inspection firm |
| Compliance management | Code of conduct acceptance, audit scheduling, corrective action plans, subcontracting controls | Office or agent, with auditors |
| Testing coordination | Lab submissions for physical, chemical and flammability tests | Office, agent or factory, with accredited labs |
| Logistics coordination | Booking, shipping documents, consolidation, customs paperwork | Office, agent or forwarder |
| Trade finance (trading companies and some agents) | Early payment to factories, deferred payment by buyers | Trading company or finance-capable agent |
| Data and reporting | Order status, cost and quality dashboards | Office or agent |

### Organization of a Buying Office

A mature buying office is a miniature sourcing organization located close to factories. A typical functional layout follows.

| Function | Typical responsibilities | Typical roles |
| --- | --- | --- |
| Merchandising and sourcing | Allocation to factories, costing, order placement, follow-up | Sourcing manager, merchandisers |
| Product development and technical | Fit, patterns, construction, material approvals | Technical designers, pattern makers |
| Quality | Inline and final inspections, defect trend analysis | QC managers, inspectors |
| Compliance and sustainability | Audits, remediation, chemical compliance, subcontractor mapping | Compliance managers, auditors |
| Logistics | Booking, documentation, shipment tracking | Logistics coordinators |
| Finance and administration | Payment approval, accounting, local legal entity | Finance staff |
| IT and data | PLM and ERP integration, supplier portal | Systems analysts |

**Entity structure.** An office is usually organized as a **service entity** that employs staff and charges a service fee to the group or to the buyer's sourcing company. The entity does not own the goods. The fee is set under group transfer pricing rules, commonly on a cost-plus basis. The legal and tax design varies by jurisdiction and needs professional advice, and this reference is not tax or legal advice.

**Sourcing hubs.** Offices cluster in regional hubs close to factory bases, such as Hong Kong and southern and eastern China, Bangladesh, Vietnam, India, Sri Lanka, Cambodia, Indonesia, Pakistan, Turkey and North Africa. Location choice reflects factory density, labor and rent costs, infrastructure and political and regulatory conditions.

[Inference: office staffing ratios vary widely, but one merchandiser managing a defined set of factories and orders is common, and quality inspectors are scaled to production volume and to the buyer's inspection plan.]

### Legal and Customs Treatment

**Agency and principal.** In an agency relationship the agent acts for the buyer and owes duties of loyalty and disclosure. A principal sells in its own name. The contract should state clearly which model applies, because liability, authority to bind the buyer, and customs treatment all follow from it.

**Buying commission versus selling commission.** Under the WTO Customs Valuation Agreement (Article 8) and under implementing laws in many jurisdictions, including the EU and the US, a **bona fide buying commission** (a payment by the buyer to its own agent for representing the buyer in the purchase) is generally not part of the customs value. A **selling commission** (paid to the seller's agent) is generally added to the value. Customs authorities examine the facts, including whether the agent really acts for the buyer, whether the buyer controls the agent's activities, whether the commission is paid by the buyer and whether the agent has an interest in the goods. A written agency agreement and a buyer-paid, separately invoiced commission support the position, but the outcome depends on the jurisdiction and the facts.

**Trading company and first sale.** When goods pass from factory to trader to buyer, the customs value normally follows the last sale before import. Some jurisdictions, notably the United States under its "first sale for export" practice, allow the value to be based on the earlier factory-to-trader sale if strict conditions are met (a bona fide sale for export, arm's-length dealing and documented evidence). Many other jurisdictions do not accept it. [Unverified: confirm current requirements with customs counsel before relying on this.]

**Importer of record.** The importer of record is the entity responsible for the customs declaration, duty and compliance. In agent and office models the buyer's entity is normally the importer of record, and in a delivered-duty arrangement with a trader the trader or its appointed importer may take that role.

**Anti-bribery.** Factories sometimes pay agents or office staff a commission, gifts or "rebates". Undisclosed payments create a conflict of interest and may breach anti-bribery laws such as the US Foreign Corrupt Practices Act or the UK Bribery Act. Contracts and codes of conduct typically prohibit them or require disclosure.

**Behavior of customs and agency law varies by jurisdiction. Verify with qualified advisors for the specific origin, destination and structure.**

### Commercial Models and Fee Structures

| Fee model | How it works | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Percentage commission on FOB | Agent invoices a fixed percentage of the FOB value shipped | Aligns cost with volume, no fixed overhead for the buyer | Rewards higher prices, may favor high-value styles |
| Tiered (volume-based) commission | Rate falls as annual volume rises | Shares scale benefits with the buyer | Needs clear measurement rules |
| Fixed service fee or retainer | Monthly or annual fee for a defined scope | Removes price-inflation incentive, predictable | Buyer carries cost if volume falls |
| Per-style or per-order fee | Flat amount per style or purchase order | Simple, scales with workload | Can discourage consolidation of orders |
| Cost-plus (trading company) | Trader adds a markup to the factory price | Includes consolidation and finance | Margin visibility depends on open-book terms |
| Hybrid with performance adjustment | Base commission plus bonus or malus tied to on-time delivery, quality and compliance | Aligns incentives with outcomes | Requires reliable KPI data |
| Shared savings | Agent earns a share of verified cost reductions | Encourages cost engineering | Needs an agreed cost baseline |

[Inference: commissions are commonly cited in the single-digit percent range of FOB value, for example around 3 to 8 percent, but actual rates depend on buyer volume, product complexity, service scope and the market.]

**Tiered commission formula.** For annual FOB volume $V$, with rate $c_k$ applying between thresholds $V_k$ and $V_{k+1}$:

$$C_a = \sum_{k} c_k \cdot \max\left(0, \min(V, V_{k+1}) - V_k\right)$$

**Example:** rates of 5% up to $10 million, 4\% from $10 to $30 million and 3\% above $30 million, applied to $40 million:

- Band 1: $10,000,000 × 5\% = $500,000
- Band 2: $20,000,000 × 4\% = $800,000
- Band 3: $10,000,000 × 3\% = $300,000
- Total: $1,600,000, an effective rate of 4.0%.

**Illustrative performance adjustment scheme**

| Condition for the period | Adjustment to base commission rate |
| --- | --- |
| On-time in-full (OTIF) at or above target and no critical compliance finding | Bonus, for example +0.25 percentage points |
| OTIF within a tolerance band below target | No change |
| OTIF below the tolerance band, or a critical compliance finding | Malus, for example −0.25 percentage points |

### Cost Economics

**Cost of an agent compared with a trading company.** For a factory price $FOB_f$, an agent commission rate $c$ and a trader markup $m_t$:

$$P_{agent} = FOB_f(1 + c), \qquad P_{trader} = FOB_f(1 + m_t)$$



$$\Delta = P_{trader} - P_{agent} = FOB_f(m_t - c)$$

The difference is not pure waste, because a trader's margin may pay for consolidation, financing, credit risk and inventory holding that the agent model leaves with the buyer.

**Total cost of intermediation.** The visible fee understates the cost. A fuller comparison uses:

$$TC = I + O + Q + A + E[L]$$

where $I$ is the intermediary fee or margin, $O$ is the buyer's own oversight cost, $Q$ is inspection and testing cost, $A$ is audit cost and $E[L]$ is the expected loss from failures such as late shipments, defects, recalls and compliance incidents ($E[L] = \sum_i p_i L_i$ over loss events $i$ with probability $p_i$ and impact $L_i$).

**Break-even between an agent and an in-house office.** If an agent charges rate $c$ on annual FOB volume $V$, and an in-house office costs a fixed amount $F$ plus a variable rate $v$ of FOB value, the office is cheaper when:

$$V > V^{*} = \frac{F}{c - v}$$

**Example:** a buyer purchases 2,000,000 units a year at a factory FOB price of $6.00, so annual FOB volume is $12 million. An agent charges 5%. An in-house office would cost $1,500,000 fixed plus 1% variable. The trading company markup is 12%.

```python
fob_factory = 6.00
units = 2_000_000
volume = fob_factory * units          # annual FOB purchases

commission_rate = 0.05                # independent agent, percent of FOB
fixed_office = 1_500_000              # in-house office fixed annual cost
variable_rate = 0.01                  # in-house variable cost, percent of FOB
trader_markup = 0.12                  # trading company markup on factory price

def agent_cost(v):
    return commission_rate * v

def office_cost(v):
    return fixed_office + variable_rate * v

break_even = fixed_office / (commission_rate - variable_rate)

for v in (volume, break_even, 60_000_000):
    diff = round(office_cost(v) - agent_cost(v))
    print(f"FOB volume {v:>12,.0f}: agent {agent_cost(v):>11,.0f} | "
          f"in-house {office_cost(v):>11,.0f} | in-house minus agent {diff:>+11,}")

print(f"Break-even FOB volume: {break_even:,.0f}")
print(f"Per unit: agent {fob_factory*(1+commission_rate):.2f}, "
      f"trader {fob_factory*(1+trader_markup):.2f}, "
      f"difference {fob_factory*(trader_markup-commission_rate):.2f}")
```

**Output**

```plaintext
FOB volume   12,000,000: agent     600,000 | in-house   1,620,000 | in-house minus agent  +1,020,000
FOB volume   37,500,000: agent   1,875,000 | in-house   1,875,000 | in-house minus agent           +0
FOB volume   60,000,000: agent   3,000,000 | in-house   2,100,000 | in-house minus agent    -900,000
Break-even FOB volume: 37,500,000
Per unit: agent 6.30, trader 6.72, difference 0.42
```

**Interpretation**

- At $12 million of annual FOB purchases the agent is much cheaper than a dedicated office. The office pays off only above roughly $37.5 million in this example.
- Break-even on cost alone ignores control, visibility, compliance reach and speed. A buyer in a high-risk category may rationally choose an office below the break-even volume.
- The trader's unit price is 42 cents above the agent model in this example. The buyer should compare that gap with the value of the consolidation, finance and credit services the trader provides.

### End-to-End Workflow with an Intermediary

```mermaid
sequenceDiagram
    autonumber
    participant B as Buyer merchandising and design
    participant A as Buying agent or office
    participant F as Tier 1 factory
    participant L as Lab and inspector
    participant W as Forwarder
    B->>A: Style brief, tech pack, target cost
    A->>F: RFQ to shortlisted factories
    F-->>A: Quotes and cost sheets
    A-->>B: Costing comparison and recommendation
    B->>F: Purchase order (buyer is contracting party)
    A->>F: T&A calendar and material booking follow-up
    F-->>A: Fabric, trim and pre-production samples
    A-->>B: Sample reports for approval
    A->>L: Test submissions and inspection booking
    L-->>A: Test reports, inline and final inspection reports
    A-->>B: Release recommendation
    B->>F: Shipment release
    F->>W: Cargo handover under agreed Incoterm
    W-->>B: Shipment status and documents
    F-->>B: Commercial invoice
    A-->>B: Commission invoice
```

**Stages and control points**

1. **Brief and tech pack release:** the buyer sends the specification and a target cost.
2. **RFQ and costing:** the intermediary invites quotes from approved factories and builds a side-by-side costing against a standard template.
3. **Factory award and purchase order:** the buyer awards the style and issues the purchase order, or the trader issues its own order to the factory in the trading model.
4. **Material approvals:** lab dips, fabric, trims and artwork are approved against the specification.
5. **Sample sequence:** fit, pre-production and top-of-production samples are approved in order. A pre-production meeting (PPM) confirms the specification, risk points and quality plan.
6. **Production and inline inspection:** inspections during production catch problems while correction is still possible.
7. **Final inspection and testing:** finished goods are sampled against the agreed acceptance quality limit (AQL) and test reports are checked.
8. **Shipment:** goods are handed over under the contract Incoterm, and the buyer approves release.
9. **Settlement:** the factory is paid against its invoice. In an agency model the commission is invoiced separately.

**Indicative apparel timeline in weeks before the ex-factory date** [Inference: calendars vary widely by category, origin, material availability and season]

| Milestone | Weeks before ex-factory |
| --- | --- |
| Purchase order and tech pack confirmed | 16 to 14 |
| Fabric and trim approvals | 14 to 11 |
| Pre-production sample approval | 11 to 9 |
| Pre-production meeting | About 9 |
| Fabric in-house | About 8 |
| Cutting start | About 7 |
| Sewing start | About 6 |
| Inline inspection | 4 to 3 |
| Final inspection | 1 |
| Ex-factory | 0 |

**Responsibility matrix (R = responsible, A = accountable, C = consulted, I = informed)**

| Activity | Buyer | Agent or office | Factory |
| --- | --- | --- | --- |
| Product concept and tech pack | A, R | C | I |
| Factory shortlisting | A | R | C |
| Costing and negotiation | A | R | C |
| Purchase order issue | A, R | C | I |
| Material sourcing and approvals | A | C | R |
| Sample development | A | R (coordination) | R |
| Production planning and T&A | I | A, R (monitoring) | R |
| Inspection planning and reporting | A | R | C |
| Compliance audits and corrective actions | A | R (coordination) | R (remediation) |
| Shipment booking | A | C | R, under the contract Incoterm |

### Quality Control

**Inspection types**

| Inspection | Timing | Purpose |
| --- | --- | --- |
| Pre-production check | Before cutting | Confirm materials, samples and factory readiness |
| Inline inspection (during production) | Roughly 20 to 50 percent of units sewn [Inference: common practice, set per buyer] | Detect systematic defects early |
| Final random inspection | Goods fully produced and mostly packed | Decide on shipment using a sampling plan |
| Container loading check | At loading | Verify quantity, packing and shipping marks |

**Acceptance sampling.** Buyers commonly apply the single-sampling plans of ISO 2859-1, which set a sample size from the lot size and inspection level, and an accept number $Ac$ and reject number $Re$ from the AQL. The probability that a lot with true defect proportion $p$ is accepted is, under a binomial model:

$$P_a(p) = \sum_{k=0}^{Ac} \binom{n}{k} p^k (1-p)^{n-k}$$

**Example:** a lot of 5,000 units under general inspection level II falls in code letter L, so the sample size is 200 units. At an AQL of 2.5 for major defects the standard's normal-inspection table allows 10 defective units at most (accept at 10, reject at 11). A buyer typically sets separate AQLs for critical, major and minor defects, often with zero tolerance for critical defects such as safety hazards. Confirm the numbers against the published standard and the buyer's own quality manual.

**Key Points**

- The intermediary's inspectors have a conflict of interest if their pay depends on shipment volume. Many buyers therefore add independent third-party inspections or audits of the inspectors' work.
- Reports should be accessible to the buyer directly, not only through the intermediary.

### Compliance and Social Responsibility

**Typical program elements**

- **Supplier code of conduct** covering labor rights, health and safety, environment and anti-corruption, with a ban on **unauthorized subcontracting**.
- **Audit and assessment programs:** buyers commonly accept audits under shared frameworks such as amfori BSCI, Sedex SMETA, WRAP, and the Social and Labor Convergence Program (SLCP) converged assessment, and use the Higg Facility Index modules from Cascale, the apparel industry sustainability organization. The ILO and IFC Better Work program operates in several garment-producing countries.
- **Building and fire safety:** after the 2013 Rana Plaza building collapse in Bangladesh, the Accord on Fire and Building Safety and the Alliance for Bangladesh Worker Safety were created. Their work continues through the International Accord for Health and Safety in the Textile and Garment Industry and, in Bangladesh, the RMG Sustainability Council.
- **Chemical management:** buyers publish a restricted substances list and many reference the ZDHC Manufacturing Restricted Substances List for wet processing.
- **Facility disclosure:** many buyers publish Tier 1 factory lists, and the Open Supply Hub platform aggregates facility data.

**Regulatory themes affecting intermediaries** (details and dates change, so verify the current status)

- **Forced-labor import controls:** the US Uyghur Forced Labor Prevention Act creates a rebuttable presumption against goods made wholly or partly in the Xinjiang region or linked to listed entities. The EU Forced Labour Regulation adopted in 2024 introduces a prohibition with application planned for late 2027 [Unverified: confirm the current application date]. These push buyers to demand sub-tier disclosure from agents and traders.
- **Corporate due diligence:** the EU Corporate Sustainability Due Diligence Directive, Germany's Supply Chain Due Diligence Act and Norway's Transparency Act require risk analysis across supply chains [Unverified: the EU directive's scope and timeline have been subject to legislative amendment].
- **Product and textile rules:** fiber content and care labeling rules, chemical restrictions such as EU REACH and product safety law apply to the brand owner. The EU Ecodesign for Sustainable Products Regulation creates a framework for digital product passports, with textile-specific rules to follow [Unverified: product-specific timelines].

**Key Points**

- A buyer can delegate audit coordination to an agent, but accountability toward regulators and the public stays with the buyer.
- Risk concentrates in the layers the buyer sees least: subcontractors, mills, dye houses and raw material suppliers. Contracts should require disclosure of Tier 2 and Tier 3 suppliers and prohibit unapproved subcontracting.

### Contract Architecture with Intermediaries

| Clause area | Typical content |
| --- | --- |
| Role and authority | Agent or principal status, scope of authority, limit on binding the buyer to commitments |
| Services and service levels | Scope, KPIs, response times, staffing |
| Remuneration | Fee basis, rates, tiers, caps, invoicing and payment timing, performance adjustment |
| Disclosure of third-party payments | Ban on, or full disclosure of, any commission, rebate or gift from factories |
| Transparency and open book | Right to see factory quotes, cost sheets and correspondence |
| Factory relationships | Buyer's right to contact and contract factories directly; limits on non-circumvention clauses (for example, restriction only for a defined period and only for factories introduced by the agent) |
| Sub-agents and subcontractors | Prior consent, disclosure, flow-down of obligations |
| Quality and compliance duties | Inspection standards, audit coordination, corrective action management, code of conduct enforcement |
| Intellectual property and data | Buyer owns designs, patterns, tech packs and order data, and agent returns or deletes them on termination |
| Confidentiality | Protection of designs, costs and volumes |
| Liability and indemnity | Allocation for losses caused by agent error or negligence, insurance requirements |
| Anti-bribery and ethics | Compliance with applicable anti-corruption law |
| Audit rights | Buyer's right to audit the agent's records on fees and on handling of factory payments |
| Term and termination | Notice periods, transition assistance, handover of factory relationships and data |

### Data and Systems

**Key identifiers and standards**

- **GLN (Global Location Number, GS1)** identifies buyers, agents, factories and sites.
- **GTIN** identifies the saleable item. **SSCC** identifies the shipping carton or pallet.
- **EDI documents:** purchase order (X12 850), purchase order acknowledgment (855), advance ship notice (856) and invoice (810). In X12 party segments an agent can be identified with its own entity identifier code (such as `AG`) alongside buyer (`BY`), supplier or manufacturer (`SU`, `MF`) and ship-to (`ST`). Confirm qualifiers against the trading partner's implementation guide.

**Typical system roles**

| System | Role with intermediaries |
| --- | --- |
| PLM | Tech packs, BOMs, sample approvals shared with agent and factory |
| ERP | Purchase orders, vendor master, commission accruals, landed cost |
| Supplier portal | Factory onboarding, compliance documents, audit results, corrective actions |
| Costing tool | Standard cost templates and quote comparison |
| Inspection and testing platform | Booking, reports, defect analytics |
| Transport management and forwarder platforms | Booking, tracking, documents |

**Relational model for intermediary relationships**

```sql
CREATE TABLE party (
  party_id      BIGINT PRIMARY KEY,
  legal_name    TEXT NOT NULL,
  gln           VARCHAR(13),
  country_code  CHAR(2) NOT NULL,
  party_role    TEXT NOT NULL   -- BUYER, BUYING_OFFICE, AGENT, TRADER, FACTORY, SUBCONTRACTOR, MILL
);

CREATE TABLE intermediary_agreement (
  agreement_id             BIGINT PRIMARY KEY,
  buyer_id                 BIGINT NOT NULL REFERENCES party(party_id),
  intermediary_id          BIGINT NOT NULL REFERENCES party(party_id),
  model                    TEXT NOT NULL,        -- OFFICE, AGENT, TRADER
  fee_basis                TEXT NOT NULL,        -- PCT_FOB, FIXED, COST_PLUS, HYBRID
  fee_rate                 NUMERIC(6,4),
  fee_cap_annual           NUMERIC(14,2),
  factory_paid_fee_allowed BOOLEAN NOT NULL DEFAULT FALSE,
  valid_from               DATE NOT NULL,
  valid_to                 DATE
);

CREATE TABLE purchase_order (
  po_id                BIGINT PRIMARY KEY,
  buyer_id             BIGINT NOT NULL REFERENCES party(party_id),
  factory_id           BIGINT NOT NULL REFERENCES party(party_id),
  agreement_id         BIGINT REFERENCES intermediary_agreement(agreement_id),  -- NULL means direct
  contracting_party_id BIGINT NOT NULL REFERENCES party(party_id),              -- buyer or trader
  incoterm             CHAR(3) NOT NULL,
  fob_value            NUMERIC(14,2) NOT NULL,
  ship_date            DATE NOT NULL
);

-- Commission accrued per intermediary and month (PostgreSQL syntax)
SELECT a.intermediary_id,
       DATE_TRUNC('month', po.ship_date) AS month,
       SUM(po.fob_value * a.fee_rate)    AS commission_accrued
FROM purchase_order po
JOIN intermediary_agreement a ON a.agreement_id = po.agreement_id
WHERE a.fee_basis = 'PCT_FOB'
GROUP BY a.intermediary_id, DATE_TRUNC('month', po.ship_date)
ORDER BY month, a.intermediary_id;
```

Syntax and functions vary across database engines. The buyer should own the vendor master and factory contact data, because relationship data held only by an agent is lost when the agent changes.

### Governance and Performance Management

| KPI | What it shows |
| --- | --- |
| On-time in-full (OTIF) | Delivery performance of factories and of the intermediary's follow-up |
| First-pass sample approval rate | Quality of specification and development support |
| Inspection pass rate and customer return rate | Quality at origin and at shelf |
| Landed cost variance | Gap between planned and actual cost to the receiving dock |
| Share of volume with mapped Tier 2 and Tier 3 | Visibility below Tier 1 |
| Audit findings and corrective action closure time | Compliance effectiveness |
| Intermediary cost as a percentage of FOB value | Efficiency of the sourcing model |
| Factory concentration (for example by share of volume) | Dependency risk |
| Unauthorized subcontracting incidents | Control of hidden production |

**Governance practices**

- Quarterly business reviews with scorecards, and performance adjustments to fees when contracted.
- Annual market test or benchmark of fee levels and service scope.
- Periodic buyer-led factory visits and independent re-inspections to validate reports.
- A written escalation path for quality and compliance failures.

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| Hidden factory payments | Agent receives commissions or rebates from factories, biasing recommendations | Contractual ban or disclosure, audit rights, interviews with factories |
| Price inflation incentive | Commission on FOB rewards higher prices | Fixed fees, tiered rates, savings sharing, independent benchmarking |
| Opaque margin | Trader margin and sub-agent fees unseen | Open-book terms, disclosure of sub-agents |
| Unauthorized subcontracting | Factory moves production to an unapproved site | Site-level audits, production monitoring, penalties |
| Lock-in | Agent controls factory relationships and data | Buyer-owned vendor master, limited non-circumvention terms, transition clauses |
| Specification drift | Material or construction substitution to cut cost | Change control, lab testing, teardown checks |
| Weak oversight of the intermediary | Buyer assumes the agent handles everything | Independent inspections, KPI reporting, direct factory contact |
| Concentration | Agent steers volume to a small set of preferred factories | Volume allocation rules, second-source requirements |
| Intellectual property leakage | Designs shared with several factories through the intermediary | Confidentiality clauses, restricted access, tracked file sharing |
| Customs valuation errors | Commission or margin treated incorrectly in customs value | Written agreements, customs advice, consistent invoicing |

### Selecting an Intermediary Model

```mermaid
flowchart TD
    Q1{"Annual FOB volume in the origin above the in-house break-even?"}
    Q1 -- "No" --> Q2{"Small or fragmented orders, or need consolidation and financing?"}
    Q1 -- "Yes" --> Q3{"Is control of cost, compliance and data critical?"}
    Q2 -- "Yes" --> A1["Trading company or merchant (principal)"]
    Q2 -- "No" --> Q5{"Need a factory network and follow-up capacity?"}
    Q5 -- "Yes" --> A2["Independent buying agent with open-book commission"]
    Q5 -- "No" --> A3["Direct factory contracts managed by a small central team"]
    Q3 -- "Yes" --> A4["Own buying office"]
    Q3 -- "Partly" --> A5["Hybrid: own office for core volume, agent for long tail"]
```

| Question | Leans toward | Trade-off |
| --- | --- | --- |
| Is the buyer new to the origin and needs speed? | Agent or trader | Less visibility and control |
| Is annual volume large and stable? | Own office or hybrid | Fixed cost and organizational effort |
| Are orders small, frequent and varied? | Trader or agent | Higher unit cost or weaker oversight |
| Does the category carry high safety, chemical or forced-labor risk? | Own office or tightly governed agent with sub-tier disclosure | Higher cost |
| Does the buyer need supplier finance? | Trader or finance-capable agent | Price premium |
| Is a long-term factory partnership strategic? | Direct relationship supported by office | Commitment and concentration risk |

### Current Trends

- **Shift to direct sourcing and hybrid models** as large buyers build offices in core origins while keeping agents for long-tail categories and new origins.
- **Digital product development:** 3D design and virtual samples reduce physical sample rounds, and shared PLM platforms give intermediaries and factories common data. [Inference: the extent of sample reduction depends on category and factory capability.]
- **Fee model change:** more buyers move from pure percentage commissions to fixed fees or performance-linked structures.
- **Traceability and due diligence pressure:** import controls and due diligence laws push buyers to require sub-tier disclosure and verifiable origin data from every intermediary.
- **Nearshoring and multi-country sourcing:** buyers split production across origins, which increases demand for regional offices and agents who know several markets.
- **Platform-based sourcing:** online sourcing platforms serve small brands, with the buyer bearing most of the qualification and quality work.

### Implementation Checklist

1. Define the intermediary strategy by category and origin, using volume, risk and break-even analysis.
2. Decide whether each relationship is an agency, a principal sale or an office, and document it with legal and customs advisors, including the importer-of-record and customs valuation approach.
3. Select intermediaries through a structured process covering references, compliance record, factory network, systems capability and financial strength.
4. Negotiate the agreement with the clauses above, especially disclosure of third-party payments, open-book rights, data ownership and transition terms.
5. Standardize specification, costing and inspection templates so that results are comparable across factories and intermediaries.
6. Set identifiers and data flows (GLN, GTIN, EDI) and give the buyer direct access to orders, reports and factory data.
7. Implement an independent verification layer: third-party inspections, audit sampling and periodic factory visits.
8. Collect Tier 2 and Tier 3 supplier declarations on each purchase order and store them with the order record.
9. Review KPIs and fees each quarter, benchmark the model annually and rebalance volume among factories and intermediaries.
10. Prepare an exit plan for each critical intermediary, covering factory contacts, data export and a qualified alternative.

**Key Points**

- Intermediaries trade cost, speed and capability against control and visibility. The right model differs by category, origin and buyer scale.
- Agency and principal structures differ in title, liability and customs treatment, and the contract and the facts must match the label.
- Fee design drives behavior: a percentage of FOB value rewards higher prices, while fixed or performance-linked fees align better with the buyer's goals.
- Buyers remain accountable as brand owners, so independent verification and sub-tier disclosure are part of the operating model, not optional extras.
- Buyer ownership of factory relationships, vendor master data and order records protects continuity if an intermediary changes.

**Conclusion**

Buying offices and apparel sourcing intermediaries convert a global factory base into an operating supply chain for a brand owner or retailer. Whether the buyer builds its own office, hires an independent agent or buys through a trading company, it should make the choice by comparing total cost, risk and control rather than commission rates alone. Strong programs combine clear role definitions, transparent fees, independent quality and compliance verification, shared data standards and visibility into the supplier tiers beneath the first factory.

**Related Topics**

- Brand owner and retailer structures
- Private label and retailer sourcing models
- Should-cost modeling and open-book costing
- Customs valuation, first sale and importer-of-record planning
- Supplier code of conduct, social audits and remediation programs
- Third-party inspection, AQL sampling and testing programs
- Multi-tier supplier mapping and traceability
- Time-and-action calendars and production planning
- Sourcing hub selection and nearshoring
- Product lifecycle management for apparel development