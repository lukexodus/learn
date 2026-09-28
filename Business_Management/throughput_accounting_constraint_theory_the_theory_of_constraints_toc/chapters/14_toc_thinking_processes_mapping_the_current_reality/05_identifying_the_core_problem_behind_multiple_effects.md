## Identifying the Core Problem Behind Multiple Effects

### Overview

Identifying the core problem is the diagnostic objective of the Current Reality Tree (CRT): tracing a scattered collection of **Undesirable Effects (UDEs)** — the visible symptoms an organization experiences — backward through layers of cause-and-effect logic to the small number (often just one) of root causes generating most or all of them. The underlying premise, drawn directly from Goldratt's application of systems thinking to organizational management, is that complex systems rarely suffer from many independent problems; instead, a handful of deeply embedded causes radiate outward to produce dozens of seemingly unrelated symptoms.

This process answers the first of the three fundamental TOC change questions — **"What to change?"** — before the subsequent Evaporating Cloud and Future Reality Tree address "What to change to?" and "How to cause the change?"

### The Core Premise: Inherent Simplicity

TOC rests on the assumption of **inherent simplicity**: that despite the surface-level complexity of an organization's problems, the underlying cause-and-effect structure connecting them is deeply interconnected and can be traced to relatively few root causes. This premise justifies the entire CRT exercise — without it, hunting for "the" core problem behind many effects would be a fool's errand, since the effects might genuinely be unrelated.

$$\text{UDE}_1, \text{UDE}_2, \ldots, \text{UDE}_n \;\Longleftarrow\; \text{Core Problem}$$

A single, or very small number of, core problem(s) is hypothesized to be a common ancestor in the causal chains leading to a majority of the observed UDEs.

### Step 1 — Surface and List Undesirable Effects

The process begins by collecting UDEs: negative, observable, and — where possible — measurable symptoms currently experienced by the organization. Each UDE should pass the **Entity Existence** test from the Categories of Legitimate Reservation (a formal set of logic-validation checks used throughout TOC Thinking Process trees), meaning it must describe a verifiable fact rather than an opinion, generalization, or already-embedded diagnosis.

**Key Points**

- Effective UDE lists typically contain 5–15 entries gathered through interviews, operational data review, or facilitated workshops with people close to the operation.
- A UDE should be stated as a fact experienced in the present, not as a solution-in-disguise ("we need more staff" is a proposed solution, not a UDE; "order backlog exceeds two weeks" is a UDE).
- UDEs should span multiple functional areas (sales, production, finance, quality) when the goal is finding a systemic core problem, since a core problem manifesting across departments is stronger evidence of genuine cross-functional root causation.

**Example UDE List (Manufacturing Context)**

- On-time delivery performance has fallen below 75%.
- Overtime costs have increased 30% year-over-year.
- Work-in-process inventory has grown despite stable order volume.
- Customer complaints about quality defects have doubled.
- Engineering change orders are frequently issued after production has started.

### Step 2 — Connect UDEs Through Cause-and-Effect Logic

Each UDE is treated as an **effect** and the builder works backward, asking "what causes this?" repeatedly, forming intermediate causes that are themselves tested for validity. Each causal link takes the form of a verifiable "if...then" statement.

$$\text{Cause} \rightarrow \text{Effect}$$

Where two or more causes must combine to produce an effect, they are joined with an ellipse denoting a logical AND — a notation convention shared with the broader logic-validation framework applied to all TOC trees.

**Key Points**

- Building proceeds iteratively: an initial cause for one UDE is often discovered to also explain a second and third UDE, at which point the tree begins to consolidate rather than sprawl.
- Every arrow in the tree should be defensible against rigorous logic-checking; a claim that merely correlates two entities without a plausible mechanism is insufficient.
- The direction of causality is frequently counter-intuitive and must be explicitly tested rather than assumed, since two plausible entities can easily be connected backward.

### Step 3 — Locate Convergence Points

As causal chains are traced backward from multiple UDEs, they begin to converge on shared intermediate causes. A **core problem candidate** is an entity that, when followed further down the tree, is found to be a direct or indirect cause of a large majority of the original UDE list — typically stated as 70% or more in TOC training materials, though this is a practical heuristic rather than a fixed mathematical threshold. [Inference] The commonly cited "70%" figure functions as a practical rule of thumb for recognizing a sufficiently dominant root cause rather than a rigorously derived statistical criterion.

```mermaid
flowchart BT
    CP["Core Problem Candidate:<br/>Engineering releases specs<br/>before design is finalized"]
    CP --> C1["Frequent late-stage<br/>engineering change orders"]
    CP --> C2["Production must rework<br/>partially completed units"]
    C1 --> U1["UDE: On-time delivery<br/>below 75%"]
    C2 --> U1
    C1 --> U2["UDE: Overtime costs<br/>up 30% YoY"]
    C2 --> U3["UDE: WIP inventory<br/>growing"]
    C2 --> U4["UDE: Customer complaints<br/>on quality doubled"]
    C1 --> U5["UDE: Change orders issued<br/>after production starts"]
```

**Key Points**

- Convergence is discovered empirically during tree construction, not assumed in advance — the builder should be prepared for the core problem to be something not initially suspected by any single stakeholder.
- A well-formed CRT often reveals that a core problem sits several layers beneath the UDEs, meaning naive "first-order" cause identification (asking only "why" once) is usually insufficient.
- Multiple independent UDEs converging on the same ancestor cause is treated as strong corroborating evidence under the **Predicted Effect Existence** category of legitimate reservation — if a hypothesized cause is real, it should produce more than just one observed symptom.

### Step 4 — Apply Categories of Legitimate Reservation to Test the Candidate

Before accepting a convergence point as the true core problem, each causal link feeding into it is rigorously logic-checked using the Categories of Legitimate Reservation — a standardized set of eight or nine validity tests (Clarity, Entity Existence, Causality Existence, Cause Insufficiency, Additional Cause, Cause-Effect Reversal, Predicted Effect Existence, and Tautology, with Tautology sometimes treated as a subset of Causality Existence) applied throughout TOC logic trees.

**Key Points**

- The **Causality Existence** check is especially critical at convergence points: does the candidate genuinely produce the intermediate causes, or merely correlate with them?
- The **Cause Insufficiency** check often reveals that the "core problem" alone is not enough — an environmental or organizational condition must coexist with it to produce the full observed effect pattern, requiring an ellipse in the tree.
- The **Predicted Effect Existence** check is used proactively here: if the candidate is the true core problem, what additional UDEs — beyond the ones already on the list — should also be observable? Searching for and confirming these strengthens confidence substantially.

### Distinguishing the Core Problem from a Root Cause

In TOC terminology, a **root cause** is any entity at the bottom of a particular causal chain with no further identified cause within the tree's scope. The **core problem** is a specific, stronger designation: the root cause (or small cluster of root causes) responsible for the largest share of the UDE list. A CRT may surface several root causes, but typically only one or two qualify as the core problem based on their breadth of influence.

| Concept | Definition | Test Applied |
| --- | --- | --- |
| Undesirable Effect (UDE) | Observable negative symptom | Entity Existence |
| Intermediate Cause | Cause of a UDE, itself an effect of something deeper | Causality Existence, Clarity |
| Root Cause | Bottom-most cause in a given chain within tree scope | Causality Existence, Tautology |
| Core Problem | Root cause explaining the majority of UDEs | Predicted Effect Existence, breadth of convergence |

### Full Workflow

```mermaid
flowchart TD
    A[Gather Undesirable Effects from stakeholders] --> B[Validate each UDE via Entity Existence]
    B --> C[Ask what causes each UDE; draft causal arrows]
    C --> D[Apply Categories of Legitimate Reservation to each link]
    D --> E{Do chains converge on shared ancestors?}
    E -->|No| C
    E -->|Yes| F[Identify convergence point as core problem candidate]
    F --> G[Apply Predicted Effect Existence: search for corroborating effects]
    G --> H{Candidate explains majority of UDE list?}
    H -->|No| C
    H -->|Yes| I[Confirm as Core Problem]
    I --> J[Proceed to Evaporating Cloud: What to change to?]
```

### Why a Single Core Problem Is Sought (and When It Isn't Found)

The pursuit of a single core problem is a working hypothesis rather than a guarantee. Real CRTs sometimes surface two or three largely independent core problems, particularly in organizations spanning genuinely disconnected business units or value streams.

**Key Points**

- Seeking the smallest number of core problems is a deliberate simplification strategy: solving one deeply-connected cause is organizationally far more efficient than pursuing a dozen independent symptom-level fixes.
- [Inference] When a CRT genuinely fails to converge despite thorough logic-checking, this itself is diagnostic information — it may indicate the UDE list actually spans multiple, only loosely related systems that warrant separate analysis.
- Practitioners are cautioned against forcing convergence artificially by drawing weak or unverified causal links merely to make the tree "work" — every arrow must independently satisfy the Categories of Legitimate Reservation.

### Common Pitfalls

- **Treating a convenient scapegoat as the core problem:** A cause that is organizationally easy to blame (e.g., "the sales department") is not automatically the true core problem; only rigorous backward tracing and logic-checking validate a candidate.
- **Stopping at the first convergence point found:** Early convergence should still be tested against the full UDE list and subjected to Predicted Effect Existence before being accepted.
- **Confusing symptom clusters with root causation:** Several UDEs sharing a department or timeframe does not by itself establish a causal relationship; each link still requires Causality Existence validation.
- **Building UDE lists that are already solutions or diagnoses in disguise:** A UDE phrased as "we lack sufficient quality control" presupposes a cause rather than stating an observable effect, corrupting the analysis from the outset.
- **Ignoring Cause Insufficiency:** Assuming the core problem alone explains an effect when an additional coexisting condition is actually required produces an incomplete and fragile tree.

**Next Steps**

- Categories of Legitimate Reservation for logic checking
- Current Reality Tree construction methodology (full build sequence)
- Evaporating Cloud: resolving the core conflict beneath the core problem
- Negative Branch Reservation for testing proposed solutions
- Future Reality Tree validation techniques
- Socratic facilitation techniques for surfacing UDEs from stakeholders
- Inherent simplicity and systems thinking foundations in TOC