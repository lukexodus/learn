## Business Process Mapping Techniques


### Overview

Business process mapping is the discipline of visually and formally documenting how work actually flows through an organization — the sequence of activities, decision points, actors, and system interactions that constitute a business process. In ERP/MRP implementation contexts, process mapping serves a specific and critical function: it is the bridge between how the organization currently operates ("as-is") and how the target ERP system's standard processes are configured to operate ("to-be"), surfacing gaps that must be resolved through configuration, customization, or organizational change before go-live.

### Why Process Mapping Precedes ERP Configuration

**Key Points**

- ERP systems embody a specific process logic (e.g., SAP's standard order-to-cash or procure-to-pay flows); mapping the organization's actual process against that standard logic reveals where the fit is close and where a genuine gap exists.
- Mapping before configuration prevents the common failure mode of configuring a system to replicate a legacy process exactly, which often just reproduces existing inefficiencies inside new software rather than improving the process.
- Process maps become the shared artifact that business stakeholders (who understand the work) and functional/technical consultants (who understand the system) use to communicate — without a common visual language, requirements gathering tends to degrade into miscommunication.

### As-Is vs. To-Be Mapping

```mermaid
flowchart LR
    A[Current State Interviews and Observation (svg_diagram)] --> B[As-Is Process Map]
    B --> C[Gap Analysis vs. ERP Standard Process]
    C --> D[To-Be Process Design]
    D --> E[Configuration / Customization Decisions]
    E --> F[Process Validation with Business Users]
```



```
**Key Points**
- **As-Is mapping** documents the process as it is actually performed today, including workarounds, exceptions, and informal steps that may not appear in any existing procedure document — accuracy here depends on direct observation and interview, not solely on reading existing (often outdated) documentation.
- **To-Be mapping** documents the target process after ERP implementation, reflecting both the system's standard capabilities and any deliberately redesigned steps.
- The gap between As-Is and To-Be is where implementation decisions concentrate: configure standard functionality, build custom development, or change the business process itself to match the standard — this three-way decision point recurs throughout ERP projects.

### Core Mapping Techniques

#### 1. Flowcharting (Basic Process Flow)

The simplest and most widely understood technique — a linear or branching sequence of activities connected by directional arrows, with decision diamonds for conditional branches.

```mermaid
flowchart TD
    A[Start: Sales Order Received (svg_diagram)] --> B{Credit Check Passed?}
    B -->|Yes| C[Confirm Order]
    B -->|No| D[Route to Credit Manager]
    D --> E{Override Approved?}
    E -->|Yes| C
    E -->|No| F[Reject Order]
    C --> G[Trigger Delivery Process]
```
```

**Key Points**

- Best suited for straightforward, single-actor or few-actor processes where swimlane separation (below) would add complexity without proportional clarity benefit.
- Limited in expressing *who* performs each step — this is the primary reason more structured techniques are used for cross-functional ERP processes.

#### 2. Swimlane (Cross-Functional) Diagrams

Extends basic flowcharting by organizing activities into horizontal or vertical "lanes," each representing a distinct actor, role, department, or system — making handoffs between parties explicit.

```mermaid
flowchart TD
    subgraph Sales["Sales Dept (svg_diagram)"]
        A[Receive Order] --> B[Enter Sales Order in ERP]
    end
    subgraph Finance["Finance Dept"]
        C[Run Credit Check]
    end
    subgraph Warehouse["Warehouse"]
        D[Pick and Pack]
    end
    subgraph System["ERP System"]
        E[Auto-Trigger Delivery Document]
    end
    B --> C
    C --> D
    D --> E
```



```
**Key Points**
- Swimlanes are the standard technique for procure-to-pay, order-to-cash, and similar cross-departmental ERP processes, precisely because they make organizational handoffs — a common source of delay and error — visually explicit.
- A separate "system" lane (distinguishing automated system actions from human actions) is particularly valuable in ERP mapping, since it clarifies exactly which steps the software performs versus which require human judgment or data entry.

#### 3. BPMN (Business Process Model and Notation)

A formal, standardized notation providing a richer symbol set than basic flowcharting — including distinct symbols for events (start/intermediate/end), gateways (exclusive, parallel, inclusive decision logic), tasks (user task, service task, manual task), and pools/lanes.

| BPMN Element | Symbol Meaning | ERP Relevance |
|---|---|---|
| Start Event | Circle (thin border) | Process trigger, e.g., "Purchase Requisition Created" |
| Task (User) | Rounded rectangle, person icon | Manual step requiring human interaction with the system |
| Task (Service/System) | Rounded rectangle, gear icon | Fully automated system action (e.g., auto-approval below threshold) |
| Exclusive Gateway | Diamond with X | Mutually exclusive branching (only one path taken) |
| Parallel Gateway | Diamond with + | Multiple paths execute simultaneously |
| End Event | Circle (thick border) | Process completion |
| Pool/Lane | Container | Organizational or system boundary, similar to swimlanes |

**Key Points**
- BPMN's precision in distinguishing gateway types (exclusive vs. parallel vs. inclusive) matters directly for ERP workflow configuration, since approval workflows (as discussed under master data creation workflows) often require exactly this kind of precise conditional logic to be correctly specified before configuration.
- BPMN is more expressive but has a steeper learning curve than basic flowcharting or swimlanes; it is typically reserved for processes complex enough (multiple parallel paths, exception handling, sub-processes) to justify the added notation overhead.
- Many ERP-adjacent workflow tools (SAP Business Workflow, Signavio, Camunda) natively support BPMN, meaning a BPMN process map can sometimes be directly imported or closely mirrored in the actual system configuration, not just used as documentation.

#### 4. Value Stream Mapping (VSM)

A Lean-derived technique focused on distinguishing value-adding activities from non-value-adding activities (waste) across an end-to-end process, typically annotated with cycle times, wait times, and inventory levels at each stage.

```mermaid
flowchart LR
    A["Order Entry (svg_diagram)<br/>Cycle: 10 min"] -->|Wait: 2 hrs| B["Credit Check<br/>Cycle: 5 min"]
    B -->|Wait: 4 hrs| C["Pick/Pack<br/>Cycle: 30 min"]
    C -->|Wait: 1 hr| D["Ship<br/>Cycle: 15 min"]
```
```

**Key Points**

- VSM is particularly relevant to MRP/manufacturing process reengineering specifically because it quantifies non-value-added wait time, which is often the largest contributor to total lead time in a production or order fulfillment process — directly actionable for planning parameter tuning (e.g., informing the lead time and safety stock master data fields covered earlier).
- Distinct from BPMN/flowcharting in intent: VSM's purpose is waste identification and process improvement measurement, not primarily system configuration specification.

#### 5. SIPOC Diagrams (Suppliers-Inputs-Process-Outputs-Customers)

A high-level, tabular technique used to scope a process before detailed mapping, establishing boundaries and key stakeholders.

| Suppliers | Inputs | Process | Outputs | Customers |
| --- | --- | --- | --- | --- |
| Vendor, Sales rep | Purchase requisition, Sales order | Procure-to-Pay | Goods receipt, Vendor invoice, Payment | Receiving dept, AP, Vendor |

**Key Points**

- SIPOC is typically used at the start of a process mapping engagement to establish scope agreement among stakeholders before investing effort in detailed flowcharting or BPMN — it answers "what are we actually mapping" before answering "how does it flow."

### Mapping Technique Selection Guide

```mermaid
flowchart TD
    A[Need to define process scope/boundaries first? (svg_diagram)] -->|Yes| B[Use SIPOC]
    A -->|No| C{Single actor, simple sequence?}
    C -->|Yes| D[Use Basic Flowchart]
    C -->|No| E{Cross-functional handoffs?}
    E -->|Yes, moderate complexity| F[Use Swimlane Diagram]
    E -->|Yes, high complexity: parallel paths, exceptions| G[Use BPMN]
    F --> H{Focus on waste/cycle-time reduction?}
    G --> H
    H -->|Yes| I[Overlay or supplement with Value Stream Mapping]
```



```
### Process Mapping in the ERP Implementation Lifecycle

| Phase | Mapping Activity | Primary Purpose |
|---|---|---|
| Discovery/Assessment | SIPOC, high-level As-Is flowcharts | Scope definition, initial gap identification |
| Blueprint/Design | Detailed As-Is swimlanes or BPMN | Full current-state documentation for gap analysis |
| To-Be Design | To-Be BPMN or swimlanes | Target process definition, configuration specification |
| Configuration | To-Be maps as functional specification input | Direct input to system configuration/workflow build |
| Testing/UAT | To-Be maps as test script basis | Validating configured system matches designed process |
| Training | Simplified To-Be flowcharts/swimlanes | User-facing process documentation |

**Key Points**
- The same underlying process map is reused and refined across phases rather than being redrawn from scratch each time — a well-maintained To-Be BPMN diagram can serve as configuration specification, test script foundation, and training material with format adjustments rather than independent redesign.
- This reuse is a direct application of the metadata/lineage principle discussed earlier — treating the process map itself as a governed artifact with a clear owner and version history, rather than a disposable workshop output.

### Common Notation Pitfalls in ERP Contexts

**Key Points**
- Mapping the As-Is process from existing procedure documents alone rather than direct observation/interview, which tends to capture the *intended* process rather than the actual one (including undocumented workarounds that reveal genuine business need).
- Jumping directly to To-Be mapping without a rigorous As-Is baseline, which removes the ability to perform a genuine gap analysis and often causes requirements to be missed until user acceptance testing.
- Over-engineering notation choice — using full BPMN with every gateway type and event subtype for a simple, low-variability process adds documentation overhead without proportional clarity benefit.
- Treating swimlane "system" actions as identical to "user" actions, obscuring exactly which steps require human judgment versus pure system automation — a distinction that matters directly for training scope and error-handling design.
- Failing to version-control and assign ownership to process maps, allowing them to drift out of sync with the actual configured system after go-live (directly parallel to the lineage documentation-drift risk discussed earlier).

### Related Topics
- Gap analysis methodology: fit-gap workshops and configuration-vs-customization decision frameworks
- BPMN 2.0 notation standard and workflow tool integration (Signavio, Camunda)
- Lean/Six Sigma waste identification techniques applied to ERP process redesign
- Fit-to-standard implementation methodology (SAP Activate and similar frameworks)
- Process governance and ownership models for maintaining process documentation post-go-live
- User acceptance testing (UAT) script development from To-Be process maps


```