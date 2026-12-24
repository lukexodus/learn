## Production Versions and Resource Assignment

### Overview

A Production Version (also called a Manufacturing Variant, Production Route Variant, or Alternate BOM/Routing Combination depending on the ERP system) is the master data object that links a specific BOM to a specific routing for a given item, defining a valid, executable combination of "what to build it from" and "how to build it." Because a single item can often be produced multiple ways — using different equipment, different component sourcing, different batch size ranges, or different plants — production versions provide the mechanism for the ERP system to store multiple valid BOM/routing pairs for the same item and select or assign the appropriate one for a given production order.

### Why Production Versions Matter in MRP/ERP

- **BOM/routing pairing integrity**: A BOM alone and a routing alone are each necessary but not sufficient to plan and execute production; the production version is what formally links them into a coherent, executable manufacturing definition.
- **Flexibility across equipment and locations**: Many organizations can produce the same item on more than one production line, in more than one plant, or using more than one alternate component sourcing — production versions allow all these valid alternatives to coexist in the system without ambiguity about which combination applies when.
- **Cost accuracy**: Since routing determines labor/overhead cost and BOM determines material cost, the specific production version selected for costing purposes directly determines the calculated standard cost (see Standard Cost Roll-Up from the BOM) — different production versions of the same item can have materially different standard costs.
- **Capacity and scheduling accuracy**: MRP and CRP must know which routing (and therefore which work centers) a given planned order will use in order to calculate accurate capacity load; production version selection determines this.
- **Batch size and quantity range applicability**: Production versions frequently carry a valid quantity range (lot size range), since a routing/BOM combination designed for high-volume runs may be inappropriate or infeasible for very small or very large batch quantities.

### Production Version Structure

```mermaid
flowchart TD
    A[Item] --> B[Production Version 1]
    A --> C[Production Version 2]
    A --> D[Production Version 3]
    B --> E[BOM Alternative 1]
    B --> F[Routing Alternative 1: Line A]
    C --> G[BOM Alternative 1]
    C --> H[Routing Alternative 2: Line B]
    D --> I[BOM Alternative 2 - substitute material]
    D --> J[Routing Alternative 1: Line A]
```

**Key Points**

- A production version references exactly one BOM alternative and exactly one routing alternative for a given item, forming a single valid production pathway.
- Multiple production versions for the same item allow different combinations: same BOM with different routings (different equipment for the same materials), different BOMs with the same routing (material substitution using the same process), or entirely different BOM/routing pairs (a fundamentally different production method).
- Each production version typically carries its own validity period (effective from/to dates) and quantity/lot size range, so the system can determine automatically — or present as a choice to the planner — which version applies to a specific planned or production order.

### Core Production Version Attributes

| Attribute | Description |
| --- | --- |
| Production Version ID | Unique identifier for this specific BOM/routing combination |
| Item Reference | The item this production version applies to |
| BOM Alternative Reference | Which specific BOM version/alternative this production version uses |
| Routing Alternative Reference | Which specific routing this production version uses |
| Valid From / Valid To Dates | Effectivity period during which this production version is applicable |
| Lot Size Range (Min/Max) | The quantity range within which this production version is valid/appropriate |
| Plant/Location Assignment | Which plant or production location this version applies to (in multi-plant environments) |
| Costing Relevance Indicator | Whether this specific version should be used for standard cost calculation (typically only one version per item is flagged as cost-relevant) |
| Status | Active, inactive, locked for use |

### Common Scenarios Requiring Multiple Production Versions

**Key Points**

**Alternate Equipment/Line**

- The same item can be produced on two different production lines with different capacity, speed, or automation levels — each line has its own routing (different standard times, possibly different work centers), while the BOM (material content) remains identical.

**Alternate Material Sourcing**

- A material substitution (e.g., using an alternate approved supplier's component with a slightly different part number, or a regional material substitution for a plant in a different country) requires a different BOM, while the routing/process remains the same.

**Batch Size-Dependent Production Method**

- Small-batch production may use a manual or semi-automated process (one routing, one work center set) while large-batch production shifts to a fully automated line (different routing, different work centers) — each is valid only within its respective lot size range.

**Multi-Plant Production**

- The same item produced at two different manufacturing sites may require different production versions because each plant has different equipment, different local suppliers, or different labor cost structures, even though the end item specification is identical.

**Example — Production Version Comparison for a Single Item**

| Production Version | BOM Used | Routing Used | Lot Size Range | Plant | Cost-Relevant? |
| --- | --- | --- | --- | --- | --- |
| PV-01 | BOM-A (standard components) | Route-A (Manual Line) | 1–500 units | Plant 100 | Yes |
| PV-02 | BOM-A (standard components) | Route-B (Automated Line) | 501–10,000 units | Plant 100 | No |
| PV-03 | BOM-B (regional substitute material) | Route-A (Manual Line) | 1–500 units | Plant 200 | No |

### Production Version Selection Logic

```mermaid
flowchart TD
    A[Planned/Production Order Created for Item] --> B{Multiple Production Versions Exist?}
    B -->|No| C[Use Single Available Version]
    B -->|Yes| D[Check Order Quantity Against Lot Size Ranges]
    D --> E[Check Plant Assignment]
    E --> F[Check Effectivity Dates]
    F --> G{Automatic Selection Possible?}
    G -->|Yes - unique match| H[System Auto-Assigns Production Version]
    G -->|No - multiple valid matches or none| I[Planner Manually Selects Production Version]
```

**Key Points**

- When only one production version exists for an item, selection is trivial — the system uses it by default.
- When multiple production versions exist, the system typically attempts automatic selection based on order quantity (matched against each version's lot size range), plant, and effectivity date; if a unique match is found, the system assigns it automatically.
- If the order quantity falls outside all defined lot size ranges, or if multiple versions could technically apply, the system generally flags this as an exception requiring planner intervention, since an ambiguous or unmatched production version selection could result in an infeasible or incorrectly costed production order.

### Resource Assignment Within Production Versions

**Key Points**

- Resource assignment refers to the specific linkage of routing operations within a production version to their designated work centers (see Work Center and Resource Definition) and, where applicable, specific tooling (see Tooling and Fixtures Management).
- Because different production versions may reference entirely different routings, resource assignment is effectively version-specific — the same item can have its operations assigned to entirely different sets of work centers depending on which production version is active for a given order.
- **Alternate resource/work center assignment within a single routing** is a related but distinct capability: some ERP systems allow a single operation within one routing to have a primary and one or more alternate work centers defined, enabling load-balancing decisions at the scheduling level without requiring an entirely separate production version — this is typically used for closely equivalent resources (e.g., two identical CNC machines) rather than fundamentally different production methods.

### Costing Implications of Multiple Production Versions

**Key Points**

- Because standard cost roll-up (see Standard Cost Roll-Up from the BOM) calculates cost based on a specific BOM and routing combination, an item with multiple production versions requires a defined rule for which version is used to establish the official standard cost.
- Most ERP systems designate exactly one production version per item (per plant, in multi-plant environments) as **cost-relevant**, typically the version representing the primary or most commonly used production method, while other versions remain valid for planning/execution but are excluded from the standard cost calculation.
- This creates an important governance consideration: if actual production shifts predominantly to a non-cost-relevant production version (e.g., due to a capacity constraint forcing frequent use of the alternate line), the standard cost may no longer reflect the item's typical actual production cost, requiring a deliberate reassessment of which version should be flagged cost-relevant.

### Common Pitfalls

- **Ambiguous or overlapping lot size ranges across production versions**: Two production versions with overlapping valid quantity ranges create selection ambiguity, forcing manual intervention on orders that should otherwise process automatically.
- **Cost-relevant flag not reassessed as production patterns shift**: The originally designated cost-relevant production version becomes less representative of actual production over time (e.g., due to a line upgrade or capacity shift), but the flag is never updated, causing standard cost to drift from operational reality.
- **New production version created without updating capacity planning assumptions**: Adding a new routing/production version without ensuring the associated work centers have accurate capacity data (see Work Center and Resource Definition), causing CRP to either overstate or understate available capacity for orders using the new version.
- **Production version effectivity dates not synchronized with the underlying BOM/routing effectivity**: A production version left active after its referenced BOM alternative has been superseded by an engineering change (see Engineering Change Management: ECR, ECO, and ECN), risking production against an obsolete component configuration.
- **Manual selection errors on ambiguous orders**: When automatic selection fails and a planner must manually choose, inconsistent selection criteria across planners can lead to inconsistent costing and scheduling outcomes for orders of similar characteristics.
- **Multi-plant production versions not properly scoped**: A production version intended only for one plant inadvertently made available or selected for another plant where the referenced routing's work centers don't actually exist, causing order creation errors or requiring unplanned manual rework.

### Related Topics

- Item Master Data Structure and Views
- Work Center and Resource Definition
- Routings and Operations: Setup, Run, Queue, Move, and Wait Times
- Standard Cost Roll-Up from the BOM
- Engineering Change Management: ECR, ECO, and ECN
- Capacity Requirements Planning (CRP)
- Multi-Plant/Multi-Site ERP Configuration
- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy