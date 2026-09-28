## Surfacing Hidden Assumptions in a Conflict

### Overview

Surfacing hidden assumptions is the analytical core of working with an Evaporating Cloud (Conflict Resolution Diagram): every arrow connecting the five entities of a cloud — the common objective (A), the two necessary conditions (B, C), and the two conflicting prerequisites (D, D') — is not a bare logical fact but rests on one or more unstated beliefs about how the world works. A conflict appears intractable specifically because these assumptions are invisible; once made explicit and tested, one or more of them is often found to be false, situational, or avoidable under different conditions, at which point an injection can be designed that invalidates the assumption and dissolves the conflict rather than compromising between its two sides.

### Key Points

- **Every connecting arrow in a cloud has at least one assumption**, and most arrows have several; surfacing means listing these explicitly, in words, as testable statements rather than leaving them implicit.
- **Assumptions are the actual target of resolution, not the entities themselves.** The Evaporating Cloud does not ask "should we choose D or D'?" — it asks "what would have to be true for this conflict to be real, and is that actually true?"
- **Assumptions fall into recognizable categories**, corresponding to the type of connection they justify (necessity, sufficiency, causality, or definitional equivalence), which helps generate a fuller list rather than stopping at the first assumption that comes to mind.
- **A surfaced assumption must be stated precisely enough to be falsifiable.** A vague assumption ("efficiency matters") cannot be tested or challenged; a precise one ("unit cost is minimized only through large batch runs at this specific resource") can be.
- **Not every surfaced assumption needs to be challenged — only one needs to be found invalid** (or invalidated by a new injection) to break the conflict, though listing several gives more candidate paths to a solution.

### Where Assumptions Live in the Cloud Structure

For each of the four directional arrows in a standard Evaporating Cloud, a distinct type of assumption is typically surfaced:

| Arrow | Reads as | Typical assumption type |
| --- | --- | --- |
| D → B | "We need D in order to have B" | Assumes D is *necessary* (or sufficient) to achieve B — no other path to B exists |
| B → A | "We need B in order to have A" | Assumes B is *necessary* to the common objective — A cannot be reached without B |
| D' → C | "We need D' in order to have C" | Assumes D' is *necessary* (or sufficient) to achieve C |
| C → A | "We need C in order to have A" | Assumes C is *necessary* to the common objective |
| D ↔ D' | "D and D' cannot coexist" | Assumes D and D', as currently defined, are *mutually exclusive* — often the richest assumption to challenge, since it may rest on an unstated definition, timeframe, or resource-sharing constraint |

### Step-by-Step Method for Surfacing Assumptions

#### Step 1: State Each Arrow as a Full "In Order To... We Must..." Sentence

Rather than leaving the arrow as a diagram connector, write it out: "In order to have B, we must have D." This forces the connection into a form that can be interrogated.

#### Step 2: Ask "Why Must This Be True?" for Each Arrow

For each stated connection, ask explicitly why the arrow must hold. The answer is the assumption. Multiple "whys" often surface multiple, stacked assumptions behind a single arrow — all of them should be listed, since any one being invalid can be sufficient to open a path to an injection.

#### Step 3: Classify the Assumption by Type

Common categories used to prompt fuller assumption lists:

- **Necessity assumptions**: "D is the only way to achieve B" (as opposed to one of several possible ways).
- **Sufficiency assumptions**: "D alone guarantees B" (ignoring conditions under which D might not be enough, or might not even be needed given other factors).
- **Definitional assumptions**: "B and C, as we've defined them, cannot both be true at once" — often the deepest and most productive assumption to challenge, since it may reflect an arbitrary or outdated definition rather than a logical necessity.
- **Resource-conflict assumptions**: "D and D' compete for the same limited resource, time, or attention" — sometimes true, but sometimes an assumption that a shared resource cannot be expanded, substituted, or reallocated.
- **Timeframe assumptions**: "D and D' must happen simultaneously, in the same form, for the same audience" — relaxing the assumption that both must occur identically, at the same time, in the same way, can dissolve an apparent conflict.

#### Step 4: State Each Assumption as a Testable, Falsifiable Claim

Convert "we need control" into a specific claim such as "the only way to ensure quality on this line is 100% manual inspection by a supervisor before shipment" — a statement that can be checked against current data, technology, or alternative practices, rather than treated as self-evidently true.

#### Step 5: Apply the Categories of Legitimate Reservation to Each Assumption

Each surfaced assumption is tested using the same logic-validation framework used elsewhere in the Thinking Processes:

- **Entity existence / clarity**: is the assumption actually stated clearly enough to evaluate?
- **Causality existence**: does the assumed mechanism actually operate the way claimed?
- **Cause insufficiency / additional cause**: is there another way to achieve the same necessary condition that the assumption has overlooked?
- **Predicted effect existence**: if the assumption is true, what else would we expect to observe — and do we actually observe it?

#### Step 6: Identify the Assumption to Challenge and Design the Injection

Once an assumption fails scrutiny (or is found to hold only under conditions that no longer apply), an **injection** — a specific action or policy change — is designed to explicitly invalidate it, opening a path where both B and C (and therefore A) can be satisfied without needing both D and D' as originally stated.

### Illustrative Diagram: Assumption Surfacing Across All Arrows

```mermaid
flowchart LR
    A[A: Common Objective]
    B[B: Necessary Condition 1]
    C[C: Necessary Condition 2]
    D[D: Prerequisite under B]
    Dp[D': Prerequisite under C]

    B --> A
    C --> A
    D --> B
    Dp --> C
    D <-.conflict.-> Dp

    AS1["Assumption: B is the<br/>only path to A"]
    AS2["Assumption: C is the<br/>only path to A"]
    AS3["Assumption: D is the<br/>only way to achieve B"]
    AS4["Assumption: D' is the<br/>only way to achieve C"]
    AS5["Assumption: D and D'<br/>share a resource/timeframe<br/>that cannot be split"]

    AS1 -.underlies.-> B
    AS2 -.underlies.-> C
    AS3 -.underlies.-> D
    AS4 -.underlies.-> Dp
    AS5 -.underlies.-> D
    AS5 -.underlies.-> Dp
    style AS5 fill:#f96,stroke:#333
```

### Example: Surfacing Assumptions in a Staffing Conflict

**Conflict**: A support team lead is torn between assigning the most experienced agent to handle all high-value customer escalations personally (D) and rotating escalations across the whole team to build broad capability (D').

- **B (served by D)**: Ensure high-value escalations are resolved quickly and correctly.
- **C (served by D')**: Build a team that is resilient and capable when the senior agent is unavailable.
- **A**: A support function that reliably protects customer relationships over the long term.

**Surfacing assumptions arrow by arrow**:

- **D → B**: "Only the senior agent can resolve high-value escalations quickly and correctly." Tested: is this actually true today, or true only because no one else has been given the documentation, authority, or coaching to do so?
- **D' → C**: "Rotating escalations across the team is the only way to build resilience." Tested: could resilience instead be built through shadowing, paired handling, or a structured knowledge base, without removing the senior agent from active escalations?
- **D ↔ D' (conflict arrow)**: "The senior agent's time is a fixed, non-shareable resource, so handling escalations personally and simultaneously training others are mutually exclusive." This is the richest assumption: it assumes training must happen through direct handling rather than through a parallel, lower-stakes structure.

**Candidate injection**: introduce a structured "shadow-then-lead" rotation where the senior agent remains the decision-maker of record on high-value escalations (satisfying B) while a rotating second agent handles the case under supervision and takes over full ownership after a defined competency checkpoint (satisfying C) — invalidating the assumption that direct handling and capability-building require the same, non-shareable time slot.

### Common Pitfalls in Surfacing Assumptions

- **Stopping at the first assumption found per arrow.** Arrows frequently rest on more than one stacked assumption; a superficial pass can miss the specific assumption that is actually false, while confirming a different one that happens to be true.
- **Stating assumptions too vaguely to test.** "We need control" or "speed matters" cannot be evaluated against evidence; assumptions must be rewritten as specific causal or necessity claims tied to the actual mechanism in question.
- **Treating the conflict arrow (D↔D') as self-evident and not interrogating it.** This arrow is often assumed rather than examined, yet it frequently contains the most productive assumption to challenge, since apparent resource or timing conflicts are sometimes artifacts of how the situation was originally framed rather than fixed constraints.
- **Confusing "challenging an assumption" with "denying the need it serves."** The goal is not to argue that B or C does not matter — both are treated as legitimate throughout — but to find a different way of achieving the same necessary condition that does not require the originally stated prerequisite.

### Next Steps

- Evaporating Cloud construction: full five-entity method and reading conventions
- Categories of Legitimate Reservation applied specifically to assumption testing
- Designing and validating injections with a Future Reality Tree
- Negative Branch Reservation for testing an injection's side effects
- Worked case studies across production, staffing, and pricing conflict clouds
- Layers of Resistance to Change when presenting an assumption-challenging injection