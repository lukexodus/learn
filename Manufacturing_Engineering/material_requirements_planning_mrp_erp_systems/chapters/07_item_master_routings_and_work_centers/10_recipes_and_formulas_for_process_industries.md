## Recipes and Formulas for Process Industries


### Overview

A Recipe (also called a Formula in process manufacturing ERP terminology) is the process industry equivalent of a discrete manufacturing BOM and routing combined — it defines both the ingredients/materials required and the processing steps used to produce a batch of product, but with fundamental structural differences driven by the nature of process manufacturing: variable yields, proportional/percentage-based quantities, co-products and by-products, and quality attributes that discrete BOMs generally do not need to model. Process industries — chemicals, food and beverage, pharmaceuticals, cosmetics, paints and coatings — require ERP configurations that accommodate these characteristics, and most major ERP systems provide a distinct process manufacturing module (separate from, but interoperable with, the discrete manufacturing BOM/routing module) to handle this.

### Recipe vs. Discrete BOM: Key Structural Differences

| Aspect | Discrete BOM | Process Recipe/Formula |
| --- | --- | --- |
| Quantity Basis | Fixed quantity-per unit (e.g., 2 bolts per assembly) | Often percentage or ratio-based, scaled to batch size |
| Output | Single, discrete, identical unit output | Batch output, potentially with yield variability |
| Co-products/By-products | Rare; generally one parent, one output | Common; a single batch can yield multiple saleable outputs simultaneously |
| Yield | Assumed 100% (unit produced = unit planned) unless scrap factor applied | Variable yield is standard; actual output quantity often differs from theoretical/planned quantity |
| Ingredient Substitution | Governed by engineering-approved alternates, relatively rigid | Often governed by formulation flexibility rules (e.g., substitute within a specification range) |
| Quality/Potency Attributes | Typically not embedded in BOM structure | Often embedded — ingredient potency, moisture content, assay value directly affect required quantity |
| Units of Measure | Typically discrete (each, count) | Frequently weight/volume-based with catch-weight considerations (see Units of Measure and Conversions) |

### Recipe/Formula Structure

```mermaid
flowchart TD
    A[Recipe/Formula Header] --> B[Ingredient List with Percentages/Quantities]
    A --> C[Process Steps/Stages]
    A --> D[Co-Products and By-Products]
    A --> E[Yield and Scaling Parameters]
    A --> F[Quality Specifications]
    C --> G[Step 1: Mix]
    C --> H[Step 2: Heat/React]
    C --> I[Step 3: Cool/Stabilize]
    C --> J[Step 4: Fill/Package]
```

**Key Points**

- **Ingredient list**: Materials required, expressed either as absolute quantities for a standard batch size or as percentages of total batch weight/volume that scale automatically with batch size changes.
- **Process steps/stages**: Analogous to routing operations but often includes process-specific parameters (temperature, mixing time, reaction time, pH targets) in addition to time and work center/equipment assignment.
- **Co-products and by-products**: Defined outputs beyond the primary product — a co-product has significant independent economic value (e.g., in oil refining, multiple fuel grades from one crude oil batch), while a by-product is typically lower-value or a waste stream with some recovery value.
- **Yield parameters**: The expected relationship between input quantity and output quantity, since process reactions frequently do not convert 100% of input mass/volume into usable output.
- **Quality specifications**: Target and acceptable-range values for measurable product attributes (concentration, viscosity, pH, moisture content) that may be tested and recorded as part of batch release.

### Percentage-Based Formulation and Scaling

**Key Points**

- A defining characteristic of process recipes is that ingredient quantities are frequently defined as a **percentage of total batch weight or volume** rather than a fixed absolute quantity, allowing the same formula to be scaled to any batch size without redefining the recipe.

**Formula — Scaling a Percentage-Based Recipe**

$$Q_{ingredient} = \%_{ingredient} \times Batch\ Size$$

**Example — Percentage-Based Formula for a 1,000 kg Batch**

| Ingredient | Percentage | Quantity (1,000 kg batch) | Quantity (2,500 kg batch) |
| --- | --- | --- | --- |
| Base Resin | 65% | 650 kg | 1,625 kg |
| Solvent | 20% | 200 kg | 500 kg |
| Pigment | 8% | 80 kg | 200 kg |
| Additive Package | 5% | 50 kg | 125 kg |
| Catalyst | 2% | 20 kg | 50 kg |
| **Total** | **100%** | **1,000 kg** | **2,500 kg** |

This structure allows a single master recipe to support any batch size within the process's operationally feasible range, with the ERP system automatically recalculating absolute ingredient quantities when a specific batch order is created.

### Yield and Variable Output

**Key Points**

- **Theoretical yield**: The output quantity that would result if the process converted 100% of input material into usable output with no loss.
- **Actual/expected yield**: The realistic output quantity accounting for typical process losses (evaporation, reaction inefficiency, trim/scrap, quality rejects).

**Formula — Yield Percentage**

$$\text{Yield \%} = \frac{\text{Actual Output Quantity}}{\text{Theoretical Output Quantity}} \times 100$$

**Example**

A batch recipe consumes 1,000 kg of total input ingredients. Based on historical process performance, expected yield is 92%.

$$\text{Expected Output} = 1{,}000 \times 0.92 = 920 \text{ kg}$$

- MRP for process industries must plan **input quantities based on required output**, working the yield percentage in reverse — if 920 kg of finished product is required, the system must plan for approximately 1,000 kg of input ingredients (accounting for the expected 8% process loss), a materially different calculation than the 1:1 assumption typically used in discrete BOM explosion.

$$\text{Required Input} = \frac{\text{Required Output}}{\text{Yield \%}}$$

- Yield variability between batches (a real batch may yield 88% one run and 95% the next, due to raw material quality, equipment condition, or process control variation) introduces planning uncertainty that discrete manufacturing with consistent unit-for-unit BOM consumption does not typically face to the same degree.

### Co-Products and By-Products

**Key Points**

- **Co-products**: Multiple economically significant outputs produced simultaneously from a single batch/process run, each requiring its own cost allocation logic since a single input cost pool must be distributed across multiple valuable outputs.
- **By-products**: Secondary outputs of comparatively minor value relative to the primary product, sometimes with recovery/resale value (e.g., a chemical by-product sold to another industry) and sometimes representing waste/disposal cost.
- **Cost allocation methods for co-products** commonly include:
  - **Physical/quantity-based allocation**: Cost distributed proportionally to output quantity (weight or volume) of each co-product.
  - **Relative sales value allocation**: Cost distributed proportionally to the relative market value of each co-product — often preferred when co-products differ significantly in value per unit, since quantity-based allocation would otherwise misrepresent profitability.
  - **Net realizable value (NRV) method**: Used when co-products require further processing after the split-off point; allocates joint cost based on final sales value minus remaining processing cost.

**Example — Relative Sales Value Allocation**

| Co-Product | Output Quantity | Market Value/kg | Total Value | Allocated Joint Cost (of $5,000 total) |
| --- | --- | --- | --- | --- |
| Product A | 600 kg | $12/kg | $7,200 | $3,600 (72% of value → 72% of cost... see note) |
| Product B | 400 kg | $4/kg | $1,600 | $800 |

[Note: relative sales value allocation apportions joint cost in proportion to each co-product's share of total sales value at split-off, not simply its output quantity share — this distinguishes it from quantity-based allocation and is the standard method referenced in process industry cost accounting practice.]

### Process Manufacturing Order Types

| Order Type | Description |
| --- | --- |
| Batch Process Order | Discrete batch produced according to a specific recipe, with a defined start and end (most common) |
| Continuous Process Order | Ongoing production run over an extended period, common in continuous-flow process industries (e.g., certain chemical or refining operations) |
| Campaign Production | A planned series of batches run sequentially using the same equipment setup before changing over to a different product, balancing setup/cleaning time against demand |

### Recipe Version Control and Regulatory Considerations

**Key Points**

- In regulated process industries (pharmaceuticals, food and beverage, cosmetics), recipe/formula changes are subject to formal change control analogous to discrete manufacturing's Engineering Change Management (ECR, ECO, ECN — see Engineering Change Management: ECR, ECO, and ECN), often with additional regulatory approval requirements (e.g., FDA-regulated formula changes may require validation batches and regulatory filing updates before implementation).
- Batch genealogy/traceability — the ability to trace which specific raw material lots went into which specific finished product lots — is frequently a regulatory requirement (particularly in pharmaceuticals and food safety contexts) and depends on accurate, lot-controlled recipe execution recording within the ERP system.
- Master recipe vs. site-specific recipe: Many organizations maintain a master/global recipe with the core formulation, with site-specific recipe variants accounting for local equipment differences, available raw material substitutions, or regulatory variations by region.

### Common Pitfalls

- **Treating process yield as fixed when it is inherently variable**: Planning input requirements against a single static yield assumption without accounting for natural batch-to-batch variability, causing systematic under- or over-procurement of raw materials.
- **Co-product/by-product cost allocation method inconsistently applied**: Switching allocation methods between periods or products without clear justification, undermining comparability of profitability analysis across product lines.
- **Percentage-based formulas not validated against minimum/maximum practical batch sizes**: A formula scaled mathematically to a batch size that exceeds equipment capacity or falls below a practical minimum mixing quantity, producing a technically calculated but operationally infeasible order.
- **Recipe changes made without formal change control**: Ad hoc formula adjustments made at the production level (common in food and chemical processing to compensate for raw material variability) without updating the system of record, breaking the linkage between planned and actual formulation and undermining traceability.
- **Ignoring raw material potency/assay variability in planning**: Some process ingredients (particularly in pharmaceuticals and specialty chemicals) vary in active concentration between lots, requiring formula quantity adjustment per lot to achieve consistent finished product potency — a planning complexity with no direct discrete-manufacturing analog. [Behavior and required adjustment logic vary substantially by specific ERP process manufacturing module configuration and industry regulatory requirements.]

### Related Topics

- Units of Measure and Conversions
- BOM Accuracy Auditing
- Standard Cost Roll-Up from the BOM
- Engineering Change Management: ECR, ECO, and ECN
- Batch/Lot Traceability and Genealogy
- Co-Product and By-Product Costing Methods
- Routings and Operations: Setup, Run, Queue, Move, and Wait Times
- Quality Management and Batch Release Testing