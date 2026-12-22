## Coopetition and Collaboration Barriers


### Overview

**Coopetition** is the simultaneous pursuit of cooperation and competition between the same actors. The term was popularized by Brandenburger and Nalebuff (1996) and developed in management research by Bengtsson and Kock (2000). Two firms may share a distribution network, pool purchasing volume, or fund common traceability infrastructure while remaining rivals for the same end customers.

In a tiered supply chain, coopetition appears wherever a firm's collaboration partner is also a competitor, or a partner of a competitor. Typical cases are:

- Competing buyers sharing a common Tier-1 or Tier-2 supplier.
- A supplier that also sells directly to its customer's customers.
- Rival manufacturers jointly funding a pre-competitive data utility.
- Competing carriers or retailers consolidating freight.

**Collaboration barriers** are the structural, relational, informational, technological, legal, and organizational obstacles that prevent or degrade collaboration. Coopetition amplifies every common barrier, because partners must share enough to create joint value while protecting what differentiates them. A firm can only exploit one without the other if it designs governance explicitly for both.

This topic covers:

- Why coopetition arises and the forms it takes across tiers.
- Theoretical lenses for analyzing it.
- Quantitative models for sustaining cooperation and allocating joint gains.
- A taxonomy of collaboration barriers.
- Antitrust and information-governance constraints.
- Mitigation mechanisms, an implementation roadmap, and measurement.

Outcomes vary widely by industry, jurisdiction, market structure, and partner maturity. Nothing here is legal advice.

### Foundational Concepts

**Terminology**

| Term | Meaning |
| --- | --- |
| Coopetition | Simultaneous cooperation and competition between the same parties, often in different activities or market segments |
| Value net | Brandenburger and Nalebuff's map of players: customers, suppliers, competitors, and complementors |
| Complementor | A player whose product or service raises customers' valuation of your offering |
| Pre-competitive collaboration | Joint work on activities that do not directly determine competitive position, such as standards, safety, sustainability audits, or basic logistics |
| Horizontal relationship | Between firms at the same tier or stage, such as two retailers or two Tier-1 suppliers |
| Vertical relationship | Between adjacent tiers, such as a buyer and its supplier |
| Competitively Sensitive Information (CSI) | Non-public information that could influence rivals' market behavior, such as future prices, costs, margins, capacity plans, customer terms, and strategy |
| Clean team | A restricted group, often external advisors or specified employees under confidentiality rules, that may see sensitive data and release only aggregated or sanitized outputs |
| Neutral third party | An independent operator (consultant, trustee, logistics integrator, or platform) that pools data or runs shared services without being a competitor |
| Free-riding | Benefiting from collective effort without contributing a fair share |
| Opportunism | Self-interest pursued with guile, such as withholding information, misrepresenting costs, or exploiting dependence |
| Asset specificity | The degree to which an investment loses value if used outside a particular relationship |
| Hold-up | Exploitation of a partner after it has made relationship-specific investments |
| Data space | A governed, federated environment in which participants exchange data under agreed usage rules while retaining control over their own data |

**Coopetition versus related relationship types**

| Aspect | Pure Competition | Pure Cooperation | Coopetition |
| --- | --- | --- | --- |
| Objective | Win share from rivals | Joint value creation | Joint value creation in some activities, rivalry in others |
| Information | Guarded | Broadly shared | Selectively shared under classification rules |
| Governance | Market and law | Contracts and trust | Contracts, structural firewalls, neutral intermediaries |
| Tension | External only | Low | Internal and external; managers face contradictory demands |
| Stability | Depends on market | High if aligned | Fragile unless separation and governance are designed |

**Core ideas**

1. **Added value.** In the value-net view, the most a player can sensibly capture is bounded by what it adds to the game. A player that is easily replaced has little bargaining power.
2. **Expanding the pie versus dividing it.** Cooperation increases total value, while competition determines how it is divided. Coopetition tries to keep both mechanisms productive.
3. **Separation principle.** Bengtsson and Kock observed that firms commonly cooperate in activities distant from the customer (such as upstream R&D and logistics) and compete in activities close to the customer (such as marketing and pricing). Separation can also be organizational, with different units or people handling the cooperative and competitive interfaces.
4. **Paradox of coopetition.** Individuals inside firms may experience ambivalence and conflicting loyalties. Managing this tension is an organizational task, not only a contractual one.

### Coopetition Forms in Tiered Supply Chains

| Form | Description | Typical Benefit | Primary Risk |
| --- | --- | --- | --- |
| Horizontal buyer coopetition | Competing buyers pool purchasing volume, consolidate inbound or outbound freight, or share warehouses | Scale economies, lower unit logistics cost, reduced emissions | Antitrust exposure, uneven benefit distribution, leakage of volume or cost data |
| Horizontal supplier coopetition | Competing suppliers share capacity, jointly develop standards, or co-invest in tooling | Resilience, standardization, reduced customer audit burden | Price coordination suspicion, capacity-allocation disputes |
| Vertical dual-role coopetition | A partner is simultaneously a supplier and a competitor to its own customer, for example through forward integration or direct-to-consumer channels | Retained scale and specialized capability | Mistrust, channel conflict, misuse of customer data |
| Diagonal or shared-supplier coopetition | Competitors depend on the same Tier-1 or Tier-2 source | Joint risk visibility, joint qualification of alternates | Allocation conflicts, shortage gaming, supplier played against its customers |
| Platform and ecosystem coopetition | A platform owner hosts third parties while also competing with them | Reach, shared infrastructure | Data advantage and rule-setting asymmetry |
| Pre-competitive industry consortia | Rivals fund common infrastructure such as traceability standards, shared supplier audits, recycling schemes, or data ecosystems | Reduced duplication, "audit fatigue" relief for suppliers | Free-riding, governance deadlock, competition-law scrutiny |

Commonly cited illustrations include a leading smartphone maker sourcing displays and memory from a component maker that is also a smartphone rival, and a joint small-car plant operated by two competing automakers in the Czech Republic. Other examples are automotive industry data-sharing initiatives such as Catena-X and early automaker-backed B2B procurement exchanges that drew supplier concern and regulatory attention. [Unverified: confirm current status, scope, and details of each initiative before citing.]

```mermaid
flowchart TB
    subgraph Downstream["Downstream - Competing Buyers"]
        OA["OEM A"]
        OB["OEM B"]
        OC["OEM C"]
    end
    subgraph TierOne["Tier-1"]
        T1["Shared Tier-1 Supplier"]
    end
    subgraph TierTwo["Tier-2"]
        T2A["Tier-2 Source X - sole source of critical input"]
        T2B["Tier-2 Source Y - alternate under qualification"]
    end
    NO["Neutral Operator and Clean Team"]

    OA -->|"orders"| T1
    OB -->|"orders"| T1
    OC -->|"orders"| T1
    T1 -->|"orders"| T2A
    T1 -.->|"qualification"| T2B

    OA <-.->|"compete in end market"| OB
    OB <-.->|"compete in end market"| OC
    OA <-.->|"compete in end market"| OC

    OA -.->|"sanitized data"| NO
    OB -.->|"sanitized data"| NO
    OC -.->|"sanitized data"| NO
    T1 -.->|"capacity and sub-tier data"| NO
    NO -.->|"aggregated risk and savings reports"| OA
    NO -.->|"aggregated risk and savings reports"| OB
    NO -.->|"aggregated risk and savings reports"| OC
```

Key observations:

- Solid arrows are commercial flows. Dashed arrows are competitive tension or information flows.
- The competitors never exchange sensitive data directly. The neutral operator receives sanitized inputs and returns only aggregated outputs.
- The shared Tier-1 supplier is both a source of joint value (consolidated volume) and a potential channel for information leakage between rivals.

### Relationship Positioning

Positioning along two relative axes helps diagnose which governance posture is needed. The axes are teaching abstractions, and the same pair of firms can sit in different quadrants for different activities.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" font-family="Arial, Helvetica, sans-serif">
<text x="390" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Relationship Positioning Matrix (svg_diagram)</text>
<rect x="110" y="50" width="300" height="170" fill="#fde68a" stroke="#475569" stroke-width="1.5" />
<rect x="410" y="50" width="300" height="170" fill="#7dd3fc" stroke="#475569" stroke-width="1.5" />
<rect x="110" y="220" width="300" height="170" fill="#f1f5f9" stroke="#475569" stroke-width="1.5" />
<rect x="410" y="220" width="300" height="170" fill="#bbf7d0" stroke="#475569" stroke-width="1.5" />
<text x="260" y="105" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Arm's-Length Rivalry</text>
<text x="260" y="132" text-anchor="middle" font-size="12" fill="#0f172a">Spot purchasing, adversarial</text>
<text x="260" y="150" text-anchor="middle" font-size="12" fill="#0f172a">negotiation, guarded data</text>
<text x="560" y="105" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Coopetition</text>
<text x="560" y="132" text-anchor="middle" font-size="12" fill="#0f172a">Joint logistics or procurement,</text>
<text x="560" y="150" text-anchor="middle" font-size="12" fill="#0f172a">shared data utilities, while</text>
<text x="560" y="168" text-anchor="middle" font-size="12" fill="#0f172a">remaining rivals in end markets</text>
<text x="260" y="275" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Independence</text>
<text x="260" y="302" text-anchor="middle" font-size="12" fill="#0f172a">Little interaction or rivalry,</text>
<text x="260" y="320" text-anchor="middle" font-size="12" fill="#0f172a">for example firms in unrelated segments</text>
<text x="560" y="275" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Alliance / Partnership</text>
<text x="560" y="302" text-anchor="middle" font-size="12" fill="#0f172a">Deep joint planning and shared</text>
<text x="560" y="320" text-anchor="middle" font-size="12" fill="#0f172a">savings, little direct rivalry</text>
<text x="105" y="62" text-anchor="end" font-size="12" fill="currentColor">High</text>
<text x="105" y="388" text-anchor="end" font-size="12" fill="currentColor">Low</text>
<text x="40" y="220" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 40 220)">Degree of competition →</text>
<text x="110" y="410" text-anchor="start" font-size="12" fill="currentColor">Low</text>
<text x="710" y="410" text-anchor="end" font-size="12" fill="currentColor">High</text>
<text x="410" y="432" text-anchor="middle" font-size="13" fill="currentColor">Degree of cooperation →</text>
<text x="410" y="458" text-anchor="middle" font-size="11" fill="currentColor">Positions are relative and can differ by activity within the same pair of firms</text>
</svg>

### Theoretical Lenses

| Lens | Core Idea | What It Explains |
| --- | --- | --- |
| Game theory | Payoffs from cooperation, defection, and the repeated nature of interaction | Opportunism, short-termism, conditions under which cooperation is self-enforcing |
| Transaction Cost Economics (Williamson) | Asset specificity, bounded rationality, and opportunism raise the cost of governing exchanges | Hold-up fears, reluctance to make dedicated investments, contract complexity |
| Relational View (Dyer and Singh, 1998) | Relational rents arise from relationship-specific assets, knowledge-sharing routines, complementary resources, and effective governance | Why collaboration can yield advantages, and why partners protect core resources |
| Resource Dependence Theory | Firms act to manage dependence on critical external resources | Power imbalance, reluctance to rely on a single partner, joint action on shared suppliers |
| Social exchange and trust theory | Reciprocity and trust develop through repeated, fair exchange | Trust deficits, retaliation, reputation effects |
| Paradox theory | Contradictory demands must be managed simultaneously rather than resolved once | Manager ambivalence, internal conflict between sales and collaboration roles |
| Competition law and institutional theory | Legal and normative environments constrain what partners may agree or exchange | Information-exchange limits, structural firewalls, compliance overhead |

### Mathematical Models

Models in this section are stylized and rely on simplifying assumptions. They explain mechanisms and do not predict results for a specific partnership.

**1. Added value of a player.** Let $N$ be the set of players and $v(S)$ the total value that coalition $S$ can create. The added value of player $i$ is:

$$AV_i = v(N) - v(N \setminus \{i\})$$

A player with low $AV_i$ is easily replaced and has limited leverage. A player with high $AV_i$ can reasonably expect a larger share of joint gains.

**2. Sustaining cooperation in a repeated game.** Consider a repeated prisoner's-dilemma-type interaction, such as repeatedly sharing data or capacity. Payoffs per period are:

- $T$: temptation (defect while the other cooperates)
- $R$: reward for mutual cooperation
- $P$: punishment for mutual defection
- $S$: sucker's payoff (cooperate while the other defects)

with $T > R > P > S$. Let $\delta \in (0,1)$ be the discount factor, the weight placed on future periods. Under a grim-trigger strategy (cooperate until the partner defects, then defect forever), the present value of cooperating forever is $R/(1-\delta)$. The present value of defecting now is $T + \delta P/(1-\delta)$. Cooperation is sustainable when:

$$\frac{R}{1-\delta} \ge T + \frac{\delta P}{1-\delta} \quad\Longleftrightarrow\quad \delta \ge \frac{T-R}{T-P}$$

Interpretation: cooperation is easier to sustain when the relationship is expected to be long (high $\delta$), the temptation $T - R$ is small, and the penalty for breakdown $R - P$ is large. Short contract horizons, high turnover, and one-off projects lower $\delta$ and raise the risk of defection.

**3. One-shot trust threshold (assurance game).** Suppose a partner will reciprocate with probability $q$, and payoffs satisfy $R > T \ge P > S$. Cooperating has expected value $qR + (1-q)S$ and defecting has expected value $qT + (1-q)P$. Cooperation is preferred when:

$$q \ge \frac{P - S}{(R - T) + (P - S)}$$

When mutual cooperation is strongly rewarding and defecting is not very tempting, a modest belief in partner reciprocity suffices. Building that belief through transparency, monitoring, and staged commitments lowers the threshold in practice. [Inference: real payoffs are rarely known precisely, so this is a reasoning aid rather than a calibration tool.]

**4. Fair allocation of joint gains: Shapley value.** For $n$ players and characteristic function $v$, the Shapley value of player $i$ is its average marginal contribution over all orderings in which the coalition could form:

$$\phi_i(v) = \sum_{S \subseteq N \setminus \{i\}} \frac{|S|!\,(n-|S|-1)!}{n!}\,\bigl[v(S \cup \{i\}) - v(S)\bigr]$$

Properties include efficiency ($\sum_i \phi_i = v(N)$), symmetry (equivalent players receive equal shares), and the null-player property (a player who adds nothing receives nothing). Stability is checked separately by testing whether the allocation lies in the **core**, meaning no sub-coalition $S$ could do better alone:

$$\sum_{i \in S} x_i \ge v(S) \quad \text{for all } S \subseteq N, \qquad \sum_{i \in N} x_i = v(N)$$

Exact Shapley computation grows factorially with $n$, so large consortia usually use approximations or simpler proportional rules. Shapley is one defensible rule among several, and partners may prefer proportional-to-volume or proportional-to-investment schemes.

**5. Expected value of information sharing under safeguards.** Let $\sigma$ denote a safeguard configuration (for example, direct sharing, aggregation, or a clean team). Then:

$$\Delta V(\sigma) = B(\sigma) - p(\sigma)\,L - C(\sigma)$$

where $B$ is the collaboration benefit enabled, $p$ is the probability of harmful misuse or leakage, $L$ is the loss if misuse occurs, and $C$ is the safeguard cost. Stronger safeguards usually reduce $p$ and sometimes reduce $B$ (less granular data) while increasing $C$. Legal feasibility is a hard gate rather than a cost term: an arrangement that breaches competition law is excluded regardless of $\Delta V$. All parameters are subjective estimates and are uncertain. [Inference]

**6. Barrier prioritization score.** For barrier $b$ with likelihood $\ell_b \in [0,1]$, severity $s_b \in \{1,\dots,5\}$, and expected mitigation effectiveness $m_b \in [0,1]$:

$$\text{Priority}_b = \ell_b \cdot s_b \cdot (1 - m_b)$$

Higher scores indicate barriers needing attention first. This is a design choice rather than a standard method. [Inference]

**7. Fairness index.** For participant $j$ with benefit $b_j$ and contribution $c_j$ (volume, investment, or data provided):

$$F_j = \frac{b_j / \sum_k b_k}{c_j / \sum_k c_k}$$

Values near 1 indicate that benefits are proportional to contribution. Persistent values well below 1 flag a participant who may disengage.

### Example: Conditions for Sustaining Cooperation

This example evaluates the repeated-game condition for a data-sharing arrangement between two competitors. Per-period payoffs are $T=10$, $R=6$, $P=2$ in arbitrary units (hypothetical).

**Example**

```python
T, R, P = 10, 6, 2   # temptation, mutual-cooperation reward, mutual-defection payoff

threshold = (T - R) / (T - P)
print(f"Critical discount factor: {threshold:.3f}")
print("delta | cooperate | defect-once | sustainable")

for d in [0.30, 0.50, 0.70, 0.90]:
    coop = R / (1 - d)                    # value of cooperating forever
    defect = T + d * P / (1 - d)          # defect now, then mutual defection forever
    print(f"{d:>5.2f} | {coop:>9.3f} | {defect:>11.3f} | {coop >= defect - 1e-12}")
```

**Output**

```text
Critical discount factor: 0.500
delta | cooperate | defect-once | sustainable
 0.30 |     8.571 |      10.857 | False
 0.50 |    12.000 |      12.000 | True
 0.70 |    20.000 |      14.667 | True
 0.90 |    60.000 |      28.000 | True
```

Interpretation: when the partners place low weight on the future ($\delta=0.30$), defecting is more attractive and cooperation is not self-enforcing. At the critical value they are indifferent. Above it, long-term cooperation dominates. Practical levers that raise effective $\delta$ include longer contract horizons, multi-project relationships, reputation systems, and staged commitments. Levers that raise the penalty for defection include exit clauses and loss of preferred-partner status.

### Example: Allocating Joint Savings with the Shapley Value

Three competing retailers (A, B, C) consider pooling inbound freight through a neutral operator. Annual savings (in thousands of USD, hypothetical) depend on which retailers participate, because lane overlap and volume density differ by combination. Singletons save nothing. The pairs A+B, A+C, and B+C save 30, 20, and 40, and all three together save 90.

**Example**

```python
from itertools import permutations, combinations

players = ["A", "B", "C"]
v = {
    frozenset(): 0,
    frozenset("A"): 0, frozenset("B"): 0, frozenset("C"): 0,
    frozenset("AB"): 30, frozenset("AC"): 20, frozenset("BC"): 40,
    frozenset("ABC"): 90,
}

def shapley(players, v):
    phi = {p: 0.0 for p in players}
    orders = list(permutations(players))
    for order in orders:
        coalition = frozenset()
        for p in order:
            new = coalition | {p}
            phi[p] += v[new] - v[coalition]   # marginal contribution in this ordering
            coalition = new
    return {p: phi[p] / len(orders) for p in players}

phi = shapley(players, v)

coalitions = [frozenset(c) for r in (1, 2) for c in combinations(players, r)]
in_core = all(sum(phi[p] for p in S) >= v[S] - 1e-9 for S in coalitions)

print("Shapley values (k USD):")
for p in players:
    print(f"  {p}: {phi[p]:.2f}")
print(f"Total allocated: {sum(phi.values()):.2f} (grand coalition value: {v[frozenset(players)]})")
print(f"Allocation in core: {in_core}")
```

**Output**

```text
Shapley values (k USD):
  A: 25.00
  B: 35.00
  C: 30.00
Total allocated: 90.00 (grand coalition value: 90)
Allocation in core: True
```

Interpretation: B has the largest marginal contributions across coalition orderings (its pairs with A and C are the most valuable), so it receives the largest share. An equal split of 30 each would under-reward B and over-reward A relative to marginal contributions, which could breed resentment or exit risk. Because the allocation is in the core, no pair of retailers can do better by leaving the grand coalition, which supports stability. Real arrangements add transaction costs, risk preferences, and bargaining power, so Shapley values are a negotiating reference and not a binding formula.

### Collaboration Barriers

#### Barrier Taxonomy

| Category | Typical Barriers | Observable Symptoms |
| --- | --- | --- |
| Strategic and economic | Fear of value appropriation and free-riding, unequal benefit distribution, erosion of differentiation, misaligned objectives and time horizons, unclear business case with costs up front and benefits diffuse | Stalled pilots, demands for guaranteed returns before commitment, benefit disputes |
| Relational and trust | History of opportunism, asymmetric reciprocity, reputational concerns, rivalry-driven suspicion, individual loyalty conflicts | Minimal data shared, frequent verification demands, blame in meetings |
| Informational | Information asymmetry, fear of disclosing CSI, inconsistent definitions and data quality, strategic distortion such as inflated forecasts or shortage gaming | Conflicting numbers, late or filtered data, forecast bias |
| Legal and regulatory | Competition-law limits on exchange between rivals, data protection and confidentiality duties, contract and liability uncertainty | Counsel veto, excessive caution, agreements limited to trivial scope |
| Technological | Incompatible systems, weak master data, lack of interoperability standards, cybersecurity concerns, cost of integration for smaller partners | Manual data handling, spreadsheet exchange, long onboarding times |
| Organizational and cultural | Functional silos, KPI conflicts (for example, buyers measured on price only), lack of executive sponsorship, "not invented here" attitudes, limited capacity or skills, cultural and language differences | Initiatives stall at working level, high staff turnover in the collaboration team |
| Power and governance | Dominant partner imposes terms, dependence and lock-in, deadlock in joint decision-making, unclear decision rights | Compliance without commitment, passive resistance, escalation overload |
| Network and multi-tier structural | Lack of contractual privity with sub-tier suppliers, invisible deeper tiers, conflicting requests to the same supplier from multiple customers (supplier fatigue), shared-supplier capacity contention | Mapping stops at Tier-1, duplicated questionnaires, supplier prioritizing the largest customer |
| Measurement and accountability | No agreed baseline, attribution disputes, benefits that are intangible or delayed, no independent validation | Disagreements over whether benefits are real, abandonment after the first review |

#### Why Coopetition Intensifies Barriers

1. **Information value is asymmetric.** Sharing the same data may help the collective while directly benefiting a rival.
2. **Defection is harder to detect.** A rival can use shared knowledge in its own competitive actions without visible breach.
3. **Legal constraints bind most tightly on horizontal links.** Competition law is stricter about exchanges between rivals than between buyer and seller.
4. **Internal conflict.** Employees at the cooperative interface (for example, logistics) and the competitive interface (for example, sales) can work against each other unless roles and incentives are separated.
5. **Shortage dynamics.** When a shared supplier is capacity-constrained, each competing buyer is tempted to inflate orders to secure allocation. This is the shortage-gaming mechanism associated with the bullwhip effect, the amplification of demand variability as orders move upstream.

```mermaid
flowchart LR
    A["Low trust and fear of opportunism"] --> B["Data withheld or distorted"]
    B --> C["Poor joint decisions and visible failures"]
    C --> D["Blame and attribution disputes"]
    D --> A
    M1["Staged commitments and quick wins"] -.->|"break loop"| A
    M2["Neutral operator and data classification"] -.->|"break loop"| B
    M3["Independent validation and fair allocation"] -.->|"break loop"| D
```

The diagram shows a reinforcing loop in which distrust degrades information quality, which degrades outcomes, which further erodes trust. Mitigations act as intervention points that interrupt the loop at different stages.

#### Early-Warning Indicators

- Declining data contribution rates or freshness from a participant.
- Rising frequency of formal escalations or legal reviews of routine requests.
- Meetings attended by delegates without decision authority.
- Divergence between partner-reported and independently measured performance.
- Repeated requests for exceptions to the agreed data rules.
- Participants shifting volume away from the shared arrangement.

#### Barrier Diagnosis and Prioritization

1. List barriers using the taxonomy, with evidence rather than assumptions.
2. Score likelihood, severity, and expected mitigation effectiveness for each barrier using the priority score.
3. Separate **gating barriers** (legal infeasibility, absence of an executive sponsor), which must be resolved before proceeding, from **scalable barriers**, which can be improved iteratively.
4. Assign an owner, a mitigation, and a review date to each prioritized barrier.
5. Reassess at each governance review, because barriers shift as the relationship matures.

### Antitrust and Legal Constraints

Competition law is the most distinctive constraint on horizontal coopetition. The summary below is general and jurisdiction-dependent, and counsel specializing in competition law should be consulted before any information exchange or joint activity between competitors.

**General principles (widely applicable, details vary)**

- Agreements among competitors on prices, output, customer or territory allocation, or bid coordination are treated with the greatest severity in most jurisdictions, regardless of purpose.
- Collaboration with credible efficiency benefits, such as joint logistics, standardization, or joint purchasing with limited market power, is typically assessed on its competitive effects, weighing efficiencies against harm. This is often called a rule-of-reason or effects-based analysis.
- Exchange of CSI between competitors can be unlawful even without an explicit agreement on conduct, because it can reduce strategic uncertainty. Risk generally rises with how current, granular, specific to individual firms, and forward-looking the information is, and with how concentrated the market is.
- A common supplier or platform that relays one competitor's sensitive information to another can facilitate collusion. This is often described as a hub-and-spoke concern.
- Joint purchasing is typically scrutinized for buyer power and the combined market position of participants. Some regimes use market-share indicators, such as a commonly cited 15% indicator in EU guidance, to signal lower risk. [Unverified: confirm current thresholds and guidance text. Both EU and US guidance have been revised in recent years, and some US agency guidance has been withdrawn.]
- Data protection, trade-secret, and contractual confidentiality obligations apply independently of competition law.

**Red flags to avoid in coopetition forums**

- Discussing future prices, discounts, margins, bids, or intended capacity changes.
- Coordinating how to negotiate against a shared supplier, or boycotting a supplier, beyond a legally assessed joint-purchasing structure.
- Allocating customers, regions, or products among participants.
- Exchanging disaggregated, recent, firm-specific cost or volume data directly.
- Holding unstructured meetings without agendas, minutes, or counsel presence.

**Common safeguards**

- Written antitrust protocol and training for participants.
- Agendas and minutes reviewed by counsel, with a procedure for stopping a discussion that drifts into sensitive topics.
- Clean teams and neutral third parties for any sensitive data.
- Aggregation, anonymization, historical or time-lagged data, and minimum participant counts before releasing results.
- Defined scope limited to the pre-competitive purpose, plus documented efficiency justification.
- Pre-clearance or informal consultation with competition authorities where available and appropriate.

### Information Governance

#### Sensitivity Classes

The following classes (named S0 to S3 to avoid confusion with supply chain tiers) structure what may be shared and how.

| Class | Description | Examples | Sharing Rule |
| --- | --- | --- | --- |
| S0 Public | Already published or freely available | Published sustainability reports, public certifications | Share openly |
| S1 Operational, non-sensitive | Needed for a defined joint purpose and not competitively sensitive | Standard interface specifications, shipment status for shared lanes | Share under a data-use agreement with need-to-know |
| S2 Sensitive but transformable | CSI that can be aggregated, anonymized, delayed, or historical | Combined demand by region, industry-average lead times, aggregated risk exposure | Route via neutral third party or clean team with legal review |
| S3 Restricted | Competitively sensitive and not transformable | Future prices, unit costs, margins, strategic plans, customer-specific terms | Do not exchange between competitors |

```mermaid
flowchart TD
    A["Proposed data element"] --> B{"Public or already published?"}
    B -- "Yes" --> S0["S0: Share openly"]
    B -- "No" --> C{"Competitively sensitive: prices, costs, margins, future capacity, strategy, customer terms?"}
    C -- "No" --> D{"Needed for a defined joint purpose?"}
    D -- "No" --> X["Do not share"]
    D -- "Yes" --> S1["S1: Share under data-use agreement with need-to-know"]
    C -- "Yes" --> E{"Can it be aggregated, anonymized, delayed, or made historical?"}
    E -- "Yes" --> S2["S2: Route via neutral party or clean team, with legal review"]
    E -- "No" --> S3["S3: Do not exchange between competitors"]
```

#### Sharing Modes

| Mode | Description | Notes |
| --- | --- | --- |
| Direct bilateral exchange | Partners share data one-to-one | Suitable for S1 data between non-competitors, and for buyer-supplier flows when no rival can access it |
| Neutral aggregator | Third party collects sensitive inputs and releases only aggregates | Requires minimum participant counts and release rules to prevent reverse engineering |
| Clean team | Restricted individuals analyze sensitive data and publish sanitized findings | Needs strict access controls, confidentiality undertakings, and audit trails |
| Federated analytics and privacy-enhancing technologies | Computation moves to the data, or techniques such as secure multi-party computation or differential privacy limit disclosure | Maturity and cost vary by use case. [Inference: adoption in supply chains remains limited and implementation-specific.] |
| Data space or consortium platform | Federated environment with common usage policies, identity, and logging | Governance and standards adoption are the main challenges |

**Worked illustration of the expected-value model (hypothetical).** Direct sharing of detailed volumes yields a benefit $B = 500$, with leakage probability $p = 0.10$, loss $L = 3000$, and no safeguard cost, so $\Delta V = 500 - 300 = 200$. A clean-team structure costs $C = 80$, reduces leakage probability to $p = 0.03$, and cuts the benefit to $B = 450$ (less granular data), so $\Delta V = 450 - 90 - 80 = 280$. The safeguarded option has higher expected value, but both figures are subjective estimates, and the legal feasibility gate must be satisfied for either option.

### Mitigation Mechanisms

| Barrier Category | Mitigation Mechanisms |
| --- | --- |
| Strategic and economic | Transparent benefit-allocation rule (Shapley or proportional), cost recovery for investors, tiered or staged gain-sharing, defined sharing windows, pilot with limited scope to prove value before scale |
| Relational and trust | Staged expansion of scope, early quick wins, stable named representatives, joint steering committee, transparent shared metrics, graduated dispute resolution |
| Informational | Sensitivity classification, data dictionary and quality standards, neutral aggregation, clean teams, forecast-accuracy tracking to detect distortion, allocation rules at shared suppliers that discourage order inflation (for example, allocation based on historical share rather than current orders) |
| Legal and regulatory | Antitrust protocol, counsel review, documented efficiency rationale, restricted scope, minutes and agendas, data-use and confidentiality agreements |
| Technological | Open standards (for example, GS1 identifiers and common EDI or API formats), API-based exchange, zero-trust security principles, role-based access with audit logs, shared onboarding kits for smaller partners |
| Organizational and cultural | Executive sponsorship on each side, separation of cooperative and competitive roles, collaboration KPIs for staff, training, rotation limits |
| Power and governance | Charter with decision rights and voting rules, neutral chair or operator, exit and data-return terms, minority-protection clauses, balanced representation |
| Network and multi-tier structural | Flow-down clauses requiring Tier-1 suppliers to engage deeper tiers, shared standard supplier questionnaires and joint audits to reduce duplicated requests, sub-tier mapping for critical items, transparent allocation policies at shared suppliers |
| Measurement and accountability | Baselines locked before launch, independent validation, dispute procedure for attribution, pre-agreed counterfactual methods |

### Governance Design for Coopetition

**Structural measures**

- **Scope limitation:** the charter lists the permitted activities and explicitly excludes pricing, bids, product strategy, and customer allocation.
- **Separation by activity:** cooperate on logistics, standards, resilience, and sustainability; compete on product, price, and customer relationships.
- **Separation by people:** assign distinct individuals or units to the cooperative interface and the competitive interface, with documented information barriers.
- **Neutral operator:** an independent party runs shared services, holds pooled data, and issues only aggregated outputs.

**Contractual measures**

- Charter or joint-venture agreement covering purpose, scope, term, and membership criteria.
- Data-use, confidentiality, and IP agreements that cover improvements, background IP, and jointly developed IP.
- Cost-sharing and benefit-allocation rules, including treatment of free-riders.
- Decision rights, voting thresholds, deadlock resolution, and escalation ladder.
- Audit rights, compliance obligations, and sanctions.
- Exit provisions covering data return or deletion, wind-down of shared assets, and restrictions on use of shared knowledge after exit. Post-exit restrictions must be reviewed for enforceability and competition-law compliance.

**Relational measures**

- Regular steering committee reviews and joint retrospectives.
- Transparent dashboards showing contribution and benefit by participant.
- Shared recognition of collective results rather than only firm-level wins.

### Trust Development in Rivalry Contexts

Lewicki and Bunker's three-stage trust model provides a useful progression:

1. **Calculus-based trust:** rests on deterrence, contracts, and monitoring. Appropriate in the first months of a coopetitive arrangement.
2. **Knowledge-based trust:** grows from predictability gained through repeated interaction and consistent behavior.
3. **Identification-based trust:** rests on shared goals and values.

In coopetition, rivalry persists in other domains, so full identification-based trust may be bounded or limited to the cooperative scope. [Inference] A sensible design therefore keeps minimal safeguards in place even at maturity, and expands scope only as demonstrated reliability accumulates.

Practical trust-building steps:

- Start with low-risk, high-visibility activities such as shared safety standards or consolidated empty-return loads.
- Keep promises small and visible, then expand scope after repeated delivery.
- Make the operating rules and data flows auditable by all participants.
- Act visibly and consistently when rules are violated, because inconsistent enforcement erodes trust faster than the violation itself.

### Implementation Roadmap

1. **Define the purpose and pre-competitive scope.** State the problem (for example, inbound freight cost or sub-tier risk visibility) and exclude competitively sensitive topics from the start.
2. **Conduct legal pre-assessment.** Engage competition counsel to evaluate structure, information flows, and market-share exposure before approaching rivals.
3. **Select participants.** Apply criteria such as shared exposure, complementary volumes, willingness to follow rules, and acceptable market-share profile. Avoid including every available partner at launch.
4. **Design governance.** Draft the charter, choose the neutral operator, set decision rights, define the exit terms, and agree the antitrust protocol.
5. **Classify data and design flows.** Apply the S0 to S3 classes, define aggregation and release rules, and establish clean-team procedures and access controls.
6. **Agree the business case and allocation rule.** Set baselines, measurement methods, cost sharing, and benefit allocation, including treatment of late joiners and free-riders.
7. **Pilot.** Start with a limited scope (a few lanes, categories, or critical items), define success criteria, and review after a fixed number of cycles.
8. **Monitor and audit.** Track performance, fairness, and compliance indicators, and run periodic compliance audits of data flows.
9. **Scale deliberately.** Add participants, geographies, or activities using proven templates, and extend into critical sub-tiers through flow-down clauses.
10. **Renew or exit.** Review the arrangement periodically, retire activities with low value, and execute exit terms cleanly when needed.

### Worked Example

**Scenario (hypothetical):** Three competing appliance manufacturers (A, B, C) buy a specialized compressor from the same Tier-1 supplier. That supplier depends on a single Tier-2 source for a critical magnet material. After a disruption, the Tier-1 supplier allocated scarce output unevenly, and each manufacturer inflated its orders to secure supply, which worsened the shortage.

**Joint initiatives agreed:**

1. **Joint inbound consolidation** of overlapping freight lanes, run by a logistics operator.
2. **Aggregated sub-tier risk map**, built by a neutral operator from sanitized supplier disclosures.
3. **Joint qualification of an alternate Tier-2 source**, with qualification costs shared.

**Steps:**

1. **Legal:** counsel confirms the scope, bars price and bid discussions, and approves the information flows. Participants complete antitrust training.
2. **Governance:** a charter sets equal representation on a steering committee, a neutral operator as chair of working sessions, quarterly reviews, and defined exit terms.
3. **Data classification:**
   - Volumes by lane and aggregated exposure to the Tier-2 source are class S2, released to the operator only and returned as aggregates covering at least three participants.
   - Unit costs, supplier prices, and strategic plans are class S3 and are not exchanged.
   - Standard interface specifications are class S1.
4. **Allocation rule at the shared supplier:** the participants ask the Tier-1 supplier to allocate scarce output by historical share rather than by current order size, which removes the incentive to inflate orders.
5. **Savings allocation:** the freight-consolidation savings pool is 90 thousand USD per year. Savings by participant combination are 0 for any single manufacturer, 30 for A+B, 20 for A+C, 40 for B+C, and 90 for all three. These values reproduce the Shapley calculation shown earlier, giving shares of 25 (A), 35 (B), and 30 (C), and the allocation is in the core.
6. **Sub-tier flow-down:** the Tier-1 supplier's contract language requires it to support qualification of the alternate Tier-2 source and to provide sub-tier disclosures to the neutral operator.
7. **Monitoring:** quarterly dashboards show savings by participant, fairness index, data-contribution rates, number of unresolved disputes, and sub-tier visibility coverage. Annual compliance audits test whether any S3 data entered the shared environment.

**Expected qualitative outcomes** (actual magnitudes vary and are unverified here): reduced shortage gaming at the shared supplier, earlier detection of sub-tier risk, lower freight cost per unit, and a documented compliance trail. Residual risks include the neutral operator's own data security, participants leaving the arrangement after receiving shared benefits, and regulatory reinterpretation over time.

### Performance Measurement

| Category | Metric | Purpose |
| --- | --- | --- |
| Value creation | Joint savings versus baseline, service-level improvement, resilience (time to detect and recover from disruption) | Verify that collaboration produces real benefit |
| Fairness | Fairness index $F_j$ per participant, benefit share versus contribution share | Detect imbalance that precedes disengagement |
| Participation and trust | Data-contribution rate, data freshness, SLA adherence, voluntary scope expansion | Gauge commitment and trust |
| Governance | Number and time-to-resolution of disputes, decisions deferred, audit findings | Measure governance health |
| Legal and confidentiality | Confirmed unauthorized access to S2 or S3 data, protocol breaches, training completion | Monitor compliance exposure |
| Network | Sub-tier visibility coverage, supplier survey duplication reduced, number of supplier complaints about duplicate requests | Capture multi-tier benefits and supplier burden |
| Persistence | Share of benefits retained after twelve months, participant retention rate | Detect fading commitment |

Baselines should be recorded before launch. Where feasible, compare participating lanes or items against a comparable non-participating control group so improvements can be attributed to the collaboration rather than to external conditions.

### Common Pitfalls

- Treating coopetition as a purely contractual problem and ignoring the role-conflict and trust dimensions.
- Letting competitors exchange sensitive data directly because "everyone is only trying to help."
- Collaborating on activities close to the customer, such as pricing or customer allocation, instead of limiting scope to pre-competitive activities.
- Using a neutral operator without clear release rules, so aggregates can be reverse-engineered or sensitive outputs leak.
- Failing to address benefit distribution, so the largest contributor or the smallest participant quietly exits.
- Overlooking the shared supplier's position, including allocation rules and the incentive for order inflation during shortages.
- Launching with too many participants, which increases free-rider risk, governance deadlock, and antitrust exposure.
- Ignoring the capacity limits of smaller partners and sub-tier suppliers, which can leave integration costs unevenly borne.
- Neglecting exit provisions, leaving ambiguity over data return, shared assets, and post-exit conduct.
- Assuming that legal clearance at launch remains valid indefinitely, when market shares, guidance, and enforcement practice change.

**Key Points**

- Coopetition is the simultaneous pursuit of cooperation and competition, and it arises in supply chains through shared suppliers, joint logistics or procurement, dual-role relationships, platforms, and pre-competitive consortia.
- The separation principle (cooperate upstream and in pre-competitive activities, compete near the customer) and structural firewalls are the main design tools for managing the tension.
- Cooperation is self-enforcing only when the shadow of the future is long enough, and the critical discount factor $\delta \ge (T-R)/(T-P)$ shows why contract horizon, penalties for breakdown, and repeated interaction matter.
- Fair and transparent benefit allocation, for example via Shapley or proportional rules checked for core stability, is a prerequisite for durable participation.
- Collaboration barriers fall into strategic, relational, informational, legal, technological, organizational, power, network-structural, and measurement categories, and coopetition intensifies each of them.
- Competition law is the distinctive constraint on horizontal coopetition, so information should be classified by sensitivity, and competitively sensitive data should flow only through neutral parties or clean teams, or not at all.
- Trust develops in stages, and in rivalry contexts it is usually bounded, so minimal safeguards remain appropriate even in mature arrangements.
- Multi-tier coopetition needs flow-down clauses, shared questionnaires and audits, and transparent allocation rules at shared suppliers.
- Measurement should track value, fairness, participation, governance, compliance, and persistence against baselines.

**Conclusion**

Coopetition allows rival firms to capture value that neither could achieve alone, particularly in logistics, resilience, standardization, sustainability, and multi-tier visibility. It also concentrates the barriers that undermine collaboration: asymmetric information value, legal limits on exchange between rivals, internal role conflict, and the temptation to free-ride or defect. Successful arrangements limit scope to activities where joint value is clear, route sensitive data through neutral structures, adopt transparent and stable allocation rules, build trust in stages, and monitor fairness and compliance continuously. Governance is the core design problem, and competition-law advice should be treated as a design input from the outset.

**Related Topics**

- Competition law and antitrust compliance for horizontal collaboration
- Joint purchasing groups and buyer consortia design
- Collaborative transportation and horizontal logistics networks
- Neutral operators, clean teams, and data trustee models
- Privacy-enhancing technologies for supply chain data sharing
- Data spaces and industry data ecosystems for supply chains
- Cooperative game theory: Shapley value, core, and nucleolus allocation
- Bullwhip effect, shortage gaming, and supplier allocation rules
- Multi-tier supplier mapping and sub-tier visibility
- Supplier audit consortia and sustainability due diligence collaboration
- Trust, power, and dependence in supplier relationship management
- Joint Business Planning and Shared Savings Programs
- Network governance, charters, and exit management