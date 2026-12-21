## Process Mining and Task Mining


### Overview

**Process mining** is a family of techniques that extract knowledge from **event data** recorded by information systems (ERP, CRM, document management, ticketing, case management). It discovers how processes actually run, checks them against rules or models, and shows where time, cost, and quality are lost.

**Task mining** captures **user-interface (UI) interaction data** from employee desktops, such as application switches, clicks, window titles, and field edits. It reveals the manual, fragmented work that happens between and around system transactions and never appears in a back-end event log.

The two are complementary:

- Process mining sees *what the systems recorded*. It is strong on end-to-end flow, handoffs, waiting time, and compliance.
- Task mining sees *what people did on their screens*. It is strong on task-level detail, copy-paste work between applications, and automation candidates.

For digital maturity, both turn assumptions about how work is done into measured evidence. Sustainability benefits follow from that evidence: less rework and manual re-entry, fewer wasted compute and paper cycles, and a measurable baseline for improvement.

**Key Points**

- Process mining operates on **event logs** with at least three attributes: case ID, activity, and timestamp.
- The three classical process mining types are **discovery**, **conformance checking**, and **enhancement**.
- Task mining operates on **UI event streams** and must first segment them into task instances before analysis.
- Task mining captures personal work behavior, so privacy design (masking, consent, minimization) is a first-class requirement, not an add-on.
- Data quality bounds the quality of every finding. A poorly chosen case notion or unreliable timestamps distort results.
- The usual outcome is a prioritized list of improvement and automation candidates, not just a diagram.

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="100%" role="img" aria-label="Process Mining and Task Mining Architecture (svg_diagram)">
<title>Process Mining and Task Mining Architecture (svg_diagram)</title>
<rect x="150" y="8" width="460" height="34" rx="8" fill="#f3f4f6" stroke="#9ca3af" />
<text x="380" y="31" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111827">Process Mining and Task Mining Architecture (svg_diagram)</text>
<rect x="20" y="70" width="200" height="70" rx="10" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5" />
<text x="120" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Back-end systems</text>
<text x="120" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">ERP, CRM, DMS, ticketing</text>
<rect x="20" y="200" width="200" height="70" rx="10" fill="#fef3c7" stroke="#d97706" stroke-width="1.5" />
<text x="120" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">User desktops</text>
<text x="120" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Clicks, windows, app usage</text>
<rect x="270" y="70" width="190" height="70" rx="10" fill="#e0e7ff" stroke="#4f46e5" stroke-width="1.5" />
<text x="365" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Event log extraction</text>
<text x="365" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Case ID, activity, timestamp</text>
<rect x="270" y="200" width="190" height="70" rx="10" fill="#fee2e2" stroke="#dc2626" stroke-width="1.5" />
<text x="365" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Capture agent and filter</text>
<text x="365" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Masking, consent, redaction</text>
<rect x="510" y="115" width="230" height="110" rx="10" fill="#d1fae5" stroke="#059669" stroke-width="1.5" />
<text x="625" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Process intelligence platform</text>
<text x="625" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Discovery, conformance,</text>
<text x="625" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">performance, task clustering,</text>
<text x="625" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">variant analysis</text>
<rect x="510" y="265" width="230" height="70" rx="10" fill="#ede9fe" stroke="#7c3aed" stroke-width="1.5" />
<text x="625" y="293" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Insights and actions</text>
<text x="625" y="313" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Bottlenecks, deviations, automation</text>
<line x1="220" y1="105" x2="268" y2="105" stroke="#6b7280" stroke-width="2" marker-end="url(#pmarrow)" />
<line x1="220" y1="235" x2="268" y2="235" stroke="#6b7280" stroke-width="2" marker-end="url(#pmarrow)" />
<line x1="460" y1="105" x2="508" y2="150" stroke="#6b7280" stroke-width="2" marker-end="url(#pmarrow)" />
<line x1="460" y1="235" x2="508" y2="190" stroke="#6b7280" stroke-width="2" marker-end="url(#pmarrow)" />
<line x1="625" y1="225" x2="625" y2="263" stroke="#6b7280" stroke-width="2" marker-end="url(#pmarrow)" />
</svg>

---

### Process Mining Foundations

#### Core Terminology

| Term | Definition |
| --- | --- |
| Event | One recorded occurrence: an activity for a case at a point in time |
| Case | One process instance (for example, one service request) |
| Trace | The ordered sequence of activities of a single case |
| Variant | A distinct trace. Many cases can share one variant |
| Event log | A collection of events grouped into cases |
| Directly-follows relation | Activity $a$ is immediately followed by $b$ in at least one trace, written $a >_L b$ |
| Case notion | The choice of what identifies a case. It determines what the model shows |

#### Process Mining Types

1. **Discovery:** construct a process model from an event log with no prior model.
2. **Conformance checking:** compare a model or rule set against an event log to find deviations.
3. **Enhancement:** extend or repair a model using log data (performance, bottlenecks, resource behavior).

Analysis can be viewed from several **perspectives**: control-flow (ordering of activities), organizational (who does what, handovers), case (attributes of cases), and time (durations, waiting, throughput).

#### Play-In, Play-Out, Replay

- **Play-in:** infer a model from behavior (discovery).
- **Play-out:** generate behavior from a model (simulation).
- **Replay:** run observed behavior against a model (conformance, performance annotation).

```mermaid
flowchart TD
    SRC["Source systems"] --> EXT["Extraction and case correlation"]
    EXT --> PREP["Cleaning, filtering, abstraction, pseudonymization"]
    PREP --> LOG["Event log"]
    LOG --> DISC["Discovery"]
    DISC --> MODEL["Discovered model"]
    RULES["Reference model or rules"] --> CONF["Conformance checking"]
    LOG --> CONF
    MODEL --> CONF
    LOG --> PERF["Enhancement and performance analysis"]
    MODEL --> PERF
    CONF --> FIND["Findings: deviations, rework, bottlenecks, variants"]
    PERF --> FIND
    FIND --> ACT["Redesign, automation, controls"]
    ACT --> SRC
```

---

### Event Data

#### Event Log Attributes

Mandatory attributes are **case ID**, **activity**, and **timestamp**. Common optional attributes are:

- Resource (person or system) and organizational unit.
- Lifecycle transition (`start`, `complete`). This separates processing time from waiting time.
- Cost, outcome, document or object identifiers, and channel.

Without start and complete timestamps, the time between two consecutive events mixes waiting and working time.

#### Data Standards

- **XES (IEEE 1849-2016):** an XML-based standard for event logs with extensions such as concept, time, organization, and lifecycle.
- **OCEL (Object-Centric Event Log):** a format in which an event can relate to several objects of different types. OCEL 2.0 is the current line of the standard. [Unverified: confirm the latest version and schema on the official OCEL site.]
- **CSV or relational tables:** the most common practical exchange format, typically mapped to case ID, activity, and timestamp columns at import.

#### Extraction from a Relational Source

When a system stores status changes in a history table, an event log can be derived directly:

```sql
SELECT
    r.id::text         AS case_id,
    h.to_status        AS activity,
    h.changed_at       AS event_time,
    h.changed_by       AS resource
FROM requests r
JOIN request_status_history h ON h.request_id = r.id
ORDER BY r.id, h.changed_at;
```

In ERP systems, events are usually reconstructed from document tables and change-log tables. Each business object's creation and change timestamps become events, and document flow links them into a case.

#### Event Log Quality

The Process Mining Manifesto classifies log maturity on a five-star scale, from manually reconstructed logs with unreliable timestamps to automatically recorded, semantically annotated logs.

| Problem | Effect | Mitigation |
| --- | --- | --- |
| Ambiguous case notion | Distorted flows, duplicated or merged cases | Choose the case notion per question, or use object-centric logs |
| Coarse or batch timestamps | Wrong ordering and durations | Use lifecycle timestamps, verify time zones, drop date-only events from timing analysis |
| Too fine-grained events | Unreadable spaghetti models | Abstract technical events (field updates) into business activities |
| Missing events | Invisible work, false "skips" | Combine with task mining or interviews |
| Personal data | Privacy risk | Pseudonymize resources, minimize attributes at extraction |

#### Object-Centric Event Data

Classic logs force every event into exactly one case. In real systems an event often touches several objects at once (an order, its items, an invoice). Flattening to one case ID duplicates events and produces misleading counts (the "convergence" and "divergence" problems).

**Object-centric process mining** keeps events related to multiple objects of multiple types. An OCEL contains events, objects, event-to-object relations, and object-to-object relations.

Illustrative structure of an OCEL 2.0 JSON file (abbreviated):

```json
{
  "objectTypes": [{"name": "order", "attributes": []}, {"name": "invoice", "attributes": []}],
  "eventTypes":  [{"name": "Create Order", "attributes": []}, {"name": "Issue Invoice", "attributes": []}],
  "objects": [
    {"id": "o1", "type": "order", "attributes": [], "relationships": []},
    {"id": "i1", "type": "invoice", "attributes": [], "relationships": [{"objectId": "o1", "qualifier": "for"}]}
  ],
  "events": [
    {"id": "e1", "type": "Create Order", "time": "2026-03-02T08:00:00Z", "attributes": [],
     "relationships": [{"objectId": "o1", "qualifier": "creates"}]},
    {"id": "e2", "type": "Issue Invoice", "time": "2026-03-03T09:00:00Z", "attributes": [],
     "relationships": [{"objectId": "i1", "qualifier": "creates"}, {"objectId": "o1", "qualifier": "refers"}]}
  ]
}
```

[Unverified: field names and structure are shown from general knowledge of the specification. Verify against the published schema before implementing an exporter.]

---

### Process Discovery Algorithms

#### Definitions Used by the Algorithms

- Causality: $a \to b$ if $a >_L b$ and not $b >_L a$.
- Parallelism: $a \parallel b$ if $a >_L b$ and $b >_L a$.
- Choice (no direct relation): $a \# b$ if neither $a >_L b$ nor $b >_L a$.

#### Algorithm Overview

| Algorithm | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Directly-follows graph (DFG) | Nodes are activities, edges are directly-follows pairs with frequency or time | Simple, fast, scalable, default in most tools | Cannot represent concurrency or choice precisely, may show paths that never co-occur |
| Alpha algorithm | Derives a Petri net from causality, parallelism, and choice relations | Foundational, easy to teach | Sensitive to noise, short loops, non-free-choice constructs |
| Heuristics Miner | Uses frequency-based dependency measures | Noise tolerant | No soundness guarantee |
| Inductive Miner | Recursively splits the log using process-tree operators (sequence, exclusive choice, parallel, loop) | Sound, block-structured models. Infrequent-behavior variant adds noise filtering | Block-structured output can be imprecise (overgeneralizes) |
| Split Miner | Builds a filtered DFG, then adds split and join gateways | Strong balance of fitness and precision, simple models | Output is BPMN-oriented and needs tuning of thresholds |

The Heuristics Miner dependency measure between $a$ and $b$ is:

$$a \Rightarrow_L b = \frac{|a >_L b| - |b >_L a|}{|a >_L b| + |b >_L a| + 1}$$

For example, if $a$ is followed by $b$ 45 times and $b$ by $a$ never, the value is $45/46 \approx 0.978$ (strong dependency). If it happened once, it is $1/2 = 0.5$, so rare observations get lower confidence.

#### Quality Dimensions

| Dimension | Question |
| --- | --- |
| Replay fitness | Can the model replay the observed behavior? |
| Precision | Does the model avoid allowing much more behavior than observed? |
| Generalization | Does the model avoid overfitting the sample log? |
| Simplicity | Is the model as simple as possible? |

Token-based replay fitness uses missing ($m$), consumed ($c$), remaining ($r$), and produced ($p$) tokens:

$$fitness = \frac{1}{2}\left(1 - \frac{m}{c}\right) + \frac{1}{2}\left(1 - \frac{r}{p}\right)$$

With $m=2$, $c=20$, $r=1$, $p=21$, the fitness is $0.5(0.9) + 0.5(0.952) \approx 0.926$.

Alignment-based fitness compares the cost of the optimal alignment with the worst-case alignment cost:

$$fitness = 1 - \frac{\delta(\text{optimal alignment})}{\delta(\text{worst-case alignment})}$$

Fitness and precision are often combined into an F-score:

$$F = 2 \cdot \frac{fitness \cdot precision}{fitness + precision}$$

For fitness $0.95$ and precision $0.80$, $F = \frac{2 \times 0.95 \times 0.80}{1.75} \approx 0.869$.

No algorithm maximizes all four dimensions at once. [Inference: for compliance work, favor fitness and precision. For stakeholder communication, favor simplicity.]

---

### Hands-On: Exploring an Event Log with pandas

**Example**

A small service-request log with five cases. Case C3 skips the verification step, and C2 contains a rework loop.

```python
import pandas as pd

rows = [
    ("C1", "Register",     "2026-03-02 08:00", "Clerk A"),
    ("C1", "Verify",       "2026-03-02 09:00", "Officer B"),
    ("C1", "Approve",      "2026-03-02 13:00", "Manager C"),
    ("C1", "Release",      "2026-03-02 13:30", "System"),

    ("C2", "Register",     "2026-03-02 09:00", "Clerk A"),
    ("C2", "Verify",       "2026-03-02 11:00", "Officer B"),
    ("C2", "Request Docs", "2026-03-03 09:00", "Officer B"),
    ("C2", "Verify",       "2026-03-04 09:00", "Officer B"),
    ("C2", "Approve",      "2026-03-04 15:00", "Manager C"),
    ("C2", "Release",      "2026-03-04 15:30", "System"),

    ("C3", "Register",     "2026-03-03 08:00", "Clerk A"),
    ("C3", "Approve",      "2026-03-03 08:30", "Manager C"),
    ("C3", "Release",      "2026-03-03 09:00", "System"),

    ("C4", "Register",     "2026-03-03 10:00", "Clerk A"),
    ("C4", "Verify",       "2026-03-03 11:00", "Officer B"),
    ("C4", "Reject",       "2026-03-03 15:00", "Manager C"),

    ("C5", "Register",     "2026-03-04 08:00", "Clerk A"),
    ("C5", "Verify",       "2026-03-04 10:00", "Officer B"),
    ("C5", "Approve",      "2026-03-04 12:00", "Manager C"),
    ("C5", "Release",      "2026-03-04 12:30", "System"),
]
df = pd.DataFrame(rows, columns=["case_id", "activity", "timestamp", "resource"])
df["timestamp"] = pd.to_datetime(df["timestamp"])
df = df.sort_values(["case_id", "timestamp"]).reset_index(drop=True)

g = df.groupby("case_id")

# 1. Variants
variants = g["activity"].apply(lambda s: " > ".join(s)).value_counts()

# 2. Cycle time per case (hours)
cycle_h = g["timestamp"].agg(lambda s: (s.max() - s.min()).total_seconds() / 3600)

# 3. Directly-follows graph with frequency and mean waiting time
df["next_activity"] = g["activity"].shift(-1)
df["wait_h"] = (g["timestamp"].shift(-1) - df["timestamp"]).dt.total_seconds() / 3600
dfg = (
    df.dropna(subset=["next_activity"])
      .groupby(["activity", "next_activity"])
      .agg(freq=("case_id", "size"), mean_wait_h=("wait_h", "mean"))
      .reset_index()
      .sort_values(["freq", "activity"], ascending=[False, True])
)

# 4. Rework rate: share of cases where an activity repeats
rework_rate = g["activity"].apply(lambda s: s.duplicated().any()).mean()

# 5. Rule-based conformance: "Verify" must occur before "Approve"
def violates(trace):
    return "Approve" in trace and (
        "Verify" not in trace or trace.index("Verify") > trace.index("Approve")
    )

violations = g["activity"].apply(lambda s: violates(s.tolist()))

print(variants)
print(cycle_h, cycle_h.mean(), cycle_h.median())
print(dfg)
print(rework_rate)
print(violations[violations].index.tolist(), violations.mean())
```

**Output**

Variants (4 distinct traces across 5 cases):

| Variant | Cases |
| --- | --- |
| Register > Verify > Approve > Release | 2 |
| Register > Verify > Request Docs > Verify > Approve > Release | 1 |
| Register > Approve > Release | 1 |
| Register > Verify > Reject | 1 |

Cycle times: C1 = 5.5 h, C2 = 54.5 h, C3 = 1.0 h, C4 = 5.0 h, C5 = 4.5 h. The mean is 14.1 h and the median is 5.0 h. The large gap between mean and median shows that one slow case dominates the average.

Directly-follows relations (15 edges in total across 20 events; ties in frequency can appear in a different order):

| From | To | Frequency | Mean wait (h) |
| --- | --- | --- | --- |
| Approve | Release | 4 | 0.5 |
| Register | Verify | 4 | 1.5 |
| Verify | Approve | 3 | 4.0 |
| Register | Approve | 1 | 0.5 |
| Request Docs | Verify | 1 | 24.0 |
| Verify | Reject | 1 | 4.0 |
| Verify | Request Docs | 1 | 22.0 |

Rework rate is 0.2 (only C2 repeats an activity). The rule "Verify before Approve" is violated by C3, so the violation rate is 0.2.

**Key Points (interpretation)**

- The rework loop (Verify, Request Docs, Verify) contains two waits of 22 h and 24 h. Together they account for most of the slowest case's duration.
- The Register → Approve edge is a control bypass. Conformance checking turns it into a countable, investigable finding.

### Hands-On: Discovery and Conformance with pm4py

pm4py is an open-source Python process mining library. Function names and return types differ between versions, so verify against the documentation of the installed version.

```python
import pandas as pd
import pm4py

# Map columns to pm4py's standard attribute names
log_df = df[["case_id", "activity", "timestamp", "resource"]].rename(columns={
    "case_id": "case:concept:name",
    "activity": "concept:name",
    "timestamp": "time:timestamp",
    "resource": "org:resource",
})

# Variants and a directly-follows graph
variants_pm = pm4py.get_variants(log_df)
dfg, start_acts, end_acts = pm4py.discover_dfg(log_df)

# Inductive Miner: Petri net (noise_threshold > 0 uses the infrequent-behavior variant)
net, im, fm = pm4py.discover_petri_net_inductive(log_df, noise_threshold=0.0)

# Quality measures
fit_tbr  = pm4py.fitness_token_based_replay(log_df, net, im, fm)
prec_tbr = pm4py.precision_token_based_replay(log_df, net, im, fm)

# Alignment-based diagnostics per trace
alignments = pm4py.conformance_diagnostics_alignments(log_df, net, im, fm)

# Export a BPMN model for human review
bpmn = pm4py.discover_bpmn_inductive(log_df)
pm4py.write_bpmn(bpmn, "discovered_request.bpmn")
```

[Unverified: exact signatures, parameter names, and return structures vary across pm4py releases. Confirm against the version you install.] Object-centric functions (reading OCEL files, object-centric DFGs, flattening to a chosen object type) also exist in recent pm4py releases, and their names should be checked the same way.

---

### Conformance Checking

#### Approaches

| Approach | How it works | Typical use |
| --- | --- | --- |
| Token-based replay | Replays traces on a Petri net and counts missing, remaining, consumed, and produced tokens | Fast fitness estimate, localizing problem areas |
| Alignments | Finds the cheapest mapping between a trace and a model run, with synchronous moves, log moves, and model moves | Precise deviation diagnostics |
| Rule-based checks | Tests business rules directly on the log | Control testing, audits |
| Declarative constraints (Declare) | Templates such as Response, Precedence, Absence over activities | Flexible rules for loosely structured work |

In an alignment, a **log move** is an observed event the model does not allow, and a **model move** is a required model step that is missing in the log. Each carries a cost, and the optimal alignment minimizes total cost.

Two example Declare-style constraints:

- **Response(a, b):** every $a$ is eventually followed by $b$, written $\square(a \rightarrow \Diamond b)$.
- **Precedence(a, b):** $b$ may occur only if $a$ occurred before it. For "Verify before Approve" this is Precedence(Verify, Approve).

#### Typical Findings

- Skipped mandatory steps and wrong ordering (for example, approval before verification).
- Segregation-of-duties conflicts (the same person performing two incompatible steps).
- Unauthorized or undocumented paths.
- Late or missing steps relative to a service-level target.

---

### Enhancement and Performance Analysis

**Core metrics**

- **Throughput (cycle) time:** time from first to last event of a case.
- **Waiting time:** time between activities. It usually dominates elapsed time in administrative processes. [Inference: a frequent empirical observation, not a universal rule.]
- **Rework rate:** share of cases where an activity repeats.
- **Straight-through processing (STP) rate:** the share of cases handled without manual intervention.

$$STP = \frac{\text{cases with no manual activity}}{\text{all cases}}$$

For example, if 3,200 of 4,000 cases complete with no manual activity, $STP = 0.80$.

**Analytical techniques**

- **Variant analysis:** rank variants by frequency and duration. A small number of variants usually covers most cases (Pareto behavior), while a long tail of rare variants carries disproportionate delay or risk. [Inference: the exact distribution varies by process.]
- **Bottleneck analysis:** annotate the model with waiting and service times, and look for edges with high mean or high variance.
- **Social network and handover analysis:** build a graph of who passes work to whom, to find overloaded roles and fragmented ownership.
- **Root-cause analysis:** relate case attributes (channel, region, document type, product) to delays or deviations using filtering, decision trees, or statistical tests.
- **Concept drift detection:** detect when behavior changes over time. Drift can be sudden, gradual, incremental, or recurring.
- **Process simulation:** calibrate arrival rates, resource pools, and processing-time distributions from the log, then evaluate redesign scenarios before implementing them.

#### Predictive and Prescriptive Process Monitoring

Predictive process monitoring estimates, for a running case, its next activity, remaining time, or outcome. Typical pipeline: encode the case prefix (activity counts, last activity, elapsed time, case attributes), train a model (gradient boosting or sequence neural networks), and evaluate on a **temporal** train/test split, not a random one, to avoid leakage. Prescriptive monitoring adds recommended interventions. [Unverified: accuracy and usefulness vary strongly across datasets and methods, so validate on your own data.]

---

### Task Mining

#### What It Captures

Task mining records **user interactions** at the desktop or browser level. Typical captured elements (configurable, and subject to privacy controls):

| Element | Examples | Purpose |
| --- | --- | --- |
| Application and window | App name, window title, URL | Context of work |
| Input events | Click target, keystroke category, copy, paste, shortcut | Action sequence |
| UI element metadata | Field label, button name (via accessibility or UI-automation APIs) | Semantic meaning of actions |
| Timing | Timestamps, idle time, focus duration | Duration and effort |
| Screenshots (optional) | Sampled or event-triggered images | Human review, OCR-based enrichment |

Illustrative (non-standard) UI event record:

```json
{
  "user_id": "u_7f3a",
  "timestamp": "2026-03-02T09:00:05Z",
  "application": "Browser",
  "window_title": "Request #{masked}",
  "action": "paste_field",
  "element": "Applicant Name",
  "duration_ms": 420
}
```

#### Task Mining Pipeline

```mermaid
flowchart TD
    A["Desktop capture agent"] --> B["Privacy filtering: masking, redaction, allow-lists"]
    B --> C["UI event stream"]
    C --> D["Segmentation into task instances"]
    D --> E["Clustering and sequence mining"]
    E --> F["Task variants with frequency, duration, users"]
    F --> G["Automation candidate scoring"]
    G --> H["Specification for workflow or RPA implementation"]
    F --> I["Link to process mining case via anchor identifier"]
```

#### Segmentation: From Raw Events to Tasks

Raw UI streams have no case ID. Common strategies to create task instances:

- **Time-gap sessionization:** a new session starts when idle time exceeds a threshold.
- **Application or window boundaries:** a task begins and ends at specific application switches.
- **Anchor identifiers:** extract a business identifier (request number, ticket ID) from window titles or fields with a pattern, and use it as the case ID. This also links task data to a process-mining case.
- **Start and end markers:** known first and last actions (for example, opening a form and clicking "Submit").
- **Learned segmentation:** machine-learning or sequence-mining methods that find repeated action subsequences. [Unverified: reliability depends on the application mix and noise level.]

#### Task Variant Discovery

After segmentation, tasks are grouped by similarity of their action sequences (exact n-gram matching, edit distance, sequence clustering, or frequent sequential pattern mining). Each cluster is a **task variant** with frequency, duration, and the number of distinct users.

**Example**

Sessionize a small UI stream with a 120-second idle threshold and count 3-step action sequences:

```python
import pandas as pd
from collections import Counter

rows = [
    ("U1", "2026-03-02 09:00:00", "Excel",   "copy_cell"),
    ("U1", "2026-03-02 09:00:05", "Browser", "paste_field"),
    ("U1", "2026-03-02 09:00:12", "Browser", "click_submit"),
    ("U1", "2026-03-02 09:00:20", "Excel",   "copy_cell"),
    ("U1", "2026-03-02 09:00:26", "Browser", "paste_field"),
    ("U1", "2026-03-02 09:00:33", "Browser", "click_submit"),
    ("U1", "2026-03-02 09:10:40", "Excel",   "copy_cell"),
    ("U1", "2026-03-02 09:10:46", "Browser", "paste_field"),
    ("U1", "2026-03-02 09:10:52", "Browser", "click_submit"),
    ("U2", "2026-03-02 14:00:00", "Excel",   "copy_cell"),
    ("U2", "2026-03-02 14:00:07", "Browser", "paste_field"),
    ("U2", "2026-03-02 14:00:15", "Browser", "click_submit"),
]
ui = pd.DataFrame(rows, columns=["user", "ts", "app", "action"])
ui["ts"] = pd.to_datetime(ui["ts"])
ui = ui.sort_values(["user", "ts"]).reset_index(drop=True)

# Sessionize: new session after an idle gap above 120 seconds
gap = ui.groupby("user")["ts"].diff()
new_session = gap.isna() | (gap > pd.Timedelta(seconds=120))
ui["session"] = new_session.groupby(ui["user"]).cumsum()
ui["step"] = ui["app"] + ":" + ui["action"]

counts, users = Counter(), {}
for (user, sess), grp in ui.groupby(["user", "session"]):
    steps = grp["step"].tolist()
    for i in range(len(steps) - 2):
        tri = tuple(steps[i:i + 3])
        counts[tri] += 1
        users.setdefault(tri, set()).add(user)

for tri, n in counts.most_common():
    print(" > ".join(tri), "|", n, "occurrences |", len(users[tri]), "users")
```

**Output**

| Action sequence | Occurrences | Users |
| --- | --- | --- |
| Excel:copy_cell > Browser:paste_field > Browser:click_submit | 4 | 2 |
| Browser:paste_field > Browser:click_submit > Excel:copy_cell | 1 | 1 |
| Browser:click_submit > Excel:copy_cell > Browser:paste_field | 1 | 1 |

The first sequence is a repeated copy-from-spreadsheet, paste-into-web-form, submit pattern performed by both users. It is a strong automation candidate. The other two sequences are windows that straddle two repetitions and show why a fixed-length n-gram needs anchored segmentation to avoid fragments.

#### Automation Candidate Assessment

**Robotic Process Automation (RPA)** is software that replicates user actions in application interfaces. **Intelligent automation** combines RPA with workflow engines, document understanding, and machine learning. Task mining output is typically converted into a process definition document (PDD) or an automation specification.

| Criterion | Favors automation | Against automation |
| --- | --- | --- |
| Rule-basedness | Deterministic decisions | Frequent human judgment |
| Input quality | Structured, digital | Handwritten, ambiguous |
| Volume and frequency | High, recurring | Rare |
| Variance | Few variants, low exception rate | Many exceptions |
| Stability | Stable procedure and application UI | Frequent change |
| Upstream fix available | No simpler fix | Could be eliminated by integrating systems or removing the step |

A first-order estimate of annual benefit:

$$\text{Net benefit} = \frac{N \cdot t \cdot a}{60} \cdot c_h - C_{impl}$$

where $N$ is annual executions, $t$ is minutes per execution, $a$ is the automation success rate, $c_h$ is the hourly labor cost, and $C_{impl}$ is the build and maintenance cost. With $N = 12{,}000$, $t = 4$ min, $a = 0.8$, and $c_h = \$6$ per hour, the saved effort is $12{,}000 \times 4 \times 0.8 / 60 = 640$ hours, worth $3,840 per year before subtracting $C_{impl}$.

Remove or simplify a step before automating it. [Inference: widely accepted practitioner guidance. Automating a flawed step preserves the flaw at higher speed.]

---

### Process Mining and Task Mining Compared

| Aspect | Process mining | Task mining |
| --- | --- | --- |
| Data source | System event logs and tables | Desktop and browser UI events |
| Granularity | Business activities, case level | Clicks, fields, application switches |
| Case ID | Present in system data | Must be derived (segmentation, anchors) |
| Main strength | End-to-end flow, handoffs, compliance | Manual work, task duration, automation specs |
| Blind spot | Work outside recorded systems | Cross-user end-to-end flow unless linked |
| Typical output | Process model, variants, conformance | Task variants, candidate list, UI step detail |
| Privacy exposure | Moderate (resource attributes) | High (user behavior) |
| Typical downstream action | Redesign, controls, workflow | RPA, UI simplification, training |

**Combined use.** Process mining locates the activities and handoffs worth investigating (for example, a long-duration manual step). Task mining then explains what employees actually do within that step. A shared business identifier (such as a request number) links UI task instances to process cases, making end-to-end analysis possible.

---

### Methodology: PM² Project Approach

PM² (Process Mining Project Methodology) structures a mining project into six stages.

```mermaid
flowchart LR
    P1["1 Planning"] --> P2["2 Extraction"]
    P2 --> P3["3 Data processing"]
    P3 --> P4["4 Mining and analysis"]
    P4 --> P5["5 Evaluation"]
    P5 --> P6["6 Process improvement and support"]
    P5 -. "refine questions" .-> P1
    P4 -. "more data needed" .-> P2
```

| Stage | Activities |
| --- | --- |
| Planning | Define research questions, scope, stakeholders, success criteria |
| Extraction | Identify systems, extract data, document the case notion |
| Data processing | Clean, filter, abstract, build the event log, handle privacy |
| Mining and analysis | Discovery, conformance, performance, variant and root-cause analysis |
| Evaluation | Validate findings with process participants, quantify impact |
| Process improvement and support | Redesign, automate, monitor, repeat |

---

### Privacy, Ethics, and Governance

Task mining observes individuals, and process mining logs may contain resource identifiers. Treat both as personal-data processing.

**Design controls**

- **Purpose limitation:** state the process-improvement purpose and do not reuse the data for individual performance evaluation unless explicitly authorized.
- **Transparency and consent:** inform employees what is captured, why, and for how long. Involve employee representatives where applicable.
- **Data minimization:** capture only needed applications (allow-lists), exclude personal or sensitive applications, and avoid capturing keystroke content.
- **Masking and redaction:** mask fields such as names, identifiers, and passwords at the agent, before data leaves the device.
- **Pseudonymization:** replace user identifiers with pseudonyms and store the mapping separately with restricted access.
- **Aggregated reporting:** show results at team or task level with minimum group sizes. [Inference: a policy choice, not a universal standard.]
- **Retention limits and access control:** delete raw captures after analysis, restrict access by role, and log access.
- **Impact assessment:** perform a data protection impact assessment where required by regulation (for example, under GDPR or equivalent national laws). [Unverified: applicability and employee-monitoring rules vary by jurisdiction. Obtain legal review.]

---

### Sustainability Dimensions

- **Waste visibility:** event data quantifies rework loops, redundant handoffs, and manual re-entry, which consume staff time, compute, and often paper or printing.
- **Resource-aware metrics:** attach resource indicators to activities (print volume, storage, system load) and compare variants.
- **Activity-based energy estimate:** for a case trace $\sigma$, energy can be approximated as

$$E_{case} = \sum_{a \in \sigma} P_a \cdot t_a$$

where $P_a$ is average power draw associated with activity $a$ and $t_a$ its duration. Emissions are $C = E_{case} \cdot EF$, with $EF$ the emission factor of the electricity supply. [Inference: a modeling approach, not a standardized method. It needs measured or credibly estimated power data, and shared infrastructure makes attribution approximate.]

- **Footprint of the mining program itself:** large logs, screenshot storage, and continuous capture consume compute, storage, and endpoint resources. Sample where possible, aggregate early, compress, set retention limits, and avoid screenshots unless required.
- **Automation sustainability:** automations need maintenance when UIs change. Unmaintained bots create hidden failures and rework. Plan ownership and monitoring for each automation.
- **Continuity:** repeated mining against a stable event-log schema supports long-term monitoring and drift detection without re-doing discovery work.

---

### Implementation Roadmap

1. **Define questions and scope:** choose a process with a measurable pain (long cycle time, high rework, compliance risk) and a named owner.
2. **Assess data:** identify source systems, data owners, event availability, timestamp quality, and the case notion.
3. **Establish governance:** privacy review, consent approach, access rules, and retention for both event data and any UI capture.
4. **Build the event log:** extract, correlate, clean, abstract, and document the schema and transformation logic.
5. **Discover and validate:** generate models, variants, and metrics. Review them with process participants to confirm they reflect reality.
6. **Analyze:** conformance, bottlenecks, rework, root causes, and cost impact.
7. **Add task mining where needed:** target the manual steps that analysis flags as long or frequent. Link task instances to cases with an anchor identifier.
8. **Prioritize and act:** redesign, simplify, integrate, then automate. Score automation candidates by value, feasibility, and risk.
9. **Monitor continuously:** keep a refreshed event log, track KPIs, detect drift, and loop findings back into the improvement backlog.

**Common Pitfalls**

- Starting with a tool demo instead of a business question.
- Choosing the wrong case notion and drawing conclusions from distorted flows.
- Treating a discovered "spaghetti" DFG as a finished result without filtering or validating it.
- Reading waiting time as inefficiency when it reflects legitimate batching or customer wait.
- Rolling out task mining without employee communication, which erodes trust.
- Treating task mining output as individual productivity surveillance.
- Automating unstable or poorly understood tasks.
- One-off analysis with no owner or refresh process.

**Best Practices**

- Pair every analysis with a documented question, case notion, and data lineage.
- Validate discoveries with the people who do the work.
- Use filtered or frequency-thresholded views for communication, and unfiltered logs for compliance review.
- Keep event-log extraction code versioned and repeatable.
- Design privacy controls into capture and storage from the start.
- Measure the benefit of each change against the baseline captured before it.

---

### Tool Landscape

| Category | Examples (non-exhaustive) |
| --- | --- |
| Open-source and academic | pm4py (Python), ProM (Java framework), bupaR (R) |
| Commercial process mining | Celonis, SAP Signavio Process Intelligence, UiPath Process Mining, Microsoft Power Automate Process Mining, IBM Process Mining |
| Task mining | Celonis Task Mining, UiPath Task Mining, Microsoft Power Automate task mining capabilities, other specialist vendors |

[Unverified: product names, bundling, and feature availability change frequently. Confirm against vendor documentation before selecting a tool.]

---

**Conclusion**

Process mining gives an evidence-based view of how processes execute across systems. Task mining adds the user-level detail of manual work that systems do not record. Together they let an organization find where time and effort are lost, verify compliance with rules, and select improvements and automations on measured data rather than opinion. Their value depends on sound event data, a justified case notion, privacy-respecting capture, and a continuing improvement loop. For sustainability, the same evidence exposes waste and rework while a governed, minimal-footprint mining program keeps the analysis itself efficient and maintainable.

**Related Topics**

- Object-centric process mining and OCEL-based analysis
- Event log engineering and data pipelines for process data
- Conformance checking with alignments and Declare constraints
- Predictive and prescriptive process monitoring
- Concept drift detection in event logs
- Business process simulation and digital twins of organizations
- Robotic Process Automation governance and bot lifecycle management
- Intelligent document processing and AI-assisted decision automation
- Process automation candidate scoring frameworks
- Privacy engineering for employee-activity data (masking, pseudonymization, DPIA)
- Green process analytics and activity-based emissions estimation
- Process-aware performance dashboards and KPI design

**References**

- van der Aalst, W. *Process Mining: Data Science in Action*, 2nd ed., Springer, 2016.
- IEEE Task Force on Process Mining. *Process Mining Manifesto*, 2011.
- IEEE 1849-2016. *XES Standard for Event Data*.
- Berti, A., van der Aalst, W. et al. *OCEL (Object-Centric Event Log) 2.0 Specification*, and the OCEL standard site.
- van Eck, M., Lu, X., Leemans, S., van der Aalst, W. "PM²: A Process Mining Project Methodology." CAiSE 2015.
- Leemans, S., Fahland, D., van der Aalst, W. "Discovering block-structured process models from event logs: a constructive approach." 2013.
- Augusto, A. et al. "Automated discovery of process models from event logs: review and benchmark." *IEEE TKDE*, 2019.
- Rozinat, A., van der Aalst, W. "Conformance checking of processes based on monitoring real behavior." *Information Systems*, 2008.
- Carmona, J., van Dongen, B., Solti, A., Weidlich, M. *Conformance Checking: Relating Processes and Models*, Springer, 2018.
- Leno, V., Polyvyanyy, A., Dumas, M., La Rosa, M., Maggi, F. "Robotic Process Mining: Vision and Challenges." *Business & Information Systems Engineering*, 2021.
- pm4py project documentation (official site and API reference).
- Verify citation details against publisher records before reusing them in formal documentation.