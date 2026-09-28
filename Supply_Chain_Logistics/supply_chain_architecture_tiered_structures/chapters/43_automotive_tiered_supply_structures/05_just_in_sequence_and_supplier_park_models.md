## Just in Sequence and Supplier Park Models

### Definition and Scope

Just-in-Sequence (JIS) is a supply methodology in which components are delivered to the OEM assembly line not only at the required time (as in standard Just-in-Time delivery) but also in the exact production sequence matching the specific vehicle configuration being built at that station. Supplier Park Models refer to the physical co-location strategy in which key suppliers establish manufacturing or sequencing facilities directly adjacent to, or within close proximity of, the OEM's final assembly plant to enable the extremely short lead times JIS delivery requires.

### JIS versus Traditional JIT

| Dimension | Just-in-Time (JIT) | Just-in-Sequence (JIS) |
| --- | --- | --- |
| Delivery timing | Matches production schedule | Matches exact build sequence |
| Inventory buffer | Minimal, but batched | Near-zero, unit-specific |
| Part variability | May tolerate batch-level variation | Must match specific vehicle configuration |
| Typical components | Standardized, lower-variant parts | Highly variant parts (seats, cockpits, wiring harnesses matched to trim) |
| Geographic requirement | Regional proximity sufficient | Often requires immediate plant-adjacent proximity |

JIS extends JIT's timing discipline with a sequencing discipline: the supplier must not only deliver a batch of correct parts at the right time, but deliver the *specific unit variant* required for the *specific vehicle* currently at that assembly station, in the correct order.

### Why JIS Is Required

Modern vehicles are built with substantial configuration variability (trim levels, color combinations, optional equipment) on a single assembly line, often with no two consecutive vehicles sharing identical specifications. Components such as seats (color/material/heating options), cockpit modules (trim level, infotainment variant), and wiring harnesses (option-dependent circuit configurations) cannot practically be stocked in every possible combination at the assembly line. JIS solves this by having the supplier build or pick the correct variant in response to a real-time build sequence signal from the OEM, timed to arrive at the exact assembly station moment it is needed.

### Supplier Park Architecture

```mermaid
flowchart LR
    subgraph OEMPlant["OEM Assembly Plant"]
        Line[Final Assembly Line]
        Seq[Sequencing Signal System]
    end

    subgraph SupplierPark["Adjacent Supplier Park"]
        SP1[Supplier: Seat Sequencing Facility]
        SP2[Supplier: Cockpit Module Facility]
        SP3[Supplier: Bumper/Front-End Facility]
    end

    Line -->|Real-time build sequence broadcast| Seq
    Seq -->|Sequence data| SP1
    Seq -->|Sequence data| SP2
    Seq -->|Sequence data| SP3
    SP1 -->|Sequenced delivery, minutes-level lead time| Line
    SP2 -->|Sequenced delivery, minutes-level lead time| Line
    SP3 -->|Sequenced delivery, minutes-level lead time| Line
```

Supplier parks are physically arranged so that sequencing suppliers can receive a build-order signal from the OEM plant, assemble or pick the specific variant required, and deliver it to the correct assembly station within a lead-time window frequently measured in minutes rather than hours.

### Key Structural Elements

**[ELEMENT] Broadcast Sequence Signal**

The OEM's Manufacturing Execution System (MES) transmits the confirmed build order, often locked a fixed number of vehicles ahead of the current assembly point, to supplier park facilities in real time.

**[ELEMENT] Sequencing Facility**

The supplier operates a dedicated facility, typically within the supplier park, that receives components (potentially from its own Tier 2 suppliers), assembles or configures the specific variant required, and loads it in build-order sequence onto delivery racks or conveyances.

**[ELEMENT] Delivery Window**

The maximum allowable time between sequence signal receipt and physical delivery to the assembly station, dictated by the plant's line speed and the buffer distance between the supplier park and the specific installation point on the line.

**[ELEMENT] Reverse Logistics/Rack Return**

Specialized delivery racks or containers, often custom-designed per component, are returned to the supplier facility for reloading, requiring a closed-loop logistics cycle synchronized with the delivery cadence.

### Key Points

- JIS is a sequencing discipline layered on top of JIT timing discipline, required specifically for components with high build-to-build configuration variability
- Supplier park co-location exists primarily to compress delivery lead time to the minutes-level window JIS demands, since standard regional logistics networks cannot reliably achieve this cadence
- The broadcast sequence signal from the OEM's Manufacturing Execution System is the coordinating mechanism that allows geographically separate but proximate facilities to synchronize production with the exact assembly line build order
- JIS increases supplier dependency on real-time OEM data systems and physical proximity, creating a tighter coupling between supplier operations and OEM plant continuity than standard JIT arrangements

### Example

A seat supplier operating within a supplier park adjacent to an OEM's assembly plant receives a broadcast sequence signal identifying that vehicle unit #4,582 on the line requires black leather heated seats with a specific trim package. The supplier's sequencing facility selects or assembles the correct seat variant from its own component inventory, loads it onto a delivery rack in the exact order matching the assembly line sequence, and delivers it to the seat installation station within a delivery window of approximately 90 minutes to a few hours from signal receipt, depending on plant-specific line speed and buffer distance. [Inference: exact delivery window durations vary significantly by OEM plant configuration, line speed, and supplier park distance, and should be verified against specific program requirements]

### Risks and Trade-offs

- **Extreme disruption sensitivity**: Because inventory buffers are minimal by design, any disruption at the supplier park facility (equipment failure, labor action, logistics failure) can halt OEM final assembly within a very short window
- **Geographic concentration risk**: Supplier park co-location concentrates physical risk exposure (natural disaster, regional infrastructure failure) at a single location shared by the OEM and multiple key suppliers
- **High switching cost**: Once a supplier park facility and its physical/logistics integration with the OEM plant are established, relocating to an alternate supplier represents a substantial capital and lead-time investment, reducing OEM sourcing flexibility
- **Data system dependency**: JIS operations depend on the reliability and accuracy of the OEM's real-time sequencing signal; data system outages or sequence errors can propagate directly into physical line stoppages

### Related Topics

- Mega Suppliers and Module Integration
- Platform and Modular Architecture Effects on Suppliers
- Manufacturing Execution Systems (MES) Integration
- Single-Source and Sole-Source Risk Management
- OEM, Tier 1, Tier 2, and Tier 3 Roles
- Business Continuity Planning for Co-Located Supplier Networks