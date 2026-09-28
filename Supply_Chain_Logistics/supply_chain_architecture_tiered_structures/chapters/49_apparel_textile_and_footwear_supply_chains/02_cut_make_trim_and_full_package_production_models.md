## Cut Make Trim and Full Package Production Models


### Definition and Scope

**Cut, Make, Trim (CMT)** and **Full Package (FP)** are the two dominant contractual/operational models governing the relationship between a brand and its Tier 1 apparel manufacturing factory. The distinction turns on how much of the total production process — material sourcing, design development, and logistics — the factory performs versus how much remains controlled directly by the brand. This distinction is a foundational commercial and operational parameter in apparel sourcing, directly shaping factory capability requirements, brand working capital exposure, and supply chain lead time structure.

### Cut, Make, Trim (CMT) Model

Under CMT, the factory's scope of work is limited strictly to the physical assembly labor:

- **Cutting**: cutting fabric panels according to a pattern/marker provided by the brand
- **Making**: sewing/assembling the cut panels into a finished garment
- **Trim application**: attaching trims (buttons, zippers, labels) into the finished garment

Critically, under a pure CMT arrangement, the **brand (or its designated agent) sources and supplies the fabric and trims directly to the factory**, retaining ownership of these materials throughout the production process. The factory is compensated purely for labor/conversion cost and does not take commercial ownership of the raw materials at any point.

**Structural characteristics**:

- **Brand working capital exposure**: the brand carries fabric/trim procurement cost, inventory risk, and cash-conversion-cycle burden earlier in the process, since it must purchase and ship materials to the factory before assembly can begin.
- **Brand technical capability requirement**: CMT requires the brand (or its sourcing agent) to maintain fabric sourcing expertise, mill relationships, and quality control capability for raw materials — a materially higher internal capability bar than Full Package.
- **Lower factory margin, lower factory risk**: since the factory does not bear material cost or price risk, CMT pricing to the brand is typically lower per unit than FP pricing for comparable assembly complexity, but the factory's profit margin structure is also narrower and more purely labor-cost-driven.
- **Common usage context**: CMT has historically been more prevalent in mature, established sourcing relationships and vertically sophisticated brands with strong in-house sourcing/merchandising teams (able to manage fabric mills directly), and in markets/regions where labor cost advantage is the primary driver of factory selection.

### Full Package (FP) Model

Under Full Package (also called **FOB — Free On Board — production**, though FOB technically refers to a shipping/Incoterm designation rather than the production model itself, the terms are frequently used interchangeably in industry practice), the factory takes on substantially broader responsibility:

- **Material sourcing**: the factory sources fabric and trims itself, either from its own affiliated mills or through its own supplier network, taking commercial ownership and price risk on these materials.
- **Production planning and execution**: the factory manages the full production process from raw material procurement through finished, packed goods.
- **Sometimes extends to product development support**: more sophisticated FP factories/vendors may offer design development, technical pattern-making, and sampling support, effectively functioning as a quasi-product-development partner rather than a pure manufacturing execution partner — this extended capability is sometimes distinguished with the term **"Full Package Plus"** or **"OEM/ODM"** framing (Original Design Manufacturer), discussed further below.
- **Logistics responsibility**: FP factories typically also manage export documentation and shipping to the point specified in the commercial terms (e.g., FOB port of origin, or in some arrangements further, to a named destination).

**Structural characteristics**:

- **Reduced brand working capital exposure**: the brand generally pays for finished goods upon shipment or delivery (per agreed payment terms), rather than funding raw material procurement separately and earlier in the cycle.
- **Lower internal sourcing capability requirement for the brand**: FP allows brands with smaller internal sourcing/merchandising teams — including many smaller and mid-sized brands — to access production capability without needing deep in-house fabric sourcing expertise.
- **Higher unit price, bundled risk transfer**: FP pricing to the brand is typically higher per unit than equivalent CMT pricing, reflecting the material cost, financing cost, and price risk the factory now bears and passes through in its quoted price.
- **Reduced brand-side raw material quality control granularity**: since the factory selects its own fabric/trim suppliers (often undisclosed to the brand in detail), the brand's visibility into and control over Tier 2/3 supplier selection is generally lower under FP than under CMT, where the brand's own sourcing team directly selects and audits the mill.

```mermaid
flowchart TD
    subgraph CMT["CMT Model"]
        A1[Brand sources fabric/trim directly] --> B1[Brand ships materials to factory]
        B1 --> C1[Factory: Cut, Make, Trim - labor only]
        C1 --> D1[Finished goods to brand]
    end

    subgraph FP["Full Package Model"]
        A2[Factory sources fabric/trim itself] --> B2[Factory manages full production]
        B2 --> C2[Factory: Cut, Make, Trim + Materials]
        C2 --> D2[Finished, packed goods to brand - FOB or agreed terms]
    end
```

### Comparative Structural Analysis

| Dimension | CMT | Full Package |
| --- | --- | --- |
| Material sourcing responsibility | Brand | Factory |
| Brand working capital exposure | Higher (funds materials early) | Lower (pays closer to finished goods) |
| Brand sourcing capability required | High (needs mill relationships) | Lower |
| Factory margin structure | Labor-cost-driven, narrower | Includes material markup, broader |
| Brand visibility into Tier 2/3 | Higher (brand selects mill directly) | Lower (factory selects, often undisclosed in detail) |
| Typical unit price to brand | Lower | Higher |
| Common brand profile | Larger brands with strong sourcing teams | Smaller/mid-size brands, or brands prioritizing simplicity |

**Key Points**

- Many real-world sourcing relationships operate as **hybrid models**, where certain fabrics (e.g., a brand's proprietary or strategically important fabric) are supplied CMT-style by the brand while other trims or secondary materials are sourced FP-style by the factory — meaning CMT and FP function more as a spectrum of material sourcing responsibility allocation than as two strictly binary categories.
- The choice between CMT and FP is fundamentally a **capability and risk allocation decision** rather than a simple cost-minimization choice — a brand's decision depends on its internal sourcing team maturity, working capital position, desired supply chain visibility, and strategic priority around fabric innovation/exclusivity.

### OEM and ODM — Extended Full Package Models

Beyond standard Full Package, two further classifications describe factories offering design-level involvement:

- **OEM (Original Equipment Manufacturer)**: the factory manufactures a product to the brand's own design specifications — functionally similar to standard Full Package, with the brand retaining design ownership and the factory executing production.
- **ODM (Original Design Manufacturer)**: the factory offers its own pre-developed designs, patterns, or product concepts that a brand can select, customize (colorway, minor design tweaks, branding), and private-label — commonly used by brands seeking to reduce product development lead time and cost by leveraging a factory's existing design library rather than developing garments from scratch.

[Inference] ODM arrangements are generally more common in categories with faster fashion cycles and lower per-style differentiation expectations (basics, private label programs) than in categories where a brand's design identity is a primary competitive differentiator, since ODM inherently limits design exclusivity — though the degree of adoption varies considerably by brand positioning and category.

### Working Capital and Payment Term Implications

The CMT/FP distinction has direct downstream implications for **Incoterms** and payment structuring:

- **CMT arrangements** commonly pair with **Letter of Credit (L/C)** or **Cost, Insurance, and Freight (CIF)**-adjacent financing structures where the brand's material shipments to the factory require their own separate logistics and customs handling (particularly complex when fabric crosses a border to reach the factory, as is common — e.g., fabric woven in one country, assembled in another).
- **FP arrangements** typically settle under standard trade terms such as **FOB (Free On Board)** at the factory's export port, with payment commonly structured via L/C, open account terms, or increasingly, supply chain finance programs where a bank or fintech intermediary provides early payment to the factory against the brand's payment obligation (improving factory cash flow without requiring the brand to pay earlier itself).
- [Unverified] The relative prevalence of specific payment mechanisms (traditional L/C vs. open account vs. supply chain finance platforms) varies considerably by region, brand size, and factory relationship maturity, and has been shifting over recent years with growth in fintech-enabled trade finance, so current-state proportions should not be assumed static.

**Example**

A mid-size apparel brand launching a new denim line without an in-house fabric sourcing team would typically select a Full Package denim factory (often located in a region with vertically integrated denim mills, such as certain manufacturing hubs in South/Southeast Asia or parts of Latin America) that sources its own denim fabric, manages washing/finishing subcontractors, and delivers finished, packed jeans FOB — versus a large established denim brand with dedicated fabric sourcing staff, which might instead specify a proprietary fabric weave from a preferred mill directly and ship that fabric to a CMT-based cut-and-sew factory to preserve exclusive control over its signature fabric characteristics.

**Related Topics**

- Brand, Sourcing Agent, Factory, Mill, and Fiber Tier Structure
- Incoterms and Trade Payment Structures in Apparel Sourcing (FOB, CIF, L/C)
- Supply Chain Finance and Factory Cash Flow Programs
- ODM Product Development and Design Library Sourcing Models
- Vertically Integrated Denim Manufacturing Hubs
- Tier 1 Factory Social Compliance and Audit Programs