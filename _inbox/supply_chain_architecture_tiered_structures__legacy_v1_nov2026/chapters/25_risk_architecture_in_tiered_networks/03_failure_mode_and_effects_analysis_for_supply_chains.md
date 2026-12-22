## Failure Mode and Effects Analysis for Supply Chains

### Purpose and Scope

**Failure Mode and Effects Analysis (FMEA)** is a structured, bottom-up method for identifying how a system element can fail, what the consequences of each failure are, what causes it, and how well current controls prevent or detect it. Each failure mode is then ranked so that effort goes to the most important ones first.

In a **tiered supply network**, a focal firm (the OEM) contracts with Tier-1 suppliers, who buy from Tier-2 suppliers, continuing to Tier-N (raw materials and base components). FMEA is adapted to this structure by treating each supplier, facility, lane, or information flow as an element whose failure can propagate toward the focal firm and the customer. The method forces teams to ask "if this fails, what happens at the next tier, at our plant, and at the customer?" This question is especially useful for deep-tier dependencies that rarely appear in ordinary supplier scorecards.

**Key Points**

- FMEA is **inductive and single-failure-oriented**: it starts from a failure mode and works forward to effects and backward to causes.
- The core output is a **worksheet** with failure modes, effects, causes, controls, ratings, a priority measure, and actions.
- Ratings for **Severity (S)**, **Occurrence (O)**, and **Detection (D)** are typically assigned on 1-to-10 scales. Scale wording must be adapted to supply chain consequences.
- In tiered networks, **Detection** is strongly tied to **visibility**. Sub-tier opacity pushes D upward, which is why deep-tier failure modes can rank highly despite low likelihood.
- Scales, thresholds, and prioritization rules vary by organization and by standard, so the structures below are reference models and not a universal specification.

---

### Background and Standards

FMEA originated in military reliability engineering. The U.S. military procedure MIL-P-1629 (late 1940s) is generally cited as an early formal version, later revised as MIL-STD-1629A, which added criticality analysis (FMECA). Aerospace and automotive industries then adopted and adapted it. Reference documents commonly used today include:

| Reference | Role |
| --- | --- |
| **IEC 60812** | International standard for FMEA and FMECA techniques |
| **AIAG and VDA FMEA Handbook (2019 harmonized edition)** | Automotive-oriented seven-step approach and the **Action Priority (AP)** method, which replaces sole reliance on RPN |
| **SAE J1739** | Automotive design and process FMEA practice |
| **ISO 31010** | Catalogue of risk assessment techniques, which lists FMEA among them |
| **ISO 31000** | General risk management principles and process that FMEA can feed into |

Editions and details change over time, so confirm the current edition of any standard before adopting its tables or terminology.

---

### Core Terminology

| Term | Meaning in a Supply Chain Context |
| --- | --- |
| **Element / node** | A supplier, plant, warehouse, lane, system, or process step under analysis |
| **Function** | What the element must deliver (for example, "supply 50,000 microcontrollers per month to specification, with a 6-week lead time") |
| **Failure mode (FM)** | The way the element fails to perform its function (for example, "ships late", "ships out-of-specification parts", "stops production") |
| **Failure effect (FE)** | The consequence of the failure mode, assessed locally, at the next higher level, and at the end customer |
| **Failure cause (FC)** | The underlying reason the failure mode occurs (for example, "fab fire", "financial insolvency", "sub-supplier quality drift") |
| **Prevention control** | An existing measure that lowers the chance the cause or mode occurs |
| **Detection control** | An existing measure that finds the cause or mode before its effect reaches the focal firm or customer |
| **Severity (S)** | Seriousness of the worst credible effect |
| **Occurrence (O)** | Likelihood that the cause produces the failure mode in the analysis horizon, given prevention controls |
| **Detection (D)** | Ability of current controls to detect the failure in time. A higher number means **worse** detection |
| **Risk Priority Number (RPN)** | Product of S, O, and D used for ranking |
| **Action Priority (AP)** | A rule-based High/Medium/Low classification from the AIAG and VDA approach that weights severity more heavily than a plain product |

The **failure chain** (cause, then failure mode, then effects) is sometimes called a *failure net* when several modes, causes, and effects are linked across levels.

---

### FMEA Types and Where They Fit in Supply Chains

| Type | Subject | Supply Chain Use |
| --- | --- | --- |
| **Design FMEA (DFMEA)** | Product design | Surface design-driven supply risks (sole-source parts, scarce materials, long-lead components) |
| **Process FMEA (PFMEA)** | Manufacturing or logistics process steps | Analyze a supplier's production process, a cross-dock, or a packing step |
| **Supply Chain FMEA (SC-FMEA)** | Nodes, lanes, and flows of the network | Analyze supplier, transport, and information failures across tiers. The term is used here as a descriptive label, because naming conventions vary |
| **System / Service FMEA** | IT platforms, EDI, planning systems | Analyze data feed, ERP, and portal failures |
| **FMECA** | Any of the above plus a criticality calculation | Used when failure-rate data is available |

---

### Adapting FMEA to Tiered Networks

#### Structure Analysis

Decompose the network into a hierarchy of elements within the chosen scope. A typical structure tree:

- Focal firm: assembly plant for Product Family A
  - Tier-1: Supplier A (control modules), Supplier B (wire harnesses), logistics provider C
    - Tier-2: Foundry D (microcontrollers), Plastics molder E
      - Tier-3 / N: Wafer substrate producer, resin producer, mineral processors

Each node is recorded with its location, the parts it supplies, volumes, lead time, and whether alternates exist. Scope is usually limited to **critical parts**, because exhaustive analysis of every item and tier is rarely practical. Critical parts are typically chosen by revenue at risk, safety relevance, lead time, and substitutability.

#### Function Analysis

State each node's functions and requirements in measurable terms: quantity, timing, quality or specification, compliance status, data or document accuracy, and security. Failure modes are the negations or deviations of these functions.

#### Failure Analysis

For each function, list failure modes, then link each to effects (upward in the hierarchy) and causes (downward). A single cause at Tier-3 may link to failure modes at several Tier-2 nodes, which is why the structure tree should be paired with a dependency map when common-mode causes are suspected.

---

### The Seven-Step Process

The AIAG and VDA harmonized handbook organizes FMEA into seven steps, which can be reused for supply chain scope with modified wording.

```mermaid
flowchart TD
    A["1. Planning and Preparation: scope, team, tiers, criticality basis"] --> B["2. Structure Analysis: nodes, tiers, interfaces"]
    B --> C["3. Function Analysis: requirements per node"]
    C --> D["4. Failure Analysis: effects, modes, causes"]
    D --> E["5. Risk Analysis: controls, S, O, D, priority"]
    E --> F["6. Optimization: actions, owners, re-rating"]
    F --> G["7. Results Documentation: worksheet, report, register link"]
    G -->|"Review triggers: incident, supplier change, new regulation"| A
```

| Step | Supply Chain Activities |
| --- | --- |
| 1. Planning and Preparation | Define scope (product family, region, tiers), objectives, team, schedule, rating scales, and the boundary of what is and is not analyzed |
| 2. Structure Analysis | Build the tiered structure tree and identify interfaces (material, information, financial flows) |
| 3. Function Analysis | Write measurable functions and requirements for each node |
| 4. Failure Analysis | Derive failure modes with guidewords, then effects at three levels and causes |
| 5. Risk Analysis | Document existing prevention and detection controls and assign S, O, D |
| 6. Optimization | Define actions, owners, and dates, then re-rate after implementation |
| 7. Results Documentation | Record outcomes, communicate to stakeholders, and link to the risk register |

**Team composition**: procurement, supplier quality, logistics, planning, finance, IT or cyber, legal and compliance, and where feasible a supplier representative. Cross-functional input matters because no single function sees all failure modes.

---

### Failure Mode Guidewords for Supply Chain Nodes

Guideword prompts, similar in spirit to those used in hazard studies, help teams derive failure modes systematically from each function.

| Dimension | Guidewords | Example Failure Modes |
| --- | --- | --- |
| Quantity | None, less, more | No shipment; short shipment; over-shipment |
| Timing | Late, early | Late delivery; early delivery causing storage or payment issues |
| Quality | Defective, out-of-spec, counterfeit | Out-of-tolerance parts; counterfeit components |
| Identity | Wrong item, wrong place | Wrong part number delivered; misrouted container |
| Continuity | Partial, intermittent, total stop | Intermittent output; full plant shutdown |
| Information | Missing, wrong, late | Incorrect advance ship notice; delayed forecast data |
| Compliance | Violation | Non-compliant material; missing customs documents; labor violation |
| Financial | Failure, delay | Supplier insolvency; payment failure |
| Security | Compromise, loss | Ransomware at supplier; cargo theft |

---

### Rating Scales Adapted to Supply Chains

The tables below are **illustrative** anchors. Each organization should calibrate the numbers (for example, "days of line stoppage") to its own tolerance and document them.

#### Severity (S): worst credible end effect

| Rating | Description |
| --- | --- |
| 9-10 | Safety or regulatory breach, or prolonged production stoppage with severe customer and financial impact |
| 7-8 | Production stoppage lasting days to weeks, or major customer failure to deliver |
| 4-6 | Partial shortfall, costly expediting, or rework; customer service degraded |
| 2-3 | Minor disruption absorbed by buffers |
| 1 | No discernible effect |

#### Occurrence (O): likelihood of the cause producing the failure mode

| Rating | Description |
| --- | --- |
| 9-10 | Very high; near certain within the horizon, or already occurring |
| 7-8 | High; repeated past incidents |
| 4-6 | Moderate; occasional incidents or credible exposure |
| 2-3 | Low; isolated incidents, strong prevention |
| 1 | Remote; prevented by design |

Evidence for O can include incident history, supplier performance data, external hazard frequency, and expert judgment. For rare events, O is typically a judgment and should be marked with lower confidence.

#### Detection (D): ability of controls to detect before the effect propagates

| Rating | Description |
| --- | --- |
| 9-10 | No control or no visibility; failure discovered only when impact is felt |
| 7-8 | Detected late, such as at receipt or after delivery |
| 4-6 | Detected by periodic audits or monitoring, with moderate lead time |
| 2-3 | Continuous monitoring with timely alerts |
| 1 | Failure automatically prevented or blocked, or detection is certain |

**Tier-depth implication**: because visibility usually declines with each tier, failure modes at Tier-2 and below tend to receive higher D ratings unless the organization has mapped sub-tiers or established monitoring there.

---

### Prioritization

#### Risk Priority Number

$$\text{RPN} = S \times O \times D$$

With 1-to-10 scales, $\text{RPN}$ ranges from $1$ to $1000$.

**Limitations of RPN**

- It multiplies **ordinal** ratings, so equal products can hide very different situations. For example, $S{=}10, O{=}1, D{=}1$ and $S{=}1, O{=}1, D{=}10$ both give $10$.
- It treats the three factors as equally important, even though a high severity usually deserves attention regardless of the product.
- Many different S/O/D combinations map to a small set of product values, which produces ties.
- Teams can "game" the number by adjusting detection ratings after adding low-value controls.

**Common safeguards**

1. A **severity override**: any failure mode with $S$ at or above a defined threshold (for example, 9) is reviewed regardless of RPN.
2. An **RPN threshold** used as a screening aid, not as a sole decision rule.
3. A **Pareto view** to focus on the failure modes that account for most of the total RPN.

#### Action Priority (AP)

The AIAG and VDA handbook replaces threshold-based RPN with **Action Priority**, a lookup that maps combinations of S, O, and D to **High**, **Medium**, or **Low** priority, with severity weighted most heavily. In outline: high severity combined with non-trivial occurrence and weak detection yields High priority, while low severity yields Low priority almost regardless of the other factors. The authoritative lookup table is published in the handbook, so consult the current edition and do not reconstruct the table from memory. Organizations outside automotive may use AP, RPN with severity override, or both.

#### Criticality Analysis (FMECA)

When quantitative failure data exists, the MIL-STD-1629A style of criticality analysis computes a **failure mode criticality number**:

$$C_m = \beta \cdot \alpha \cdot \lambda_p \cdot t$$

where $\beta$ is the conditional probability that the effect occurs given the failure mode, $\alpha$ is the fraction of the item's failures attributable to this mode, $\lambda_p$ is the item failure rate, and $t$ is the operating time. The **item criticality number** sums over modes:

$$C_r = \sum_{m} C_m$$

Reliable failure rates are rarely available for supply chain events such as supplier insolvency or geopolitical disruption, so supply chain FMEA usually remains qualitative or semi-quantitative. When rates are estimated from expert judgment, results should be presented as indicative.

---

### Optimization: Choosing and Verifying Actions

The recommended order of preference for actions follows the structure of the ratings:

1. **Reduce severity** by changing the system so the effect is less damaging. Supply chain examples: qualify an alternate source, redesign to use a standard part, add regional production, or hold strategic inventory.
2. **Reduce occurrence** by strengthening prevention. Examples: supplier development programs, stronger qualification criteria, contractual requirements, preventive maintenance requirements, or diversified geography.
3. **Improve detection** by adding earlier or better signals. Examples: sub-tier mapping, financial early-warning monitoring, real-time shipment tracking, incoming inspection, or supplier cyber-posture monitoring.

Detection-only actions are the weakest form of risk reduction, because they find failures without preventing them or lessening their effect. They are still valuable where severity cannot be reduced quickly.

After actions are implemented, **re-rate** S, O, and D using evidence, record the revised priority, and confirm that the action is effective. An action that is planned but not verified should not change the ratings.

---

### Illustration: Failure Chain Across Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" role="img" aria-label="Failure chain from cause to end effect across tiers">
<title>FMEA Failure Chain Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">FMEA Failure Chain Across Tiers (svg_diagram)</text>
<rect x="30" y="60" width="150" height="80" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="105" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#7f1d1d">Cause (FC)</text>
<text x="105" y="106" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">Power loss at</text>
<text x="105" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#7f1d1d">Tier-2 fab</text>
<rect x="215" y="60" width="150" height="80" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="290" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#78350f">Failure Mode (FM)</text>
<text x="290" y="106" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">Foundry halts</text>
<text x="290" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#78350f">chip output</text>
<rect x="400" y="60" width="150" height="80" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="475" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#14532d">Next-higher effect</text>
<text x="475" y="106" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">Tier-1 cannot</text>
<text x="475" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#14532d">build modules</text>
<rect x="585" y="60" width="150" height="80" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="660" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1e3a8a">End effect</text>
<text x="660" y="106" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">OEM line stoppage,</text>
<text x="660" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1e3a8a">missed deliveries</text>
<line x1="180" y1="100" x2="213" y2="100" stroke="#555555" stroke-width="2" />
<polygon points="213,95 213,105 221,100" fill="#555555" />
<line x1="365" y1="100" x2="398" y2="100" stroke="#555555" stroke-width="2" />
<polygon points="398,95 398,105 406,100" fill="#555555" />
<line x1="550" y1="100" x2="583" y2="100" stroke="#555555" stroke-width="2" />
<polygon points="583,95 583,105 591,100" fill="#555555" />

<text x="105" y="168" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Occurrence (O)</text>

<text x="105" y="184" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">rated on the cause</text>

<text x="660" y="168" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">Severity (S)</text>

<text x="660" y="184" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="`#444444`">rated on the worst end effect</text>

<line x1="105" y1="205" x2="475" y2="205" stroke="#7c2d12" stroke-width="2" stroke-dasharray="6,4" />
<line x1="105" y1="198" x2="105" y2="212" stroke="#7c2d12" stroke-width="2" />
<line x1="475" y1="198" x2="475" y2="212" stroke="#7c2d12" stroke-width="2" />
<text x="290" y="230" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#7c2d12">Detection (D) window: controls must signal before the effect reaches the focal firm</text>

<text x="380" y="280" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Sub-tier opacity shortens or removes the detection window, which raises D for deep-tier causes.</text>

<text x="380" y="300" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="`#444444`">Priority is derived from S, O, and D together (RPN, severity override, or Action Priority).</text>

</svg>

---

### FMEA Worksheet Structure

| Column | Content |
| --- | --- |
| ID | Unique reference |
| Tier / node | Where the failure mode originates |
| Function and requirement | Measurable requirement of the node |
| Failure mode | Deviation from the function |
| Failure effects | Local, next-higher, and end effects |
| S | Severity rating |
| Failure cause | Underlying cause |
| Prevention controls | Existing measures that lower occurrence |
| O | Occurrence rating |
| Detection controls | Existing measures that detect cause or mode |
| D | Detection rating |
| RPN / AP | Priority measure |
| Recommended action | Planned preventive or detective action |
| Owner / due date | Accountability |
| Status and evidence | Action status and verification record |
| Revised S, O, D, priority | Ratings after verified actions |
| Data confidence | Verified, supplier-reported, or inferred, which is useful when sub-tier data is weak |

**Example rows (illustrative values)**

| ID | Node | Failure Mode | End Effect | Cause | Prevention | Detection | S | O | D | RPN |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FM1 | Tier-2 foundry | Halts production | Assembly line stoppage | Fab fire or power loss | Annual site risk survey | Quarterly supplier report only | 9 | 3 | 8 | 216 |
| FM3 | Tier-1 module supplier | Delivers out-of-spec parts | Field failures and recall exposure | Process drift | Supplier quality agreement | Sampling inspection at receipt | 8 | 4 | 5 | 160 |
| FM2 | Logistics provider | Late delivery | Expediting cost, short stoppage | Port congestion | Multiple carriers | Shipment tracking | 5 | 6 | 3 | 90 |

---

### Worked Example: Prioritizing and Re-rating in Code

The following Python script ranks a small register by RPN, applies a severity override, models verified actions, and checks what remains flagged. All ratings are illustrative inputs and not empirical estimates.

**Example**

```python
from dataclasses import dataclass, replace


@dataclass(frozen=True)
class FailureMode:
    id: str
    tier: int
    mode: str
    S: int  # severity, 1-10
    O: int  # occurrence, 1-10
    D: int  # detection, 1-10 (higher = harder to detect)

    @property
    def rpn(self) -> int:
        return self.S * self.O * self.D


RPN_THRESHOLD = 125
SEVERITY_OVERRIDE = 9


def needs_action(fm: FailureMode) -> bool:
    return fm.rpn >= RPN_THRESHOLD or fm.S >= SEVERITY_OVERRIDE


register = [
    FailureMode("FM1", 2, "Foundry halts production",          9, 3, 8),
    FailureMode("FM2", 1, "Late delivery from port delay",      5, 6, 3),
    FailureMode("FM3", 1, "Out-of-spec parts delivered",        8, 4, 5),
    FailureMode("FM4", 3, "Non-compliant raw material",         8, 3, 9),
    FailureMode("FM5", 1, "ASN data feed failure",              4, 5, 2),
    FailureMode("FM6", 1, "Supplier insolvency",                9, 2, 6),
]

ranked = sorted(register, key=lambda f: (-f.rpn, -f.S))

print("Ranking (RPN descending, ties broken by severity):")
for f in ranked:
    flag = "YES" if needs_action(f) else "no"
    print(f"{f.id} T{f.tier} S={f.S} O={f.O} D={f.D} "
          f"RPN={f.rpn:>3} action={flag:<3} {f.mode}")

# Ratings after verified actions: (S, O, D)
revised = {
    "FM1": (7, 3, 5),  # alternate source qualified, sub-tier monitoring added
    "FM4": (8, 2, 4),  # sub-tier mapping and third-party audits
    "FM3": (8, 2, 3),  # supplier SPC requirement and incoming inspection
    "FM6": (9, 2, 3),  # financial early-warning monitoring
}

print("\nRe-rating after verified actions:")
after = []
for f in ranked:
    if f.id in revised:
        s, o, d = revised[f.id]
        g = replace(f, S=s, O=o, D=d)
        print(f"{f.id} {f.rpn:>3} -> {g.rpn:>3}  "
              f"(S {f.S}->{g.S}, O {f.O}->{g.O}, D {f.D}->{g.D})")
    else:
        g = f
    after.append(g)

before_sum = sum(f.rpn for f in register)
after_sum = sum(g.rpn for g in after)
print(f"\nSum of RPN: {before_sum} -> {after_sum} "
      f"({(before_sum - after_sum) / before_sum:.1%} reduction)")

still = [g.id for g in after if needs_action(g)]
print("Still flagged after actions:", ", ".join(still) if still else "none")
```

**Output**

```text
Ranking (RPN descending, ties broken by severity):
FM1 T2 S=9 O=3 D=8 RPN=216 action=YES Foundry halts production
FM4 T3 S=8 O=3 D=9 RPN=216 action=YES Non-compliant raw material
FM3 T1 S=8 O=4 D=5 RPN=160 action=YES Out-of-spec parts delivered
FM6 T1 S=9 O=2 D=6 RPN=108 action=YES Supplier insolvency
FM2 T1 S=5 O=6 D=3 RPN= 90 action=no  Late delivery from port delay
FM5 T1 S=4 O=5 D=2 RPN= 40 action=no  ASN data feed failure

Re-rating after verified actions:
FM1 216 -> 105  (S 9->7, O 3->3, D 8->5)
FM4 216 ->  64  (S 8->8, O 3->2, D 9->4)
FM3 160 ->  48  (S 8->8, O 4->2, D 5->3)
FM6 108 ->  54  (S 9->9, O 2->2, D 6->3)

Sum of RPN: 830 -> 401 (51.7% reduction)
Still flagged after actions: FM6
```

The output is deterministic because the script contains no random elements. The example shows three points:

1. The two deep-tier failure modes (FM1 at Tier-2 and FM4 at Tier-3) rank first mainly because of their poor detection ratings, even though their occurrence ratings are low.
2. FM6 (supplier insolvency) has a modest RPN of 108 but is still flagged by the severity override, so a plain RPN threshold would have missed it.
3. After the actions, FM6 stays flagged because the monitoring action reduced only detection. Lowering its severity requires a structural action such as an alternate source or contractual protection, which illustrates why severity-reducing actions are preferred.

---

### Integration with the Wider Risk Program

- **Link to the risk register**: each high-priority failure mode becomes, or is mapped to, a risk register entry with its taxonomy category, tier, owner, and treatment plan. FMEA provides the cause-and-effect detail, while the register provides enterprise-level tracking and reporting.
- **Link to the taxonomy**: tag each failure cause with a risk category (for example, supply, cyber, compliance, natural) so that results can be aggregated across analyses.
- **Link to resilience analysis**: combine FMEA results with a time-based comparison of how long a failed node takes to recover against how long the network can operate without it. This addresses a gap in FMEA, which does not by itself model time dynamics or buffers.
- **Link to monitoring**: convert detection actions into key risk indicators and alert thresholds so that D ratings are backed by actual signals.
- **Living document**: update the FMEA on defined triggers, including supplier changes, new sourcing, incidents or near misses, regulatory changes, and design changes, in addition to a calendar cadence.

---

### Limitations and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Single-failure assumption | Combinations of simultaneous failures are not examined | Complement with fault tree analysis or scenario and stress testing |
| Subjective ratings | Inconsistent results between teams | Calibrated scales, rating examples, facilitation, and a second review |
| RPN misuse | Ties, false precision, and gaming | Severity override, Action Priority, and a Pareto view |
| Tier-1-only scope | Misses concentration and compliance failures deeper in the network | Include critical Tier-2 and below nodes and tag data confidence |
| Static analysis | The FMEA no longer reflects the network | Define triggers for review and assign an owner for upkeep |
| Over-scoping | Hundreds of low-value rows that no one maintains | Limit scope to critical parts and a defined set of nodes |
| Detection inflation | Adding weak controls and lowering D without evidence | Require evidence of control effectiveness before re-rating |
| Ignoring interdependencies | Common-mode causes appear as unrelated rows | Use a dependency map to link rows that share a cause |
| Confusing causes with effects | Same event listed under several categories | Separate cause, mode, and effect in the worksheet |

---

### Complementary Methods

| Method | How It Complements FMEA |
| --- | --- |
| **Fault tree analysis (FTA)** | Top-down analysis of combinations of causes leading to a defined undesired event |
| **Bow-tie analysis** | Presents causes, preventive controls, a top event, recovery controls, and consequences in one picture for communication |
| **Scenario analysis and stress testing** | Explores multi-factor and systemic events that single-failure analysis does not capture |
| **Network and graph analysis** | Reveals structural single points of failure and common-mode dependencies |
| **Monte Carlo loss modeling** | Quantifies financial exposure for the highest-priority failure modes |

---

**Key Points**

- FMEA decomposes a tiered network into nodes and functions, derives failure modes, and links each to causes, effects, controls, and ratings.
- Effects should be assessed at three levels: local, next higher (for example, Tier-1 or the focal firm's operations), and end (customer, regulator, brand).
- Severity, Occurrence, and Detection scales must be adapted to supply chain consequences, and Detection should reflect **visibility**, which tends to decline with tier depth.
- RPN is a screening aid with known weaknesses. Use a **severity override** or the **Action Priority** method alongside or instead of it.
- Action preference order is to reduce severity first, then occurrence, then improve detection. Detection-only actions leave severity unchanged.
- FMEA is a living document tied to the risk register, monitoring indicators, and review triggers.
- FMEA considers single failures, so pair it with FTA, scenario analysis, and network analysis for combined and systemic failures.

**Conclusion**

FMEA gives tiered supply networks a disciplined, repeatable way to move from "what could fail?" to "what do we do first?". Its main advantage is that it makes the full failure chain explicit, from a deep-tier cause through the failure mode to the effect at the focal firm and customer, and it exposes weak detection where visibility is poor. Applied with calibrated scales, a severity safeguard, verified actions, and regular review, it produces a defensible, auditable priority list that can feed risk registers, supplier development, and monitoring programs.

**Related Topics**

- Fault tree analysis for supply networks
- Bow-tie analysis and control effectiveness assessment
- Action Priority tables and alternatives to RPN
- Rating scale calibration and facilitation techniques
- Multi-tier supplier mapping and sub-tier visibility
- Time-to-recover and time-to-survive analysis
- Concentration metrics and single-point-of-failure analysis
- Scenario analysis and reverse stress testing
- Monte Carlo loss modeling for supply disruptions
- Key risk indicators and early-warning monitoring
- Supplier development and corrective action management
- Linking FMEA outputs to enterprise risk registers