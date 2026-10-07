## Definitions and Taxonomy of Self-Reconfiguration


### Overview

Self-reconfiguration is the capability of a robotic system to autonomously change its own physical structure or arrangement of parts in order to better suit a task, environment, or damage condition. This section establishes the formal definitions and classification framework used throughout the study of self-reconfigurable robotics, providing the conceptual vocabulary that underlies the platform-specific case studies of chain-type, lattice-type, and hybrid-type systems.

### Core Definition

A **self-reconfigurable robot** (SRR), also referred to as a modular self-reconfigurable robot (MSRR) or self-reconfigurable modular robot (SRMR), is a robotic system composed of multiple discrete, typically interchangeable modules that can autonomously alter the connectivity, position, or arrangement of those modules to achieve a new physical morphology, without requiring manual disassembly and reassembly by a human operator. This is distinguished from a merely **modular robot**, which may be composed of interchangeable parts but requires manual intervention to reconfigure — self-reconfiguration specifically implies the *autonomous* capability to change shape.

### Distinguishing Self-Reconfiguration from Related Concepts

| Concept | Definition | Key Distinction |
| --- | --- | --- |
| Modular robot | Built from discrete, often interchangeable modules | Modularity alone does not imply autonomous reconfiguration |
| Self-reconfigurable robot | A modular robot that can autonomously change its module arrangement | Adds the autonomy requirement to modularity |
| Reconfigurable manufacturing system | An industrial system whose structure/tooling can be changed to adapt to new production tasks | Applies the reconfiguration concept at a factory/production-cell scale, often with human-assisted reconfiguration |
| Self-assembly | The process by which initially separate, unconnected modules autonomously come together to form a connected structure | A specific reconfiguration behavior (formation from disconnected components) rather than the general capability |
| Self-repair | The capability to detect and autonomously compensate for or replace a failed module | A specific application of self-reconfiguration and/or self-assembly directed at fault recovery |
| Programmable matter | Material or a system of many simple, densely-packed units capable of autonomously changing physical properties (including shape) in a programmable way | A related, broader concept; large-scale lattice-type self-reconfigurable robotics is often framed as an approach toward realizing programmable matter |

### Primary Taxonomic Classification: Architectural Type

The most widely adopted classification framework for self-reconfigurable robots, established in the foundational modular robotics literature, divides systems into three architectural categories based on module connectivity and reconfiguration geometry:

#### Chain-Type Systems

Modules connect end-to-end to form open or closed kinematic chains. Reconfiguration occurs through modules articulating relative to their neighbors within the chain, changing the chain's overall shape (e.g., from a snake-like line to a legged/branching structure) rather than through modules relocating within a fixed grid. PolyBot and CKBot are canonical chain-type examples.

- **Advantages**: naturally suited to locomotion gaits requiring articulated limbs or serpentine motion; kinematic analysis benefits from established chain/manipulator kinematics theory.
- **Limitations**: reconfiguration into fundamentally different topologies (e.g., forming a closed loop or branching structure) can require more complex sequences of connect/disconnect operations than lattice-type systems.

#### Lattice-Type Systems

Modules occupy discrete positions on a regular grid (most commonly cubic) and connect to neighboring grid positions. Reconfiguration occurs through modules moving between adjacent lattice positions — commonly by pivoting/rotating around a neighboring module — analogous to cellular automata state transitions. M-TRAN and ATRON are canonical lattice-type examples, with M-TRAN specifically engineered to also support chain-type behavior in a hybrid capacity.

- **Advantages**: well-suited to forming a wide variety of 3D shapes and structures, since any lattice cell can in principle be occupied or vacated; more naturally maps to formal cellular-automaton-style reconfiguration planning algorithms.
- **Limitations**: whole-body locomotion (translating the entire structure across terrain) is often less efficient than in chain-type systems optimized for articulated gaits, motivating hybrid designs.

#### Mobile-Type (or Mobile-Reconfigurable) Systems

Individual modules possess independent locomotion capability (wheels, tracks, or legs) allowing them to physically travel through free space to new positions before docking, rather than being constrained to move only relative to already-connected neighbors as in chain-type or lattice-type reconfiguration. SMORES-EP's mobile reconfiguration mode is a canonical example of this category, and is often discussed as a third category alongside chain-type and lattice-type, or as a hybrid element combined with one or both of the other two.

- **Advantages**: reconfiguration is not constrained by the current structure's geometry, potentially enabling more efficient large-scale rearrangement and parallel (simultaneous multi-module) reconfiguration.
- **Limitations**: requires each module to carry its own locomotion actuation, typically increasing per-module mass, cost, and power consumption compared to lattice-type or chain-type modules that rely on inter-module articulation rather than independent mobility.

#### Hybrid-Type Systems

Systems that deliberately combine capabilities from two or more of the above categories in a single platform. M-TRAN (lattice + chain), SMORES (lattice + chain + mobile), and to a lesser extent ModRED (high-articulation chain-type with advanced reconfiguration planning) exemplify this category, representing the field's evolution toward addressing the individual limitations of single-paradigm designs.

```mermaid
flowchart TD
    A[Self-Reconfigurable Robot Taxonomy] --> B[By Architectural Type]
    A --> C[By Module Homogeneity]
    A --> D[By Control Architecture]
    A --> E[By Reconfiguration Scope]

    B --> B1[Chain-type: PolyBot, CKBot]
    B --> B2[Lattice-type: M-TRAN, ATRON]
    B --> B3[Mobile-type: SMORES-EP mobile mode]
    B --> B4[Hybrid-type: M-TRAN, SMORES, ModRED]

    C --> C1[Homogeneous: identical modules]
    C --> C2[Heterogeneous: specialized module types]

    D --> D1[Centralized: single supervisory controller]
    D --> D2[Decentralized/Distributed: local neighbor-based control]

    E --> E1[Full reconfiguration: entire structure changes]
    E --> E2[Local/incremental reconfiguration: partial structure change]
```

### Secondary Taxonomic Classification: Module Homogeneity

Orthogonal to architectural type, self-reconfigurable systems are classified by whether their constituent modules are identical (homogeneous module design) or functionally specialized (heterogeneous module design). This classification cuts across the chain/lattice/mobile/hybrid architectural split — a chain-type system can be either homogeneous (PolyBot) or heterogeneous, and the same holds for lattice-type and hybrid-type systems.

### Secondary Taxonomic Classification: Control Architecture

Self-reconfigurable systems are further classified by their control strategy:

- **Centralized control**: a single supervisory controller (which may or may not run on one of the physical modules) computes and issues reconfiguration commands to all modules, requiring global knowledge of the system's current configuration and target configuration.
- **Decentralized/distributed control**: each module makes local decisions based on communication with its immediate physical neighbors, without requiring any single module to have global knowledge of the entire system state; system-level reconfiguration emerges from these local interactions. M-TRAN III explicitly demonstrated both centralized and decentralized control on the same hardware platform, providing a direct empirical comparison point.

### Secondary Taxonomic Classification: Reconfiguration Scope

- **Full (global) reconfiguration**: the entire module structure transitions from one defined configuration to another defined target configuration, typically requiring a global reconfiguration plan.
- **Local/incremental reconfiguration**: a subset of modules adjusts locally (e.g., to route around a failed module, or to make a small local shape adjustment) without necessarily requiring knowledge of or changes to the rest of the structure — closely associated with the self-repair application of self-reconfiguration.

### Formal Reconfiguration Planning Concepts

The self-reconfigurable robotics literature frames reconfiguration as a formal planning problem, using several standard concepts:

- **Configuration space**: the set of all physically valid arrangements of a system's modules, analogous to but distinct from the configuration space of a single articulated manipulator — here the space includes both the discrete connectivity graph of which modules are attached to which, and (for lattice-type systems) the discrete lattice positions occupied.
- **Reconfiguration sequence/plan**: an ordered sequence of module movements and connect/disconnect operations that transforms an initial configuration into a target configuration, subject to constraints such as maintaining overall structural connectivity (avoiding the system splitting into disconnected pieces unintentionally) and avoiding collisions between modules during motion.
- **Metamodule**: a fixed sub-group of physical modules treated as a single higher-level unit for planning purposes, used to simplify reconfiguration planning for systems with very large module counts by reducing the effective granularity of the planning problem.

### Illustration: Architectural Taxonomy Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Chain, Lattice, and Mobile Reconfiguration Modes (svg_diagram)</text>


<text x="110" y="55" text-anchor="middle" font-size="11" font-weight="bold">Chain-Type</text>

<rect x="60" y="80" width="35" height="35" fill="`#3498db`" stroke="`#21618c`" stroke-width="2" />

<rect x="105" y="80" width="35" height="35" fill="`#3498db`" stroke="`#21618c`" stroke-width="2" />

<rect x="150" y="80" width="35" height="35" fill="`#3498db`" stroke="`#21618c`" stroke-width="2" />

<path d="M 95 97 Q 100 70 105 97" fill="none" stroke="`#e67e22`" stroke-width="2" stroke-dasharray="3,2" />

<text x="110" y="140" text-anchor="middle" font-size="9" fill="#555">Articulate relative to neighbors</text>



<text x="320" y="55" text-anchor="middle" font-size="11" font-weight="bold">Lattice-Type</text>

<rect x="270" y="70" width="35" height="35" fill="`#27ae60`" stroke="`#1e8449`" stroke-width="2" />

<rect x="305" y="70" width="35" height="35" fill="`#27ae60`" stroke="`#1e8449`" stroke-width="2" />

<rect x="270" y="105" width="35" height="35" fill="`#27ae60`" stroke="`#1e8449`" stroke-width="2" />

<rect x="340" y="105" width="35" height="35" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="3,2" />

<path d="M 305 122 Q 325 100 340 122" fill="none" stroke="`#e67e22`" stroke-width="2" stroke-dasharray="3,2" />

<text x="320" y="160" text-anchor="middle" font-size="9" fill="#555">Pivot to adjacent grid cell</text>



<text x="520" y="55" text-anchor="middle" font-size="11" font-weight="bold">Mobile-Type</text>

<rect x="480" y="80" width="35" height="35" fill="`#c0392b`" stroke="`#78281f`" stroke-width="2" />

<circle cx="490" cy="120" r="4" fill="#333" />

<circle cx="505" cy="120" r="4" fill="#333" />

<rect x="560" y="130" width="35" height="35" fill="none" stroke="#999" stroke-width="2" stroke-dasharray="3,2" />

<path d="M 515 97 Q 545 90 560 140" fill="none" stroke="`#e67e22`" stroke-width="2" stroke-dasharray="3,2" marker-end="url(#arrow5)" />

<text x="520" y="180" text-anchor="middle" font-size="9" fill="#555">Independent travel through free space</text>

<text x="320" y="260" text-anchor="middle" font-size="11" fill="#555">Each mode constrains module motion differently during reconfiguration</text>

</svg>

### Application-Oriented Taxonomy

Beyond architecture, homogeneity, and control, self-reconfigurable robots are also commonly grouped by their primary intended application driver, which in turn influences many of their specific design decisions:

- **Terrain/task adaptability**: reconfiguring to change locomotion mode or manipulation capability in response to changing environmental conditions (PolyBot's rolling/earthworm/spider modes; M-TRAN's walker-to-caterpillar transition).
- **Damage tolerance and self-repair**: reconfiguring to route around or replace a failed module, exploiting module interchangeability for graceful degradation.
- **Programmable matter / shape formation**: forming a wide range of target 3D shapes from a large collective of modules, typically favoring lattice-type architecture for its formal mapping to cellular-automaton-style shape formation.
- **Search-and-rescue and exploration**: reconfiguring to navigate confined or unstructured environments not accessible to a fixed-morphology robot (a stated motivating application for PolyBot, CKBot, and ModRED).

### Formal Definition Summary

Drawing the definitions together, a system qualifies as a self-reconfigurable robot when it satisfies three conditions: it is composed of multiple discrete physical modules; it possesses mechanisms (connectors, actuators, and control software) enabling those modules to change their connectivity or spatial arrangement; and this change occurs autonomously, driven by the system's own control software rather than requiring manual human reassembly. Systems satisfying only the first condition are properly termed modular robots but not self-reconfigurable robots; the taxonomic subcategories (chain/lattice/mobile/hybrid, homogeneous/heterogeneous, centralized/decentralized) then further classify systems that do satisfy all three conditions.

**Key Points**

- A self-reconfigurable robot is a modular robot that can autonomously change its module arrangement, distinguishing it from modular robots requiring manual reconfiguration.
- The primary architectural taxonomy divides systems into chain-type, lattice-type, mobile-type, and hybrid-type, based on how modules move relative to each other during reconfiguration.
- Secondary taxonomic axes include module homogeneity (homogeneous vs. heterogeneous), control architecture (centralized vs. decentralized), and reconfiguration scope (full vs. local/incremental).
- Formal reconfiguration planning concepts — configuration space, reconfiguration sequence, and metamodule — provide the theoretical framework for analyzing and generating valid module movement plans.
- Application-oriented groupings (terrain adaptability, self-repair, programmable matter, search-and-rescue) explain why different platforms made different architectural and homogeneity trade-offs, connecting the taxonomy directly to the platform case studies.

**Next Steps**

- Chain-type, lattice-type, and mobile-type reconfiguration algorithm design
- Configuration space and reconfiguration sequence planning formalisms
- Metamodule abstraction for large-scale reconfiguration planning
- Self-repair and fault-tolerant reconfiguration strategies
- Programmable matter theoretical foundations and lattice-type system design
- Centralized vs. decentralized control architecture selection criteria