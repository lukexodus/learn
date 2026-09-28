## Backup, Recovery, and Disaster Recovery


### Overview

Backup, recovery, and disaster recovery form the operational safety net protecting the integrated database and single source of truth discussed earlier in this chapter — if ERP centralizes an organization's most critical transactional and master data onto one platform, then the mechanisms for restoring that data after loss or corruption are correspondingly critical. This topic distinguishes backup (the mechanism of preserving data copies), recovery (restoring from those copies after a failure), and disaster recovery (the broader organizational and infrastructure strategy for surviving a major, large-scale outage).

```mermaid
flowchart TD
    A[Backup - preserving copies (svg_diagram)] --> B[Recovery - restoring from copies after failure]
    B --> C[Disaster Recovery - surviving large-scale/regional outage]
    A -.Prerequisite for.-> B
    B -.Component of.-> C
```

### Backup: Concepts and Types

**Definition**: The process of creating and retaining copies of data so that it can be restored in the event of loss, corruption, or accidental deletion.

**Key Backup Types**

- **Full backup**: A complete copy of the entire database at a point in time. Simplest to restore from (one file/set), but most time- and storage-intensive to create.
- **Incremental backup**: Captures only the data that has changed since the *last backup* (whether full or incremental). Fastest and smallest to create, but restoration requires applying the full backup plus every subsequent incremental backup in sequence, increasing restoration complexity and time.
- **Differential backup**: Captures all data changed since the *last full backup* (not since the last differential). A middle ground — larger than incremental but simpler to restore, since only the full backup plus the single most recent differential are needed.
- **Transaction log backup**: Captures the sequence of individual transactions (the write-ahead log discussed in In Memory Databases and Columnar Storage) since the last log backup, enabling point-in-time recovery — restoring the database to its exact state at any specific moment, not just to the time of the last full/incremental backup.

```mermaid
flowchart LR
    Full[Full Backup - Sunday (svg_diagram)] --> Inc1[Incremental - Monday]
    Inc1 --> Inc2[Incremental - Tuesday]
    Inc2 --> Inc3[Incremental - Wednesday]
    Full -.Differential Alternative.-> Diff1[Differential - Mon changes]
    Full -.Differential Alternative.-> Diff2[Differential - Mon+Tue changes]
```

**Key Points**

- **Backup frequency reflects acceptable data loss tolerance**: How often backups are taken directly determines the maximum possible data loss in a recovery scenario — this quantity is formally the Recovery Point Objective (RPO), discussed further below.
- **Transaction log backups and durability**: The transaction log backup mechanism is the same underlying write-ahead logging concept discussed in In Memory Databases and Columnar Storage as the durability mechanism for in-memory databases — the log is both how the database achieves ACID durability moment-to-moment and how granular point-in-time recovery becomes possible after a failure.
- **Backup storage location matters for resilience**: Storing backups only on the same infrastructure as the production system defeats much of the purpose — if the production data center suffers a catastrophic failure, co-located backups may be lost simultaneously. Off-site or geographically separate backup storage is standard practice specifically to protect against this scenario.
- **Backup validation/testing**: [Inference] A backup that has never been test-restored carries meaningful risk of being unusable when actually needed (due to corruption, incompleteness, or format incompatibility discovered only at restore time) — periodic restore testing is a widely recommended practice precisely because the failure mode of an untested backup is often invisible until the moment of genuine crisis.

### Recovery: Restoring From Backup

**Definition**: The process of using backup data to restore a system to a working, consistent state after data loss, corruption, or system failure.

**Key Points**

- **Point-in-time recovery**: Using a full/incremental backup as a baseline plus subsequent transaction log backups, a database can typically be restored not just to the moment of the last backup, but to any specific point in time since then (e.g., "restore to 2:47 PM, just before the erroneous batch job ran") — critical for scenarios where the failure is not physical (disk failure) but logical (a bad batch job, erroneous mass update, or application bug corrupted data at a known point in time).
- **Distinguishing physical vs. logical failure recovery**: Physical failures (disk crash, hardware failure) are typically addressed by restoring the most recent complete backup plus logs; logical failures (a defective MRP calculation change, discussed hypothetically in System Landscapes: Development, Quality, Production, and Sandbox, corrupting planning data after a flawed production deployment) require point-in-time recovery to a moment *before* the erroneous change took effect — directly connecting recovery practice to the rollback planning discussed in that topic.
- **Recovery Time Objective (RTO)**: The target maximum duration for restoring service after a failure — how long the business can tolerate the system being unavailable. A shorter RTO requires more sophisticated (and typically more expensive) recovery infrastructure — e.g., near-instant failover to a warm standby versus a multi-hour restore-from-backup process.
- **Recovery Point Objective (RPO)**: The target maximum acceptable data loss, measured in time — "we can tolerate losing up to 15 minutes of transactions" implies backups (or continuous replication) must occur at least that frequently.

$$\text{RPO defines: } \text{Backup Frequency} \leq \text{RPO tolerance}$$



$$\text{RTO defines: } \text{Recovery Infrastructure Sophistication} \propto \frac{1}{\text{RTO tolerance}}$$

```mermaid
flowchart TD
    Failure[Failure/Corruption Occurs (svg_diagram)] --> Detect[Detection]
    Detect --> Assess[Assess: Physical or Logical Failure?]
    Assess -->|Physical| RestoreLatest[Restore Latest Backup + Logs]
    Assess -->|Logical - e.g. bad deployment| PITR[Point-in-Time Recovery to Pre-Failure Moment]
    RestoreLatest --> Verify[Verify Data Integrity]
    PITR --> Verify
    Verify --> Resume[Resume Operations]
```

### Disaster Recovery (DR): Scope and Strategy

**Definition**: The broader organizational and infrastructure strategy for restoring full business operations after a major, large-scale disruptive event — a data center outage, a regional infrastructure failure, a natural disaster — that exceeds the scope of routine backup/recovery for individual data-loss incidents.

**Key Points**

- **Geographic separation is the defining characteristic**: Unlike routine high availability (discussed in Performance, Scalability, and High Availability, which addresses component-level failure within a data center/region), disaster recovery specifically addresses scenarios where an entire data center or region becomes unavailable — requiring backup infrastructure in a genuinely separate physical location.
- **DR strategy tiers, by cost and recovery speed**:
  - **Backup and restore (cold DR)**: Backups stored off-site/in a separate region; in a disaster, infrastructure must be provisioned from scratch and data restored — lowest cost, but longest RTO (potentially many hours to days).
  - **Pilot light**: A minimal version of the core infrastructure runs continuously in the DR region (e.g., a small database replica), which can be rapidly scaled up to full capacity when needed — faster RTO than cold DR, moderate ongoing cost.
  - **Warm standby**: A scaled-down but fully functional replica of the production environment runs continuously in the DR region, ready to take over with additional scaling — faster RTO still, higher ongoing cost.
  - **Hot standby / active-active**: A full-capacity replica runs continuously and can take over immediately (or is already actively serving some traffic) — fastest possible RTO, highest ongoing cost, and technically closest to the active-active high-availability pattern discussed in Performance, Scalability, and High Availability, but extended to a geographically separate region rather than within a single data center.

```mermaid
flowchart LR
    Cold[Cold DR - Backup and Restore (svg_diagram)] --> Pilot[Pilot Light]
    Pilot --> Warm[Warm Standby]
    Warm --> Hot[Hot Standby / Active-Active]
    Cold -.Lowest cost, longest RTO.-> Cold
    Hot -.Highest cost, shortest RTO.-> Hot
```

- **DR strategy selection reflects business criticality**: [Inference] Organizations typically do not apply a uniform DR tier across all systems — core ERP transactional processing, given its centrality established in Definition, Scope, and Objectives of ERP, often justifies a higher-cost, faster-recovery DR tier than less business-critical peripheral systems, reflecting a cost-benefit calculation specific to each system's actual business impact if unavailable.

### The Testing Imperative

**Key Points**

- **DR plans, like backups, require active testing**: A documented disaster recovery plan that has never been executed in a test scenario carries substantial risk of failing when genuinely needed — DR drills/tabletop exercises and, ideally, periodic full failover tests are standard practice specifically to validate that the documented RTO/RPO targets are actually achievable in practice, not merely theoretical.
- **Testing surfaces gaps invisible in normal operations**: [Inference] Common issues discovered only through DR testing include incomplete documentation (steps assumed to be "obvious" but not written down), configuration drift between primary and DR environments (the DR environment silently falling out of sync with production changes over time), and dependencies on personnel or systems not accounted for in the original plan.

### Comparative Summary

| Concept | Scope | Primary Metric | Typical Trigger |
| --- | --- | --- | --- |
| Backup | Data preservation | Backup frequency (drives RPO) | Scheduled, ongoing |
| Recovery | Restoring from backup after an incident | Recovery Time Objective (RTO) | Specific data loss/corruption event |
| High Availability | Component-level failure tolerance within a region | Uptime percentage | Individual server/instance failure |
| Disaster Recovery | Large-scale/regional outage | RTO and RPO at organizational scale | Data center/regional catastrophic event |

### Example

An ERP system experiences a logical data corruption incident: a flawed batch job (deployed without adequate testing, illustrating the risk the change governance discipline in System Landscapes: Development, Quality, Production, and Sandbox is meant to prevent) incorrectly updates inventory records for several thousand items at 3:15 AM. Using transaction log backups, the database administration team performs point-in-time recovery, restoring the database to its state at 3:14 AM — just before the erroneous job ran — then carefully replaying only the legitimate transactions that occurred after that point (customer orders, other unrelated updates) to avoid losing valid business activity. Separately, the organization's broader disaster recovery plan — a warm standby in a geographically separate cloud region — is tested twice yearly via full failover drills, confirming that if the primary region became entirely unavailable, operations could resume in the DR region within the organization's target four-hour RTO.

**Conclusion**

Backup provides the raw material, recovery is the tactical process of restoring from that material after a specific incident, and disaster recovery is the strategic, organization-wide plan for surviving a catastrophic, large-scale outage — three related but distinct disciplines, each requiring deliberate design (RTO/RPO targets appropriate to business criticality) and, critically, active testing, since an unvalidated backup or an untested DR plan provides false confidence rather than genuine protection for the centralized, business-critical data ERP systems are built to manage.

**Related Topics**

- Point-in-Time Recovery Techniques and Transaction Log Management
- RTO/RPO Definition Methodology by Business Process Criticality
- Disaster Recovery Drill Design and Tabletop Exercise Planning
- Cloud-Native Backup Services and Cross-Region Replication
- Configuration Drift Detection Between Primary and DR Environments