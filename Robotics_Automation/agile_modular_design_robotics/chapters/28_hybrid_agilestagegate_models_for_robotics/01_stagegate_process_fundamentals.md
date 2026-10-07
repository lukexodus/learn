## Stage-Gate Process Fundamentals


### Definition and Origin

The Stage-Gate process is a project management model, originally formalized by Robert G. Cooper, that divides product development into a sequence of defined stages (bounded periods of cross-functional work) separated by gates (structured go/kill decision points where a review committee evaluates the work completed and decides whether the project proceeds, is redirected, is held, or is terminated). It predates Agile by decades and was developed specifically for physical new-product development, where the phase-based, checkpoint-driven structure matches the fundamental cost and reversibility asymmetries established under the fundamental challenges of agile in physical product development.

```mermaid
flowchart LR
    I[Discovery] --> G1{Gate 1}
    G1 -->|Go| S1[Stage 1:<br/>Scoping]
    S1 --> G2{Gate 2}
    G2 -->|Go| S2[Stage 2:<br/>Business Case]
    S2 --> G3{Gate 3}
    G3 -->|Go| S3[Stage 3:<br/>Development]
    S3 --> G4{Gate 4}
    G4 -->|Go| S4[Stage 4:<br/>Testing/Validation]
    S4 --> G5{Gate 5}
    G5 -->|Go| S5[Stage 5:<br/>Launch]
```

### The Core Structural Elements

#### Stages

A stage is a defined period of cross-functional work in which a project team executes a prescribed set of activities to advance the project toward the next gate, gathering information (technical, market, financial, operational) needed to reduce uncertainty and support the next go/kill decision.

**Key Points**

- Stages are explicitly cross-functional by design — a single stage typically requires parallel contributions from marketing, engineering, manufacturing/operations, and finance, converging at the gate rather than each function completing its work in isolation and handing off sequentially.
- Each stage is more expensive and time-consuming than the one before it, reflecting increasing commitment and specificity as a project advances — this progressive cost escalation is the direct structural parallel to the physical iteration-cost curve established under the fundamental challenges of agile in physical product development: Stage-Gate makes that cost curve an explicit, planned feature of the process rather than an unplanned consequence to be minimized.

#### Gates

A gate is a decision point, typically staffed by senior managers or a governance committee (often called gatekeepers), who review the stage's completed deliverables against pre-defined criteria and make an explicit go/kill/hold/recycle decision before resources are committed to the next, more expensive stage.

**Key Points**

- Gates serve as risk-management checkpoints specifically calibrated to physical development's rising cost-of-change curve: they exist to prevent a project from advancing into an expensive, harder-to-reverse stage (e.g., committing to fabrication tooling) without confirming the information gathered in the cheaper preceding stage actually supports that commitment.
- Each gate typically has explicit, pre-agreed criteria (deliverables required, financial thresholds, technical readiness benchmarks) that must be met for a "go" decision, rather than an ad hoc judgment call — this formalized criteria structure is one of Stage-Gate's most distinctive features relative to agile's typically lighter-weight, empirical inspect-and-adapt checkpoints.
- Gate decisions are not limited to a binary go/kill: a "hold" decision defers the decision pending more information, and a "recycle" decision sends the project back into the current or an earlier stage to address specific deficiencies before re-review — this range of outcomes reflects that physical development uncertainty often cannot be resolved by simply repeating one more short iteration, unlike a typical software Sprint retrospective's lighter-weight adjustment.

### Typical Stage Structure

While specific implementations vary by industry and organization, a canonical Stage-Gate model commonly includes five stages bracketed by an initial discovery/ideation phase and gates at each transition:

| Stage | Typical Focus | Deliverables Feeding Next Gate |
| --- | --- | --- |
| Discovery/Ideation | Idea generation, initial screening | Concept description, rough feasibility |
| Scoping | Preliminary market and technical assessment | Market attractiveness estimate, technical feasibility assessment |
| Build Business Case | Detailed investigation: market research, technical assessment, financial analysis | Business case, product definition, project plan |
| Development | Detailed design, prototyping | Working prototype, detailed design specifications |
| Testing and Validation | Full verification: in-house testing, field trials, pilot production | Validated product, production readiness confirmation |
| Launch | Full commercial production and market launch | Production ramp-up, market launch plan execution |

**Key Points**

- The number and naming of stages varies by organizational implementation and industry — some organizations use a compressed three or four-stage model, particularly for lower-risk or incremental projects, while others expand the model for high-risk, high-investment new-to-world products; the underlying gate-and-stage structural logic remains consistent across variations.
- For a robotics program specifically, the Development stage commonly encompasses the mechanical, electrical, and firmware/software co-development challenges already addressed throughout this curriculum, while the Testing and Validation stage is where hardware-in-the-loop and field validation (discussed under decoupling software iteration speed) become the dominant activity.

### Why Stage-Gate Fits Certain Physical Development Contexts

**Key Points**

- Stage-Gate's core rationale — commit progressively more resources only as uncertainty is progressively resolved — directly addresses the reversibility and cost-of-change challenges established under the fundamental challenges of agile in physical product development, by making staged, information-gated resource commitment an explicit process feature rather than leaving it to informal team judgment.
- The model was specifically designed around the recognition that physical product development carries real financial and material risk at each stage of commitment (tooling investment, production capacity, regulatory certification) — risk categories that a pure-software agile process, built around near-zero-cost iteration, was never designed to formally gate against.
- Gates provide the kind of formal go/kill authority and cross-functional sign-off that senior stakeholders and finance functions in capital-intensive hardware organizations typically require before committing to expensive, hard-to-reverse stages — a governance need that lighter agile ceremonies (a Sprint Review, a PI's confidence vote) do not natively provide with the same level of formal accountability.

### Where Stage-Gate's Assumptions Diverge From Agile's

```mermaid
flowchart TD
    A[Stage-Gate Assumption] --> B[Requirements can be substantially<br/>defined before the stage begins]
    C[Agile Assumption] --> D[Requirements emerge and change<br/>through iterative feedback]
    A --> E[Sequential stage completion<br/>before gate review]
    C --> F[Continuous delivery and<br/>feedback within each iteration]
```

**Key Points**

- Classic Stage-Gate assumes a stage's scope can be substantially defined upfront and executed largely sequentially before the gate review — this is a closer fit to Lean's "decide as late as possible" principle applied at the *stage* granularity (defer commitment to the gate) than to agile's finer-grained, continuous iteration within a stage.
- Classic Stage-Gate's gates are typically spaced weeks to months apart, which is a much coarser feedback cadence than agile's Sprint-level cycle — this coarseness is well-matched to physical development's genuinely slower iteration cost curve, but is a poor fit for the software and firmware components of a robotics system, which retain agile's native fast-iteration capability as established under decoupling software iteration speed.
- This divergence — a good structural fit for the physical, slow-cadence portions of a program and a poor fit for the fast-cadence software/firmware portions — is precisely the motivation for hybrid Agile-Stage-Gate models, which this chapter's subsequent items address directly: rather than choosing one process wholesale, hybrid models embed agile's fast, iterative cycles *within* Stage-Gate's stages, reserving the gate structure for the genuinely staged, resource-committing decisions physical development requires.

### Common Criticisms of Pure Stage-Gate

**Key Points**

- Pure Stage-Gate's sequential, gate-review structure can slow down the fast-iterating software/firmware components of a hybrid hardware/software product unnecessarily, since those components' natural iteration cadence (established under decoupling software iteration speed) is far shorter than a typical gate interval — applying Stage-Gate's coarse cadence uniformly across all disciplines reintroduces the cadence-mismatch problem from the opposite direction relative to forcing agile's fast cadence onto hardware.
- Rigid, upfront-defined stage scope can behave poorly when genuine market or technical uncertainty exists that would benefit from earlier, more frequent customer/stakeholder feedback than the gate cadence provides — a criticism that directly parallels agile's "amplify learning" principle from Lean software development, applied here as a critique of Stage-Gate's coarser feedback loop.
- [Inference: pure Stage-Gate's criticisms are most severe for programs with high market or technical uncertainty and significant software content, and least severe for programs with well-understood physical requirements and high capital/regulatory risk — this is consistent with why hybrid models, rather than a wholesale replacement of one paradigm with the other, are the dominant response in mixed hardware/software development rather than either extreme.]

**Next Steps**

- Hybrid Agile-Stage-Gate model structures: embedding Sprints within stages
- Gate criteria design for robotics-specific technical readiness levels
- Adapting gate cadence to accommodate fast-iterating software/firmware alongside slower hardware stages
- Governance and stakeholder roles at gate reviews versus agile ceremony roles
- Risk-based tailoring of stage count and gate rigor by program type