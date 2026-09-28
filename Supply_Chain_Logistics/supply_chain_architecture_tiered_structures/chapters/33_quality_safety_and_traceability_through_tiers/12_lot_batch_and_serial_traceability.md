## Lot, Batch, and Serial Traceability


### Overview

Traceability is the ability to reconstruct the history, application, and location of an item using recorded identification. In a multi-tier supply chain, traceability is what makes every other quality mechanism actionable: a corrective action (8D) cannot contain affected inventory, an engineering change cannot define a clean effectivity cutover, and a recall cannot be scoped correctly, without a system that can answer precisely which units are affected and where they currently are. Lot, batch, and serial traceability are three granularities of the same underlying discipline, chosen based on the cost of over-identification versus the cost of an imprecise recall.

### The Three Granularities

**Lot Traceability**

A lot (also called a production lot or work order lot) is a group of units produced under materially identical conditions — same raw material batch, same machine setup, same shift, typically within a bounded time window. All units in a lot are treated as indistinguishable for traceability purposes: if one unit in the lot is found defective, the entire lot is presumed suspect. Lot traceability is the coarsest granularity and the cheapest to implement, since it requires only one identifier per production run rather than per unit.

**Batch Traceability**

"Batch" is used largely interchangeably with "lot" in discrete manufacturing, but in process industries (chemicals, pharmaceuticals, food, and materials feeding into a supply chain, such as resin or alloy stock) it specifically denotes a quantity of material produced from a single mixing, curing, or reaction cycle. The distinction matters at the tier boundary: a Tier 2 supplier's raw material batch number (e.g., a specific resin batch) becomes an input attribute recorded against the Tier 1 lot that consumes it, creating a **genealogy link** between two different identification systems.

**Serial Traceability**

A serial number identifies a single physical unit uniquely across its entire life. This is the finest granularity and the most expensive to implement (each unit needs a unique, permanently affixed identifier — laser-marked, engraved, or via an embedded chip/tag), but it is required wherever regulation or contract mandates unit-level history: aerospace flight-critical parts, implantable medical devices, and increasingly, safety-critical automotive components under IATF 16949-influenced customer requirements.

| Aspect | Lot/Batch | Serial |
| --- | --- | --- |
| Granularity | Group of units | Individual unit |
| Identification cost | Low (one ID per run) | High (one ID per unit) |
| Recall scope on defect | Entire lot presumed suspect | Only the specific affected unit(s) |
| Typical use | Fasteners, commodity electronics, general assemblies | Flight-critical parts, implantable devices, engine control units |
| Regulatory driver | General GMP / IATF 16949 | AS9100/AS9145, FDA UDI (medical devices) |

### Genealogy: Linking Granularities Across Tiers

The core technical structure underneath traceability is a **genealogy graph** (also called a "family tree" or Bill of Materials with lot/serial resolution): every output lot or serial number records the specific input lot/serial numbers consumed to produce it, at every tier boundary.

```mermaid
flowchart BT
    RM["Tier 3: Raw material batch #RM-2201"] --> COMP["Tier 2: Component lot #C-4471"]
    RM2["Tier 3: Raw material batch #RM-2209"] --> COMP
    COMP --> SUB["Tier 1: Subassembly serial #SN-889301"]
    COMP2["Tier 2: Component lot #C-4488"] --> SUB
    SUB --> FIN["OEM: Final product serial #VIN-77213"]
    SUB2["Tier 1: Subassembly serial #SN-889455"] --> FIN
```

This graph is what an investigation traverses in both directions: **forward traceability** ("this raw material batch was used in which final products?") supports recall scoping, and **backward traceability** ("this failed final product contains which upstream lots/serials?") supports root cause investigation (see 8D, D4). A genealogy system that can only answer one direction efficiently is a common architectural gap — many ERP/MES implementations optimize forward genealogy for production reporting but struggle to answer backward queries fast enough for a time-sensitive recall.

### Identification and Data Carrier Technologies

- **Barcodes (1D)**: low cost, widely supported, limited data density; typically encode only a lot or serial number, with attributes looked up in a database.
- **2D Matrix Codes (Data Matrix, QR)**: higher data density, can encode structured data directly (part number, lot, date, serial) per GS1 or ISO/IEC 15434 standards, resistant to partial damage due to error-correction encoding.
- **RFID (Radio-Frequency Identification)**: enables bulk read without line-of-sight, useful for high-volume automated tracking through a facility; higher unit cost than printed codes.
- **Direct Part Marking (DPM)**: laser-etched or dot-peened codes applied directly to a metal or plastic surface, used where labels cannot survive the part's environment (heat, chemical exposure, machining operations).

[Inference] The choice among these is a cost/environment trade-off rather than a fixed rule: DPM is common in aerospace and automotive engine components specifically because label adhesives fail under the thermal and chemical conditions those parts experience, not because a standard mandates DPM universally.

### Data Model: Minimum Traceability Record

A traceability record at any tier boundary typically must capture, at minimum:

- **Item identifier**: part number and revision
- **Lot/batch/serial identifier**: per the granularity chosen for that item
- **Production context**: date/time, line or machine, shift, operator or work order
- **Input genealogy**: the specific upstream lot/serial identifiers consumed
- **Quality disposition**: inspection results or certificate of conformance reference
- **Shipment linkage**: which outbound shipment/invoice carried this lot/serial to which customer

Without the shipment linkage specifically, an organization can identify *what* is affected but not *where* it currently is — a common gap that turns a straightforward recall into a much slower manual reconciliation against shipping records.

### Traceability in Corrective Action and Recall Scenarios

**Key Points**

- D3 (Interim Containment Action) in an 8D process depends entirely on traceability resolution: coarse lot traceability forces containment of an entire production run, while serial traceability allows containment of only the specific units genealogically linked to a confirmed defective input.
- Regulatory recall scope (e.g., NHTSA-reportable automotive recalls, FDA medical device recalls) is legally defined by what the traceability system can actually demonstrate, not by what the organization believes is affected — an inability to prove a narrower scope with data forces a wider recall by default.
- Traceability records must survive across the entire product lifecycle, often years beyond production (aerospace typically requires records retained for the operational life of the aircraft), which has direct implications for how long tiered suppliers must retain both physical samples and digital records.

### Common Failure Modes

- **Lot boundaries drawn too broadly**: a lot spanning multiple shifts or machine setups for cost convenience means a single localized defect (e.g., one shift's tool wear) forces containment of unrelated good product from other shifts within the same nominal lot.
- **Genealogy links broken at a tier boundary**: a supplier records its own internal lot number but fails to map it against the customer's incoming lot/PO reference, making backward traceability from a field failure stall at that tier.
- **Serial marks not surviving the process**: a label or print applied before a downstream thermal or chemical process (paint baking, plating) that destroys or obscures the identifier, silently degrading serial traceability to lot-level after the fact.
- **Digital records disconnected from physical inventory location**: traceability data correctly identifies affected lots but the current physical location (in transit, in a downstream tier's warehouse, already installed in a shipped product) is tracked in a separate, unlinked system.

### Related Topics

- Corrective Action Processes (8D) and containment action scoping
- Engineering Change Control and effectivity by lot/serial cutover
- GS1 standards and Data Matrix encoding for supply chain identification
- Bill of Materials (BOM) with genealogy resolution in MES/ERP systems
- Regulatory recall processes (NHTSA, FDA) and reportability thresholds
- Certificate of Conformance (CoC) and material certification chains