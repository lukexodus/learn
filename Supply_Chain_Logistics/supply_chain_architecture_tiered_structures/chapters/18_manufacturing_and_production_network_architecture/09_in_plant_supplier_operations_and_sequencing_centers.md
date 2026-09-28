## In-Plant Supplier Operations and Sequencing Centers

### Overview

In-plant supplier operations (sometimes called "in-plant stores" or "supplier-managed in-plant") place a supplier's personnel and, in some cases, inventory ownership physically inside or immediately adjacent to an OEM's assembly plant. Sequencing centers are a specialized form of this model focused on receiving components in bulk or mixed batches and re-sequencing them into the exact build order of the assembly line before delivery to the point of fit. Both models are core structural elements of just-in-time (JIT) and just-in-sequence (JIS) manufacturing networks, most heavily used in automotive final assembly but also present in aerospace, heavy equipment, and appliance manufacturing.

### Key Points

- **In-plant supplier operations**: A supplier operates a dedicated facility or dock-adjacent module physically located within the OEM's plant footprint, typically for high-value, bulky, or configuration-sensitive parts (seats, cockpits/instrument panels, bumpers, wheel-and-tire assemblies, headliners).
- **Sequencing centers**: May be on-site (in-plant) or off-site (a few kilometers/minutes from the plant) and specialize in taking parts from broadline SKUs and building sequenced kits or racks matching the exact vehicle/unit build sequence (VBS – Vehicle Build Sequence).
- **Ownership models**: Inventory may remain supplier-owned until point of consumption (consignment), or transfer to the OEM upon delivery to the line — a critical distinction for cost accounting and risk allocation.
- **Tiering role**: These centers sit conceptually as a "Tier 0.5" or "in-plant Tier 1" — physically embedded but contractually distinct from the OEM, often operated by a Tier 1 or a dedicated logistics service provider (LSP) on the Tier 1's behalf.
- **Core objective**: Eliminate buffer inventory on the OEM line, absorb part variety/complexity outside the main assembly flow, and guarantee JIS delivery windows measured in minutes, not hours.

### Structural Position in the Supply Network

```mermaid
flowchart LR
    subgraph Tier2["Tier 2 Suppliers"]
        T2A[Raw Component Mfr]
        T2B[Sub-Assembly Mfr]
    end

    subgraph Tier1["Tier 1 Suppliers"]
        T1A[Module Manufacturer]
    end

    subgraph InPlant["In-Plant / Sequencing Layer (Tier 0.5)"]
        SC[Sequencing Center]
        IPS[In-Plant Supplier Module]
    end

    subgraph OEM["OEM Final Assembly"]
        Line[Assembly Line - Point of Fit]
    end

    T2A --> T1A
    T2B --> T1A
    T1A -->|Bulk / Broadline Delivery| SC
    SC -->|Sequenced Racks - JIS| Line
    T1A -->|Direct Modules| IPS
    IPS -->|Just-in-Time Feed| Line
```

### Core Functional Components

#### 1. Receiving and Bulk Staging

Sequencing centers receive components in economic order quantities (EOQ) from upstream Tier 1/Tier 2 suppliers — often in mixed-SKU pallets or bulk racks that do not correspond to any single vehicle. This decouples upstream production lot sizes from the OEM's build-to-order requirements.

#### 2. Sequencing/Resequencing Operation

The center receives a build sequence feed (via EDI 866/830 messages, broadcast schedules, or direct MES/line-control integration) and physically kits or arranges parts to match the exact order vehicles will pass the fitting station. This typically involves:

- **Pick-to-light or voice-pick systems** for manual sequencing lines
- **Automated storage and retrieval systems (AS/RS)** for high-density buffering of large parts (seats, cockpits)
- **Sequencing racks/dollies** built in the exact 1:1:1 order of vehicles on the trim line

#### 3. Delivery Mechanism (Milk-Run vs. Dedicated Shuttle)

- **Dedicated shuttle**: A continuous, tightly-timed truck or tugger-train loop between the sequencing center and the point of fit, common when the center is off-site but within a few kilometers.
- **Tugger train / AGV delivery**: When in-plant, sequenced racks move via automated guided vehicles (AGVs) or manual tugger trains on fixed routes synchronized to line takt time.

#### 4. Feedback and Broadcast Integration

Sequencing centers must consume a **broadcast sequence** (the OEM's confirmed, locked build order, typically frozen a few hours to a few days before the point of fit) and reconcile it continuously against **line disturbances** — order jumps, line stops, or rework loops that shift the actual physical sequence away from the broadcast plan.

### Timing and Buffer Design

| Parameter | Typical Range | Notes |
| --- | --- | --- |
| Sequence freeze horizon | 4–48 hours before point of fit | Shorter horizons increase supplier flexibility burden |
| In-plant delivery window (JIS) | 15 minutes – 2 hours | Measured from sequencing to point of fit |
| Off-site sequencing center distance | 1–15 km from OEM plant | Balances real estate cost vs. transit-time risk |
| Buffer depth at point of fit | 0.5–2 hours of line supply | Minimal, since sequencing eliminates need for large buffers |

**[Inference]** Exact timing windows vary significantly by OEM, part complexity, and regional logistics infrastructure; the ranges above reflect commonly cited industry benchmarks in automotive JIS literature rather than a universal standard.

### Sequence Integrity and Resynchronization

A critical technical challenge is **sequence integrity** — ensuring the physical order of parts delivered matches the physical order of vehicles on the line at the moment of consumption. Line events that break sequence include:

- Vehicle pulled for rework (quality hold)
- Line stoppage causing schedule renumbering
- Emergency insertion of a priority build

**Resynchronization strategies:**

- **Buffer zones with resequencing capability** immediately before point of fit, allowing limited local reordering (typically ±3 to ±10 positions)
- **Real-time broadcast updates** pushed to the sequencing center's WMS/MES on every line disturbance
- **Barcode/RFID verification** at the point of fit to catch mis-sequenced parts before installation, triggering a line-stop or bypass protocol

### Ownership, Contracting, and Cost Models

- **Consignment inventory**: Supplier retains ownership and financial risk until the part is consumed at the line (scan-based or pull-signal-triggered invoicing). This shifts inventory carrying cost to the supplier and is common in mature JIS relationships.
- **Pay-on-production**: OEM pays only for parts actually built into a shipped unit, further shifting risk downstream.
- **Real estate and facility cost allocation**: In-plant space may be leased to the supplier by the OEM at preferential rates in exchange for guaranteed service levels (a common structure in automotive "supplier parks").
- **Labor model**: In-plant supplier personnel are typically employed by the Tier 1/LSP, not the OEM, preserving a legal and operational boundary despite physical co-location — relevant for labor law, safety liability, and union jurisdiction.

### Example: Automotive Seat Sequencing

1. Seat frames, foam, and trim arrive at the sequencing center in bulk from three different Tier 2 suppliers.
2. The sequencing center receives the locked vehicle build sequence (e.g., "next 40 units") via EDI 866.
3. Operators assemble/kit seats to each vehicle's exact configuration (color, heating option, trim level) in build order.
4. Completed seats are loaded onto a sequenced dolly train in exact 1:1 vehicle order.
5. The dolly train departs on a fixed timed route, arriving at the trim line point of fit within the JIS window (commonly under 2 hours from sequencing).
6. RFID scan at point of fit confirms seat VIN-match before installation; a mismatch triggers a line-side alert.

### Risk Factors and Failure Modes

- **Single point of failure**: Because JIS eliminates buffer stock, a sequencing center outage (system failure, labor disruption, transport delay) can stop the OEM line within the buffer window — often under an hour.
- **Broadcast desynchronization**: If the sequence feed is delayed or corrupted, sequenced racks may not match the actual line order, forcing manual reconciliation or line slowdown.
- **Geographic risk concentration**: Off-site sequencing centers near a single plant create localized disruption risk (weather, labor action, transport corridor closure).
- **[Inference]** Given the tight coupling, sequencing centers are frequently cited in resilience literature as a rationale for OEMs maintaining dual-source or geographically distributed sequencing capacity for critical parts, though specific redundancy strategies vary by OEM and are not universally documented.

### Related Topics

- Just-in-Time (JIT) vs. Just-in-Sequence (JIS) delivery models
- Vehicle Build Sequence (VBS) broadcast and EDI 866/830 messaging standards
- Supplier parks and co-located industrial zones
- Milk-run logistics and cross-docking strategies
- Kanban and pull-signal systems in tiered manufacturing networks
- Consignment inventory and scan-based trading (SBT) financial models
- Automated Storage and Retrieval Systems (AS/RS) for sequencing buffers