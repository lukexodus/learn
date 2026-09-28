## Constructing a Future Reality Tree


### Overview

The Future Reality Tree (FRT) is the Thinking Process tool used to validate that a proposed injection — the concrete action derived from invalidating an assumption within the Evaporating Cloud — will actually produce the desired positive outcomes when implemented, before the organization commits resources to it. Where the Current Reality Tree maps *what is* through sufficiency-based cause-and-effect logic to identify a core problem, and the Evaporating Cloud identifies *what to change to* through necessity-based conflict analysis, the Future Reality Tree addresses the third fundamental TOC change question in sequence — confirming that the proposed change will genuinely produce the intended future state — by tracing the injection's logical consequences forward through the same sufficiency-based "if...then" logic used in the CRT.

The FRT serves two purposes simultaneously: it demonstrates that the injection logically leads to the **Desired Effects (DEs)** — typically the direct positive inverse of the original Undesirable Effects (UDEs) documented in the CRT — and it deliberately searches for **negative side-effects** the injection might introduce, which are then addressed through the companion technique of Negative Branch Reservation.

### Purpose and Position in the Thinking Process Sequence

$$\text{CRT (What to change?)} \;\rightarrow\; \text{Evaporating Cloud (What to change to?)} \;\rightarrow\; \text{FRT (Validate the change)} \;\rightarrow\; \text{Prerequisite Tree (How to cause the change?)}$$

**Key Points**

- The FRT is built using the same sufficiency-based cause-and-effect logic as the Current Reality Tree — "if this exists, then that follows" — but projected forward from a hypothesized future state (the injection having been implemented) rather than backward from observed present-day symptoms.
- Building an FRT before implementation allows an organization to test a proposed solution's logic on paper, at low cost, rather than discovering through costly trial-and-error that an injection fails to produce the intended effects or introduces unacceptable side-effects.
- The FRT and its companion technique, Negative Branch Reservation, together constitute the primary risk-management discipline within the Thinking Process sequence, ensuring that a logically appealing injection is stress-tested before resources are committed to a Prerequisite Tree implementation plan.

### The Basic Structural Logic

```mermaid
flowchart BT
    INJ["Injection (from Evaporating Cloud)"] --> IE1[Intermediate Effect 1]
    INJ --> IE2[Intermediate Effect 2]
    EXIST["Existing entity already present in current reality"] --> IE1
    IE1 --> DE1["Desired Effect 1 (inverse of original UDE)"]
    IE2 --> DE2["Desired Effect 2 (inverse of original UDE)"]
    IE1 --> NEG["Unintended Negative Effect (surfaced during construction)"]
```

**Key Points**

- Unlike the CRT, which starts from multiple independent UDEs and traces backward to convergence, the FRT typically starts from a single injection (or small combined set of injections) and traces forward to multiple Desired Effects.
- FRT construction frequently combines the injection with **existing entities already present in current reality** — conditions, resources, or circumstances that do not change but that interact with the injection to produce the predicted effect; this combination is denoted using the same ellipse notation used for Cause Insufficiency relationships in the CRT.
- Every arrow in the FRT is subject to the same Categories of Legitimate Reservation logic-validation discipline applied throughout the Thinking Processes, particularly Causality Existence (does the injection genuinely produce this effect through a real mechanism?) and Predicted Effect Existence (what else should logically follow if this causal claim is true?).

### Step-by-Step Construction Process

```mermaid
flowchart TD
    A[Start with validated injection from Evaporating Cloud] --> B[State injection as the base entity of the tree]
    B --> C[Ask: if this injection exists, what follows? List immediate effects]
    C --> D[Combine injection with existing current-reality entities where needed, using ellipse notation]
    D --> E[Apply Categories of Legitimate Reservation to each new arrow]
    E --> F[Continue tracing forward through intermediate effects]
    F --> G{Do the traced effects converge on the original Desired Effects, inverse of the CRT's UDEs?}
    G -->|No| H[Injection may be insufficient; consider additional injections]
    G -->|Yes| I[Desired Effects confirmed reachable through valid logic]
    F --> J[Simultaneously watch for unintended negative branches emerging from any arrow]
    J --> K[Flag negative branches for Negative Branch Reservation treatment]
    I --> L[Proceed to Prerequisite Tree: sequence implementation]
    K --> L
```

**Key Points**

- Construction typically begins by writing the injection as the lowest entity in the tree and asking the same "if...then" question used throughout CRT-building, but now applied prospectively: "if this injection is implemented, what will logically follow?"
- Builders should resist the temptation to simply assert that the injection leads directly to the desired end state; each intermediate causal step should be made explicit and independently tested, mirroring the rigor applied to Current Reality Tree construction.
- Desired Effects at the top of the tree are typically the deliberate positive inverse of the specific UDEs the originating Current Reality Tree traced back to the core problem, providing a direct, checkable correspondence between the two trees.

### Combining Injections with Existing Reality

A common construction technique involves showing that the injection alone is not sufficient to produce a desired effect — it must combine with something that already exists in the current environment, using the same Cause Insufficiency-style ellipse notation from the CRT.

**Example:**

"Implementing Single-Minute Exchange of Die (the injection)" AND "the existing skilled maintenance team's familiarity with the equipment (an existing current-reality entity)" jointly (ellipse) → "changeover time is reduced to under ten minutes."

**Key Points**

- This technique keeps the FRT grounded in the organization's actual current reality rather than implying the injection operates in a vacuum, and it often surfaces additional prerequisites the Prerequisite Tree will later need to address explicitly (for example, ensuring the maintenance team receives adequate training if their existing familiarity were found to be insufficient on its own).
- Failing to identify a necessary co-existing entity can create a false impression that the injection alone is sufficient, when in reality a supporting condition must also be present or established for the predicted effect to actually occur.

### Deliberately Searching for Negative Branches During Construction

A defining discipline of Future Reality Tree construction is that the builder does not stop once a path to the Desired Effects has been traced — at each intermediate step, the builder deliberately asks whether this new entity could also produce an *undesirable* consequence, even while still yielding the intended positive effect.

**Key Points**

- This proactive negative-branch search is distinct from, but sets up, the formal **Negative Branch Reservation** technique, which provides a structured method for both identifying and then "trimming" (resolving) any negative branch discovered.
- A single injection frequently produces both a desired effect and an unintended negative side-effect simultaneously through the same or a closely related causal mechanism — for example, a changeover-reduction injection might reduce cost and improve responsiveness (desired) while also increasing wear on tooling due to more frequent changeovers (potential negative branch).
- Identifying these branches during FRT construction, rather than after implementation, is what allows an organization to proactively design a trimming action into the implementation plan rather than reacting to an unanticipated problem after the fact.

### Worked Example

Continuing the manufacturing scenario where the injection "implement Single-Minute Exchange of Die (SMED) changeover reduction" was derived from invalidating the assumption that changeover time is fixed:

**Tracing forward:**

- Injection: "SMED changeover reduction is implemented."
- Combined with existing entity: "the current workforce has baseline mechanical aptitude" (ellipse) → "Changeover time drops from several hours to under ten minutes."
- "Changeover time under ten minutes" → "Small batch sizes become economically viable without a significant cost penalty."
- "Small batch sizes become economically viable" → "Production lead times shorten" (Desired Effect, inverse of the original UDE "on-time delivery performance has fallen below 75%").
- "Small batch sizes become economically viable" → "Work-in-process inventory decreases" (Desired Effect, inverse of the original UDE "work-in-process inventory has grown despite stable order volume").

**Surfaced negative branch during construction:**

- "Changeover time drops, enabling much more frequent changeovers" → "Tooling is changed more frequently" → "Tooling wear rate increases, raising tooling replacement costs" (unintended negative effect).

This negative branch, once identified, becomes the input to a subsequent Negative Branch Reservation exercise, which would seek a trimming action (for example, extending tooling maintenance intervals or selecting more durable tooling materials) to neutralize the increased wear without abandoning the SMED injection itself.

### Validating Sufficiency: Does the Tree Actually Reach the Desired Effects?

**Key Points**

- A completed FRT should be checked against the original list of Desired Effects (or, equivalently, the inverted UDE list) to confirm that the traced causal chains genuinely arrive at each one through valid logic — an FRT that produces only some of the desired effects indicates the injection, as currently defined, may need to be supplemented with an additional injection.
- This cross-check mirrors the practice of testing injections against the Current Reality Tree, but performed in the forward direction: rather than asking whether the injection intercepts existing causal arrows in the CRT, the FRT asks whether the injection's forward consequences actually reach the intended future outcomes.
- [Inference] A well-constructed FRT that fails to reach one or more Desired Effects is a valuable diagnostic outcome in itself, since it directs attention to precisely which aspect of the original problem remains unaddressed by the current injection, rather than only revealing this gap after real-world implementation.

### Common Pitfalls

- **Asserting the injection leads directly to the desired outcome without intermediate causal steps:** Skipping the "if...then" chain-building discipline and jumping straight from injection to Desired Effect produces an untested leap of faith rather than a validated logical structure.
- **Failing to combine the injection with necessary existing-reality entities:** Presenting the injection as sufficient on its own when it actually requires a supporting condition already present (or still needing to be established) in the organization creates a false sense of completeness.
- **Stopping the search once the Desired Effects are reached:** The deliberate, ongoing search for negative branches at every intermediate step, not just after reaching the top of the tree, is what distinguishes rigorous FRT construction from a simple best-case narrative.
- **Neglecting to apply Categories of Legitimate Reservation to FRT arrows:** Forward-looking causal claims are just as susceptible to Causality Existence failures, Cause Insufficiency, and other logic errors as backward-looking CRT claims; the same validation discipline should be applied.
- **Treating an FRT that reaches only some Desired Effects as a completed validation:** Partial coverage of the original UDE list should prompt consideration of additional or combined injections rather than being implicitly accepted as full resolution.

**Next Steps**

- Injections as Conflict-Breaking Solutions
- Testing Injections Against the Current Reality Tree
- Negative Branch Reservation and trimming negative side-effects
- Prerequisite Tree: sequencing injection implementation
- Categories of Legitimate Reservation for logic checking
- Identifying the Core Problem Behind Multiple Effects
- Structure of the Evaporating Cloud diagram