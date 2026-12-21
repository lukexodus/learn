## Enterprise Architecture Frameworks (TOGAF, ArchiMate, Zachman)


### Overview

**Enterprise Architecture (EA)** is a discipline for describing, analyzing, and guiding the structure and evolution of an organization's business, information, application, and technology landscape so that change is aligned with strategy. An **enterprise architecture framework** provides the structure for doing this: a vocabulary, a classification of artifacts, a process for producing and governing architecture, and often a modeling notation.

The three frameworks covered here are frequently mentioned together, but they solve different problems and are best understood as **complementary**, not competing:

| Framework | Primary nature | Core question answered | Steward |
| --- | --- | --- | --- |
| **TOGAF** (The Open Group Architecture Framework) | Process-oriented method and content framework | *How do we develop, govern, and evolve an architecture?* | The Open Group |
| **ArchiMate** | Modeling language and notation | *How do we model and visualize the architecture consistently?* | The Open Group (open standard) |
| **Zachman Framework** | Classification schema (an ontology) | *What kinds of descriptions of the enterprise exist, and are they complete?* | Zachman International |

A common analogy: **Zachman** is the *filing cabinet taxonomy*, **TOGAF** is the *method for producing and governing the contents*, and **ArchiMate** is the *drawing language* used on the artifacts.

Other frameworks are often considered alongside these, including FEAF (US Federal Enterprise Architecture Framework), DoDAF and MODAF/UAF (defense and systems-of-systems), Gartner's EA method, SAFe's architectural runway concepts, and IT4IT (value-stream reference architecture for IT management).

In the context of digital maturity and sustainability, enterprise architecture supplies the **shared blueprint** that connects strategy, processes, data, applications, and infrastructure. It enables portfolio rationalization, impact analysis, technical-debt visibility, and traceable accounting of energy, emissions, and data flows across the landscape.

**Key Points**

- A framework is a **starting point to be tailored**, not a standard to be followed mechanically. Over-documentation is the most common failure mode.
- Frameworks differ in *scope*: Zachman classifies, TOGAF prescribes a process, ArchiMate provides notation. Choosing one does not exclude the others.
- Architecture value is realized through **decisions and governance**, not through the diagrams themselves.

---

### Core Concepts

| Concept | Definition |
| --- | --- |
| **Architecture** | The fundamental structure of a system or enterprise, its components, their relationships, and the principles guiding design and evolution (aligned with ISO/IEC/IEEE 42010) |
| **Stakeholder** | A person or group with concerns about the architecture |
| **Concern** | An interest in the architecture (cost, security, performance, sustainability, compliance) |
| **View / Viewpoint** | A view is a representation addressing specific concerns; a viewpoint defines the conventions for constructing it |
| **Baseline / Target architecture** | Current-state and desired future-state descriptions |
| **Gap analysis** | Comparison of baseline and target to identify what must change |
| **Building block** | A reusable, packaged capability (architecture or solution building block) |
| **Principle** | A durable rule guiding decisions (for example, "data is a shared asset") |
| **Capability** | What the organization can do (independent of how), used for planning and investment |
| **Roadmap / Transition architecture** | Intermediate states between baseline and target |

ISO/IEC/IEEE 42010 (architecture description) underpins the stakeholder-concern-viewpoint-view model that all three frameworks, in different ways, express.

---

### TOGAF

#### Structure of the Standard

TOGAF is organized as a set of modular components. Exact document packaging and numbering differ between versions (the 9.x series and the TOGAF Standard, 10th Edition), so versions should be verified against current Open Group publications.

| Component | Purpose |
| --- | --- |
| **Architecture Development Method (ADM)** | Iterative, step-by-step process for developing enterprise architecture |
| **ADM Guidelines and Techniques** | Guidance on iteration, security, agile, digital, and other adaptations |
| **Architecture Content Framework** | Defines deliverables, artifacts, and building blocks |
| **Enterprise Continuum and Tools** | Classification of architecture and solution assets, from generic to specific |
| **Architecture Repository** | Storage for metamodel, landscape, standards, reference library, governance log |
| **Reference Models** | For example, the Technical Reference Model and Integrated Information Infrastructure Reference Model |
| **Architecture Capability Framework** | Organization, roles, processes, and skills needed to run an EA practice |

#### The Architecture Development Method (ADM)

The ADM is a cycle of phases centered on **Requirements Management**.

| Phase | Name | Purpose |
| --- | --- | --- |
| Preliminary | Preliminary | Establish the EA capability, principles, governance, tailoring |
| A | Architecture Vision | Define scope, stakeholders, vision, and value; obtain approval |
| B | Business Architecture | Develop business capabilities, processes, organization, value streams |
| C | Information Systems Architectures | Develop Data Architecture and Application Architecture |
| D | Technology Architecture | Develop the technology and infrastructure platforms |
| E | Opportunities and Solutions | Identify delivery vehicles, projects, and work packages |
| F | Migration Planning | Prioritize and sequence implementation; produce roadmap |
| G | Implementation Governance | Provide architectural oversight of implementation |
| H | Architecture Change Management | Monitor change and manage architecture evolution |
| Requirements Management | Central | Continuously manage requirements across all phases |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" width="780" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">TOGAF ADM Cycle (svg_diagram)</text>
<rect x="300" y="50" width="180" height="40" rx="8" fill="#e8f1fb" stroke="#2f6db5" />
<text x="390" y="75" text-anchor="middle">Preliminary</text>
<rect x="300" y="105" width="180" height="40" rx="8" fill="#e8f1fb" stroke="#2f6db5" />
<text x="390" y="130" text-anchor="middle">A. Architecture Vision</text>
<rect x="560" y="160" width="190" height="40" rx="8" fill="#eaf6ea" stroke="#3a8f3a" />
<text x="655" y="185" text-anchor="middle">B. Business Architecture</text>
<rect x="560" y="225" width="190" height="40" rx="8" fill="#eaf6ea" stroke="#3a8f3a" />
<text x="655" y="250" text-anchor="middle">C. Information Systems</text>
<rect x="560" y="290" width="190" height="40" rx="8" fill="#eaf6ea" stroke="#3a8f3a" />
<text x="655" y="315" text-anchor="middle">D. Technology Architecture</text>
<rect x="300" y="345" width="180" height="40" rx="8" fill="#fff5e1" stroke="#c98a12" />
<text x="390" y="370" text-anchor="middle">E. Opportunities and Solutions</text>
<rect x="30" y="290" width="190" height="40" rx="8" fill="#fff5e1" stroke="#c98a12" />
<text x="125" y="315" text-anchor="middle">F. Migration Planning</text>
<rect x="30" y="225" width="190" height="40" rx="8" fill="#f3eaf8" stroke="#7a3fa0" />
<text x="125" y="250" text-anchor="middle">G. Implementation Governance</text>
<rect x="30" y="160" width="190" height="40" rx="8" fill="#f3eaf8" stroke="#7a3fa0" />
<text x="125" y="185" text-anchor="middle">H. Architecture Change Mgmt</text>
<rect x="285" y="215" width="210" height="60" rx="30" fill="#f9e8ee" stroke="#b5365f" />
<text x="390" y="243" text-anchor="middle" font-weight="bold">Requirements</text>
<text x="390" y="261" text-anchor="middle" font-weight="bold">Management</text>
<text x="390" y="430" text-anchor="middle" font-size="12" fill="#555">Phases proceed A to H, then loop back to A as change is identified</text>
<text x="390" y="450" text-anchor="middle" font-size="12" fill="#555">Requirements Management interacts with every phase; the ADM is iterated and tailored</text>
</svg>

```mermaid
flowchart TD
    P[Preliminary: Principles, Governance, Tailoring] --> A[A. Architecture Vision]
    A --> B[B. Business Architecture]
    B --> C[C. Information Systems: Data and Application]
    C --> D[D. Technology Architecture]
    D --> E[E. Opportunities and Solutions]
    E --> F[F. Migration Planning]
    F --> G[G. Implementation Governance]
    G --> H[H. Architecture Change Management]
    H --> A
    R[Requirements Management] -.-> A
    R -.-> B
    R -.-> C
    R -.-> D
    R -.-> E
    R -.-> F
    R -.-> G
    R -.-> H
```

#### Key ADM Deliverables (Examples)

| Phase | Typical deliverables and artifacts |
| --- | --- |
| Preliminary | Architecture Principles, Architecture Governance Framework, tailored ADM |
| A | Statement of Architecture Work, Architecture Vision, Stakeholder Map, Value Chain Diagram, Solution Concept Diagram |
| B | Business Capability Map, Organization Map, Value Stream Map, Business Process Diagrams, Business Footprint Diagram |
| C (Data) | Conceptual and Logical Data Models, Data Entity/Business Function Matrix, Data Lifecycle Diagram, Data Security Diagram |
| C (Application) | Application Portfolio Catalog, Application/Function Matrix, Application Communication Diagram, Application Interaction Matrix |
| D | Technology Standards Catalog, Technology Portfolio, Environments and Locations Diagram, Network Computing Hardware Diagram |
| E, F | Architecture Roadmap, Implementation and Migration Strategy, Transition Architectures, Project Charters |
| G | Architecture Contracts, Compliance Assessments |
| H | Change Requests, Architecture Updates |

#### Tailoring and Agility

TOGAF explicitly expects tailoring: organizations skip, merge, or reorder phases and scale artifacts to the problem. Common adaptations:

- **Iteration cycles:** iterate across the whole ADM, within a phase, or across phases (for example, B-C-D together for a bounded domain).
- **Agile alignment:** treat the architecture as a "just enough, just in time" runway, align ADM iterations with product increments, and use architecture decision records in place of large documents.
- **Digital and cloud adaptation:** use capability-based planning, platform and API strategy, and reference architectures instead of exhaustive current-state documentation.
- **Security and sustainability overlays:** embed security, privacy, and environmental concerns as explicit principles, viewpoints, and compliance criteria.

#### Example: Architecture Principles (TOGAF Template Style)

```text
Principle:    Data is a shared, governed asset
Statement:    Enterprise data is managed once, owned by a named steward, and made
              available to authorized consumers through governed interfaces.
Rationale:    Duplication increases cost, inconsistency, storage energy use, and
              compliance risk.
Implications: - Each data domain has an accountable owner and a catalog entry.
              - New systems must reuse authoritative sources before creating copies.
              - Retention and deletion policies are enforced across stores.

Principle:    Resource efficiency is a design criterion
Statement:    Architecture decisions consider energy, material, and emissions
              effects alongside cost, performance, and risk.
Rationale:    Operational and embodied impacts of technology are measurable and
              influence regulatory and stakeholder outcomes.
Implications: - Solution proposals include an estimate of operational footprint.
              - Decommissioning of replaced systems is part of the migration plan.
```

---

### ArchiMate

#### Purpose and Positioning

**ArchiMate** is an open and independent modeling language for enterprise architecture, maintained by The Open Group. It provides a uniform set of concepts and relationships to describe and relate business, application, and technology layers, plus motivation, strategy, and implementation concepts, so that the same notation supports traceability from goals to infrastructure. It can be used standalone or alongside TOGAF (the two are intentionally aligned, and TOGAF content-framework concepts map to ArchiMate elements).

ArchiMate is not itself a method: it tells you *how to draw and relate* things, not *which steps to follow*.

#### Language Structure

| Layer / Domain | Focus | Example elements |
| --- | --- | --- |
| **Strategy** | Capabilities, resources, value streams, courses of action | Capability, Resource, Value Stream, Course of Action |
| **Business** | Business structure and behavior | Business Actor, Role, Process, Function, Service, Object, Event |
| **Application** | Software structure and behavior | Application Component, Interface, Service, Function, Data Object |
| **Technology** | Infrastructure | Node, Device, System Software, Technology Service, Artifact, Communication Network |
| **Physical** | Physical equipment and materials | Equipment, Facility, Distribution Network, Material |
| **Motivation** | Why the architecture exists | Stakeholder, Driver, Assessment, Goal, Outcome, Principle, Requirement, Constraint |
| **Implementation and Migration** | Change | Work Package, Deliverable, Implementation Event, Plateau, Gap |

Within each layer, elements follow an **aspect** pattern: *active structure* (who or what performs behavior), *behavior* (what is performed), and *passive structure* (what is acted upon).

#### Relationships

| Relationship | Meaning (informal) |
| --- | --- |
| **Composition / Aggregation** | Whole-part structure |
| **Assignment** | Active element performs behavior |
| **Realization** | An element implements or fulfills another |
| **Serving** | An element provides functionality to another |
| **Access** | Behavior reads or writes passive structure |
| **Influence** | An element affects the achievement of another (motivation) |
| **Triggering** | Temporal or causal ordering |
| **Flow** | Transfer of information, value, or material |
| **Specialization** | Generalization hierarchy |
| **Association** | Unspecified relationship |

A key analytical property is **derivation**: valid chains of relationships can be combined into implied relationships, which supports impact and dependency analysis across layers.

```mermaid
flowchart TB
    subgraph Motivation
        G[Goal: Reduce energy per order]
    end
    subgraph Business
        BP[Business Process: Fulfil Order]
        BS[Business Service: Order Fulfilment]
    end
    subgraph Application
        AC[Application Component: WMS]
        AS[Application Service: Pick Optimization]
    end
    subgraph Technology
        N[Node: Cloud Runtime]
        TS[Technology Service: Compute Hosting]
    end
    TS -->|serves| AC
    AC -->|realizes| AS
    AS -->|serves| BP
    BP -->|realizes| BS
    BS -->|influences| G
    N -->|realizes| TS
```

The diagram sketches ArchiMate-style layering (technology serves application, application serves business, and business outcomes relate to motivation). Mermaid is used here only as a schematic. It is not ArchiMate notation, and real models use dedicated tools.

#### Viewpoints

ArchiMate defines standard viewpoints that tailor the model to stakeholder concerns, for example Organization, Business Process Cooperation, Application Cooperation, Application Usage, Technology Usage, Layered, Capability Map, Value Stream, Outcome Realization, Migration, Implementation and Migration, Goal Realization, and Requirements Realization. The exact viewpoint catalog changes slightly between versions (3.1 and 3.2), so the current specification should be consulted.

#### Exchange and Tooling

The **ArchiMate Model Exchange File Format** (XML-based) lets models move between tools. Common tools include Archi (open source), Sparx Enterprise Architect, BiZZdesign, Orbus iServer, and platforms such as LeanIX and Ardoq (which use repository-oriented approaches rather than pure diagramming).

**Example: Minimal ArchiMate Model Exchange Fragment (Illustrative)**

```xml
<model xmlns="http://www.opengroup.org/xsd/archimate/3.0/"
       identifier="id-model-1">
  <name xml:lang="en">Order Fulfilment Landscape</name>
  <elements>
    <element identifier="id-bp-1" xsi:type="BusinessProcess">
      <name xml:lang="en">Fulfil Order</name>
    </element>
    <element identifier="id-ac-1" xsi:type="ApplicationComponent">
      <name xml:lang="en">Warehouse Management System</name>
    </element>
  </elements>
  <relationships>
    <relationship identifier="id-r-1" source="id-ac-1" target="id-bp-1"
                  xsi:type="Serving"/>
  </relationships>
</model>
```

The fragment is abbreviated: a valid file requires the full namespace and schema declarations and must be checked against the current exchange-format specification. Tool support for particular versions varies.

#### Example: Querying a Model Programmatically (Python)

```python
# Illustrative impact analysis over a simplified in-memory model
relationships = [
    ("Cloud Runtime",  "serves", "WMS"),
    ("WMS",            "serves", "Fulfil Order"),
    ("Fulfil Order",   "realizes", "Order Fulfilment Service"),
    ("ERP",            "serves", "Fulfil Order"),
]

def impacted(changed, rels):
    """Find everything transitively dependent on a changed element."""
    result, frontier = set(), {changed}
    while frontier:
        nxt = {t for s, rel, t in rels if s in frontier}
        frontier = nxt - result
        result |= nxt
    return result

print(sorted(impacted("Cloud Runtime", relationships)))
```

**Output**

```text
['Fulfil Order', 'Order Fulfilment Service', 'WMS']
```

The traversal shows the value of a connected model: decommissioning or changing the hosting platform reveals the dependent application, process, and service.

---

### Zachman Framework

#### Purpose and Positioning

The **Zachman Framework**, introduced by John Zachman in the late 1980s, is a **classification schema (ontology)** for organizing the descriptive representations of an enterprise. It is *not* a method, and it does not prescribe a process, tool, or notation. Its premise, borrowed from architecture and manufacturing, is that complex objects are described from multiple perspectives (the viewpoints of different stakeholders) and for multiple aspects (the fundamental questions), and that each combination requires its own distinct representation.

#### The Matrix

The framework is a 6 x 6 matrix. The **rows** are perspectives (audience-based transformations of the same enterprise) and the **columns** are the interrogatives.

| Row | Perspective | Audience |
| --- | --- | --- |
| 1 | Scope (Contextual) | Planner, executive |
| 2 | Business Model (Conceptual) | Business owner |
| 3 | System Model (Logical) | Architect, designer |
| 4 | Technology Model (Physical) | Engineer, builder |
| 5 | Detailed Representation (Out-of-context) | Subcontractor |
| 6 | Functioning Enterprise | The operating enterprise itself |

| Column | Interrogative | Concerns |
| --- | --- | --- |
| 1 | What | Inventory: things and data |
| 2 | How | Process: functions and transformations |
| 3 | Where | Distribution: locations and networks |
| 4 | Who | Responsibility: people and organizations |
| 5 | When | Timing: events and cycles |
| 6 | Why | Motivation: goals and rules |

#### Example Cell Contents

| Perspective | What (Data) | How (Function) | Where (Network) | Who (People) | When (Time) | Why (Motivation) |
| --- | --- | --- | --- | --- | --- | --- |
| Scope | List of things important to the business | List of processes | List of locations | List of organizations | List of events | List of business goals |
| Business Model | Semantic model | Business process model | Logistics network | Workflow model | Master schedule | Business plan |
| System Model | Logical data model | Application architecture | Distributed system architecture | Human interface architecture | Processing structure | Business rule model |
| Technology Model | Physical data model | System design | Technology architecture | Presentation architecture | Control structure | Rule design |
| Detailed Representation | Data definitions | Program code | Network configuration | Security architecture | Timing definitions | Rule specifications |

The cell vocabulary varies between published versions of the framework, so the above is representative.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="390" y="22" text-anchor="middle" font-size="16" font-weight="bold">Zachman Framework Grid (svg_diagram)</text>
<g fill="#e8f1fb" stroke="#2f6db5">
<rect x="130" y="40" width="100" height="30" /><rect x="230" y="40" width="100" height="30" />
<rect x="330" y="40" width="100" height="30" /><rect x="430" y="40" width="100" height="30" />
<rect x="530" y="40" width="100" height="30" /><rect x="630" y="40" width="100" height="30" />
</g>
<g text-anchor="middle" font-weight="bold">
<text x="180" y="60">What</text><text x="280" y="60">How</text><text x="380" y="60">Where</text>
<text x="480" y="60">Who</text><text x="580" y="60">When</text><text x="680" y="60">Why</text>
</g>
<g fill="#fff5e1" stroke="#c98a12">
<rect x="30" y="70" width="100" height="40" /><rect x="30" y="110" width="100" height="40" />
<rect x="30" y="150" width="100" height="40" /><rect x="30" y="190" width="100" height="40" />
<rect x="30" y="230" width="100" height="40" /><rect x="30" y="270" width="100" height="40" />
</g>
<g text-anchor="middle" font-weight="bold">
<text x="80" y="95">Scope</text><text x="80" y="135">Business</text><text x="80" y="175">System</text>
<text x="80" y="215">Technology</text><text x="80" y="255">Detailed</text><text x="80" y="295">Operating</text>
</g>
<g fill="#ffffff" stroke="#999">
<rect x="130" y="70" width="600" height="240" />
</g>
<g stroke="#ccc">
<line x1="230" y1="70" x2="230" y2="310" /><line x1="330" y1="70" x2="330" y2="310" />
<line x1="430" y1="70" x2="430" y2="310" /><line x1="530" y1="70" x2="530" y2="310" />
<line x1="630" y1="70" x2="630" y2="310" />
<line x1="130" y1="110" x2="730" y2="110" /><line x1="130" y1="150" x2="730" y2="150" />
<line x1="130" y1="190" x2="730" y2="190" /><line x1="130" y1="230" x2="730" y2="230" />
<line x1="130" y1="270" x2="730" y2="270" />
</g>
<text x="430" y="335" text-anchor="middle" font-size="12" fill="#555">Rows: stakeholder perspectives | Columns: interrogatives | Each cell: a distinct model or description</text>
</svg>

#### Rules and Principles of the Framework

The framework is accompanied by rules that govern its use: each column has a simple, basic model; each row represents a distinct perspective; each cell is unique and not reducible to another; combining cells into composite models is possible but loses precision; and the logic is recursive (applied at different levels of the enterprise).

#### Using Zachman in Practice

| Use | Description |
| --- | --- |
| **Completeness check** | Audit an existing repository to see which cells are populated, missing, or inconsistent |
| **Artifact classification** | Place models from other methods (TOGAF, ArchiMate, UML, BPMN) into cells |
| **Communication aid** | Show stakeholders why different representations exist for different audiences |
| **Governance prompt** | Ask whether all six interrogatives are addressed for a given scope |

[Inference] Many practitioners use Zachman as a thinking and audit aid rather than as a full methodology, because it offers no process guidance. Critics note that it can encourage exhaustive documentation if all 36 cells are treated as mandatory, and defenders respond that the framework itself does not require populating every cell for every scope.

---

### Comparison and Combination

| Aspect | TOGAF | ArchiMate | Zachman |
| --- | --- | --- | --- |
| Type | Method plus content framework | Modeling language | Classification ontology |
| Provides process? | Yes (ADM) | No | No |
| Provides notation? | No (recommends ArchiMate and others) | Yes | No |
| Provides taxonomy? | Content metamodel, Enterprise Continuum | Metamodel of elements and relationships | Yes (6 x 6 matrix) |
| Strength | Governance, repeatable method, capability building | Cross-layer traceability, impact analysis | Completeness and perspective clarity |
| Typical weakness | Can become heavy if untailored | Learning curve, tool dependence | No guidance on how to build or use artifacts |
| Best used for | Running an EA practice and programs | Producing consistent, analyzable models | Auditing and organizing EA artifacts |
| Certification | Yes (Open Group) | Yes (Open Group) | Yes (Zachman International) |

#### A Combined Approach

```mermaid
flowchart LR
    Z[Zachman: Classify what must be described] --> T[TOGAF ADM: Decide how to develop and govern]
    T --> A[ArchiMate: Model artifacts and relationships]
    A --> R[Repository and Tooling]
    R --> G[Governance: Reviews, Compliance, Roadmaps]
    G --> T
    G --> D[Decisions: Investment, Standards, Retirement]
```

A typical pairing is: TOGAF's ADM as the governing process, ArchiMate for the models produced in Phases A to H, and Zachman as a completeness lens for the repository or as an educational map. Alternatively, organizations adopt lighter approaches (capability maps, architecture decision records, and a small set of principles) and borrow from these frameworks selectively.

---

### Quantitative and Analytical Foundations

#### Coupling and Dependency Analysis

A repository of applications and their interfaces can be treated as a directed graph $G = (V, E)$. The number of potential point-to-point connections among $n$ systems is:

$$E_{max} = \frac{n(n-1)}{2}$$

(for undirected links), which illustrates why uncontrolled integration grows quadratically and why integration platforms and standards are architectural concerns. Simple structural metrics include fan-in, fan-out, and instability:

$$I = \frac{C_e}{C_a + C_e}$$

where $C_e$ is efferent (outgoing) coupling and $C_a$ is afferent (incoming) coupling. Values near 1 indicate elements that depend on many others and are easier to change but less stable as a dependency for others.

#### Portfolio Rationalization Scoring

A weighted-score approach is commonly used to decide whether to invest, tolerate, migrate, or eliminate (TIME model) applications:

$$S_i = \sum_{k} w_k \, s_{ik}, \qquad \sum_k w_k = 1$$

where $s_{ik}$ is application $i$'s score on criterion $k$ (business value, technical fit, cost, risk, sustainability impact) and $w_k$ is the criterion weight. [Inference] Weights embody judgment and should be agreed with stakeholders and sensitivity-tested.

#### Technical Debt and Cost of Delay

A simple estimate of the cost of delaying a change, using weekly cost of delay $c$ and delay $d$ weeks, is $CoD = c \cdot d$. Prioritizing work packages in a roadmap by **weighted shortest job first** (WSJF) uses:

$$WSJF = \frac{\text{Cost of Delay}}{\text{Job Duration}}$$

**Example: Portfolio Scoring and Dependency Metrics in Python**

```python
import networkx as nx

# Application dependency graph (illustrative): edge A -> B means A depends on B
G = nx.DiGraph()
G.add_edges_from([
    ("WebShop", "OrderSvc"), ("WebShop", "CustomerDB"),
    ("OrderSvc", "ERP"), ("OrderSvc", "CustomerDB"),
    ("Reporting", "ERP"), ("Reporting", "CustomerDB"),
    ("LegacyCRM", "CustomerDB"),
])

for node in G.nodes:
    ce = G.out_degree(node)      # efferent coupling
    ca = G.in_degree(node)       # afferent coupling
    inst = ce / (ca + ce) if (ca + ce) else 0
    print(f"{node:10s} Ca={ca} Ce={ce} Instability={inst:.2f}")

# Weighted portfolio score (weights sum to 1; scores 1-5, illustrative)
weights = {"value": 0.35, "fit": 0.25, "cost": 0.20, "risk": 0.10, "footprint": 0.10}
apps = {
    "LegacyCRM": {"value": 2, "fit": 1, "cost": 2, "risk": 2, "footprint": 2},
    "OrderSvc":  {"value": 5, "fit": 4, "cost": 4, "risk": 4, "footprint": 4},
}
for name, s in apps.items():
    score = sum(weights[k] * s[k] for k in weights)
    print(f"{name}: weighted score {score:.2f}")
```

**Output**

```text
WebShop    Ca=0 Ce=2 Instability=1.00
CustomerDB Ca=4 Ce=0 Instability=0.00
OrderSvc   Ca=1 Ce=2 Instability=0.67
ERP        Ca=2 Ce=0 Instability=0.00
Reporting  Ca=0 Ce=2 Instability=1.00
LegacyCRM  Ca=0 Ce=1 Instability=1.00
LegacyCRM: weighted score 1.75
OrderSvc: weighted score 4.30
```

The ordering of the first block follows the graph's node insertion order. The weighted scores are illustrative, with higher scores indicating stronger candidates to retain and invest in. The low `LegacyCRM` score would flag it for migration or retirement analysis, subject to validation of the underlying scores.

---

### Governance

Architecture governance ensures that implementation conforms to the intended architecture and that exceptions are handled transparently.

| Element | Description |
| --- | --- |
| **Architecture Board** | Cross-functional body that approves principles, standards, and significant decisions |
| **Compliance reviews** | Checkpoints at project initiation, design, and pre-release assessing conformance to standards |
| **Architecture contracts** | Agreements between delivery teams and architecture on scope and conformance |
| **Dispensations / waivers** | Time-bound, recorded exceptions with remediation plans |
| **Architecture decision records (ADRs)** | Lightweight, versioned records of a decision, its context, and its consequences |
| **Standards lifecycle** | Categorize technologies as emerging, adopt, contain, or retire |
| **Metrics and reporting** | Track conformance, debt, and roadmap progress |

**Example: Architecture Decision Record**

```markdown
# ADR-014: Adopt event streaming for order status integration

Status: Accepted
Context: Point-to-point order status interfaces between five systems create
         inconsistent data and high change cost.
Decision: Publish order events to a shared, governed event platform; consumers
          subscribe instead of integrating directly.
Consequences:
  + Fewer interfaces to maintain; decoupled delivery cycles.
  + Event schemas are cataloged and versioned.
  - Requires schema governance and platform operations capability.
  - Adds platform footprint; mitigated by decommissioning three legacy interfaces.
```

---

### Sustainability Integration

Enterprise architecture is a powerful lever for sustainability because it provides the portfolio-level view needed to decide what to build, keep, consolidate, or retire.

| Lever | EA mechanism | Framework support |
| --- | --- | --- |
| **Application and infrastructure rationalization** | Portfolio catalog and TIME analysis to retire redundant systems | TOGAF Phases C, D, E, F; ArchiMate implementation and migration views |
| **Footprint transparency** | Attach energy, emissions, and hosting data to application and technology elements | ArchiMate property extensions; TOGAF catalogs |
| **Sustainability as a concern and principle** | Add environmental goals, drivers, and requirements to the motivation model | ArchiMate motivation elements; TOGAF principles |
| **Data minimization and lifecycle** | Data architecture with ownership, retention, and deletion | TOGAF Data Architecture; Zachman "What" column |
| **Capability-based planning** | Prioritize investments by contribution to sustainability outcomes | ArchiMate Strategy layer and Capability Map |
| **Cloud and platform choices** | Evaluate hosting options against footprint and efficiency criteria | TOGAF technology standards and principles |
| **Circularity of IT assets** | Plan for equipment reuse, repair, and responsible disposal | Technology architecture and migration planning |
| **Traceability for reporting** | Link reported metrics to systems and data sources of record | ArchiMate relationships; repository lineage |

**Key Points**

- Include **decommissioning** in every migration plan, because retired systems only reduce footprint if they are actually shut down.
- Treat **embodied impacts** (hardware manufacture) and **operational impacts** (energy) separately in decision criteria.
- Beware of **rebound effects**: cheaper, easier capacity (for example, elastic cloud) can increase total consumption. [Speculation] Net outcomes depend on whether demand growth outpaces efficiency gains.
- Be wary of **false precision**: footprint figures attached to architecture elements are often estimates, and estimates should be labeled as such.
- EA itself has a footprint of effort and tooling, so keep the practice proportionate.

---

### Digital Maturity Model for Enterprise Architecture

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | No shared architecture view; documents are project-specific and outdated; decisions are local |
| 2 | Documented | Some diagrams and catalogs; inconsistent notation; limited governance; EA seen as documentation |
| 3 | Defined | Adopted framework (tailored TOGAF or equivalent), common metamodel and notation (for example, ArchiMate), architecture board, principles, and standards |
| 4 | Managed | Repository-backed, tool-supported, linked to portfolio and project governance; metrics on conformance, debt, and roadmap delivery; sustainability data attached to landscape |
| 5 | Optimizing | EA embedded in strategy and agile delivery; automated discovery keeps the model current; scenario analysis and continuous rationalization; architecture outcomes tied to business and sustainability goals |

**Assessment dimensions:** strategy alignment, governance, method and framework adoption, repository and tooling, data quality of the architecture model, stakeholder engagement, skills, integration with delivery (agile, DevOps), and sustainability measurement.

---

### Key Performance Indicators

| Category | KPI | Definition |
| --- | --- | --- |
| Coverage | Share of applications and platforms recorded with owners and lifecycle status | Completeness of the landscape inventory |
| Model quality | Currency and accuracy of repository data | Fraction of records verified within an agreed period |
| Governance | Share of projects reviewed at defined checkpoints | Process adoption |
| Governance | Number and age of open dispensations | Exception discipline |
| Rationalization | Applications retired per period; redundant capability count | Portfolio simplification |
| Technical debt | Share of components on retire or contain lists | Obsolescence exposure |
| Delivery | Roadmap items delivered on plan | Execution of target architecture |
| Reuse | Share of solutions using approved building blocks and standards | Standardization benefit |
| Integration | Number of point-to-point interfaces versus platform-mediated interfaces | Integration health |
| Value | Time to assess change impact | Responsiveness of EA |
| Sustainability | Share of applications with footprint data attached | Visibility of environmental impact |
| Sustainability | Reduction in hosted workloads or infrastructure after rationalization | Realized footprint effect |

---

### Implementation Roadmap

1. **Clarify purpose and value:** define the business problems EA will solve (cost, risk, speed, compliance, sustainability) and secure executive sponsorship.
2. **Select and tailor the approach:** choose a lightweight combination, for example a tailored ADM for method, ArchiMate for modeling, and a Zachman-style check for completeness.
3. **Set principles and governance:** establish architecture principles (including security and sustainability), an architecture board, and review checkpoints.
4. **Define the metamodel:** decide which element types, relationships, and attributes will be maintained, and keep it small at first.
5. **Capture the baseline selectively:** document the current state where decisions require it, starting with capability map and application portfolio, and use automated discovery where possible.
6. **Develop the target and gaps:** define target capabilities and platforms, and perform gap analysis.
7. **Plan the roadmap:** sequence work packages and transition architectures, including decommissioning.
8. **Embed in delivery:** connect EA to project intake, agile planning, and DevOps through ADRs, reference architectures, and automated conformance checks.
9. **Select tooling:** choose a repository and modeling tool with import and export, API access, and role-based access control.
10. **Measure and adapt:** track KPIs, review value delivered, and prune artifacts that no one uses.

---

### Risks and Challenges

| Risk | Description | Mitigation |
| --- | --- | --- |
| Ivory-tower EA | Architecture disconnected from delivery and ignored | Embed architects in teams, focus on decisions and outcomes |
| Documentation overload | Exhaustive artifacts that are never used or maintained | Tailor to purpose, produce just enough, retire unused artifacts |
| Framework dogma | Treating a framework as a rigid checklist | Explicit tailoring, pragmatic principles |
| Stale models | Repository diverges from reality | Automated discovery, ownership, scheduled verification |
| Tool-centric programs | Buying a tool instead of building a practice | Define purpose and governance first |
| Unclear ownership | No accountable steward for domains or data | Named owners in catalogs, RACI |
| Weak executive sponsorship | EA lacks authority or funding | Link EA outputs to investment decisions |
| Skills gaps | Few practitioners with modeling and business skills | Training, certification where valuable, communities of practice |
| Conflict with agile | Perception that EA slows teams | Architectural runway, guardrails over gates, lightweight reviews |
| Inconsistent notation | Mixed diagram styles reduce clarity | Adopt a standard language and modeling conventions |
| False precision on sustainability data | Estimates treated as measurements | Label data quality and source, use measured data where available |
| Misunderstanding of Zachman | Believing it is a method or that all cells must be filled | Use it as a classification and audit lens |

---

### Worked Scenario

**Example**

A regional logistics company has grown by acquisition and now runs four warehouse management systems, three customer portals, and two ERPs across several data centers. Onboarding new customers takes weeks, change impacts are hard to assess, and leadership has committed to reducing the IT energy footprint. Maturity is Level 2.

1. **Purpose and sponsorship:** the CIO and COO agree that EA will target three outcomes: faster onboarding, lower run cost, and reduced hosted footprint.
2. **Approach:** the team tailors TOGAF's ADM into short iterations, adopts ArchiMate for modeling in an open-source tool, and uses the Zachman grid once to check that scope, data, process, location, role, timing, and motivation concerns are all covered for the target domain.
3. **Principles and governance:** principles are set, including "Data is a shared, governed asset" and "Resource efficiency is a design criterion." An architecture board meets fortnightly, and projects pass two review checkpoints.
4. **Vision (Phase A):** a capability map shows overlapping capabilities (order management, warehouse execution, billing) and a goal model links outcomes to drivers.
5. **Business and information systems (Phases B and C):** value streams are mapped from order to invoice, and a data entity matrix identifies customer and order data held in multiple conflicting stores. An application portfolio catalog records owners, lifecycle, hosting, and energy and cost estimates.
6. **Technology (Phase D):** hosting is inventoried, and a target platform standard is chosen with container-based deployment and consolidated data centers.
7. **Opportunities and migration (Phases E and F):** TIME analysis flags three systems for retirement and consolidation onto one warehouse platform. Work packages are sequenced using weighted shortest job first, with decommissioning explicit in each package and transition architectures defined for each plateau.
8. **Governance (Phases G and H):** architecture contracts and compliance checks accompany implementation, an ADR records the event-streaming decision, and a change process updates the models.
9. **Measurement:** KPIs track retired systems, interface counts, onboarding lead time, and the proportion of applications with measured (not only estimated) energy data.

**Output**

Expected outcome categories (magnitudes vary by organization and are not guaranteed): a shared, current landscape model; faster impact analysis; fewer duplicate systems and interfaces; shorter onboarding; lower hosting cost and footprint once decommissioning is completed; and a documented trail of architecture decisions.

**Conclusion**

TOGAF, ArchiMate, and Zachman address different needs: TOGAF governs how architecture is developed and evolved, ArchiMate provides a consistent language for modeling and analyzing it, and Zachman offers a taxonomy for ensuring that the right perspectives are covered. Used selectively and tailored to purpose, they give organizations a traceable blueprint linking strategy to operations, enabling better investment and retirement decisions, faster change, and credible sustainability accounting. Their value depends on disciplined governance, proportionate documentation, and keeping the architecture model close to reality.

---

### Related Topics

**Next Steps**

- TOGAF ADM tailoring for agile, cloud, and digital transformation
- ArchiMate modeling practice, viewpoints, and Model Exchange File Format
- ISO/IEC/IEEE 42010 architecture description
- Capability-based planning and business capability modeling
- Application portfolio management and TIME analysis
- Architecture decision records and lightweight governance
- Reference architectures and building-block reuse
- Enterprise architecture tooling and automated discovery
- Other frameworks: FEAF, DoDAF/UAF, IT4IT, and Gartner's EA approach
- Data architecture, data governance, and data mesh
- Technical debt measurement and modernization roadmaps
- Sustainable IT architecture and green software principles