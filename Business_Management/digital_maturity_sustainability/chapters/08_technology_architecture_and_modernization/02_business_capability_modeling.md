## Business Capability Modeling


### Definition and Purpose

A **business capability** is a particular ability or capacity that an organization possesses or exchanges to achieve a specific purpose or outcome. It describes **what** the business does, not **how**, **who**, or **with what**. A **business capability model** (or capability map) is a structured, hierarchical, business-focused representation of all capabilities an organization needs to execute its strategy.

Capability models are a core artifact of business architecture. They sit between strategy and execution and give strategy, operations, and technology planning a shared, stable vocabulary.

**Key Points**

- Capabilities are **stable**. They change far more slowly than org charts, processes, or technology.
- Capabilities are **outcome-oriented** and named as noun phrases (for example, *Customer Billing Management*).
- A capability is realized by a combination of **people, processes, information, and technology**.
- A capability model is a **planning instrument**, not just a diagram. Its value comes from the attributes and mappings attached to it.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How capability modeling helps |
| --- | --- |
| Digital maturity assessment | Maturity is scored per capability, so weaknesses are located precisely instead of described as "the organization is immature". |
| Modernization sequencing | Heatmaps identify which capabilities to modernize first, based on strategic importance, maturity gap, risk, and cost. |
| Application rationalization | Mapping applications to capabilities exposes redundancy (several systems realizing one capability) and orphans (systems supporting no capability). |
| Sustainability / ESG | Capabilities such as *Emissions Measurement* or *Resource Efficiency Management* can be modeled explicitly, and energy or carbon data can be aggregated per capability. |
| Reduced rework | A stable model survives reorganizations and technology swaps, so planning artifacts are reused instead of rebuilt. [Inference] This reduces waste in planning effort, though the size of the benefit varies by organization. |
| Investment governance | Funding is tied to capability outcomes rather than to individual systems or projects. |

### Core Concepts and Distinctions

Capability models are often confused with process maps, org charts, or application inventories. The distinctions:

| Concept | Question answered | Stability | Example |
| --- | --- | --- | --- |
| Capability | What does the business do? | High | Billing Management |
| Value stream | How is value delivered end to end to a stakeholder? | Medium | Connect New Customer |
| Process | How is the work performed step by step? | Low–medium | Generate Monthly Invoice |
| Organization unit | Who is responsible? | Low | Finance Department |
| Application / system | What technology supports it? | Low | Billing platform vendor X |
| Information concept | What does the business need to know? | High | Customer Account |

**Capability test questions.** A candidate capability is likely well formed if:

1. It can be described with a noun phrase and does not start with a verb.
2. It would still exist if the org chart were reorganized.
3. It would still exist if the supporting system were replaced.
4. It has a measurable outcome or performance indicator.
5. It is distinct from its siblings, with no significant overlap.

### Hierarchy and Levels

Capabilities are decomposed into a hierarchy. Three levels are common practice because deeper models become hard to maintain and discuss.

| Level | Purpose | Typical count | Example |
| --- | --- | --- | --- |
| L1 | Top-level capability areas, for executive communication | 10–25 | Distribution Network Management |
| L2 | Decomposition for planning and heatmaps | 3–8 per L1 | Leak Detection |
| L3 | Detail for solution design and application mapping | As needed, selectively | Acoustic Sensor Analysis |

Each capability is also classified by **type**, a grouping attribute rather than a hierarchy level:

- **Strategic / Governing**: direction-setting and steering (strategy, architecture, sustainability management).
- **Core / Customer-facing**: delivers the organization's primary value.
- **Supporting**: enables the others (finance, workforce, information, technology).

### Naming Conventions

- Use **noun phrases** ending in a nominal such as *Management*, *Monitoring*, or *Planning*.
- Avoid verbs, system names, product names, and department names.
- Avoid conjunctions ("and", "or"). They usually signal two capabilities merged into one.
- Keep names unique across the whole model.
- Write a one- or two-sentence description for every capability.

### Methodology: Step-by-Step

1. **Define scope and purpose.** Decide whether the model supports modernization planning, a maturity assessment, mergers, or sustainability reporting. Scope drives depth.
2. **Collect inputs.** Gather strategy documents, annual reports, organization charts, process catalogs, application inventories, and regulatory obligations.
3. **Select a starting reference model.** Adapt an industry reference instead of starting from a blank page (see Reference Models below).
4. **Draft L1 capabilities.** Group by type (strategic, core, supporting). Use workshops with business and IT leaders.
5. **Decompose to L2, and to L3 only where needed.** Apply the capability test questions and check that siblings do not overlap.
6. **Document attributes.** Record ID, name, description, parent, type, owner, and assessment scores.
7. **Validate with stakeholders.** Confirm names and boundaries with business owners. Disagreements about names often reveal real disagreements about scope.
8. **Assess and build the heatmap.** Score importance, current and target maturity, risk, and sustainability impact.
9. **Map to other layers.** Connect capabilities to value streams, processes, organization units, applications, data, and initiatives.
10. **Govern and maintain.** Assign a model owner, define change control, and review the model when strategy changes. [Inference] An annual review is a common starting cadence, but it should be adjusted to how quickly the business changes.

### Reference Models

| Reference | Domain | Notes |
| --- | --- | --- |
| BIZBOK Guide (Business Architecture Guild) | Cross-industry | Defines business architecture practices, including capability and value stream mapping. |
| TOGAF | Cross-industry | Treats business capabilities as an architecture artifact and as input to capability-based planning. |
| APQC Process Classification Framework | Cross-industry | Process-oriented, but widely used as a seed for capability names. |
| BIAN | Banking | Service-landscape model aligned to banking capabilities. |
| TM Forum frameworks (eTOM, ODA) | Telecommunications | Process and architecture frameworks usable as capability sources. |
| ACORD, ARTS | Insurance, retail | Industry-specific reference content. |

Reference models are starting points. Adapt them to the organization's own strategy and vocabulary.

### Example: Regional Water Utility Capability Map

The following illustrative model uses a water utility, where sustainability concerns (leakage, energy use) strongly shape modernization priorities.

```mermaid
flowchart TB
    subgraph STRAT["Strategic Capabilities"]
        S1["Strategy Management"]
        S2["Sustainability Management"]
        S3["Enterprise Architecture Management"]
    end
    subgraph CORE["Core Capabilities"]
        C1["Water Sourcing Management"]
        C2["Treatment Operations Management"]
        C3["Distribution Network Management"]
        C4["Asset Management"]
        C5["Customer Management"]
        C6["Metering Management"]
    end
    subgraph SUP["Supporting Capabilities"]
        P1["Financial Management"]
        P2["Workforce Management"]
        P3["Information Management"]
        P4["Technology Management"]
    end
    STRAT --> CORE
    SUP --> CORE
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Water Utility Capability Heatmap (svg_diagram)</text>
<text x="10" y="85" font-size="13" font-weight="bold" fill="#1a1a1a">Strategic</text>
<rect x="120" y="50" width="210" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="225" y="85" font-size="12" text-anchor="middle" fill="#1a1a1a">Strategy Management</text>
<rect x="350" y="50" width="210" height="60" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="455" y="85" font-size="12" text-anchor="middle" fill="#1a1a1a">Sustainability Management</text>
<rect x="580" y="50" width="210" height="60" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="685" y="85" font-size="12" text-anchor="middle" fill="#1a1a1a">Enterprise Architecture Management</text>
<text x="10" y="165" font-size="13" font-weight="bold" fill="#1a1a1a">Core</text>
<rect x="120" y="130" width="210" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="225" y="165" font-size="12" text-anchor="middle" fill="#1a1a1a">Water Sourcing Management</text>
<rect x="350" y="130" width="210" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="455" y="165" font-size="12" text-anchor="middle" fill="#1a1a1a">Treatment Operations Management</text>
<rect x="580" y="130" width="210" height="60" rx="6" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="685" y="165" font-size="12" text-anchor="middle" fill="#1a1a1a">Distribution Network Management</text>
<rect x="120" y="200" width="210" height="60" rx="6" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="225" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Asset Management</text>
<rect x="350" y="200" width="210" height="60" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="455" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Customer Management</text>
<rect x="580" y="200" width="210" height="60" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="685" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Metering Management</text>
<text x="10" y="315" font-size="13" font-weight="bold" fill="#1a1a1a">Supporting</text>
<rect x="120" y="280" width="160" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="200" y="315" font-size="12" text-anchor="middle" fill="#1a1a1a">Financial Management</text>
<rect x="290" y="280" width="160" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="370" y="315" font-size="12" text-anchor="middle" fill="#1a1a1a">Workforce Management</text>
<rect x="460" y="280" width="160" height="60" rx="6" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="540" y="315" font-size="12" text-anchor="middle" fill="#1a1a1a">Information Management</text>
<rect x="630" y="280" width="160" height="60" rx="6" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="710" y="315" font-size="12" text-anchor="middle" fill="#1a1a1a">Technology Management</text>
<rect x="120" y="360" width="16" height="16" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="144" y="373" font-size="12" fill="#1a1a1a">Low priority</text>
<rect x="260" y="360" width="16" height="16" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="284" y="373" font-size="12" fill="#1a1a1a">Medium priority</text>
<rect x="420" y="360" width="16" height="16" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="444" y="373" font-size="12" fill="#1a1a1a">High priority</text>
</svg>

### Capability Attributes

A model becomes useful when each capability carries structured metadata. A minimal, tool-independent schema:

| Attribute | Description |
| --- | --- |
| `id` | Stable unique identifier (never reused) |
| `name` | Noun-phrase name |
| `description` | One or two sentences on scope and outcome |
| `level` | 1, 2, or 3 |
| `parent` | Parent capability ID (empty for L1) |
| `type` | Strategic, Core, or Supporting |
| `owner` | Accountable business role |
| `importance` | Strategic importance, 1–5 |
| `current` / `target` | Current and target maturity, 1–5 |
| `risk` | Operational or compliance risk exposure, 1–5 |
| `sustainability` | Sustainability impact or opportunity, 1–5 |

### Capability Maturity Scale

A five-level scale is a common convention, borrowed from process maturity models. It is not mandated by any single standard, so the definitions should be adapted locally.

| Score | Label | Typical characteristics |
| --- | --- | --- |
| 1 | Initial | Ad hoc, person-dependent, mostly manual |
| 2 | Repeatable | Basic practices exist but are inconsistent across teams |
| 3 | Defined | Documented, standardized, supported by fit-for-purpose tools |
| 4 | Managed | Measured with indicators, data-driven, integrated |
| 5 | Optimizing | Continuously improved, automated where appropriate, adaptive |

### Prioritization: Heatmap Scoring

A weighted score ranks capabilities for modernization investment. With each input normalized to the range 0–1:

$$P_c = w_I\,\tilde{I}_c + w_G\,\tilde{G}_c + w_R\,\tilde{R}_c + w_S\,\tilde{S}_c$$

where $\tilde{I}_c = I_c/5$ (importance), $\tilde{G}_c = (T_c - M_c)/4$ (maturity gap between target $T_c$ and current $M_c$), $\tilde{R}_c = R_c/5$ (risk), $\tilde{S}_c = S_c/5$ (sustainability impact), and the weights satisfy $w_I + w_G + w_R + w_S = 1$.

The weights are a policy decision. This example uses $w_I = 0.35$, $w_G = 0.35$, $w_R = 0.15$, $w_S = 0.15$. [Inference] A weighted-sum score is a conversation aid and not an objective truth. Review rankings with stakeholders before committing funding.

### Capability Model as Code

Storing the model as version-controlled data allows validation, diffing, and automated reporting.

**Example**

`capabilities.yaml`:

```yaml
capabilities:
  - id: CAP-100
    name: Asset Management
    description: Plans, maintains, and renews physical network assets.
    level: 1
    type: Core
    owner: Head of Engineering
  - id: CAP-110
    name: Asset Condition Monitoring
    description: Observes and records the condition of physical assets.
    level: 2
    parent: CAP-100
    importance: 5
    current: 2
    target: 4
    risk: 4
    sustainability: 5
  - id: CAP-200
    name: Distribution Network Management
    description: Operates the pipe network that delivers water to customers.
    level: 1
    type: Core
    owner: Head of Operations
  - id: CAP-210
    name: Leak Detection
    description: Identifies and locates leakage in the distribution network.
    level: 2
    parent: CAP-200
    importance: 4
    current: 2
    target: 5
    risk: 4
    sustainability: 5
  - id: CAP-300
    name: Customer Management
    description: Maintains customer relationships and accounts.
    level: 1
    type: Core
    owner: Head of Customer Service
  - id: CAP-310
    name: Billing Management
    description: Calculates charges and issues invoices.
    level: 2
    parent: CAP-300
    importance: 5
    current: 3
    target: 4
    risk: 3
    sustainability: 2
  - id: CAP-400
    name: Information Management
    description: Governs the lifecycle of organizational information.
    level: 1
    type: Supporting
    owner: Chief Information Officer
  - id: CAP-410
    name: Records Management
    description: Controls the creation, retention, and disposal of records.
    level: 2
    parent: CAP-400
    importance: 3
    current: 2
    target: 3
    risk: 3
    sustainability: 2
```

`score_capabilities.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys
from dataclasses import dataclass, fields

import yaml

WEIGHTS = {"importance": 0.35, "gap": 0.35, "risk": 0.15, "sustainability": 0.15}
SCORE_FIELDS = ("importance", "current", "target", "risk", "sustainability")


@dataclass
class Capability:
    id: str
    name: str
    level: int | None = None
    parent: str | None = None
    importance: int | None = None
    current: int | None = None
    target: int | None = None
    risk: int | None = None
    sustainability: int | None = None


def load(path: str) -> list[Capability]:
    with open(path, encoding="utf-8") as f:
        data = yaml.safe_load(f)
    names = [fld.name for fld in fields(Capability)]
    return [Capability(**{k: raw.get(k) for k in names}) for raw in data["capabilities"]]


def leaves(caps: list[Capability]) -> list[Capability]:
    parent_ids = {c.parent for c in caps if c.parent}
    return [c for c in caps if c.id not in parent_ids]


def validate(caps: list[Capability]) -> list[str]:
    errors: list[str] = []
    ids = [c.id for c in caps]
    for dup in sorted({i for i in ids if ids.count(i) > 1}):
        errors.append(f"Duplicate ID: {dup}")
    by_id = {c.id: c for c in caps}
    for c in caps:
        if c.parent is None:
            if c.level != 1:
                errors.append(f"{c.id}: root capability must be level 1")
            continue
        parent = by_id.get(c.parent)
        if parent is None:
            errors.append(f"{c.id}: unknown parent {c.parent}")
        elif parent.level is None or c.level != parent.level + 1:
            errors.append(f"{c.id}: level must be parent level + 1")
    for c in leaves(caps):
        for name in SCORE_FIELDS:
            value = getattr(c, name)
            if value is None or not 1 <= value <= 5:
                errors.append(f"{c.id}: {name} must be between 1 and 5")
    return errors


def priority(c: Capability) -> float:
    importance = c.importance / 5
    gap = max(c.target - c.current, 0) / 4
    risk = c.risk / 5
    sustainability = c.sustainability / 5
    return (
        WEIGHTS["importance"] * importance
        + WEIGHTS["gap"] * gap
        + WEIGHTS["risk"] * risk
        + WEIGHTS["sustainability"] * sustainability
    )


def main(path: str) -> int:
    caps = load(path)
    errors = validate(caps)
    if errors:
        print("\n".join(errors))
        return 1
    for c in sorted(leaves(caps), key=priority, reverse=True):
        print(f"{c.id}  {c.name:<28} {priority(c):.4f}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

Because each child must sit exactly one level below its parent, the level check also prevents cycles in the hierarchy.

**Output**

```text
CAP-210  Leak Detection               0.8125
CAP-110  Asset Condition Monitoring   0.7950
CAP-310  Billing Management           0.5875
CAP-410  Records Management           0.4475
```

For *Leak Detection*, importance contributes $0.35 \times 0.8 = 0.28$, the gap $0.35 \times 0.75 = 0.2625$, risk $0.15 \times 0.8 = 0.12$, and sustainability $0.15 \times 1.0 = 0.15$, which sum to $0.8125$.

### Mapping Capabilities to Other Architecture Layers

A capability model is most valuable when it is cross-referenced with other views.

| Mapping | Purpose | Typical insight |
| --- | --- | --- |
| Capability ↔ Value stream stage | Show which capabilities enable each stage of value delivery | Stages with weak enabling capabilities create customer pain |
| Capability ↔ Process | Link "what" to "how" | Capabilities with no documented process are unmanaged risk |
| Capability ↔ Organization unit | Clarify ownership and accountability | Capabilities split across many units or owned by none |
| Capability ↔ Application | Identify redundancy and gaps | Multiple applications for one capability signal consolidation candidates; unmapped applications signal retirement candidates |
| Capability ↔ Information concept | Align data ownership | Capabilities that create the same data concept without coordination signal master-data problems |
| Capability ↔ Initiative / project | Connect funding to outcomes | Capabilities with no initiatives despite high priority signal underinvestment |

In ArchiMate, a capability is a core element of the strategy layer. It is typically **realized by** resources, processes, and applications, and it is linked to value streams and courses of action. Tool support and exact notation rules vary by tool and version.

### Linking to Modernization and Architecture Decisions

- **Application rationalization.** Classify each application per capability, for example with a TIME-style disposition (Tolerate, Invest, Migrate, Eliminate). Applications realizing low-priority capabilities with redundancy are candidates for elimination.
- **Wave planning.** Use the heatmap to group modernization work into waves aligned with capability priority and dependency.
- **Domain-driven design.** Capabilities often inform the identification of bounded contexts and service boundaries, but they are not equivalent to microservices. A single capability can span multiple services, and one service can support several capabilities.
- **Incremental replacement.** Strangler-style migration, where new components gradually replace legacy ones behind stable interfaces, can be planned per capability so the business outcome stays continuous.
- **Platform and shared services.** Capabilities needed by many others (for example *Identity Management*) are candidates for shared platform investment.

### Sustainability Integration

Two approaches combine capability modeling with sustainability goals.

**1. Model sustainability as capabilities.** Examples include *Emissions Measurement*, *Energy Efficiency Management*, *Resource Efficiency Management*, and *Sustainability Reporting*. Treating them as first-class capabilities lets them be assessed for maturity and funded like any other.

**2. Aggregate environmental data per capability.** If each application $a$ has measured or estimated annual energy consumption $e_a$, the energy attributable to capability $c$ can be estimated as:

$$E_c = \sum_{a \in A_c} \alpha_{a,c}\, e_a$$

where $A_c$ is the set of applications supporting capability $c$, and $\alpha_{a,c}$ is the share of application $a$'s consumption allocated to $c$, with $\sum_c \alpha_{a,c} = 1$ for each application. The allocation method (equal split, usage-based, or cost-based) is a modeling choice, and [Inference] results are only as reliable as the underlying measurements and allocation assumptions.

Used together with the application mapping, this highlights where redundant systems consume resources for low-value capabilities. Actual savings from retirement or consolidation vary with workload, hosting, and migration effort.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Org chart in disguise | Capabilities are named after departments | Rename to outcomes and re-test stability |
| Process in disguise | Names start with verbs or describe sequences | Move sequences to the process or value stream view |
| System-centric naming | Names contain product or platform names | Name the ability, not the tool |
| Too much depth | Hundreds of L3/L4 items nobody maintains | Decompose only where decisions need it |
| Overlapping siblings | Stakeholders disagree on where work belongs | Clarify definitions and boundaries |
| No ownership | Nobody updates the model | Assign an accountable owner per capability and for the model |
| One-time artifact | Model is stale within a year | Embed in planning cycles and change control |
| Scores without evidence | Heatmap is political | Require supporting evidence or indicators for each score |

### Governance and Quality Metrics

- **Model ownership.** A named architecture or business-architecture role is accountable for structure and naming standards.
- **Capability ownership.** Each capability has an accountable business owner.
- **Change control.** Adding, merging, splitting, or renaming capabilities follows a lightweight approval process, and IDs are never reused.
- **Versioning.** Keep the model in version control and tag releases that planning decisions depend on.
- **Health indicators**, for example:
  - Percentage of capabilities with an owner
  - Percentage of capabilities with current maturity scores
  - Percentage of applications mapped to at least one capability
  - Number of capabilities realized by more than one application
  - Time since last review

**Conclusion**

Business capability modeling provides a stable, business-centric structure for planning change. For digital maturity, it localizes where capability is weak. For modernization, it supplies a defensible basis for sequencing and rationalization. For sustainability, it creates a framework in which environmental performance is attributed to meaningful business units of analysis rather than to isolated systems. The model's value depends less on the diagram than on well-defined capabilities, honest assessments, maintained mappings, and its use in real funding and architecture decisions.

**Related Topics**

- Value stream mapping and capability-to-value-stream matrices
- Business architecture frameworks (BIZBOK, TOGAF Business Architecture)
- ArchiMate strategy-layer modeling
- Application portfolio management and rationalization (TIME model)
- Capability-based planning and roadmapping
- Digital maturity models and assessment design
- Domain-driven design and bounded context mapping
- Enterprise information and data architecture alignment
- Green IT metrics and carbon accounting for application portfolios
- Strangler-pattern and incremental modernization strategies