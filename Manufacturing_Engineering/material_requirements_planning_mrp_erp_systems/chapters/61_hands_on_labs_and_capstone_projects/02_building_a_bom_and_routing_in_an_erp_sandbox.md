## Building a BOM and Routing in an ERP Sandbox


### Purpose and Scope

This lab exercise builds the two foundational master data structures that every MRP and shop floor scheduling calculation depends on: the Bill of Materials (BOM), which defines *what* is consumed to produce an item, and the Routing, which defines *how* and *where* it is produced. These are typically configured in a non-production "sandbox" or test tenant of an ERP system (SAP, Oracle, Microsoft Dynamics, NetSuite, or an open-source equivalent such as Odoo) to allow safe, repeatable experimentation without risking live planning data. The exercise is deliberately hands-on: the objective is not just to understand BOM/Routing theory but to internalize how these structures are actually entered, validated, and interrelated inside a real system's data model.

### Prerequisite Concepts (Brief Refresher)

A **Bill of Materials (BOM)** is a structured, hierarchical list of components, sub-assemblies, and raw materials, with quantities per parent unit, required to manufacture a given item. A **Routing** (also called an operations list or process plan) is the ordered sequence of operations — performed at specific work centers, with specified setup and run times — required to convert those components into the finished item. Together, BOM and Routing form the manufacturing "recipe" consumed by MRP for material planning and by Capacity Requirements Planning (CRP) for labor/machine time planning.

### Lab Environment Setup

**Sandbox access**: most ERP vendors provide a dedicated client/tenant separate from production (e.g., SAP uses numbered clients such as 100/200 for sandbox vs. production; cloud ERPs like NetSuite and Dynamics 365 provide a "sandbox account" cloned periodically from production).

**Prerequisite master data** that must exist before BOM/Routing creation:

| Master Data Object | Purpose |
| --- | --- |
| Material/Item Master | Each component and the parent item must be defined with base unit of measure, item type (manufactured vs. purchased), and plant/site assignment |
| Work Center / Resource | Defines the machine, labor pool, or production line, including available capacity and cost rates |
| Unit of Measure (UoM) | Consistent units for quantities across BOM lines |
| Plant / Site / Organization | The manufacturing location the BOM and Routing are scoped to |

**Key Points**

- Most ERP systems enforce that a BOM header and a Routing header both point to a specific plant/site and a specific item, but are otherwise independently versioned — a single item can have multiple alternate BOMs and multiple alternate Routings, selected by validity date, lot size range, or production version.
- A **Production Version** (SAP terminology; analogous concepts exist elsewhere as "manufacturing bill" or "build" in other systems) is the object that formally links one specific BOM alternative to one specific Routing alternative — this link is what MRP and shop floor execution actually reads.

### Step-by-Step: Building the BOM

**Header-level fields:**

| Field | Description |
| --- | --- |
| Parent Item / Material | The assembly or finished good the BOM describes |
| Plant | Manufacturing site |
| BOM Usage | Production, Engineering, Costing, etc. — controls which business processes read this BOM |
| Alternative BOM | Version number, allowing multiple valid BOMs for one item |
| Base Quantity | The quantity of the parent this BOM's component quantities are expressed against (e.g., "per 1 unit" or "per batch of 100") |
| Validity Period | Effective-from / effective-to dates |

**Line-item (component) fields:**

| Field | Description |
| --- | --- |
| Component Item | The child part number |
| Quantity | Amount consumed per Base Quantity of parent |
| Unit of Measure | Must be convertible to the component's base UoM |
| Item Category | Stock item, non-stock, text item, phantom assembly |
| Operation Assignment | Which Routing operation this component is issued/consumed at (links BOM to Routing) |

**Practical entry sequence:**

1. Create/confirm the parent item exists in the Item Master with "manufactured" item type.
2. Create the BOM header, selecting plant, BOM usage, and base quantity.
3. Add component lines one at a time, entering quantity-per and UoM.
4. Assign each component line to the Routing operation at which it is physically consumed (this is what enables staged material pick lists on the shop floor).
5. Save and run the system's BOM consistency check (most ERPs flag circular references, missing UoM conversions, or inactive component items at this step).

**Common lab error**: entering component quantities in the wrong UoM basis relative to the Base Quantity field — e.g., entering "2" intending "2 per unit" when the Base Quantity is set to 100, silently producing a BOM that is off by two orders of magnitude. Always verify the Base Quantity field first.

### Step-by-Step: Building the Routing

**Header-level fields:**

| Field | Description |
| --- | --- |
| Item / Material | The item this Routing produces |
| Plant | Manufacturing site |
| Routing Group / Task List | Container for one or more alternative sequences |
| Usage | Production, costing-only, etc. |
| Lot Size Range | Some systems allow different routings for different production quantity bands |

**Operation-level fields:**

| Field | Description |
| --- | --- |
| Operation Number | Sequence number (e.g., 10, 20, 30 — leaving gaps for later insertion) |
| Work Center | The resource performing the operation |
| Description | Human-readable operation name |
| Setup Time | Fixed time incurred once per production order regardless of quantity |
| Run Time (per unit or per lot) | Variable time scaling with order quantity |
| Standard Values / Activity Types | Machine time, labor time, and other cost-relevant activity drivers |
| Control Key | Governs whether the operation is scheduled, costed, confirmed, or subcontracted |

**Practical entry sequence:**

1. Create the Routing header, linked to the item and plant.
2. Add sequential operations, assigning each to a Work Center.
3. Enter setup and run time standard values for each operation — these feed directly into CRP capacity calculations and standard cost rollups.
4. Assign BOM component lines to specific operations (completing the BOM–Routing link from the previous section).
5. Save and validate — check that total lead time (sum of setup + run times + queue/move time between operations) is reasonable against the item's planned lead time in the Item Master, since MRP's lead-time offset calculation and the Routing's operation-level scheduling can otherwise diverge.

### Linking BOM and Routing: The Production Version

Once both objects exist, most ERP systems require an explicit link object before MRP or production execution can use them together.

| Field | Description |
| --- | --- |
| Item / Plant | Scope, matching both BOM and Routing |
| BOM Alternative | Which BOM version to use |
| Routing/Task List Group and Group Counter | Which Routing version to use |
| Lot Size From / To | Validity range by production quantity |
| Validity Period | Effective-from / effective-to dates |

**Key Points**

- Without a valid, non-expired Production Version, MRP planned orders for the item may fail to convert into production/manufacturing orders, or the system may throw an error at order conversion — this is one of the most common "why won't this order release" issues encountered in ERP sandbox labs.
- When multiple BOM or Routing alternatives exist, the Production Version's lot-size range is what the system uses to select which alternative applies to a given order quantity.

### Structural Relationship Diagram

```mermaid
flowchart TD
    Item["Item Master (svg_diagram)"] --> BOM["Bill of Materials (Alt. 1)"]
    Item --> Routing["Routing / Task List (Alt. 1)"]
    BOM --> ProdVer["Production Version"]
    Routing --> ProdVer
    BOM -->|"Component assigned to"| Op20["Operation 20"]
    Routing --> Op10["Operation 10"]
    Routing --> Op20
    Routing --> Op30["Operation 30"]
    ProdVer --> MRP["MRP Planned Order"]
    ProdVer --> ProdOrder["Production Order Conversion"]
```

### Validation Checklist for the Lab

**Key Points**

- **BOM completeness**: every component line resolves to an existing, active Item Master record with a valid UoM conversion to the base unit.
- **No circular BOM references**: an assembly cannot (directly or indirectly, through nested sub-assemblies) contain itself as a component; ERP consistency checks typically catch this, but multi-level BOMs should still be manually traced at least once.
- **Routing operation sequence integrity**: operation numbers are strictly ascending, and work centers referenced are active and have defined capacity/shift calendars.
- **BOM-to-Routing component assignment**: every BOM line is assigned to a valid operation number that exists in the linked Routing — an unassigned component is often silently excluded from shop floor pick lists.
- **Production Version validity**: date ranges on the BOM, Routing, and Production Version all overlap; a Production Version with a validity window outside its BOM's or Routing's own validity period will fail to plan correctly.
- [Inference] Sandbox exercises commonly ask learners to deliberately misconfigure one of these (e.g., an unassigned component, or a non-overlapping validity date) and then trace the resulting MRP or order-conversion error back to its root cause — this build-then-break-then-fix cycle is a standard technique for reinforcing how tightly BOM, Routing, and MRP are interdependent, though the specific exercise design varies by course and by ERP platform.

### Related Topics

**Related Topics**

- Alternate BOMs and Phantom Assemblies
- Production Versions and Lot-Size-Dependent Routing Selection
- Standard Cost Rollup Using BOM and Routing Data
- Capacity Requirements Planning (CRP) and Work Center Capacity Calendars
- Engineering Change Management (ECM) for BOM Revisions
- Shop Floor Order Confirmation and Backflushing