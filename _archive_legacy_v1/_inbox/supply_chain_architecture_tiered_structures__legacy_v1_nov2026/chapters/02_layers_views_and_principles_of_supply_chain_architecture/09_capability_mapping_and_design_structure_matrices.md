## Capability Mapping and Design Structure Matrices


### Overview and Scope

A **business capability** describes *what* an organization can do, such as "Supplier Risk Monitoring". It is deliberately independent of *how* the work is done (process), *who* does it (organization), and *with what* (applications and technology). A **capability map** is a hierarchical, stable model of an enterprise's capabilities, usually annotated with attributes such as maturity, strategic importance, ownership, and risk.

A **Design Structure Matrix (DSM)** is a square matrix whose rows and columns list the same set of elements (components, activities, teams, capabilities, organizations). Each marked cell records a dependency or interaction between two elements. DSMs were introduced by Donald Steward in 1981 and developed extensively by Steven Eppinger, Tyson Browning, and others. They expose modularity, coupling, feedback loops, and sequencing constraints that are hard to see in lists or box-and-line diagrams.

A **tiered supply chain structure** is a network in which an original equipment manufacturer (OEM, Tier 0) buys from Tier-1 suppliers, who buy from Tier-2 suppliers, who buy from Tier-3 suppliers, and so on. Each tier is a separate legal entity with its own capabilities and systems. Capability maps show *what each tier can do and where capability gaps lie*. DSMs show *how elements depend on one another and where change will propagate*. Used together, they support decisions about investment sequencing, sourcing, modularization, integration, and risk.

**Key Points**

- Capability maps are *stable, outcome-oriented, and organization-neutral*. They answer "what do we need to be able to do, and how well can we do it?"
- DSMs are *relationship-oriented*. They answer "what depends on what, in what order, and what is tightly coupled?"
- Heat-mapping capabilities gives a **priority** view. A DSM over the same capabilities gives a **dependency and sequencing** view. Combining the two prevents investing in a capability whose providers are immature, or ignoring a low-scoring capability that many others depend on.
- Domain Mapping Matrices (DMMs) link two different sets (for example, capabilities × applications, capabilities × tiers) and complement DSMs, which relate a set to itself.
- Both techniques are model-based and subjective at the data-capture step. Their value depends on disciplined definitions, consistent granularity, and governance.

---

### Core Concepts and Terminology

| Term | Definition | Supply Chain Example |
| --- | --- | --- |
| Capability | A stable ability of the enterprise to achieve an outcome, combining people, process, information, and technology | Demand Sensing |
| Capability map | A hierarchical model (typically 2–4 levels) of all capabilities in scope | "Plan / Source / Make / Deliver / Enable" with sub-capabilities |
| Value stream | An end-to-end sequence of stages that delivers value to a stakeholder | Order-to-Deliver |
| Process | The ordered activities that realize a capability | Create Purchase Order, Confirm Shipment |
| Capability heat map | A capability map colored by an assessment attribute (maturity gap, risk, importance) | Red = large gap to target maturity |
| Design Structure Matrix (DSM) | A square dependency matrix over a single set of elements | Capability-to-capability dependency matrix |
| Domain Mapping Matrix (DMM) | A rectangular matrix mapping elements of one domain to another | Capability × Application support matrix |
| Multiple-Domain Matrix (MDM) | A composite of DSMs and DMMs across several domains in one structure | Capabilities, processes, applications, and tiers in one matrix |
| Coupling | The strength and number of dependencies between elements | A shared planning data model coupling Supply Planning and Production Scheduling |
| Cohesion | How strongly related the contents of a module are | A cluster of tightly interrelated planning capabilities |
| Modularity | Organization of a system into modules with dense internal and sparse external dependencies | Independent regional fulfillment modules |

#### Relationship of Capabilities to Other Architecture Constructs

```mermaid
flowchart LR
    VS["Value Stream<br/>end-to-end value delivery"]
    CAP["Capability<br/>what the enterprise can do"]
    PRC["Process<br/>how work is done"]
    ORG["Organization / Tier<br/>who performs"]
    APP["Application<br/>what automates it"]
    DAT["Data<br/>what it needs"]
    TEC["Technology<br/>what it runs on"]
    INI["Initiative<br/>change investment"]
    VS -->|"is enabled by"| CAP
    CAP -->|"is realized by"| PRC
    ORG -->|"owns / performs"| CAP
    PRC -->|"is supported by"| APP
    PRC -->|"uses"| DAT
    APP -->|"runs on"| TEC
    INI -->|"improves"| CAP
```

---

### Capability Mapping

#### Capabilities Compared with Related Constructs

| Construct | Question Answered | Stability | Example |
| --- | --- | --- | --- |
| Capability | What can the enterprise do? | High; changes slowly | Supplier Qualification |
| Process | How is it done, in what sequence? | Medium; changes with improvement | Onboard New Supplier |
| Function / organizational unit | Who is responsible? | Medium; changes with reorganization | Strategic Sourcing Department |
| Value stream | How is value delivered end to end? | High | Procure-to-Pay |
| Service | What is offered through an interface? | Medium | Supplier Portal Service |
| Application | With what automation? | Low; changes with technology | Supplier Relationship Management system |

Because capabilities do not depend on organization structure or technology, a capability map remains valid through reorganizations, mergers, and system replacements. This makes it a good stable anchor for multi-tier planning, where every partner has different structures and systems.

#### Properties of a Good Capability Model

1. **Noun-phrase naming.** Use "Supplier Risk Monitoring", not "Monitor Supplier Risk", so capabilities are not confused with process steps.
2. **Stable and outcome-oriented.** The capability should still make sense if the department, the system, or the process is replaced.
3. **Single accountable owner** per capability within the scoped enterprise, even if several parties contribute.
4. **Consistent granularity per level.** All Level 1 items should be at a comparable level of abstraction, and likewise for Levels 2 and 3.
5. **Mutually exclusive and collectively exhaustive (MECE) as a goal.** Overlap causes duplicate investment and ambiguous ownership. Gaps hide missing abilities.
6. **Decomposed to the level where decisions are made.** Usually Level 2 or 3. Deeper decomposition drifts into process modeling.
7. **Attributed.** A capability without assessment attributes cannot support decisions.

#### Supply Chain Capability Model Structure

The following illustrates a Level 1 / Level 2 structure aligned in spirit with Plan, Source, Make, Deliver, and Enable. The colors express an assessment of maturity gap (target minus current).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Supply Chain Capability Heat Map (svg_diagram)</title>
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1f2937">Supply Chain Capability Heat Map (svg_diagram)</text>
<rect x="20" y="50" width="160" height="40" rx="6" fill="#1f2937" />
<text x="100" y="75" text-anchor="middle" fill="#ffffff" font-weight="bold" font-size="14">1. Plan</text>
<rect x="195" y="50" width="160" height="40" rx="6" fill="#1f2937" />
<text x="275" y="75" text-anchor="middle" fill="#ffffff" font-weight="bold" font-size="14">2. Source</text>
<rect x="370" y="50" width="160" height="40" rx="6" fill="#1f2937" />
<text x="450" y="75" text-anchor="middle" fill="#ffffff" font-weight="bold" font-size="14">3. Make</text>
<rect x="545" y="50" width="160" height="40" rx="6" fill="#1f2937" />
<text x="625" y="75" text-anchor="middle" fill="#ffffff" font-weight="bold" font-size="14">4. Deliver</text>
<rect x="720" y="50" width="160" height="40" rx="6" fill="#1f2937" />
<text x="800" y="75" text-anchor="middle" fill="#ffffff" font-weight="bold" font-size="14">5. Enable</text>
<rect x="20" y="100" width="160" height="50" rx="6" fill="#fecaca" stroke="#dc2626" />
<text x="100" y="130" text-anchor="middle" fill="#7f1d1d">Demand Sensing</text>
<rect x="20" y="160" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="100" y="190" text-anchor="middle" fill="#78350f">Supply Planning</text>
<rect x="20" y="220" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="100" y="250" text-anchor="middle" fill="#78350f">Network Design</text>
<rect x="20" y="280" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="100" y="310" text-anchor="middle" fill="#14532d">S&amp;OP Governance</text>
<rect x="195" y="100" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="275" y="130" text-anchor="middle" fill="#78350f">Supplier Qualification</text>
<rect x="195" y="160" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="275" y="190" text-anchor="middle" fill="#14532d">Procurement Execution</text>
<rect x="195" y="220" width="160" height="50" rx="6" fill="#fecaca" stroke="#dc2626" />
<text x="275" y="250" text-anchor="middle" fill="#7f1d1d">Multi-Tier Visibility</text>
<rect x="195" y="280" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="275" y="310" text-anchor="middle" fill="#78350f">Supplier Collaboration</text>
<rect x="370" y="100" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="450" y="130" text-anchor="middle" fill="#78350f">Production Scheduling</text>
<rect x="370" y="160" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="450" y="190" text-anchor="middle" fill="#14532d">Capacity Management</text>
<rect x="370" y="220" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="450" y="250" text-anchor="middle" fill="#14532d">Quality Assurance</text>
<rect x="370" y="280" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="450" y="310" text-anchor="middle" fill="#78350f">Contract Mfg Management</text>
<rect x="545" y="100" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="625" y="130" text-anchor="middle" fill="#78350f">Order Management</text>
<rect x="545" y="160" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="625" y="190" text-anchor="middle" fill="#78350f">Logistics Execution</text>
<rect x="545" y="220" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="625" y="250" text-anchor="middle" fill="#78350f">Inventory Positioning</text>
<rect x="545" y="280" width="160" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="625" y="310" text-anchor="middle" fill="#14532d">Delivery Tracking</text>
<rect x="720" y="100" width="160" height="50" rx="6" fill="#fecaca" stroke="#dc2626" />
<text x="800" y="130" text-anchor="middle" fill="#7f1d1d">Master Data Management</text>
<rect x="720" y="160" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="800" y="190" text-anchor="middle" fill="#78350f">Supply Risk Monitoring</text>
<rect x="720" y="220" width="160" height="50" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="800" y="250" text-anchor="middle" fill="#78350f">Sustainability Reporting</text>
<rect x="720" y="280" width="160" height="50" rx="6" fill="#fecaca" stroke="#dc2626" />
<text x="800" y="310" text-anchor="middle" fill="#7f1d1d">Analytics Control Tower</text>
<rect x="20" y="360" width="22" height="16" fill="#fecaca" stroke="#dc2626" />
<text x="50" y="373" fill="#1f2937">Gap of 2 or more maturity levels</text>
<rect x="270" y="360" width="22" height="16" fill="#fef3c7" stroke="#d97706" />
<text x="300" y="373" fill="#1f2937">Gap of 1 level</text>
<rect x="410" y="360" width="22" height="16" fill="#dcfce7" stroke="#16a34a" />
<text x="440" y="373" fill="#1f2937">At or above target</text>
<text x="20" y="408" fill="#4b5563">Gap = target maturity minus current maturity. Ratings are illustrative, not benchmarks.</text>
</svg>

#### Capability Card

Each capability should have a short, structured definition so that assessments are comparable.

**Example**

```yaml
capability:
  id: SRC-03
  name: Multi-Tier Visibility
  level: 2
  parent: Source
  definition: >
    The ability to identify, monitor, and share the status of suppliers,
    sites, and material flows beyond Tier 1.
  outcomes:
    - Sub-tier suppliers and sites are known and keyed to a global identifier
    - Disruption events at Tier 2 or 3 are detected within agreed time
  owner_role: Head of Supply Chain Risk
  value_streams: [Procure-to-Pay, Order-to-Deliver]
  performed_by_tiers: [Tier 0, Tier 1]      # where the ability exists today
  supported_by:
    processes: [Map Sub-Tier Suppliers, Ingest Shipment Events]
    applications: [Supplier Network Platform, Event Hub]
    data_domains: [Supplier Master, Bill of Materials, Shipment Events]
  assessment:
    importance: 5          # 1 to 5
    current_maturity: 2    # 1 to 5
    target_maturity: 4     # 1 to 5
    risk: high
  sourcing_posture: differentiating   # differentiating | supporting | commodity
```

#### Maturity Scale and Assessment Attributes

A generic five-level scale (conceptually similar to staged maturity models; adapt it to your organization):

| Level | Label | Description |
| --- | --- | --- |
| 1 | Initial | Ad hoc, person-dependent, undocumented |
| 2 | Managed | Repeatable within a team or site |
| 3 | Defined | Standardized across the enterprise |
| 4 | Measured | Quantitatively managed; integrated with partners |
| 5 | Optimized | Continuously improved across the ecosystem |

Common assessment attributes include:

- **Strategic importance** (contribution to differentiation or resilience)
- **Current and target maturity**
- **Performance** (KPI attainment)
- **Cost and resource intensity**
- **Risk exposure** (single points of failure, compliance, concentration)
- **Technology fit** (degree of automation and data quality)
- **Tier coverage** (which tiers perform the capability)

#### Prioritization with a Gap-Weighted Score

A simple, transparent prioritization score multiplies importance by maturity gap:

$$P_i = I_i \cdot (T_i - C_i)$$

where $I_i$ is strategic importance, $T_i$ is target maturity, and $C_i$ is current maturity for capability $i$. Capabilities with $T_i \le C_i$ receive a score of 0 and are candidates for sustain or divest decisions rather than investment.

**Example**

```python
caps = [
    ("Multi-Tier Visibility", 5, 2, 4),
    ("Supply Risk Monitoring", 4, 3, 4),
    ("Demand Sensing", 4, 2, 4),
    ("Procurement Execution", 3, 4, 4),
    ("Logistics Execution", 4, 3, 4),
    ("Master Data Management", 5, 2, 5),
]
rows = [(nm, i, c, t, t - c, i * (t - c)) for nm, i, c, t in caps]
rows.sort(key=lambda r: -r[5])
print(f"{'Capability':<26}{'I':>3}{'C':>3}{'T':>3}{'Gap':>5}{'P':>5}")
for r in rows:
    print(f"{r[0]:<26}{r[1]:>3}{r[2]:>3}{r[3]:>3}{r[4]:>5}{r[5]:>5}")
```

**Output**

```text
Capability                  I  C  T  Gap    P
Master Data Management      5  2  5    3   15
Multi-Tier Visibility       5  2  4    2   10
Demand Sensing              4  2  4    2    8
Supply Risk Monitoring      4  3  4    1    4
Logistics Execution         4  3  4    1    4
Procurement Execution       3  4  4    0    0
```

The score is a decision aid, not an objective truth. Ties and near-ties should be resolved with dependency analysis (covered in the DSM sections) and business judgment.

#### Mapping Capabilities to Other Architecture Layers

A capability map becomes an architecture backbone when it is linked to the other layers through DMMs.

| Matrix | Rows × Columns | Cell Meaning | Decision Supported |
| --- | --- | --- | --- |
| Capability × Process | Capabilities × process elements | Process realizes capability | Process redesign targeting |
| Capability × Application | Capabilities × application components | Application supports capability (with a coverage rating) | Application rationalization, gap identification |
| Capability × Data | Capabilities × data entities | Create / Read / Update / Delete (CRUD) | Data ownership, master data design |
| Capability × Organization | Capabilities × organizational units | Responsible / Accountable / Consulted / Informed (RACI) | Ownership clarity |
| Capability × Initiative | Capabilities × projects | Initiative improves capability | Portfolio alignment |
| Capability × Tier | Capabilities × supply chain tiers | Tier performs capability (full, partial, none) | Capability-gap analysis across tiers |

In ArchiMate, a capability is an element in the strategy layer. Behavior elements (such as business processes and functions) and resources realize capabilities, and capabilities serve value streams. This makes the mapping above directly expressible in a model repository for impact analysis.

#### Capability-by-Tier View

In a tiered network, capability is rarely uniform. The following illustrative matrix uses ● for full capability, ◐ for partial, and ○ for none or outsourced.

| Capability | Tier 0 (OEM) | Tier 1 | Tier 2 | Tier 3 |
| --- | --- | --- | --- | --- |
| Demand Sensing | ● | ◐ | ○ | ○ |
| Supply Planning | ● | ● | ◐ | ○ |
| Supplier Qualification | ● | ● | ◐ | ○ |
| Production Scheduling | ● | ● | ● | ◐ |
| Quality Assurance | ● | ● | ● | ◐ |
| Logistics Execution | ◐ | ◐ | ◐ | ○ |
| Master Data Management | ● | ◐ | ○ | ○ |
| Multi-Tier Visibility | ◐ | ◐ | ○ | ○ |

The typical pattern is a **capability cliff**: digital and analytical capabilities (sensing, planning, master data, visibility) decay as one moves down the tiers. Architecture responses include:

- **Provide as a shared service:** a platform operated by the OEM or a third party that lower tiers consume (for example, a supplier portal offering planning signals).
- **Define minimum viable capability levels** per tier, with graduated integration paths (portal, EDI/API, event streaming).
- **Replace dependence on the capability** by changing the process, such as using demand signals pushed from the OEM instead of requiring Tier 3 to forecast.
- **Accept and mitigate the gap** through buffers or contractual controls, when closing it is uneconomic.

#### Sourcing Posture

Classifying each capability helps decide whether to build, partner, buy, or outsource it:

| Posture | Characteristics | Typical Strategy |
| --- | --- | --- |
| Differentiating | Source of competitive advantage or resilience | Invest and retain internal control |
| Supporting | Necessary but not differentiating | Standardize; consider shared services |
| Commodity | Widely available at market quality | Buy or outsource, with service-level agreements |

#### Capability Mapping Method

1. **Define purpose and scope.** Examples include investment prioritization, tier-gap analysis, or application rationalization. Purpose determines the needed depth and attributes.
2. **Gather sources.** Value streams, process models, organization charts, application inventories, strategy documents, and stakeholder interviews.
3. **Draft Level 1 and Level 2.** Use stable noun-phrase names and check MECE properties.
4. **Define each capability** with a capability card (definition, outcomes, owner).
5. **Assess** with a calibrated scale. Use workshops with multiple stakeholders to reduce individual bias.
6. **Visualize** with heat maps for one attribute at a time. Overloading a single map hides insight.
7. **Link** to processes, applications, data, organizations, tiers, and initiatives through DMMs.
8. **Analyze dependencies** with a capability DSM (described below) before finalizing sequencing.
9. **Govern.** Assign model ownership, change control, and refresh cadence.

---

### Design Structure Matrices

#### Notation and Conventions

For $n$ elements, the DSM is an $n \times n$ matrix $A$. In the common **IR/FAD** convention (Inputs in Rows, Feedback Above Diagonal), $a_{ij} = 1$ means *element $i$ receives an input from (depends on) element $j$*. The elements are listed in the same order on the rows and the columns. The diagonal is typically blank or shaded because an element does not depend on itself.

If elements are sequenced so that providers come before consumers, every dependency falls **below** the diagonal, which represents a feed-forward flow. Marks **above** the diagonal indicate **feedback**: an element needing an output from an element that comes later in the sequence. Feedback implies iteration, rework, or assumptions.

Other conventions (for example, inputs in columns, or feedback below the diagonal) are valid and widely used. What matters is to state the convention explicitly, because the same matrix means different things under different conventions. [Behavior of specific tools may differ; check each tool's documented convention.]

#### DSM Types

| Type | Elements | Typical Use |
| --- | --- | --- |
| Component-based (architecture) | Components or subsystems | Product or system modularization |
| Team-based (organization) | People, teams, or organizations | Communication and coordination analysis |
| Activity-based (schedule) | Tasks or process steps | Sequencing, iteration, parallelization |
| Parameter-based | Design parameters or decisions | Detailed design decision coupling |
| Static | Elements coexist at one time | Architectures and organizations |
| Time-based | Elements ordered in time | Process and activity flows |

For supply chain architecture, the most useful instances are *capability dependency DSMs* (a component-based form), *organization or tier-flow DSMs* (team-based form), *process-step DSMs* (activity-based form), and *application-integration DSMs*.

#### Weighted DSMs and Interaction Types

A **binary** DSM records only the presence of a dependency. A **numerical** DSM records strength, criticality, frequency, or direction. In product architecture work, Pimmler and Eppinger (1994) proposed rating interactions by type (spatial, energy, information, material) on a five-point scale: required (+2), desired (+1), indifferent (0), undesired (-1), detrimental (-2).

For supply chain dependency analysis, a pragmatic weighting might combine strength $s_{ij}$ (1 to 3) and criticality $c_{ij}$ (1 to 3):

$$w_{ij} = s_{ij} \cdot c_{ij}$$

[Inference: the multiplicative combination is a common heuristic, not a standardized formula. Choose and document a scale that stakeholders agree on.]

#### Reading Structural Patterns

| Pattern | Visual Signature | Meaning | Architectural Implication |
| --- | --- | --- | --- |
| Independent | Isolated marks or none | Elements do not interact | Can be changed and sourced independently |
| Chain / sequential | Marks along the sub-diagonal | A feeds B feeds C | Sequence work; limited parallelism |
| Coupled block | Dense square block on the diagonal (a strongly connected component) | Mutual dependency | Treat as one unit; iterate and co-design |
| Bus | A fully or heavily marked row or column | One element interacts with many | Standardize the interface; high change impact |
| Modular | Several dense diagonal blocks, sparse elsewhere | Clusters with few cross-links | Assign modules to teams or partners |
| Integral | Dense everywhere | Highly coupled system | High coordination and change cost; consider decomposition |
| Feedback marks | Marks above the diagonal | Iteration, assumption, or rework | Candidates for tearing or decoupling |

#### Analysis Algorithms

**Partitioning (sequencing).** Reorder rows and columns to minimize feedback and expose coupled blocks:

1. Find elements with no inputs (empty rows) and place them first. Remove them and repeat.
2. Find elements with no outputs (empty columns) and place them last. Remove them and repeat.
3. The remaining elements contain cycles. Compute the reachability relation and group mutually reachable elements into **strongly connected components**. Each component becomes a block, and the blocks are ordered topologically.

The reachability (transitive closure) of a binary DSM is the Boolean sum of its powers:

$$R = \bigvee_{k=1}^{n} A^{k}$$

Elements $i$ and $j$ are in the same coupled block if $r_{ij} = 1$ and $r_{ji} = 1$.

**Tearing.** Within a coupled block, select a small set of feedback marks to *tear*, meaning replace the dependency with an estimate, assumption, or buffer, so that the block can be sequenced. Finding the *minimum* set of marks to remove is the feedback arc set problem, which is NP-hard in general, so heuristics are used.

*Supply chain illustration:* a planning loop in which Supply Planning waits for actual inventory and Inventory waits for planned receipts can be torn by agreeing on a frozen planning horizon and using planned inventory parameters, which converts a circular wait into an assumption plus later reconciliation.

**Clustering.** Reorder elements into modules that maximize intra-cluster dependency and minimize inter-cluster dependency. A simplified coordination-cost objective for a clustering $K$ is:

$$C(K) = \sum_{i}\sum_{j} a_{ij}\, s_{ij}^{\alpha}, \qquad s_{ij}=\begin{cases}|K(i)| & \text{if } K(i)=K(j)\\ n & \text{otherwise}\end{cases}$$

where $|K(i)|$ is the size of the cluster containing $i$ and $\alpha \ge 1$ is a weighting exponent. Intra-cluster interactions are cheaper than inter-cluster interactions. [This is a simplified form in the spirit of published clustering algorithms such as IGTA-style approaches. Published algorithms add terms (for example, penalties for oversized clusters), and results depend on those parameters.]

**Banding.** In activity DSMs, group activities that have no mutual dependency into bands that can run in parallel.

#### Structural Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Fan-in $FI_i$ | $\sum_j a_{ij}$ | How many providers element $i$ depends on directly |
| Fan-out $FO_j$ | $\sum_i a_{ij}$ | How many consumers depend on $j$ directly |
| Visibility matrix $V$ | $V = I \vee R$ | Direct and indirect dependencies, plus self |
| Change reach $CR_j$ | $\sum_i v_{ij} - 1$ | Number of other elements potentially affected, directly or indirectly, by a change to $j$ |
| Propagation cost $PC$ | $\frac{1}{n^2}\sum_{i,j} v_{ij}$ | Density of the visibility matrix; the expected fraction of the system affected by a random change |

Propagation cost was introduced in software architecture research (MacCormack, Rusnak, and Baldwin) to quantify how widely changes can spread. Its interpretation is relative. Compare it across alternatives or over time rather than against a universal threshold. [Inference: no accepted universal cutoff exists.]

#### Domain Mapping Matrices and Multiple-Domain Matrices

A DMM relates two sets, for example capabilities (rows) to applications (columns). An MDM places several domains in one structure:

|  | Capabilities | Applications | Tiers |
| --- | --- | --- | --- |
| **Capabilities** | Capability DSM | Capability-to-application DMM | Capability-to-tier DMM |
| **Applications** | (transpose of DMM) | Application-integration DSM | Application-to-tier DMM |
| **Tiers** | (transpose of DMM) | (transpose of DMM) | Tier-flow DSM |

The MDM supports questions that cross domains, for example: *"If this application at Tier 1 is replaced, which capabilities are affected, and which downstream partners depend on those capabilities?"*

#### Supply Chain DSM Use Cases

| DSM Instance | Elements | Mark Means | Decision Supported |
| --- | --- | --- | --- |
| Capability dependency | Capabilities | Needs output or decision input from | Investment sequencing, capability bundling |
| Tier / organization flow | Companies or sites | Material, information, or financial flow | Visibility gaps, loops, bullwhip-prone feedback |
| Process step | Process elements | Handoff of information or material | Reduce iteration; find parallelizable work |
| Application integration | Applications | Interface or data flow exists | Integration rationalization, hub and bus detection |
| Product architecture | Modules and components | Physical or functional interface | Modular sourcing, supplier boundary decisions |
| Disruption dependency | Suppliers, sites, lanes | Depends on | Single points of failure, cascading risk |

##### Tier-Flow DSM

Consider a four-entity chain sequenced provider-first (Tier 3, Tier 2, Tier 1, OEM). Rows receive from columns. M = material, I = information.

| Receiver ↓ / Sender → | Tier 3 | Tier 2 | Tier 1 | OEM |
| --- | --- | --- | --- | --- |
| Tier 3 |  | I |  |  |
| Tier 2 | M, I |  | I |  |
| Tier 1 |  | M, I |  | I |
| OEM |  |  | M, I |  |

Material and shipment information flow forward (below the diagonal), while orders and forecasts flow *upstream* (above the diagonal) and therefore appear as **feedback marks**. This is the structural basis of demand-signal distortion: upstream tiers react to successive, delayed, and often transformed demand information. The matrix also shows what is *absent*: there is no direct OEM-to-Tier-3 information mark, which is exactly the visibility gap that multi-tier transparency programs aim to close.

##### Product Architecture and Supply Chain Alignment

The **mirroring hypothesis** (Colfer and Baldwin) states that organizational and network structures tend to mirror the modular structure of the product they develop and produce, though with documented exceptions. A product-architecture DSM with clear modules suggests natural supplier boundaries (a module can be outsourced to one supplier with a limited interface), whereas an integral architecture favors tighter collaboration or in-house control. Aligning product modularity, sourcing structure, and capability ownership reduces coordination cost.

#### DSM Analysis Workflow

```mermaid
flowchart TD
    S1["1. Define elements<br/>capabilities, processes, tiers"]
    S2["2. Capture dependencies<br/>interviews, interface catalogs, data flows"]
    S3["3. Build matrix<br/>binary or weighted"]
    S4["4. Partition<br/>sequence providers before consumers"]
    S5["5. Identify coupled blocks<br/>strongly connected components"]
    S6["6. Cluster<br/>group into modules"]
    S7["7. Compute metrics<br/>fan-in, fan-out, propagation cost"]
    S8["8. Decide<br/>sequence, bundle, decouple, standardize"]
    S1 --> S2 --> S3 --> S4 --> S5 --> S6 --> S7 --> S8
    S8 -->|"re-measure after change"| S2
```

---

### Worked Example: Capability Dependency DSM

**Example**

A manufacturer wants to sequence investments across ten supply chain capabilities. Interviews and interface catalogs yield the following *needs-input-from* relationships. Abbreviations: MD = Master Data Management, SQ = Supplier Qualification, SR = Supply Risk Monitoring, DSP = Demand Sensing, SP = Supply Planning, PR = Procurement Execution, PS = Production Scheduling, IM = Inventory Management, OM = Order Management, LE = Logistics Execution.

| Capability | Needs Input From |
| --- | --- |
| MD | (none) |
| SQ | MD |
| SR | MD, SQ |
| DSP | MD |
| SP | DSP, SR, IM, MD |
| PR | SP, SQ, MD |
| PS | SP, PR, IM, MD |
| IM | PR, PS, MD |
| OM | IM, LE, MD |
| LE | OM, MD |

The following Python program (standard library only) builds the IR/FAD matrix, computes the transitive closure, partitions the matrix into coupled blocks, calculates fan-in, fan-out, change reach, and propagation cost, and compares a simplified coordination cost for two clusterings.

```python
names = ["MD", "SQ", "SR", "DSP", "SP", "PR", "PS", "IM", "OM", "LE"]
deps = {  # consumer -> providers it needs input from (IR convention: row = consumer)
    "MD": [],
    "SQ": ["MD"],
    "SR": ["MD", "SQ"],
    "DSP": ["MD"],
    "SP": ["DSP", "SR", "IM", "MD"],
    "PR": ["SP", "SQ", "MD"],
    "PS": ["SP", "PR", "IM", "MD"],
    "IM": ["PR", "PS", "MD"],
    "OM": ["IM", "LE", "MD"],
    "LE": ["OM", "MD"],
}
n = len(names)
idx = {k: i for i, k in enumerate(names)}
A = [[0] * n for _ in range(n)]
for c, ps in deps.items():
    for p in ps:
        A[idx[c]][idx[p]] = 1

# Warshall transitive closure: R[i][j] = 1 if i depends (directly/indirectly) on j
R = [row[:] for row in A]
for k in range(n):
    for i in range(n):
        if R[i][k]:
            for j in range(n):
                if R[k][j]:
                    R[i][j] = 1

# Strongly connected components (mutual reachability)
seen, sccs = set(), []
for i in range(n):
    if i in seen:
        continue
    comp = [j for j in range(n) if j == i or (R[i][j] and R[j][i])]
    seen.update(comp)
    sccs.append(comp)

# Condensation DAG + provider-first topological order (Kahn)
comp_of = {i: ci for ci, comp in enumerate(sccs) for i in comp}
m = len(sccs)
needs = [set() for _ in range(m)]
for i in range(n):
    for j in range(n):
        if A[i][j] and comp_of[i] != comp_of[j]:
            needs[comp_of[i]].add(comp_of[j])
order, done = [], set()
while len(order) < m:
    ready = sorted((c for c in range(m) if c not in done and needs[c] <= done),
                   key=lambda c: min(sccs[c]))
    c = ready[0]
    order.append(c)
    done.add(c)
seq = [i for c in order for i in sorted(sccs[c])]

print("Partitioned sequence:", [names[i] for i in seq])
print("Coupled blocks (size > 1):",
      [[names[i] for i in sorted(s)] for s in sccs if len(s) > 1])

# Re-ordered matrix
print("\nIR/FAD matrix (row needs input from column):")
print("      " + " ".join(f"{names[j]:>3}" for j in seq))
for i in seq:
    print(f"{names[i]:>4}  " + " ".join(f"{('X' if A[i][j] else '.'):>3}" for j in seq))

feedback = [(names[i], names[j]) for i in seq for j in seq
            if A[i][j] and seq.index(j) > seq.index(i)]
print("\nMarks above diagonal (feedback):", feedback)

# Visibility matrix and propagation cost
V = [[1 if (i == j or R[i][j]) else 0 for j in range(n)] for i in range(n)]
pc = sum(map(sum, V)) / (n * n)
print(f"\nPropagation cost: {pc:.3f}")

print(f"\n{'Cap':<5}{'FanIn':>6}{'FanOut':>7}{'ChangeReach':>13}")
for j, nm in enumerate(names):
    fan_in = sum(A[j])
    fan_out = sum(A[i][j] for i in range(n))
    reach = sum(V[i][j] for i in range(n)) - 1
    print(f"{nm:<5}{fan_in:>6}{fan_out:>7}{reach:>13}")

# Simplified coordination cost (alpha = 1)
def cost(clusters, alpha=1):
    where = {}
    for ci, cl in enumerate(clusters):
        for nm in cl:
            where[nm] = ci
    total = 0
    for c, ps in deps.items():
        for p in ps:
            same = where[c] == where[p]
            size = len(clusters[where[c]]) if same else n
            total += size ** alpha
    return total

singletons = [[nm] for nm in names]
modules = [["SP", "PR", "PS", "IM"], ["OM", "LE"], ["MD", "SQ", "SR"], ["DSP"]]
print("\nMarks:", sum(map(sum, A)))
print("Cost, singleton clusters:", cost(singletons))
print("Cost, proposed modules  :", cost(modules))
```

**Output**

```text
Partitioned sequence: ['MD', 'SQ', 'SR', 'DSP', 'SP', 'PR', 'PS', 'IM', 'OM', 'LE']
Coupled blocks (size > 1): [['SP', 'PR', 'PS', 'IM'], ['OM', 'LE']]

IR/FAD matrix (row needs input from column):
       MD  SQ  SR DSP  SP  PR  PS  IM  OM  LE
  MD    .   .   .   .   .   .   .   .   .   .
  SQ    X   .   .   .   .   .   .   .   .   .
  SR    X   X   .   .   .   .   .   .   .   .
 DSP    X   .   .   .   .   .   .   .   .   .
  SP    X   .   X   X   .   .   .   X   .   .
  PR    X   X   .   .   X   .   .   .   .   .
  PS    X   .   .   .   X   X   .   X   .   .
  IM    X   .   .   .   .   X   X   .   .   .
  OM    X   .   .   .   .   .   .   X   .   X
  LE    X   .   .   .   .   .   .   .   X   .

Marks above diagonal (feedback): [('SP', 'IM'), ('PS', 'IM'), ('OM', 'LE')]

Propagation cost: 0.600

Cap   FanIn FanOut  ChangeReach
MD        0      9            9
SQ        1      2            7
SR        2      1            6
DSP       1      1            6
SP        4      2            5
PR        3      2            5
PS        4      1            5
IM        3      3            5
OM        3      1            1
LE        2      1            1

Marks: 23
Cost, singleton clusters: 230
Cost, proposed modules  : 151
```

#### Interpretation

| Finding | Observation | Architecture Decision |
| --- | --- | --- |
| Two coupled blocks | {SP, PR, PS, IM} is a planning-to-execution loop. {OM, LE} is an order-promise and fulfillment loop. | Design and fund each block as a unit with a shared data model and joint ownership. Do not sequence the members independently. |
| Feedback marks within blocks | Three marks fall above the diagonal under this ordering. This ordering is not guaranteed to minimize feedback, since that is the NP-hard feedback arc set problem. | Tear the weakest marks using planning assumptions, frozen horizons, or buffers; keep the strongest as explicit iteration cycles. |
| Master Data Management as a bus | Fan-out of 9 and change reach of 9: every other capability depends on it, directly or indirectly. | Build it first and standardize its interfaces. This agrees with its top priority score of 15 in the gap-weighted ranking. |
| Supplier Qualification and Supply Risk Monitoring | Both feed the planning block and sit early in the sequence. | Complete them before the planning block's tier-facing features. |
| Order Management and Logistics Execution | Change reach of 1 each: their only dependents are each other. | They can be changed with limited blast radius outside their own block. |
| Propagation cost of 0.600 | On average, 60% of capability pairs (including each element with itself) are connected by a dependency path. | Use as a baseline. Re-measure after decoupling efforts and compare, rather than relying on an absolute threshold. |
| Clustering cost 230 → 151 | Grouping into four modules reduces the simplified coordination cost. | Use modules as the basis for team and partner assignment. Validate with domain experts, since the simplified metric does not penalize oversized clusters. |

---

### Combining Capability Maps and DSMs

The two views answer complementary questions. A practical integration is to adjust the gap-weighted priority by the structural impact of each capability:

$$P'_i = P_i \left(1 + \beta \frac{CR_i}{n-1}\right)$$

where $CR_i$ is the change reach from the DSM, $n$ is the number of capabilities, and $\beta \ge 0$ is a tuning factor chosen by stakeholders. [Inference: this adjustment is a heuristic for illustrating how structure can influence priorities; it is not a standardized method.]

| Situation | Capability Map Signal | DSM Signal | Combined Guidance |
| --- | --- | --- | --- |
| Foundational gap | High priority score | High fan-out, high change reach | Invest first; establish interface standards |
| Isolated gap | High priority score | Low change reach, few dependencies | Can be delivered independently as a quick win |
| Trapped capability | Moderate score | Member of a coupled block | Bundle with block partners; avoid solo investment |
| Dependent on immature provider | High target maturity | Providers have large gaps | Sequence provider improvements before consumer targets |
| Mature but coupled | No gap | High propagation role | Protect with change control; avoid risky changes |

**Sequencing rule of thumb:** use the partitioned order of the DSM as the default delivery order (providers before consumers), invest in coupled blocks as bundles, and use the heat map to decide which blocks or standalone capabilities come first within that order.

---

### Data Sources and Tooling

| Source | Used For | Caveat |
| --- | --- | --- |
| Stakeholder workshops and interviews | Capability definitions, maturity ratings, dependency judgments | Subject to bias; calibrate with multiple raters |
| Process models and value streams | Capability identification and realization links | May be outdated or inconsistent in granularity |
| Application and interface inventories, API gateway and integration logs | Application and data dependencies | Technical coupling may not equal business dependency |
| ERP vendor master and purchase order data | Tier 1 relationships | Usually does not reveal sub-tier relationships |
| Bill of materials, supplier disclosures, or third-party network data | Sub-tier mapping | Coverage and accuracy vary; treat as partially verified [Unverified coverage] |
| KPIs from planning and execution systems | Performance attributes | Definitions must be aligned across partners |

Tooling can be as simple as a spreadsheet (a matrix with conditional formatting) or a script using a graph library for reachability and strongly connected components. Enterprise architecture repositories support capability modeling and DMM-style matrices, and dedicated DSM tools and community resources exist. [Verify current tool availability and features before selection.]

---

### Governance and Maintenance

- **Model ownership:** assign a steward for the capability map and a steward for each DSM so that definitions and conventions stay consistent.
- **Change control:** record rationale for changes to capability definitions, levels, and dependency marks.
- **Refresh cadence:** capability definitions change slowly (annual review is common), while assessments and dependency matrices may need more frequent updates after major programs, mergers, or supplier changes.
- **Calibration:** use consistent rating guides and examples for each maturity level, and review ratings across tiers with the same rubric.
- **Confidentiality in multi-tier settings:** partners may not share detailed capability or dependency data. Define what is shared, at what aggregation level, and under what agreements. Aggregated views (for example, tier-level maturity) can often be shared when detailed internal DSMs cannot.
- **Traceability:** link each capability to owners, processes, applications, data, and initiatives so that impact analysis remains possible.

---

### Common Pitfalls and Anti-Patterns

- **Capabilities disguised as processes or departments:** verbs and org-chart labels make the map unstable and reorganization-dependent.
- **Inconsistent granularity:** mixing "Procurement" with "Purchase Order Approval Limits" at the same level makes heat maps misleading.
- **Heat maps without decisions:** coloring capabilities without tying them to investment, sourcing, or risk choices wastes effort.
- **Averaged maturity across tiers:** a single rating hides the capability cliff between OEM and lower tiers.
- **Uncalibrated self-assessment:** ratings drift upward without shared definitions and evidence.
- **Overly dense DSMs:** marking every conceivable interaction makes the matrix uninformative. Define clear criteria for what counts as a dependency.
- **Mixing dependency semantics:** combining information, material, and financial dependencies in a single binary matrix without distinction obscures their different implications. Use separate matrices or typed marks.
- **Over-reading metrics:** propagation cost, clustering cost, and fan-in/out depend on the input matrix and algorithm parameters. Use them for comparison and discussion, not as precise truth.
- **Ignoring time:** dependencies may change with product mix, season, or supplier changes. Date-stamp matrices and revisit them.

**Disclaimer on behavior.** Algorithm results depend on the chosen conventions, scoring scales, tie-breaking rules, and input data. Results, maturity interpretations, and tool behavior may vary across implementations and organizations. Validate outputs with domain experts before using them for investment or contractual decisions.

---

**Conclusion**

Capability mapping provides a stable, organization-neutral description of what a supply chain must be able to do, and where each tier stands relative to target maturity. Design Structure Matrices reveal how elements depend on one another, where coupled blocks and feedback loops force joint design, and which elements act as buses whose change affects many others. Together they let architects prioritize by value and gap while sequencing by dependency, bundle coupled capabilities, standardize bus-like interfaces, and plan realistic capability uplift across tiers. Their reliability depends on disciplined definitions, consistent granularity, explicit conventions, and ongoing governance.

**Related Topics**

- Value stream mapping and its relationship to capability models
- Business capability modeling in ArchiMate and capability-based planning
- Multi-tier visibility and supplier network mapping
- Modularity theory, interface standardization, and architecture patterns (hub, bus, hierarchy)
- Product architecture DSMs and modular sourcing decisions
- Application integration rationalization using integration DSMs
- Cascading disruption analysis using dependency networks
- Master data management and data ownership matrices (CRUD, RACI)
- Capability maturity models and calibration methods
- Investment portfolio prioritization and roadmapping from capability gaps
- Architecture governance and impact analysis in model repositories