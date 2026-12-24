## Go Live Strategies: Big Bang, Phased, Parallel, and Pilot


### Overview

Go-live strategy selection determines how an organization transitions from legacy systems/processes to the new ERP/MRP system in production. The choice affects risk exposure, resource demand, business continuity, and the duration during which two systems or processes may need to coexist. There is no universally superior strategy — the decision depends on organizational risk tolerance, business complexity, site count, and system interdependencies.

### Big Bang Go-Live

#### Definition

All modules, sites, or business units transition to the new system simultaneously on a single cutover date, with the legacy system decommissioned (or placed in read-only archive status) immediately after.

**Key Points**

- Single, fixed cutover date across the entire organizational scope
- Legacy system typically retired shortly after go-live, eliminating dual-maintenance burden
- Requires the most intensive pre-cutover data migration validation, since there is no fallback production system running in parallel
- Highest risk concentration: a critical defect affects the entire business simultaneously
- Shortest overall project timeline to full adoption, since there is no extended phased rollout period

#### When Appropriate

- Single-site or tightly integrated multi-site operations where partial cutover would create data synchronization conflicts (e.g., a single shared item master and MRP run across plants)
- Organizations with strong change management maturity and thorough testing cycles
- Situations where maintaining interfaces between old and new systems is technically prohibitive or prohibitively costly

#### Risk Mitigation Practices

- Extended hypercare staffing immediately post-cutover (see hypercare support model)
- Rehearsed cutover run-through (mock cutover) executed at least once, ideally twice, before the production event
- Predefined rollback criteria and decision authority, even though rollback is rarely exercised in practice due to data migration complexity

### Phased Go-Live

#### Definition

The organization transitions in planned stages, segmented by module, business process, site/plant, or product line, with each phase going live on its own schedule while other phases remain on legacy systems or await their turn.

**Key Points**

- Common segmentation approaches: by site (Plant A, then Plant B), by module (Inventory/Procurement first, MRP/Planning second, Finance third), or by business unit
- Reduces risk exposure per event, since only the current phase's scope is affected by defects
- Extends total project timeline and requires maintaining interim interfaces between systems still on legacy and those already migrated
- Learnings from early phases inform and improve execution of later phases (a key advantage over big bang)
- Increases overall project cost and duration due to interim integration complexity and repeated cutover events

#### MRP-Specific Phasing Consideration

**Key Points**

- MRP calculations depend on complete, accurate data across the full bill of materials and supply network; phasing MRP by product line while sharing components across product lines can create data integrity conflicts if the same item master or supplier is planned in two systems simultaneously
- A common pattern is phasing by plant *only* when each plant's MRP run is materially independent (distinct item masters, minimal shared component sourcing); shared-component manufacturing environments more often favor big bang or module-sequenced phasing (e.g., inventory/procurement stabilized before planning/MRP goes live)

#### When Appropriate

- Multi-site organizations with materially independent operations
- Organizations with lower risk tolerance for enterprise-wide disruption
- Situations where a pilot phase (see below) has validated the design and leadership wants to extend the rollout in a controlled, staged manner

### Parallel Go-Live

#### Definition

Legacy and new systems operate concurrently for a defined period, with transactions processed in both systems and outputs compared for consistency before the legacy system is retired.

**Key Points**

- Provides the strongest safety net: if the new system produces incorrect output, the legacy system remains available as the system of record
- Imposes significant duplicate data entry burden on end users, since every transaction must be entered in both systems during the parallel period
- Reconciliation effort (comparing MRP outputs, inventory balances, planned orders between systems) is labor-intensive and requires dedicated reconciliation resources
- Rarely sustainable for more than a short, tightly bounded period (commonly one to a few planning cycles) due to the compounding effort and user fatigue from double entry
- Most practical for a narrow, high-risk transaction subset (e.g., running MRP in both systems for one planning cycle and comparing planned order output) rather than full end-to-end dual operation

#### When Appropriate

- High-risk, high-consequence processes where output errors would have severe financial or regulatory impact
- Regulated industries requiring demonstrated equivalence or validation evidence before legacy system retirement
- Situations where confidence in data migration accuracy is not yet fully established

### Pilot Go-Live

#### Definition

A limited-scope subset of the organization — a single site, product line, or department — adopts the new system first, serving as a live proof-of-concept and learning vehicle before broader rollout decisions are finalized.

**Key Points**

- Distinguished from phased go-live by intent: a pilot is explicitly a validation exercise with a go/no-go decision point before further rollout, whereas phased go-live assumes the rollout will proceed and is purely sequencing the *known* rollout plan
- Provides real production evidence (not just test environment results) to validate configuration, data migration approach, training effectiveness, and support model before committing to the full plan
- Requires selecting a pilot site/scope that is representative enough of the broader organization to yield generalizable learnings, but contained enough to limit business risk if issues arise
- Pilot outcomes often trigger design or process adjustments before subsequent phases, making the pilot timeline and subsequent phase timelines interdependent rather than fixed in advance

#### When Appropriate

- Novel or highly customized system configurations where confidence in design is not yet fully established
- Organizations with a representative "typical" site or business unit that can stand in for the broader population
- Situations where organizational or leadership buy-in benefits from demonstrated success before committing full-scale resources

### Comparative Summary

| Strategy | Risk Concentration | Timeline | Dual-System Burden | Rollback Feasibility |
| --- | --- | --- | --- | --- |
| Big Bang | High (single event) | Shortest | None (post-cutover) | Difficult |
| Phased | Moderate (per phase) | Longest | Moderate (interim interfaces) | Phase-specific |
| Parallel | Low | Extended by parallel period | Highest (double entry) | High (legacy remains live) |
| Pilot | Low (contained scope) | Extended (validation + rollout) | Low to moderate | High (contained scope) |

### Decision Framework

```mermaid
flowchart TD
    A[Assess Organizational Scope] --> B{Single Site or<br/>Tightly Integrated?}
    B -->|Yes| C{High Confidence in<br/>Data Migration & Design?}
    C -->|Yes| D[Big Bang]
    C -->|No| E[Pilot, then Big Bang]
    B -->|No, Multi-Site/Independent| F{Sites Materially<br/>Independent?}
    F -->|Yes| G[Phased by Site]
    F -->|No, Shared Data/Suppliers| H[Phased by Module<br/>or Big Bang]
    G --> I{High-Risk Process<br/>Requiring Safety Net?}
    H --> I
    I -->|Yes| J[Add Parallel Run<br/>for Critical Transactions]
    I -->|No| K[Proceed with Selected Strategy]
```

**Example**

A multi-plant discrete manufacturer with shared component suppliers across plants selects a pilot-then-phased approach: Plant B (a mid-sized, representative facility) goes live first as a pilot with a defined 60-day go/no-go evaluation against adoption metrics (see [[Adoption Metrics and Sustainment]]) and MRP output accuracy. Learnings from the pilot — notably, a lead-time data quality issue affecting exception message volume — are corrected before Plant A and Plant C go live eight weeks later in a phased rollout, avoiding the same defect at higher scale.

**Conclusion**

Go-live strategy selection is a risk-management decision as much as a project-scheduling one. Big bang minimizes duration but concentrates risk; phased and pilot approaches trade timeline length for risk containment and iterative learning; parallel operation provides the strongest safety net at the highest operational cost. Most real-world MRP/ERP rollouts combine elements (e.g., pilot followed by phased rollout, or big bang with a narrow parallel run for financial reconciliation) rather than applying a single strategy in pure form.

**Related Topics**

- Cutover Planning and Mock Cutover Rehearsals
- Data Migration Validation and Reconciliation Procedures
- Hypercare Support Model and Escalation Tiering
- Rollback Criteria and Contingency Planning
- Go/No-Go Decision Governance and Criteria Definition