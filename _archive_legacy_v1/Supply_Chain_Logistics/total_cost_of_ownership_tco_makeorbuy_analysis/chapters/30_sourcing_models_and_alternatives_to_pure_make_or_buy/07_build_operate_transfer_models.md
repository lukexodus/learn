## Build Operate Transfer Models


### Overview

Build-Operate-Transfer (BOT) is a phased sourcing and infrastructure development model in which an external party designs and constructs an asset or operational capability, operates it for a defined period, and then transfers ownership and operational control to the commissioning organization. BOT is distinct from the sourcing models addressed elsewhere in this chapter in that it is inherently **time-phased and transitional by design**, rather than a stable long-term steady state — the model has a built-in endpoint at which the sourcing relationship structurally converts from buy/outsource to make/insource.

### Definition and Core Structure

**Key Points**

- **Build**: an external party (contractor, developer, or specialized operating partner) designs, finances (fully or partially), and constructs the physical asset or capability — a facility, IT system, infrastructure asset, or operational function.
- **Operate**: the same external party runs the asset/capability for a contractually defined period, typically assuming operational risk, staffing, and performance-standard accountability during this phase.
- **Transfer**: at the end of the operate period, ownership and/or operational control transfers to the commissioning organization, which then assumes make/insource status going forward.
- The model is most associated with large infrastructure projects (power plants, toll roads, water treatment facilities, telecommunications networks) but is applied in corporate sourcing contexts to capital-intensive operational capabilities such as data centers, manufacturing facilities, and specialized shared-service centers.

### BOT Family of Variants

| Variant | Distinguishing Feature |
| --- | --- |
| BOT (Build-Operate-Transfer) | Standard model; ownership transfers to commissioning organization at end of operate period |
| BOO (Build-Own-Operate) | No transfer occurs; external party retains permanent ownership — effectively a full outsourcing/full buy arrangement disguised in BOT terminology |
| BOOT (Build-Own-Operate-Transfer) | External party owns the asset during build/operate phases, then transfers ownership at the defined endpoint |
| BLT (Build-Lease-Transfer) | Commissioning organization leases the asset from the builder during the operate-equivalent period, then takes ownership at transfer |
| DBOT (Design-Build-Operate-Transfer) | Explicitly separates and formalizes the design phase as distinct from construction, often used when design complexity is a major project risk factor |

**[Inference]** BOO is often included in "BOT family" discussions primarily for terminological completeness; because it lacks a transfer phase, it functions economically as full outsourcing rather than a phased make-or-buy transition, and should generally be excluded when comparing genuine BOT alternatives.

### Illustrative Phased Structure

```mermaid
flowchart TD
    A[Capability or asset need identified] --> B[Build phase: external party designs and constructs]
    B --> C[Commissioning and performance validation]
    C --> D[Operate phase: external party runs asset under contracted performance standards]
    D --> E{Operate period milestones met?}
    E -->|Performance below contracted standard| F[Remediation clause invoked or contract renegotiated]
    E -->|Performance meets standard, transfer date reached| G[Transfer phase: knowledge transfer and ownership handover]
    F --> D
    G --> H[Commissioning organization assumes full internal operation]
    H --> I[Post-transfer performance review against original TCO justification]
```

### Rationale for Using BOT Models

- **Capital deferral**: the commissioning organization avoids large upfront capital expenditure during the build phase, since the external party typically finances construction, converting a capital-intensive make decision into a phased operating-expense structure during the initial period.
- **Risk transfer during ramp-up**: construction risk, commissioning risk, and early-operation performance risk are borne by the party with the specialized expertise to manage them, before the commissioning organization takes on full operational responsibility.
- **Capability building during operate phase**: the operate period functions as a structured knowledge-transfer window, allowing the commissioning organization's future internal staff to be trained, embedded, or shadow the external operator before assuming full control — directly reducing the institutional-knowledge-loss risk that typically complicates backsourcing (see **Insourcing and Backsourcing**).
- **Regulatory or public-private structuring requirements**: in infrastructure and public-sector contexts, BOT structures are frequently used to satisfy specific regulatory, financing, or public-private-partnership (PPP) requirements not directly relevant to purely private corporate sourcing decisions but historically central to the model's origin and prevalence.

### TCO Considerations Specific to BOT

**Key Points**

- **Phased cost profile**: unlike a standard outsourcing TCO comparison (steady-state cost per period), a BOT TCO model must separately quantify build-phase cost (often embedded in operate-phase pricing rather than billed directly), operate-phase fees, and transfer-phase transition cost, since each phase carries a distinct cost driver and risk profile.
- **Transfer-readiness cost**: the commissioning organization must budget for absorbing operational responsibility at transfer — staffing, systems integration, and management structure — which is structurally similar to the transition cost categories described in **Insourcing and Backsourcing**, but is contractually anticipated and scheduled from the outset rather than triggered reactively.
- **Performance standard enforcement during operate phase**: because the external operator's incentives may not be fully aligned with the commissioning organization's long-term interests (e.g., under-investing in maintenance near the end of the operate period, since they will not bear the consequences post-transfer), contracts typically include specific asset-condition and performance benchmarks that must be met at transfer, often verified through independent technical audit.
- **Financing cost allocation**: whether the external party's build-phase financing cost is embedded in operate-phase fees or billed as a separate capital recovery charge materially affects the apparent unit economics during each phase and must be normalized when comparing BOT total cost against a pure make or pure buy alternative.

**[Unverified]** The degree to which operate-phase pricing embeds amortized build-phase financing cost varies significantly by contract structure and is not standardized; TCO comparisons should decompose pricing into its underlying cost components rather than treating quoted operate-phase fees as directly comparable to a steady-state outsourcing price.

### Contractual and Governance Considerations

| Term Category | Consideration |
| --- | --- |
| Performance standards (operate phase) | Explicit, measurable benchmarks (uptime, output quality, throughput) tied to contractual remedies for shortfall |
| Asset condition at transfer | Independent technical audit requirement, minimum maintenance/capital-reinvestment standards during operate phase |
| Transfer timeline and process | Defined knowledge-transfer schedule, staff transition terms (if applicable), documentation handover requirements |
| Dispute resolution | Escalation mechanisms for disagreements during build or operate phases, particularly regarding whether transfer conditions have been met |
| Early transfer or extension options | Provisions allowing either party to trigger early transfer or extend the operate period under defined conditions |

### Risk Allocation Comparison

| Risk Type | Build Phase | Operate Phase | Post-Transfer |
| --- | --- | --- | --- |
| Construction/commissioning risk | Borne by external party | N/A | N/A |
| Operational performance risk | N/A | Borne by external party, per contract standards | Borne by commissioning organization |
| Demand/market risk | Often borne by commissioning organization (contracted volume commitments) | Often shared, depending on contract structure | Fully borne by commissioning organization |
| Asset condition/maintenance risk | N/A | Managed by external party but must meet transfer-condition standards | Fully assumed by commissioning organization |

### Example

**Example**

A company requiring a new specialized manufacturing facility in a region where it lacks construction and early-operations expertise contracts with a BOT partner to design and build the facility, then operate it for an initial five-year period. During the operate phase, the commissioning organization embeds a small team of its own engineers to shadow the operator's management and gradually assume specific operational responsibilities under a phased handover schedule defined in the contract. At transfer, an independent technical audit confirms the facility meets the contracted asset-condition standards before ownership and full operational control pass to the commissioning organization — at which point the arrangement structurally converts from an external buy/outsource relationship to a fully internal make decision, informed by the institutional knowledge the embedded team accumulated during the operate phase.

### Related Topics

- Public-private partnership (PPP) financing structures
- Capital deferral and off-balance-sheet financing considerations in sourcing decisions
- Knowledge transfer scheduling and embedded-staff transition models
- Asset condition audit standards for transfer-phase verification
- Comparative TCO modeling across phased versus steady-state sourcing arrangements