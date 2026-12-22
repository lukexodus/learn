## Process and Capability Layer


### Overview and Scope

Supply chain architecture is commonly described as a set of layers, each answering a different question about how the enterprise and its partners are organized. The **Process and Capability Layer** answers: *what does the supply chain do, how is that work structured, and how well can it do it?* It sits between the strategy and business-model layer above it (which defines the value proposition, service targets, and network choices) and the application, data, and technology layers below it (which implement and automate the work).

Two core terms anchor this layer:

- A **process** is a repeatable, end-to-end sequence of activities that transforms inputs into a defined output for an internal or external customer (for example, order-to-cash or procure-to-pay).
- A **capability** is a stable, outcome-oriented ability of the organization (or network) to do something, defined independently of who performs it, which systems support it, or how it is currently executed (for example, "Demand Planning" or "Supplier Qualification").

The distinction matters architecturally. Processes change frequently as the organization reorganizes or digitizes. Capabilities change slowly and provide a durable frame for investment, sourcing, and tier-allocation decisions. In a tiered structure, the layer also decides which capabilities the focal company retains, which it delegates to Tier 1 suppliers, and which it expects to be inherited deeper in the tiers.

**Key Points**

- Capabilities describe *what* the chain can do; processes describe *how* and *in what order* it does it.
- A capability map is a stable reference; process models are more granular and more volatile.
- Each capability can be assessed for maturity, performance, and ownership, which supports sourcing and investment decisions.
- Process boundaries in a multi-tier network cross legal entities, so interfaces, handoffs, and service levels must be explicitly defined.
- The layer links upward to strategy (through value streams and KPIs) and downward to systems, data, and organization (through traceability and ownership).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Process and Capability Layer in the Architecture Stack (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Process and Capability Layer in the Architecture Stack (svg_diagram)</text>
<rect x="150" y="50" width="600" height="60" rx="8" fill="#fff8e1" stroke="#b28704" />
<text x="450" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Strategy and Business Model Layer</text>
<text x="450" y="95" text-anchor="middle" font-size="11" fill="#444444">value proposition, service targets, network and sourcing strategy</text>
<rect x="150" y="130" width="600" height="150" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="450" y="154" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Process and Capability Layer</text>
<rect x="170" y="168" width="170" height="96" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="255" y="190" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Capability Map</text>
<text x="255" y="210" text-anchor="middle" font-size="11" fill="#444444">what the chain can do</text>
<text x="255" y="228" text-anchor="middle" font-size="11" fill="#444444">maturity, ownership</text>
<text x="255" y="246" text-anchor="middle" font-size="11" fill="#444444">stable over time</text>
<rect x="365" y="168" width="170" height="96" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="450" y="190" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Value Streams</text>
<text x="450" y="210" text-anchor="middle" font-size="11" fill="#444444">end-to-end value delivery</text>
<text x="450" y="228" text-anchor="middle" font-size="11" fill="#444444">stages and outcomes</text>
<text x="450" y="246" text-anchor="middle" font-size="11" fill="#444444">links strategy to work</text>
<rect x="560" y="168" width="170" height="96" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="645" y="190" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Process Models</text>
<text x="645" y="210" text-anchor="middle" font-size="11" fill="#444444">activities, roles, rules</text>
<text x="645" y="228" text-anchor="middle" font-size="11" fill="#444444">handoffs, SLAs, KPIs</text>
<text x="645" y="246" text-anchor="middle" font-size="11" fill="#444444">changes more often</text>
<rect x="150" y="300" width="600" height="60" rx="8" fill="#eef3fb" stroke="#4a6fa5" />
<text x="450" y="326" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Application and Data Layer</text>
<text x="450" y="345" text-anchor="middle" font-size="11" fill="#444444">ERP, WMS, TMS, planning, SRM, master and transactional data</text>
<rect x="150" y="380" width="600" height="60" rx="8" fill="#f3e5f5" stroke="#8e44ad" />
<text x="450" y="406" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Technology and Infrastructure Layer</text>
<text x="450" y="425" text-anchor="middle" font-size="11" fill="#444444">cloud, integration, networks, devices, IoT, security</text>
<line x1="450" y1="110" x2="450" y2="130" stroke="#333333" stroke-width="2" />
<line x1="450" y1="280" x2="450" y2="300" stroke="#333333" stroke-width="2" />
<line x1="450" y1="360" x2="450" y2="380" stroke="#333333" stroke-width="2" />
<text x="458" y="124" font-size="10" fill="#555555">requirements</text>
<text x="458" y="294" font-size="10" fill="#555555">realization</text>
<text x="458" y="374" font-size="10" fill="#555555">hosting</text>
</svg>

### Capabilities and Processes Compared

| Dimension | Capability | Process |
| --- | --- | --- |
| Question answered | What can the organization do? | How is the work carried out? |
| Orientation | Outcome and ability | Sequence and flow |
| Stability | High; changes only with strategy or business model | Moderate to low; changes with organization, tools, and policy |
| Granularity | Hierarchical, typically three to four levels | Hierarchical, down to tasks and steps |
| Ownership | Business owner accountable for the ability | Process owner accountable for execution and performance |
| Dependence on actors | Independent of who executes it | Defined by roles and actors |
| Typical artifact | Capability map or heat map | Process flow, value stream map, SIPOC |
| Typical use | Investment, sourcing, and gap analysis | Design, automation, and operational control |
| Typical measure | Maturity level, strategic importance, performance gap | Cycle time, cost, quality, throughput |

**Example**

For the capability "Order Fulfillment," the associated processes might include "Order Capture and Validation," "Allocation and Release," "Pick, Pack, Ship," and "Proof of Delivery." Several processes realize one capability, and one process can draw on multiple capabilities (for example, "Pick, Pack, Ship" uses both warehouse execution and transportation management capabilities).

### Process Architecture Frameworks

#### SCOR Digital Standard

The **Supply Chain Operations Reference (SCOR)** model, maintained by ASCM, is the most widely referenced framework for supply chain processes. Its structure has been revised over time; the classic SCOR 12 model organizes processes into six top-level types, while the later SCOR Digital Standard (DS) uses a different set. Both versions are summarized below. Exact process names, numbering, and scope differ by version, so confirm the version in use before adopting terminology.

| Version | Top-Level Process Categories (summary) |
| --- | --- |
| SCOR 12 (classic) | Plan, Source, Make, Deliver, Return, Enable |
| SCOR Digital Standard (SCOR DS) | Plan, Order, Source, Transform, Fulfill, Return, plus Orchestrate (an enabling set) |

SCOR traditionally structures analysis into levels:

- **Level 1**: process types and scope (the top-level categories above).
- **Level 2**: process categories and configuration (for example, make-to-stock, make-to-order, engineer-to-order variants).
- **Level 3**: process elements, inputs, outputs, and metrics.
- **Level 4 and below**: implementation-specific workflows and tasks, which are company-specific and not standardized by the model.

SCOR also organizes performance attributes (reliability, responsiveness, agility, costs, and asset management) with associated metrics. It also provides a best-practice library and a people-skills component in some versions. [Inference] Practitioners often combine SCOR for supply chain-specific processes with a broader enterprise framework for non-supply-chain processes.

#### Other Relevant Frameworks

| Framework | Focus | Use in This Layer |
| --- | --- | --- |
| APQC Process Classification Framework (PCF) | Cross-industry taxonomy of business processes, including a supply chain category | Common vocabulary and benchmarking structure |
| Value stream mapping (lean) | Flow of material and information with value-added and non-value-added time | Identifying waste and lead-time contributors |
| BPMN (Business Process Model and Notation, OMG) | Executable and communicable process diagrams | Modeling handoffs, events, and exceptions |
| ArchiMate (The Open Group) | Enterprise architecture language with business, application, and technology layers | Linking capabilities and processes to systems |
| TOGAF (The Open Group) | Enterprise architecture method including business architecture | Governing capability and process modeling within architecture practice |
| GS1 and industry standards | Identification and data standards | Process interoperability across partners |
| Process maturity models (for example, CMMI-style, APQC) | Staged maturity assessment | Capability assessment |

#### Mapping Between Capability and Process Views

Capabilities are decomposed into levels such as domain, capability group, and capability. Processes are decomposed into process groups, processes, subprocesses, and tasks. A **capability-to-process matrix** records which processes realize which capabilities, supporting traceability in both directions.

### Capability Modeling

#### Capability Map Structure

A capability map is a hierarchical, business-oriented catalog of what the organization can do. A typical supply chain capability map has three levels:

| Level | Description | Example |
| --- | --- | --- |
| Level 1: Domain | Broad area of ability | Plan, Source, Make, Deliver, Return, Enable |
| Level 2: Capability group | Cluster of related abilities | Demand and Supply Planning |
| Level 3: Capability | Specific, independently describable ability | Statistical Forecasting, Supply Network Planning, S&OP Facilitation |
| Level 4 (optional): Sub-capability | Finer breakdown used where needed | Forecast Consensus, Promotion Planning |

#### Example Supply Chain Capability Map (Level 1 and Level 2)

| Domain | Representative Capabilities |
| --- | --- |
| Plan | Demand Planning, Supply Planning, Inventory Planning, Sales and Operations Planning (S&OP), Network Design |
| Source | Strategic Sourcing, Supplier Qualification, Supplier Relationship Management, Procurement Execution, Contract Management |
| Make | Production Planning and Scheduling, Manufacturing Execution, Quality Management, Maintenance Management, Contract Manufacturing Management |
| Deliver | Order Management, Warehouse Management, Transportation Management, Customs and Trade Compliance, Last-Mile Delivery |
| Return | Returns Authorization, Reverse Logistics, Refurbishment and Remanufacturing, Recycling and Disposal |
| Enable | Supply Chain Risk Management, Supplier Finance and Payment, Master Data Management, Performance Management, Sustainability and Compliance, Supply Chain Visibility |

#### Capability Attributes

Each capability in the catalog should carry a consistent set of attributes:

- **Definition**: a short, non-circular description.
- **Strategic importance**: for example, differentiating, core, or commodity.
- **Current maturity**: assessed on a defined scale.
- **Target maturity**: the level required by strategy.
- **Business owner**: the accountable role.
- **Performer**: who executes it (internal unit, Tier 1 supplier, third-party logistics provider, and so on).
- **Supporting processes, applications, data, and organizational units**: for traceability.
- **Risk exposure**: for example, single-source dependency or regional concentration.

#### Capability Maturity Assessment

A common approach uses a five-level scale:

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Initial | Ad hoc, person-dependent, little documentation |
| 2 | Repeatable | Basic processes documented, local practices |
| 3 | Defined | Standardized, documented, and governed processes |
| 4 | Managed | Measured with quantitative targets and control |
| 5 | Optimizing | Continuous improvement, predictive and adaptive |

The **capability gap** for a given capability $c$ is the difference between target and current maturity, weighted by importance:

$$\text{Priority}_c = w_c \times (M^{\text{target}}_c - M^{\text{current}}_c)$$

where $w_c$ is a strategic-importance weight and $M$ is the maturity score. A composite readiness index across $n$ capabilities can be computed as a weighted average:

$$\text{Readiness} = \frac{\sum_{c=1}^{n} w_c M^{\text{current}}_c}{\sum_{c=1}^{n} w_c M^{\text{target}}_c}$$

These are planning heuristics rather than standardized measures. [Inference] Their usefulness depends on consistent scoring across assessors and an agreed weighting method.

#### Heat Mapping

A **heat map** overlays assessment results on the capability map, typically coloring each capability by gap size or risk. It supports prioritizing investments and identifying areas where tiers or partners carry disproportionate capability risk.

**Example**

| Capability | Importance (w) | Current | Target | Priority |
| --- | --- | --- | --- | --- |
| Demand Planning | 5 | 2 | 4 | 10 |
| Supplier Qualification | 4 | 3 | 4 | 4 |
| Warehouse Management | 3 | 4 | 4 | 0 |
| Supply Chain Visibility | 5 | 1 | 4 | 15 |
| Reverse Logistics | 2 | 2 | 3 | 2 |

Supply Chain Visibility ranks first, followed by Demand Planning. Priority scores guide sequencing but do not replace cost, risk, and dependency analysis.

### Process Modeling

#### Levels of Process Decomposition

| Level | Name | Typical Content |
| --- | --- | --- |
| 0 | Value chain or value stream | End-to-end view, for example Plan to Deliver |
| 1 | Process group | Source, Make, Deliver |
| 2 | Process | Procure-to-Pay |
| 3 | Subprocess | Purchase Order Management, Goods Receipt |
| 4 | Activity | Create PO, approve PO, transmit PO |
| 5 | Task or work instruction | Individual steps in a system or on the floor |

#### Core End-to-End Processes

| End-to-End Process | Scope | Cross-Tier Aspect |
| --- | --- | --- |
| Plan-to-Produce / Integrated Business Planning | Demand, supply, and financial planning aligned into one plan | Forecast and capacity commitments shared with Tier 1 and Tier 2 |
| Source-to-Contract | Supplier selection, qualification, negotiation, and contracting | Flow-down of requirements to sub-tier suppliers |
| Procure-to-Pay | Requisition, purchase order, receipt, invoice, payment | Terms, early payment programs, and invoice matching across tiers |
| Order-to-Cash | Order capture through delivery and collection | Interfaces with distributors, 3PLs, and customers |
| Make-to-Deliver | Scheduling, production, quality release, and distribution | Contract manufacturers and component suppliers inside the schedule |
| Return-to-Recover | Return authorization, inspection, disposition, and recovery | Return of cores or defective parts to upstream tiers |
| Design-to-Launch | Product design, supplier qualification, and ramp-up | Early supplier involvement and sub-tier qualification |

#### Notation and Artifacts

- **SIPOC** (Suppliers, Inputs, Process, Outputs, Customers) gives a one-page scope view of a process and is suited to cross-organizational boundaries.
- **BPMN** models flows with pools and lanes for each participant, which is useful where a Tier 1 supplier and the focal company share a process.
- **Value stream maps** quantify lead time, process time, and wait time for a stream of work.
- **RACI** matrices assign responsibility, accountability, consultation, and information roles to each step.

**Example**

An abbreviated BPMN-style flow for a procure-to-pay interaction between a focal company and a Tier 1 supplier:

```mermaid
flowchart LR
    subgraph FC["Focal Company"]
        A["Create purchase requisition"] --> B["Approve and issue PO"]
        G["Receive goods and post receipt"] --> H["Three-way match"]
        H --> I["Approve payment"]
    end
    subgraph T1["Tier 1 Supplier"]
        C["Acknowledge PO"] --> D["Prepare shipment"]
        D --> E["Send advance ship notice"]
        E --> F["Ship goods"]
        J["Issue invoice"] 
    end
    B --> C
    F --> G
    G --> J
    J --> H
    I --> K["Remit payment"]
```

#### Process Performance Measurement

Process metrics should connect to capability objectives and, in turn, to strategy. The table groups commonly used measures by performance attribute.

| Attribute | Example Metrics | Definition |
| --- | --- | --- |
| Reliability | Perfect order fulfillment, OTIF | Share of orders delivered on time, in full, damage-free, and with correct documents |
| Responsiveness | Order-to-delivery cycle time | Time from order receipt to delivery |
| Agility | Upside supply flexibility | Time or ability to increase output by a defined percentage |
| Cost | Total supply chain cost, cost to serve | Aggregated cost relative to revenue or volume |
| Asset management | Cash-to-cash cycle time, inventory days of supply | Capital tied up in the chain |

Perfect order rate multiplies the component rates, assuming independence:

$$\text{Perfect Order} = P_{\text{on-time}} \times P_{\text{in-full}} \times P_{\text{damage-free}} \times P_{\text{documentation-correct}}$$

For example, with 0.96, 0.97, 0.99, and 0.98 for the four components, the perfect order rate is approximately $0.96 \times 0.97 \times 0.99 \times 0.98 \approx 0.903$, or about 90.3 percent. Real component rates are rarely independent, so the figure is an approximation.

End-to-end process cycle efficiency indicates how much of the elapsed time is value-adding:

$$\text{Process Cycle Efficiency} = \frac{\text{Value-added time}}{\text{Total lead time}}$$

Little's Law links work-in-process, throughput, and cycle time for a stable process:

$$WIP = \text{Throughput} \times \text{Cycle Time}$$

### Value Streams and Their Relationship to Capabilities

A **value stream** is the end-to-end set of stages that creates a defined outcome for a customer (for example, "Fulfill Customer Order" or "Introduce New Product"). Each stage draws on several capabilities. Value streams provide the link from strategy (customer outcomes) to capabilities (the abilities required at each stage).

| Value Stream Stage | Capabilities Typically Involved |
| --- | --- |
| Receive and validate order | Order Management, Customer Credit Management, Trade Compliance |
| Allocate and plan fulfillment | Inventory Planning, Supply Planning, Order Promising |
| Source or produce | Procurement Execution, Production Scheduling, Quality Management |
| Store and move | Warehouse Management, Transportation Management |
| Deliver and confirm | Last-Mile Delivery, Proof of Delivery, Invoicing |
| Collect and recover | Accounts Receivable, Returns Authorization, Reverse Logistics |

A **value stream to capability matrix** shows which capabilities each stage requires. It supports impact analysis (for example, which customer outcomes depend on a weak capability).

### Tiered Structure and Capability Allocation

#### Capability Placement Decisions

In a tiered network, the focal company decides, for each capability, where it sits and who performs it. Common placements:

| Placement | Description | Example |
| --- | --- | --- |
| Retained (core) | Performed by the focal company because it is differentiating or strategically sensitive | Product design authority, demand planning |
| Delegated to Tier 1 | Performed by a direct supplier under contract | Module assembly, supplier-managed inventory for sub-tier components |
| Inherited by deeper tiers | Performed by Tier 2 or Tier 3 and visible only through Tier 1 | Raw-material processing, component fabrication |
| Outsourced to third party | Performed by a 3PL, 4PL, or service provider | Warehousing, freight management |
| Shared or collaborative | Performed jointly across organizations | Joint forecasting, joint quality problem-solving |

#### Factors in the Decision

- **Strategic importance and differentiation**: retain capabilities that create competitive advantage.
- **Capability maturity and gap**: delegate where the partner is mature, or invest where the gap is strategic.
- **Cost and scale**: partners with scale economies may perform commodity capabilities more cheaply.
- **Risk and control**: sensitive knowledge and critical-path capabilities may need tighter control.
- **Regulatory and compliance obligations**: some responsibilities cannot be fully transferred even when execution is delegated.
- **Transaction cost and coordination cost**: more interfaces mean more handoffs and contracts.

A weighted-scoring approach can structure the comparison of placement options $j$ for a capability:

$$S_j = \sum_{k=1}^{m} w_k \, s_{jk}$$

where $w_k$ is the weight of criterion $k$ and $s_{jk}$ is the score of option $j$ on that criterion. [Inference] The scoring method is a decision-support aid, and results are sensitive to weights, so sensitivity analysis is advisable.

#### Interface and Service-Level Definitions

When a process crosses an organizational boundary, the interface should be specified explicitly:

- **Trigger and inputs**: what event starts the process and what data it carries.
- **Outputs and acceptance criteria**: what the receiving party expects and how it is verified.
- **Service levels**: time, quality, and volume commitments, for example order acknowledgment within a set number of hours.
- **Exception handling**: escalation paths for shortages, quality holds, and disputes.
- **Data and message standards**: formats and identifiers used for exchange.
- **Governance**: review cadence, change control, and audit rights.

#### Process Flow-Down Across Tiers

The focal company usually has contracts only with Tier 1 suppliers. Process requirements (quality, traceability, compliance, and reporting) must therefore be flowed down contractually through Tier 1 to deeper tiers. [Inference] Flow-down is only as effective as the monitoring in place; audit or reporting mechanisms are typically needed to verify that sub-tier suppliers comply.

### Capability Assessment and Roadmapping

#### Assessment Workflow

```mermaid
flowchart TD
    A["Define scope and strategy drivers"] --> B["Build or adopt capability map"]
    B --> C["Assess current maturity and performance"]
    C --> D["Set target maturity per capability"]
    D --> E["Compute gaps and priorities"]
    E --> F["Map gaps to processes, systems, data, and tiers"]
    F --> G["Define initiatives and sequencing"]
    G --> H["Assign owners and funding"]
    H --> I["Execute and track metrics"]
    I --> C
```

#### Assessment Methods

- **Self-assessment workshops** with capability owners, which are fast but can be biased.
- **Evidence-based review**, using process documentation, KPI trends, and audit results.
- **Benchmarking** against industry peers using standard metrics.
- **Supplier capability audits** for Tier 1 and critical sub-tier suppliers.

#### Roadmapping

The output of the assessment is a roadmap that sequences initiatives by priority, dependency, cost, and risk. A roadmap commonly includes:

- Capabilities to build, buy, partner for, or retire.
- Process redesign and standardization waves.
- Application and data enablers required for each capability.
- Supplier development or onboarding activities in affected tiers.
- Milestones tied to measurable improvements in KPIs.

### Linking the Process and Capability Layer to Other Layers

| Linked Layer or View | Relationship | Traceability Artifact |
| --- | --- | --- |
| Strategy and business model | Strategy defines required capabilities and service targets | Strategy-to-capability matrix |
| Organization and governance | Capabilities and processes have owners, roles, and decision rights | RACI, operating model |
| Information and data | Processes create and consume data entities | Process-to-data matrix (CRUD) |
| Application and technology | Applications automate steps and realize capabilities | Capability-to-application matrix |
| Partner and network | Partners perform or share capabilities | Capability-to-partner matrix, SLAs |
| Risk and compliance | Controls attach to processes | Process control matrix |

A CRUD (Create, Read, Update, Delete) matrix shows which processes act on each master or transactional data entity, supporting data ownership decisions.

**Example**

| Process | Purchase Order | Supplier Master | Inventory Position | Invoice |
| --- | --- | --- | --- | --- |
| Source-to-Contract | R | C, U |  |  |
| Procure-to-Pay | C, R, U | R | R | C, R |
| Receive and Put Away | R |  | U |  |
| Invoice Matching | R | R | R | R, U |

### Principles for the Layer

1. **Describe capabilities independently of organization and technology**, so the map survives reorganizations and system replacements.
2. **Use a single, shared vocabulary** (for example, a standard reference model) across the focal company and its partners.
3. **Assign one accountable owner per capability and per end-to-end process**, with clear decision rights.
4. **Design end-to-end, not function-by-function**, to avoid local optimization that harms overall performance.
5. **Define interfaces at tier boundaries explicitly**, including service levels and data standards.
6. **Make performance measurable**, with metrics linked from process to capability to strategy.
7. **Standardize where variation does not create value**, and allow controlled variation where customer or market needs differ.
8. **Keep traceability to adjacent layers**, so changes in processes can be traced to applications, data, and partners.
9. **Plan for exceptions and disruptions**, since the majority of coordination cost arises from exceptions rather than the nominal flow.
10. **Treat the layer as a living artifact**, reviewed on a regular cadence and tied to funding decisions.

### Worked Example

**Scenario**: A focal company assembles industrial controllers. It wants to prioritize improvement across five supply chain capabilities and decide whether Supplier Qualification should remain internal or be shared with a Tier 1 supplier that already manages sub-tier suppliers. The first step is a priority calculation, then a placement comparison.

The Python code below computes priority scores for the capability table and scores two placement options using weighted criteria.

```python
capabilities = [
    # (name, importance weight, current maturity, target maturity)
    ("Demand Planning", 5, 2, 4),
    ("Supplier Qualification", 4, 3, 4),
    ("Warehouse Management", 3, 4, 4),
    ("Supply Chain Visibility", 5, 1, 4),
    ("Reverse Logistics", 2, 2, 3),
]

print("Capability priorities:")
for name, w, cur, tgt in sorted(capabilities, key=lambda c: c[1] * (c[3] - c[2]), reverse=True):
    print(f"  {name}: {w * (tgt - cur)}")

readiness = sum(w * cur for _, w, cur, _ in capabilities) / sum(w * tgt for _, w, _, tgt in capabilities)
print(f"Readiness index: {readiness:.2f}")

# Placement options for Supplier Qualification (scores 1-5, higher is better)
criteria_weights = {
    "strategic control": 0.30,
    "capability maturity": 0.25,
    "cost": 0.20,
    "sub-tier visibility": 0.25,
}
options = {
    "Retain internally": {"strategic control": 5, "capability maturity": 3, "cost": 2, "sub-tier visibility": 2},
    "Share with Tier 1": {"strategic control": 3, "capability maturity": 4, "cost": 4, "sub-tier visibility": 4},
}

print("Placement scores:")
for option, scores in options.items():
    total = sum(criteria_weights[k] * scores[k] for k in criteria_weights)
    print(f"  {option}: {total:.2f}")
```

**Output**

```text
Capability priorities:
  Supply Chain Visibility: 15
  Demand Planning: 10
  Supplier Qualification: 4
  Reverse Logistics: 2
  Warehouse Management: 0
Readiness index: 0.58
Placement scores:
  Retain internally: 3.05
  Share with Tier 1: 3.70
```

**Interpretation**

- Supply Chain Visibility and Demand Planning carry the largest weighted gaps and are the first candidates for investment. The readiness index of about 0.58 indicates the current weighted maturity is roughly 58 percent of the target.
- Under the stated weights, sharing Supplier Qualification with the Tier 1 supplier scores higher (3.70 versus 3.05), driven by cost and sub-tier visibility. The result is sensitive to the weights; if strategic control were weighted more heavily, the ranking could change.
- A hybrid is common in practice: the focal company retains the qualification standard and audit rights while the Tier 1 supplier executes sub-tier qualification under a flow-down agreement with defined service levels.
- Scores and weights here are illustrative inputs, not benchmarks.

### Common Failure Modes

| Failure Mode | Description | Mitigation |
| --- | --- | --- |
| Confusing capabilities with processes or applications | Capability map becomes a list of systems or org units | Define capabilities as outcome-oriented abilities, independent of implementation |
| Excessive map granularity | Hundreds of capabilities with no prioritization | Keep three levels for the executive view and drill down only where needed |
| No ownership | Capabilities and processes lack accountable owners | Assign named owners and embed in governance |
| Assessment without action | Heat maps produced but not tied to funding | Link priorities to roadmap, budget, and metrics |
| Local optimization | Functions optimize their own metrics at the expense of the end-to-end flow | Use end-to-end process ownership and cross-functional KPIs |
| Undefined tier interfaces | Handoffs between companies lack service levels and data standards | Document interfaces, SLAs, and exception paths |
| Ignoring sub-tier capability | Focal company assesses only Tier 1 | Include critical Tier 2 and Tier 3 capabilities in risk assessment |
| Static documentation | Models are not updated after changes | Review on a cadence and tie updates to change management |
| Over-standardization | One process forced onto very different segments | Define variants and justify each |

### Accuracy Notes

- SCOR structure, process names, and numbering differ between published versions (classic SCOR 12 versus SCOR Digital Standard). Verify the specific version and licensing terms before adopting its vocabulary or metrics.
- Maturity scales, priority formulas, and weighted-scoring approaches are planning heuristics, not industry standards. Scoring consistency depends on assessor calibration.
- The perfect order calculation assumes independence between components; observed behavior may vary.
- Capability and process taxonomies are commonly customized by industry and company size, so the example maps are illustrative rather than prescriptive.
- [Inference] The relative benefit of delegating a capability to a Tier 1 supplier depends on contract design, supplier maturity, and governance quality, and has not been universally benchmarked.

**Conclusion**

The Process and Capability Layer translates supply chain strategy into a structured description of what the network must be able to do and how that work is organized. Capabilities give a stable, outcome-oriented frame for assessing maturity, assigning ownership, and deciding which tier or partner performs each ability. Processes and value streams describe the end-to-end flow, handoffs, and measures that realize those capabilities. Used together, with explicit interfaces at tier boundaries and traceability to organization, data, applications, and partners, the layer enables prioritized investment, controlled outsourcing, and clearer accountability across a multi-tier supply chain.

**Related Topics**

- Strategy and Business Model Layer and strategy-to-capability alignment
- Information and Data Layer (master data, data ownership, and CRUD analysis)
- Application and Technology Layer and capability-to-application mapping
- Organization, Governance, and Operating Model Layer
- SCOR Digital Standard metrics and process benchmarking
- Value stream mapping and lean supply chain design
- BPMN modeling for multi-party processes
- Enterprise architecture frameworks (TOGAF, ArchiMate) for supply chains
- Capability maturity models and supplier development programs
- Outsourcing, insourcing, and 3PL/4PL placement decisions
- Service level agreements and interface governance across tiers
- Supply chain risk management and resilience planning