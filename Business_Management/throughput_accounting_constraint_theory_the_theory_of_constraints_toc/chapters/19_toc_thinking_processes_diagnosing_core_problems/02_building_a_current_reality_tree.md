## Building a Current Reality Tree

### Overview

The Current Reality Tree (CRT) is the core diagnostic logic tool within the TOC Thinking Processes, used to trace a collected set of Undesirable Effects (UDEs) back through a rigorously constructed chain of cause-and-effect relationships to identify the small number of **core problems** actually driving the organization's observed dysfunction. Rather than treating each UDE as an independent issue requiring its own separate fix, the CRT builds a single, logically connected causal structure — read bottom to top from root causes to their observable effects — that reveals how a handful of deep causes can be responsible for a much larger, seemingly disconnected set of symptoms.


### Foundational Logical Structure

**Key Points**

- The CRT is built using **if-then (sufficiency-based) logic**: each connection in the tree takes the form "if [cause] exists, then [effect] results," and each such statement is meant to represent a genuine, testable causal relationship — not merely a correlation or a plausible-sounding narrative connection.
- The tree is constructed **bottom-up during analysis** (starting from collected UDEs and working backward to identify their causes) but is typically **read top-down** once complete (starting from root causes and following arrows forward to see how they produce the observed UDEs) — this reading direction is what makes the tree's explanatory logic clear to someone reviewing the finished diagram.
- Two or more causes can combine to produce a single effect through an **ellipse notation** (indicating that both causes must be present together — a logical AND — for the effect to occur), distinguishing this from two independent arrows pointing to the same effect (where either cause alone would be sufficient — a logical OR).
- Entities in the tree are not limited to formally collected UDEs — as the tree is constructed, additional intermediate causes are hypothesized and added, and these intermediate entities are themselves subject to the same rigor and verification as the original UDEs, since the overall causal chain is only as strong as the weakest logical link in it.

### The Construction Process

**Key Points**

- **Starting point:** the analyst selects a subset of UDEs from the full collected list — often those considered most significant, most representative, or most broadly connected to other symptoms — as initial entry points, rather than attempting to place every collected UDE into the tree simultaneously from the outset.
- **Backward causal search:** for each starting UDE, the analyst asks "what causes this?" and proposes candidate causes, testing each proposed cause against the Categories of Legitimate Reservation (particularly Causality Existence — does the proposed cause genuinely produce the effect — and Cause Insufficiency — is the proposed cause alone actually enough to produce the effect, or is an additional, unstated cause required).
- **Iterative layering:** each verified cause becomes a new entity in the tree, and the same backward-causal-search process is applied to it, progressively building downward (in causal terms) or upward (in diagram terms, since the tree is drawn with causes below and effects above) until the chain terminates at causes that appear to be genuinely foundational — not themselves clearly caused by anything else already identified in the tree.
- **Convergence check:** as the tree develops, the analyst looks for points where multiple originally-separate UDE causal chains converge onto the same underlying cause — this convergence is the specific diagnostic signal that a genuine core problem has been identified, since a cause responsible for multiple otherwise-unrelated UDEs carries disproportionate explanatory weight.
- **Core problem identification:** once construction is substantially complete, the tree is reviewed to identify which root-level entities have the largest number of downstream UDE connections — these high-connectivity root causes are treated as the core problem(s) meriting focused resolution effort, rather than the numerous individual UDEs they produce.

**Example**

A CRT might trace three initially unrelated UDEs — "Customer complaints about delivery delays," "High overtime costs in the warehouse," and "Frequent stockouts of popular SKUs" — backward through several intermediate causal layers, ultimately converging on a single underlying cause: "Inventory replenishment decisions are based on individual SKU sales history rather than actual current demand signals from downstream retail partners." This single core problem, once identified, explains all three seemingly unrelated symptoms simultaneously, rather than requiring three separate improvement initiatives.

### Current Reality Tree Structure Diagram

```mermaid
flowchart TD
    CP[Core Problem
Inventory replenishment based
on SKU history, not
actual demand signals] --> IC1[Intermediate Cause:
Reorder timing lags
actual demand shifts]

    IC1 --> UDE1[UDE: Frequent stockouts
of popular SKUs]
    IC1 --> IC2[Intermediate Cause:
Emergency replenishment
orders required]

    IC2 --> UDE2[UDE: High overtime
costs in warehouse]
    IC2 --> IC3[Intermediate Cause:
Expedited shipping
needed to correct]

    IC3 --> UDE3[UDE: Customer complaints
about delivery delays]

    style CP fill:#e74c3c,stroke:#900,stroke-width:2px,color:#fff
```

### Applying the Categories of Legitimate Reservation During Construction

**Key Points**

- **Clarity:** each cause-effect statement in the tree must be unambiguous enough that a reader unfamiliar with the analysis could understand what specific causal claim is being made — vague or ambiguous statements are refined before proceeding.
- **Entity Existence:** each entity (cause or effect) in the tree must describe something that genuinely exists in current reality, verifiable against actual organizational observation or data — not a hypothetical or assumed condition.
- **Causality Existence:** the claimed cause must actually, demonstrably produce the claimed effect — the CRT construction process specifically tests this at every connection, since accepting causal claims without scrutiny is the most common way a CRT can arrive at an incorrect core problem.
- **Cause Insufficiency:** if a single stated cause seems insufficient on its own to produce the claimed effect, an additional cause must be identified and connected via the ellipse (AND) notation — failing to test for this can produce a tree with causal gaps that weaken its overall reliability.
- **Additional Cause:** even when a stated cause is genuinely sufficient to produce an effect, there may be other, independent causes also contributing to that same effect (via separate OR-connected arrows) — omitting a significant additional cause can understate how broadly a core problem's resolution would actually address the effect.
- **Cause-Effect Reversal:** the analyst must verify the causal direction is correctly stated and not inadvertently reversed — a common error, particularly with correlated phenomena where it is not immediately obvious which is cause and which is effect.
- **Predicted Effect Existence:** a valid causal claim should allow prediction of additional effects not yet observed or recorded as UDEs — if the claimed cause is genuine, it should be producing other, verifiable effects beyond the ones that prompted its identification, and checking for these predicted effects provides an independent verification method.
- **Tautology:** the stated cause and effect must not simply be restatements of each other using different words — a tautological connection provides no genuine causal insight and should be revised.

### Comparison: CRT Construction versus Ad Hoc Root-Cause Brainstorming

| Aspect | Ad Hoc Root-Cause Brainstorming | Current Reality Tree Construction |
| --- | --- | --- |
| Logical rigor | Informal, often accepts plausible-sounding causes | Formal if-then logic, each link tested against CLR |
| Handling of multiple causes | Often treats causes as independent, unconnected | Explicit AND/OR notation captures cause interaction |
| Scope of analysis | Frequently addresses one symptom or department at a time | Traces connections across the full UDE set, revealing convergence |
| Verification method | Rarely systematic; relies on group consensus | Systematic (CLR) plus predicted-effect testing |
| Output | List of hypothesized causes per symptom | Single connected causal structure revealing core problem(s) |
| Risk of misdiagnosis | Higher — plausible narratives can substitute for genuine causality | Reduced — structured testing catches many common reasoning errors |

### Common Pitfalls in CRT Construction

- **Accepting causal claims without CLR testing.** Building tree connections based on intuitive plausibility alone, without systematically applying Causality Existence and Cause Insufficiency tests, is the most significant risk to a CRT's reliability — an unverified tree can converge on a superficially compelling but actually incorrect core problem.
- **Treating correlation as causation.** Two entities that tend to co-occur are not automatically cause and effect; the CRT construction process specifically requires demonstrating the causal mechanism, not merely noting that two conditions are observed together.
- **Stopping the backward search too early.** Terminating a causal chain at an intermediate cause that is itself clearly caused by something further back produces a shallower, less useful tree — genuine core problems are often several layers removed from the originally collected UDEs.
- **Building the tree in isolation from the people experiencing the UDEs.** [Inference] Because verifying Entity Existence and Causality Existence often depends on firsthand organizational knowledge, TOC practitioner guidance generally favors constructing or at minimum reviewing the CRT collaboratively with people close to the actual operations described, rather than having it built entirely by an analyst working solely from the original UDE list.
- **Mistaking a high-connectivity intermediate cause for the actual core problem.** An entity with many downstream connections is a strong core-problem candidate, but the backward causal search should continue past it if a plausible, verifiable further cause exists — stopping at the first well-connected node risks addressing a symptom of the true core problem rather than the core problem itself.

**Conclusion**

Building a Current Reality Tree transforms a scattered list of Undesirable Effects into a single, rigorously tested causal structure, using if-then logic, explicit AND/OR notation for combined causes, and systematic application of the Categories of Legitimate Reservation to verify each connection. By tracing backward from collected symptoms and identifying where multiple causal chains converge, CRT construction reveals the small number of core problems responsible for an organization's broader dysfunction — providing a logically defensible basis for focusing improvement effort where it will genuinely resolve the greatest number of observed symptoms, rather than dispersing effort across many individually-diagnosed but ultimately downstream issues.

**Related Topics**

- Undesirable Effects and Symptom Collection
- Categories of Legitimate Reservation Applied to Causal Trees
- Core Problem Identification and Resolution Prioritization
- Evaporating Cloud Conflict Resolution Diagrams
- Injections and Obstacle Identification in TOC Thinking Processes
- Future Reality Tree Construction from Identified Injections