## Bill of Materials Explosion and Where Used Analysis


### Definition

**BOM explosion** and **where-used analysis** are the two inverse traversal operations performed on a Bill of Materials (BOM) structure — a hierarchical record of every component, subassembly, and raw material required to build a parent item, along with the quantities needed at each level.

- **BOM explosion** (also called "indented BOM expansion" or "top-down traversal") takes a parent item and recursively expands it downward into all of its constituent components, sub-components, and raw materials, across as many levels as the product structure contains. It answers: *"What goes into this item, all the way down?"*
- **Where-used analysis** (also called "bottom-up traversal" or "reverse BOM lookup") takes a single component or material and traces upward through every parent assembly, subassembly, and end product that consumes it, across all applicable product lines. It answers: *"Everywhere this part is used, going all the way up."*

These are formally **inverse graph traversals over the same underlying directed acyclic graph (DAG)**: explosion traverses child-edges from a node downward; where-used traverses parent-edges from a node upward. Both operations operate on the identical BOM data structure — they are simply queries run in opposite directions.

### Structural Relationship to Supply Chain Tiering

BOM structure and supply chain tier structure are related but distinct hierarchies that are frequently — and incorrectly — conflated:

| Dimension | BOM Level | Supply Chain Tier |
| --- | --- | --- |
| What it measures | Engineering/assembly composition (parts-within-parts) | Organizational/contractual distance (company-to-company hops) |
| Graph nodes | Part numbers / material items | Legal entities / suppliers |
| Edge meaning | "is a component of" | "supplies to" |
| Ownership | Internal engineering/PLM data, usually single-company controlled | Cross-company relationship data, fragmented across multiple firms |

A single BOM level does not necessarily correspond to a single supply chain tier — a Tier 1 supplier may deliver an assembly that itself spans 4–5 internal BOM levels of its own engineering structure, none of which are visible to the focal firm's own BOM system. **BOM explosion is typically confined to a single company's engineering data**, while supply chain tiering spans multiple companies' independently-maintained BOMs, linked only where procurement records connect a purchased part number to a specific supplier and (ideally) that supplier's own sub-tier sourcing.

### BOM Explosion: Mechanics

**Single-level explosion**: expands a parent item exactly one level down, listing immediate children only.

**Indented (multi-level) explosion**: recursively expands every child, and every child's children, down to the lowest-level purchased or raw-material item — commonly visualized as an indented list where indentation depth encodes BOM level.

$$\text{Total Qty}(c) = \sum_{\text{all paths } p:\ \text{Parent} \to c} \prod_{(i,j) \in p} q_{i,j}$$

where $q_{i,j}$ is the quantity of child $j$ required per unit of parent $i$. This "quantity roll-up" or "gross-to-net multiplication" is necessary because the same low-level component can appear multiple times across different branches of the tree (a **common part**), requiring summation across all paths to get the true total requirement per finished unit.

**Explosion types in practice**:

- **Summarized explosion**: aggregates a common part's total requirement across all branches into a single line, regardless of how many subassemblies use it.
- **Indented explosion**: preserves the full tree structure, showing the same part repeated under each parent that uses it — useful for engineering/traceability but requires summarization for accurate net requirements planning.

### Where-Used Analysis: Mechanics

Where-used queries traverse the BOM graph from a specified child node upward through every parent edge, recursively, until reaching all top-level (finished-good) items that ultimately consume it.

**Single-level where-used**: lists only the immediate parent(s) of the queried component.

**Full (multi-level) where-used**: recursively traces all ancestor paths up to every finished product, often across multiple, seemingly unrelated product lines.

$$\text{Impacted Products}(c) = \{ P : \exists \text{ path } c \to P \text{ in the BOM graph} \}$$

### Key Points

- **BOM explosion drives Material Requirements Planning (MRP)** — net component requirements for a production schedule are calculated by exploding the finished-goods forecast/order quantity down through every BOM level, then netting against on-hand inventory and open orders at each level.
- **Where-used analysis is the primary tool for engineering change impact assessment** — before modifying, discontinuing, or substituting a part, engineering and quality teams run where-used to identify every affected product, preventing an isolated change from unexpectedly breaking unrelated assemblies.
- **Where-used is also central to supply disruption impact analysis** — if a supplier reports a shortage or quality issue for a specific part number, where-used analysis immediately reveals the full blast radius across the product portfolio, which is functionally the internal-BOM analog of the sub-tier "common-supplier concentration risk" problem discussed in prior topics.
- **Common parts create explosion/where-used complexity** — a fastener, gasket, or generic IC used across dozens of subassemblies and multiple end products has a "wide" where-used footprint and requires careful quantity-per aggregation during explosion to avoid double-counting or under-counting net requirements.
- **Phantom assemblies** (subassemblies that exist in engineering BOM structure for organizational/documentation purposes but are never physically built or stocked as discrete inventory items) are typically "exploded through" during MRP processing — their own components are rolled directly into the parent's requirements, bypassing the phantom level in planning calculations even though it remains in the engineering BOM.
- **Low-level coding (LLC)** is a standard MRP technique that assigns each part number the *lowest* BOM level at which it appears anywhere across all product structures, ensuring MRP processes that part's requirements only after all higher-level demands referencing it have already been calculated and netted — critical for correct sequencing when a common part appears at different depths in different product trees.
- **BOM accuracy is a prerequisite for tier-mapping accuracy** — errors or staleness in engineering BOM data (uncontrolled part number proliferation, outdated where-used records after an engineering change) directly propagate into inaccurate downstream supply chain risk assessments, since procurement/tiering systems typically derive "what do we buy from whom" from the BOM's lowest purchased-part level.

### Traversal Direction Diagram

```mermaid
flowchart TB
    subgraph Explosion["BOM Explosion (Top-Down)"]
        direction TB
        P["Finished Product"] --> SA1["Subassembly A"]
        P --> SA2["Subassembly B"]
        SA1 --> C1["Component 1"]
        SA1 --> C2["Component 2 (Common Part)"]
        SA2 --> C2
        SA2 --> C3["Component 3"]
    end
    subgraph WhereUsed["Where-Used (Bottom-Up, queried on Component 2)"]
        direction BT
        C2b["Component 2"] --> SA1b["Subassembly A"]
        C2b --> SA2b["Subassembly B"]
        SA1b --> Pb["Finished Product"]
        SA2b --> Pb
    end
```

### Example

A bicycle manufacturer's BOM for a single model:

**Indented explosion (partial):**



```
Level 0: Bicycle (Model X)
  Level 1: Frame Assembly
    Level 2: Frame (welded aluminum)
    Level 2: Bottom Bracket
      Level 3: Bearing Set (Common Part: BRG-6902)
  Level 1: Wheel Assembly (Front)
    Level 2: Hub
      Level 3: Bearing Set (Common Part: BRG-6902)
    Level 2: Rim
  Level 1: Wheel Assembly (Rear)
    Level 2: Hub
      Level 3: Bearing Set (Common Part: BRG-6902)
```

**Where-used query on BRG-6902 (Bearing Set):**



```
BRG-6902 is used in:
  - Bottom Bracket → Frame Assembly → Bicycle (Model X)  [qty 1 per bike]
  - Front Hub → Front Wheel Assembly → Bicycle (Model X)  [qty 1 per bike]
  - Rear Hub → Rear Wheel Assembly → Bicycle (Model X)   [qty 1 per bike]
  - [Also appears in Model Y, Model Z product lines — full scan required]
```

Total requirement per bicycle: 3 units of BRG-6902 (summarized explosion), even though it appears at three separate points in the indented tree. If BRG-6902's supplier reports a quality defect, the where-used query immediately reveals impact across all three sub-locations in Model X plus any other models sharing the same bearing part number — informing both an engineering response and a supplier-risk assessment scoped correctly to the true blast radius.

### Next Steps

- **Material Requirements Planning (MRP) and Net Requirements Calculation**
- **Low-Level Coding and BOM Processing Sequencing**
- **Engineering Change Management and Impact Assessment**
- **Phantom Assemblies and Planning BOM Structures**
- **Common Part Rationalization and Part Number Proliferation Control**
- **Linking Purchased-Part BOM Levels to Supply Chain Tier Data**