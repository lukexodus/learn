## Managing Shared Backlogs Across Disciplines

### Overview

A shared backlog spanning mechanical, electrical, firmware, and software disciplines is the practical instrument through which whole-product prioritization — LeSS's whole-product-focus principle and SAFe's Program Backlog — is actually operated day to day. This item addresses the concrete mechanics of structuring, prioritizing, and sequencing a backlog whose items carry structurally different cost, risk, and lead-time profiles depending on which discipline they belong to.

```mermaid
flowchart TD
    A[Shared Product Backlog] --> B[Mechanical Items]
    A --> C[Electrical Items]
    A --> D[Firmware Items]
    A --> E[Software Items]
    B -.interface dependency.-> D
    C -.interface dependency.-> D
    D -.interface dependency.-> E
```

### Why a Single Shared Backlog, Not Per-Discipline Backlogs

**Key Points**

- LeSS's whole-product-focus principle argues for one Product Backlog regardless of team count, because customers want the product, not a part of it — this reasoning applies with particular force across disciplines, since a robotic system's customer-facing value is realized only when mechanical, firmware, and software work integrate, not when any one discipline's backlog is individually well-managed.
- Separate per-discipline backlogs reintroduce the local-optimization risk discussed under Lean's "see the whole" and LeSS's systems-thinking principles: a firmware backlog can be perfectly prioritized by firmware-local value while the true system bottleneck sits in an under-prioritized mechanical item blocking it.
- A single shared backlog does not require all disciplines to work from identical tickets — it requires that prioritization decisions be made once, at the whole-product level, with discipline-specific items ranked against each other by contribution to the same shared goals, rather than each discipline independently deciding its own priority order.

### The Core Complication: Comparing Effort Across Incomparable Units

Software estimation techniques (story points, relative sizing) assume tasks are roughly comparable in the *kind* of effort and risk involved. A shared backlog spanning disciplines must rank items whose effort, risk, and lead-time profiles are not directly comparable — a two-day firmware task and a three-week mechanical fabrication task cannot be meaningfully weighed against each other using the same estimation unit.

**Key Points**

- Attempting to force all disciplines into one estimation unit (e.g., story points for both a firmware bugfix and a mechanical redesign) tends to produce numbers that are locally consistent within a discipline but not meaningfully comparable across disciplines — the estimation exercise looks rigorous while actually obscuring the real difference in cost structure discussed under the fundamental challenges of agile in physical product development.
- A more robust approach separates **prioritization** (which is driven by business/customer value and cross-discipline dependency criticality, and *is* comparable across disciplines) from **estimation** (which remains discipline-specific, using whatever unit — story points for software, days/fabrication-runs for mechanical — is natural to that discipline's actual cost structure).
- [Inference: this separation is not a standard, named technique from any single framework covered so far, but follows directly from applying LeSS's customer-centric principle — value is identified from the customer's perspective, which is discipline-agnostic — while respecting the discipline-specific cost realities established under the applicability of XP practices to hardware.]

### Structuring Backlog Items Around Interface Contracts

The interface-contract coordination mechanism introduced under coordinating multiple agile teams becomes a concrete backlog-management technique here: cross-discipline dependencies are represented as explicit backlog items in their own right (defining/finalizing an interface contract), sequenced ahead of the implementation items on either side of that contract.

```mermaid
flowchart LR
    A[Backlog Item:<br/>Define sensor mount<br/>interface contract] --> B[Backlog Item:<br/>Mechanical: fabricate mount]
    A --> C[Backlog Item:<br/>Firmware: sensor driver<br/>against contract]
    B -.physical availability.-> D[Backlog Item:<br/>HIL validation]
    C -.software-speed.-> D
```

**Key Points**

- Treating interface-contract definition as its own prioritized, sequenced backlog item — rather than an implicit assumption baked into downstream tickets — makes the dependency visible in backlog ordering itself, directly extending the Program Board's dependency-visualization function (discussed under program-level planning) down to the item level.
- This backlog structure allows firmware/software items depending on a contract to be correctly sequenced *after* the contract-definition item but *before* the mechanical fabrication item completes, since — per the decoupling mechanisms discussed previously — software implementation against a finalized contract can proceed in parallel with, not strictly after, physical fabrication.
- A backlog item representing "finalize interface contract" should itself carry an owner and a due-by expectation relative to downstream items' planned start, functioning as the backlog-level analog of the Program Board's dependency lines from PI Planning.

### Prioritization Criteria for a Cross-Discipline Backlog

**Key Points**

- **Customer/business value**: consistent with LeSS's customer-centric principle, applied uniformly regardless of discipline — a mechanical item and a software item both compete for priority based on their contribution to delivered customer value, not on which discipline they belong to.
- **Dependency criticality**: an item that blocks multiple downstream items across disciplines (e.g., an interface contract finalization) generally warrants higher priority than its own standalone value would suggest, because delaying it has a multiplying effect on the whole pipeline's flow — directly reflected in cumulative flow diagram terms as preventing a bottleneck band from forming.
- **Lead-time asymmetry**: because physical items often have longer, less compressible lead times than software items, a common sequencing heuristic is to prioritize physical items whose lead time is a known constraint *earlier* in the backlog relative to their standalone value ranking, so that the slower-cadence discipline's output becomes available roughly when faster-cadence disciplines are ready to consume it — this is a direct backlog-level application of the decoupling mechanisms' goal of not letting hardware cadence gate software cadence unnecessarily.
- [Inference: formalizing "lead-time asymmetry" as an explicit prioritization criterion, distinct from raw business value, is a practical adaptation for hardware-inclusive backlogs rather than a standard technique documented in SAFe or LeSS's own stock materials, both of which were designed primarily around software-speed-comparable work items.]

### Backlog Refinement Across Disciplines

Backlog refinement (breaking down and clarifying upcoming items before they're ready to be pulled into active work) requires cross-discipline participation specifically at interface-contract items, even though most refinement can otherwise proceed within each discipline independently.

**Key Points**

- Refinement sessions for interface-contract items benefit from the same cross-discipline pairing pattern discussed under XP practices' transfer to hardware contexts (a firmware engineer and a mechanical engineer reviewing a connector specification together), since these items are where misunderstanding between disciplines is most costly to leave undiscovered until implementation begins.
- Discipline-internal items (a mechanical part's fabrication tolerances, a firmware module's internal logic) can be refined within that discipline's own team without requiring cross-discipline attendance at every refinement session — over-including all disciplines in all refinement activity reintroduces coordination overhead disproportionate to the actual dependency, which Lean's "more with less" and "eliminate waste" principles both caution against.

### Tracking Backlog Health Across Disciplines

**Key Points**

- A cross-discipline backlog benefits from tracking the same flow metrics discussed under Kanban flow metrics — cycle time and throughput — segmented by discipline, in addition to whole-backlog aggregate numbers, for the same reason a whole-pipeline cumulative flow diagram should be segmented: a healthy aggregate can mask one discipline's items systematically aging or stalling.
- A backlog item's "Ready" state (refined enough to be pulled into active work) should explicitly require that any interface contract it depends on has reached its own "finalized" state — this is the backlog-level analog of the pull-based readiness gate discussed under Scrumban's replenishment trigger, adapted to require cross-discipline contract stability as a precondition rather than only within-discipline refinement completeness.
- Aging backlog items specifically at discipline boundaries (an interface-contract item sitting unrefined or unprioritized for an extended period) are a leading indicator of the cross-discipline coordination breakdown discussed under the fundamental challenges of agile in physical product development, and warrant the same aging-WIP-chart-style attention given to in-progress items, applied here to not-yet-started backlog items whose delay has a compounding downstream effect.

### Common Failure Modes

**Key Points**

- **Forcing uniform estimation units across disciplines** produces numbers that look comparable but aren't, masking rather than surfacing the real cost-structure differences established under the fundamental challenges of agile in physical development.
- **Treating interface-contract items as implicit rather than explicit backlog entries** reintroduces the cross-discipline handoff and rework waste discussed under Lean waste elimination, since an unrepresented dependency cannot be prioritized, sequenced, or tracked for aging.
- **Applying identical refinement cadence and attendance requirements uniformly** regardless of whether an item is discipline-internal or cross-discipline adds coordination overhead where it isn't needed, while potentially under-resourcing refinement precisely where it matters most (at contract boundaries).
- **Sequencing purely by business value without accounting for lead-time asymmetry** risks a physical item's long lead time only becoming visible as a blocker once downstream software work is already staffed and waiting, rather than being anticipated and sequenced around from the start.

**Next Steps**

- Cross-discipline refinement session design and interface-contract review practices
- Segmented flow metrics dashboards by discipline for whole-pipeline visibility
- Lead-time-aware backlog sequencing heuristics for physical/software mixed programs
- Pull-based readiness gates requiring interface-contract finalization as a precondition
- Applying these backlog practices within a specific chosen scaling framework (SAFe Program Backlog vs. LeSS single Product Backlog)