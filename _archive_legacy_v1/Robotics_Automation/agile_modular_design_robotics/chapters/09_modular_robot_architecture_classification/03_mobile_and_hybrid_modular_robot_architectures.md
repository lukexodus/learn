## Mobile and Hybrid Modular Robot Architectures

### Overview

Mobile modular robot architectures combine independently mobile module units — each capable of self-locomotion — that can dock, undock, and physically recombine to form larger composite structures. Hybrid architectures deliberately combine elements of chain-type modular robot architectures and lattice-type modular robot architectures, or combine mobile modularity with either pattern, to capture complementary advantages that neither pure architecture achieves alone. Together, these represent a third and fourth category completing the classification of modular robot physical organization patterns established in this chapter.

### Mobile Modular Robot Architectures

#### Defining Characteristics

- Each module possesses independent locomotion capability (wheels, tracks, or legs) and can navigate to a physical docking location autonomously, unlike chain-type or lattice-type modules, which typically rely on being manually placed or on relative motion constrained to fixed neighbor connections
- Modules can operate independently (as separate mobile units) or physically dock together to form a larger composite robot with combined capability, then undock again to resume independent operation
- Docking interfaces must therefore support both power/data connection (as in any modular interface, see mechanical, electrical, and informational interface types) and self-aligning mechanical engagement, since modules approach each other under their own locomotion control rather than being placed by an external assembler

#### Docking and Undocking as a Core Design Problem

- Because mobile modules must align and physically connect without external assistance, the docking interface typically incorporates guide features (tapered or funnel-shaped mechanical elements) that tolerate initial misalignment and mechanically guide the modules into precise final alignment as they approach
- Docking sensing (proximity detection, alignment feedback) is required to coordinate the approach and final connection sequence — this is a control and perception problem layered on top of the interface design itself, drawing on concepts from perception pipeline basics for design context
- Undocking must be a reliably commandable action, since a module that cannot reliably separate from the composite structure undermines the primary advantage of mobile modularity (independent operation)

#### Composite Capability from Independent Units

- Individual mobile modules are often designed with limited capability on their own (e.g., a single wheeled module might have limited climbing or load capacity), with the composite, docked structure providing capability beyond what any single module achieves alone (e.g., docked modules forming a longer wheelbase for stair climbing, or combining payload capacity)
- This pattern directly extends the scalability benefit discussed under benefits of modularity: reuse, scalability, maintainability into the physical/temporal domain: capability scales up by docking more units together and back down by undocking, on demand, during operation rather than only at design or assembly time

### Mobile Modular Robot Diagram (svg_diagram)

```mermaid
flowchart LR
    A[Independent Mobile Module 1] -->|Docks with| C[Composite Structure]
    B[Independent Mobile Module 2] -->|Docks with| C
    C -->|Undocks into| A
    C -->|Undocks into| B
```

### Hybrid Modular Robot Architectures

#### Chain-Lattice Hybrids

- Combine chain-type articulated joints with lattice-type multi-directional connectivity, allowing a module to both articulate (like a chain-type joint) and reconnect to different neighbors in multiple directions (like a lattice-type module)
- This addresses a specific limitation of pure lattice-type systems: lattice modules typically move via relative sliding/rolling rather than active articulation, while pure chain-type modules typically connect only along the chain's linear sequence rather than to arbitrary neighbors — a hybrid module can potentially both articulate and reconfigure its connectivity pattern

#### Mobile-Chain Hybrids

- Combine independent mobile locomotion (as in mobile modular architectures) with chain-type articulated docking, allowing individually mobile units to dock into an articulated chain structure (e.g., forming a snake-like or legged composite from independently mobile units) rather than a rigid lattice or a fixed pre-assembled chain
- This pattern is common in modular robot systems intended to autonomously self-assemble into task-specific configurations without external assembly assistance, since each unit can navigate to its docking position under its own power before forming the chain

#### Mobile-Lattice Hybrids

- Combine independent mobile locomotion with lattice-type grid connectivity, allowing individually mobile modules to autonomously navigate into lattice positions and dock, rather than requiring the reconfiguration motion primitives of a pure lattice-type system (rolling/sliding between adjacent cells) to be the only mechanism of positional change

### Hybrid Architecture Trade-off Considerations

Combining architectural patterns generally increases capability at the cost of increased module complexity and interface requirements, directly reflecting the cost-benefit trade-off framework established under modularity versus performance optimization trade-offs:

- A hybrid module typically requires more actuators, more sensors, and a more complex interface (supporting both mobility and multiple docking configurations) than a module specialized for only one architectural pattern, increasing per-module mass, cost, and potential failure points (see costs and risks of over-modularization)
- The decision to pursue a hybrid architecture should follow the decision framework logic established under decision frameworks for modular versus integral choices: hybrid capability is justified when the specific application genuinely requires both mobility and articulation/reconfiguration, not merely because combining capabilities seems generally advantageous

### Comparison Across All Four Physical Organization Patterns

| Architecture | Primary Connectivity | Locomotion Source | Typical Strength |
| --- | --- | --- | --- |
| Chain-type | Serial/branching sequence | Jointed articulation | Manipulation, confined-space navigation |
| Lattice-type | Regular grid | Self-reconfiguration | Shape-changing structures, distributed surfaces |
| Mobile | Independent per-module locomotion, dockable | Wheels/tracks/legs per module | On-demand capability scaling via docking |
| Hybrid | Combination of the above | Combination of the above | Application-specific combined capability |

**Example**

```plaintext
Mobile modular robot system for search-and-rescue:

Independent operation mode:
  6 individually mobile tracked modules, each capable of
  autonomous navigation and basic sensing, deployed
  separately into a debris field to maximize search area
  coverage

Docked composite mode:
  When a module encounters an obstacle beyond its individual
  climbing capability (e.g., a gap wider than one module's
  track length), it signals nearby modules to dock; 2-3
  modules align and dock end-to-end using tapered guide
  features and proximity sensing, forming a longer composite
  structure capable of bridging the gap

Undocking:
  Once the obstacle is passed, the composite structure
  undocks and modules resume independent search operation,
  maximizing area coverage again

This illustrates the on-demand capability scaling benefit
specific to mobile modular architectures: composite
structure formation is a runtime decision, not a fixed
design-time configuration choice.
```

#### Key Points

- Mobile modular robot architectures use independently locomoting modules capable of autonomous docking and undocking, enabling capability to scale up or down at runtime rather than only at assembly time
- Docking interface design for mobile modules must address both electrical/mechanical connection (as in any modular interface) and self-aligning mechanical guidance plus docking sensing, since modules approach each other under independent control rather than external placement
- Hybrid architectures deliberately combine chain-type, lattice-type, and/or mobile characteristics to address specific limitations of any single pure architecture, at the cost of increased per-module complexity, mass, and potential failure points
- The decision to adopt a hybrid architecture should follow the same cost-benefit and decision-framework logic established earlier in this curriculum, justified by genuine application need for combined capability rather than general appeal
- Across chain-type, lattice-type, mobile, and hybrid architectures, the underlying modularity principles (interface design, coupling/cohesion, trade-off analysis) established throughout this curriculum apply consistently — these four categories differ in physical organization pattern, not in the fundamental design discipline required

**Next Steps**

- Autonomous docking alignment and guidance mechanism design
- Docking sensor fusion and approach-control algorithms for mobile modular robots
- Runtime task allocation and composite-formation decision algorithms
- Case studies of chain-lattice and mobile-chain hybrid modular robot systems
- Failure recovery strategies when docking or undocking fails mid-operation