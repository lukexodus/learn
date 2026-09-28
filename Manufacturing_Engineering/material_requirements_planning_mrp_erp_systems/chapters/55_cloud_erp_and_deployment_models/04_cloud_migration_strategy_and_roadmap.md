## Cloud Migration Strategy and Roadmap


### Definition and Scope

Cloud migration strategy is the structured planning discipline for moving an existing ERP/MRP system — or its components — from one deployment model (typically on-premises) to another (public cloud, private cloud, or hybrid), covering assessment of what to migrate, how to migrate it, in what sequence, and how to manage risk during the transition. This is distinct from deployment model selection (covered separately): deployment model selection determines the *target* architecture, while migration strategy determines the *path* from current state to that target.

Migration strategy matters independently of the target because the transition itself carries risk — data loss, extended downtime, cost overruns, and business disruption — that is largely orthogonal to whether the target architecture is well-chosen. A well-selected target deployment model executed via a poorly planned migration can still produce a failed or costly initiative.

### The "6 Rs" Migration Pattern Framework

A widely referenced framework for classifying migration approaches per application/component, originally articulated by AWS and broadly adopted across cloud migration literature:

| Pattern | Description | MRP/ERP Applicability |
| --- | --- | --- |
| **Rehost** ("lift and shift") | Move the application as-is onto cloud infrastructure (e.g., VM images moved to cloud VMs) with minimal code change | Fast, lowest initial engineering cost; defers cloud-native optimization; common first step for legacy on-prem ERP |
| **Replatform** ("lift, tinker, and shift") | Minor optimizations during migration (e.g., moving to a managed database service) without full architectural redesign | Common pattern for custom-built systems moving the database tier to a managed PaaS service (see SaaS, PaaS, and IaaS Fundamentals) while keeping application logic largely unchanged |
| **Repurchase** | Replace the existing system with a SaaS alternative rather than migrating it | Applicable if migration is used as an opportunity to move from custom/legacy ERP to a commercial SaaS ERP instead |
| **Refactor/Re-architect** | Substantially redesign the application to be cloud-native (e.g., decomposing a monolith into services, adopting managed event streaming) | Highest cost and risk, but enables cloud-native benefits (elasticity, managed scaling) more fully; usually justified only where the current architecture has genuine scaling or maintainability limitations |
| **Retire** | Decommission an application/component found to be unused or redundant during the assessment phase | Common outcome of thorough application inventory — legacy reports, unused modules, or shadow systems accumulated over time |
| **Retain** | Keep an application on-premises deliberately (compliance, dependency, or cost reasons), not migrating it in the current phase | Relevant for components with data sovereignty constraints (see On Premise, Private Cloud, Public Cloud, and Hybrid Deployments) |

Most real migrations apply different patterns to different components of the same overall system rather than a single pattern uniformly — e.g., rehosting a legacy reporting module while replatforming the core transactional database.

### Migration Roadmap Phases

```mermaid
flowchart LR
    A[1. Assess &<br/>Discover] --> B[2. Plan &<br/>Design Target]
    B --> C[3. Pilot /<br/>Proof of Concept]
    C --> D[4. Migrate<br/>Wave-by-Wave]
    D --> E[5. Validate &<br/>Cutover]
    E --> F[6. Optimize &<br/>Decommission Legacy]

    A -.feedback.-> B
    C -.lessons learned.-> D
```

**1. Assess and Discover**: Inventory all applications, integrations, data stores, and dependencies of the current system. For an ERP/MRP system, this includes cataloging every downstream integration (reporting tools, EDI connections to suppliers, custom scripts, scheduled jobs) that might not be obvious from the core application alone — undiscovered dependencies are a leading cause of migration schedule overrun.

**2. Plan and Design Target Architecture**: Determine target deployment model (see On Premise, Private Cloud, Public Cloud, and Hybrid Deployments) and service model (see SaaS, PaaS, and IaaS Fundamentals), map each component to a 6 Rs pattern, and define the data migration approach (see below).

**3. Pilot / Proof of Concept**: Migrate a low-risk, representative component or a non-production environment first, to validate the migration tooling, performance characteristics, and process assumptions before committing to the full migration — this is the stage where unforeseen technical issues (network latency to the cloud environment, unexpected data volume, integration compatibility) are meant to surface while the cost of correction is still low.

**4. Migrate Wave-by-Wave**: Execute the migration in planned batches ("waves") rather than a single big-bang cutover, sequenced by risk and dependency — typically starting with lower-risk, less business-critical components and progressing toward the core transactional system as confidence builds.

**5. Validate and Cutover**: Verify data integrity, functional correctness, and performance in the target environment before directing production traffic/users to it; define and rehearse the cutover procedure (including rollback criteria) in advance.

**6. Optimize and Decommission Legacy**: Post-migration, tune the new environment for cost and performance (right-sizing compute, adjusting managed service tiers), and formally decommission the legacy environment once the migration is validated as stable — retaining decommissioned legacy infrastructure indefinitely "just in case" is a common source of ongoing unnecessary cost.

### Migration Approach Selection: Big Bang vs. Phased

| Approach | Description | Risk Profile |
| --- | --- | --- |
| **Big Bang** | Entire system cut over in a single event, typically during a planned downtime window | Higher risk (all-or-nothing), but shorter total transition period and avoids running dual systems |
| **Phased / Wave-based** | System migrated in stages — by module, by business unit, or by data domain | Lower risk per wave, but requires the current and target systems to coexist (and often integrate) during the transition period, adding temporary complexity |
| **Parallel Run** | Old and new systems run simultaneously processing the same transactions for a validation period before full cutover | Highest confidence in correctness before commitment, but highest resource cost (double data entry or dual processing) and longest timeline |

For an MRP/ERP system specifically, phased migration by business unit or by module (e.g., migrate inventory management first, financials last, or vice versa depending on dependency direction) is common, but requires careful design of the temporary integration between the legacy and target systems for shared master data during the transition window — effectively a temporary two-tier-like architecture (see Two Tier ERP Strategy) for the duration of the migration.

### Data Migration Considerations

**Data cleansing before migration**: Migrating "as-is" data quality issues (duplicate vendor records, inconsistent unit-of-measure conventions, orphaned records) into a new system perpetuates the problem and often complicates the new system's validation logic if it enforces stricter data integrity than the legacy system did. Data cleansing is frequently underestimated in migration timelines.

**Historical data strategy**: A decision is required on how much historical transactional data to migrate versus archive separately — migrating years of granular transaction history is not always necessary if reporting/audit requirements can be satisfied by an archived, read-only copy of the legacy data rather than live data in the new system.

**Cutover data synchronization**: For the final cutover, a strategy is needed for the data created in the legacy system between the last full data migration and the actual cutover moment (the "delta") — commonly handled via a final incremental sync during a planned downtime/freeze window, sized to be as short as the business can tolerate.

### Risk Management in Migration Roadmaps

**Rollback planning**: Every migration wave should have a defined rollback criterion and procedure — a predetermined point at which, if validation fails, the team reverts to the legacy system rather than pushing forward under time pressure. Without this defined in advance, rollback decisions tend to be made reactively and under stress, increasing the likelihood of a poor decision.

**Downtime window planning**: MRP/ERP systems often support continuous manufacturing or distribution operations with limited tolerance for extended downtime; migration cutover windows are typically planned around lower-activity periods (weekends, off-peak shifts) and communicated well in advance to operational stakeholders.

**Integration testing across the transition boundary**: Any integration that spans both legacy and target environments during a phased migration (e.g., a supplier EDI feed that must post to whichever system is currently authoritative for purchasing) needs explicit testing, since this is a common source of migration-period defects that don't appear in either system's individual testing.

### Cost Management During Migration

Migration projects commonly incur a temporary cost increase during the transition period — running both legacy and target infrastructure in parallel, plus the migration engineering effort itself — before realizing the target state's cost benefits. Roadmap planning should account for this "cost hump" explicitly rather than assuming cost savings begin immediately at migration start; stakeholder expectations (particularly budget-holders) benefit from this being made explicit early, since an unanticipated interim cost increase is a common source of project friction.

$$\text{Total Migration Cost} = \text{Legacy Run Cost (parallel period)} + \text{Target Run Cost (parallel period)} + \text{Migration Engineering Cost}$$

### Common Anti-Patterns

- **Skipping the discovery/assessment phase**: Underestimating the number of downstream integrations, scheduled jobs, or shadow dependencies on the legacy system, leading to mid-migration surprises that were discoverable in advance with a thorough inventory.
- **Big-bang migration of a system with no tolerance for extended downtime**: Committing to a single-event cutover for a system where the business genuinely cannot absorb the downtime risk if something goes wrong, without a phased or parallel-run alternative considered.
- **No defined rollback criteria**: Proceeding through a migration wave under the assumption that failure is not an option, rather than defining in advance what conditions trigger a rollback and rehearsing that procedure.
- **Treating migration as purely a technical exercise**: Underinvesting in change management and user communication/training for the target system, producing user resistance or workaround behavior post-migration even when the technical migration itself succeeded.
- **No post-migration optimization phase**: Treating "lift and shift" as the finish line rather than the first step, leaving the system running inefficiently (over-provisioned, non-cloud-native cost patterns) indefinitely rather than following through with the optimize phase.

**Related Topics**

- Application Portfolio Assessment and Dependency Mapping Techniques
- Data Cleansing and Master Data Quality Remediation Pre-Migration
- Change Management and User Adoption Strategies for System Cutover
- Cloud Cost Optimization and FinOps Practices Post-Migration
- Disaster Recovery and Rollback Procedure Design for Cutover Events
- Legacy System Decommissioning and Data Archival Strategy