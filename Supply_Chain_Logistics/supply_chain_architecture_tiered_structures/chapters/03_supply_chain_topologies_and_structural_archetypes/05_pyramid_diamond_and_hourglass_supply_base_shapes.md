## Pyramid, Diamond, and Hourglass Supply Base Shapes


### Overview

Supply base "shape" describes the relative count of participants at each tier of a supply chain when visualized as a width-by-tier diagram — how many entities exist at the raw-material tier versus sub-assembly, assembly, and final distribution tiers. The three canonical archetypes — pyramid, diamond, and hourglass — describe structurally distinct concentration patterns, each with characteristic risk, negotiating-power, and resilience profiles.

**Key Points**

- Shape is a structural description of *tier width*, not of flow volume or dollar value alone.
- The same nominal industry can exhibit different shapes at different points in its history as consolidation, outsourcing, or vertical integration reshape tier counts.
- Shape strongly predicts where bottleneck risk and supplier leverage concentrate.

### Pyramid Structure

#### Definition

A pyramid has a wide base of many raw-material or component suppliers at the bottom tier, narrowing progressively through sub-assembly and assembly, up to a small number of OEMs or brand owners at the top.

#### Characteristics

- **Base tier**: many, often fragmented and price-competitive suppliers (commodity raw materials, basic components).
- **Middle tiers**: progressively fewer, more specialized integrators.
- **Apex**: one or a handful of OEMs/brand owners who capture the majority of end-customer relationship value.

#### Example

Automotive manufacturing: thousands of raw material and basic parts suppliers (steel, rubber, fasteners) feed hundreds of Tier 2 component makers, which feed dozens of Tier 1 systems integrators (seating, electronics, powertrain modules), which feed a small number of OEM assemblers.

```mermaid
flowchart BT
    subgraph Apex["OEM / Brand Owner (few)"]
      A1[OEM]
    end
    subgraph Tier1["Tier 1 Integrators (dozens)"]
      T1a[Integrator 1]
      T1b[Integrator 2]
      T1c[Integrator 3]
    end
    subgraph Tier2["Tier 2 Components (hundreds)"]
      T2a[Comp Maker 1]
      T2b[Comp Maker 2]
      T2c[Comp Maker 3]
      T2d[Comp Maker 4]
    end
    subgraph Base["Raw Materials (thousands)"]
      Ba[Raw 1]
      Bb[Raw 2]
      Bc[Raw 3]
      Bd[Raw 4]
      Be[Raw 5]
    end
    Ba --> T2a
    Bb --> T2a
    Bc --> T2b
    Bd --> T2c
    Be --> T2d
    T2a --> T1a
    T2b --> T1a
    T2c --> T1b
    T2d --> T1c
    T1a --> A1
    T1b --> A1
    T1c --> A1
```

**Key Points**

- Power concentrates at the apex; the OEM typically dictates specifications, pricing pressure, and quality standards down through the tiers.
- Base-tier suppliers face high substitutability and thin margins due to fragmentation and competitive commoditization.
- Risk is diffuse at the base (many small failures are individually absorbable) but concentrated at the apex (loss of the OEM is catastrophic for the whole structure).

### Diamond Structure

#### Definition

A diamond narrows at both the raw-material base and the final distribution/retail top, but bulges into a large number of participants at a middle tier — typically component manufacturing, sub-assembly, or a critical technology layer.

#### Characteristics

- **Base**: relatively few raw material sources (sometimes due to natural resource concentration or IP/licensing bottlenecks).
- **Middle**: broad and fragmented — many manufacturers or integrators compete using the same narrow set of upstream inputs.
- **Top**: few distributors, brand owners, or channel gatekeepers control market access.

#### Example

Semiconductor-dependent electronics: a small number of wafer/substrate material producers (base) feed a very large number of fabless chip designers and device assemblers (middle bulge), whose output flows through a small number of major distribution/retail channels (top).

```mermaid
flowchart BT
    subgraph Top["Distribution/Retail (few)"]
      D1[Channel A]
      D2[Channel B]
    end
    subgraph Middle["Component/Assembly (many)"]
      M1[Maker 1]
      M2[Maker 2]
      M3[Maker 3]
      M4[Maker 4]
      M5[Maker 5]
    end
    subgraph Base["Raw Material (few)"]
      B1[Material Source 1]
      B2[Material Source 2]
    end
    B1 --> M1
    B1 --> M2
    B2 --> M3
    B2 --> M4
    B2 --> M5
    M1 --> D1
    M2 --> D1
    M3 --> D2
    M4 --> D2
    M5 --> D1
```

**Key Points**

- Both ends of the chain hold leverage: base-tier material owners can constrain the entire middle bulge, while top-tier channel gatekeepers control market access for the same bulge.
- The middle tier faces intense competitive pressure from both directions simultaneously — margin compression from scarce inputs above and channel-power extraction from concentrated distribution below.
- A disruption at the narrow base (e.g., a single-source raw material shortage) propagates across the entire middle bulge simultaneously, since many otherwise-competing firms share the same upstream dependency.

### Hourglass Structure

#### Definition

An hourglass is wide at both the top (many end customers/retail outlets) and the base (many raw material or component sources), but narrows sharply through a single or very small number of middle-tier "choke point" nodes through which nearly all volume must pass.

#### Characteristics

- **Base**: broad supplier pool.
- **Neck (choke point)**: one or very few critical processors, standard-setters, platform providers, or logistics gateways.
- **Top**: broad and fragmented customer/retail base.

#### Example

Global container shipping: many exporters (base) and many importers/retailers (top) route the overwhelming majority of volume through a small number of major shipping alliances, canals, or port operators (the neck).

```mermaid
flowchart BT
    subgraph TopH["Retail/Customers (many)"]
      RC1[Retailer 1]
      RC2[Retailer 2]
      RC3[Retailer 3]
    end
    subgraph Neck["Choke Point (one/few)"]
      N1[Gateway Node]
    end
    subgraph BaseH["Suppliers (many)"]
      S1[Supplier 1]
      S2[Supplier 2]
      S3[Supplier 3]
    end
    S1 --> N1
    S2 --> N1
    S3 --> N1
    N1 --> RC1
    N1 --> RC2
    N1 --> RC3
```

**Key Points**

- The neck is a single point of failure for the entire structure regardless of how diversified the base and top appear; diversification at the edges provides no protection against a neck-level disruption.
- Neck operators typically capture disproportionate margin and strategic control relative to their size, since both upstream and downstream sides depend on them.
- This shape is the most visually deceptive in risk audits: a supply base that "looks diversified" (wide base, wide customer top) can still carry catastrophic concentration risk hidden in the neck.

### Comparative Analysis

| Attribute | Pyramid | Diamond | Hourglass |
| --- | --- | --- | --- |
| Widest tier(s) | Base | Middle | Base and top |
| Narrowest tier(s) | Apex | Base and top | Neck (middle) |
| Power concentration | Apex (OEM/brand) | Base and top jointly | Neck operator |
| Primary risk location | Loss of apex customer | Base material scarcity affecting whole middle | Neck disruption affecting entire flow |
| Typical industries | Automotive, aerospace assembly | Semiconductors, specialty chemicals | Shipping/logistics, cloud infrastructure, payment rails |
| Diversification illusion risk | Low (shape is visually apparent) | Moderate | High (edges appear diversified) |

### Quantitative Concentration Measurement

Shape can be measured objectively rather than only diagrammed, using tier-level concentration indices.

**Herfindahl-Hirschman Index (HHI) per tier**, where $s_i$ is entity $i$'s share of tier volume or capacity:

$$HHI = \sum_{i=1}^{n} s_i^2 \times 10000$$

- $HHI < 1500$: unconcentrated tier (consistent with the wide portions of pyramid/diamond/hourglass shapes).
- $1500 \le HHI < 2500$: moderately concentrated.
- $HHI \ge 2500$: highly concentrated (consistent with an apex, a narrow base, or a neck).

Applying HHI tier-by-tier and plotting the result against tier position produces an empirical "shape curve" that can be compared to the three archetypes rather than relying on qualitative diagramming alone. [Inference: while HHI is a standard, well-established concentration metric in economics, its direct tier-by-tier application to supply base shape classification is an analytical technique rather than a codified industry standard, so threshold interpretation should be adapted to the specific industry's baseline concentration norms.]

### Design and Risk Mitigation Implications

**Key Points**

- **Pyramid**: mitigate apex-loss risk by diversifying end-customer/OEM relationships where contractually and commercially feasible; base-tier participants should focus on differentiation to escape pure price competition.
- **Diamond**: mitigate base scarcity risk via material substitution R&D and long-term supply agreements; mitigate top-tier channel risk via multi-channel distribution strategy.
- **Hourglass**: identify and stress-test the neck explicitly — this is the single highest-value risk mitigation action; consider deliberately investing in or qualifying an alternate neck-tier path even at higher cost, since base/top diversification does not substitute for it.
- Shape is not static — vertical integration, alternate-technology adoption, or regulatory intervention (e.g., antitrust action on a neck operator) can shift a network from one archetype toward another over time.

### Common Pitfalls

- Auditing supplier diversification only at the immediate (Tier 1) level, missing that a diamond or hourglass shape emerges only when Tier 2/3 or infrastructure-layer concentration is examined.
- Assuming "hourglass" risk applies only to physical logistics; the same shape frequently appears in payment processing, cloud hosting, certification/standards bodies, and single-supplier proprietary components.
- Treating shape classification as permanent rather than periodically re-measuring it, especially after M&A activity that can silently convert a diamond into a more extreme hourglass.

### Related Topics

- Herfindahl-Hirschman Index Applications in Supply Chain Risk
- Single-Point-of-Failure (Choke Point) Identification Methodologies
- Vertical Integration vs. Outsourcing Strategy
- Tier 2/3 Supplier Visibility and Mapping Techniques
- Mesh and Multi-Node Network Structures
- Antitrust and Regulatory Risk in Concentrated Supply Chains
- Material Substitution and Dual-Sourcing R&D Programs