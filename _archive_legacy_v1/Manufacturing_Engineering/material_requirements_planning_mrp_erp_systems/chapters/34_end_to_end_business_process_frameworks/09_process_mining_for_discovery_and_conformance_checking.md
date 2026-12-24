## Process Mining for Discovery and Conformance Checking

### Overview

Process Mining is a data-driven discipline that bridges data science and business process management, using event log data extracted from ERP/MRP transaction systems to reconstruct, visualize, and analyze how processes actually execute — as opposed to how they were designed to execute. Within end-to-end business process frameworks (P2P, O2C, A2R, Plan-to-Produce), process mining provides the empirical evidence layer that validates or challenges assumed process flows and cross-functional handoff designs.

The discipline rests on three foundational techniques: **Discovery** (algorithmically deriving a process model purely from event log data, with no prior model as input), **Conformance Checking** (comparing real execution against a reference/normative model to quantify deviations), and **Enhancement** (extending or repairing an existing model with insights from the log data, e.g., adding performance or bottleneck information).

### Key Points

- Process mining requires three minimum data attributes per event: a **Case ID** (the process instance, e.g., a specific PO number or sales order), an **Activity** (the process step, e.g., "PO Created," "Goods Receipt Posted"), and a **Timestamp** — this structure is called an event log or XES (eXtensible Event Stream) format
- Discovery produces a process model without bias from documented "should-be" procedures, making it the primary tool for uncovering undocumented workarounds, shadow processes, and true handoff behavior
- Conformance checking requires a reference model (either a formally modeled BPMN/Petri net or a discovered model treated as baseline) and produces quantified deviation metrics, not just visual differences
- ERP transaction tables (e.g., change logs, document flow tables, workflow logs) are the primary source system for event log extraction — process mining is fundamentally a downstream analytics capability layered on top of, not embedded within, core ERP transaction processing

### Discovery Algorithms

#### Alpha Algorithm

- The foundational process discovery algorithm; derives a Petri net from log-based ordering relations (directly-follows, causality, parallelism, no relation)
- [Unverified — implementation-dependent] Sensitive to noise and incomplete logs; rarely used in production tooling today but remains the pedagogical baseline

#### Heuristic Miner

- Extends the Alpha algorithm with frequency-based thresholds, making it more robust to noisy, real-world event logs common in ERP extracts
- Produces a "dependency graph" showing statistically significant directly-follows relations, filtering out rare/exceptional paths below a configurable threshold

#### Inductive Miner

- Guarantees a sound, block-structured process model (no deadlocks, proper completion) by recursively partitioning the log into subsets and applying process tree construction
- Currently the most widely used discovery algorithm in commercial process mining platforms due to its formal soundness guarantees

#### Directly-Follows Graph (DFG)

- The simplest and most commonly visualized discovery output in commercial tools: nodes are activities, edges are directly-follows relationships weighted by frequency
- Not a formally sound process model (can represent processes with logical inconsistencies) but highly interpretable for business stakeholders and typically the first artifact analysts review

### Conformance Checking Techniques

#### Token-Based Replay

- Replays each case from the event log against a Petri net model, tracking "missing" and "remaining" tokens
- Produces a **fitness score**: the proportion of the log's behavior that the model can reproduce
- Fitness formula (simplified): 



  $$fitness = \frac{1}{2}\left(1 - \frac{m}{c}\right) + \frac{1}{2}\left(1 - \frac{r}{p}\right)$$

  Where $m$ = missing tokens, $c$ = consumed tokens, $r$ = remaining tokens, $p$ = produced tokens.

#### Alignment-Based Conformance

- Computes the optimal alignment between the observed log trace and the closest valid model trace, identifying exactly where and how execution deviates (skipped activities, inserted activities, reordering)
- More computationally expensive than token replay but provides precise, auditable deviation diagnostics — the preferred method for compliance and audit use cases (e.g., SOX controls testing on P2P three-way match sequencing)

#### Conformance Metrics

| Metric | Definition |
| --- | --- |
| Fitness | How much of the observed behavior the model can reproduce |
| Precision | How much of the model's allowed behavior is actually observed (low precision = overly permissive model) |
| Generalization | Whether the model would fit unseen but plausible future cases |
| Simplicity | Structural complexity of the model (Occam's razor — simpler models preferred when fitness/precision are comparable) |

### Process Mining Pipeline (svg_diagram)

```mermaid
flowchart LR
    A[ERP Transaction Tables svg_diagram] --> B[Event Log Extraction /Case ID, Activity, Timestamp]
    B --> C[Data Cleansing /Deduplication, Noise Filtering]
    C --> D{Analysis Type}
    D -- Discovery --> E[Discovery Algorithm /Inductive Miner, Heuristic Miner]
    E --> F[Discovered Process Model /DFG or Petri Net]
    D -- Conformance --> G[Reference Model /BPMN, Petri Net, or SOP]
    G --> H[Conformance Checking /Token Replay or Alignment]
    H --> I[Deviation Report /Fitness, Precision Scores]
    F --> J[Enhancement /Bottleneck & Performance Overlay]
    I --> J
    J --> K[Business Insight /Handoff Failures, Rework Loops]
```

### Application to ERP/MRP Process Frameworks

#### Procure-to-Pay (P2P)

- Discovery commonly reveals **rework loops**: PO created → PO changed multiple times → Goods Receipt → Invoice → payment block → invoice reprocessing
- Conformance checking against a "should-be" three-way match model quantifies how often maverick buying (invoice without PO) or retroactive PO creation (PO created after goods receipt) occurs

#### Order-to-Cash (O2C)

- Discovery frequently surfaces credit-hold bottlenecks and delivery-block rework not visible in static process documentation
- Conformance checking validates SLA adherence at handoff points (e.g., time from delivery to billing document creation)

#### Plan-to-Produce / MRP

- Event logs from planned order → production order → goods receipt sequences reveal actual scheduling volatility (frequent rescheduling, order splits) versus the assumed stable MRP-generated schedule
- Conformance checking can quantify how often manual planner overrides deviate from system-generated MRP recommendations, informing MRP parameter tuning (lot sizing, safety stock, planning horizon)

#### Acquire-to-Retire (A2R)

- Discovery on capitalization and subsequent-expenditure event logs can reveal inconsistent application of capitalization thresholds across cost centers or plants

### Example

An analyst extracts an event log from the P2P module: 50,000 purchase order cases, each with activities `PO Created`, `PO Approved`, `Goods Receipt`, `Invoice Received`, `Invoice Paid`, timestamped.

Applying the **Inductive Miner** produces a discovered model showing the dominant path (85% of cases) follows the expected sequence. Applying **token-based replay** against the organization's documented SOP model yields a fitness score of 0.72, indicating substantial deviation. **Alignment-based conformance** pinpoints the specific deviation: in 18% of cases, `Invoice Received` occurs before `Goods Receipt`, violating the intended three-way match sequencing and representing a control weakness relevant to audit and fraud-risk assessment.

### [Inference] Practical Considerations

- Event log extraction quality is the dominant constraint on process mining value — ERP systems with inconsistent timestamp granularity (date-only vs. datetime), shared user accounts, or batch-processed status updates produce event logs that understate true process variability [Unverified — severity depends heavily on source ERP configuration and change-logging settings]
- Conformance checking findings are diagnostic, not prescriptive: a low fitness score identifies *where* a process deviates from the reference model but does not by itself indicate whether the deviation is a control failure or a legitimate, undocumented business exception requiring the reference model to be updated

### Related Topics

- Event Log Extraction from ERP Change Documents and Workflow Tables
- Petri Net and BPMN Modeling Fundamentals
- Root Cause Analysis of Cross-Functional Handoff Bottlenecks
- Process Mining for SOX and Internal Controls Testing
- Predictive Process Monitoring and Remaining-Time Estimation
- Robotic Process Automation (RPA) Candidate Identification via Process Mining
- Social Network Mining (Organizational Mining) from Event Logs