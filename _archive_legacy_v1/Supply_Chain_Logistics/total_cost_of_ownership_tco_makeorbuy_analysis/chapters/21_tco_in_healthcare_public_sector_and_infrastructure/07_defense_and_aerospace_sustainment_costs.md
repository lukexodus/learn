## Defense and Aerospace Sustainment Costs


### Definition and Purpose

Defense and Aerospace Sustainment Costs address the Total Cost of Ownership framework applied to military and aerospace platforms and systems — aircraft, ships, vehicles, and weapons systems — across their full operational life, a domain distinguished by extraordinarily long service lives (often 30–50+ years), extreme system complexity, sovereign/national security constraints on sourcing, and sustainment costs that typically dwarf acquisition cost by a wide margin. "Sustainment" is the defense-sector term of art for the combined operating, maintenance, and support cost incurred to keep a platform mission-capable throughout its service life, corresponding conceptually to the operating and maintenance cost categories in general TCO frameworks but embedded in a distinct acquisition and logistics ecosystem.

### Key Points

- In defense acquisition, sustainment cost is widely understood to represent the majority share of total lifecycle cost for most major weapon systems — commonly cited estimates place sustainment at 60–70%+ of total program lifecycle cost, with acquisition cost representing a comparatively smaller upfront share [Inference — the specific percentage varies substantially by platform type, program, and service branch, and general figures should not be applied to a specific program without program-specific lifecycle cost analysis]
- This cost distribution has driven a significant shift in defense acquisition policy toward considering sustainment cost explicitly at the design and acquisition decision stage, rather than treating it as a downstream consequence determined after a platform design is finalized
- Defense sustainment operates within a distinct institutional and regulatory environment — government-owned intellectual property considerations, security classification, sovereign sourcing requirements, and specialized defense acquisition regulation — that shapes sustainment cost structure and the available Make-or-Buy options differently than in commercial TCO contexts

### Core Sustainment Cost Components

#### 1. Organic (In-House/Government) Maintenance

Maintenance performed by military service personnel and government-operated depots, encompassing multiple tiers typically defined by complexity and location:

- **Organizational-level maintenance**: Routine, lower-complexity maintenance performed by unit-level personnel at the operating location
- **Intermediate-level maintenance**: More complex repair requiring specialized equipment, often performed at a regional maintenance facility
- **Depot-level maintenance**: The most extensive maintenance and overhaul work, requiring specialized facilities and equipment, often the most resource-intensive maintenance tier

#### 2. Contractor Logistics Support (CLS)

Sustainment support provided by the original equipment manufacturer or another commercial contractor under a service contract, an approach increasingly used for platforms with proprietary systems or specialized technical requirements that exceed organic maintenance capability, or where the acquiring service determines contractor support offers better value. This represents the primary Make-or-Buy decision point within defense sustainment: organic (government-performed) versus contractor logistics support, evaluated based on cost, technical capability, operational availability requirements, and strategic/sovereign considerations.

#### 3. Performance-Based Logistics (PBL)

A sustainment contracting approach in which a contractor is paid based on achieving specified performance outcomes (such as system availability or reliability rates) rather than for individual parts and labor transactions, intended to align contractor incentives with actual operational outcomes rather than maintenance activity volume — a structural parallel to outcome-based service contracting approaches seen in other TCO domains, applied specifically within defense sustainment contracting.

#### 4. Spare Parts and Supply Chain

- Initial spares provisioning at platform delivery, sized to support anticipated operational tempo and maintenance schedules
- Ongoing replenishment spares procurement over the platform's service life
- Diminishing Manufacturing Sources and Material Shortages (DMSMS) risk: as platforms remain in service for decades, original component manufacturers may discontinue production, requiring costly requalification of substitute parts or last-time-buy strategies — a sustainment cost driver with limited equivalent in most commercial TCO domains given the unusually long service lives involved

#### 5. Technical Data and Intellectual Property

- Cost of acquiring sufficient technical data rights to support organic maintenance or competitive sustainment contracting, a frequently contentious and consequential acquisition decision since inadequate technical data rights can lock a program into sole-source contractor sustainment for the platform's entire service life
- Ongoing technical data management and configuration control costs across the platform's operational life

#### 6. Modernization and Obsolescence Management

- Periodic system upgrades to address technology obsolescence (particularly electronics and software, which obsolesce far faster than the airframe, hull, or vehicle chassis they are integrated into)
- Service life extension programs, formal initiatives to extend a platform's operational life beyond its originally planned retirement, typically involving substantial structural and systems refurbishment

#### 7. Training and Manpower

- Initial and recurrent training cost for operator and maintainer personnel, a substantial recurring cost given personnel turnover across a multi-decade platform service life
- Simulator and training system costs, often a dedicated sustainment cost category distinct from the platform's own operational sustainment

### Sustainment Cost Distribution Over Platform Life

```mermaid
flowchart LR
    A[Acquisition: Development and Procurement] --> B[Initial Operating Capability]
    B --> C[Sustainment: Organic and/or Contractor Logistics Support - Recurring Annually]
    C --> D[Periodic Modernization/Service Life Extension]
    D --> C
    C --> E[Cumulative Lifecycle Cost]
    A --> E
    E --> F[Platform Retirement/Divestment]
```

### Design-Stage Sustainment Cost Consideration

Because sustainment cost represents the dominant share of total lifecycle cost, defense acquisition frameworks increasingly emphasize evaluating projected sustainment cost during platform design and source selection, rather than treating sustainment as a downstream consequence determined only after a design is finalized. Key mechanisms include:

- **Reliability and Maintainability (R&M) requirements**: Formal design requirements specifying target reliability and maintainability metrics, since a platform designed for ease of maintenance and higher reliability directly reduces downstream sustainment cost
- **Life Cycle Cost Estimation at source selection**: Evaluating competing platform or system proposals based on projected total lifecycle cost (acquisition plus estimated sustainment), consistent with the Most Economically Advantageous Tender principles covered in Public Procurement and Life Cycle Cost Evaluation, applied specifically within defense acquisition source selection criteria

### Organic vs. Contractor Logistics Support Comparison

| Factor | Organic (Government) | Contractor Logistics Support (CLS) |
| --- | --- | --- |
| Cost structure | Fixed government workforce/infrastructure investment | Contract-based, potentially more variable |
| Sovereign/security control | Full government control over sustainment capability | Dependent on contractor access, security clearance, and continuity |
| Technical data dependency | Requires sufficient technical data rights | Contractor typically retains proprietary technical data |
| Surge/wartime capability | Government-controlled capacity, directly deployable | Dependent on contract terms and contractor wartime posture |
| Best fit | Mature, high-volume, strategically critical platforms | Newer, highly proprietary, or specialized-technology platforms |

### Limitations

- Sustainment cost estimation for a platform still early in its service life carries substantial forecast uncertainty over a multi-decade projected service life, given the difficulty of forecasting technology obsolescence, operational tempo changes, and supply chain conditions decades in advance [Speculation — the degree of forecast error for very long-horizon sustainment cost estimates is difficult to quantify prospectively and is typically only assessable retrospectively against actual program history]
- The organic versus contractor logistics support decision involves sovereign and national security considerations that are not reducible to a pure cost comparison, meaning cost analysis is one input to, rather than the sole determinant of, this Make-or-Buy decision in the defense context
- Technical data rights decisions made at acquisition can have consequences for sustainment competition and cost that persist for the platform's entire multi-decade service life, making this an unusually high-stakes early decision relative to most other TCO domains where sourcing flexibility can typically be revisited more readily over an asset's life

### Related Topics

- Public Procurement and Life Cycle Cost Evaluation
- Support/Service/Warranty Costs
- Upgrade/Refresh/Obsolescence Costs
- Public Budgeting Constraints and Appropriation Cycles
- Infrastructure Asset Cost of Ownership
- Sensitivity Analysis