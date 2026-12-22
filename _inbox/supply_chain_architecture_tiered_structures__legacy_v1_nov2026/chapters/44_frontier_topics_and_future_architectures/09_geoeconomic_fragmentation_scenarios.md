## Geoeconomic Fragmentation Scenarios


### Prerequisites

Each concept below is used later, so it is defined first.

#### Tiered Supply Chain Structure

- **OEM** (original equipment manufacturer): the focal company that sells the finished product.
- **Tier 1** suppliers sell directly to the OEM. **Tier 2** suppliers sell to Tier 1. **Tier 3** and beyond supply sub-components, materials, and commodities.
- A **node** is a site (plant, mine, refinery, warehouse, port). An **arc** is a flow between nodes (a shipping lane, rail line, payment channel, data link).

#### Two Meanings of "Origin"

| Concept | Definition | Who uses it |
| --- | --- | --- |
| **Country of origin (customs)** | Usually where the last substantial transformation occurred, under the applicable rules of origin | Customs authorities, tariff schedules |
| **Value-added origin** | Where the economic value in a product was actually created, summed across all tiers | Analysts, economists, increasingly enforcement agencies |

A product can be customs-labeled as made in one country while much of its value was created in another. This gap is central to the rest of this document.

#### Policy Instruments That Act on Networks

| Instrument | What it does to a node or arc |
| --- | --- |
| **Tariffs** | Add a percentage cost on goods crossing a border |
| **Export controls** | Restrict sale of specified goods, technologies, or equipment to specified destinations or parties |
| **Sanctions and entity or ownership lists** | Prohibit dealings with named parties, often including entities they own |
| **Rules of origin and content thresholds** | Set conditions (for example, minimum regional content) for preferential treatment |
| **Investment screening** | Review or block foreign ownership of sites or firms |
| **Local-content and subsidy rules** | Reward production located in, or sourced from, designated jurisdictions |
| **Data and standards regimes** | Require data localization or incompatible technical standards |
| **Import bans tied to production practices** | Block goods whose upstream tiers fail traceability or compliance tests |

[Unverified] Specific rates, lists, and thresholds change frequently and differ by jurisdiction. The examples in this document are illustrative, and current rules should be confirmed against official sources.

#### Fragmentation Vocabulary

| Term | Meaning |
| --- | --- |
| **Geoeconomic fragmentation** | Policy-driven reorganization of trade, capital, technology, and people flows along geopolitical lines rather than purely economic ones |
| **Decoupling** | Severing economic ties between two economies or blocs |
| **De-risking** | Reducing critical dependencies without full separation |
| **Friend-shoring** | Sourcing from politically aligned countries |
| **Nearshoring / reshoring** | Moving production closer to, or into, the demand market |
| **Connector economy** | A third country whose trade with two rival economies grows while they trade less directly |
| **Transshipment / rerouting** | Passing goods through a third country with little local transformation, to change their customs treatment |

#### Why This Differs From Natural Hazards

| Dimension | Natural hazard (for example, a flood) | Fragmentation |
| --- | --- | --- |
| Source of loss | Physical event | Legal, political, or market rule change |
| What defines exposure | Geography | Nationality, ownership, origin, and technology content |
| Duration | Event, then recovery | Often persistent and path-dependent |
| Adaptive counterparty | No | Yes (rules are revised after firms adapt) |
| Warning signs | Weather and hydrology data | Policy statements, enforcement actions, trade data |

[Inference] Because exposure is defined by legal attributes rather than location alone, two physically distant nodes can be perfectly correlated if they share an ownership parent or origin classification.

---

### Definition and Dimensions

Geoeconomic fragmentation acts along several dimensions at once:

1. **Trade:** tariffs, non-tariff barriers, origin enforcement.
2. **Technology:** export controls, divergent standards, restricted equipment and software flows.
3. **Capital and finance:** sanctions, investment screening, divergent payment systems.
4. **Commodities and energy:** controls on critical minerals, processing capacity, and energy flows.
5. **People and knowledge:** mobility restrictions affecting engineers and managers.

For supply chain architecture, fragmentation matters because it changes which nodes may legally trade with which, at what cost, and with what documentation.

---

### Evidence and Cost Estimates

Estimates come from different methods and scopes, so they are not directly comparable.

- IMF analysis indicates that a severe fragmentation of the global economy could cut global output by up to 7%, with losses of 8 to 12% in some countries if technology is also decoupled, while even limited fragmentation was estimated at about 0.2% of global GDP. [theglobeandmail](https://arc-dev.theglobeandmail.com/business/international-business/article-imf-says-fragmentation-could-cost-global-economy-up-to-7-per-cent-of)
- A World Economic Forum and Oliver Wyman report put the annual cost of current fragmentation at roughly $213 to $307 billion, with severe scenarios reaching about 6.4% of global GDP, and estimated that present policies add 0.2 to 0.3 percentage points to global inflation. [it-online](https://it-online.co.za/?p=317266)
- The same report found that countries outside the major blocs, mostly emerging and developing economies, could lose about 10.7% of output in the most extreme scenario, against 6.4% globally. [it-online](https://it-online.co.za/2026/06/04/global-costs-rise-as-trade-and-financial-fragmentation-spread/)
- A Peterson Institute brief reports that China's share of US goods imports fell from 22% in 2017 to 9% by the end of 2025. [piie](https://www.piie.com/sites/default/files/2026-08/pb26-12.pdf)
- On rerouting, an IMF working paper found that Vietnam's rising exports to the US appear to reflect trade reallocation (rising domestic production and inward investment) rather than pure rerouting, while the picture for other connector countries is unclear. For five of the six countries studied, the evidence did not settle whether gains came from reallocation or rerouting. [cepr](https://cepr.org/index%2ephp/voxeu/columns/demystifying-trade-patterns-fragmenting-world)[imf](https://www.imf.org/en/publications/wp/issues/2025/06/27/demystifying-trade-patterns-in-a-fragmenting-world-567071/index.md)
- IMF data show domestic value added rising across ASEAN economies alongside continued reliance on Chinese inputs. [majalla](https://en.majalla.com/node/333605/business-economy/trumps-tariffs-are-changing-global-trade-ecosystem)
- [Unverified] A summary of an ITIF study states that China-plus-one strategies increased geographic diversification of production without meaningfully reducing dependency on China. This is a secondary summary and the underlying study should be checked. [shapingtomorrow](https://decision-intel.shapingtomorrow.com/scans/deglobalisation-regionalisation/2026-05-14-rerouting-illusion/scan.html)
- One East Asia Forum analysis argues that localisation does not eliminate risk but shifts it from foreign to local sources. [eastasiaforum](https://eastasiaforum.org/?p=2346632)
- [Unverified] A secondary report describes a US enforcement regime moving against transshipment, including a 40% transshipment tariff and AI-assisted customs supply-chain mapping. Confirm the current legal status with official sources. [shapingtomorrow](https://decision-intel.shapingtomorrow.com/scans/supply-chains-critical-minerals/2026-05-14-rerouting-illusion/scan.html)

**Key Points**

- Aggregate losses are large in severe scenarios and fall hardest on economies outside the main blocs.
- Bilateral trade shares can fall sharply while upstream dependencies persist.
- Whether a new node represents real diversification or relabeling is an empirical question for each product, answerable only by tracing value across tiers.

---

### A Concrete Case: Origin Labels vs. Value-Added

The following hypothetical bill of materials is reused below. All numbers are illustrative.

An OEM sells a product with a total value of $100, assembled by a **Tier 1** plant in Vietnam. Each node's value added (VA) and country:

| Node | Tier | Country | Value added ($) | Supplies |
| --- | --- | --- | --- | --- |
| T1 | 1 | Vietnam | 20 | OEM |
| T2-A | 2 | China | 25 | T1 |
| T2-B | 2 | Vietnam | 13 | T1 |
| T2-C | 2 | Korea | 12 | T1 |
| T3-a | 3 | China | 10 | T2-A |
| T3-b | 3 | China | 12 | T2-B |
| T3-c | 3 | Japan | 8 | T2-C |

Total value: $20+25+13+12+10+12+8=100$.

```python
from collections import defaultdict

nodes = {
    "T1":   (1, "Vietnam", 20),
    "T2-A": (2, "China",   25),
    "T2-B": (2, "Vietnam", 13),
    "T2-C": (2, "Korea",   12),
    "T3-a": (3, "China",   10),
    "T3-b": (3, "China",   12),
    "T3-c": (3, "Japan",    8),
}
edges = {"T1": ["T2-A", "T2-B", "T2-C"],
         "T2-A": ["T3-a"], "T2-B": ["T3-b"], "T2-C": ["T3-c"]}

def subtree(node):
    _, country, va = nodes[node]
    acc = defaultdict(float)
    acc[country] += va
    for child in edges.get(node, []):
        for c, v in subtree(child).items():
            acc[c] += v
    return acc

total = subtree("T1")
grand = sum(total.values())
print("Value-added origin (full tree):")
for c, v in sorted(total.items(), key=lambda kv: -kv[1]):
    print(f"  {c:<8} {v/grand:6.1%}")

purch = {n: sum(subtree(n).values()) for n in edges["T1"]}
p_total = sum(purch.values())
by_country = defaultdict(float)
for n, v in purch.items():
    by_country[nodes[n][1]] += v
print("Tier 1 purchases by direct supplier country:")
for c, v in sorted(by_country.items(), key=lambda kv: -kv[1]):
    print(f"  {c:<8} {v/p_total:6.2%}")
```

**Output** (approximate formatting)



```
Value-added origin (full tree):
  China      47.0%
  Vietnam    33.0%
  Korea      12.0%
  Japan       8.0%
Tier 1 purchases by direct supplier country:
  China    43.75%
  Vietnam  31.25%
  Korea    25.00%
```

**Interpretation**

- Customs may label the product as Vietnamese-origin, yet 47% of its value was created in China.
- Tier 1's purchase records show Vietnam as a 31.25% supplier, but T2-B's output is 12 of 25 dollars Chinese (Tier 3 content), so some Chinese exposure is invisible at the Tier 1 supplier-country view.
- Japan appears only at Tier 3. A policy touching Japanese-origin materials would surprise a company that mapped only Tier 1.

**Checkpoint 1.** A hypothetical rule says preferential treatment requires regional value content (RVC) of at least 60%, where $RVC = \frac{TV - VNM}{TV} \times 100$, with $TV$ the transaction value and $VNM$ the value of non-qualifying materials. If the qualifying region is {Vietnam, Korea, Japan}, does the product pass? What if T3-b is re-sourced from Japan at the same value added? *Answer:* $VNM = 47$, so $RVC = 53\%$, which fails. After re-sourcing, $VNM = 35$ and $RVC = 65\%$, which passes.

---

### Scenario Framework

#### Why Scenarios

Probabilities for geopolitical outcomes are not reliably estimable. Scenarios are constructed, internally consistent narratives used to stress-test a network design, not forecasts. [Speculation] The five scenarios below are teaching constructs built for this document, and a practitioner would adapt them to their own industry and horizon (for example, 2026 to 2035).

#### Two Axes

1. **Breadth of restrictions:** a few strategic sectors vs. the whole economy.
2. **Depth of enforcement:** border-level checks vs. traceability into multiple tiers (origin, ownership, content).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" role="img">
<title>Fragmentation Scenario Space (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Fragmentation Scenario Space (svg_diagram)</text>
<rect x="120" y="60" width="360" height="190" fill="#eaf2f8" stroke="#cccccc" />
<rect x="480" y="60" width="360" height="190" fill="#fdebd0" stroke="#cccccc" />
<rect x="120" y="250" width="360" height="190" fill="#eafaf1" stroke="#cccccc" />
<rect x="480" y="250" width="360" height="190" fill="#f9ebea" stroke="#cccccc" />
<line x1="120" y1="440" x2="850" y2="440" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="120" y1="440" x2="120" y2="52" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<text x="480" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Breadth of restrictions (few strategic sectors to economy-wide)</text>
<text transform="translate(60,250) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Depth of enforcement (border-only to multi-tier)</text>
<line x1="200" y1="366" x2="200" y2="168" stroke="#555555" stroke-width="2" marker-end="url(#ar)" />
<line x1="214" y1="380" x2="664" y2="372" stroke="#555555" stroke-width="2" marker-end="url(#ar)" />
<line x1="214" y1="152" x2="584" y2="187" stroke="#555555" stroke-width="2" marker-end="url(#ar)" />
<line x1="676" y1="357" x2="612" y2="206" stroke="#555555" stroke-width="2" marker-end="url(#ar)" />
<line x1="612" y1="178" x2="777" y2="112" stroke="#555555" stroke-width="2" marker-end="url(#ar)" />
<circle cx="200" cy="380" r="14" fill="#1e8449" />
<text x="200" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">S1</text>
<text x="200" y="412" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Managed Integration</text>
<circle cx="200" cy="150" r="14" fill="#2874a6" />
<text x="200" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">S2</text>
<text x="200" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Securitized Niches</text>
<circle cx="680" cy="370" r="14" fill="#b9770e" />
<text x="680" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">S3</text>
<text x="680" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Leaky Rerouting</text>
<circle cx="600" cy="190" r="14" fill="#a04000" />
<text x="600" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">S4</text>
<text x="600" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Aligned Blocs</text>
<circle cx="790" cy="100" r="14" fill="#922b21" />
<text x="790" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">S5</text>
<text x="790" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Hard Decoupling</text>
<text x="450" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Arrows show plausible escalation paths. De-escalation is also possible.</text>
</svg>

#### The Five Scenarios

| Scenario | Narrative | Typical instruments | Network consequence |
| --- | --- | --- | --- |
| **S1 Managed Integration** | Rules-based trade largely continues; frictions are modest and negotiable | Low tariffs, routine compliance | Cost-optimized global networks stay viable; resilience is the main design driver |
| **S2 Securitized Niches** | Broad trade continues but controls tighten on a few strategic sectors (advanced semiconductors, critical minerals, defense-linked technology) | Export controls, entity lists, investment screening | Sector-specific segregation; deep Tier 2 and 3 screening for flagged inputs |
| **S3 Leaky Rerouting** | Broad tariffs between rival economies; third countries absorb redirected flows; enforcement initially lags | Bilateral tariffs, weak origin enforcement | Connector hubs rise; value-added origin diverges from customs labels; later enforcement risk |
| **S4 Aligned Blocs** | Enforcement reaches into upstream tiers; standards, content rules, and ownership tests align with bloc membership | Content thresholds, transshipment penalties, ownership screening, bloc-specific standards | Region-for-region networks, friend-shored Tier 2 and 3, product variants per bloc |
| **S5 Hard Decoupling** | Technology, finance, and trade systems split into largely separate stacks | Comprehensive sanctions, payment and data separation, technology bans | Two parallel supply networks; duplicated engineering, qualification, and inventory |

#### Signposts and Triggers

A **signpost** is a measurable indicator that suggests which scenario is unfolding. A **trigger** is a pre-agreed threshold that activates a specific action.

| Move toward | Example signposts | Example trigger action |
| --- | --- | --- |
| S2 | New export-control categories; new entity-list additions touching your Tier 2 or 3 suppliers | Screen sub-tier suppliers and begin qualifying alternates for flagged inputs |
| S3 | Rising share of imports from connector countries; tariff announcements without matching origin enforcement | Map value-added origin for products sold into the affected market |
| S4 | Origin or transshipment enforcement actions; content thresholds introduced; customs audits reaching sub-tiers | Convert pre-qualified alternates into live volume; require tier-N origin declarations |
| S5 | Payment-system and data-flow separation; technology standards diverging; bans on component categories | Activate dual-stack product variants and region-specific inventory |
| Back toward S1 | Negotiated tariff reductions; lifting of controls | Hold options but pause irreversible commitments |

A generic indicator is the **intra-bloc trade share** between two rival groupings, $\frac{\text{trade within blocs}}{\text{total trade}}$, tracked over time for the product categories relevant to the network.

---

### How Fragmentation Reaches Each Tier

| Layer | Typical channel of impact | Why it can be hidden |
| --- | --- | --- |
| **OEM / Tier 1** | Tariffs, origin declarations, bloc-specific product requirements, customer demands for traceability | Compliance burden grows with each upstream tier the OEM must vouch for |
| **Tier 2** | Component-level origin, equipment and software access, entity-list status, subsidy-driven siting | OEMs often lack contracts or data at this depth |
| **Tier 3 and raw materials** | Concentration of mining and processing in few jurisdictions, export restrictions, sanctions, ownership screening | Commodity flows are anonymized by intermediaries and mixed lots |
| **Logistics arcs** | Port ownership, route restrictions, customs enforcement intensity, insurance availability | Rerouting around one constraint may create another |
| **Finance and data arcs** | Currency and settlement restrictions, cross-border data rules | Often owned by treasury or IT rather than supply chain teams |

[Inference] Concentration risk in fragmentation is likely to sit disproportionately at upstream tiers, because that is where visibility is weakest and where processing capacity is most geographically concentrated, though the pattern varies by industry.

---

### Quantitative Toolkit

#### Effective Protection Along a Chain

A tariff on a Tier 1 assembler's output may be offset by tariffs on its imported inputs. The **effective rate of protection** (ERP) captures this:

$$ERP = \frac{t_{out} - \sum_i a_i t_i}{1 - \sum_i a_i}$$

where $t_{out}$ is the output tariff, $a_i$ is the share of input $i$ in the product's value at free-trade prices, and $t_i$ is the tariff on input $i$.

**Example:** $t_{out} = 10\%$, inputs make up half the value ($a = 0.5$), and are taxed at 20%:

$$ERP = \frac{0.10 - 0.5 \times 0.20}{1 - 0.5} = 0$$

The output tariff offers no net protection to the assembler. For a buyer, it means tariffs on Tier 2 components can raise Tier 1 costs even when the final-product tariff looks low.

**Checkpoint 2.** Compute the ERP for $t_{out} = 15\%$, inputs 60% of value, input tariff 20%. *Answer:* $(0.15 - 0.60 \times 0.20) / 0.40 = 0.075$, or 7.5%.

#### Scenario-Weighted Landed Cost

For network design $n$ and scenario $s$, with base unit cost $B_n$ (including amortized transition cost) and additional duty and compliance rate $\delta_{n,s}$:

$$C_{n,s} = B_n (1 + \delta_{n,s}), \qquad E[C_n] = \sum_s \pi_s C_{n,s}$$

**Regret** compares a design to the best design in each scenario, and **minimax regret** picks the design whose worst-case regret is smallest:

$$R_{n,s} = C_{n,s} - \min_m C_{m,s}, \qquad \text{choose } \arg\min_n \max_s R_{n,s}$$

**Option value** of holding a pre-qualified alternative $m$ while operating $n$, with one-time switch cost $K$ and carrying cost $q$:

$$V = \sum_s \pi_s \max\left(0,\; C_{n,s} - C_{m,s} - K\right) - q$$

#### Worked Example

All numbers are hypothetical. Three network designs serve one market:

- **N1 Single hub:** low base cost, heavy exposure to one bloc's inputs.
- **N2 China+1 style:** assembly relocated to a connector country, Tier 2 and 3 inputs largely unchanged.
- **N3 Regionalized:** assembly and most Tier 2 inputs located inside the demand bloc.

Scenarios A to D correspond to S1, S2, S3, and S4 or S5 combined for simplicity: A = Managed Integration, B = Securitized Niches, C = Rerouting Crackdown (enforcement reaches sub-tiers), D = Hard Decoupling. [Speculation] The scenario weights below are arbitrary teaching values.

```python
probs = {"A": 0.30, "B": 0.30, "C": 0.25, "D": 0.15}
base  = {"N1": 100.0, "N2": 104.0, "N3": 112.0}
duty  = {
    "N1": {"A": 0.05, "B": 0.20, "C": 0.25, "D": 0.60},
    "N2": {"A": 0.04, "B": 0.08, "C": 0.22, "D": 0.45},
    "N3": {"A": 0.03, "B": 0.03, "C": 0.03, "D": 0.08},
}
cost = {n: {s: base[n] * (1 + duty[n][s]) for s in probs} for n in base}

def expected(n, p):
    return sum(p[s] * cost[n][s] for s in p)

best = {s: min(cost[n][s] for n in base) for s in probs}
regret = {n: {s: cost[n][s] - best[s] for s in probs} for n in base}

for n in base:
    print(f"{n}: E[cost]={expected(n, probs):7.2f}  max regret={max(regret[n].values()):6.2f}")

def reweight(a):
    rest = {s: v for s, v in probs.items() if s != "A"}
    z = sum(rest.values())
    p = {s: (1 - a) * v / z for s, v in rest.items()}
    p["A"] = a
    return p

def crossover(n1, n2):
    for i in range(1001):
        a = i / 1000
        p = reweight(a)
        if expected(n1, p) < expected(n2, p):
            return a
    return None

print("N1 beats N3 when P(A) >", crossover("N1", "N3"))
print("N2 beats N3 when P(A) >", crossover("N2", "N3"))

K_SWITCH = 6.0
opt_value = sum(probs[s] * max(0.0, cost["N1"][s] - cost["N3"][s] - K_SWITCH) for s in probs)
print(f"Option value of a pre-qualified N3 alternative: {opt_value:.2f} per unit")
```

**Output** (approximate)



```
N1: E[cost]= 122.75  max regret= 39.04
N2: E[cost]= 120.48  max regret= 29.84
N3: E[cost]= 116.20  max regret= 10.36
N1 beats N3 when P(A) > 0.572
N2 beats N3 when P(A) > 0.562
Option value of a pre-qualified N3 alternative: 5.87 per unit
```

**Interpretation**

- Under these assumptions N3 has the lowest expected cost and the lowest worst-case regret. It is more expensive in scenario A (managed integration), so it wins mainly because the other scenarios carry large probability weight.
- The ranking flips only if the probability of managed integration exceeds roughly 56 to 57%. The decision therefore depends on how confident the firm is that frictions stay low, which is why the crossover is more informative than the expected value alone.
- N2 improves on N1 in expectation but is weak in scenario C, since its Tier 2 and 3 inputs keep the same origin exposure.
- Holding a pre-qualified alternative to N1 is worth about $5.87 per unit in expectation. If the carrying cost $q$ is below that, preserving the option beats both staying put and committing early.
- The model omits correlation between sites, retaliation dynamics, demand effects, stockout risk, and the possibility that rules change after the redesign.

**Checkpoint 3.** Why is N3 chosen by minimax regret even though it is the most expensive in scenario A? *Answer:* Minimax regret looks at the worst gap to the best design. N3's worst gap is 10.36 (in scenario A), while N1's worst gap is 39.04 (in scenario D). Paying a small premium to limit the worst case is what the criterion rewards.

---

### Network Redesign Archetypes

| Archetype | Description | Strengths | Weaknesses and cautions |
| --- | --- | --- | --- |
| **Single global hub** | Concentrated low-cost production serving all markets | Scale economies, simple operations | Exposed to any restriction on that hub or its upstream tiers |
| **China+1 / hub+1** | Add a second assembly location in another country | Some tariff and disruption relief | Can leave upstream Tier 2 and 3 dependence unchanged (see the bill of materials example) |
| **Connector-based** | Route through third countries with domestic value-add | Flexible, benefits from reallocation | Vulnerable if rules tighten on content or transshipment, and to further fragmentation |
| **Region-for-region** | Each major market served by a regional network including Tier 2 | Lower tariff and compliance exposure, shorter lead times | Duplicated capacity, subscale plants, higher unit cost |
| **Friend-shored bloc network** | Sourcing concentrated among aligned partners | Predictable rules within the bloc | Alignment may change, and partner capacity can be thin |
| **Dual stack** | Separate product variants and supply networks per bloc | Compliance with divergent standards and technology rules | Highest engineering, qualification, and inventory duplication |
| **Option-based hybrid** | Run a cost-efficient core and keep qualified alternates dormant | Limits sunk cost while preserving switching ability | Requires maintenance of dormant supplier relationships and periodic re-qualification |

[Inference] No archetype dominates across all scenarios. Region-for-region and option-based hybrids tend to perform better under uncertainty about which scenario unfolds, while the single hub performs best only if frictions stay low.

---

### Decision-Making Under Uncertainty

Because scenario probabilities are not reliable, practitioners classify moves by how they perform across futures:

| Category | Description | Examples |
| --- | --- | --- |
| **No-regret** | Pays off in almost every scenario | Multi-tier origin and ownership mapping; origin metadata in the bill of materials; supplier compliance screening |
| **Low-regret** | Cheap relative to the benefit in most scenarios | Pre-qualifying alternate suppliers; flexible contracts; modular product architecture |
| **Option** | Preserves the ability to act later at a small cost now | Dormant second-source qualification; reserved capacity; right-to-switch clauses |
| **Commit** | Large and hard to reverse | New plants, relocations, long-term offtakes |

Commit-type moves are justified when the signposts strongly favor one scenario, when asset lives are long, or when the move also performs well in other scenarios.

```mermaid
flowchart TD
    A["1 Map multi-tier origin, ownership, and value-add"] --> B["2 Define 4 to 6 scenarios on a 10-year horizon"]
    B --> C["3 Compute landed cost and compliance feasibility per network per scenario"]
    C --> D["4 Classify moves: no-regret, low-regret, option, commit"]
    D --> E["5 Set signposts and trigger thresholds"]
    E --> F["6 Monitor signposts and update scenario weights"]
    F --> B
```

---

### Data, Contracts, and Governance

#### Data Requirements

- **Part-level origin metadata:** country of last transformation and country of value-add per bill of materials line.
- **Ownership mapping:** ultimate parent and beneficial owners of each supplier, because many restriction regimes key on ownership as well as location. For example, the US OFAC "50 Percent Rule" treats entities owned 50% or more by blocked persons as blocked, though regimes and thresholds differ by jurisdiction.
- **Material lineage:** for minerals and similar inputs, the identity of refiners and smelters and the mine of origin where traceable.
- **Technology content:** which components embed controlled technology or depend on restricted equipment.

#### Contractual Practices

- Require suppliers to disclose sub-tier sources of critical inputs and to notify of changes in origin or ownership.
- Add change-in-law and tariff-allocation clauses that specify who bears duty changes.
- Use right-to-audit and traceability clauses for origin claims.
- Review force majeure wording, since policy changes may or may not qualify.

#### Metrics

| Metric | Meaning |
| --- | --- |
| Share of product value by value-added origin country | Deep exposure, not just customs labels |
| Share of critical inputs with no pre-qualified alternate | Switching readiness |
| Tier-N mapping coverage | Visibility |
| Share of spend with suppliers under foreign ownership in a flagged category | Ownership exposure |
| Scenario-weighted landed cost and worst-case regret | Economic robustness |

---

### Common Pitfalls

1. **Treating "moved production" as "reduced risk."** Relabeling the assembly location does not change upstream content unless Tier 2 and 3 are traced.
2. **Mapping only Tier 1 and customs origin,** which hides value-added origin and ownership.
3. **Choosing one forecast.** The right design under S1 may be badly wrong under S4.
4. **Ignoring enforcement dynamics.** Rules often tighten after firms adapt, so a design that exploits a gap may be a design built on a temporary rule.
5. **Duplicating exposure.** A second supplier that shares an ownership parent, upstream material source, or regulatory category adds little resilience.
6. **Overlooking the cost of complexity.** Dual stacks and extra variants add engineering, quality, and inventory overhead that does not appear in unit-cost comparisons.
7. **Forgetting the connector-country risk.** Becoming dependent on a hub that benefits from the current rules concentrates exposure in a node whose status can change.
8. **Treating fragmentation as a one-time project.** Policies, lists, and thresholds change, so scenario weights and signposts need periodic review.

---

### Conclusion

Geoeconomic fragmentation changes the supply network's constraints: which nodes may trade, at what cost, and with what documentation. Exposure is defined by origin, ownership, and technology content rather than geography alone, and it often sits in upstream tiers that a buyer cannot see without deliberate mapping. The worked cases showed that customs origin can differ sharply from value-added origin, that tariffs on inputs can offset protection on outputs, and that the preferred network design can flip depending on one scenario probability. Because those probabilities are not reliably knowable, the practical approach combines multi-tier mapping, scenario testing against landed cost and regret, a portfolio of no-regret moves and options, and pre-agreed triggers tied to observable signposts.

---

### Related Topics

- Multi-tier supply chain mapping and visibility
- Rules of origin, regional value content, and customs compliance
- Critical minerals supply chains and processing concentration
- Export controls, sanctions, and ownership screening
- Nearshoring, regionalization, and friend-shoring strategy
- Stochastic and robust network design
- Dual-stack product architecture and modular design
- Trade policy uncertainty and scenario planning methods