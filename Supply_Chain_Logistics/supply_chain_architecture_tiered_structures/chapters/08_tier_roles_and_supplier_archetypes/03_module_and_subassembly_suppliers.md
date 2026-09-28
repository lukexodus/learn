## Module and Subassembly Suppliers


### Definition and Scope

Module and subassembly suppliers are Tier 1 (occasionally Tier 2) supplier archetypes that produce pre-combined functional units composed of multiple individual components, positioned between raw single-component suppliers and the full system integrators covered in the prior topic. This topic distinguishes the module/subassembly role specifically — a narrower, more bounded scope than full system integration — and examines how it fits within the broader supplier archetype spectrum.

**Key Points**

- **Module**: A self-contained functional unit that performs a discrete function and can typically be installed, tested, and (in some designs) replaced as a single unit — e.g., a power supply module, a display module, a door module
- **Subassembly**: A partially completed assembly of multiple components that will be further integrated into a larger system, but which does not necessarily constitute a complete standalone function on its own — e.g., a wire harness segment, a partially machined bracket assembly, a pre-assembled fastener kit
- The distinction between module and subassembly is one of functional completeness: a module is typically functionally testable and independently meaningful, while a subassembly is an intermediate manufacturing step still requiring further integration to become functional

```mermaid
flowchart LR
    subgraph Spectrum["Supplier Archetype Spectrum (svg_diagram)"]
        direction LR
        Comp["Single-Component<br/>Supplier"] --> Sub["Subassembly<br/>Supplier"] --> Mod["Module<br/>Supplier"] --> SI["System<br/>Integrator"]
    end
```

### Positioning Relative to Other Archetypes

**Key Points**

- Module/subassembly suppliers occupy a middle position on the complexity spectrum between narrow single-component suppliers (Tier 2/3 in most conventions) and full system integrators/mega suppliers (covered in the prior topic)
- Unlike system integrators, module/subassembly suppliers typically do not perform extensive independent design engineering — they generally build to a specification largely defined by the OEM or system integrator customer, rather than owning substantial design authority themselves
- Unlike single-component suppliers, module/subassembly suppliers manage their own (typically narrower) sub-supplier network to source the multiple inputs their unit requires, making them a smaller-scale analog of the system integration function described in the prior topic

### Functional Characteristics

| Characteristic | Module Supplier | Subassembly Supplier |
| --- | --- | --- |
| Functional completeness | Independently functional and testable | Requires further integration to function |
| Design authority | Limited; typically builds to detailed customer specification | Minimal; typically pure build-to-print |
| Component sourcing scope | Manages multiple component inputs, often several tiers deep | Manages a narrower set of direct inputs |
| Typical delivery form | Discrete, often serialized unit (e.g., one power supply per unit) | Bulk or batch delivery, integrated further downstream |
| Testing responsibility | Often performs functional test before shipment | Typically dimensional/quality inspection only, not functional test |

**Key Points**

- [Inference] The degree of design authority a module supplier holds varies considerably by industry and by the OEM's sourcing strategy — some OEMs retain full design control and treat module suppliers as pure build-to-print manufacturers, while others delegate substantial design responsibility to the module supplier's own engineering team, particularly for modules requiring specialized domain expertise the OEM does not maintain internally
- The functional-test distinction is practically significant for quality assurance design: a module supplier's functional test can catch defects before shipment, while a subassembly supplier's inspection typically cannot detect functional defects that only manifest once the subassembly is integrated into a complete system

### Sub-Supplier Management by Module/Subassembly Suppliers

```mermaid
flowchart TD
    OEM["OEM"] -->|Purchases module| MS["Module Supplier<br/>(Tier 1)"]
    MS -->|Sources components| C1["Component 1<br/>(Tier 2, relative to OEM)"]
    MS -->|Sources components| C2["Component 2<br/>(Tier 2, relative to OEM)"]
    MS -->|Sources components| C3["Component 3<br/>(Tier 2, relative to OEM)"]

    style OEM fill:#1b4332,color:#fff
    style MS fill:#40916c,color:#fff
```

A module supplier's own supplier management responsibilities mirror, at smaller scale, the system integrator function discussed in the prior topic — the module supplier functions as a secondary focal point for its own upstream network (consistent with the relative-tier-numbering principle from Upstream and Downstream Tier Concepts).

**Key Points**

- Module suppliers typically manage fewer distinct component inputs than a full system integrator (a display module might source a panel, a controller board, and a bezel, versus a seat system integrator sourcing dozens of components)
- Flow-down of OEM requirements (see Cascading Requirements and Flow Down Across Tiers) through a module supplier to its own component suppliers follows the same degradation dynamics discussed in that topic, but across a shorter, typically more manageable chain than a full system integrator's network
- Module supplier failure to properly qualify or audit its own component suppliers reproduces, at smaller scale, the same visibility gap risks discussed under Tier Visibility Gap and Its Consequences

### Modularity as a Design and Sourcing Strategy

**Key Points**

- Modular product architecture — designing a product as a set of discrete, interchangeable functional modules rather than a fully integrated, non-separable design — is a deliberate engineering and sourcing strategy with direct supply chain implications
- Modularity enables **supplier interchangeability**: if a module's interface specification is standardized, an OEM can potentially qualify multiple module suppliers producing functionally equivalent units, improving dual-sourcing resilience compared to a fully bespoke, single-source integrated design
- Modularity also enables **platform sharing**: the same module design can potentially be reused across multiple product variants or even multiple product lines, amortizing module supplier qualification and tooling investment across a larger volume base

```mermaid
flowchart TD
    subgraph Platform["Platform Reuse via Modularity (svg_diagram)"]
        direction TB
        Mod["Standardized Module<br/>(e.g., battery module)"] --> P1["Product Variant A"]
        Mod --> P2["Product Variant B"]
        Mod --> P3["Product Variant C"]
    end
```

[Inference] This platform-sharing pattern is a significant driver behind the adoption of modular product architecture in industries such as automotive (shared vehicle platforms across multiple models) and consumer electronics (shared component modules across product generations), since it allows fixed sourcing and qualification costs to be spread across substantially larger cumulative volumes.

### Risk and Quality Implications

**Key Points**

- **Interface risk**: Because a module or subassembly must integrate correctly with the rest of the system, interface specification errors (dimensional, electrical, communication protocol) can cause integration failures that are not detectable at the module supplier's own inspection stage — particularly acute for subassemblies lacking functional test capability
- **Concentrated single-module failure impact**: A defect in a widely platform-shared module can simultaneously affect every product variant using that module, amplifying the consequence of a single quality escape across a much larger affected population than a component-specific defect would — a risk pattern structurally similar to the mega supplier cross-OEM exposure discussed in the prior topic, but occurring at the platform-sharing level within a single OEM's own product range
- **Change management complexity**: A design change to a shared module requires coordinated requalification across every product variant using it, creating change-management overhead that scales with the degree of platform sharing

### Worked Example: Automotive Seat Module

```mermaid
flowchart TD
    OEM["Automaker"] -->|Purchases complete<br/>seat module| SM["Seat Module Supplier<br/>(Tier 1)"]
    SM --> Frame["Seat frame<br/>(Tier 2)"]
    SM --> Foam["Foam/cushioning<br/>(Tier 2)"]
    SM --> Fabric["Upholstery fabric<br/>(Tier 2)"]
    SM --> Track["Seat track/<br/>adjustment mechanism<br/>(Tier 2)"]
    SM -->|Functional test:<br/>adjustment mechanism,<br/>heating (if equipped)| Deliver["Tested seat module<br/>delivered to OEM"]

    style OEM fill:#1b4332,color:#fff
    style SM fill:#40916c,color:#fff
```

An automotive seat module supplier sources frame, foam, fabric, and mechanical adjustment components from its own Tier 2 network, performs functional testing of powered features (seat adjustment, heating), and delivers a complete, ready-to-install seat as a single serialized unit to the OEM assembly line — illustrating the functional-completeness and functional-test characteristics distinguishing a module supplier from a lower-complexity subassembly supplier.

### Data Modeling Considerations

Module/subassembly status should be modeled as a supplier/product attribute capturing functional completeness and design-authority scope, distinct from tier position alone, since these characteristics drive different risk and quality-assurance treatment:



```
entity(id, name, ...)
product_unit(id, name, functional_completeness, design_authority_scope, functional_test_performed)
  -- functional_completeness: MODULE | SUBASSEMBLY | SINGLE_COMPONENT
  -- design_authority_scope: BUILD_TO_PRINT | PARTIAL_DESIGN | FULL_DESIGN

platform_sharing(product_unit_id, product_variant_id)
  -- links a shared module to every variant/product line using it,
  -- enabling change-impact and concentrated-failure-exposure queries
```

$$\text{PlatformExposure}(m) = |\{v : \text{Uses}(v, m)\}|$$

The platform exposure of a given module $m$ — the count of distinct product variants using it — directly quantifies the concentrated single-module failure impact described above, and should inform the level of qualification rigor and ongoing monitoring applied to that module relative to a single-variant, lower-exposure component.

### Common Pitfalls

**Key Points**

- Conflating module and subassembly suppliers as a single undifferentiated category, when their functional-completeness and functional-test characteristics meaningfully affect where defects are detectable in the process
- Assuming a module supplier holds full design authority by default, when the actual scope varies significantly and should be explicitly confirmed in sourcing/contract design rather than assumed
- Underestimating platform-sharing risk exposure — treating a widely shared module as carrying the same failure-impact profile as a single-variant component, when a defect's blast radius scales directly with platform reuse
- Failing to apply flow-down and visibility-gap mitigation practices (established in the prior chapter) to a module supplier's own sub-tier network, on the assumption that a module supplier's smaller scale makes sub-tier risk proportionally less significant — the same structural dynamics apply regardless of scale

### Related Topics

- System Integrators and Mega Suppliers
- OEM and Brand Owner Roles
- Cascading Requirements and Flow Down Across Tiers
- Tier Visibility Gap and Its Consequences
- Upstream and Downstream Tier Concepts
- Modular Product Architecture and Platform Sharing Strategy