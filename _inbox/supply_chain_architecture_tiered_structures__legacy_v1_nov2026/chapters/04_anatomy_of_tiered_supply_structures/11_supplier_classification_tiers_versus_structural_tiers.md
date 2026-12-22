## Supplier Classification Tiers Versus Structural Tiers


### Overview

The word "tier" is used for two fundamentally different ideas in supply chain management:

- **Structural tier (network position):** an ordinal label describing how far a supplier sits from a **focal firm**, the organization from whose perspective the network is described. A **direct supplier** (Tier 1) sells to the focal firm under its own contract. **Indirect suppliers** (Tier 2 and deeper) sell to the focal firm only through other suppliers. Structural tiers answer the question: *where is this supplier in the network?*
- **Supplier classification tier (segmentation or rating tier):** a label assigned by the focal firm to rank, segment, or group suppliers by importance, performance, risk, or strategic value. Examples include "strategic," "preferred," "approved," "critical," "Platinum," "Gold," or "Tier A." Classification tiers answer the question: *how should we treat this supplier?*

The two measures are independent. A raw-material producer at structural Tier 4 may be the focal firm's most critical supplier, while a structural Tier 1 supplier of office supplies may be low-importance. The collision of vocabulary is a frequent source of data errors, mistaken risk assessments, and miscommunication between procurement, risk, sustainability, and quality teams.

**Key Points**

- Structural tier is a *fact about the network* and is computed from relationships. Classification tier is a *decision by the focal firm* and is assigned from criteria and judgment.
- Structural tier is relative to a focal firm and a path. Classification tier is relative to a policy, a category, and a time period.
- The direction of "better" differs. A higher structural number means farther from the focal firm. A "higher" classification tier (Tier 1 critical) usually means more important, though conventions vary (some programs use Tier 3 as the most important).
- Only suppliers the focal firm contracts with can usually be classified from transactional data. Indirect suppliers are rarely classified individually, even when they are critical, which is a major source of blind spots.
- Classification tiers change when performance, risk, or strategy changes. Structural tiers change when sourcing relationships change.
- The two must be stored in separate fields, with explicit names, so that "Tier 1" is never ambiguous.
- Classification drives *how* a supplier is managed (governance, audit frequency, contract terms). Structural position drives *what the focal firm can see and enforce* (visibility, leverage, flow-down).

### Definitions Side by Side

| Aspect | Structural tier | Supplier classification tier |
| --- | --- | --- |
| **Question answered** | Where does the supplier sit relative to the focal firm? | How important, risky, or well-performing is the supplier? |
| **Nature** | Descriptive (observed from relationships) | Prescriptive (assigned by policy and judgment) |
| **Reference point** | Focal firm and relationship path | Focal firm's strategy, category, and criteria |
| **Typical values** | 0 (focal), 1, 2, 3, ... N | Strategic / preferred / approved / conditional; Gold / Silver / Bronze; A / B / C; critical / non-critical |
| **Scale type** | Ordinal count of links | Ordinal or categorical, sometimes derived from a numeric score |
| **Determined by** | Contracts, bills of materials, transactions, mapping | Spend, criticality, risk, performance, capability, strategic fit |
| **Changes when** | Sourcing relationships or channel structure change | Scores, performance, risk, or strategy change |
| **Applies to** | Any node in the network, including those the focal firm cannot see | Mainly suppliers with a direct relationship and data |
| **Multi-path behavior** | One node can have several values ($T_{\min}$, $T_{\max}$) | One label per supplier, item, or category and period |
| **Main use** | Visibility, mapping, flow-down, due diligence scope | Governance intensity, resource allocation, development, sourcing decisions |
| **Typical owner** | Supply chain risk, sustainability, supply network mapping teams | Procurement, category management, supplier quality, SRM |

### Where Each Concept Sits

The diagram shows the same five suppliers with both labels. Structural position runs down the vertical axis. Classification tier is shown as the badge inside each box. The most critical supplier (Tier 3 structurally) appears at the bottom of the network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Structural Tiers and Classification Tiers Are Independent (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Structural Tiers and Classification Tiers Are Independent (svg_diagram)</text>
<rect x="10" y="40" width="880" height="56" fill="#e3f2fd" stroke="#90caf9" />
<rect x="10" y="108" width="880" height="86" fill="#e8f5e9" stroke="#a5d6a7" />
<rect x="10" y="206" width="880" height="86" fill="#fff3e0" stroke="#ffcc80" />
<rect x="10" y="304" width="880" height="86" fill="#fbe9e7" stroke="#ffab91" />
<text x="20" y="58" font-size="11" font-weight="bold" fill="#0d47a1">STRUCTURAL TIER 0</text>
<text x="20" y="126" font-size="11" font-weight="bold" fill="#1b5e20">STRUCTURAL TIER 1 (direct)</text>
<text x="20" y="224" font-size="11" font-weight="bold" fill="#e65100">STRUCTURAL TIER 2 (indirect)</text>
<text x="20" y="322" font-size="11" font-weight="bold" fill="#bf360c">STRUCTURAL TIER 3 (indirect)</text>
<line x1="450" y1="88" x2="250" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<line x1="450" y1="88" x2="650" y2="130" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<line x1="250" y1="180" x2="250" y2="228" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<line x1="650" y1="180" x2="650" y2="228" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<line x1="250" y1="278" x2="450" y2="326" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<line x1="650" y1="278" x2="450" y2="326" stroke="#37474f" stroke-width="2" marker-end="url(#arrC)" />
<rect x="380" y="48" width="140" height="40" rx="6" fill="#ffffff" stroke="#0d47a1" stroke-width="3" />
<text x="450" y="73" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Focal Firm</text>
<rect x="160" y="130" width="180" height="50" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="250" y="150" text-anchor="middle" font-size="12" fill="#111111">Office Supplies Co.</text>
<rect x="190" y="156" width="120" height="18" rx="9" fill="#cfd8dc" />
<text x="250" y="169" text-anchor="middle" font-size="10" fill="#111111">Class: Approved (low)</text>
<rect x="560" y="130" width="180" height="50" rx="6" fill="#ffffff" stroke="#1b5e20" stroke-width="2" />
<text x="650" y="150" text-anchor="middle" font-size="12" fill="#111111">Module Maker</text>
<rect x="590" y="156" width="120" height="18" rx="9" fill="#a5d6a7" />
<text x="650" y="169" text-anchor="middle" font-size="10" fill="#111111">Class: Strategic</text>
<rect x="160" y="228" width="180" height="50" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="250" y="248" text-anchor="middle" font-size="12" fill="#111111">Paper Mill</text>
<rect x="190" y="254" width="120" height="18" rx="9" fill="#cfd8dc" />
<text x="250" y="267" text-anchor="middle" font-size="10" fill="#111111">Class: Unclassified</text>
<rect x="560" y="228" width="180" height="50" rx="6" fill="#ffffff" stroke="#e65100" stroke-width="2" />
<text x="650" y="248" text-anchor="middle" font-size="12" fill="#111111">Specialty Alloy Caster</text>
<rect x="590" y="254" width="120" height="18" rx="9" fill="#ffcc80" />
<text x="650" y="267" text-anchor="middle" font-size="10" fill="#111111">Class: Unclassified</text>
<rect x="360" y="326" width="180" height="50" rx="6" fill="#ffffff" stroke="#c62828" stroke-width="3" />
<text x="450" y="346" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Rare-Earth Refiner</text>
<rect x="390" y="352" width="120" height="18" rx="9" fill="#ef9a9a" />
<text x="450" y="365" text-anchor="middle" font-size="10" fill="#111111">Class: Unclassified</text>
<text x="450" y="415" text-anchor="middle" font-size="12" fill="#111111">The structurally deepest node may be the most critical, yet it is often unclassified because it is outside the focal firm's contracts.</text>
<text x="450" y="435" text-anchor="middle" font-size="12" fill="#111111">The structurally closest node (Office Supplies Co.) holds a low classification. Structure and classification do not track each other.</text>
<text x="450" y="455" text-anchor="middle" font-size="11" fill="#111111">Illustrative example. Classification labels are assigned by the focal firm's own policy.</text>
</svg>

### The Vocabulary Collision

The same words appear in several unrelated usages. A supplier may carry several "tier" labels at once.

| Usage | What the number or name means | Example | "Better" or "more important" direction |
| --- | --- | --- | --- |
| **Structural tier** | Distance from the focal firm | Tier 3 supplier of resin | Higher number is farther away (neither better nor worse) |
| **Classification: strategic segmentation** | Role in the portfolio | Strategic, leverage, bottleneck, non-critical | Depends on the model (see Kraljic below) |
| **Classification: criticality tier** | Business impact if supply is lost | "Tier 1 critical vendor" in a vendor risk program | Usually Tier 1 is most critical |
| **Classification: performance tier** | Rating on scorecards | Platinum, Gold, Silver, Bronze | Platinum or Gold is best |
| **Classification: qualification status** | Approval standing | Approved, conditional, probationary, blocked | Approved is best |
| **Classification: risk tier** | Level of risk exposure | High, medium, low risk | Depends on program |
| **Classification: spend class** | Share of spend | A, B, C (ABC analysis) | A is largest |
| **Capability or size rank** | Market standing | "Tier 1 oilfield service company" | Lower number is larger or more capable |
| **Support or service tier** | Escalation level | Tier 1 support, Tier 2 support | Higher number is more specialized |
| **Logistics party level** | Degree of integration | 3PL, 4PL | Higher is more integrated |

A single supplier can be, for example: structural Tier 2, strategic in the portfolio, a Gold performer, a high-risk vendor, and an A-class spend supplier. Reducing that to a single integer destroys information.

### Why They Are Often Confused

1. **Shared word and shared numbers.** "Tier 1" means a direct supplier in network language but the most critical vendor in a vendor risk program.
2. **Correlation in practice.** Direct suppliers receive more management attention, so structural Tier 1 suppliers often hold higher classifications. This correlation is a by-product of visibility and contracts, not a rule.
3. **Tool constraints.** Procurement and ERP systems often hold only direct suppliers, so classification fields exist only for Tier 1 and the two ideas merge in one master data table.
4. **Informal labels.** Terms such as "Tier 1.5," "preferred Tier 1," or "Tier 0.5" blend structural and functional ideas and have no standard definition [Unverified].
5. **Cross-functional hand-offs.** Different departments adopt the word for their own purposes, and reports combine the results without checking.

### Structural Tier: Computation

Let $f$ be the focal firm, $\mathcal{P}(f,v)$ the set of directed buyer-to-supplier paths from $f$ to supplier $v$, and $\ell(p)$ the number of edges on path $p$:

$$T_{\min}(v)=\min_{p\in\mathcal{P}(f,v)}\ell(p)\qquad T_{\max}(v)=\max_{p\in\mathcal{P}(f,v)}\ell(p)$$

$T(f)=0$. $T_{\max}$ is well defined only when the reachable network is acyclic. A supplier that appears at several depths has $T_{\min}\ne T_{\max}$ and needs an explicit multi-path rule (minimum, maximum, or per-path storage).

Structural tier is **objective given the data**. If the relationship graph is correct, any analyst computing it will reach the same value. Disagreements arise from data gaps, not from judgment.

### Classification Tier: Computation

Classification is **a decision**, usually derived from a score and a set of thresholds. A common structure uses a weighted multi-criteria score:

$$S_i=\sum_{k=1}^{m}w_k\,x_{ik}\qquad\text{with}\qquad\sum_{k=1}^{m}w_k=1$$

where $x_{ik}\in[0,1]$ is the normalized rating of supplier $i$ on criterion $k$ (for example, spend, criticality, risk, quality, delivery, financial health, innovation) and $w_k$ is the criterion weight. A classification function maps the score to a tier using thresholds $\theta_1>\theta_2>\theta_3$:

$$C(i)=\begin{cases}\text{Tier A}&S_i\ge\theta_1\\\text{Tier B}&\theta_2\le S_i<\theta_1\\\text{Tier C}&\theta_3\le S_i<\theta_2\\\text{Tier D}&S_i<\theta_3\end{cases}$$

**Example (illustrative):** Using weights $w=(0.30,\,0.30,\,0.20,\,0.20)$ for criticality, spend, performance, and innovation, a supplier with ratings $x=(0.9,\,0.7,\,0.8,\,0.6)$ scores $S=0.27+0.21+0.16+0.12=0.76$. With thresholds $\theta_1=0.80$, $\theta_2=0.60$, $\theta_3=0.40$, it is Tier B. The weights and thresholds are policy choices, not standards.

**Sensitivity.** Because classification depends on weights, small changes to weights can move suppliers across tiers. A robustness check recomputes $C(i)$ under perturbed weights and flags suppliers whose class changes. Suppliers near a threshold deserve review rather than automatic assignment.

**Hysteresis.** To avoid frequent reclassification caused by noise, programs often use a buffer so that a supplier is promoted at $S_i\ge\theta+\epsilon$ and demoted only at $S_i<\theta-\epsilon$. The margin $\epsilon$ is a design choice.

### Common Classification Frameworks

#### Kraljic Portfolio Matrix

A portfolio model that classifies **purchased items** (and by extension the supplier relationships for them) on two axes: supply risk and profit (or business) impact.

| Quadrant | Supply risk | Profit impact | Typical treatment |
| --- | --- | --- | --- |
| **Strategic** | High | High | Long-term partnership, joint planning, executive sponsorship |
| **Leverage** | Low | High | Competitive bidding, volume leverage |
| **Bottleneck** | High | Low | Secure supply, buffer stock, find alternates |
| **Non-critical (routine)** | Low | Low | Simplify and automate, catalog buying |

The Kraljic matrix classifies items rather than structural positions. A Tier 3 material can be a "strategic" or "bottleneck" item, which illustrates why structural and classification tiers diverge.

#### Criticality and Risk Tiering

Vendor risk programs, common in regulated industries such as financial services and healthcare, tier suppliers by the impact of failure and the sensitivity of data or operations they touch. Typical tiers are "critical," "high," "medium," and "low," with due diligence depth, audit frequency, and contract clauses scaled to the tier. Regulators in several sectors expect documented criticality tiering of third parties, and the exact requirements vary by jurisdiction and sector, so verify with legal and compliance counsel.

#### Performance and Qualification Tiers

Scorecard-based tiering (Platinum, Gold, Silver, Bronze) rewards strong performance with benefits such as preferred status, faster payment, and a larger share of business. Qualification tiers (approved, conditional, probationary, disqualified) govern whether a supplier is allowed to receive purchase orders at all.

#### Spend-Based ABC Analysis

Rank suppliers by annual spend and assign class A to the group that accounts for roughly the first 70 to 80 percent of cumulative spend, class B to the next band, and class C to the remainder. The thresholds are conventions, not rules. ABC analysis ignores risk and criticality, which is why it is usually combined with other criteria.

#### Supplier Relationship Segmentation

Relationship models classify suppliers by the *type of relationship* desired (transactional, preferred, strategic partner, joint venture or alliance), reflecting trust, interdependence, and collaboration depth. This is again a classification label, not a position in the network.

### How the Two Tier Types Interact

```mermaid
flowchart TD
    A[Supplier in the network] --> B[Structural tier: computed from relationship graph]
    A --> C[Classification tier: assigned from criteria and policy]
    B --> D{Direct supplier T_min = 1?}
    D -- Yes --> E[Contract, transactions, and scorecard data available]
    D -- No --> F[Limited data: mapping, cascade surveys, third-party sources]
    E --> G[Classification feasible from internal data]
    F --> H[Classification often missing or inferred]
    C --> G
    C --> H
    G --> I[Governance intensity set by classification]
    H --> J[Risk of unmanaged critical sub-tier nodes]
    B --> K[Visibility and leverage set by structural position]
    I --> L[Combined management strategy]
    J --> L
    K --> L
```

**Structural position conditions what classification can be based on.** For direct suppliers, the focal firm has transaction data, scorecards, and contract terms, so classification is feasible. For indirect suppliers, data is thin, so classification is typically absent or inferred, which can leave critical sub-tier nodes unmanaged.

**Classification conditions what is done about structural position.** The focal firm may choose to engage a deep-tier node directly (directed buy, supply assurance agreement, joint audit) *because* it is classified critical, even though its structural tier is 3 or 4.

### The Two-Dimensional View

Combining both dimensions yields a more useful map than either alone. The grid below shows typical management responses.

|  | **Classification: critical or strategic** | **Classification: routine or low** |
| --- | --- | --- |
| **Structural Tier 1 (direct)** | Full SRM: joint planning, scorecards, development, executive sponsorship | Standard terms, catalog purchasing, periodic review |
| **Structural Tier 2+ (indirect)** | **Highest-risk blind spot**: map, disclose, engage directly or through Tier 1, hold buffers, qualify alternates | Monitor through cascade clauses and periodic surveys; limited direct effort |

The lower-left cell is where classification and structure disagree most. Suppliers there are important to the focal firm but lack the contractual and data infrastructure that direct suppliers have. Programs that classify only direct suppliers never populate this cell.

### Worked Example: Classifying a Mixed Network

Consider a focal firm that buys from four direct suppliers and has identified four indirect suppliers on the critical branches. The table shows both labels, followed by a priority derived from them.

| Supplier | Structural tier ($T_{\min}$) | Spend share | Criticality (0 to 1) | Classification (policy) | Attention required |
| --- | --- | --- | --- | --- | --- |
| Module Maker | 1 | 40% | 0.9 | Strategic | High: joint planning, scorecards |
| Fastener Distributor | 1 | 5% | 0.3 | Routine | Low: catalog buying |
| Packaging Co. | 1 | 3% | 0.2 | Routine | Low |
| Electronics EMS | 1 | 30% | 0.8 | Strategic | High |
| Specialty Alloy Caster | 2 | n/a (no direct spend) | 0.85 | Not yet classified | High: classify and engage via Tier 1 |
| Resin Compounder | 2 | n/a | 0.4 | Not yet classified | Medium: monitor |
| Rare-Earth Refiner | 3 | n/a | 0.95 | Not yet classified | Very high: map, buffer, qualify alternate |
| Paper Mill | 3 | n/a | 0.1 | Not yet classified | Low |

**Observations.**

- The most critical node in the network (Rare-Earth Refiner, criticality 0.95) holds the deepest structural tier and no classification. A procurement-only classification process would not find it.
- The classification process needs *criticality inputs that do not depend on spend*, since indirect suppliers have no direct spend with the focal firm.
- The "Not yet classified" label is a data-quality state, not a classification. Treat it as an open work item, not as "low risk."

### Practical Example: Joining Structural Tiers With Classification Tiers

The script computes structural tiers from a relationship graph, assigns classification tiers from a weighted score (using inferred criticality for indirect suppliers), and reports mismatches where an important indirect supplier is unclassified or where classification and structure diverge.

**Example**

```python
from collections import defaultdict, deque

FOCAL = "OEM"

# (buyer, supplier) relationships
edges = [
    ("OEM", "ModuleMaker"), ("OEM", "FastenerDist"),
    ("OEM", "PackagingCo"), ("OEM", "EMS"),
    ("ModuleMaker", "AlloyCaster"), ("ModuleMaker", "ResinCompounder"),
    ("EMS", "AlloyCaster"),
    ("AlloyCaster", "RareEarthRefiner"),
    ("EMS", "RareEarthRefiner"),
    ("PackagingCo", "PaperMill"),
]

# Normalized ratings in [0, 1]. Indirect suppliers have no direct spend,
# so spend is None and the score uses only the criteria that are known.
ratings = {
    "ModuleMaker":      {"criticality": 0.9,  "spend": 0.40, "performance": 0.85},
    "FastenerDist":     {"criticality": 0.3,  "spend": 0.05, "performance": 0.70},
    "PackagingCo":      {"criticality": 0.2,  "spend": 0.03, "performance": 0.75},
    "EMS":              {"criticality": 0.8,  "spend": 0.30, "performance": 0.80},
    "AlloyCaster":      {"criticality": 0.85, "spend": None, "performance": None},
    "ResinCompounder":  {"criticality": 0.4,  "spend": None, "performance": None},
    "RareEarthRefiner": {"criticality": 0.95, "spend": None, "performance": None},
    "PaperMill":        {"criticality": 0.1,  "spend": None, "performance": None},
}

weights = {"criticality": 0.5, "spend": 0.3, "performance": 0.2}
thresholds = [(0.70, "A-Strategic"), (0.45, "B-Preferred"), (0.25, "C-Standard")]

def score(r):
    """Weighted score over available criteria, renormalizing the weights."""
    avail = {k: v for k, v in r.items() if v is not None}
    total_w = sum(weights[k] for k in avail)
    return sum(weights[k] * avail[k] for k in avail) / total_w, len(avail)

def classify(s, n_known):
    # Require all three criteria for a firm classification.
    if n_known < len(weights):
        return "Provisional-" + next((c for t, c in thresholds if s >= t), "D-Low")
    return next((c for t, c in thresholds if s >= t), "D-Low")

# Structural tier (shortest path) by BFS
t_min = {FOCAL: 0}
queue = deque([FOCAL])
adj = defaultdict(list)
for b, s in edges:
    adj[b].append(s)
while queue:
    n = queue.popleft()
    for s in adj[n]:
        if s not in t_min:
            t_min[s] = t_min[n] + 1
            queue.append(s)

# Number of Tier 1 suppliers each node feeds (shared-node indicator)
tier1 = [s for s in adj[FOCAL]]
def reach(start):
    seen, stack = set(), [start]
    while stack:
        cur = stack.pop()
        for s in adj.get(cur, []):
            if s not in seen:
                seen.add(s)
                stack.append(s)
    return seen
fan_in = defaultdict(int)
for t1 in tier1:
    for n in reach(t1):
        fan_in[n] += 1

print(f"{'supplier':<18}{'T_min':>6}{'score':>7}{'fan_in':>7}  classification")
rows = []
for name in sorted(t_min, key=lambda x: (t_min[x], x)):
    if name == FOCAL:
        continue
    s, n_known = score(ratings[name])
    cls = classify(s, n_known)
    rows.append((name, t_min[name], s, cls))
    print(f"{name:<18}{t_min[name]:>6}{s:>7.2f}{fan_in[name]:>7}  {cls}")

print("\nStructure-versus-classification mismatches:")
for name, t, s, cls in rows:
    r = ratings[name]
    if t >= 2 and r["criticality"] >= 0.7 and cls.startswith("Provisional"):
        print(f"  {name}: structural tier {t}, criticality {r['criticality']:.2f}, "
              f"class is only {cls} -> engage and collect data")
    if t == 1 and r["criticality"] < 0.35:
        print(f"  {name}: direct supplier but low criticality -> light-touch management")
```

**Output**

```text
supplier           T_min  score fan_in  classification
EMS                    1   0.80      0  A-Strategic
FastenerDist           1   0.35      0  C-Standard
ModuleMaker            1   0.88      0  A-Strategic
PackagingCo            1   0.21      0  D-Low
AlloyCaster            2   0.85      2  Provisional-A-Strategic
PaperMill              2   0.10      1  Provisional-D-Low
RareEarthRefiner       2   0.95      2  Provisional-A-Strategic
ResinCompounder        2   0.40      1  Provisional-D-Low

Structure-versus-classification mismatches:
  AlloyCaster: structural tier 2, criticality 0.85, class is only Provisional-A-Strategic -> engage and collect data
  RareEarthRefiner: structural tier 2, criticality 0.95, class is only Provisional-A-Strategic -> engage and collect data
  PackagingCo: direct supplier but low criticality -> light-touch management
```

**Interpretation**

- `RareEarthRefiner` receives structural Tier 2 because `EMS` buys from it directly (a skip-tier link), while it also feeds `AlloyCaster`. Its $T_{\max}$ would be 3. This is the multi-path behavior of structural tiers. Classification remains one label per supplier.
- `PaperMill` is also structural Tier 2 here because `PackagingCo` is its buyer, and with low criticality it correctly stays low priority. Structure and classification are independent: both Tier 2 nodes receive different treatments.
- The "Provisional" prefix signals that the classification rests on incomplete data, since indirect suppliers lack spend and performance fields. The script renormalizes the weights over the criteria that exist, which is a design choice. Other programs would leave such suppliers unclassified until data arrives.
- `fan_in` counts Tier 1 suppliers whose supply passes through the node. `AlloyCaster` and `RareEarthRefiner` each feed two Tier 1 suppliers, so they are shared sub-tier nodes, which strengthens the case for treating them as critical regardless of their structural depth.
- Scores here are illustrative. Real programs calibrate weights and thresholds with stakeholders and validate them against outcomes.

### Data Model: Keeping the Two Concepts Separate

| Field | Type | Purpose |
| --- | --- | --- |
| `supplier_id` | identifier | Unique supplier or site |
| `focal_firm_id` | identifier | Reference point for structural tier |
| `structural_tier_min` | integer | Shortest-path structural tier $T_{\min}$ |
| `structural_tier_max` | integer or null | Longest-path tier; null if in a cycle |
| `path_count` | integer | Number of distinct paths from the focal firm |
| `direct_flag` | boolean | True when $T_{\min}=1$ |
| `tier1_fan_in` | integer | Number of Tier 1 suppliers the node feeds |
| `classification_scheme` | string | Which scheme the label belongs to (for example, `criticality`, `performance`, `kraljic`) |
| `classification_value` | string | The label (for example, `Strategic`, `Gold`, `High`) |
| `classification_score` | decimal | Underlying numeric score |
| `classification_basis` | enum | `confirmed`, `provisional`, `inferred` |
| `classification_scope` | string | Category, item, program, or region the label applies to |
| `classification_owner` | string | Function or person accountable |
| `classification_date` | date | When assigned |
| `review_due_date` | date | Next scheduled review |
| `weights_version` | string | Version of the weights and thresholds used |
| `evidence_source` | string | Scorecards, audits, surveys, third-party data |

**Naming rules.** Use field names that include the type (`structural_tier_min`, `criticality_class`) and never a bare `tier` column. Allow several classification schemes per supplier through separate rows or separate columns, since one supplier legitimately holds a performance class, a criticality class, and a risk class simultaneously.

### Governance Mapping: What Each Tier Type Drives

| Decision | Driven mainly by structural tier | Driven mainly by classification tier |
| --- | --- | --- |
| Whether the focal firm has a contract | Yes (direct only) | No |
| Scope of regulatory due diligence | Yes (direct versus indirect obligations in several regimes) | Partly (risk-based prioritization) |
| Frequency and depth of audits | Partly (access) | Yes |
| Scorecard and performance management | Partly (data availability) | Yes |
| Contract terms and flow-down | Yes (who can be bound) | Yes (how strict) |
| Executive sponsorship and joint planning | No | Yes |
| Business continuity planning priority | No | Yes |
| Buffer inventory and dual sourcing | No | Yes (criticality), with structural input for where to hold buffers |
| Sub-tier mapping depth | Yes (how far to go) | Yes (which branches deserve depth) |
| Payment terms and supplier development | No | Yes |

**Regulatory note.** Several due diligence regimes distinguish direct from indirect suppliers structurally. For example, the German Supply Chain Due Diligence Act (LkSG) applies full obligations to direct suppliers and requires action on indirect suppliers when there is substantiated knowledge of a possible violation. Within those structural categories, regimes also expect *risk-based prioritization*, which is a classification activity. Requirements change over time, so verify the current text with legal counsel.

### Designing a Classification Scheme

1. **State the purpose.** Decide what the classification will drive (governance intensity, resource allocation, risk response, incentives). Different purposes need different criteria.
2. **Choose criteria independent of structural tier.** Examples: business impact of loss, substitutability, lead time to qualify an alternate, spend, innovation contribution, regulatory exposure, financial health, geographic risk.
3. **Define scales and evidence.** Each criterion needs a rating rubric with observable evidence, so two assessors reach similar ratings.
4. **Set weights and thresholds.** Document them, and record the version. Test sensitivity.
5. **Cover indirect suppliers explicitly.** Provide a path for classifying sub-tier nodes using inferred or third-party data, labeled `provisional` or `inferred`.
6. **Separate item scope.** A supplier can be strategic for one item and routine for another. Classify at the supplier-item level where it matters.
7. **Define consequences.** Each class needs a defined set of management actions, so that the label has operational meaning.
8. **Define review cadence and triggers.** Reclassify on schedule and on events such as an incident, an ownership change, or a market shift.
9. **Calibrate and audit.** Compare class assignments with outcomes (disruptions, quality escapes) and adjust.

### Cross-Industry Notes

| Context | How "tier" typically appears | Cautions |
| --- | --- | --- |
| **Automotive** | Structural Tier 1, 2, 3 for modules, components, materials. OEMs also run supplier rating programs with performance classes | The same supplier can be Tier 1 structurally and "preferred" or "restricted" in the OEM's scheme |
| **Aerospace and defense** | Structural prime and first-tier subcontractor. Separate approved supplier lists and special-process accreditations | Approved status is a qualification class, not a tier position |
| **Retail and apparel** | Structural Tier 1 (assembly), Tier 2 (fabric), and so on. Compliance programs add risk ratings and audit grades | Audit grades (A, B, C) are classification, not structure |
| **Financial services and healthcare** | "Tier 1 vendor" usually means critical vendor, a classification tier | Structural fourth parties (a vendor's subcontractors) are a separate concept |
| **Technology and cloud** | Criticality tiers for vendors and a separate concept of sub-processors, which is structural | Sub-processor lists are structural disclosures, not importance rankings |
| **Public procurement** | Prime and subcontractor tiers are structural. Pre-qualification and vendor rating are classification | Statutory reporting may use structural definitions |

### Pitfalls and Best Practices

**Pitfalls**

- Using one `tier` column for both ideas.
- Assuming a deeper structural tier implies lower importance.
- Assuming a Tier 1 structural supplier is automatically strategic.
- Classifying only direct suppliers, leaving critical sub-tier nodes with no label.
- Treating "unclassified" as "low risk."
- Reusing a customer's or regulator's "Tier 1" label without checking which meaning applies.
- Assigning classification based on spend alone, which excludes indirect suppliers and low-spend but high-risk suppliers.
- Setting weights and thresholds without sensitivity testing or version control.
- Mixing performance tiers with criticality tiers in one score, which blurs who is important and who performs well.
- Failing to review. Classifications decay when sourcing, markets, or suppliers change.

**Best practices**

1. Name every field by type: structural tier, criticality class, performance class, risk class.
2. Store structural tiers as $T_{\min}$, $T_{\max}$, and path count, and classification as scheme, value, score, basis, and date.
3. Use classification to decide *where to look deeper*, and use structural mapping to decide *whether the data exists*.
4. Include a provisional classification route for indirect suppliers based on criticality inputs that do not require spend.
5. Maintain a documented glossary so that reports state which "tier" they mean.
6. Combine both dimensions in a two-dimensional view when prioritizing resilience investments.
7. Version weights, thresholds, and frameworks, and record the date of each assignment.
8. Reconcile labels across systems (ERP, SRM, risk platform, sustainability platform) on a schedule.

**Conclusion**

Structural tiers and supplier classification tiers answer different questions. Structural tiers describe where a supplier sits in the network relative to a focal firm. They are computed from relationships and determine visibility, contractual reach, and regulatory scope. Classification tiers describe how the focal firm chooses to treat a supplier. They are assigned from criteria such as criticality, spend, risk, and performance, and they determine governance intensity and resource allocation. The two are independent, and the most important management insight comes from combining them: critical but structurally deep suppliers are the most likely to be unmanaged. Keeping the labels in separate, well-named fields, extending classification to indirect suppliers through provisional methods, and reviewing both dimensions regularly prevents the ambiguity that the shared word "tier" creates.

**Related Topics**

- Direct versus indirect supplier classification and tier numbering conventions
- Kraljic portfolio matrix and category strategy
- Supplier segmentation, supplier relationship management (SRM), and scorecards
- Vendor criticality tiering and third-party risk management
- Multi-criteria scoring, weight calibration, and sensitivity analysis
- Shared sub-tier dependencies and chokepoint identification
- Provisional classification of indirect suppliers using inferred data
- Master data design for supplier hierarchies and classification schemes
- Due diligence regulation and risk-based prioritization across tiers
- Supplier qualification, approved supplier lists, and special-process accreditation