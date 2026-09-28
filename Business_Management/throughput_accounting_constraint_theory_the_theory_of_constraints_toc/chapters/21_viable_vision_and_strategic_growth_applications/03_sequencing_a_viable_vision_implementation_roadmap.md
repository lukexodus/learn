## Sequencing a Viable Vision Implementation Roadmap


### Overview

Sequencing a Viable Vision implementation roadmap is the practical translation of the Viable Vision strategic framework — building sustained, substantial growth around a Decisive Competitive Edge — into an ordered, executable program of work across multiple years. Because Viable Vision addresses several constraint types simultaneously (operational, market, financial, and organizational/managerial), a roadmap cannot simply list initiatives; it must sequence them according to genuine dependencies, since attempting market-facing growth before the underlying operational capability is stable, or pursuing operational transformation without the financial structure to support it, tends to convert a sound strategy into an unstable rollout. The roadmap draws directly on the Prerequisite Tree and Transition Tree methods used elsewhere in the Thinking Processes, applied at the scale of a multi-year strategic transformation rather than a single operational injection.

### Key Points

- **A Viable Vision roadmap typically proceeds internal-to-external**: operational stabilization and internal measurement reform generally precede aggressive external marketing of a Decisive Competitive Edge, since promising a capability the organization cannot yet reliably deliver converts a strength into a credibility risk.
- **Financial and capacity planning must be sequenced alongside, not after, market growth phases.** Because a successful DCE can generate demand growth faster than physical capacity or working capital can absorb, the roadmap explicitly paces market-facing commitments against verified operational and financial readiness.
- **The roadmap must build in a re-identification checkpoint consistent with the Five Focusing Steps' Step 5**, since a successful early phase changes the system's constraint — a roadmap that assumes the original constraint remains fixed throughout the multi-year program will misallocate later-phase effort.
- **Buy-in sequencing (the Six Layers of Resistance to Change) must be planned as its own roadmap thread**, not assumed to occur automatically alongside operational and market phases, since a multi-year transformation touches many stakeholder groups at different times, each of whom requires their own pass through the resistance layers.
- **The roadmap is typically organized in phases with explicit go/no-go checkpoints**, rather than as a single continuous rollout, allowing operational and financial readiness to be verified before each subsequent, more externally visible commitment is made.

### Standard Phase Structure for a Viable Vision Roadmap

#### Phase 1: Internal Diagnostic and Foundational Stabilization

- Conduct the strategic-level Current Reality Tree identifying the core problem limiting growth.
- Identify the current internal operational constraint using standard Five Focusing Steps analysis.
- Reform local performance metrics that would otherwise conflict with the coming strategic direction (see recognizing outdated policy constraints), since metrics left unreformed are a primary rollout failure mode.
- Establish Throughput Accounting-based dashboards and reporting before scaling, so that growth decisions in later phases are made against reliable $T$, $I$, $OE$ data rather than legacy cost-based figures.

#### Phase 2: Identify and Validate the Decisive Competitive Edge

- Conduct customer-need investigation to identify DCE candidates.
- Test candidates against the "decisive" threshold and the deliverability/defensibility check.
- Use an Evaporating Cloud to resolve the internal conflict between protecting current operations and committing resources to the new capability.
- Validate the DCE strategy's sufficiency and search for negative branches with a Future Reality Tree before any external commitment is made.

#### Phase 3: Controlled Operational Proof (Pilot)

- Build the specific operational capability required to deliver the DCE reliably (e.g., buffer management, differentiated batch-sizing policy, guaranteed service levels).
- Pilot the DCE offer with a limited, defined customer segment, explicitly to verify delivery reliability under real conditions before broader marketing.
- Apply Negative Branch Reservation to concerns raised during the pilot, particularly regarding capacity strain, before proceeding.

#### Phase 4: Controlled Market Expansion

- Expand the DCE offer to a wider customer base in stages, pacing expansion against verified capacity (per the buffer-status and Throughput Dollar-Days indicators used in constraint monitoring), rather than opening the offer to the full market at once.
- Monitor for market constraint relief (rapidly growing demand) and reassess whether the internal operational constraint has shifted or is at risk of becoming binding again.

#### Phase 5: Capacity Elevation and Financial Structuring

- Where demand growth outpaces current capacity, apply the Five Focusing Steps' Elevate step deliberately, evaluating capital investment or capacity additions against the Three Questions (effect on $T$, $I$, $OE$) rather than by conventional payback-period logic alone.
- Structure financing for growth-related investment with explicit attention to the Viable Vision principle that growth and reduced fragility are jointly required, avoiding financing structures that leave the company newly vulnerable to a downturn or a delay in the growth trajectory.

#### Phase 6: Full-Scale Rollout and Constraint Re-Identification

- Complete market-wide rollout of the DCE-based offer once capacity and financial structure have been verified at the necessary scale.
- Deliberately return to Step 1 of the Five Focusing Steps at the strategic level: identify what the constraint has become now that the original market or operational constraint has been relieved (often shifting to a new market segment, a different internal resource, or an organizational/managerial capacity limit).
- Begin the next Viable Vision cycle if continued substantial growth remains the objective, rather than treating the completed rollout as a final, static end state.

### Illustrative Diagram: Phased Roadmap Sequence

```mermaid
flowchart TD
    P1[Phase 1: Internal Diagnostic<br/>and Foundational Stabilization]
    P2[Phase 2: Identify and Validate<br/>Decisive Competitive Edge]
    P3[Phase 3: Controlled<br/>Operational Proof / Pilot]
    P4[Phase 4: Controlled<br/>Market Expansion]
    P5[Phase 5: Capacity Elevation<br/>and Financial Structuring]
    P6[Phase 6: Full-Scale Rollout<br/>and Constraint Re-Identification]

    P1 --> P2 --> P3 --> P4
    P4 --> GATE{Demand growth<br/>outpacing capacity?}
    GATE -- Yes --> P5
    GATE -- No --> P6
    P5 --> P6
    P6 --> CYCLE[Return to Step 1:<br/>Begin next growth cycle]
    style CYCLE fill:#9cf,stroke:#333
    style GATE fill:#ffd,stroke:#333
```

### The Parallel Buy-In Thread

Because each phase involves different stakeholder groups — internal operations staff in Phase 1, sales and marketing in Phases 2 and 4, finance and capital planning in Phase 5, and potentially external customers and channel partners throughout — a separate buy-in thread, sequenced according to the Six Layers of Resistance to Change, should run alongside each operational phase rather than being treated as a single, one-time rollout event.

```mermaid
flowchart LR
    subgraph OPS[Operational Roadmap Thread]
        direction TB
        O1[Phase 1] --> O2[Phase 2] --> O3[Phase 3] --> O4[Phase 4] --> O5[Phase 5] --> O6[Phase 6]
    end
    subgraph BUYIN[Buy-In Thread]
        direction TB
        B1[Ops staff buy-in:<br/>Layers 1-6] --> B2[Sales/marketing buy-in:<br/>Layers 1-6]
        B2 --> B3[Finance buy-in:<br/>Layers 1-6]
        B3 --> B4[Customer/channel<br/>buy-in: Layers 1-6]
    end
    O1 -.parallel.-> B1
    O2 -.parallel.-> B2
    O4 -.parallel.-> B2
    O5 -.parallel.-> B3
    O3 -.parallel.-> B4
    O4 -.parallel.-> B4
```

### Example: Roadmap Sequencing for a Manufacturing DCE Rollout (Illustrative)

**Scenario continuation**: A specialty component manufacturer pursuing a guaranteed-short-lead-time DCE (see prior DCE strategy example) sequences its roadmap as follows.

- **Phase 1 (Months 1-4)**: Identify the true internal constraint via Throughput Accounting analysis; revise non-constraint batch-sizing policy and replace utilization-based supervisor metrics with schedule-adherence metrics; stand up a basic Throughput/Investment/Operating-Expense dashboard.
- **Phase 2 (Months 3-6, overlapping)**: Validate the guaranteed-lead-time DCE against customer interviews; build the Evaporating Cloud resolving the "protect current schedule" versus "commit to new guarantee" conflict; complete a Future Reality Tree confirming projected Throughput growth and identifying the buffer-overcommitment negative branch, trimmed with an order-acceptance ceiling tied to real-time buffer status.
- **Phase 3 (Months 6-9)**: Pilot the guarantee with a defined subset of five key accounts, tracking actual delivery performance against the guarantee before any broader announcement.
- **Phase 4 (Months 9-15)**: Expand the guarantee in three stages to additional customer segments, each stage gated on maintaining buffer-status health and Throughput Dollar-Days performance within target range.
- **Phase 5 (Months 12-18, overlapping with Phase 4's later stages)**: As demand growth begins to approach current capacity limits, evaluate a second production shift as a capacity elevation decision, financed through a structure that avoids over-leveraging the balance sheet, consistent with Viable Vision's paired growth-and-stability requirement.
- **Phase 6 (Month 18 onward)**: Complete market-wide rollout; conduct a strategic constraint re-identification review, which reveals the constraint has shifted to sales channel capacity (the company can now produce and deliver more than its current sales organization can sell), triggering the next Viable Vision cycle focused on channel expansion.

[This scenario is illustrative of a phased roadmap sequence; it is a constructed example, not a specific documented case.]

### Common Pitfalls in Sequencing a Viable Vision Roadmap

- **Marketing the Decisive Competitive Edge before Phase 3's pilot has verified reliable delivery**, risking early credibility damage that is difficult to recover from even after operational capability catches up.
- **Treating buy-in as a single event at roadmap kickoff rather than a parallel, repeated thread.** Stakeholder groups engaged only in later phases (finance during capacity elevation, customers during market expansion) require their own pass through the resistance layers at the point they are actually affected, not a one-time announcement made at the program's start.
- **Failing to gate market expansion against verified capacity and financial readiness**, allowing demand growth to outpace delivery capability and undermine the DCE's core promise.
- **Omitting the Phase 6 constraint re-identification step**, allowing policies and metrics built for the pre-growth operating model to persist as an unexamined form of inertia once the constraint has genuinely shifted (consistent with the Five Focusing Steps' explicit warning against this).
- **Sequencing all phases as strictly linear when some can safely overlap.** Excessive linearity can slow the roadmap unnecessarily; genuine dependencies (operational stabilization before external promises; pilot validation before broad marketing) should be respected, but phases without a true dependency relationship can often proceed in parallel, as in the overlapping Phase 2/Phase 1 and Phase 4/Phase 5 sequencing shown above.

### Next Steps

- The Concept and Goals of Viable Vision: the strategic framework this roadmap operationalizes
- Building a Growth Strategy Around a Decisive Competitive Edge: Phase 2 methodology in detail
- Prerequisite Tree and Transition Tree: the granular planning tools underlying each roadmap phase
- Financial constraint management during rapid TOC-driven growth: Phase 5 in detail
- The Six Layers of Resistance to Change: structuring the parallel buy-in thread
- Building a culture of ongoing improvement: sustaining the Five Focusing Steps cycle into Phase 6 and beyond