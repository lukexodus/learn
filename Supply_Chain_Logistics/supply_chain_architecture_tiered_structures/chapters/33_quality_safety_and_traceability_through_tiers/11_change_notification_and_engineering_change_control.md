## Change Notification and Engineering Change Control


### Overview

Engineering Change Control (ECC) is the governed process by which modifications to a product's design, materials, manufacturing process, or specifications are proposed, evaluated, approved, and propagated through a multi-tier supply chain without disrupting quality, supply continuity, or regulatory compliance. Change Notification is the communication mechanism inside that process — the formal instrument (a document or portal submission) that tells affected parties a change is planned or has occurred. In a tiered supply chain, the central risk this system manages is **change opacity**: a component-level change made at Tier 3 can silently propagate through Tier 2 and Tier 1 assemblies and surface as an unexplained failure at the OEM, long after the change was implemented, if no formal notification chain exists.

### Why Tiering Makes This Hard

A single engineering change at a lower tier can have effects that are invisible to the tier that requested it. A Tier 2 supplier changing a resin supplier for a plastic housing (a Class 2 or "form/fit/function-neutral" change from its own perspective) may alter outgassing characteristics that only matter once the part is inside a sealed Tier 1 assembly used in an automotive engine bay. The change looks harmless in isolation and only becomes risky in the context the originating tier cannot see. This is why formal ECC systems require notification to flow **upward** through tiers before implementation, not just be filed for audit after the fact.

### Core Components of the Process

**Engineering Change Request (ECR)**

The originating document proposing a change: what is changing, why, and the initiating party. An ECR is a proposal, not an authorization — it triggers evaluation, not implementation.

**Change Classification**

Changes are typically bucketed by risk/impact severity, since the approval rigor should scale with consequence:

| Class | Typical Definition | Example | Approval Path |
| --- | --- | --- | --- |
| Class 1 (Major) | Affects form, fit, function, or regulatory compliance | Material substitution changing mechanical properties | Full customer approval + requalification (e.g., PPAP resubmission) |
| Class 2 (Minor) | No form/fit/function impact, but process or documentation changes | Supplier internal process parameter tuning within existing spec | Notification with option to object within a defined window |
| Class 3 (Administrative) | Documentation-only, no physical change | Drawing revision correcting a typo | Record-keeping only, no customer action required |

[Inference] The specific class boundaries and names above vary by industry standard and by individual customer quality manual; IATF 16949 and AS9100 both mandate a change control process but leave classification thresholds to the organization's documented procedure, so the table represents a common convention rather than a universal fixed standard.

**Engineering Change Notice / Notification (ECN)**

The formal communication issued once a change is classified and (for major changes) approved. The ECN specifies the effective date or lot/serial cutover point, the affected part numbers, and the nature of the change. This is the document that must be pushed to every downstream tier that consumes the affected part.

**Engineering Change Order (ECO)**

The authorization to implement, often distinct from the ECN because approval and implementation timing can differ — a change may be approved (ECO issued) but held for notification lead time before the ECN triggers cutover.

### The Approval and Propagation Workflow

```mermaid
flowchart TD
    A["Engineering Change Request (ECR) originated"] --> B["Impact Assessment"]
    B --> C{"Classification"}
    C -->|Class 1: Major| D["Customer/OEM approval required"]
    C -->|Class 2: Minor| E["Notification with objection window"]
    C -->|Class 3: Administrative| F["Record only"]
    D --> G["Requalification: PPAP / FAI as required"]
    G --> H["Engineering Change Notice (ECN) issued"]
    E --> H
    F --> I["Documentation updated"]
    H --> J["Downstream tiers notified"]
    J --> K["Effectivity point defined:
lot, serial, or date cutover"]
    K --> L["Implementation"]
    L --> M["Verification: does the change perform as expected in production"]
```

**Impact Assessment**

Before classification, the originating engineering team assesses effects on: form, fit, function, performance, regulatory/compliance status, and interchangeability with parts already in the field or in downstream inventory. This assessment is what determines classification, not the reverse.

**Effectivity Definition**

A change must specify precisely when it takes effect, using one of several mechanisms:

- **Date-effective**: all units produced after a given date incorporate the change.
- **Lot-effective**: change takes effect starting with a specific production lot number.
- **Serial-effective**: change takes effect starting at a specific serial number, used where individual unit traceability is required (aerospace, medical devices).

Effectivity choice interacts directly with lot/serial traceability systems; without traceability, a downstream tier cannot determine whether a specific received shipment contains the pre-change or post-change configuration.

**Interchangeability Determination**

A critical decision point: is the changed part interchangeable with the prior revision, meaning either can be used without further action, or non-interchangeable, meaning inventory of the old revision must be tracked separately and potentially reworked, scrapped, or used only in specific applications. Non-interchangeable changes require more careful downstream communication because mixed-revision inventory becomes a traceability and quality risk.

### Downstream Notification Requirements

**Key Points**

- ECNs must flow through every tier that touches the affected part, not just the immediate customer; a Tier 1 assembler receiving an ECN from a Tier 2 supplier is responsible for evaluating impact to its own assembly and, where relevant, notifying the OEM.
- Notification lead time (the interval between ECN issuance and effectivity) must account for the downstream tier's own inventory levels, in-process work-in-progress, and any requalification testing time required at that tier.
- Many customer quality systems require a **PPAP resubmission** (or equivalent First Article Inspection) triggered automatically by specific ECN categories, particularly material or process changes at the supplier.
- Silent or "no-action" acknowledgment windows for Class 2 changes must have a defined default (commonly: no objection within N business days constitutes approval) so that minor changes are not indefinitely blocked awaiting response.

### Common Failure Modes

- **Change made without notification**: a supplier implements what it internally classifies as a minor change without recognizing downstream sensitivity, and the effect surfaces as a field failure attributed initially to unrelated causes because no one is aware a change occurred.
- **Notification issued but not propagated past the immediate tier**: Tier 1 receives and files an ECN from Tier 2 but does not forward relevant impact information to the OEM, breaking the traceability of who knew what and when.
- **Effectivity ambiguity**: an ECN specifies "next shipment" without a firm date, lot, or serial reference, making it impossible for the downstream tier to determine with certainty which received units are pre- or post-change.
- **Requalification skipped for a Class 2 change that has unforeseen Class 1 impact**: the classification itself was wrong, underscoring why impact assessment must be rigorous rather than reflexively minimizing a change's scope to avoid the requalification burden.

### Related Topics

- Production Part Approval Process (PPAP) and First Article Inspection (FAI)
- Lot and serial traceability / genealogy systems across tiers
- Advanced Product Quality Planning (APQP)
- Configuration management and revision control for physical part numbers
- Supplier-initiated vs. customer-initiated change requests
- Corrective Action Processes (8D) when an unnotified change is discovered via a field failure