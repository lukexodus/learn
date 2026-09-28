## Identifying Core Problems from Surface Symptoms


### Overview

In the Theory of Constraints Thinking Processes, a **core problem** (also called a **root cause** or **core conflict**) is the small number of underlying causes — typically one or two — responsible for generating the majority of observed **Undesirable Effects (UDEs)** in a system. Identifying the core problem from surface symptoms is the diagnostic task that precedes any TOC intervention: without it, improvement efforts treat symptoms individually, consume resources, and leave the generative cause intact, so the same UDEs (or new ones) reappear.

This process rests on a specific systems-thinking premise: in any complex system, UDEs are not independent. They are connected through cause-and-effect chains that converge on a small number of root causes, often ultimately traceable to a single **core conflict** — a chronic, unresolved trade-off that the system's own policies force it to make repeatedly.

### Key Points

- **UDEs are symptoms, not problems.** A UDE (e.g., "late deliveries," "high employee turnover," "excessive expediting") is an observable, undesirable manifestation of something deeper. Treating a UDE directly is analogous to treating a fever without diagnosing the infection.
- **Symptoms cluster around few causes.** TOC's working assumption, drawn from general systems theory, is that even 10-20 seemingly unrelated UDEs commonly trace back to one or two core problems, because organizations are deeply interconnected, dependent systems.
- **Core problems are usually policy-driven, not people-driven or resource-driven.** The prevailing TOC diagnostic bias is to look for a flawed policy, measurement, or paradigm before concluding a physical or capacity constraint is the ultimate cause.
- **The core problem is identified structurally, not by guesswork or seniority-based opinion.** The Current Reality Tree (CRT) is the formal logic tool used to derive it from a list of UDEs.
- **A true core problem, when resolved, causes the majority of listed UDEs to disappear or become manageable.** This is the practical validation test for whether a candidate cause is genuinely "core" or merely another intermediate symptom.

### The Diagnostic Method: Current Reality Tree (CRT)

The Current Reality Tree is a logical, cause-and-effect diagram that starts from the list of observed UDEs and works backward to their common root cause(s).

#### Step 1: Collect Undesirable Effects (UDEs)

Gather a list of negative, observable symptoms as stated by people close to the system. UDEs must be:

- Stated as an existing negative condition (not the absence of a solution — "we don't have enough staff" is a hidden solution statement, not a UDE; "projects are consistently late" is a proper UDE).
- Verifiable/observable, not vague ("morale is bad" is weaker than "voluntary turnover increased 22% year-over-year").

#### Step 2: Establish Causality Between UDEs (Sufficient Cause Logic)

Each connection in the tree is built using **sufficient cause logic**, read as an "if-then" statement:

> **If** [cause] exists, **then** [effect] follows.

Each causal link is tested with the **Categories of Legitimate Reservation (CLR)**, a formal logic-checking framework used throughout TOC Thinking Processes to validate or attack an entity or arrow, including:

- **Clarity**: is the statement unambiguous?
- **Entity existence**: does the cause/effect actually exist as stated?
- **Causality existence**: does the cause plausibly produce the effect?
- **Cause insufficiency**: is the stated cause alone sufficient, or is an additional cause needed (indicated by an "ellipse"/AND-connector joining two causes)?
- **Additional cause**: could a different, unstated cause produce the same effect?
- **Cause-effect reversal**: has cause and effect been mistakenly swapped?
- **Predicted effect existence**: if the cause is real, does it also predict other observable effects not yet on the UDE list (used to strengthen or falsify the chain)?

#### Step 3: Build the Tree Downward-to-Upward (Effects to Causes)

Starting from UDEs, the builder repeatedly asks: "What causes this?" and connects each UDE to one or more underlying causes, continuing to trace upward until the branches converge.

```mermaid
flowchart BT
    UDE1[UDE: Late deliveries<br/>to customers]
    UDE2[UDE: Excessive<br/>expediting costs]
    UDE3[UDE: High WIP<br/>inventory]
    UDE4[UDE: Frequent<br/>changeovers]
    UDE5[UDE: Low<br/>on-time-in-full rate]

    C1[Cause: Large batch sizes<br/>used at all resources]
    C2[Cause: Local efficiency<br/>metrics reward utilization]
    C3[Cause: No distinction made<br/>between constraint and<br/>non-constraint resources]

    CORE[Core Problem: Performance measures<br/>and scheduling policy treat<br/>every resource as equally important]

    C1 --> UDE3
    C1 --> UDE4
    C2 --> C1
    C3 --> C2
    C3 --> UDE1
    C3 --> UDE2
    C3 --> UDE5
    CORE --> C3
    style CORE fill:#f96,stroke:#333
```

*(svg_diagram label convention applies to SVG illustrations only; the diagram above is rendered as fenced Mermaid notation per formatting rules.)*

#### Step 4: Trace to the Core Conflict

Frequently, the core problem itself is generated by an unresolved **core conflict** — two seemingly necessary but mutually exclusive requirements the organization is trying to satisfy simultaneously (formally mapped afterward using an **Evaporating Cloud**, also called a Conflict Resolution Diagram). Example generic form:

> The organization needs to **protect local efficiency** (to satisfy Requirement A) **and** needs to **protect flow/Throughput** (to satisfy Requirement B), and it believes it must choose local-efficiency-maximizing policies to achieve Requirement A, which directly undermines Requirement B.

Identifying this conflict is often the point at which "surface symptom" analysis becomes "core problem" analysis: the UDEs are downstream effects of the organization perpetually oscillating around, or compromising on, this unresolved conflict.

#### Step 5: Validate the Core Problem

A candidate core problem is tested by asking:

1. Does removing/resolving it cause most listed UDEs to logically disappear (traced back down the tree)?
2. Is it something the organization has the power to change (as opposed to an immutable external constraint, such as a law of physics or regulation)?
3. Does it survive Categories of Legitimate Reservation scrutiny from people close to the system?

### Common Pitfalls in Identifying Core Problems

- **Stopping too early**: treating an intermediate cause (one with its own upstream causes still in the tree) as if it were core. A true core problem typically has no further internal causes within the tree — it is a "root," or it connects directly into the core conflict.
- **Solution-jumping**: stating a UDE or cause as "lack of X" (e.g., "lack of cross-training") — this smuggles in a specific solution and hides the actual causal mechanism, distorting the tree.
- **Blaming people instead of policy**: TOC's diagnostic convention treats behavior as a rational response to existing measurements and policies; the CRT should generally converge on a policy, measurement, or paradigm rather than "management is incompetent" or "employees don't care," which are non-actionable and usually mask a measurement-induced behavior. [Inference: this is a strong methodological convention in TOC practice rather than a strict logical requirement — some CRTs do surface genuine physical/capacity constraints as core, not only policy constraints.]
- **Confusing correlation with sufficient causality**: two UDEs occurring together does not establish a causal arrow; the CLR's "additional cause" and "causality existence" checks exist specifically to catch this.

### Example: From UDEs to Core Problem (Manufacturing Context)

**Observed UDEs**:

1. Chronic overtime in the machining department
2. High finished-goods inventory alongside frequent stockouts of specific SKUs
3. Frequent expediting and schedule changes
4. Declining on-time delivery performance

**Abbreviated causal trace**:

- Overtime (UDE 1) and expediting (UDE 3) are both driven by *unpredictable flow through the plant*.
- Unpredictable flow is driven by *large, infrequent batch runs at non-bottleneck resources*, done to protect local efficiency scores.
- Large batch runs are driven by a *cost-accounting-based efficiency metric applied uniformly to every resource*, independent of whether that resource is the system constraint.
- This converges with the inventory/stockout pattern (UDE 2): the same batching policy produces large runs of some SKUs (excess inventory) while starving others (stockouts) of constraint time.

**Candidate core problem**: *The plant's performance measurement system evaluates every resource on local efficiency/utilization, without distinguishing the constraint from non-constraints, causing batch-and-schedule decisions that are locally rational but globally disruptive to flow.*

This single policy-level cause, once identified, is sufficient (per the CLR test) to generate all four UDEs — satisfying the practical definition of "core."

### Relationship to Subsequent Thinking Process Tools

Once a core problem/core conflict is identified from the CRT, the standard TOC Thinking Process sequence continues with:

- **Evaporating Cloud (Conflict Resolution Diagram)**: formally surfaces and resolves the underlying conflict via a challenged assumption, rather than a compromise.
- **Future Reality Tree (FRT)**: tests whether a proposed injection (solution) removes the UDEs and does not introduce new negative branches.
- **Prerequisite Tree / Transition Tree**: sequences implementation of the injection.

### Next Steps

- Building a Current Reality Tree: entity and arrow syntax in detail
- Categories of Legitimate Reservation: full checklist and worked examples
- Evaporating Cloud (Conflict Resolution Diagram) construction
- Distinguishing UDEs from hidden solution statements
- Future Reality Tree and Negative Branch Reservation for solution validation
- Case study: applying the CRT to a services/project-based organization