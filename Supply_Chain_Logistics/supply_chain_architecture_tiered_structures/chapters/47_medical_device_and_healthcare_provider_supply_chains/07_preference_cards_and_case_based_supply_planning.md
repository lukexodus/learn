## Preference Cards and Case Based Supply Planning

### Overview

Preference cards define the specific supplies, instruments, and equipment an individual surgeon requires for a given procedure type, functioning as the demand signal that drives case-based supply planning in the operating room and other procedural areas. Unlike the aggregate, statistically-driven demand forecasting used in par level replenishment (see hospital materials management and par level systems), preference cards generate demand at the individual case and individual surgeon level, creating a fundamentally different planning unit that must still ultimately reconcile with facility-wide inventory management.

### Structural Position in the Supply Planning Hierarchy

```mermaid
flowchart TD
    SCHED[Surgical Schedule:
Upcoming Cases] --> PC[Preference Card
per Surgeon/Procedure]
    PC --> PICK[Case Cart Pick List
Generated]
    PICK --> PULL[Items Pulled from
Central Storeroom/
Consignment Sets]
    PULL --> CART[Case Cart Assembled]
    CART --> OR[Delivered to
Operating Room]
    PICK -.->|Aggregated Demand
Signal| PAR[Feeds into Par Level
Replenishment Forecasting]
```

### Preference Card Components

**Key Points**

- **Standard/base items**: supplies and instruments used in essentially every case of a given procedure type, regardless of which surgeon performs it — basic drapes, standard instrument trays, common consumables.
- **Surgeon-specific items**: items reflecting an individual surgeon's technique preference, training background, or clinical judgment — a specific suture type, a particular instrument brand, or an additional device not used by other surgeons performing the nominally same procedure.
- **Case-specific variables**: items that depend on patient-specific factors determined closer to the procedure date (e.g., implant size range needed, based on pre-operative imaging or planning), which may reference a consigned set (see consignment and implant inventory models) rather than a single fixed item.
- **Equipment and instrument tray requirements**: capital equipment (e.g., specific imaging or navigation systems) and reusable instrument trays required to be sterilized and available for the case, distinct from consumable supply items.

### Preference Card as a Demand Aggregation Mechanism

**Example**

When a hospital's surgical schedule shows five total knee replacement procedures scheduled for a given day across three different surgeons, each with their own preference card, the case-based supply planning process must aggregate demand across all three cards rather than treating each surgeon's requirements as informing only their own individual case — if two of those surgeons' preference cards both call for the same specialized suture type, the pull list for the day must account for the combined quantity needed across both cases, not just what a single preference card in isolation would suggest, since central storeroom or consigned inventory availability is shared across the entire day's case load rather than allocated per surgeon.

### Preference Card Governance and Maintenance

```mermaid
flowchart LR
    A[New Surgeon Onboarding
or Technique Change] --> B[Preference Card
Created/Updated]
    B --> C[Card Reviewed by
Materials Management/
OR Nursing Leadership]
    C --> D[Card Activated in
Supply Planning System]
    D --> E[Periodic Utilization
Review]
    E -->|Discrepancy Found:
Card Item Not Used| F[Card Revision
Requested]
    F --> B
    E -->|Card Accurate| D
```

**Key Points**

- Preference cards require ongoing maintenance as surgeon technique evolves, new products are adopted, or a surgeon changes practice patterns — a stale, unreviewed preference card can lead to systematic over-pulling of items that are consistently opened but not used, or conversely, missing items that have become part of a surgeon's actual current practice but were never added to the card.
- **Case cart accuracy audits**, comparing what a preference card specifies against what was actually used in the completed case, provide the feedback mechanism for identifying and correcting card drift over time — this mirrors the periodic review need discussed for par level systems, but operating at the individual-card rather than aggregate-stock level.
- [Inference] Because preference cards are often originally created based on a surgeon's stated preferences at the time of onboarding rather than actual observed usage data, an initial card is more likely to require revision after early case experience than a card that has already been refined through several audit cycles, making early post-onboarding audit particularly valuable for correcting significant early discrepancies.

### Cost and Waste Implications of Preference Card Accuracy

**Key Points**

- Items opened per a preference card but not used in the actual procedure typically cannot be returned to sterile stock (once a sterile package is opened, it is generally considered contaminated even if physically unused), creating direct waste cost tied to preference card overspecification.
- [Unverified] The magnitude of unused-but-opened supply waste attributable to preference card inaccuracy varies considerably by institution and procedure type, and any specific waste percentage figures should be verified against current facility-level data or published studies rather than assumed as a general industry constant.
- Standardization initiatives — encouraging multiple surgeons performing the same procedure type to converge toward a common base preference card, with individual variation limited to a smaller set of true clinical necessities — are a common approach to reducing this waste, though such initiatives require balancing standardization's cost benefits against individual surgeon clinical judgment and preference.

### Interaction with Consignment and Case-Specific Implant Planning

**Key Points**

- For procedures involving implants, the preference card typically specifies the consigned set or size range to be made available rather than a single fixed item, since the exact size used is often determined intraoperatively (see consignment and implant inventory models) — this means preference card planning for implant-heavy procedures functions more as a "ensure the appropriate range is available" instruction than a precise, single-SKU demand forecast.
- Coordination between the surgical scheduling system, the preference card, and the consignment set logistics (ensuring the correct rotating/loaner set arrives at the facility in time for a scheduled case) represents a multi-system dependency where a breakdown at any point — a scheduling change not communicated to the set logistics coordinator, for example — can result in a case proceeding without the appropriate implant options available.

### Preference Card Data as Upstream Forecasting Input

```mermaid
flowchart TD
    A[Individual Preference
Cards] --> B[Aggregated Case-Level
Demand per Scheduling Period]
    B --> C[Rolled Up into Facility-Wide
Consumption Forecasting]
    C --> D[Feeds Par Level
Setting - See Materials
Management Topic]
    C --> E[Feeds Purchasing/
Distributor Order Volume
Projections]
```

**Key Points**

- While preference cards operate at the individual case level, their aggregated data across a facility's full surgical schedule becomes a meaningful input into higher-level par level setting and purchasing forecasts, connecting the case-based planning layer back to the broader materials management structure discussed elsewhere in this chapter.
- [Inference] Facilities with more surgical volume and more standardized preference cards across surgeons likely generate more reliable aggregate forecasting signals than facilities with high preference card variability per surgeon, since idiosyncratic individual variation is harder to project forward reliably than standardized, high-volume demand patterns.

### Common Structural Pitfalls

- Treating preference cards as static documents set once at surgeon onboarding, rather than living documents requiring periodic utilization-based revision
- Underestimating the waste cost of preference card overspecification, given that opened sterile items generally cannot be returned to usable stock regardless of whether they were actually used
- Failing to coordinate implant-related preference card requirements with consigned set delivery logistics, risking a scheduled case proceeding without appropriate implant options on hand
- Treating each surgeon's preference card as informing only that surgeon's individual case pull, rather than aggregating same-day demand across all scheduled cases drawing on shared central or consigned inventory

**Related Topics**

- Case cart accuracy audit design and utilization review methodology
- Surgeon preference standardization initiatives and clinical variation management
- Consigned set scheduling coordination with the surgical case schedule
- Sterile supply waste measurement and reduction strategies
- Integration of preference card data into facility-wide purchasing forecasts
- Surgical scheduling system architecture and its supply chain data dependencies