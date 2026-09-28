## Repair vs Replace Analysis

### Overview

Repair vs. replace analysis is a decision-making framework applied when an asset experiences a failure, degradation, or a significant maintenance event, and the organization must decide whether to repair the existing asset or replace it entirely. It differs from optimal replacement timing in framing: replacement timing analysis asks *when*, in the absence of a triggering event, an asset should be proactively replaced, while repair vs. replace analysis is typically triggered reactively by a specific failure or maintenance need and asks whether *this particular repair* is worth performing, given the asset's remaining economic and technological life.

### The Core Decision Rule

At its simplest, repair vs. replace analysis compares the cost of repair against the cost of replacement, adjusted for the remaining useful life each option provides:

$$\text{Repair if: } \frac{C_{repair}}{L_{repair}} < \frac{C_{replace} - S_{old}}{L_{replace}}$$

Where $C_{repair}$ is the cost of the repair, $L_{repair}$ is the remaining useful life after repair, $C_{replace}$ is the cost of a replacement asset, $S_{old}$ is the salvage value recovered from disposing of the old asset, and $L_{replace}$ is the useful life of the new asset. This normalizes both options to a cost-per-year-of-remaining-life basis, since a repair and a replacement rarely offer the same remaining service life, making raw cost comparison (repair cost vs. replacement cost) potentially misleading on its own.

**Key Points**

- A repair that costs less than replacement in absolute terms can still be the worse economic choice if it only extends useful life by a small amount relative to a full replacement's much longer service life.
- Conversely, a repair that costs a large fraction of replacement cost can still be justified if it restores most of the asset's original remaining life, particularly when disposal and re-implementation costs (data migration, retraining, integration rework) are high for the replacement option.
- This decision rule is a refinement of the same present-value logic underlying optimal replacement timing, applied at the moment of a specific failure event rather than as an ongoing proactive schedule.

```mermaid
flowchart TD
    A["Failure or Major Maintenance Event Occurs (svg_diagram)"] --> B{Estimate Repair Cost and Remaining Life}
    B --> C{Estimate Replacement Cost and New Asset Life}
    C --> D[Compute Cost per Year of Remaining Life for Each Option]
    D --> E{Repair Cost/Year < Replace Cost/Year?}
    E -->|Yes| F[Repair]
    E -->|No| G[Replace]
```

### Common Rules of Thumb

Several simplified heuristics are widely used in maintenance and facilities management as a first-pass screen before a full cost-per-year analysis:

- **50% rule**: if repair cost exceeds roughly 50% of replacement cost, replacement is generally favored, on the reasoning that a repair at that cost level rarely restores a proportionate share of remaining useful life [Unverified — this specific threshold is a widely used industry convention rather than a derived economic constant, and should be validated against the asset's actual repair-cost-to-life-extension ratio rather than applied mechanically].
- **Repeated-failure rule**: if an asset has required repair for the same or a related failure mode multiple times within a short period, this is often treated as a signal that the underlying component or system is approaching the end of its economically repairable life, even if each individual repair cost is modest.
- **Age-adjusted threshold**: some organizations lower the repair-cost threshold as an asset ages, reflecting the expectation that an older asset has less remaining life to justify a given repair expenditure.

**Key Points**

- Rules of thumb are useful for triage (deciding which cases warrant a full analysis) but should not substitute for the cost-per-year-of-remaining-life calculation in high-value or ambiguous cases, since they do not account for asset-specific remaining life or salvage value.

### Non-Cost Factors in Repair vs. Replace Decisions

Beyond direct cost comparison, several factors commonly enter repair vs. replace analysis:

- **Downtime cost during repair vs. replacement**: repair timelines and replacement/migration timelines often differ substantially, and the cost of downtime (lost productivity, service disruption) during each option should be included as an explicit cost element rather than ignored.
- **Availability of replacement parts**: for aging systems, the parts required for repair may be increasingly scarce or costly to source (common in legacy hardware and some software dependency contexts), which can shift the calculation toward replacement even when the direct repair labor cost is low.
- **Technological life considerations**: consistent with the technological life concept, a repair that restores physical function does not address technological obsolescence — repairing a system running on a soon-to-be-unsupported platform may only defer, rather than avoid, an eventual forced replacement.
- **Risk of recurrence**: a repair that addresses symptoms but not an underlying root cause carries a higher probability of near-term recurrence, which should be reflected as a higher effective annualized cost (adjusted remaining life is shorter than the repair's nominal specification suggests) or explicitly modeled as a probability-weighted cost.
- **Data and configuration continuity**: for software and IT systems specifically, repair typically preserves existing data, configuration, and integrations without additional migration cost, while replacement usually requires migration effort — a cost element that is easy to underestimate if not itemized separately.

### Example: LGU Document Management System

Consider a scenario where the document management system (DMS) server experiences a major storage subsystem failure three years into a planned five-year service life.

- **Repair option**: replace the failed storage component at a moderate cost, restoring the server to full function with an estimated remaining life of 2 years (matching the original plan) or potentially extending it slightly with upgraded components.
- **Replace option**: migrate to new server infrastructure (or cloud hosting) at a substantially higher cost, but with a full new useful life (e.g., 5 years) and improved capacity/performance.
- **Cost-per-year comparison**: the repair's cost-per-year-of-remaining-life is calculated using the moderate repair cost divided by 2 years; the replacement's cost-per-year is calculated using the higher replacement cost (minus any salvage value recovered from decommissioning the old server) divided by 5 years.
- **Non-cost factors**: the analysis should also account for the downtime cost of a full migration (likely longer than a component repair), the value of preserved data/configuration continuity under the repair option, and whether the underlying operating system or database platform is approaching vendor end-of-support (a technological life consideration that could favor replacement even if the pure cost-per-year comparison slightly favors repair).
- **Outcome logic**: if the cost-per-year figures are close, the qualitative factors — particularly technological life and migration downtime — often become the deciding factor rather than the raw cost comparison alone.

### Interaction with Broader Life Cycle Cost Model

**Key Points**

- Repair vs. replace decisions should be evaluated against the same discount rate and cost category taxonomy used in the asset's overall life cycle cost model, so that the decision is consistent with the broader TCO framework rather than treated as an isolated calculation.
- A pattern of recurring "repair" decisions across an asset's life, each individually justified, can cumulatively exceed what a single earlier replacement would have cost — this is a known failure mode sometimes described as the "repair trap," where the incremental logic of each individual decision is locally rational but produces a globally suboptimal outcome across the full life cycle. [Inference: this pattern is well documented qualitatively in maintenance management literature, though the specific magnitude of the effect is asset- and context-dependent.]
- Tracking cumulative repair spending against the original replacement cost estimate over time helps detect the repair trap before it becomes severe, by making the accumulating total directly comparable to the deferred replacement cost.

### Practical Guidance

1. At each significant failure or maintenance event, compute cost-per-year-of-remaining-life for both repair and replacement rather than comparing raw costs alone.
2. Use rules of thumb (such as the 50% threshold) only as a triage filter to flag cases warranting full analysis, not as a final decision rule.
3. Explicitly itemize downtime cost, data/configuration migration cost, and parts availability risk as separate line items rather than folding them into a single "repair cost" or "replacement cost" figure.
4. Track cumulative repair spending against the original replacement cost baseline over the asset's life to detect the repair trap pattern early.
5. Treat technological life constraints (vendor support timelines, platform obsolescence) as an override on the pure cost calculation when a repair would only defer, rather than resolve, an approaching forced replacement.

**Next Steps**

- Optimal Replacement Timing
- Economic Life vs. Physical Life vs. Technological Life
- Downtime Cost Estimation Methods
- Salvage and Residual Value Estimation
- Maintenance Cost Trend Analysis and the Repair Trap
- Vendor End-of-Life Risk Management in IT Asset Planning