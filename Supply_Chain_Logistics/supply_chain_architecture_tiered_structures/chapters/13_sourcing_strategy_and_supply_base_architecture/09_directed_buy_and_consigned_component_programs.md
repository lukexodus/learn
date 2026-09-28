## Directed Buy and Consigned Component Programs


### Overview

Directed buy and consigned component programs are two related but distinct supply chain arrangements primarily used in complex, multi-tier manufacturing environments (notably automotive, electronics, and aerospace) in which a focal firm (typically an OEM) exercises direct influence over component sourcing decisions that would otherwise be made independently by its Tier 1 contract manufacturer or assembler. Both mechanisms address situations where the OEM has a strategic interest in controlling a specific component's source or ownership despite not directly performing the final assembly itself.

**Key Points**

- **Directed buy**: the OEM (buyer) mandates or strongly influences which specific supplier its Tier 1 manufacturer must use for a given component, rather than leaving that sourcing decision entirely to the Tier 1's discretion.
- **Consigned components**: the OEM retains ownership of specific components/materials, supplying them directly to the Tier 1 manufacturer for use in assembly, rather than having the Tier 1 purchase and own those components itself.
- Both mechanisms represent a form of **selective control retention** within an otherwise outsourced manufacturing relationship, conceptually related to control-motivated insourcing and quasi-integration, but applied specifically to component sourcing/ownership rather than the manufacturing process as a whole.

---

### Directed Buy Programs

#### Definition

In a directed buy arrangement, the OEM specifies (directs) that its Tier 1 manufacturer must procure a particular component from a specific, OEM-designated supplier — rather than allowing the Tier 1 to select its own preferred supplier for that component as it would under a standard, undirected outsourcing arrangement.

#### Rationale for Directed Buy

- **Leveraging OEM-level volume**: the OEM may have negotiated favorable pricing or capacity terms directly with the designated supplier based on its aggregate volume across multiple Tier 1 manufacturers or product lines — volume leverage the Tier 1 manufacturer alone could not achieve.
- **Ensuring component quality/specification control**: for components critical to product performance, safety, or differentiation, the OEM may prefer to control supplier selection directly rather than delegate this decision, paralleling the "insourcing critical components for control" logic but applied to supplier selection rather than direct production.
- **Maintaining strategic supplier relationships**: the OEM may have a broader strategic relationship (potentially including quasi-integration mechanisms such as co-investment or equity stakes) with a specific component supplier that it wishes to preserve and leverage across its full supply base, regardless of which Tier 1 manufacturer is assembling the final product.
- **Standardization across multiple Tier 1 manufacturers**: when an OEM works with multiple Tier 1 assemblers (e.g., across different product lines or plants), directing all of them to the same component supplier ensures consistency and enables the OEM to negotiate as a single aggregated buyer.
- **Managing IP or proprietary technology**: if the component embodies OEM-proprietary technology or design, directing the buy to a specific supplier (perhaps one with an existing licensing or technology-transfer agreement with the OEM) protects that intellectual property more effectively than leaving supplier selection to the Tier 1.

#### Contractual Structure

Directed buy arrangements are formalized through the OEM-Tier 1 contract, typically including:

- Explicit designation of the required supplier(s) for specified components.
- Terms governing how OEM-negotiated pricing is passed through to the Tier 1 manufacturer (and by extension, reflected in the Tier 1's pricing to the OEM for the finished assembly).
- Provisions addressing responsibility allocation if the directed supplier fails to perform (a notable complexity, discussed below).

```mermaid
flowchart TB
    OEM[OEM / Focal Firm] -->|Directs component
sourcing requirement| T1[Tier 1
Manufacturer/Assembler]
    OEM -->|Negotiates pricing/terms
directly or in parallel| DS[OEM-Designated
Component Supplier]
    T1 -->|Procures directed
component per OEM
specification| DS
    DS -->|Supplies component| T1
    T1 -->|Delivers finished
assembly| OEM
```

---

### Consigned Component Programs

#### Definition

In a consigned component arrangement, the OEM retains ownership of specific components or materials — procuring them directly itself — and supplies them to the Tier 1 manufacturer for incorporation into the assembled product, rather than having the Tier 1 purchase and take ownership of those components as part of its normal materials procurement.

#### Rationale for Consignment

- **Direct cost control on high-value or volatile-priced components**: for components with significant cost or price volatility (e.g., certain raw materials, semiconductors), the OEM may prefer to manage procurement and hedge pricing risk directly rather than having that risk (and associated markup) passed through the Tier 1's cost structure.
- **Quality and specification assurance**: retaining direct ownership and procurement control ensures the OEM has full visibility and control over the component's source and specification, without relying on the Tier 1's own procurement quality processes.
- **Protecting proprietary or sensitive components**: for components embodying significant IP, the OEM may prefer to control their supply chain directly (including potentially sourcing from a quasi-integrated or captive supplier) rather than exposing sourcing details to the Tier 1's broader supply base management.
- **Leveraging OEM-level purchasing power**: similar to directed buy, consignment allows the OEM to aggregate purchasing volume across multiple Tier 1 relationships or product lines, achieving better pricing than any individual Tier 1 could negotiate independently.
- **Inventory and working capital considerations**: consignment shifts the ownership (and associated balance-sheet/working-capital burden) of the consigned component to the OEM until the point of consumption in assembly, which can be a deliberate financial structuring choice depending on which party is better positioned to carry that inventory cost.

#### Contractual and Operational Structure

Consigned component programs typically require:

- **Title transfer terms**: explicit definition of when ownership transfers from OEM to Tier 1 (typically at the point of consumption/incorporation into the assembled product, rather than at delivery to the Tier 1's facility).
- **Inventory tracking and reconciliation processes**: since the OEM retains ownership of inventory physically located at the Tier 1's facility, robust inventory tracking (often via shared information systems) is required to reconcile consumption, remaining balances, and any loss/damage.
- **Replenishment responsibility**: definition of whether the OEM or the Tier 1 is responsible for triggering replenishment orders to the component supplier, and the associated information-sharing requirements (often resembling vendor-managed inventory processes, but with the OEM in the position typically held by the supplier in a standard VMI arrangement).
- **Risk of loss provisions**: since the OEM owns inventory located at a third party's facility, contracts must clearly allocate risk of loss, damage, or obsolescence while the material is in the Tier 1's possession.

```mermaid
flowchart TB
    OEM[OEM / Focal Firm] -->|Purchases and
owns component| CS[Component Supplier]
    CS -->|Delivers physical
component| T1[Tier 1
Manufacturer's Facility]
    T1 -.->|OEM retains
ownership until
consumption| Consigned[Consigned Inventory
at Tier 1 Facility]
    Consigned -->|Title transfers
at point of
incorporation| Assembly[Component
Incorporated into
Assembly]
    Assembly -->|Finished assembly
now owned by Tier 1,
then sold to OEM| OEM
```

---

### Comparative Summary: Directed Buy vs. Consigned Components

| Dimension | Directed Buy | Consigned Components |
| --- | --- | --- |
| Ownership of component prior to assembly | Tier 1 manufacturer (purchases from directed supplier) | OEM (retains ownership until consumption) |
| Primary control mechanism | Supplier selection mandate | Direct procurement and ownership |
| Working capital impact | Tier 1 carries component inventory cost | OEM carries component inventory cost until consumption |
| OEM's operational involvement | Lower (specifies supplier, Tier 1 manages the relationship transactionally) | Higher (OEM manages procurement, inventory tracking, and replenishment) |
| Primary rationale overlap | Volume leverage, quality/IP control, standardization | Cost/price risk control, IP protection, working capital structuring |

---

### Risk and Complexity Considerations

#### 1. Responsibility and Liability Ambiguity (Directed Buy)

A well-documented complexity in directed buy arrangements is the potential ambiguity over responsibility when the OEM-directed supplier underperforms (quality defect, late delivery): since the Tier 1 did not choose the supplier, disputes can arise over whether the Tier 1 or the OEM bears responsibility for resulting quality or delivery failures in the finished assembly — a contractual gap that well-structured directed buy agreements must explicitly address through liability allocation clauses.

#### 2. Inventory Reconciliation Complexity (Consigned Components)

Maintaining accurate, real-time visibility into consigned inventory physically located at a third-party facility requires robust information system integration; discrepancies between the OEM's recorded inventory and actual physical inventory at the Tier 1 facility (due to reporting delays, damage, or process errors) are a recurring operational challenge in consignment programs.

#### 3. Reduced Tier 1 Flexibility and Motivation

Both mechanisms constrain the Tier 1 manufacturer's normal procurement autonomy, which can reduce its incentive or ability to proactively seek cost or quality improvements for the affected component, since it does not control (or in the consignment case, does not even own) that portion of its bill of materials — a dynamic that requires active OEM engagement to ensure the directed/consigned arrangement continues to perform competitively over time.

#### 4. Financial and Tax/Accounting Complexity

Consigned inventory arrangements carry specific accounting and, in some jurisdictions, tax implications related to inventory ownership, title transfer timing, and cross-border consignment (particularly relevant if the Tier 1 facility is located in a different country than the OEM), requiring careful financial and legal structuring.

---

### Example: Illustrative Scenario

**Scenario**: An automotive OEM works with a Tier 1 electronics assembler to produce an infotainment module.

- **Directed buy application**: the OEM directs the Tier 1 to source the module's display panel exclusively from a specific display manufacturer with whom the OEM has negotiated preferential global pricing based on its aggregate volume across multiple vehicle platforms and Tier 1 partners — a volume commitment the Tier 1 alone, sourcing only for this one product line, could not have achieved independently.
- **Consigned component application**: the OEM separately consigns a proprietary microcontroller chip — embodying OEM-specific firmware and representing significant IP value — directly to the Tier 1's assembly facility, retaining ownership of the chip inventory until it is physically incorporated into the assembled module, at which point title transfers to the Tier 1 as part of the finished module sale back to the OEM.
- **Combined effect**: the OEM thereby retains meaningful control over two strategically important components (via different mechanisms suited to each component's specific risk profile — supplier relationship/volume leverage for the display, direct ownership/IP protection for the microcontroller) while still outsourcing the overall assembly process to the Tier 1 manufacturer, illustrating the selective, component-specific control logic consistent with "insourcing critical components for control," applied here through sourcing-mechanism control rather than direct production insourcing.

---

### Interaction with Prior Frameworks

- **Insourcing Critical Components for Control**: directed buy and consignment represent lighter-weight alternatives to full component insourcing — achieving meaningful control over specific components' sourcing or ownership without requiring the OEM to directly manufacture the component itself.
- **Quasi-Integration**: the OEM-designated supplier in a directed buy arrangement is often itself a quasi-integrated partner of the OEM (e.g., subject to a long-term contract or minority equity relationship), with the directed buy mechanism serving as the vehicle through which that broader relationship translates into actual Tier 1-level sourcing outcomes.
- **Tiered Outsourcing and Subcontracting Chains**: both mechanisms are specific governance tools an OEM can apply to manage risk and control within a multi-tier subcontracting structure, directly addressing the visibility and control gaps that otherwise emerge as subcontracting chains extend beyond Tier 1.
- **Total Cost of Ownership**: both mechanisms shift where certain costs (inventory carrying cost, procurement/negotiation cost, coordination cost) sit within the overall OEM-Tier 1 relationship, requiring TCO-consistent analysis to determine whether the shifted cost structure genuinely benefits the OEM once all factors are considered, rather than simply appearing advantageous based on a narrow view of unit pricing.

---

### [Inference] Selectivity in Application

Because both directed buy and consignment programs constrain the Tier 1 manufacturer's normal procurement autonomy and introduce additional contractual and operational complexity (liability allocation, inventory reconciliation), these mechanisms are generally most justifiable when applied selectively to a limited set of components meeting specific criticality criteria (high value, high IP sensitivity, or strategic supplier relationship importance) — similar to the selective logic recommended for control-motivated insourcing more broadly — rather than being applied broadly across an entire bill of materials, where the accumulated administrative complexity would likely outweigh the control benefits for lower-criticality components. This is a reasonable extension of the selectivity principle established in the insourcing-for-control discussion rather than a universally documented threshold specific to directed buy/consignment literature.

---

**Related Topics**

- Insourcing Critical Components for Control
- Quasi-Integration and Partial Ownership Structures
- Tiered Outsourcing and Subcontracting Chains
- Total Cost Evaluation of Boundary Decisions
- Vendor-Managed Inventory (VMI) as a Related Ownership/Replenishment Mechanism
- Kraljic Strategic Quadrant Sourcing Mechanisms