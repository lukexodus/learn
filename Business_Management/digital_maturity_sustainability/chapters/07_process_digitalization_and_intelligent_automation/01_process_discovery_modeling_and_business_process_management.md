## Process Discovery, Modeling and Business Process Management


### Overview

Business Process Management (BPM) is the discipline of identifying, documenting, analyzing, improving, implementing, and monitoring an organization's end-to-end work so that it delivers consistent, measurable outcomes. Process discovery and process modeling supply the factual and representational foundation, and BPM is the management system built on top of them.

Two meanings of "process discovery" are in common use:

- **BPM lifecycle discovery (as-is modeling):** the human-driven activity of finding out how work is currently done and documenting it as a model.
- **Process mining discovery:** the algorithmic construction of a process model from an event log recorded by information systems.

Both matter for digital maturity. An organization cannot reliably automate, govern, or sustain a process it cannot see, and a process it cannot measure cannot be improved or made resource-efficient.

**Key Points**

- BPM is a continuous lifecycle, not a one-off documentation project.
- Discovery can be manual (interviews, workshops, observation, document analysis) or automated (process mining, task mining). Mature organizations combine both.
- Models serve different purposes: descriptive (communication), analytical (simulation and measurement), and executable (run by a workflow or process engine).
- BPMN 2.0 is the dominant modeling standard. Process mining's data standards are XES and OCEL.
- Evidence quality (event-log quality, interview coverage) bounds the quality of every downstream decision.
- Sustainability applies twice: the process portfolio's resource footprint, and the long-term maintainability of the BPM program itself (model decay, ownership, governance).

---

### The BPM Lifecycle

The BPM lifecycle is a closed loop of six phases, each producing artifacts consumed by the next.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="BPM Lifecycle (svg_diagram)">
<title>BPM Lifecycle (svg_diagram)</title>
<rect x="230" y="8" width="300" height="34" rx="8" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="31" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">BPM Lifecycle (svg_diagram)</text>
<rect x="30" y="60" width="200" height="80" rx="10" fill="#e0e7ff" stroke="#4f46e5" stroke-width="1.5" />
<text x="130" y="94" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">1. Identification</text>
<text x="130" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Process map and portfolio</text>
<rect x="280" y="60" width="200" height="80" rx="10" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="380" y="94" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">2. Discovery</text>
<text x="380" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">As-is models and evidence</text>
<rect x="530" y="60" width="200" height="80" rx="10" fill="#d1fae5" stroke="#059669" stroke-width="1.5" />
<text x="630" y="94" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">3. Analysis</text>
<text x="630" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Issues and impact register</text>
<rect x="530" y="210" width="200" height="80" rx="10" fill="#fef3c7" stroke="#d97706" stroke-width="1.5" />
<text x="630" y="244" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">4. Redesign</text>
<text x="630" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">To-be models</text>
<rect x="280" y="210" width="200" height="80" rx="10" fill="#fee2e2" stroke="#dc2626" stroke-width="1.5" />
<text x="380" y="244" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">5. Implementation</text>
<text x="380" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Change management, automation</text>
<rect x="30" y="210" width="200" height="80" rx="10" fill="#ede9fe" stroke="#7c3aed" stroke-width="1.5" />
<text x="130" y="244" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">6. Monitoring</text>
<text x="130" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">KPIs, conformance, drift</text>
<line x1="230" y1="100" x2="278" y2="100" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="100" x2="528" y2="100" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
<line x1="630" y1="140" x2="630" y2="208" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="250" x2="482" y2="250" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="250" x2="232" y2="250" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
<line x1="130" y1="210" x2="130" y2="142" stroke="#6b7280" stroke-width="2" marker-end="url(#arr)" />
</svg>

| Phase | Purpose | Typical outputs |
| --- | --- | --- |
| Process identification | Decide which processes exist and which matter most | Process architecture, process map, prioritized portfolio |
| Process discovery | Capture how work is actually performed | As-is models, interview notes, event logs |
| Process analysis | Find and quantify weaknesses | Issue register, KPI baselines, root-cause analyses |
| Process redesign | Change the process to improve performance | To-be models, option comparison, business case |
| Process implementation | Make the change real | Process automation, training, system configuration, change plan |
| Process monitoring and controlling | Verify improvement and detect drift | Dashboards, conformance reports, new improvement cycles |

---

### Process Identification and Architecture

Before discovery, an organization needs a **process architecture**: a structured inventory of its processes, usually in a hierarchy.

- **Level 0:** value chain or category (for example, "Deliver services to citizens").
- **Level 1-2:** process groups and processes (for example, "Handle permit applications").
- **Level 3+:** activities and tasks, where detailed models live.

Common reference frameworks include the APQC Process Classification Framework and industry value chains. Prioritization typically scores each process on strategic importance, health (how poorly it performs), and feasibility (how amenable it is to change). Choosing processes this way prevents modeling effort from being spent on low-impact work.

---

### Process Discovery

#### Manual (Human-Driven) Techniques

| Technique | Strengths | Weaknesses |
| --- | --- | --- |
| Document analysis (policies, SOPs, forms) | Cheap, shows the intended process | Often outdated, shows the "should-be" rather than the "is" |
| Interviews | Reveal rationale, exceptions, and pain points | Subjective, participants may omit exceptions or workarounds |
| Workshops | Build consensus, expose disagreements across roles | Time-intensive, dominated by senior voices |
| Observation / shadowing | Captures real behavior and workarounds | Observer effect, low volume of cases |
| Surveys and questionnaires | Scale to many participants | Shallow detail |

A standard approach is **outside-in discovery**: start from the customer or trigger event, the work product, and the outcome, then work inward. This keeps the model anchored to value rather than to the org chart.

#### Automated Techniques

- **Process mining:** discover, check, and enhance processes from event data in enterprise systems (ERP, CRM, document management, ticketing, case management).
- **Task mining:** capture user-interface interactions (clicks, keystrokes, application switches) to expose work that never reaches a back-end system log. It is commonly used to find automation candidates.
- **Hybrid discovery:** use process mining for the system-recorded backbone and interviews or task mining for the manual steps around it.

**Key Points**

- Manual discovery explains why, automated discovery shows what and how often.
- Contradictions between the two are often the most valuable findings (for example, a documented approval step that is skipped in a large share of cases).

#### Process Mining Types

The Process Mining Manifesto (IEEE Task Force on Process Mining) distinguishes three types:

1. **Discovery:** construct a model from an event log with no prior model.
2. **Conformance checking:** compare a model to an event log to find deviations.
3. **Enhancement:** extend or improve a model using log data (bottlenecks, performance, resource views).

```mermaid
flowchart TD
    SRC["Source systems: ERP, CRM, DMS, ticketing, audit tables"] --> EXT["Extraction, correlation and cleaning"]
    EXT --> LOG["Event log: case ID, activity, timestamp, attributes"]
    LOG --> DISC["Discovery algorithm"]
    DISC --> DM["Discovered model"]
    NM["Normative model or rules"] --> CONF["Conformance checking"]
    DM --> CONF
    LOG --> CONF
    LOG --> ENH["Enhancement and performance analysis"]
    DM --> ENH
    CONF --> INS["Insights: deviations, bottlenecks, rework, variants"]
    ENH --> INS
    INS --> RED["Redesign and automation decisions"]
    RED --> IMPL["Implementation"]
    IMPL --> SRC
```

#### Event Logs

An **event log** is a collection of recorded events. The minimum viable attributes are:

- **Case ID:** which process instance the event belongs to.
- **Activity:** what happened.
- **Timestamp:** when it happened (defines ordering).

Common optional attributes: resource (person or system), organizational unit, cost, outcome, document or object identifiers, and a start timestamp (to separate processing time from waiting time).

**Standards**

- **XES (IEEE 1849-2016):** an XML-based standard for event logs, with extensions for concepts, time, organization, and lifecycle.
- **OCEL (Object-Centric Event Log):** supports events that relate to multiple objects (for example, an order, its items, and its invoice), avoiding the flattening problems of single-case-ID logs. OCEL 2.0 is the current version. [Unverified: check the project site for the latest release.]

**Event Log Extraction Example (PostgreSQL)**

When a system stores status history in a relational table, a log can be derived directly:

```sql
-- Event log from a status-history table
SELECT
    r.id::text            AS case_id,
    h.to_status           AS activity,
    h.changed_at          AS event_time,
    h.changed_by          AS resource
FROM requests r
JOIN request_status_history h
  ON h.request_id = r.id
ORDER BY r.id, h.changed_at;
```

**Common Extraction Problems**

- **Case-notion ambiguity:** one real-world process may have several candidate case IDs (order, order line, invoice). Choosing one changes the model. Object-centric logs avoid this.
- **Timestamp quality:** batch-loaded, timezone-shifted, or date-only timestamps break ordering and duration analysis.
- **Granularity mismatch:** technical events ("field updated") must be abstracted to business activities.
- **Missing events:** work done outside the system is invisible.
- **Data privacy:** resource and case attributes may be personal data. Pseudonymize and minimize attributes at extraction time.

The Process Mining Manifesto rates event-log quality on a five-star scale, from low (manually reconstructed, unreliable) to high (automatically recorded, trustworthy, semantically annotated). Starting a project with a low-star log yields low-confidence conclusions.

#### Discovery Algorithms

Definitions used below:

- A **trace** is the ordered sequence of activities of one case.
- A **variant** is a distinct trace; many cases can share one variant.
- The **directly-follows relation** $a >_L b$ holds if activity $a$ is immediately followed by $b$ in at least one trace of log $L$.

**Directly-Follows Graph (DFG).** Nodes are activities, edges are directly-follows relations annotated with frequency or time. It is simple and fast, and it is the default view in most commercial tools. It cannot distinguish concurrency from choice reliably, and it can show paths that never occur together.

**Alpha Algorithm.** Derives ordering relations from the log:

- Causality: $a \to b$ if $a >_L b$ and not $b >_L a$.
- Parallelism: $a \parallel b$ if $a >_L b$ and $b >_L a$.
- Choice: $a \# b$ if neither $a >_L b$ nor $b >_L a$.

It constructs a Petri net from these relations. It is foundational and easy to teach, but it handles noise, short loops, and non-free-choice constructs poorly.

**Heuristics Miner.** Uses frequencies to be noise-tolerant. The dependency measure between $a$ and $b$ is:

$$a \Rightarrow_L b = \frac{|a >_L b| - |b >_L a|}{|a >_L b| + |b >_L a| + 1}$$

Values near 1 indicate a strong dependency. Thresholds filter weak edges.

**Inductive Miner.** Recursively splits the log into sub-logs using process-tree operators (sequence, exclusive choice, parallel, loop). The base algorithm returns sound, block-structured models; the infrequent-behavior variant (IMf) adds noise filtering and trades away the perfect-fitness guarantee. It is the most commonly recommended default for robust discovery.

**Other approaches.** Fuzzy Miner and Split Miner (readable, simplified graphs), region-based and ILP-based miners (more expressive, higher computation cost).

| Algorithm | Noise tolerance | Soundness guaranteed | Typical output |
| --- | --- | --- | --- |
| Directly-follows graph | Via frequency filters | Not applicable | Graph |
| Alpha | Low | No | Petri net |
| Heuristics Miner | High | No | Heuristics net |
| Inductive Miner | Medium (IMf higher) | Yes | Process tree, Petri net, BPMN |

#### Quality Dimensions of a Discovered Model

| Dimension | Question answered |
| --- | --- |
| Replay fitness | Can the model replay the observed behavior? |
| Precision | Does the model avoid allowing much more behavior than observed? |
| Generalization | Does the model avoid overfitting to the sample log? |
| Simplicity | Is the model as simple as possible? |

Token-based replay fitness (Rozinat and van der Aalst) is computed from missing ($m$), consumed ($c$), remaining ($r$), and produced ($p$) tokens:

$$fitness = \frac{1}{2}\left(1 - \frac{m}{c}\right) + \frac{1}{2}\left(1 - \frac{r}{p}\right)$$

Alignment-based fitness compares the cost of the optimal alignment against the worst-case alignment:

$$fitness = 1 - \frac{\text{cost of optimal alignment}}{\text{cost of worst-case alignment}}$$

Fitness and precision are often combined into a single F-score:

$$F = 2 \cdot \frac{fitness \cdot precision}{fitness + precision}$$

No algorithm optimizes all four dimensions at once, so choosing one is a trade-off that should be justified by the analysis goal. [Inference: for compliance analysis, favor fitness and precision; for communication, favor simplicity.]

#### Hands-On: Exploring an Event Log with pandas

**Example**

```python
import pandas as pd

events = pd.DataFrame(
    [
        ("C1", "Submit Request", "2026-01-05 09:00", "Clerk A"),
        ("C1", "Review Request", "2026-01-05 11:00", "Officer B"),
        ("C1", "Approve",        "2026-01-06 10:00", "Manager C"),
        ("C1", "Archive",        "2026-01-06 10:30", "System"),

        ("C2", "Submit Request", "2026-01-05 10:00", "Clerk A"),
        ("C2", "Review Request", "2026-01-05 15:00", "Officer B"),
        ("C2", "Request Info",   "2026-01-06 09:00", "Officer B"),
        ("C2", "Review Request", "2026-01-07 09:00", "Officer B"),
        ("C2", "Approve",        "2026-01-07 12:00", "Manager C"),
        ("C2", "Archive",        "2026-01-07 12:30", "System"),

        ("C3", "Submit Request", "2026-01-06 08:00", "Clerk A"),
        ("C3", "Review Request", "2026-01-06 09:00", "Officer B"),
        ("C3", "Approve",        "2026-01-06 16:00", "Manager C"),
        ("C3", "Archive",        "2026-01-06 16:15", "System"),

        ("C4", "Submit Request", "2026-01-07 09:00", "Clerk A"),
        ("C4", "Review Request", "2026-01-07 10:00", "Officer B"),
        ("C4", "Reject",         "2026-01-07 14:00", "Manager C"),
    ],
    columns=["case_id", "activity", "timestamp", "resource"],
)
events["timestamp"] = pd.to_datetime(events["timestamp"])
events = events.sort_values(["case_id", "timestamp"]).reset_index(drop=True)

# 1. Variants: distinct traces and their frequency
variants = (
    events.groupby("case_id")["activity"]
    .apply(tuple)
    .value_counts()
    .rename("cases")
)

# 2. Case cycle time in hours
cycle_time_h = (
    events.groupby("case_id")["timestamp"]
    .agg(lambda s: (s.max() - s.min()).total_seconds() / 3600)
    .rename("cycle_time_h")
)

# 3. Directly-follows relations with frequency and mean waiting time
g = events.groupby("case_id")
events["next_activity"] = g["activity"].shift(-1)
events["wait_h"] = (g["timestamp"].shift(-1) - events["timestamp"]).dt.total_seconds() / 3600

dfg = (
    events.dropna(subset=["next_activity"])
    .groupby(["activity", "next_activity"])
    .agg(freq=("case_id", "size"), mean_wait_h=("wait_h", "mean"))
    .reset_index()
    .sort_values("freq", ascending=False)
)

print(variants)
print(cycle_time_h)
print(cycle_time_h.mean(), cycle_time_h.median())
print(dfg)
```

**Output**

Variants (3 distinct traces across 4 cases):

| Variant | Cases |
| --- | --- |
| Submit Request → Review Request → Approve → Archive | 2 |
| Submit Request → Review Request → Request Info → Review Request → Approve → Archive | 1 |
| Submit Request → Review Request → Reject | 1 |

Cycle times: C1 = 25.5 h, C2 = 50.5 h, C3 = 8.25 h, C4 = 5.0 h. The mean is 22.3125 h and the median is 16.875 h.

Directly-follows relations (computed from the sample log, ties in frequency may appear in any order):

| From | To | Frequency | Mean wait (h) |
| --- | --- | --- | --- |
| Submit Request | Review Request | 4 | 2.25 |
| Review Request | Approve | 3 | 11.00 |
| Approve | Archive | 3 | 0.42 |
| Review Request | Request Info | 1 | 18.00 |
| Request Info | Review Request | 1 | 24.00 |
| Review Request | Reject | 1 | 4.00 |

The data shows a long wait between Review Request and Approve (11 h on average) and a rework loop (Review Request → Request Info → Review Request) that dominates the slowest case.

#### Hands-On: Discovery and Conformance with pm4py

pm4py is an open-source Python process mining library. API names and return signatures can differ across versions, so verify against the documentation for the installed version.

```python
import pm4py

# Reusing the `events` DataFrame from the previous example
df = pm4py.format_dataframe(
    events[["case_id", "activity", "timestamp", "resource"]],
    case_id="case_id",
    activity_key="activity",
    timestamp_key="timestamp",
)

# Directly-follows graph
dfg, start_acts, end_acts = pm4py.discover_dfg(df)

# Inductive Miner -> Petri net, with optional noise filtering
net, im, fm = pm4py.discover_petri_net_inductive(df, noise_threshold=0.0)

# Conformance and quality metrics
fit  = pm4py.fitness_token_based_replay(df, net, im, fm)
prec = pm4py.precision_token_based_replay(df, net, im, fm)

# BPMN export for human review
bpmn = pm4py.discover_bpmn_inductive(df)
pm4py.write_bpmn(bpmn, "discovered_process.bpmn")
```

---

### Process Modeling

#### Purposes and Levels of Models

| Model level | Audience | Precision | Example use |
| --- | --- | --- | --- |
| Descriptive | Business stakeholders | Low to medium | Shared understanding, training, documentation |
| Analytical | Analysts | Medium to high (times, costs, probabilities) | Simulation, what-if analysis |
| Executable | Engineers and process engines | Full (data, expressions, service bindings) | Orchestration, workflow automation |

A single diagram rarely serves all three purposes. Keeping them separate (or at least layered) avoids models that are too detailed for stakeholders and too vague for engines.

#### Notations

| Notation | Formal basis | Primary use |
| --- | --- | --- |
| BPMN 2.0 (OMG; ISO/IEC 19510) | Execution semantics defined in the specification | Business modeling and executable orchestration |
| EPC (Event-driven Process Chain) | Informal, strong in ERP contexts | Business-level documentation |
| UML Activity Diagrams | UML metamodel | Software-oriented flows |
| Petri nets | Mathematical, token-based | Analysis, verification, process mining theory |
| Process trees | Block-structured tree | Discovery output with soundness guarantees |
| DMN (Decision Model and Notation) | Decision tables, FEEL expressions | Decision logic separated from flow |
| CMMN (Case Management Model and Notation) | Case-centric, event-driven | Knowledge-intensive, unpredictable work |

#### BPMN 2.0 Core Elements

| Category | Elements | Notes |
| --- | --- | --- |
| Events | Start, intermediate, end; types such as message, timer, error, signal | Circles; catching vs throwing |
| Activities | Task (user, service, script, manual, business rule, send, receive), sub-process, call activity | Rounded rectangles |
| Gateways | Exclusive (XOR), parallel (AND), inclusive (OR), event-based, complex | Diamonds |
| Connecting objects | Sequence flow, message flow, association | Sequence flow stays inside a pool, message flow crosses pools |
| Swimlanes | Pool (participant), lane (role) | Show responsibility |
| Data and artifacts | Data object, data store, group, text annotation | Documentation and data flow |

**BPMN Gateway Semantics**

- **XOR:** exactly one outgoing path is taken based on conditions.
- **AND:** all outgoing paths run in parallel and the join waits for all.
- **OR:** one or more paths run based on conditions, and the join waits for all activated paths. It is powerful but hard to reason about.

#### Minimal Executable-Style BPMN Example

The following BPMN XML models a request approval. It contains the semantic model only (no diagram-interchange section), so a tool will import it but needs to auto-layout it.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<bpmn:definitions
    xmlns:bpmn="http://www.omg.org/spec/BPMN/20100524/MODEL"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    id="Definitions_1"
    targetNamespace="http://example.org/bpmn">

  <bpmn:process id="request_approval" name="Request Approval" isExecutable="true">
    <bpmn:startEvent id="start" name="Request received"/>
    <bpmn:userTask id="review" name="Review request"/>
    <bpmn:exclusiveGateway id="decision" name="Approved?"/>
    <bpmn:serviceTask id="issue" name="Issue document"/>
    <bpmn:userTask id="notify" name="Notify rejection"/>
    <bpmn:endEvent id="end_ok" name="Completed"/>
    <bpmn:endEvent id="end_rejected" name="Rejected"/>

    <bpmn:sequenceFlow id="f1" sourceRef="start"    targetRef="review"/>
    <bpmn:sequenceFlow id="f2" sourceRef="review"   targetRef="decision"/>
    <bpmn:sequenceFlow id="f3" name="Yes" sourceRef="decision" targetRef="issue">
      <bpmn:conditionExpression xsi:type="bpmn:tFormalExpression">approved == true</bpmn:conditionExpression>
    </bpmn:sequenceFlow>
    <bpmn:sequenceFlow id="f4" name="No" sourceRef="decision" targetRef="notify">
      <bpmn:conditionExpression xsi:type="bpmn:tFormalExpression">approved == false</bpmn:conditionExpression>
    </bpmn:sequenceFlow>
    <bpmn:sequenceFlow id="f5" sourceRef="issue"  targetRef="end_ok"/>
    <bpmn:sequenceFlow id="f6" sourceRef="notify" targetRef="end_rejected"/>
  </bpmn:process>
</bpmn:definitions>
```

The expression language (`approved == true` here) is engine-specific. Executable engines also need task bindings (for example, a worker type for the service task) that are vendor extensions. [Inference: exact attribute names for those bindings vary by engine and version.]

**Example: As-Is Process with Rework**

```mermaid
flowchart LR
    S(["Request received"]) --> A["Register request"]
    A --> B["Review request"]
    B --> X{"Complete?"}
    X -- "No" --> C["Request missing information"]
    C --> B
    X -- "Yes" --> D{"Approved?"}
    D -- "Yes" --> E["Issue document"]
    D -- "No" --> F["Notify rejection"]
    E --> Z(["Case closed"])
    F --> Z
```

#### Modeling Guidelines

The Seven Process Modeling Guidelines (7PMG, Mendling, Reijers, and van der Aalst) are empirically grounded rules for understandable models:

1. Use as few elements as possible.
2. Minimize the routing paths per element.
3. Use one start event and one end event where possible.
4. Model as structured as possible (matching splits and joins).
5. Avoid OR routing elements.
6. Use verb-object activity labels (for example, "Review request").
7. Decompose a model with more than about 50 elements.

**Additional Conventions**

- Name events as states or occurrences ("Invoice received"), activities as actions, and gateways as questions.
- Model the happy path first, then exceptions, to avoid unreadable diagrams.
- Keep one level of abstraction per diagram.
- Maintain a glossary and consistent naming across the model repository.

#### Process Models and Decision Models

Embedding every business rule as gateway branching makes models large and fragile. A common pattern is to model the flow in BPMN and externalize complex rules as DMN decision tables, invoked by a business rule task. Rules then change without redeploying the process.

---

### Process Analysis

#### Qualitative Analysis

- **Value-added analysis:** classify each step as value-adding, business value-adding (required but not valued by the customer), or non-value-adding (waste).
- **Root-cause analysis:** cause-effect (fishbone) diagrams and the "5 Whys".
- **Waste identification:** typical categories include handoffs, rework, waiting, duplicate data entry, unnecessary approvals, and over-processing.
- **Issue register:** each issue is documented with description, affected cases, impact, and an estimated frequency.

#### Quantitative Analysis

**Core metrics**

- **Cycle time (CT):** elapsed time from case start to case end.
- **Processing time:** time spent actively working.
- **Waiting time:** time in queues or between handoffs. In many administrative processes, waiting time dominates cycle time. [Inference: this is a frequent empirical observation, not a universal rule.]
- **Cycle time efficiency:**

$$CTE = \frac{\text{theoretical (processing) cycle time}}{\text{cycle time}}$$

- **Throughput:** cases completed per unit time.
- **Rework rate:** share of cases that repeat an activity.

**Little's Law** relates average work in progress, arrival rate, and cycle time in steady state:

$$WIP = \lambda \times CT$$

**Flow analysis rules** for estimating expected cycle time of block-structured models:

- Sequence: sum of the cycle times.
- Exclusive choice: probability-weighted average, $\sum p_i \cdot CT_i$.
- Parallel split-join: the maximum of the branch cycle times, $\max(CT_i)$.
- Rework loop with repetition probability $r$: $CT_{loop} = \frac{t}{1-r}$.

**Example**

Activity A takes 2 h. An exclusive choice then routes 70% of cases to B (4 h) and 30% to C (6 h). Then D takes 1 h and is repeated with probability $r = 0.2$.

$$CT = 2 + (0.7 \times 4 + 0.3 \times 6) + \frac{1}{1 - 0.2} = 2 + 4.6 + 1.25 = 7.85 \text{ h}$$

**Queueing and resource utilization**

For a station with arrival rate $\lambda$, service rate $\mu$ per resource, and $c$ resources:

$$\rho = \frac{\lambda}{c\mu}$$

For a single-server (M/M/1) queue, the mean queue waiting time is:

$$W_q = \frac{\rho}{\mu(1-\rho)}$$

As $\rho$ approaches 1, waiting time grows sharply. Running resources near full utilization therefore produces long queues, and this is a frequent hidden cause of delay.

**Simulation.** Business process simulation combines a model, arrival rates, processing-time distributions, resource pools, and branching probabilities to estimate the effect of redesign options before implementing them. Simulation parameters should be calibrated from event-log data wherever possible.

#### Conformance Analysis

Conformance checking compares behavior against a reference. Typical findings: skipped mandatory steps, wrong ordering (for example, payment before approval), segregation-of-duties violations, and unauthorized paths. Methods include token-based replay, alignments, and rule-based checks (declarative constraints such as "A must eventually be followed by B").

---

### Process Redesign

#### Devil's Quadrangle

Redesign decisions trade off four performance dimensions: **time, cost, quality, and flexibility**. Improving one often degrades another (for example, adding a control step improves quality but increases time and cost). Each redesign option should be evaluated against all four.

#### ESIA Framework

A practical redesign checklist (Dumas et al., *Fundamentals of Business Process Management*):

| Lever | Questions to ask | Example |
| --- | --- | --- |
| Eliminate | Is this step necessary? | Remove an approval that is overridden in almost every case |
| Simplify | Can the step or form be made simpler? | Reduce a form to the minimum fields |
| Integrate | Can steps, systems, or roles be merged? | Replace re-keying between two systems with an interface |
| Automate | Can a system do it? | Rule-based eligibility checks, document generation |

Reijers and Mansar catalog further redesign heuristics, such as parallelism (run independent tasks concurrently), triage, task composition, and knockout ordering (check the most likely rejection reasons first).

#### From Analysis to Automation

Typical candidates for process automation (workflow, RPA, or intelligent document processing) are high-volume, rule-based tasks with digital inputs and stable procedures. Automating a broken process only produces broken output faster, so redesign should precede automation. [Inference: this is a widely accepted practitioner principle, not a measured law.]

---

### Implementation and Monitoring

#### Business Process Management Systems

A **BPM system (BPMS)** is a platform that combines process modeling, an execution engine, task management, integration, monitoring, and often decision management. Open-source and commercial engines exist; BPMN 2.0 is the common interchange format, although vendor extensions mean portability is partial.

**Typical architecture**

- **Modeler:** design BPMN and DMN.
- **Engine:** instantiate and execute process models, persist state, manage timers and events.
- **Task and worker layer:** human task lists, service workers, or API connectors.
- **Integration layer:** REST/messaging connectors to line-of-business systems.
- **Monitoring and analytics:** operational dashboards and exported event data.

#### Monitoring and Continuous Improvement

- **Process KPIs:** define a small set per process (cycle time, first-pass yield, backlog, SLA adherence, rework rate, cost per case).
- **Dashboards and alerts:** near-real-time views of running cases.
- **Drift detection:** processes change over time as people adapt and systems are updated. Periodic re-discovery from fresh logs detects concept drift.
- **Predictive and prescriptive monitoring:** predict remaining time, outcome, or next activity for running cases, then recommend interventions. These models need validation against the process's own data. [Unverified: accuracy varies widely by dataset and method.]

---

### BPM Governance and Maturity

#### Governance Roles

| Role | Responsibility |
| --- | --- |
| Process owner | Accountable for end-to-end performance and improvement |
| Process manager | Day-to-day operation of one process |
| Process analyst | Discovery, modeling, analysis |
| Process participants | Execute and give operational feedback |
| BPM center of excellence | Standards, methods, tooling, training, repository stewardship |

#### Maturity Models

BPM capability is often assessed across six core elements (Rosemann and vom Brocke): **strategic alignment, governance, methods, information technology, people, and culture**. Maturity models commonly use a five-level pattern, similar to CMMI-style staged models.

| Level | Characteristic | Typical discovery and modeling practice |
| --- | --- | --- |
| 1. Initial / ad hoc | Processes are undocumented and person-dependent | Tacit knowledge, no models |
| 2. Repeatable / documented | Key processes documented, inconsistent notation | Isolated diagrams and SOPs |
| 3. Defined | Standard notation, process architecture, owners assigned | Governed model repository, BPMN standards |
| 4. Managed / measured | Processes measured quantitatively | Process mining, KPI dashboards, simulation |
| 5. Optimizing | Continuous, data-driven improvement and automation | Continuous process mining, predictive monitoring, automated redesign loops |

Digital maturity assessments commonly use process visibility as an indicator: the share of core processes that are modeled, owned, instrumented with event data, and monitored.

---

### Sustainability Dimensions

#### Process-Level Resource Footprint (Green BPM)

Process models and event logs make the resource profile of work visible. Typical sustainability indicators attached to process activities:

- Paper and print volume, courier or travel trips avoided by digitalization.
- Number of manual handoffs and rework loops (wasted effort and compute).
- Energy use of supporting systems.
- Data storage and retention volume.

An activity-based estimate of the energy attributable to a case $\sigma$ can be written as:

$$E_{case} = \sum_{a \in \sigma} P_a \cdot t_a$$

where $P_a$ is the average power draw associated with activity $a$ and $t_a$ is its duration, and the carbon footprint is $C = E_{case} \cdot EF$ with $EF$ the emission factor of the electricity supply. [Inference: this is a modeling approach, not a standardized method. It requires measured or credibly estimated power data per activity, and shared infrastructure makes attribution approximate.]

#### Sustainability of the BPM Program

- **Model decay:** unmaintained models quickly diverge from reality. Assign owners, review cadence, and retire obsolete models.
- **Single source of truth:** one governed repository reduces duplicated, conflicting diagrams.
- **Compute and storage cost of analytics:** process mining on large logs consumes resources. Sample, aggregate, and set retention limits.
- **Knowledge continuity:** documented, standardized processes reduce dependence on individuals and survive staff turnover.
- **Compliance traceability:** conformance checking against event data supports auditing and reporting obligations. [Unverified: specific regulatory acceptance of process-mining evidence varies by jurisdiction and auditor.]

---

### Implementation Roadmap

1. **Scope and prioritize:** build the process map, score processes, and select a pilot with clear business value and accessible data.
2. **Secure data and governance:** identify source systems, data owners, privacy constraints, and the case notion.
3. **Discover:** combine interviews and document analysis with process mining of the pilot's event log.
4. **Validate:** review discovered models with process participants to confirm that the data reflects reality.
5. **Analyze:** measure cycle time, waiting time, rework, and conformance. Quantify impact and rank issues.
6. **Redesign:** apply ESIA and redesign heuristics, evaluate options with the devil's quadrangle and simulation.
7. **Implement:** configure workflow or automation, train staff, and manage change.
8. **Monitor and iterate:** track KPIs, re-run discovery periodically, and feed findings back into the portfolio.

**Common Pitfalls**

- Modeling for its own sake: producing diagrams without a decision or improvement goal.
- Trusting a single evidence source (only interviews, or only logs).
- Over-detailed models that nobody reads or maintains.
- Choosing the wrong case notion and drawing conclusions from distorted flows.
- Ignoring data privacy when handling resource-level event data.
- Automating before redesigning.
- No process owner, so findings have no one to act on them.

**Best Practices**

- Start from a business question, then choose discovery and analysis methods to answer it.
- Treat the event log as a product with a documented schema, quality checks, and a refresh process.
- Combine quantitative (log) and qualitative (people) evidence, and reconcile disagreements explicitly.
- Keep notation standardized (BPMN subset) and enforce the 7PMG guidelines in reviews.
- Define a minimal KPI set per process and tie it to a named owner.

---

**Conclusion**

Process discovery makes the real process visible, modeling makes it communicable and analyzable, and BPM makes improvement continuous and accountable. For digital maturity, the practical sequence is to identify and prioritize processes, discover them using both human and data-driven evidence, model them in a standard notation, analyze performance and conformance quantitatively, redesign before automating, and monitor for drift. Sustainability follows from the same practices: visible, governed, measured processes expose waste and resource use, and a maintained model repository keeps the organization's process knowledge usable over time.

**Related Topics**

- Process mining tooling and object-centric process mining (OCEL)
- Task mining and user-interaction analytics
- Robotic Process Automation (RPA) candidate selection and bot governance
- Intelligent document processing and AI-assisted decision automation
- DMN decision modeling and rules management
- Workflow orchestration engines and BPMN execution
- Business process simulation and digital twins of organizations
- Process performance management and KPI design
- BPM maturity assessment and capability roadmaps
- Green BPM and sustainability metrics for digital operations
- Compliance monitoring, audit analytics, and segregation-of-duties checks
- Predictive process monitoring and prescriptive analytics

**References**

- Dumas, La Rosa, Mendling, Reijers. *Fundamentals of Business Process Management*, 2nd ed., Springer, 2018.
- van der Aalst. *Process Mining: Data Science in Action*, 2nd ed., Springer, 2016.
- IEEE Task Force on Process Mining. *Process Mining Manifesto*, 2011.
- OMG. *Business Process Model and Notation (BPMN) 2.0*; ISO/IEC 19510:2013.
- IEEE 1849-2016. *XES Standard for Event Data*.
- Mendling, Reijers, van der Aalst. "Seven process modeling guidelines (7PMG)." *Information and Software Technology*, 2010.
- Leemans, Fahland, van der Aalst. "Discovering block-structured process models from event logs: a constructive approach." 2013.
- Rozinat, van der Aalst. "Conformance checking of processes based on monitoring real behavior." *Information Systems*, 2008.
- Reijers, Mansar. "Best practices in business process redesign." *Omega*, 2005.
- Rosemann, vom Brocke. "The Six Core Elements of Business Process Management." In *Handbook on Business Process Management 1*, Springer, 2010.