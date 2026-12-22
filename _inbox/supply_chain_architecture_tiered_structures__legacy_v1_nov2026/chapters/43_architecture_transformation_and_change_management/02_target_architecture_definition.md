## Target Architecture Definition


### Purpose and Scope

**Target Architecture Definition (TAD)** is the disciplined specification of the future-state supply chain architecture. It describes how the network, tiered supplier structure, processes, applications, data, integration, organization, and governance should be arranged to meet strategic objectives within stated constraints. The output is a coherent, testable, version-controlled design that the transformation program builds toward. It is not a wish list or a technology shopping list.

Three related concepts are needed to place TAD correctly:

- A **Current State Assessment** is the evidence-based diagnosis of how the supply chain actually operates today. It produces a frozen as-is baseline of structure, performance, risk, and maturity.
- A **gap analysis** compares that baseline against the desired future state to identify the capability, structural, and performance differences that must be closed.
- A **Tier-N supplier** sells to a Tier-(N-1) supplier. Tier 1 suppliers sell directly to the focal company, Tier 2 to Tier 1, and so on.

| Aspect | What TAD does | What TAD does not do |
| --- | --- | --- |
| Direction | Defines where the supply chain should go and why | Re-diagnose the as-is state |
| Level | Specifies structures, capabilities, standards, and rules | Specify project plans, sprint backlogs, or vendor contracts |
| Time | Defines the end state and intermediate transition states | Guarantee delivery dates, which belong to the roadmap |
| Constraint | Balances ambition with cost, risk, regulation, and organizational capacity | Optimize a single metric at the expense of others |

**Key Points**

- A target architecture is justified by traceable requirements. Every major design element should map to a strategic driver, a gap, or a constraint.
- The target is expressed in several views (network, process, application, data, integration, organization), and the views must be mutually consistent.
- Tiered structure is a first-class design object. The design must say how many tiers are actively governed, how visibility and control extend to each, and where redundancy is real rather than apparent.
- The definition includes **transition architectures**, because most organizations cannot move from the baseline to the end state in one step.

### Definition Workflow

TAD is iterative. Option evaluation commonly exposes weak requirements or unrealistic constraints, which sends the team back to option generation.

```mermaid
flowchart TD
    A["Strategy and Business Drivers"] --> D["Architecture Principles and Requirements"]
    B["As-Is Baseline and Gap Inputs"] --> D
    C["Constraints: Regulation, Risk Appetite, Budget, Capacity"] --> D
    D --> E["Generate Architecture Options"]
    E --> F["Evaluate: Scoring, Scenarios, Optimization, Business Case"]
    F --> G{"Preferred option meets thresholds?"}
    G -- No --> E
    G -- Yes --> H["Detail Target Views: Network, Process, Application, Data, Integration, Organization"]
    H --> I["Define Transition Architectures"]
    I --> J["Architecture Review and Approval"]
    J --> K["Baseline the Target Architecture and Hand Off to Roadmap"]
```

| Step | Activities | Outputs |
| --- | --- | --- |
| 1. Establish vision and principles | Translate strategy into an architecture vision and guiding principles | Vision statement, principles catalog |
| 2. Derive requirements | Convert drivers and gaps into functional, quality, and constraint requirements | Requirements register with traceability |
| 3. Generate options | Create three to five structurally distinct candidate architectures | Option descriptions, assumptions |
| 4. Evaluate options | Score, model, stress-test, and cost the options | Evaluation report, sensitivity analysis |
| 5. Select and detail | Elaborate the preferred option across all domains | Target views, building blocks |
| 6. Define transitions | Design intermediate plateaus and gating criteria | Transition architectures |
| 7. Review and baseline | Obtain architecture board approval and publish a versioned baseline | Approved target architecture |

### Inputs and Preconditions

A target definition is only as sound as its inputs. Confirm each of these before design begins.

| Input | Content | Why it matters |
| --- | --- | --- |
| Strategic direction | Growth plans, service promises, margin goals, sustainability commitments | Sets what the architecture must enable |
| As-is baseline | Network map with confidence ratings, KPI baseline, maturity scores, pain-point register | Defines the starting point and quantifies gaps |
| Customer and market requirements | Delivery speed, customization, regulatory traceability expectations | Drives service and flexibility design |
| Risk appetite | Tolerance for disruption, concentration, and geopolitical exposure | Bounds how lean or redundant the design can be |
| Regulatory landscape | Trade, due-diligence, product-traceability, and data-protection obligations | Creates non-negotiable constraints. Obligations are jurisdiction- and version-dependent, so verify them with legal counsel. |
| Financial envelope | Investment capacity, expected payback thresholds | Limits scope and sequencing |
| Organizational capacity | Skills, change appetite, available program resources | Determines how much change can be absorbed |
| Existing commitments | Contracts, long-term supplier agreements, in-flight projects | Creates dependencies and lock-ins |

### Architecture Principles

**Architecture principles** are durable rules that guide design decisions and resolve disputes. A well-formed principle has a statement, a rationale, and implications. Principles without implications are slogans.

| Principle | Statement | Typical implication |
| --- | --- | --- |
| Visibility proportional to criticality | Supplier visibility depth follows item criticality and risk, not uniform effort | Critical items are mapped to Tier 3 or deeper, and non-critical items stop at Tier 1 |
| No hidden single points of failure | Redundancy is counted at the level of distinct upstream legal entities and locations | Dual sourcing is validated by ancestor analysis, not by supplier count |
| Single source of truth for master data | Each master data entity has one authoritative source and one accountable owner | Supplier, item, and location golden records are governed centrally |
| Standards over bespoke interfaces | Use open or industry standards for partner integration where practical | Reduces onboarding effort for sub-tier partners |
| Design for tiered integration | Integration channels are matched to supplier capability | Tier 1 uses APIs or EDI, and lower tiers use lightweight portal or mobile channels |
| Risk-based buffering | Inventory and capacity buffers are placed where they decouple the most variability | Decoupling points are explicit and measured |
| Compliance by design | Traceability and due-diligence data are captured at source | Declarations are collected during onboarding, not retrofitted |
| Modularity and replaceability | Capabilities are loosely coupled so components can change independently | Avoids lock-in to a single platform or supplier |
| Data ownership and consent | Shared supplier data follows explicit agreements | Contracts specify what is shared, with whom, and for what purpose |

Example principle record:

```yaml
principle_id: AP-02
name: No hidden single points of failure
statement: >
  Redundancy for critical items is valid only when alternative sources
  have no shared upstream legal entity or site in the first three tiers.
rationale: >
  Apparent dual sourcing that converges on a common upstream node
  provides little protection against that node's failure.
implications:
  - Qualification of alternates requires sub-tier declarations.
  - Network analytics must compute shared ancestors for each critical item.
  - Exceptions require architecture board approval and a time-bound plan.
owner: Supply Chain Architecture Authority
review_cycle: annual
```

### From Strategy to Requirements

#### Strategy-to-Capability Translation

Strategic goals must be converted into capabilities the architecture can deliver and measure.

| Strategic driver | Required capability | Architecture implication |
| --- | --- | --- |
| Resilience to disruption | Early detection, alternate sourcing, fast recovery | Multi-tier visibility, qualified alternates, tested response playbooks |
| Faster delivery | Shorter lead times, regional fulfillment | Regionalized nodes, tier compression, postponement |
| Cost competitiveness | Total landed cost optimization | Network optimization, supplier consolidation where risk permits |
| Regulatory compliance | End-to-end traceability and evidence | Sub-tier declarations, auditable data lineage |
| Sustainability targets | Emissions and due-diligence visibility | Supplier-level data capture, environmental attributes on edges |
| Product customization | Flexible, modular supply base | Modular Tier 1 integrators, late-stage differentiation |

#### Supply Chain Segmentation

One architecture rarely fits all products. **Segmentation** assigns different structural postures to product or item classes. A common supplier-side tool is the **Kraljic matrix**, which classifies purchased items by profit impact and supply risk into four segments.

| Segment | Profile | Target structural posture |
| --- | --- | --- |
| Strategic | High impact, high risk | Partnership model, Tier 2-3 visibility, qualified alternates, joint planning |
| Bottleneck | Low impact, high risk | Secure supply through buffers, longer contracts, alternate qualification, sub-tier mapping |
| Leverage | High impact, low risk | Competitive sourcing, multi-source at Tier 1, light sub-tier visibility |
| Non-critical | Low impact, low risk | Simplify and consolidate, catalog buying, minimal visibility |

#### Requirement Types

| Type | Examples |
| --- | --- |
| Functional | Capture sub-tier declarations at onboarding. Raise alerts when a Tier 2 site changes status. |
| Quality attributes | Resilience, scalability, latency, auditability, security, usability |
| Constraints | Data residency rules, existing contractual commitments, budget limits |
| Transition | Coexistence with legacy interfaces during migration, supplier onboarding waves |

Maintain a **requirements traceability matrix** linking each requirement to its driver, the design elements that satisfy it, and the test or KPI that verifies it.

#### Target KPI Setting

Targets express the required performance of the future state. Each target is set against the frozen as-is baseline. All values below are hypothetical and shown only to illustrate form.

| KPI | Baseline (illustrative) | Target (illustrative) | Horizon | Verification |
| --- | --- | --- | --- | --- |
| OTIF at Tier 1 | 86 percent | 94 percent | Transition 3 | Weekly measurement from receipts |
| Tier 2 visibility, critical items | 50 percent | 90 percent | Transition 2 | Mapping coverage report |
| Critical items with fewer than two independent sources | 35 percent | Under 10 percent | Transition 3 | Ancestor analysis |
| Supplier master duplicate rate | 6 percent | Under 1 percent | Transition 1 | Data quality scan |
| Critical nodes with $TTS \ge TTR$ | 60 percent | 100 percent | Transition 3 | Exposure model |
| Cash-to-cash cycle | 70 days | 55 days | Transition 3 | Finance reporting |

Targets should be specific, measurable, owned, and time-phased. Where benchmarks are used, state the benchmark source and peer group.

### Architecture Frameworks and Views

Frameworks provide structure and vocabulary. They are aids and not substitutes for judgment.

| Framework | Contribution to TAD |
| --- | --- |
| TOGAF Architecture Development Method (ADM) | Phased method covering vision, business, information systems, technology, opportunities, and migration planning. It distinguishes **Architecture Building Blocks** (what capability is needed) from **Solution Building Blocks** (what implements it). |
| ArchiMate | Modeling language from The Open Group for expressing business, application, and technology layers and their relationships |
| Zachman Framework | Classification schema that helps verify that all perspectives and questions (what, how, where, who, when, why) are covered |
| SCOR | Reference model from ASCM for supply chain processes and metrics. The classic version groups processes into Plan, Source, Make, Deliver, Return, and Enable, and the later digital standard adds Orchestrate. The version in use varies by organization. |

#### Required Target Views

| View | Describes | Key artifacts |
| --- | --- | --- |
| Network and tier structure | Nodes, tiers, flows, regional configuration, sourcing posture | Target network model, sourcing strategy by segment |
| Process | End-to-end flows, ownership, handoffs | Process catalog, decision rights |
| Application | Capabilities and the systems that realize them | Capability map, application portfolio |
| Integration | Interfaces, channels, protocols, events | Integration matrix, event catalog |
| Data | Entities, ownership, quality rules, lineage | Canonical data model, data governance model |
| Technology infrastructure | Hosting, security, platforms | Platform standards |
| Organization and governance | Roles, decision rights, operating model | Target operating model, RACI |
| Risk and compliance | Controls, resilience mechanisms | Control framework, resilience requirements |

### Tiered Network Structure Design

This is the distinguishing design domain for tiered supply chains. It answers how the tiers should be arranged, who controls them, and how deeply the focal company engages.

#### Structural Archetypes

| Archetype | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Traditional pyramid | Focal company manages Tier 1 only, and Tier 1 manages its own suppliers | Low governance effort, clear accountability | Opaque sub-tiers, hidden convergence | Stable, low-risk categories |
| Directed-buy or controlled sub-tier | Focal company nominates or contracts critical sub-tier sources directly | Control of critical inputs, stronger leverage | Higher coordination effort, shifted liability questions | Scarce or specification-critical materials |
| System-integrator or tier compression | Fewer, larger Tier 1 integrators take responsibility for modules | Fewer interfaces, simplified governance | Concentration in integrators, reduced direct visibility | Modular products with mature integrators |
| Regionalized multi-hub | Parallel regional supply bases serve regional demand | Shorter lead times, lower geographic concentration | Duplicated qualification, possibly higher unit cost [Inference: effect depends on lane and labor economics] | High-disruption or tariff-exposed products |
| Ecosystem or network platform | Shared platform links many tiers with common data and collaboration | Broad visibility, faster partner onboarding | Governance complexity, data-sharing and confidentiality concerns | Industries with shared compliance obligations |
| Vertical integration of critical steps | Focal company internalizes selected upstream stages | Maximum control | Capital-intensive, reduced flexibility | Strategic proprietary processes |

Archetypes are not mutually exclusive. A target architecture often applies different archetypes to different segments.

#### Key Structural Decisions

| Decision | Options | Design considerations |
| --- | --- | --- |
| Governed tier depth | Tier 1 only, Tier 1-2, Tier 1-3 or deeper for critical items | Cost of visibility versus risk reduction |
| Contractual reach | Flow-down clauses, direct sub-tier agreements, audit rights | Legal enforceability varies by jurisdiction |
| Make versus buy | Insource, outsource, co-develop | Strategic differentiation, capability, capital |
| Source count and diversity | Single, dual, multi-source, with geographic and entity diversity | Counted at the distinct upstream-entity level |
| Regional configuration | Global, regionalized, hybrid | Lead time, tariffs, hazard exposure, labor and logistics cost |
| Inventory decoupling points | Where buffers sit in the network | Placed where variability and lead time are highest |
| Flexibility mechanisms | Postponement, capacity reservations, qualified surge suppliers | Option cost versus expected disruption loss |

Illustration of a structural change from a single-path, opaque pyramid to a dual-path structure with shared visibility.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-labelledby="tad1">
<title id="tad1">As-Is vs Target Tier Structure (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1f2937">As-Is vs Target Tier Structure (svg_diagram)</text>
<rect x="15" y="38" width="420" height="345" rx="8" fill="#f9fafb" stroke="#d1d5db" />
<rect x="465" y="38" width="420" height="345" rx="8" fill="#f9fafb" stroke="#d1d5db" />
<text x="225" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">As-Is: Single Paths, Opaque Sub-Tiers</text>
<text x="675" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Target: Dual Paths, Shared Visibility</text>
<g stroke="#6b7280" stroke-width="1.5">
<line x1="120" y1="150" x2="225" y2="103" />
<line x1="225" y1="150" x2="225" y2="103" />
<line x1="330" y1="150" x2="225" y2="103" />
<line x1="95" y1="225" x2="120" y2="150" />
<line x1="185" y1="225" x2="120" y2="150" />
<line x1="280" y1="225" x2="225" y2="150" />
<line x1="365" y1="225" x2="330" y2="150" />
<line x1="140" y1="300" x2="95" y2="225" />
<line x1="140" y1="300" x2="185" y2="225" />
<line x1="555" y1="150" x2="675" y2="103" />
<line x1="635" y1="150" x2="675" y2="103" />
<line x1="715" y1="150" x2="675" y2="103" />
<line x1="795" y1="150" x2="675" y2="103" />
<line x1="515" y1="225" x2="555" y2="150" />
<line x1="595" y1="225" x2="555" y2="150" />
<line x1="595" y1="225" x2="635" y2="150" />
<line x1="675" y1="225" x2="635" y2="150" />
<line x1="675" y1="225" x2="715" y2="150" />
<line x1="755" y1="225" x2="715" y2="150" />
<line x1="755" y1="225" x2="795" y2="150" />
<line x1="835" y1="225" x2="795" y2="150" />
<line x1="515" y1="300" x2="515" y2="225" />
<line x1="595" y1="300" x2="595" y2="225" />
<line x1="675" y1="300" x2="675" y2="225" />
<line x1="755" y1="300" x2="755" y2="225" />
<line x1="835" y1="300" x2="835" y2="225" />
</g>
<g stroke="#9ca3af" stroke-width="1.5" stroke-dasharray="4 3">
<line x1="280" y1="300" x2="280" y2="225" />
<line x1="365" y1="300" x2="365" y2="225" />
</g>
<rect x="175" y="73" width="100" height="30" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="225" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">OEM</text>
<rect x="625" y="73" width="100" height="30" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="675" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">OEM</text>
<g font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#111827">
<circle cx="120" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="120" y="154">A</text>
<circle cx="225" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="225" y="154">B</text>
<circle cx="330" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="330" y="154">C</text>
<circle cx="95" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="95" y="229">D</text>
<circle cx="185" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="185" y="229">E</text>
<circle cx="280" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="280" y="229">F</text>
<circle cx="365" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="365" y="229">G</text>
<circle cx="140" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="140" y="304">H</text>
<circle cx="555" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="555" y="154">W1</text>
<circle cx="635" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="635" y="154">W2</text>
<circle cx="715" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="715" y="154">E1</text>
<circle cx="795" cy="150" r="18" fill="#dbeafe" stroke="#2563eb" stroke-width="2" /><text x="795" y="154">E2</text>
<circle cx="515" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="515" y="229">K</text>
<circle cx="595" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="595" y="229">L</text>
<circle cx="675" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="675" y="229">M</text>
<circle cx="755" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="755" y="229">N</text>
<circle cx="835" cy="225" r="18" fill="#fef3c7" stroke="#d97706" stroke-width="2" /><text x="835" y="229">O</text>
<circle cx="515" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="515" y="304">P</text>
<circle cx="595" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="595" y="304">R</text>
<circle cx="675" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="675" y="304">S</text>
<circle cx="755" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="755" y="304">U</text>
<circle cx="835" cy="300" r="18" fill="#fee2e2" stroke="#dc2626" stroke-width="2" /><text x="835" y="304">V</text>
</g>
<g font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#6b7280">
<circle cx="280" cy="300" r="18" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="4 3" /><text x="280" y="306">?</text>
<circle cx="365" cy="300" r="18" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="4 3" /><text x="365" y="306">?</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#374151">
<text x="22" y="154">Tier 1</text>
<text x="22" y="229">Tier 2</text>
<text x="22" y="304">Tier 3</text>
</g>
<rect x="25" y="335" width="400" height="28" rx="5" fill="#e5e7eb" stroke="#9ca3af" />
<text x="225" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Email, spreadsheets, EDI for Tier 1 only</text>
<rect x="475" y="335" width="400" height="28" rx="5" fill="#d1fae5" stroke="#059669" />
<text x="675" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Control tower and shared data layer (critical items, Tier 1 to Tier 3)</text>
<text x="450" y="407" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">As-is: both Tier 2 sources of A converge on Tier 3 node H, and other Tier 3 suppliers (dashed) are unmapped.</text>
<text x="450" y="427" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Target: each Tier 1 integrator has two Tier 2 paths with distinct, mapped upstream roots and shared visibility.</text>
</svg>

### Quantitative Design Methods

#### Network and Sourcing Optimization

A mixed-integer linear program is a standard formulation for choosing which supply nodes to activate and how to allocate flows. Let $J$ be the set of candidate supply nodes (suppliers or sites) and $K$ the set of demand nodes. Let $f_j$ be the fixed annual cost of operating node $j$, $c_{jk}$ the unit landed cost from $j$ to $k$, $d_k$ the demand at $k$, and $Q_j$ the capacity of $j$. The variables are $y_j \in \{0,1\}$ (node $j$ is active) and $x_{jk} \ge 0$ (flow from $j$ to $k$).

$$\min \sum_{j \in J} f_j y_j + \sum_{j \in J}\sum_{k \in K} c_{jk} x_{jk}$$



$$\sum_{j \in J} x_{jk} = d_k \quad \forall k \in K$$



$$\sum_{k \in K} x_{jk} \le Q_j y_j \quad \forall j \in J$$



$$x_{jk} \le \alpha \, d_k \, y_j \quad \forall j \in J, k \in K$$

The parameter $\alpha$ (for example 0.7) caps the share of any demand node's volume served by one source. Because $1/\alpha > 1$, it forces at least two active sources per demand node. Additional constraints can cap the share served from any one region or require sources to have disjoint upstream ancestors. The last requirement needs mapped sub-tier data as an input. The model is only as reliable as its cost, capacity, and failure-probability estimates, and results vary with those inputs.

#### Common-Cause Failure in Dual Sourcing

Suppose each of two sources fails independently with probability $p$ over a planning period, and a common upstream cause affecting both occurs with probability $q$. The probability that both are unavailable is:

$$P_{both} = q + (1-q)\,p^2$$

With $p = 0.05$ and $q = 0.03$, independence alone suggests $p^2 = 0.0025$, while the common-cause model gives about $0.0324$, roughly 13 times higher. This is a simplified model (a single common cause, independent residual failures), but it shows why the architecture counts redundancy at the level of distinct upstream entities and not at the supplier count.

#### Time-to-Recover and Time-to-Survive

**Time-to-Recover (TTR)** is the time for a node to return to full function after a disruption. **Time-to-Survive (TTS)** is how long the supply chain can match supply to demand after a node fails, given inventory and alternates. A node is a priority exposure when $TTR > TTS$. A target-state requirement is typically $TTS \ge TTR$ at all critical nodes, achieved through buffers, alternates, or faster recovery.

#### Buffer Placement and Safety Stock

For a decoupling point, a common safety stock approximation under independent demand and lead-time variability is:

$$SS = z\sqrt{\bar{L}\,\sigma_d^2 + \bar{d}^2\,\sigma_L^2}$$

where $z$ is the service factor for the target service level, $\bar{L}$ is mean lead time, $\sigma_d$ is demand standard deviation per period, $\bar{d}$ is mean demand per period, and $\sigma_L$ is the lead-time standard deviation. It assumes approximately normal, independent variability, which can be violated by correlated disruptions.

#### Business Case and Risk-Adjusted Value

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

where $B_t$ and $C_t$ are benefits and costs in period $t$ and $r$ is the discount rate. Resilience benefits are expected-loss reductions:

$$E[L] = \sum_{s} P_s \, I_s$$

where $P_s$ is the probability of disruption scenario $s$ and $I_s$ is its impact. Scenario probabilities are usually uncertain, so present ranges and sensitivities instead of a single point estimate.

### Process Architecture

Target processes should use a common reference vocabulary and be specified by owner, trigger, inputs, outputs, systems, and decision rights.

| Process | Target pattern | Design notes |
| --- | --- | --- |
| Integrated planning | Planning cycle that incorporates supplier capacity and inventory signals beyond Tier 1 | Define signal frequency and confidentiality rules |
| Supplier onboarding and qualification | Sub-tier declarations and certifications are mandatory for critical categories | Standard questionnaire, evidence validation, re-certification cadence |
| Multi-tier visibility and event management | Shared milestone and status events with exception thresholds | Event catalog, alert routing, ownership |
| Disruption response | Predefined triggers, playbooks, and escalation paths | Decision rights, rehearsed scenarios |
| Supplier development | Capability-building programs for sub-tier partners | Prioritized by criticality and gap size |
| Sustainability and compliance due diligence | Evidence captured and refreshed at source | Auditable records, supplier attestations |
| Change and exception management | Controlled changes to approved sources and BOMs | Approvals, qualification evidence, impact assessment |

### Application, Integration, and Technology Architecture

#### Capability-Based Application View

Define the capabilities first and then map them to systems. This avoids selecting products before requirements are understood.

| Capability | Building block (vendor-neutral) | Notes |
| --- | --- | --- |
| Supplier information and risk | Supplier relationship and risk management | Holds golden supplier records, scorecards, risk signals |
| Sourcing and contracting | Source-to-pay suite | Clause libraries including flow-down terms |
| Planning | Integrated planning and optimization | Consumes multi-tier signals |
| Execution | Warehouse, transportation, manufacturing execution | Emits events to the shared data layer |
| Visibility | Control tower | Aggregates events, computes exposure, routes alerts |
| Network analytics | Network modeling and digital twin | Scenario analysis and optimization |
| Partner connectivity | B2B gateway and API management | Protocol mediation, partner onboarding |
| Master data | Master data management | Identity resolution, stewardship workflows |

Selection should follow a documented build, buy, or partner decision. Capabilities of specific products vary by version and configuration, so verify against current documentation during selection.

#### Integration Matrix by Tier

Integration channels should match each partner's capability and the criticality of the data.

| Partner group | Channel | Data exchanged | Latency expectation |
| --- | --- | --- | --- |
| Critical Tier 1 | API-first, with EDI fallback | Orders, advance shipment notices, inventory and capacity positions, quality alerts | Near real time |
| Standard Tier 1 | EDI or managed file transfer | Orders, confirmations, invoices | Batch, intraday |
| Critical Tier 2+ | Lightweight portal or mobile declaration, or delegated through Tier 1 | Status, capacity, certification, location changes | Event-driven or scheduled |
| Non-critical Tier 2+ | None beyond Tier 1 attestations | Periodic declarations | Periodic |

Common industry standards include EDI X12 and UN/EDIFACT for transactional messages, REST-style APIs for real-time exchange, and GS1 identifiers and the EPCIS event standard for product-movement events. Adoption levels differ across industries and regions.

Example target integration specification:

```yaml
integration_standard:
  critical_tier_1:
    pattern: api-first
    fallback: edi
    events: [asn, inventory-position, capacity-declaration, quality-alert]
    latency_target: near-real-time
    monitoring: end-to-end, with error-rate alerts
  standard_tier_1:
    pattern: edi-or-sftp
    latency_target: intraday
  critical_tier_2_plus:
    pattern: portal-or-mobile
    delegation: via-tier-1-permitted
    events: [site-status, capacity-declaration, certification-update]
    cadence: event-driven-or-monthly
  non_critical:
    pattern: tier-1-attestation
    cadence: annual
```

#### Architectural Styles

- **Event-driven integration** lets execution systems publish status changes to subscribers, so the control tower and planning tools receive them without point-to-point coupling.
- **API-led connectivity** exposes capabilities through managed interfaces, which supports reuse and controlled partner access.
- **Canonical data model** reduces the number of translations when many internal and partner formats exist.

### Data Architecture

#### Canonical Entities

| Entity | Key attributes | Identity approach |
| --- | --- | --- |
| Legal entity | Legal name, parent, registration, status | Legal Entity Identifier (LEI, ISO 17442) where available, plus internal ID |
| Site | Address, coordinates, capacity, certifications | Global Location Number (GLN) or internal ID |
| Item and material | Description, BOM level, criticality, regulatory class | Internal item ID plus standard product identifiers |
| Relationship (edge) | Item, annual volume, lead time, mode, sole-source flag, contract status | Composite key of source, destination, and item |
| Event | Type, timestamp, location, reference | Event ID with standard type taxonomy |
| Declaration | Declarant, subject, evidence, validity period, confidence | Declaration ID |

#### Data Governance Requirements

- **Golden record and ownership.** Each entity has one authoritative source and a named data owner. Stewards resolve duplicates and conflicts.
- **Confidence tagging.** Every node and edge carries a confidence attribute: confirmed, declared, or inferred. Downstream analytics must propagate it.
- **Quality service levels.** Define thresholds for completeness, accuracy, consistency, timeliness, and uniqueness, with measurement and remediation owners.
- **Lineage and auditability.** Compliance evidence must be traceable to its origin and timestamp.
- **Sharing agreements.** Sub-tier data sharing raises confidentiality, data-protection, and competition-law questions. Legal review should precede any cross-company data exchange design.

### Organization and Governance

#### Target Operating Model Options

| Model | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Centralized | One global team owns architecture, sourcing strategy, and visibility | Consistency, scale | Slow response, limited local fit |
| Federated | Regions own execution under common standards | Local adaptability | Divergence, duplicated tooling |
| Hybrid | Central standards and platforms, regional execution | Balance of control and speed | Requires clear decision rights |

#### Roles

| Role | Responsibility |
| --- | --- |
| Supply chain architecture authority | Owns principles, target architecture baseline, exception decisions |
| Category and tier governance leads | Own sourcing posture and sub-tier requirements per segment |
| Control tower team | Operates monitoring, alerting, and exposure analytics |
| Data stewards | Maintain master data quality and resolve identity conflicts |
| Supplier development managers | Build sub-tier capability and monitor compliance |
| Architecture review board | Approves changes and exceptions to the target baseline |

#### Decision Rights Example

| Decision | Architecture authority | Category lead | Control tower | Legal | Executive sponsor |
| --- | --- | --- | --- | --- | --- |
| Change governed tier depth for a category | A | R | C | C | I |
| Approve a new critical source | C | A | C | C | I |
| Approve sub-tier data sharing design | C | C | C | A | I |
| Approve deviation from a principle | A | C | I | C | R |
| Approve target baseline | R | C | C | C | A |

(A = accountable, R = responsible, C = consulted, I = informed.)

#### Supplier Governance Instruments

Typical instruments include flow-down clauses requiring Tier 1 suppliers to impose equivalent obligations on their suppliers, audit and information-access rights, codes of conduct, declaration obligations, and incentives for data sharing. Enforceability varies by jurisdiction and contract structure, so legal counsel should validate the wording.

### Risk, Compliance, and Resilience Design

The target architecture should specify controls, not only intent.

| Risk area | Target control | Verification |
| --- | --- | --- |
| Single points of failure | Disjoint-ancestor sourcing for critical items | Ancestor analysis passes for all critical items |
| Recovery capacity | $TTS \ge TTR$ at critical nodes | Exposure model recalculated at each review |
| Geographic concentration | Limits on share of volume per country or hazard zone | Concentration report |
| Financial fragility | Monitoring of supplier financial indicators with escalation triggers | Alert thresholds tested |
| Cyber and information | Segmented partner access, least-privilege integration, monitoring | Security assessment |
| Regulatory | Compliance by design, with evidence at source | Audit sampling |
| Change risk | Controlled qualification and change processes | Change audit |

**Scenario stress testing.** Test each candidate against defined scenarios, for example the loss of a Tier 3 site, a port closure, a regional tariff change, or a demand surge. Measure service level, cost, and recovery time under each. Scenario results depend on modeling assumptions and should be presented with ranges.

### Option Generation and Evaluation

#### Generating Options

Create options that differ structurally, not just in tuning. Typical option families are:

1. Evolve the current structure with improved visibility
2. Consolidate into fewer, larger Tier 1 integrators
3. Regionalize into parallel supply hubs
4. Hybrid by segment (different archetypes for different segments)

Also include a **do-minimum** reference option, because it is the true alternative against which benefits are measured.

#### Evaluation Criteria

| Criterion | Measure |
| --- | --- |
| Cost | Total landed cost, investment, run cost |
| Resilience | Exposure reduction, TTS versus TTR, scenario performance |
| Visibility | Coverage by tier for critical items |
| Sustainability and compliance | Evidence completeness, emissions visibility |
| Feasibility | Delivery complexity, organizational readiness, dependency risk |
| Flexibility | Ability to adapt to demand, product, or regulatory change |

#### Weighted Scoring

$$S_o = \sum_{c=1}^{m} w_c \, s_{o,c} \quad \text{where} \quad \sum_{c=1}^{m} w_c = 1$$

Here $S_o$ is the overall score of option $o$, $w_c$ is the weight of criterion $c$, and $s_{o,c}$ is the option's score on that criterion. Agree on weights with the sponsor before scoring, then test sensitivity.

#### Worked Example

**Example**

A fictional electronics manufacturer evaluates three target architecture options and then checks how a shift in priorities changes the ranking. It also quantifies the effect of a common upstream cause on dual-source reliability. Scores use a 1 to 5 scale where 5 is best. The script is plain Python with no external dependencies.

```python
criteria_weights = {
    "cost": 0.25,
    "resilience": 0.30,
    "visibility": 0.20,
    "sustainability": 0.10,
    "feasibility": 0.15,
}

options = {
    "Consolidated Tier-1 Integrator": {
        "cost": 4, "resilience": 2, "visibility": 3,
        "sustainability": 3, "feasibility": 4},
    "Regionalized Dual-Hub": {
        "cost": 3, "resilience": 5, "visibility": 4,
        "sustainability": 4, "feasibility": 2},
    "Visibility-Enhanced Current": {
        "cost": 4, "resilience": 3, "visibility": 4,
        "sustainability": 2, "feasibility": 5},
}

def rank(weights):
    assert abs(sum(weights.values()) - 1.0) < 1e-9
    scored = {
        name: sum(weights[c] * scores[c] for c in weights)
        for name, scores in options.items()
    }
    return sorted(scored.items(), key=lambda kv: kv[1], reverse=True)

print("Base weights")
for name, score in rank(criteria_weights):
    print(f"  {name}: {score:.2f}")

shifted = dict(criteria_weights, resilience=0.20, feasibility=0.25)
print("Sensitivity (resilience 0.20, feasibility 0.25)")
for name, score in rank(shifted):
    print(f"  {name}: {score:.2f}")

def dual_source_failure(p, q):
    return q + (1 - q) * p ** 2

p, q = 0.05, 0.03
independent = p ** 2
with_common = dual_source_failure(p, q)
print("Dual-source unavailability")
print(f"  Independent assumption: {independent:.4f}")
print(f"  With common cause:      {with_common:.4f}")
print(f"  Ratio:                  {with_common / independent:.1f}x")
```

**Output**

```text
Base weights
  Regionalized Dual-Hub: 3.75
  Visibility-Enhanced Current: 3.65
  Consolidated Tier-1 Integrator: 3.10
Sensitivity (resilience 0.20, feasibility 0.25)
  Visibility-Enhanced Current: 3.85
  Regionalized Dual-Hub: 3.45
  Consolidated Tier-1 Integrator: 3.30
Dual-source unavailability
  Independent assumption: 0.0025
  With common cause:      0.0324
  Ratio:                  13.0x
```

**Interpretation**

- The top-ranked option depends on the weights. Shifting 0.10 of weight from resilience to feasibility reverses the order of the top two options. A decision that flips under a plausible weight change should not be treated as settled.
- The Regionalized Dual-Hub is strongest on resilience but weakest on feasibility. The Visibility-Enhanced Current structure is easiest to deliver. This pattern suggests a **phased hybrid**: deliver visibility improvements first, then regionalize the segments where resilience gains justify the effort.
- The common-cause calculation shows that unavailability in the dual-source case is dominated by the shared cause $q$, not by the individual failure rates. Adding more sources does not help unless the shared upstream dependency is removed.
- The scores and probabilities are hypothetical. Real evaluations need evidence-based scoring rubrics and calibrated probability estimates.

### Architecture Decision Records

Capture each significant design choice as an **Architecture Decision Record (ADR)** so that context, alternatives, and consequences remain auditable.

```yaml
adr_id: ADR-014
title: Require disjoint upstream roots for critical-item dual sourcing
status: accepted
date: 2026-11-16
context: >
  Critical items are nominally dual-sourced, but alternates may share
  an upstream legal entity at Tier 3.
decision: >
  Qualification of an alternate source for a critical item requires
  evidence of no shared legal entity or site with the primary source
  across Tiers 1 to 3, unless an approved exception exists.
alternatives_considered:
  - Count suppliers only (rejected: hides common-cause exposure)
  - Require disjoint roots for all items (rejected: cost disproportionate)
consequences:
  positive:
    - Redundancy reflects real independence
  negative:
    - Longer qualification time
    - Requires sub-tier declarations and mapping
related_principles: [AP-02]
review_date: 2027-11-16
```

### Transition Architecture

Few organizations can move directly from the baseline to the end state. **Transition architectures** (also called plateaus) are stable intermediate states that each deliver measurable value and form a safe stopping point.

```mermaid
flowchart LR
    A["Baseline Architecture"] --> B["Transition 1: Data and Visibility Foundation"]
    B --> G1{"Gate 1: coverage and data quality targets met?"}
    G1 -- Yes --> C["Transition 2: Sourcing Restructure and Integration"]
    G1 -- No --> B
    C --> G2{"Gate 2: alternates qualified and integration live?"}
    G2 -- Yes --> D["Transition 3: Regional Network and Automation"]
    G2 -- No --> C
    D --> E["Target Architecture"]
```

| Plateau | Typical focus | Example exit criteria |
| --- | --- | --- |
| Transition 1 | Master data governance, mapping of critical items, control tower foundation | Master data duplicate rate under target, Tier 2 coverage for critical items at target |
| Transition 2 | Alternate qualification, sourcing restructure, partner integration | Critical items meet disjoint-source rule, key Tier 1 interfaces live |
| Transition 3 | Regional configuration, automation, advanced analytics | Regional hubs operating, TTS at least TTR at critical nodes |

#### Sequencing Principles

- **No-regret moves first.** Data foundations and visibility improve every option and should precede structural change.
- **Respect dependencies.** Alternate qualification requires sub-tier data, and regionalization requires qualified regional suppliers.
- **Limit change load.** Stagger supplier onboarding waves to avoid overwhelming procurement and quality teams.
- **Plan coexistence.** Legacy and target interfaces run in parallel during migration, with defined retirement dates.
- **Preserve options.** Avoid irreversible commitments before gate evidence is available.

### Change Impact View

The chapter context treats architecture as a change program, so the target must state who is affected and how.

| Stakeholder | What changes | Impact | Enablers |
| --- | --- | --- | --- |
| Procurement and category teams | Sourcing criteria include sub-tier independence, declarations at onboarding | High | Training, updated templates, decision support tools |
| Logistics and operations | New regional flows, event publishing duties | High | Process redesign, tooling, clear service levels |
| IT and data teams | New platforms, master data stewardship | High | Architecture standards, capacity planning |
| Finance | Different cost structures, total landed cost models, investment tracking | Medium | Revised cost models, benefit tracking |
| Legal and compliance | New clauses, data-sharing agreements, evidence requirements | Medium | Standard clause library, review capacity |
| Tier 1 suppliers | Reporting and flow-down obligations, integration changes | High | Phased requirements, onboarding support, possible cost-sharing |
| Tier 2+ suppliers | Declarations, status updates, possible audits | Medium to high | Lightweight channels, training, clear data-use terms |

Supplier acceptance is a design dependency. Requirements that suppliers cannot meet will not be met, so the target should phase obligations to supplier capability and criticality.

### Validation, Governance, and Maintenance

#### Architecture Review

The architecture review board checks the target for completeness, consistency across views, traceability to requirements, principle conformance, and feasibility. Material deviations require recorded exceptions with owners and expiry dates.

#### Fitness Functions

A **fitness function** is a measurable check that the architecture continues to meet a stated property. These can be automated against the network model and data platform.

| Fitness function | Check | Threshold (illustrative) |
| --- | --- | --- |
| Independent sourcing | Share of critical items whose sources have disjoint upstream roots to Tier 3 | At or above 90 percent |
| Visibility coverage | Mapped share of estimated Tier 2 suppliers for critical items | At or above 90 percent |
| Recovery adequacy | Share of critical nodes meeting $TTS \ge TTR$ | 100 percent |
| Data quality | Supplier master duplicate rate | Under 1 percent |
| Interface health | Error rate on critical partner interfaces | Under agreed service level |
| Declaration freshness | Share of critical declarations within validity period | At or above 95 percent |

#### Maintenance

- Version the target architecture and publish change notes.
- Review annually, and after major disruptions, acquisitions, or regulatory changes.
- Re-baseline requirements and KPIs when strategy shifts, with recorded rationale so benefit tracking stays credible.

### Deliverables Checklist

| Deliverable | Contents |
| --- | --- |
| Architecture vision and principles | Vision statement, principles with rationale and implications |
| Requirements register and traceability matrix | Requirements linked to drivers, design elements, and tests |
| Option evaluation report | Options, scoring, sensitivity, scenario results, business case |
| Target network and tier structure | Archetype by segment, governed tier depth, regional configuration |
| Target process catalog | Processes with owners, triggers, decision rights |
| Capability map and application portfolio | Capabilities, building blocks, build-buy-partner decisions |
| Integration matrix and event catalog | Channels by tier, standards, events |
| Canonical data model and governance model | Entities, ownership, quality service levels, confidence rules |
| Target operating model | Roles, decision rights, governance forums |
| Risk and control framework | Controls, resilience requirements, fitness functions |
| Transition architectures | Plateaus, exit criteria, dependencies |
| Architecture decision records | Documented decisions and alternatives |
| Change impact assessment | Stakeholder impacts and enablers |

### Common Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| Starting from a preferred technology | The target is a justification for a pre-selected tool | Define capabilities and requirements first |
| Counting suppliers instead of independent sources | False resilience | Use ancestor analysis and disjoint-root rules |
| One architecture for everything | Overspending on low-risk items or underprotecting critical ones | Segment and assign postures by segment |
| Ignoring supplier capability | Requirements are not met in practice | Phase obligations and provide lightweight channels |
| No transition design | Big-bang risk and stalled programs | Define plateaus with gates |
| Unweighted or hidden criteria | Option choice is not defensible | Agree weights early and run sensitivity analysis |
| Views drifting apart | Contradictory process, data, and application designs | Maintain traceability and cross-view reviews |
| Overlooking legal limits on data sharing | Designs that cannot be lawfully implemented | Involve legal counsel during data and integration design |
| Static target | Architecture decays as conditions change | Versioning, fitness functions, scheduled reviews |

**Conclusion**

Target Architecture Definition turns strategy and baseline evidence into a testable, traceable design for a tiered supply chain. It rests on explicit principles, requirements linked to drivers, structurally distinct options evaluated under sensitivity and stress tests, and detailed views across network, process, application, data, integration, and organization. The most important discipline for tiered structures is counting resilience at the level of independent upstream entities and extending visibility in proportion to criticality. Defining transition architectures with gates keeps the target achievable and gives the change program safe intermediate states.

**Related Topics**

- Gap Analysis and Capability Prioritization
- Transformation Roadmap and Transition Planning
- Supplier Segmentation and Sourcing Strategy
- Multi-Tier Visibility and Control Tower Design
- Supply Network Optimization and Digital Twins
- Master Data Governance for Supplier and Item Data
- Supply Chain Risk Exposure and Resilience Engineering
- Supplier Onboarding, Flow-Down Contracts, and Sub-Tier Governance
- Stakeholder and Supplier Change Management
- Benefits Realization and KPI Tracking