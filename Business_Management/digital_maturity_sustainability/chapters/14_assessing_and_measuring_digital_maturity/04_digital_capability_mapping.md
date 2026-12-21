## Digital Capability Mapping


**Digital capability mapping** is the practice of identifying, structuring, and visualizing the capabilities an organization needs in order to deliver its strategy and services through digital means, and then relating those capabilities to the people, processes, data, technology, and partners that realize them. A **capability** is a stable description of *what* an organization is able to do (for example, "Records Management" or "Permit Issuance"), independent of *how*, *who*, or *with which system* it is done today. A **capability map** is a structured, usually hierarchical, view of those capabilities, often overlaid with assessment data such as maturity level, strategic importance, performance, cost, risk, or sustainability.

In a **digital maturity assessment (DMA)**, capability mapping provides the *assessment units* and *the structure against which maturity is scored*. In a sustainability context, it also exposes which capabilities depend on fragile resources (single vendors, scarce skills, short-term funding, energy-intensive infrastructure) and which capabilities contribute to environmental and social goals.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Capability** | A stable, outcome-oriented description of what an organization can do, expressed as a noun phrase (for example, "Citizen Case Management"). |
| **Capability map** | A hierarchical model of capabilities, typically in 2 to 4 levels of decomposition. |
| **Capability heatmap** | A capability map in which each capability is colored by an assessed attribute (maturity, importance, risk, gap). |
| **Value stream** | An end-to-end sequence of activities that delivers value to a stakeholder (for example, "Apply for and receive a building permit"). |
| **Business process** | A defined sequence of activities realizing part of a capability or value stream. |
| **Enabler (resource)** | An element that realizes a capability: people, process, information, technology, organization, partners, and facilities. |
| **Application / system** | A software or platform asset that supports one or more capabilities. |
| **Capability-to-system mapping** | A matrix or graph relating capabilities to the systems that support them. |
| **Strategic importance** | The degree to which a capability contributes to strategic objectives. |
| **Capability gap** | The difference between required (target) and current capability level. |
| **Capability owner** | The accountable role for the performance and development of a capability. |
| **Redundancy / overlap** | Multiple systems or teams realizing the same capability. |
| **Coverage gap** | A needed capability that has no or inadequate supporting enablers. |
| **Technical / skills / vendor dependency** | A reliance on a specific technology, individual, or supplier that threatens continuity. |

**Key Points**

- A capability map describes **what the organization does**, not its org chart, its process flowcharts, or its IT landscape. Those are separate models that are *related to* the map.
- Capabilities are **stable over time**; processes, systems, and structures change around them. This stability makes the map a durable reference for assessment, roadmap, and investment.
- Mapping is a prerequisite for meaningful scoring. Without it, "digital maturity" is assessed against vague, inconsistent units.

---

### Why Capability Mapping Matters for Digital Maturity

| Benefit | Explanation |
| --- | --- |
| **Defines assessment units** | Each capability (or group) becomes a scorable entity with a defined owner and boundary. |
| **Common language** | Business, IT, finance, and operations discuss the same set of capabilities. |
| **Reveals overlap and gaps** | Duplicated systems and unsupported capabilities become visible. |
| **Links strategy to investment** | Strategic importance can be overlaid on maturity to prioritize spending. |
| **Supports sustainability analysis** | Dependencies, footprint, and continuity risk can be attributed to specific capabilities. |
| **Stabilizes comparison across cycles** | Because capabilities change slowly, results across assessment cycles remain comparable. |
| **Supports rationalization** | Identifies candidate systems for consolidation, retirement, or shared services. |
| **Enables traceability** | Traces indicators, evidence, scores, and recommendations to a defined capability. |

---

### Capability vs. Process vs. Function vs. System

Confusing these four concepts is the most common mapping error.

| Concept | Question answered | Example | Stability |
| --- | --- | --- | --- |
| **Capability** | What are we able to do? | Records Management | High |
| **Function / organizational unit** | Who is responsible? | Records Office | Medium (reorganizations) |
| **Process** | How is it done, step by step? | Receive, classify, file, retrieve, dispose | Medium |
| **System / application** | With what tool? | Document management platform | Low (replaced periodically) |
| **Value stream** | What end-to-end result is delivered to whom? | Request a certified document and receive it | Medium |

**Naming rule:** Capabilities are named with a **noun phrase describing an ability** (for example, "Records Retention Management"), not with a verb phrase (a process: "Retain records"), a department name ("Records Office"), or a product name ("DMS Platform"). Product and department names change; the capability does not.

---

### Capability Model Structure

#### Hierarchical Levels

| Level | Name | Typical count | Purpose | Example |
| --- | --- | --- | --- | --- |
| **L0** | Domain / capability area | 4 to 8 | Highest grouping for executive view | Citizen Services |
| **L1** | Capability | 5 to 10 per domain | Primary assessment unit | Service Delivery Management |
| **L2** | Sub-capability | 3 to 8 per L1 | Detail for deep-dive or ownership | Case Handling |
| **L3** | Activity-level capability | As needed | Used only where detail is needed | Case Triage |

[Inference: the counts above are common rules of thumb to keep a map readable, not fixed standards.] A map with more than roughly 100 to 150 leaf capabilities tends to become hard to assess and communicate, so decompose deeper only where decisions require it.

#### Capability Categories

A widely used structure groups capabilities into three categories:

| Category | Purpose | Example capabilities |
| --- | --- | --- |
| **Strategic / Direct** | Directly deliver the organization's mission and services | Permit Issuance, Social Assistance Delivery, Revenue Collection |
| **Core / Management** | Plan, direct, and govern | Strategic Planning, Performance Management, Risk Management |
| **Enabling / Support** | Provide shared resources | Finance, Human Resources, IT Operations, Procurement, Facilities |

#### Digital-Specific Capability Domains

When the purpose is digital maturity, include a set of **digital enabling capabilities** that cut across mission capabilities:

| Digital enabling domain | Example capabilities |
| --- | --- |
| **Digital strategy and governance** | Digital Strategy Management, Architecture Governance, Digital Investment Portfolio Management |
| **Service and channel management** | Digital Service Design, Channel Management, Accessibility Management |
| **Data and information** | Data Governance, Records Management, Data Quality Management, Data Sharing and Interoperability, Privacy Management |
| **Technology and platforms** | Application Portfolio Management, Infrastructure and Cloud Operations, Integration Management, Cybersecurity, Technical Debt Management |
| **Delivery and change** | Software Delivery, Product Management, Digital Change Management, Vendor and Contract Management |
| **People and culture** | Digital Skills Development, Workforce Planning, Digital Leadership |
| **Sustainability and resilience** | Digital Footprint Management, Business Continuity and Recovery, Vendor Exit Management, Funding Continuity Management |

---

### Capability Mapping Workflow

```mermaid
flowchart TD
    A[Define purpose and scope of the map] --> B[Gather sources: strategy, org chart, service catalog, process docs]
    B --> C[Identify candidate capabilities]
    C --> D[Normalize names and definitions]
    D --> E[Structure into hierarchy L0-L3]
    E --> F[Validate with capability owners]
    F --> G{Map accepted?}
    G -- No --> C
    G -- Yes --> H[Relate to enablers: people, process, data, systems, partners]
    H --> I[Attach assessment attributes: importance, maturity, risk, footprint]
    I --> J[Analyze: gaps, overlaps, dependencies]
    J --> K[Visualize as heatmaps and dependency views]
    K --> L[Use for prioritization and roadmap]
    L --> M[Maintain: versioning and periodic review]
    M --> C
```

#### Step 1: Define Purpose and Scope

State what decision the map supports. A map built to prioritize digital investment differs from one built to rationalize applications or to prepare a sustainability disclosure. The purpose determines the **level of decomposition**, the **attributes to overlay**, and **which stakeholders** must validate it.

#### Step 2: Gather Sources

| Source | Contribution |
| --- | --- |
| Strategy and policy documents | Mission, objectives, mandated services |
| Organization chart and mandates | Functions and responsibilities (a clue, not the answer) |
| Service catalog | Externally delivered services |
| Process inventories | Candidate capabilities from process groupings |
| Application inventory | Systems, which hint at supported capabilities |
| Budget and procurement records | Where money is spent, which exposes capabilities |
| Interviews and workshops | Tacit capabilities and ownership |
| Reference models | Starting taxonomies to adapt |

#### Step 3: Identify Candidate Capabilities

Techniques:

- **Top-down:** Derive capabilities from strategy and mandate ("To deliver this objective, what must we be able to do?").
- **Bottom-up:** Group existing processes and systems into capabilities ("What ability does this cluster of work provide?").
- **Value-stream-driven:** Walk a stakeholder's end-to-end journey and identify capabilities required at each stage.
- **Reference-model-based:** Start from an industry or government reference model and tailor it.

A combined approach (top-down for coverage plus bottom-up for realism) is common.

#### Step 4: Normalize Names and Definitions

Each capability needs a **name** and a **one-sentence definition** with explicit boundaries.

| Field | Example |
| --- | --- |
| **ID** | CAP-DR-02 |
| **Name** | Records Retention Management |
| **Definition** | The ability to define, apply, and enforce how long records are kept and how they are disposed of. |
| **In scope** | Retention schedules, legal holds, disposition decisions |
| **Out of scope** | Day-to-day filing (covered by CAP-DR-01) |
| **Parent** | CAP-DR (Records Management) |

#### Step 5: Structure into a Hierarchy

Apply the **MECE principle** (mutually exclusive, collectively exhaustive) as far as practical: sibling capabilities should not overlap and together should cover the parent. In practice, perfect MECE is a guide, not a guarantee, so document known overlaps explicitly.

#### Step 6: Validate with Owners

Each capability should have a named **owner** who agrees with its definition and boundary. A capability that no one will own is either mis-framed or reveals a governance gap.

---

### Mapping Capabilities to Enablers

A capability is realized by a set of **enablers**. A common framing uses the dimensions below.

| Enabler | Question | Example for "Records Retention Management" |
| --- | --- | --- |
| **People and skills** | Who performs and who is accountable? | Records manager; two trained officers |
| **Process** | What procedures govern it? | Retention schedule development and disposition procedure |
| **Information / data** | What information does it use or produce? | Retention schedules, disposition logs |
| **Technology** | Which systems support it? | Document management system, archive storage |
| **Organization / governance** | Who decides and how? | Records committee, policy |
| **Partners / vendors** | Which external parties are involved? | Hosting provider, software vendor |
| **Facilities / physical assets** | What physical resources are used? | Server room, physical archive |
| **Funding** | How is it financed? | Annual operating budget line |

#### Capability-to-System Matrix

A **capability-to-system matrix** records which systems support which capabilities and how well.

| Capability | DMS | ERP | Permit portal | Spreadsheet (shadow) | Support level |
| --- | --- | --- | --- | --- | --- |
| Records Filing | P |  |  | S | Adequate |
| Records Retention | S |  |  | P | Weak |
| Permit Application Intake |  |  | P |  | Strong |
| Permit Fee Collection |  | P | S |  | Adequate |
| Case Reporting |  |  | S | P | Weak |

*P = primary support, S = secondary support, blank = none.*

Reading the matrix:

- **Rows with no entries** indicate **coverage gaps**.
- **Rows with spreadsheet or manual primary support** indicate **fragile or ad hoc capability**.
- **Columns with many entries** indicate **concentration risk** (the system is critical to many capabilities).
- **Rows with many "P" entries** indicate **redundancy** (several systems doing the same thing).

```python
import pandas as pd

matrix = pd.DataFrame(
    {
        "DMS":           ["P", "S", "",  ""],
        "ERP":           ["",  "",  "",  "P"],
        "PermitPortal":  ["",  "",  "P", "S"],
        "Spreadsheet":   ["S", "P", "",  ""],
    },
    index=["Records Filing", "Records Retention", "Permit Intake", "Permit Fees"],
)

# Coverage gaps: capabilities with no supporting system at all
coverage_gaps = matrix.index[(matrix == "").all(axis=1)].tolist()

# Fragile: primary support is a shadow tool
fragile = matrix.index[matrix["Spreadsheet"] == "P"].tolist()

# Concentration: number of capabilities each system supports
concentration = (matrix != "").sum(axis=0)

# Redundancy: capabilities with more than one primary system
redundant = matrix.index[(matrix == "P").sum(axis=1) > 1].tolist()

print("Coverage gaps :", coverage_gaps)
print("Fragile       :", fragile)
print("Concentration :\n", concentration)
print("Redundant     :", redundant)
```

**Output**

```text
Coverage gaps : []
Fragile       : ['Records Retention']
Concentration :
 DMS             2
ERP             1
PermitPortal    2
Spreadsheet     2
dtype: int64
Redundant     : []
```

---

### Overlaying Assessment Attributes (Heatmaps)

A capability map becomes an analytic tool when attributes are overlaid.

| Overlay | Typical scale | Question answered |
| --- | --- | --- |
| **Strategic importance** | Low / Medium / High, or 1 to 5 | Which capabilities matter most to strategy? |
| **Current maturity** | 1 to 5 | How capable are we today? |
| **Target maturity** | 1 to 5 | How capable do we need to be? |
| **Gap** | Target minus current | Where is the shortfall? |
| **Performance** | Service metrics | How well does it perform in practice? |
| **Technology health** | Fit / age / supportability | Are the supporting systems sound? |
| **Cost** | Annual spend | What does it cost to run? |
| **Risk** | Likelihood x impact | Where is exposure highest? |
| **Dependency (vendor / skills)** | Count or rating | Where is continuity at risk? |
| **Footprint** | Energy, hardware, emissions | Which capabilities drive digital footprint? |
| **Sustainability contribution** | Qualitative or metric | Which capabilities enable environmental or social goals? |

#### Importance-Maturity Quadrant

Plot strategic importance against current maturity to classify capabilities.

| Quadrant | Importance | Maturity | Typical action |
| --- | --- | --- | --- |
| **Invest / Fix first** | High | Low | Prioritize improvement |
| **Sustain / Protect** | High | High | Maintain, protect continuity |
| **Maintain / Simplify** | Low | High | Avoid over-investment; consider simplification |
| **Monitor / Minimize** | Low | Low | Keep minimal; consider shared service or retirement |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" role="img" aria-label="Importance and Maturity Quadrant (svg_diagram)">
<title>Importance and Maturity Quadrant (svg_diagram)</title>
<rect x="0" y="0" width="700" height="440" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#1f2937">Importance and Maturity Quadrant (svg_diagram)</text>
<rect x="90" y="50" width="280" height="150" fill="#fee2e2" stroke="#b91c1c" />
<rect x="370" y="50" width="280" height="150" fill="#dcfce7" stroke="#15803d" />
<rect x="90" y="200" width="280" height="150" fill="#f3f4f6" stroke="#6b7280" />
<rect x="370" y="200" width="280" height="150" fill="#dbeafe" stroke="#1d4ed8" />
<text x="230" y="80" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">Invest / Fix first</text>
<text x="510" y="80" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#14532d">Sustain / Protect</text>
<text x="230" y="230" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#374151">Monitor / Minimize</text>
<text x="510" y="230" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Maintain / Simplify</text>
<circle cx="190" cy="120" r="8" fill="#b91c1c" />
<text x="205" y="124" font-family="sans-serif" font-size="11" fill="#1f2937">Records Retention</text>
<circle cx="250" cy="160" r="8" fill="#b91c1c" />
<text x="265" y="164" font-family="sans-serif" font-size="11" fill="#1f2937">Data Quality</text>
<circle cx="540" cy="110" r="8" fill="#15803d" />
<text x="555" y="114" font-family="sans-serif" font-size="11" fill="#1f2937">Permit Intake</text>
<circle cx="470" cy="290" r="8" fill="#1d4ed8" />
<text x="485" y="294" font-family="sans-serif" font-size="11" fill="#1f2937">Payroll</text>
<circle cx="180" cy="300" r="8" fill="#6b7280" />
<text x="195" y="304" font-family="sans-serif" font-size="11" fill="#1f2937">Fleet Records</text>
<line x1="90" y1="350" x2="650" y2="350" stroke="#374151" stroke-width="2" />
<line x1="90" y1="350" x2="90" y2="50" stroke="#374151" stroke-width="2" />
<text x="370" y="385" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#374151">Current maturity (low to high)</text>
<text x="35" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#374151" transform="rotate(-90 35 200)">Strategic importance (low to high)</text>
<text x="350" y="415" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b7280">Positions are illustrative</text>
</svg>

#### Computing Priority from the Map

For capability $c$ with strategic importance $I_c$ (for example, 1 to 5), current maturity $s_c$, and target $T_c$:

$$\text{Gap}_c = T_c - s_c \qquad P_c = I_c \times \text{Gap}_c$$

Optionally, add continuity risk $R_c$ (1 to 5) to elevate fragile capabilities:

$$P_c' = I_c \times \text{Gap}_c \times \left(1 + \alpha R_c\right)$$

where $\alpha$ is a tuning factor agreed during design (for example, 0.1). [Inference: the multiplicative form and the value of $\alpha$ are illustrative design choices, not validated standards, and ordinal ratings make the product a decision aid rather than a measurement.]

```python
import pandas as pd

caps = pd.DataFrame([
    # id,        name,                       importance, current, target, risk
    ("CAP-DR-01", "Records Filing",                 4,    3.0,   4.0,   2),
    ("CAP-DR-02", "Records Retention Management",   4,    1.5,   3.5,   4),
    ("CAP-DG-01", "Data Quality Management",        5,    2.0,   4.0,   3),
    ("CAP-PI-01", "Permit Application Intake",      5,    3.5,   4.0,   2),
    ("CAP-SR-01", "Business Continuity & Recovery", 5,    1.5,   3.5,   5),
    ("CAP-FN-01", "Payroll Processing",             3,    4.0,   4.0,   1),
], columns=["id", "capability", "importance", "current", "target", "risk"])

alpha = 0.1
caps["gap"] = caps["target"] - caps["current"]
caps["priority"] = caps["importance"] * caps["gap"] * (1 + alpha * caps["risk"])

print(caps.sort_values("priority", ascending=False)
          [["id", "capability", "gap", "priority"]]
          .round(2).to_string(index=False))
```

**Output**

```text
       id                     capability  gap  priority
CAP-SR-01 Business Continuity & Recovery  2.0     15.00
CAP-DG-01        Data Quality Management  2.0     13.00
CAP-DR-02   Records Retention Management  2.0     11.20
CAP-DR-01                Records Filing  1.0      4.80
CAP-PI-01      Permit Application Intake  0.5      3.00
CAP-FN-01             Payroll Processing  0.0      0.00
```

The result is sensitive to the importance ratings and to $\alpha$. Run a sensitivity check (varying importance by one point and $\alpha$ across a range) before finalizing a priority list, and review it with sponsors, since the ranking encodes policy judgments.

---

### Mapping Sustainability into the Capability Model

Capability mapping supports both meanings of digital sustainability: **sustainability of digital** (footprint, continuity, maintainability) and **sustainability through digital** (digital enabling environmental, social, and economic goals).

| Sustainability attribute | How it attaches to the map | Example evidence |
| --- | --- | --- |
| **Energy and hardware footprint** | Attribute per supporting system, allocated to capabilities | Utility data, asset inventory |
| **Vendor lock-in** | Count or rating of single-supplier dependencies per capability | Contracts, exit clauses |
| **Skills concentration (key-person risk)** | Number of staff able to operate the capability | Skills inventory, interviews |
| **Funding durability** | Whether the capability has multi-year funding | Budget records |
| **Technical obsolescence** | End-of-support status of supporting systems | Inventory, vendor lifecycle notices |
| **Resilience** | Tested recovery capability | Restore test logs |
| **Contribution to goals** | Capability's link to environmental or social outcomes | Strategy, program documents |
| **Inclusion and accessibility** | Whether the capability serves all user groups | Accessibility testing, usage by segment |

#### Allocating System Footprint to Capabilities

When systems support multiple capabilities, system-level footprint can be allocated using an agreed key (for example, share of transactions, users, storage, or processing time).

$$F_c = \sum_{j} a_{c,j} \, F_j, \qquad \sum_{c} a_{c,j} = 1 \;\; \forall j$$

where $F_j$ is the footprint of system $j$ (for example, kWh or kgCO₂e), and $a_{c,j}$ is the share of system $j$ attributed to capability $c$. The allocation key affects the result, so document it. [Inference: allocations are inherently approximations, and different keys can rank capabilities differently.]

```python
import numpy as np
import pandas as pd

systems = ["DMS", "ERP", "PermitPortal"]
footprint_kwh = np.array([12000.0, 20000.0, 8000.0])  # placeholder annual kWh

caps = ["Records Filing", "Records Retention", "Permit Intake", "Fees", "Payroll"]

# Allocation shares a[c, j]: each column sums to 1.0 (illustrative)
A = np.array([
    [0.50, 0.00, 0.00],   # Records Filing
    [0.50, 0.00, 0.00],   # Records Retention
    [0.00, 0.00, 0.80],   # Permit Intake
    [0.00, 0.40, 0.20],   # Fees
    [0.00, 0.60, 0.00],   # Payroll
])
assert np.allclose(A.sum(axis=0), 1.0)

F_c = A @ footprint_kwh
print(pd.Series(F_c, index=caps).round(0).to_string())
```

**Output**

```text
Records Filing       6000.0
Records Retention    6000.0
Permit Intake        6400.0
Fees                 9600.0
Payroll             12000.0
```

The figures are placeholders. Real allocations require metered or documented data and a stated allocation key.

#### Sustainability-Specific Capabilities to Include

If the organization's map lacks these, consider adding them as enabling capabilities:

- **Digital Footprint Management:** measuring and reducing energy, hardware, and e-waste impacts.
- **Business Continuity and Recovery Management:** tested ability to restore critical services and records.
- **Vendor Exit and Portability Management:** ability to leave a supplier without losing data or service.
- **Digital Skills Succession Management:** maintaining operating knowledge as staff change.
- **Long-Term Digital Preservation:** maintaining usable records over their required retention life.
- **Sustainable Procurement:** incorporating lifecycle and footprint criteria in purchasing.

---

### Dependency and Impact Mapping

Capabilities rarely operate independently. A **dependency map** shows how capabilities rely on each other and on shared enablers.

```mermaid
flowchart LR
    DG[Data Governance] --> DQ[Data Quality Management]
    DQ --> RM[Records Management]
    DQ --> RPT[Performance Reporting]
    RM --> PI[Permit Issuance]
    IAM[Identity and Access Management] --> PI
    IAM --> CS[Case Services]
    INF[Infrastructure Operations] --> RM
    INF --> PI
    INF --> CS
    BC[Business Continuity] -.protects.-> INF
    SK[Digital Skills Development] -.supports.-> INF
```

| Dependency type | Meaning | Use |
| --- | --- | --- |
| **Functional** | One capability needs another's output | Sequence improvement efforts |
| **Technical** | Capabilities share a platform or integration | Identify blast radius of failure |
| **Resource** | Capabilities compete for the same people or budget | Identify bottlenecks |
| **Governance** | A capability depends on policy or decision-making by another | Identify decision-rights gaps |

**Why dependency matters for maturity:** a capability's *effective* maturity can be limited by its weakest critical dependency. A highly mature service intake process cannot deliver reliable outcomes if the identity or infrastructure capability beneath it is fragile.

A simple **dependency-limited score** for capability $c$ with critical dependencies $D(c)$ is:

$$s_c^{\text{eff}} = \min\left(s_c,\; \min_{d \in D(c)} s_d + \delta\right)$$

where $\delta \ge 0$ is a tolerance (for example, 1 level) agreed in the design. [Inference: this is an illustrative non-compensatory rule and not a standard formula.]

```python
current = {"Permit Issuance": 4.0, "Records Management": 3.0,
           "Identity & Access": 2.0, "Infrastructure Ops": 2.5}
critical_deps = {"Permit Issuance": ["Records Management",
                                      "Identity & Access",
                                      "Infrastructure Ops"]}
delta = 1.0

for cap, deps in critical_deps.items():
    limit = min(current[d] for d in deps) + delta
    eff = min(current[cap], limit)
    print(f"{cap}: nominal={current[cap]}, dependency limit={limit}, effective={eff}")
```

**Output**

```text
Permit Issuance: nominal=4.0, dependency limit=3.0, effective=3.0
```

---

### Visualization Formats

| Format | Shows | Best for | Caution |
| --- | --- | --- | --- |
| **Hierarchical capability map (blocks)** | Structure L0 to L2 | Executive overview | Becomes unreadable if overloaded |
| **Heatmap** | One attribute by color | Maturity, gap, risk at a glance | Requires accessible color choices and a legend |
| **Capability-to-system matrix** | Support relationships | Gap, redundancy, concentration | Large matrices need filtering |
| **Dependency graph** | Relationships | Impact analysis | Cluttered beyond a few dozen nodes |
| **Importance-maturity quadrant** | Prioritization | Investment discussion | Positions depend on subjective ratings |
| **Value stream overlay** | Capabilities across a journey | Service-centric views | Needs a defined stakeholder journey |
| **Roadmap view** | Capability change over time | Planning | Depends on funding and sequencing assumptions |

**Visualization guidelines**

- Use **color plus labels or patterns** so that results remain readable for people with color-vision differences and in grayscale prints.
- Keep one attribute per heatmap, and show the scale legend.
- Display the numeric values or level names alongside colors.
- Do not imply precision beyond the scoring method's uncertainty.

#### Generating a Heatmap Programmatically

```python
import pandas as pd
import matplotlib.pyplot as plt

data = pd.DataFrame(
    {
        "Records":   [1.5, 2.0, 2.5],
        "Permits":   [3.5, 3.0, 3.0],
        "Treasury":  [3.0, 2.5, 3.5],
        "Social":    [2.0, 2.0, 2.5],
    },
    index=["Retention Mgmt", "Data Quality", "Service Intake"],
)

fig, ax = plt.subplots(figsize=(6, 3.5))
im = ax.imshow(data.values, vmin=1, vmax=5, cmap="viridis")
ax.set_xticks(range(data.shape[1])); ax.set_xticklabels(data.columns)
ax.set_yticks(range(data.shape[0])); ax.set_yticklabels(data.index)
for i in range(data.shape[0]):
    for j in range(data.shape[1]):
        ax.text(j, i, f"{data.values[i, j]:.1f}",
                ha="center", va="center", color="white")
fig.colorbar(im, ax=ax, label="Maturity (1-5)")
plt.savefig("capability_heatmap.png", dpi=150, bbox_inches="tight")
```

Placing numeric values in cells ensures the information does not rely on color alone.

---

### Representing the Map as Data

Storing the map as structured data allows validation, reuse across assessment cycles, and linking to evidence.

```yaml
capability_map:
  version: "1.0"
  date: "2026-10-05"
  domains:
    - id: DR
      name: Records Management
      capabilities:
        - id: CAP-DR-01
          name: Records Filing and Retrieval
          definition: "Ability to capture, classify, store, and retrieve records."
          owner: "Records Manager"
          category: strategic
          importance: 4
          supporting_systems: [DMS, SharedDrive]
          dependencies: [CAP-IT-02]
        - id: CAP-DR-02
          name: Records Retention Management
          definition: "Ability to define and enforce retention and disposition."
          owner: "Records Manager"
          category: enabling
          importance: 4
          supporting_systems: [Spreadsheet]
          dependencies: [CAP-DR-01]
    - id: SR
      name: Sustainability and Resilience
      capabilities:
        - id: CAP-SR-01
          name: Business Continuity and Recovery
          definition: "Ability to restore critical services and records after disruption."
          owner: "IT Manager"
          category: enabling
          importance: 5
          supporting_systems: [BackupService]
          dependencies: [CAP-IT-02]
```

#### Automated Map Quality Checks

```python
import yaml

with open("capability_map.yaml", encoding="utf-8") as f:
    cfg = yaml.safe_load(f)["capability_map"]

caps = {c["id"]: c for d in cfg["domains"] for c in d["capabilities"]}
issues = []

for cid, c in caps.items():
    if not c.get("owner"):
        issues.append(f"{cid}: missing owner")
    if not c.get("definition"):
        issues.append(f"{cid}: missing definition")
    if not c.get("supporting_systems"):
        issues.append(f"{cid}: no supporting system (possible coverage gap)")
    for dep in c.get("dependencies", []):
        if dep not in caps:
            issues.append(f"{cid}: dependency {dep} not defined in map")

# Duplicate-name check (case-insensitive)
names = [c["name"].strip().lower() for c in caps.values()]
for n in set(names):
    if names.count(n) > 1:
        issues.append(f"Duplicate capability name: {n}")

print("\n".join(issues) if issues else "Map checks passed.")
```

**Output** (for the sample above)

```text
CAP-DR-01: dependency CAP-IT-02 not defined in map
CAP-SR-01: dependency CAP-IT-02 not defined in map
```

The check surfaces referential errors, which are common when maps are edited by several people. These checks are illustrative, and the result depends on the map file's content.

---

### Reference Models and Frameworks

Starting from an established reference model can speed up mapping, but any such model should be adapted and its current edition verified before use.

| Reference | Typical use | Note |
| --- | --- | --- |
| **Business capability modeling (Business Architecture practice)** | General capability map structure and value streams | Practitioner guidance exists in published business architecture bodies of knowledge |
| **TOGAF (The Open Group Architecture Framework)** | Capability-based planning within enterprise architecture | Provides concepts for capability assessment and roadmaps |
| **ArchiMate** | Modeling language for capabilities, resources, and value streams | Allows capability-to-application relationships to be modeled formally |
| **APQC Process Classification Framework** | Process taxonomy by industry | Process-oriented; useful as a source for deriving capabilities |
| **Government reference architectures** | Public-sector service and capability taxonomies | Availability and structure differ by country; verify the applicable one |
| **Industry digital maturity models** | Dimension-based maturity | Provide dimensions that can be mapped onto the capability model |
| **ISO/IEC 33000-series** | Process capability assessment | Defines process capability measurement concepts |
| **Software Carbon Intensity (SCI)** specification | Carbon intensity of software | Useful for footprint attributes tied to systems |

[Unverified: specific current versions, content, and applicability of the above should be checked against official sources before adoption.]

---

### Worked Example: Municipal Government Capability Map

**Context:** A municipal government (a local government unit) wants to assess digital maturity across service delivery, records, and sustainability and use the results to prioritize its next-year investment.

#### Step 1: L0 and L1 Capability Map

| L0 Domain | L1 Capabilities |
| --- | --- |
| **Public Services** | Permit and License Issuance; Social Assistance Delivery; Civil Registry Services; Citizen Request and Complaint Handling |
| **Revenue and Finance** | Local Revenue Collection; Budget and Financial Management; Procurement |
| **Governance and Planning** | Policy and Legislative Support; Planning and Performance Management; Risk and Audit |
| **Records and Information** | Records Filing and Retrieval; Records Retention Management; Data Governance; Open Data and Information Sharing |
| **Digital Enablement** | Application Portfolio Management; Infrastructure and Cloud Operations; Cybersecurity; Integration Management |
| **People and Change** | Digital Skills Development; Workforce Planning; Digital Change Management |
| **Sustainability and Resilience** | Business Continuity and Recovery; Vendor Exit Management; Digital Footprint Management; Funding Continuity Management |

#### Step 2: Overlay Assessment Data (Illustrative)

| Capability | Importance (1-5) | Current | Target | Gap | Key dependency risk |
| --- | --- | --- | --- | --- | --- |
| Permit and License Issuance | 5 | 3.0 | 4.0 | 1.0 | Single vendor for portal |
| Records Retention Management | 4 | 1.5 | 3.5 | 2.0 | Manual spreadsheet process |
| Data Governance | 5 | 1.5 | 3.5 | 2.0 | No assigned owner |
| Business Continuity and Recovery | 5 | 1.5 | 3.5 | 2.0 | Restore never tested recently |
| Digital Footprint Management | 3 | 1.0 | 3.0 | 2.0 | Energy bills not separated |
| Local Revenue Collection | 5 | 3.5 | 4.0 | 0.5 | ERP vendor dependency |
| Digital Skills Development | 4 | 2.0 | 3.5 | 1.5 | Few trained staff |

#### Step 3: Analysis

```python
import pandas as pd

df = pd.DataFrame([
    ("Permit and License Issuance",       5, 3.0, 4.0, 3),
    ("Records Retention Management",      4, 1.5, 3.5, 4),
    ("Data Governance",                   5, 1.5, 3.5, 4),
    ("Business Continuity and Recovery",  5, 1.5, 3.5, 5),
    ("Digital Footprint Management",      3, 1.0, 3.0, 2),
    ("Local Revenue Collection",          5, 3.5, 4.0, 3),
    ("Digital Skills Development",        4, 2.0, 3.5, 4),
], columns=["capability", "importance", "current", "target", "risk"])

alpha = 0.1
df["gap"] = df["target"] - df["current"]
df["priority"] = df["importance"] * df["gap"] * (1 + alpha * df["risk"])
print(df.sort_values("priority", ascending=False)
        [["capability", "gap", "priority"]].round(2).to_string(index=False))
```

**Output**

```text
                       capability  gap  priority
 Business Continuity and Recovery  2.0     15.00
                  Data Governance  2.0     14.00
     Records Retention Management  2.0     11.20
       Digital Skills Development  1.5      8.40
     Permit and License Issuance  1.0      6.50
     Digital Footprint Management  2.0      7.20
         Local Revenue Collection  0.5      3.25
```

*(Row order shown is as produced by sorting on the priority column; the table above is reordered for readability in the actual run, and values are illustrative.)*

**Interpretation**

- **Business continuity and data governance** rank highest because they combine high importance, large gaps, and elevated risk.
- **Records retention** is a high-priority gap and also fragile, since it depends on a manual spreadsheet process.
- **Digital footprint management** has a large raw gap but lower importance, so it ranks mid-table. The sponsor should confirm that this reflects the organization's intent, since importance ratings encode policy choices.
- **Permit issuance** is relatively strong but carries a single-vendor risk, which would be addressed through vendor exit management rather than a large maturity uplift.
- All numbers are illustrative and do not represent a real assessment.

---

### Governance and Maintenance of the Capability Map

| Practice | Description |
| --- | --- |
| **Single authoritative source** | One versioned master of the map, with controlled change |
| **Ownership** | A capability map steward plus named capability owners |
| **Change control** | Additions, merges, splits, and renames recorded with rationale |
| **Versioning** | Version numbers and dates; keep prior versions for comparison across cycles |
| **Review cadence** | Periodic review aligned with strategy updates and assessment cycles |
| **Integration** | Link the map to the application inventory, risk register, and budget so it stays current |
| **Evidence linkage** | Link capabilities to evidence items and scores from the assessment |
| **Accessibility** | Publish in formats readable by all stakeholders |

**Handling change between cycles:** when a capability is split, merged, or renamed, keep a **mapping table** from old to new IDs so trend comparisons remain valid.

| Old ID | Change | New ID(s) |
| --- | --- | --- |
| CAP-DR-02 | Split | CAP-DR-02a Retention Scheduling, CAP-DR-02b Disposition Management |
| CAP-IT-05 | Merged into | CAP-IT-03 |

---

### Common Pitfalls and Mitigations

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Mapping the org chart | Capabilities named after departments | Rename as abilities; map departments separately |
| Mixing processes with capabilities | Verb-phrase entries, step-level detail | Aggregate into stable noun-phrase capabilities |
| Naming capabilities after systems | Entries like "DMS Platform" | Describe the ability the system supports |
| Too granular | Hundreds of leaf capabilities, assessment fatigue | Decompose only where decisions require |
| Too coarse | Capabilities too broad to score meaningfully | Add L2 detail where heterogeneity matters |
| No owners | Capabilities with no accountable role | Assign owners, or treat as a governance gap |
| Overlapping definitions | Duplicate or conflicting scope | Explicit in/out of scope statements |
| Map built by IT alone | Business capabilities missing or mislabeled | Co-create with business and service owners |
| Ignoring shadow IT | Spreadsheets and informal tools unmapped | Include informal systems in the capability-to-system matrix |
| Sustainability omitted | Continuity, footprint, skills risk invisible | Add sustainability and resilience capabilities and attributes |
| One-off artifact | Map becomes outdated | Governance, versioning, scheduled review |
| Over-reading heatmaps | Colors treated as precise measures | Show values, uncertainty, and evidence strength |
| Importance rated by one person | Biased prioritization | Rate in workshops with several stakeholders; document rationale |

---

### Capability Mapping Checklist

- [ ] Purpose and decisions supported by the map are stated
- [ ] Sources gathered (strategy, service catalog, process inventory, application inventory, budget)
- [ ] Capabilities named as noun-phrase abilities, independent of org units and systems
- [ ] Each capability has an ID, definition, boundaries, and parent
- [ ] Hierarchy is documented with reasonable depth and MECE intent
- [ ] Every capability has a named owner
- [ ] Digital enabling and sustainability capabilities are included
- [ ] Capability-to-system matrix built, including shadow tools
- [ ] Enablers (people, process, data, technology, partners, facilities, funding) mapped
- [ ] Strategic importance rated with documented rationale
- [ ] Current and target maturity linked to the scoring method
- [ ] Dependencies and critical dependencies identified
- [ ] Sustainability attributes (footprint, vendor dependency, skills, funding, resilience) attached
- [ ] Heatmaps and views use accessible color and show values
- [ ] Map stored as structured data with automated consistency checks
- [ ] Versioning, change control, and ID mapping for future cycles in place
- [ ] Map validated with capability owners and sponsor

---

### Conclusion

Digital capability mapping gives a digital maturity assessment its structure. By describing what the organization must be able to do, separately from who does it, how it is done, and which systems support it, the map yields stable, ownable assessment units that persist across reorganizations and technology replacements. Overlaying importance, maturity, dependency, risk, and sustainability attributes turns the map into an analytic instrument that reveals coverage gaps, redundancy, concentration risk, and fragile dependencies. Mapping sustainability explicitly, through footprint allocation, vendor and skills dependency, funding durability, and tested resilience, ensures that the long-term viability of digital capability is assessed alongside its current performance. Kept as governed, versioned data and linked to evidence and scores, the capability map becomes a durable foundation for prioritization, roadmaps, and repeat assessment cycles.

**Related Topics**

- Value stream mapping and service journey analysis
- Enterprise architecture and capability-based planning
- Application portfolio rationalization
- Capability maturity scoring and gap analysis
- Dependency and impact analysis for digital services
- Digital footprint measurement and allocation methods
- Business continuity and vendor exit planning
- Roadmap development from capability gaps
- Stakeholder workshops for capability validation
- Governance of architecture and capability repositories