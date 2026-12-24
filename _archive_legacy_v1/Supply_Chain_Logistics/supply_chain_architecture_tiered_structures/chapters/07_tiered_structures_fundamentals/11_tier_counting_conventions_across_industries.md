## Tier Counting Conventions Across Industries


### Why Counting Conventions Vary

There is no single, universally standardized method for counting supply chain tiers. Different industries, regulatory bodies, and even individual firms within the same industry apply different conventions for what constitutes "Tier 1" and how tier boundaries are drawn. This creates practical interoperability problems when comparing tier-based risk disclosures, compliance reports, or sustainability metrics across organizations.

**Key Points**

- Tier numbering direction is universally consistent (Tier 1 = closest to focal firm, increasing numbers = further upstream), but *what counts as a tier boundary* is not standardized
- Cross-industry benchmarking of "tier depth" is unreliable without first normalizing the counting convention used
- Regulatory frameworks sometimes impose their own tier-counting logic that differs from an industry's internal convention, creating dual reporting burdens

### Convention 1: Transaction-Based Tiering

The most common convention: a new tier is assigned at each point where legal ownership/title of goods changes hands via a discrete transaction.

```mermaid
flowchart LR
    FF["Focal Firm"] -->|"Transaction 1<br/>(Tier 1)"| A["Supplier A"]
    A -->|"Transaction 2<br/>(Tier 2)"| B["Supplier B"]
    B -->|"Transaction 3<br/>(Tier 3)"| C["Supplier C"]
```

**Key Points**

- Used predominantly in automotive, electronics, and industrial manufacturing
- Tier count directly correlates to the number of discrete B2B sale transactions in the chain
- Straightforward to audit via purchase order and invoice trails, since each tier boundary corresponds to a paper trail

### Convention 2: Process-Stage Tiering

Tiers are assigned based on the manufacturing/processing stage a material undergoes, regardless of whether ownership formally transfers at each stage.

```mermaid
flowchart LR
    Raw["Raw Material<br/>(Tier 4)"] --> Process["Primary Processing<br/>(Tier 3)"]
    Process --> Component["Component Mfg<br/>(Tier 2)"]
    Component --> Assembly["Final Assembly<br/>(Tier 1)"]
```

**Key Points**

- Common in textiles/apparel and food/agriculture, where the same corporate entity may perform multiple processing stages without a formal ownership transfer between them
- [Inference] This convention tends to produce higher tier counts than transaction-based tiering for the same physical chain, since it counts processing steps rather than only counting ownership-transfer points
- Apparel industry-specific convention (common in Higg Index / Sustainable Apparel Coalition frameworks) [Confirmed]:
  - **Tier 1**: Cut-make-trim (CMT) — final garment assembly
  - **Tier 2**: Fabric mills, dyeing/finishing
  - **Tier 3**: Raw material processing (spinning, yarn)
  - **Tier 4**: Raw material production (cotton farms, synthetic feedstock)

### Convention 3: Regulatory/Disclosure-Defined Tiering

Some regulatory frameworks impose their own tier definitions independent of industry convention, specifically for disclosure and compliance purposes.

| Framework | Tier Definition Basis |
| --- | --- |
| SEC Conflict Minerals Rule (Dodd-Frank 1502) | Tiers defined relative to "smelter or refiner" as a fixed checkpoint, not counted numerically from the OEM |
| EU Deforestation Regulation (EUDR) | Defines "operators" and "traders" categorically rather than by numbered tier; due diligence obligation intensity varies by role, not tier number |
| CDP Supply Chain (climate disclosure) | Uses "Tier 1 supplier" strictly as "any entity a reporting company purchases directly from," which may not align with a firm's own internal Tier 1 designation if internal conventions differ |
| GHG Protocol Scope 3 | Categorizes emissions by *activity type* (purchased goods, transportation, etc.) rather than tier number at all |

[Inference] Regulatory definitions tend to prioritize enforceability and auditability over precise alignment with how a given industry organizes its own internal tier structure, which is a frequent source of reporting friction when firms must translate internal tier data into regulator-mandated categories.

### Industry-Specific Convention Comparison

```mermaid
flowchart TD
    subgraph Auto["Automotive (svg_diagram)"]
        A1["Tier 1: Systems/module<br/>assemblers"] --> A2["Tier 2: Component<br/>manufacturers"] --> A3["Tier 3: Raw material<br/>processors"]
    end
    subgraph Apparel["Apparel (svg_diagram)"]
        B1["Tier 1: CMT<br/>(garment assembly)"] --> B2["Tier 2: Fabric mills"] --> B3["Tier 3: Yarn/fiber<br/>processing"] --> B4["Tier 4: Raw fiber<br/>production"]
    end
    subgraph Food["Food/Agriculture (svg_diagram)"]
        C1["Tier 1: Processor/<br/>packager"] --> C2["Tier 2: Aggregator/<br/>cooperative"] --> C3["Tier 3: Farm/<br/>producer"]
    end
    subgraph Electronics["Electronics (svg_diagram)"]
        D1["Tier 1: Contract<br/>manufacturer (EMS)"] --> D2["Tier 2: Component<br/>supplier (PCB, chips)"] --> D3["Tier 3: Raw material<br/>(metals, minerals)"]
    end
```

**Automotive**: Historically the origin of formal "Tier 1/2/3" terminology in modern supply chain management [Confirmed], with Tier 1 specifically denoting suppliers who deliver complete systems or modules (e.g., a complete seat assembly, a complete infotainment unit) directly to the OEM assembly line, rather than individual parts.

**Apparel**: Uses the 4-tier Higg Index convention described above; notably counts *fiber production* (farming) as Tier 4 rather than treating agricultural origin as an undifferentiated "Tier N."

**Food/Agriculture**: Often compressed into fewer formal tiers because farm-level aggregation frequently happens through cooperatives or brokers that function as a single effective tier, even though many individual farms feed into that aggregation point.

**Electronics**: EMS (Electronics Manufacturing Services) providers are conventionally Tier 1 regardless of whether they perform final assembly or only sub-assembly, which differs from the automotive convention's stricter "complete system" definition of Tier 1.

### Reverse-Tier Counting Ambiguity

A further source of convention divergence: whether tier counting continues into reverse/downstream logistics using the same numbering scheme or a separate scheme entirely.

**Key Points**

- Some frameworks number downstream tiers as continuations of the same sequence (Tier 1 = direct supplier, Tier -1 = direct distributor) — uncommon but used in some control-tower software platforms
- Most industry practice keeps upstream and downstream tier counts as two entirely separate sequences, each restarting at 1 from the focal firm in their respective direction (see Upstream and Downstream Tier Concepts)
- [Unverified] There is no widely agreed convention for numbering reverse-logistics/recycling tiers relative to either the upstream or downstream sequence — practice varies significantly by firm and software platform

### Practical Implications for Cross-Firm Comparison

When comparing tier-depth metrics between organizations (e.g., in due diligence, benchmarking, or M&A supply chain assessment), the following normalization steps are advisable:

1. Confirm whether tier counts are transaction-based or process-stage-based
2. Identify whether Tier 1 is defined as "any direct supplier" or "supplier of a complete system/module" (automotive-style)
3. Check whether raw material origin is assigned an explicit tier number or left as an undifferentiated "Tier N" / "origin" designation
4. Verify whether reported tier counts include or exclude service providers (logistics, testing labs) that don't take title to physical goods

**Key Points**

- Failure to normalize conventions before comparison can produce misleading conclusions (e.g., "Company A has deeper supply chain visibility than Company B" when the difference is actually definitional, not a real visibility gap)
- Supply chain mapping software platforms frequently allow configurable tier-counting rules per deployment, which is itself a source of inconsistency when the same platform is used differently across business units within one company [Inference]

### Data Modeling Considerations

Because tier-counting conventions vary, a robust data model should decouple the *structural graph position* (computed, objective) from the *tier label applied* (convention-dependent, configurable):



```
entity(id, name, ...)
custody_edge(from_entity_id, to_entity_id, transaction_type)

-- Structural depth: computed via graph traversal, convention-independent
graph_depth(entity_id) = shortest_path_length(focal_firm, entity_id)

-- Tier label: convention-dependent, configurable per deployment/industry
tier_label(entity_id, convention_id) = f(graph_depth, convention_rules)
```

$$\text{TierLabel}(e, c) \neq \text{GraphDepth}(e) \text{ in general, since } c \text{ (the convention) may merge or split structural depth levels}$$

[Recommendation] Storing both the raw structural depth and a separately configurable convention-mapping layer allows the same underlying supply chain graph to be reported under multiple tier-counting conventions (e.g., internal automotive convention vs. a regulator's disclosure convention) without re-modeling the chain itself.

### Common Pitfalls

**Key Points**

- Comparing "Tier 1 supplier count" figures across companies or industries without first confirming both use the same convention
- Assuming a regulatory framework's tier/role definitions align with a firm's internal tiering — they frequently do not, requiring an explicit mapping layer
- Hardcoding a single industry's convention (e.g., automotive's "complete system" Tier 1 definition) into general-purpose supply chain software, which breaks when applied to apparel or food/agriculture chains with different conventions
- Treating "tier depth" as an objective measure of supply chain complexity when it may simply reflect a more granular counting convention rather than a structurally deeper chain

### Related Topics

- Tier N and Raw Material Origin
- Upstream and Downstream Tier Concepts
- Direct Versus Indirect Relationships
- Higg Index and Apparel Supply Chain Traceability Standards
- GHG Protocol Scope 3 Categorization
- Supply Chain Graph Data Modeling Patterns