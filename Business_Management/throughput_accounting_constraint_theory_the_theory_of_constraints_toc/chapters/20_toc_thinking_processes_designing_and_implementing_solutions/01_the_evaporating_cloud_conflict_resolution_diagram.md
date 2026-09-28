## The Evaporating Cloud Conflict Resolution Diagram


### Overview

The **Evaporating Cloud (EC)**, also called the **Conflict Resolution Diagram (CRD)**, is a Theory of Constraints Thinking Process tool used to surface, structure, and resolve a chronic conflict — a situation in which two apparently necessary requirements seem to force mutually exclusive actions. Where the Current Reality Tree (CRT) identifies *that* a core conflict exists beneath a cluster of Undesirable Effects, the Evaporating Cloud is the tool that formally maps *the structure of that conflict* and generates a breakthrough solution (an **injection**) by surfacing and challenging the hidden assumptions that make the conflict seem unavoidable. The name reflects the intended outcome: once the invalid assumption underlying the conflict is identified and removed, the conflict "evaporates" rather than being resolved through compromise.

### Key Points

- **The Evaporating Cloud rejects compromise as the default resolution method.** Conventional conflict resolution splits the difference between two competing demands; the EC instead searches for an assumption that, once invalidated, allows both underlying needs to be fully satisfied simultaneously.
- **The diagram has a fixed five-entity structure**: a common objective, two necessary conditions required to achieve it, and two prerequisites (or wants/actions) — one under each necessary condition — that conflict with each other.
- **Every arrow in the diagram rests on one or more unstated assumptions**, and the diagnostic and creative work of the tool consists of surfacing these assumptions explicitly so they can be tested.
- **The output of the tool is an "injection"**: a specific action or policy change that invalidates a surfaced assumption, thereby breaking the conflict rather than trading off between its two sides.
- **The EC is typically the second major tool in the standard TOC Thinking Process sequence**, following the Current Reality Tree and preceding the Future Reality Tree, which tests whether the injection produces the desired outcome without introducing new negative branches.

### The Five-Entity Structure

The Evaporating Cloud is conventionally diagrammed left-to-right (or in some renderings right-to-left) with five boxes, labeled by convention as A, B, C, D, and D':

- **A — Common Objective**: the shared goal both sides of the conflict are ultimately trying to serve.
- **B — Necessary Condition 1**: a requirement that must be satisfied to achieve A.
- **C — Necessary Condition 2**: a second requirement that must also be satisfied to achieve A.
- **D — Prerequisite/Want under B**: the specific action or state believed necessary to satisfy B.
- **D' — Prerequisite/Want under C**: the specific action or state believed necessary to satisfy C, which directly conflicts with D (D and D' cannot both be fully implemented as stated).

The reading logic is: "In order to have A, we must have B. In order to have B, we must have D. In order to have A, we must also have C. In order to have C, we must have D'. But D and D' are in direct conflict."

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
    style D fill:#f96,stroke:#333
    style Dp fill:#f96,stroke:#333
    style A fill:#9cf,stroke:#333
```

### Constructing the Evaporating Cloud: Step-by-Step

#### Step 1: Identify D and D' — The Surface-Level Conflict

Begin with the observable conflict, usually stated as two mutually exclusive wants or actions (e.g., "increase batch sizes" vs. "decrease batch sizes"; "approve the exception" vs. "deny the exception"). This is typically the easiest pair to identify because it is the visible symptom of the underlying tension.

#### Step 2: Identify B and C — The Necessary Conditions Each Side Serves

For each of D and D', ask: "Why do we want this? What need does it satisfy?" This surfaces B (the need served by D) and C (the need served by D'). Both B and C must be genuinely legitimate needs — the EC does not treat one side as simply wrong; it treats both sides as valid requirements in tension.

#### Step 3: Identify A — The Common Objective

Ask: "What shared goal do both B and C ultimately serve?" A is typically a higher-level objective both parties in the conflict would agree on (e.g., both "protect quality" and "protect delivery speed" might ultimately serve "maintain customer trust and repeat business").

#### Step 4: Surface the Assumptions Underlying Each Arrow

Each of the four arrows (D→B, B→A, D'→C, C→A) and the conflict arrow (D↔D') rests on one or more assumptions connecting the two entities. These are made explicit by asking, for each arrow: "Why must this be true? What are we assuming that makes this connection necessary?"

For example, the arrow D→B ("we must increase batch sizes" → "in order to protect low unit cost") rests on an assumption such as "unit cost is minimized only through economies of scale in batch production" — an assumption that may not hold if the true constraint's cost structure is dominated by flow time rather than per-unit setup cost.

#### Step 5: Challenge an Assumption and Formulate the Injection

Once assumptions are listed under each arrow, each is tested using the Categories of Legitimate Reservation, particularly asking whether the assumption is actually true under current or achievable conditions. An **injection** is a specific action that invalidates a chosen assumption — not a compromise between D and D', but a change that makes the original conflict irrelevant.

### Illustrative Diagram: Assumptions Surfaced Beneath Each Arrow

```mermaid
flowchart LR
    A[A: Maximize plant<br/>profitability]
    B[B: Minimize per-unit<br/>production cost]
    C[C: Meet customer<br/>due dates reliably]
    D[D: Run large batch sizes]
    Dp[D': Run small batch sizes]

    B --> A
    C --> A
    D --> B
    Dp --> C
    D <-.conflict.-> Dp

    ASM1["Assumption D-to-B:<br/>Unit cost is minimized<br/>only via large batches"]
    ASM2["Assumption D'-to-C:<br/>Due dates require<br/>small, frequent batches"]

    ASM1 -.underlies.-> D
    ASM2 -.underlies.-> Dp
    style ASM1 fill:#ffd,stroke:#333
    style ASM2 fill:#ffd,stroke:#333
```

**Injection derived from challenging Assumption D-to-B**: if the true cost driver is constraint-time consumption rather than setup-time amortization at non-constraint resources, then batch size at non-constraints can be reduced without raising true unit cost, since the relevant cost measure (Throughput per constraint-unit) does not depend on non-constraint batch economics. The injection: "Decouple batch-sizing policy by resource type — apply large-batch logic only at the true constraint, and small-batch logic elsewhere," which allows both B (low true unit cost, redefined correctly) and C (reliable due dates) to be satisfied without compromise.

### Example: Personal/Managerial Conflict Cloud

**Scenario**: A manager is torn between micromanaging a struggling team member's work (D) and giving them full autonomy (D').

- **D**: Closely review and correct the team member's work before it goes out.
- **D'**: Give the team member full autonomy over their work.
- **B (served by D)**: Ensure output quality meets required standards.
- **C (served by D')**: Develop the team member's skills and ownership over time.
- **A (common objective)**: Build a team that reliably produces high-quality work with minimal ongoing oversight.

**Surfaced assumption under D→B**: "Quality can only be assured through direct review of this person's specific output" — challenged by considering whether a structured checklist, peer review, or staged sign-off criteria could assure quality without the manager personally reviewing every item.

**Candidate injection**: introduce a specific, documented quality checklist and a staged increase in autonomy tied to demonstrated checklist compliance, rather than continuous full review — satisfying B (quality assurance) through a different mechanism than D, freeing C (autonomy/development) to proceed without conflict.

### Relationship to Other Thinking Process Tools

| Tool | Relationship to Evaporating Cloud |
| --- | --- |
| Current Reality Tree | Identifies the core problem; the EC formalizes the conflict often found at or near the root of the CRT |
| Future Reality Tree | Takes the EC's injection and traces its full causal consequences, verifying it eliminates the original UDEs |
| Negative Branch Reservation | Used to test whether the injection itself introduces new negative side effects |
| Prerequisite Tree | Sequences the practical steps needed to implement the injection once it is validated |

### Common Pitfalls in Building an Evaporating Cloud

- **Treating one side (D or D') as illegitimate from the start.** The tool requires both B and C to be genuinely valid needs; framing one side as simply wrong collapses the exercise into advocacy rather than conflict resolution.
- **Skipping assumption surfacing and jumping directly to a compromise.** Proposing "let's split the difference between large and small batches" bypasses the tool's core mechanism and typically reproduces a weaker version of both original problems.
- **Stating D and D' too broadly**, making it difficult to identify a specific, testable assumption; more specific, concrete wording of D and D' generally surfaces sharper, more actionable assumptions.
- **Failing to validate the injection with a Future Reality Tree.** An assumption-based injection that sounds logical on the Evaporating Cloud alone still requires downstream verification that it produces the intended effects without new negative branches.

### Next Steps

- Future Reality Tree: validating that an injection eliminates original UDEs
- Negative Branch Reservation: trimming side effects of an Evaporating Cloud injection
- Categories of Legitimate Reservation applied to assumption-testing
- Prerequisite Tree: sequencing implementation of a validated injection
- Worked case studies: production batch-size, pricing, and staffing conflict clouds
- Layers of Resistance to Change when presenting an Evaporating Cloud-derived solution