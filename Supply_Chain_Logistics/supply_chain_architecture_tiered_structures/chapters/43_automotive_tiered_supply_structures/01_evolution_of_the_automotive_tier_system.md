## Evolution of the Automotive Tier System


### Historical Origins

The automotive tier system emerged from the shift away from vertically integrated manufacturing, in which a single automaker performed nearly all production internally, toward a distributed network of specialized external suppliers. Early 20th-century automakers (e.g., Ford's River Rouge model) pursued near-total vertical integration, controlling raw material extraction through final assembly. Rising product complexity, capital constraints, and the pursuit of specialization economics progressively pushed automakers to outsource subsystems, giving rise to the layered supplier structure now known as the tier system.

### The Foundational Tier Structure

**[TIER] Original Equipment Manufacturer (OEM)**

The focal firm that designs, brands, markets, and assembles the final vehicle. Owns the vehicle architecture and retains authority over system-level integration decisions.

**[TIER] Tier 1 Suppliers**

Supply complete subsystems or modules directly to the OEM (e.g., seating systems, infotainment units, braking systems). Tier 1 suppliers typically carry design responsibility (not just build-to-print manufacturing) and interface directly with OEM engineering teams.

**[TIER] Tier 2 Suppliers**

Supply components or sub-assemblies to Tier 1 firms rather than directly to the OEM (e.g., a sensor manufacturer supplying a braking-system Tier 1). Tier 2 firms rarely have direct engineering relationships with the OEM.

**[TIER] Tier 3+ Suppliers**

Supply raw materials, basic components, or commodity parts further upstream (e.g., steel, resins, fasteners, basic electronic components).

### Key Evolutionary Phases

**[PHASE] Phase 1 — Vertical Integration (early-to-mid 20th century)**

OEMs owned most production capacity, including steel mills, glass plants, and component fabrication, minimizing external dependency but at the cost of capital intensity and flexibility.

**[PHASE] Phase 2 — Outsourcing and Tier Formation (1970s–1990s)**

Driven by cost pressure, Japanese lean manufacturing influence, and increasing component complexity, OEMs began systematically outsourcing subsystem design and production, formalizing the Tier 1/Tier 2/Tier 3 hierarchy. Just-in-Time (JIT) delivery models matured during this period, requiring closer geographic and informational coupling between OEMs and Tier 1 suppliers.

**[PHASE] Phase 3 — Modularization and Systems Integration (1990s–2010s)**

Tier 1 suppliers evolved from component manufacturers into systems integrators, assuming design ownership of entire modules (e.g., complete door systems, cockpit modules) and coordinating their own upstream Tier 2/3 networks. This shifted significant engineering risk and R&D investment downstream from the OEM.

**[PHASE] Phase 4 — Electrification and Software-Defined Vehicles (2010s–present)**

The rise of electric powertrains, battery supply chains, and software-centric vehicle architectures has introduced new tier participants (battery cell manufacturers, semiconductor foundries, software platform providers) and disrupted traditional tier boundaries, since some OEMs have re-integrated certain functions (e.g., battery cell production, in-house software stacks) to control strategically critical technology.

### Structural Diagram

```mermaid
flowchart TD
    OEM[OEM / Focal Firm]
    T1A[Tier 1: Braking Systems]
    T1B[Tier 1: Infotainment]
    T1C[Tier 1: Battery Pack Integration]
    T2A[Tier 2: Sensors]
    T2B[Tier 2: Semiconductor Modules]
    T3A[Tier 3: Raw Steel/Resin]
    T3B[Tier 3: Battery Cell Chemistry Inputs]

    OEM --> T1A
    OEM --> T1B
    OEM --> T1C
    T1A --> T2A
    T1B --> T2B
    T1C --> T2B
    T2A --> T3A
    T2B --> T3B
```

### Drivers of Structural Change

- **Cost specialization**: Suppliers achieve economies of scale across multiple OEM customers that a single automaker cannot replicate internally
- **Risk transfer**: OEMs shift engineering and capital risk for subsystem development onto Tier 1 firms
- **Technology complexity**: Advanced Driver Assistance Systems (ADAS), electrification, and connectivity require specialized domain expertise concentrated in dedicated suppliers rather than generalist OEM engineering teams
- **Selective re-integration**: Strategically critical technologies (battery cells, proprietary software/silicon) have prompted some OEMs to reverse historical outsourcing trends, forming joint ventures or wholly owned subsidiaries for these functions [Inference: the extent of re-integration varies significantly by OEM and region, and trends are still developing]

### Key Points

- The tier system evolved from OEM vertical integration toward distributed, specialized supplier networks, with Tier 1 firms progressively absorbing design responsibility, not just manufacturing
- Electrification and software-defined vehicle architecture are actively reshaping tier boundaries, introducing new supplier categories (cell manufacturers, chip foundries, software platforms) that do not map cleanly onto the traditional hierarchy
- Selective vertical re-integration by OEMs in battery and software domains represents a partial reversal of the decades-long outsourcing trend, driven by strategic control concerns rather than cost alone
- Tier 2 and Tier 3 suppliers typically lack direct OEM engineering relationships, creating visibility and risk-management challenges addressed by supply chain mapping and multi-tier traceability initiatives

### Example

A Tier 1 supplier of electric vehicle battery packs may integrate battery cells purchased from a Tier 2 cell manufacturer, which in turn sources lithium, cobalt, and nickel compounds from Tier 3 material processors. The OEM interfaces primarily with the Tier 1 pack integrator for system-level performance and safety certification, while having limited direct visibility into Tier 2/3 material sourcing — a structural gap that has driven increased OEM investment in multi-tier supply chain mapping tools.

### Contemporary Challenges

- **Semiconductor dependency**: The 2020–2022 chip shortage exposed the fragility of deep, opaque Tier 2/3 semiconductor dependencies that OEMs had limited direct visibility into
- **Battery supply chain concentration**: Geographic concentration of cell and raw material production (e.g., specific regions dominating lithium refining) introduces geopolitical and single-source risk
- **Software supplier emergence**: Software and connectivity providers increasingly function as a parallel "tier" structure alongside traditional hardware tiers, with different contracting, IP, and update-cycle norms

### Related Topics

- Multi-Tier Supply Chain Visibility and Mapping
- Battery Supply Chain Architecture (Cell-to-Pack)
- Semiconductor Supply Chain Risk in Automotive
- Risk Transfer and Design Responsibility in Tier 1 Contracts
- Vertical Re-Integration Strategies in Electrification
- Just-in-Time (JIT) and Just-in-Sequence (JIS) Delivery Models