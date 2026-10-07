## Twin-of-twins and system-of-systems modeling


### Overview

As digital twin adoption matures beyond single assets, organizations increasingly need to compose multiple individual digital twins into higher-level twins that represent an entire system, facility, or organization — a pattern variously termed **twin-of-twins**, **system-of-systems (SoS) digital twins**, or **hierarchical digital twin composition**. This addresses a structural reality: a factory is not merely a collection of independent machines, and a robot fleet is not merely a collection of independent robots — meaningful system-level behavior (throughput, bottlenecks, emergent coordination effects, cascading failures) emerges from the interactions *between* individually twinned components, and this emergent behavior requires its own modeling layer above the individual asset-level twins.

### Core Composition Concept: Hierarchical Twinning

```mermaid
flowchart TD
    L3["Business/Organizational Twin<br/>(business processes, KPIs)"] --> L2
    L2["Facility/System Twin<br/>(factory-level coordination)"] --> L1a
    L2 --> L1b
    L2 --> L1c
    L1a["Machine Twin A"] --> P1[Physical Machine A]
    L1b["Machine Twin B"] --> P2[Physical Machine B]
    L1c["Machine Twin C"] --> P3[Physical Machine C]
```

Because a twin can be created for a system, but a system might also itself contain a twin as one of its components, digital twins can be hierarchically decomposed in a recursive fashion. Consider a factory: every individual machine has its own twin, the factory itself is given a twin composed of those machine-level twins, and that factory-level system might in turn receive a further twin focusing on business processes above the factory level. Systems structured this way — with a twin composed of twins, potentially recursively — are referred to as **Higher-Order Twinning Hierarchies (HOTH)**, where each level of the hierarchy may itself use any of several possible composition architectures.

### Twin-of-Twins Composition Architectures

Several distinct technical patterns exist for how individual digital twins are composed into a higher-level twin-of-twins:

#### 1. Hierarchical Intelligent Layer Architecture

An architecture composed of an intelligent coordination layer positioned above a set of individual digital twins, where this intelligent layer is responsible for system-level process optimization by coordinating the behavior of the individual twins beneath it — the individual twins retain their own local modeling and control responsibilities, while the intelligent layer focuses specifically on cross-twin coordination and optimization decisions that no single individual twin has the scope to make.

#### 2. Networked/Administrative Structure

A related pattern proposes a networked structure of digital twins organized according to system hierarchy, introducing the concept of a **Digital Twin of a System (DTS)** that is superordinate to, and manages, the individual component-level digital twins beneath it in an administrator-like role. This architecture introduces a dedicated interface component (a DTS-to-DT interface) specifically to handle the communication and information exchange between the system-level twin and its constituent component twins, with particular technical focus on how to communicate and precisely which information should be exchanged across that boundary.

#### 3. Microservices-Based Composite Architecture

A more recent architectural proposal frames a twin-of-twins system explicitly as a high-order, multi-agent, distributed system that incorporates similar constituent systems, and advocates a microservices-based composite architecture as the technical foundation for building it. This approach is presented as offering particular advantages in flexibility, scalability, and integrability with existing solutions, along with the potential to reduce the cognitive complexity of the overall system design and to support a more modular, pipeline-like ("conveyor-based") organizational approach to producing the composed system itself.

### Both Architectures Use Hierarchical Transformation

Notably, despite differing in technical emphasis (process-optimization focus vs. administrative-management focus), both the intelligent-layer and networked/administrative composition architectures rely on the same underlying structural principle: a **hierarchical transformation** that composes an "intelligent" or "superordinate" digital twin with the orthogonal, regular component-level digital twins beneath it — the composition pattern is structurally similar even where the specific technical implementation and terminology differ.

### System-of-Systems (SoS) Framing

Beyond twin-of-twins composition specifically, the broader **systems-of-systems (SoS)** discipline — an established field within systems engineering predating digital twins — provides relevant conceptual grounding for digital twin composition at scale. Digital twins of systems-of-systems face a set of recognized challenges distinct from single-system digital twins, including:

- **Interoperability across heterogeneous component twins**: Individual component-level digital twins are often developed by different teams, using different modeling tools, data formats, and communication protocols, making interoperability between them a significant and recognized challenge rather than an assumed given — with academic and standards work specifically addressing interoperability challenges, success factors, and future research directions for digital twin interoperability.
- **Integration challenges specific to digital twin systems-of-systems**: Composing independently developed component twins into a coherent system-of-systems twin surfaces integration challenges beyond those found in either traditional (non-twin) systems-of-systems engineering or single-asset digital twin development alone.
- **Verification and validation of composed twins**: Verifying that a composed system-of-systems digital twin behaves correctly is materially harder than verifying an individual component twin, since correctness at the system level depends on the correctness of individual component twins *and* the correctness of their composition and interaction — a case study approach specifically targeting the verification of composed digital twins has been used to address this gap.
- **Automating composition itself**: Given the complexity of manually composing digital twins within a system-of-systems, research has explored approaches toward automating the composition process itself, reducing the manual engineering burden of assembling a coherent system-of-systems twin from individual component twins.

### Co-Simulation as a Technical Enabler

Because individually developed component-level digital twins often use different underlying simulation tools and formalisms, **co-simulation** techniques (as discussed in hybrid discrete-continuous simulation for cyber-physical systems) serve as a key technical enabler for twin-of-twins composition, allowing heterogeneous component twins to be coupled and executed together without requiring them to share a single unified modeling formalism. Specific technical concerns at this composition layer include:

- **Bridging co-simulation frameworks to real-world data sources**: Middleware components have been proposed specifically to bridge co-simulated digital twin frameworks with real-world data streams (for example, using message-queue-based middleware to connect a co-simulation framework to live operational data), addressing the practical challenge of keeping a composed, co-simulated twin-of-twins synchronized with real-world conditions rather than operating purely on synthetic or offline data.
- **Monitoring reconfigurable simulation scenarios**: As a system-of-systems evolves (components added, removed, or reconfigured), the composed digital twin's simulation scenario must itself be monitored and adapted, an active area of technical development for co-simulated digital twins specifically.

### System-Level Emergent Behavior as the Core Value Proposition

The central justification for building a twin-of-twins rather than simply operating individual asset-level twins independently is capturing genuinely **emergent system-level behavior** that no single component twin can represent in isolation:

- **Cross-asset bottleneck and throughput analysis**: As covered under throughput and bottleneck analysis using simulation, identifying the true system-wide constraint often requires visibility across multiple interacting machine- or robot-level twins simultaneously, not any single machine's twin viewed in isolation.
- **Cascading failure and critical infrastructure protection**: System-of-systems-level modeling has been specifically applied to protecting critical infrastructure against cascading effects, where a failure originating in one component can propagate through interconnected components in ways only visible at the composed system level.
- **Coordinated multi-robot or multi-machine optimization**: Decisions that require simultaneous knowledge of multiple assets' states (e.g., coordinated task allocation across a robot fleet, or line-balancing across multiple connected work-cell twins) are architecturally the responsibility of the twin-of-twins composition layer, not any individual component twin.
- **Business-process-level integration**: At the highest level of a Higher-Order Twinning Hierarchy, a business-process-focused twin sitting above a facility-level system twin can connect physical/operational digital twin data to organizational decision-making and KPI tracking, extending the composition pattern beyond purely physical/technical system boundaries.

### Standards Development

- **ISO/DTS 25271 (Industrial Digital Twin Interface Architecture)**: An in-development ISO technical specification addressing automation systems and integration for industrial digital twin interface architecture, specifically scoping the architectural components of industrial digital twin systems composed of the digital twin, the physical twin, and the interface between these two twins — including the elements, interactions, and distinguishing characteristics of such three-element architectures, and typical use cases for them. [Unverified] As an in-development standard, its final scope, content, and publication timeline should be confirmed against the current ISO project status rather than treated as finalized, since technical specifications commonly evolve during the standardization process.

### Applying Twin-of-Twins Patterns to Robotics and Automation

| Hierarchy Level | Robotics/Automation Example | Primary Concern |
| --- | --- | --- |
| Component/asset level | Individual robot arm digital twin | Local state estimation, control synchronization |
| System level | Multi-robot work-cell twin | Task coordination, local bottleneck analysis |
| Facility level | Full warehouse/factory twin-of-twins | Cross-cell throughput, AGV/AMR traffic, facility-wide scheduling |
| Enterprise/business level | Multi-facility or organizational twin | Cross-facility KPI comparison, supply-chain-level decisions |

**Key Points**:

- Each level in this hierarchy corresponds to a distinct HOTH tier, and — consistent with the hierarchical composition principle — a facility-level twin-of-twins can itself become one input into an even higher enterprise-level twin, illustrating the recursive nature of the composition pattern.
- The choice between an intelligent-coordination-layer architecture and a networked/administrative (DTS-style) architecture at any given hierarchy level is a genuine design decision with different implications for where optimization logic lives versus where administrative/lifecycle management logic lives, not merely a terminological distinction.
- [Inference] Given that interoperability and verification of composed digital twins remain identified as open research challenges rather than fully solved problems, organizations building twin-of-twins systems for safety-critical robotics or automation applications should budget significant engineering effort specifically for cross-twin interoperability and composed-system verification, rather than assuming these concerns are automatically resolved once individual component twins are each independently validated.

### Common Pitfalls

- **Treating twin-of-twins composition as simple dashboard aggregation**: A genuine twin-of-twins captures emergent system-level dynamics and enables coordinated cross-asset decision-making; merely displaying multiple individual asset twins' data side-by-side on a shared dashboard does not constitute a true composed system-of-systems twin in the architectural sense described here.
- **Underestimating interoperability effort between independently developed component twins**: Component-level twins built by different teams, using different tools, formats, and protocols, frequently require substantial dedicated interoperability engineering before they can be meaningfully composed — a cost that is easy to underestimate when planning a twin-of-twins initiative.
- **Verifying only individual component twins, not the composition**: Confirming that each component-level twin is individually correct does not guarantee the composed system-of-systems twin behaves correctly, since composition and cross-twin interaction introduce their own potential sources of error that component-level verification does not address.
- **Choosing composition architecture without considering where optimization logic should live**: The hierarchical intelligent-layer pattern and the networked/administrative (DTS) pattern make different implicit assumptions about where coordination and optimization decisions are made; selecting an architecture without deliberately considering this can produce an awkward mismatch between architectural structure and actual organizational decision-making needs.
- **Ignoring standards development in the space**: Given active standardization work such as ISO/DTS 25271, organizations building significant twin-of-twins infrastructure without tracking relevant emerging standards risk architectural choices that diverge from an eventual industry-standard interface architecture, potentially complicating future interoperability.

### Related Topics

- Digital twin reference architectures
- Designing for scalability across single assets and fleets
- Hybrid discrete-continuous simulation for cyber-physical systems
- Physical-to-virtual and virtual-to-physical synchronization
- Throughput and bottleneck analysis using simulation
- Digital twin lifecycle management
- Multi-agent modeling for complex systems
- Critical infrastructure protection and cascading failure analysis