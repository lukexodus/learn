## OEM, Tier 1, Tier 2, and Tier 3 Roles

### Definition and Scope

The automotive tiered supply structure organizes supply chain participants by their proximity to final vehicle assembly and their scope of design and manufacturing responsibility. Each tier occupies a distinct functional role, with responsibilities generally decreasing in system-level scope and increasing in component-level specificity as distance from the OEM increases.

### Role Definitions

**[TIER] Original Equipment Manufacturer (OEM)**

- Owns overall vehicle architecture, brand, and final assembly
- Holds ultimate accountability for vehicle safety certification, regulatory compliance, and end-customer warranty
- Defines system-level specifications and performance targets that suppliers must meet
- Manages final vehicle assembly line, integrating subsystems from multiple Tier 1 suppliers
- Typically retains control over core differentiating technologies (e.g., powertrain calibration, brand-defining software experience) while outsourcing non-differentiating subsystems

**[TIER] Tier 1 Suppliers**

- Supply complete, ready-to-integrate subsystems or modules directly to the OEM (e.g., complete seating systems, braking modules, infotainment head units)
- Carry design engineering responsibility, not merely build-to-print manufacturing; often co-develop specifications with OEM engineering teams
- Manage their own upstream supplier network (Tier 2 and beyond), effectively acting as a "mini-OEM" for their subsystem
- Bear significant capital investment risk for tooling, testing, and validation
- Typically interface with OEM through Advanced Product Quality Planning (APQP) and Production Part Approval Process (PPAP) frameworks

**[TIER] Tier 2 Suppliers**

- Supply components or sub-assemblies to Tier 1 firms rather than directly to the OEM (e.g., a sensor manufacturer supplying a braking-system Tier 1, a connector manufacturer supplying a wiring harness Tier 1)
- Generally focus on component-level manufacturing rather than system-level design, though some Tier 2 suppliers with proprietary technology (e.g., specialized semiconductor firms) exert significant technical influence despite lacking direct OEM contracts
- Typically have limited or no direct visibility into OEM vehicle programs; production planning is driven by Tier 1 forecasts and releases

**[TIER] Tier 3+ Suppliers**

- Supply raw materials, basic commodity components, or elemental inputs (e.g., steel coil, plastic resin, basic fasteners, chemical compounds)
- Operate with the least program-specific customization; often serve multiple industries beyond automotive
- Represent the deepest and least visible layer of the supply chain from the OEM's perspective, creating the greatest challenge for multi-tier risk mapping

### Comparative Role Summary

| Dimension | OEM | Tier 1 | Tier 2 | Tier 3+ |
| --- | --- | --- | --- | --- |
| Design scope | Vehicle architecture | Subsystem/module | Component | Raw material/basic part |
| OEM contract relationship | N/A | Direct | Indirect (via Tier 1) | Indirect (via Tier 2) |
| Engineering responsibility | System integration | Co-design/full design | Component design | Minimal customization |
| Typical capital intensity | Very high | High | Moderate | Variable |
| Visibility to OEM | Full | High | Low | Very low |

### Interaction and Information Flow

```mermaid
flowchart TD
    OEM[OEM: Vehicle Architecture & Final Assembly]
    T1[Tier 1: Subsystem Design & Integration]
    T2[Tier 2: Component Manufacturing]
    T3[Tier 3: Raw Material/Basic Parts]

    OEM -->|System specs, forecasts, PPAP requirements| T1
    T1 -->|Design feedback, PPAP submission| OEM
    T1 -->|Component specs, forecasts| T2
    T2 -->|Component data, quality reports| T1
    T2 -->|Material specs, forecasts| T3
    T3 -->|Material certifications| T2
```

Information and demand signals flow downstream (OEM to Tier 1 to Tier 2 to Tier 3), while design validation, quality data, and part certification flow upstream in return.

### Governance Mechanisms by Tier

- **OEM–Tier 1**: Governed by formal Advanced Product Quality Planning (APQP), Production Part Approval Process (PPAP), and long-term sourcing agreements tied to vehicle program lifecycles
- **Tier 1–Tier 2**: Often governed by Tier 1's own internal supplier quality management systems, frequently modeled on but not identical to OEM requirements
- **Tier 2–Tier 3**: Typically governed by standard commercial purchasing terms with less program-specific customization, since Tier 3 output is often more commoditized

### Key Points

- Design responsibility, not just physical proximity to assembly, is the defining differentiator between tiers — Tier 1 suppliers typically own subsystem design, while Tier 2/3 suppliers execute component-level specifications
- OEM visibility and control decrease sharply beyond Tier 1, creating structural blind spots that have driven investment in multi-tier mapping and traceability tools
- Some Tier 2 suppliers (particularly in semiconductors and specialized sensors) hold outsized technical leverage despite lacking direct OEM contracts, since their components can become program-critical bottlenecks
- Tier boundaries are not strictly rigid; a firm can simultaneously act as Tier 1 for one subsystem and Tier 2 for another OEM program, depending on contract structure

### Example

A seat manufacturer acting as a Tier 1 supplier receives system-level requirements from the OEM (comfort targets, crash safety standards, weight limits) and independently designs the seat structure, foam, and trim. This Tier 1 firm sources seat-adjustment motors from a Tier 2 supplier and basic foam chemical inputs from a Tier 3 supplier. The OEM certifies the finished seat assembly but has no direct contractual relationship with either the motor manufacturer or the foam chemical supplier, relying on the Tier 1 firm to manage that sub-network's quality and continuity.

### Risks Associated with Tiered Role Structure

- **Visibility gaps**: Limited OEM insight into Tier 2/3 capacity constraints or single-source dependencies, as demonstrated during semiconductor shortages affecting multiple vehicle programs simultaneously
- **Cascading disruption**: A disruption at Tier 3 (e.g., raw material shortage) can propagate upstream through Tier 2 and Tier 1 before becoming visible to the OEM
- **Design risk concentration**: Heavy reliance on Tier 1 design ownership means OEMs may have reduced internal engineering depth for subsystems fully outsourced over multiple vehicle generations [Inference: the degree of internal capability erosion varies by OEM and is often a deliberate strategic trade-off rather than an unintended consequence]

### Related Topics

- Advanced Product Quality Planning (APQP) and PPAP Frameworks
- Multi-Tier Supply Chain Visibility and Mapping
- Single-Source and Sole-Source Risk Management
- Supplier Quality Management System Cascading
- Evolution of the Automotive Tier System
- Semiconductor Supply Chain Risk in Automotive