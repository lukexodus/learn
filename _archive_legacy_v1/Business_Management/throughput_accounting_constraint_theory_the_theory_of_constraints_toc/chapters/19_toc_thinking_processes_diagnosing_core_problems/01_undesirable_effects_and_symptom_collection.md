## Undesirable Effects and Symptom Collection

### Overview

Undesirable Effects (UDEs) are the foundational data unit of the TOC Thinking Processes: discrete, observable statements describing negative conditions, outcomes, or symptoms an organization is currently experiencing. Symptom collection — the systematic gathering of UDEs from across the organization prior to any root-cause analysis — is the deliberate first step in constructing a Current Reality Tree (CRT), the TOC diagnostic tool used to trace a scattered set of surface-level complaints back to the small number of underlying core problems actually driving them.

### What Qualifies as an Undesirable Effect

**Key Points**

- A UDE is a specific, observable, currently-existing negative condition — not a root cause, not a proposed solution, and not a vague generalization. It describes *what is happening* in the organization's current reality, stated as a factual observation rather than an interpretation or diagnosis.
- Well-formed UDEs typically follow a recognizable pattern: a concrete subject, a specific negative condition, and enough context to make the statement verifiable against actual organizational data or direct observation — for example, "Order fulfillment lead time has increased 30% over the past two quarters" rather than the vaguer "Operations is struggling."
- UDEs are deliberately collected *before* any causal analysis begins. The symptom-collection phase is explicitly agnostic about why any given UDE is occurring — analysts resist the temptation to diagnose causes during collection, since premature causal assumptions at this stage can bias which symptoms are even noticed or recorded.
- A single UDE typically represents one discrete negative effect, not a compound statement bundling multiple distinct problems — bundling ("sales are down and customer complaints are up and morale is poor") obscures the later logical work of tracing each effect to its own place in the causal structure.

**Example**

Poorly formed UDE: "The sales department isn't performing well." (vague, evaluative, not specific enough to trace causally)

Well-formed UDEs derived from the same underlying situation:

- "Average deal cycle time has grown from 45 to 68 days over the past six months."
- "Sales forecast accuracy has fallen below 60% for three consecutive quarters."
- "Voluntary turnover among account executives exceeds 25% annually."

Each well-formed UDE is independently verifiable, specific enough to serve as a distinct node in later causal analysis, and free of any embedded assumption about *why* it is occurring.

### The Purpose of Systematic Symptom Collection

**Key Points**

- Organizations facing performance problems typically generate a large, scattered list of complaints and symptoms across different departments, each often perceived locally as an independent problem requiring its own independent fix — symptom collection deliberately gathers this full scattered set into one place before any analysis begins.
- The core diagnostic premise underlying symptom collection is that, in most complex systems, a surprisingly large number of seemingly unrelated UDEs are actually downstream effects of a much smaller number of **core problems** — meaning treating each UDE as an independent problem to be solved individually wastes effort and frequently fails to address the actual root cause driving several symptoms simultaneously.
- Comprehensive collection, gathered broadly across functions and organizational levels rather than from a single department's perspective, is important precisely because a core problem in one part of the organization can manifest as UDEs in seemingly unrelated parts — a symptom collection process that only surveys one function risks missing the broader pattern needed to correctly identify the true core problem later in the Current Reality Tree construction.
- [Inference] TOC practitioner guidance generally recommends gathering UDEs directly from the people experiencing them (rather than relying solely on secondhand summaries or aggregated reports), since firsthand accounts tend to preserve the specificity needed for later causal tracing, while secondhand summarization can inadvertently smooth over or generalize away the precise detail a well-formed UDE requires.

### Symptom Collection Process

```mermaid
flowchart TD
    A[Survey broadly across
functions and levels] --> B[Gather raw complaints,
observations, symptoms]
    B --> C{Is the statement
specific, observable,
and currently true?}
    C -- No, vague/evaluative --> D[Refine into a
specific, verifiable
statement]
    D --> C
    C -- No, bundles
multiple issues --> E[Split into separate
discrete UDEs]
    E --> C
    C -- No, is actually
a proposed cause
or solution --> F[Set aside for
later causal analysis,
not a UDE itself]
    C -- Yes --> G[Record as a
well-formed UDE]
    G --> H[Add to full
UDE list]
    H --> I{Collection covers
organization broadly?}
    I -- No --> A
    I -- Yes --> J[Proceed to Current
Reality Tree construction]
```

### Distinguishing UDEs from Causes and Solutions

**Key Points**

- A common error during symptom collection is recording a *proposed cause* as if it were the UDE itself — for example, recording "Poor communication between departments" as a UDE, when this is actually a hypothesized explanation for observable symptoms (such as duplicated work, missed handoffs, or conflicting customer commitments) that have not yet been separately identified and stated.
- Similarly, a *proposed solution framed as a problem statement* ("We need better cross-team visibility tools") is not a UDE — it presupposes both a diagnosis and a remedy before the actual current-reality symptom has even been documented, short-circuiting the diagnostic process the Thinking Processes are designed to support.
- The discipline of separating genuine UDEs from premature causes or solutions is maintained specifically because the entire value of the subsequent Current Reality Tree depends on starting from accurately observed current-state symptoms — if the "symptom" list already contains embedded causal assumptions, the resulting tree tends to confirm those assumptions rather than genuinely uncover the actual core problem.

### UDE Quality Checklist

| Criterion | Well-Formed UDE | Poorly-Formed Statement |
| --- | --- | --- |
| Specificity | Concrete, measurable or clearly observable | Vague, generalized ("things are bad") |
| Temporal status | Describes a currently-existing condition | Describes a hypothetical or future concern |
| Causal neutrality | States what is happening, not why | Embeds an assumed cause |
| Solution neutrality | Contains no proposed remedy | Frames the problem as a missing solution |
| Granularity | One discrete effect per statement | Bundles multiple distinct issues together |
| Verifiability | Can be checked against data or direct observation | Purely subjective or impressionistic |

### Relationship to the Broader Thinking Process Sequence

**Key Points**

- The completed UDE list is the direct input to Current Reality Tree construction, where individual UDEs are logically connected via cause-and-effect relationships (typically expressed as "if [cause] then [effect]" statements) to trace the scattered symptom set back toward one or a small number of core problems.
- [Unverified] TOC practitioner sources vary somewhat on the recommended minimum number of UDEs needed for reliable Current Reality Tree construction, though a commonly cited practical range in the broader literature suggests somewhere on the order of several dozen well-formed UDEs are often gathered before proceeding, to ensure the causal tree has sufficient breadth to reliably surface genuine core problems rather than an incomplete or skewed picture.
- Because symptom collection is explicitly positioned as preceding causal analysis, revisiting and expanding the UDE list remains appropriate even after initial Current Reality Tree construction begins, if the emerging tree structure reveals gaps or suggests additional symptoms that were not captured in the original collection pass.

### Common Pitfalls in Symptom Collection

- **Collecting UDEs from only one department or organizational level.** A symptom-collection effort confined to a single function risks missing UDEs that would reveal a core problem's true cross-functional reach, potentially leading later analysis toward an incomplete or locally-scoped core problem rather than the organization's actual deepest driver of dysfunction.
- **Allowing evaluative or vague language to pass as a UDE.** Statements like "morale is low" or "quality has declined" are not yet specific enough to serve as reliable nodes in later causal-tree construction; refining them into observable, verifiable terms is a necessary quality step before proceeding.
- **Embedding causal assumptions during collection.** Recording hypothesized causes as if they were observed symptoms biases the entire subsequent analysis toward confirming a pre-existing theory rather than genuinely uncovering the organization's actual core problem structure.
- **Treating symptom collection as a one-time, front-loaded exercise only.** Ending collection prematurely, before achieving reasonably broad organizational coverage, can leave gaps that surface only once Current Reality Tree construction is already underway — at which point returning to collect additional UDEs, while still appropriate, is more disruptive than gathering sufficient breadth from the outset.

**Conclusion**

Undesirable Effects and their systematic collection form the essential raw material for TOC's Current Reality Tree diagnostic process: specific, observable, causally-neutral statements of current negative conditions, gathered broadly across the organization before any analysis of why they occur begins. By maintaining strict discipline around what qualifies as a genuine UDE — resisting the temptation to record premature causes or solutions — symptom collection ensures the subsequent causal-tree construction starts from an accurate, unbiased picture of current reality, positioning the analysis to reliably trace scattered symptoms back to the small number of core problems actually responsible for them.

**Related Topics**

- Current Reality Tree Construction and Cause-Effect Logic
- Categories of Legitimate Reservation Applied to Causal Trees
- Core Problem Identification via the Current Reality Tree
- Strategy Necessary Assumption and Parallel Assumption Layers
- Injections and Obstacle Identification in TOC Thinking Processes
- Evaporating Cloud Conflict Resolution Diagrams