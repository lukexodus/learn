## Component Commonality and Standardization

### Conceptual Foundation

**Component Commonality** is the deliberate engineering and procurement practice of reusing identical or near-identical components across multiple products, product variants, or platforms, rather than designing unique parts for each. **Standardization** is the broader governance discipline that establishes and enforces the rules, catalogs, and approval processes by which commonality is achieved and sustained over time. Commonality is the *outcome*; standardization is the *mechanism* that produces and maintains that outcome.

- **Common Part**: A single part number used across two or more distinct end products or BOM branches.
- **Platform**: A shared underlying architecture (mechanical, electrical, or software) from which multiple end products are derived through controlled variation.
- **Variant Point (Differentiation Point)**: The specific BOM level or process step at which a common platform diverges into distinct product configurations.

[Inference] Commonality strategies are most effective when the variant point is pushed as far downstream (toward Level 0) as possible — a principle often called *late-point differentiation* or *postponement*. This is a design and process objective, not a guarantee, and its feasibility depends heavily on the specific product's technical constraints.

### Measuring Commonality

Several quantitative indices are used industry-wide to measure the degree of commonality across a product family. These are standard, well-documented formulas.

**Degree of Commonality Index (DCI)**, originally formalized by Martin & Ishii:

$$DCI = \frac{\sum_{i=1}^{d} f_i}{d}$$

Where $f_i$ is the number of products using component $i$, and $d$ is the total number of distinct components across the product family. A higher DCI indicates greater reuse per component.

**Commonality Index (CI)**, a simpler ratio-based metric:

$$CI = 1 - \frac{p_d - p_1}{p_1 \times (N - 1)}$$

Where $p_d$ is the total number of distinct parts across the family, $p_1$ is the number of parts in a single representative product, and $N$ is the number of products in the family. $CI$ ranges from 0 (no commonality) to 1 (complete commonality).

**Key Points**

- These indices are diagnostic, not prescriptive — a DCI target is meaningless without also tracking whether forced commonality is degrading individual product performance (over-engineering low-end variants or under-engineering high-end variants to fit a shared part).
- [Inference] Organizations frequently compute these metrics at the Level 1–2 BOM range because component-level (Level 3–4) commonality tracking, while more granular, generates significant data management overhead without proportional decision value in most industries.

### Standardization Governance Structure

Standardization requires an organizational structure and dataset independent of any single product's BOM. The core artifact is a **Preferred Parts List (PPL)**, sometimes called an **Approved Vendor List (AVL)** when tied to sourcing, or a **Component Library** in engineering PLM systems.

```mermaid
flowchart TD
    A["New Part Request (NPR)"] --> B{"Does an equivalent<br/>part exist in the<br/>Preferred Parts List?"}
    B -->|Yes| C["Reject NPR;<br/>direct engineer to<br/>existing part number"]
    B -->|No| D["Standardization Review Board (SRB)<br/>evaluates request"]
    D --> E{"Approved?"}
    E -->|No| F["NPR denied;<br/>engineer revises design"]
    E -->|Yes| G["New part added to PPL<br/>with classification tags"]
    G --> H["Part released into<br/>Engineering BOM"]
```

- **Standardization Review Board (SRB)**: A cross-functional body (design engineering, procurement, quality, manufacturing) with authority to approve or reject new part numbers, distinct from an individual engineer's design authority.
- **Part Proliferation Control**: The active governance process preventing uncontrolled growth of near-duplicate part numbers (e.g., twelve electrically-identical resistors differing only by an unnecessary package tolerance variation).
- **Group Technology (GT) Coding**: A classification scheme assigning parts a structured code based on shape, function, and manufacturing process attributes, enabling engineers to search for "does something like this already exist" before requesting a new part.

### Commonality Strategies Mapped to Product Architecture

| Strategy | Description | Supplier Tier Impact |
| --- | --- | --- |
| **Component Sharing** | Identical part used across unrelated product lines | Concentrates volume with fewer Tier 1/2/3 suppliers, increasing leverage |
| **Modular Platform** | Shared subassembly (Level 1) with interchangeable modules | Tier 1 suppliers design to a stable interface spec, reducing engineering churn |
| **Parametric Scaling** | Same design scaled dimensionally (e.g., bolt lengths, wire gauges) | Suppliers manage fewer tooling/die variants |
| **Component Swapping** | Distinct components inserted at a common physical/electrical interface | Enables late-point differentiation; supports dual-sourcing at the variant point |

**Example**

A vehicle platform sharing a single Level 1 chassis architecture across sedan, hatchback, and crossover variants, with differentiation introduced only at Level 0 (body panels, suspension tuning). The chassis Tier 1 supplier sees consolidated volume across all three products, while body-panel Tier 2 suppliers remain variant-specific.

### The Standardization–Commonality Tradeoff Matrix

Standardization is not cost-free; it trades design flexibility and per-product optimization for supply chain simplification.

```mermaid
graph LR
    subgraph Benefits["Benefits of Commonality"]
        B1["Reduced inventory SKUs"]
        B2["Volume-based supplier leverage"]
        B3["Simplified quality/inspection processes"]
        B4["Faster new product introduction"]
    end
    subgraph Costs["Costs of Over-Standardization"]
        C1["Design compromise on niche products"]
        C2["Single-part risk concentration"]
        C3["Barrier to component-level innovation"]
        C4["Obsolescence cascades across product lines"]
    end
```

[Inference] The most significant, frequently underestimated cost of aggressive commonality is risk concentration: a single common part failure, quality escape, or supply disruption can simultaneously impact every product line depending on it, whereas a proliferated (non-common) part architecture isolates that failure to a single product. This risk-diversification tradeoff is a standard supply chain resilience consideration, though its magnitude is highly context- and industry-dependent.

### Data Model for Commonality Tracking

```sql
CREATE TABLE part_master (
    part_id           VARCHAR(32) PRIMARY KEY,
    description       TEXT,
    gt_code           VARCHAR(16),      -- Group Technology classification
    ppl_status        VARCHAR(16),      -- 'preferred', 'restricted', 'obsolete'
    approved_date     DATE
);

CREATE TABLE product_part_usage (
    product_id        VARCHAR(32) NOT NULL,
    part_id           VARCHAR(32) REFERENCES part_master(part_id),
    bom_level         INTEGER NOT NULL,
    quantity_per      DECIMAL(10,4) NOT NULL,
    PRIMARY KEY (product_id, part_id)
);

-- Commonality index computed as a derived view
CREATE VIEW commonality_metrics AS
SELECT
    part_id,
    COUNT(DISTINCT product_id) AS product_usage_count,
    SUM(quantity_per) AS total_annual_demand
FROM product_part_usage
GROUP BY part_id
ORDER BY product_usage_count DESC;
```

The `ppl_status` field is the enforcement hook: engineering CAD/PLM tools query this table at design time to warn or block engineers attempting to introduce a new part number when a `'preferred'` status part with equivalent GT code already exists.

### Interface Standardization as an Enabler

Component-level standardization depends on **interface standardization** — fixing the mechanical, electrical, or data interface between a component and its parent assembly so that internally different components remain interchangeable from the parent's perspective.

- **Mechanical**: Standardized mounting hole patterns, connector types, fastener classes.
- **Electrical**: Standardized voltage/signal specifications, pinouts, connector families.
- **Software/Firmware**: Standardized APIs or communication protocols (e.g., a common CAN bus message format) allowing a supplier's electronic control unit to be swapped without requiring changes to the surrounding harness or software stack.

This principle underlies **modular BOM design**, in which a Level 1 module is treated as a "black box" by the OEM, with the supplier free to redesign the module's internal Level 2/3 content as long as the external interface contract at Level 1 remains unchanged. This decouples internal supplier innovation cycles from OEM release cycles, provided the interface contract is version-controlled and formally change-managed.

### Governance Risks and Failure Modes

- **Silent Proliferation**: Parts introduced outside SRB governance during accelerated development cycles, later discovered during BOM audits — a common source of PPL data decay.
- **False Commonality**: Two parts sharing a part number but differing in an unmanaged attribute (a supplier-side manufacturing process change not reflected in engineering documentation), creating latent quality risk across all consuming products.
- **Obsolescence Cascade**: When a heavily common part reaches end-of-life, every product line using it requires simultaneous requalification — the inverse of the volume-leverage benefit standardization was intended to provide.

**Next Steps**

- Design for Manufacturability and Assembly (DFMA) as a Complement to Commonality
- Platform-Based Product Architecture and Modular Design Principles
- Preferred Parts List (PPL) Governance and PLM System Integration
- Late-Point Differentiation and Supply Chain Postponement Strategies
- Component Obsolescence Management (Last-Time-Buy Planning)
- Group Technology (GT) Coding Schemes for Part Classification