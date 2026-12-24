## Truss and Continuum Modular Structures

### Overview

Truss and continuum modular structures represent two further physical organization patterns for modular robotics, distinct from the discrete-connectivity patterns of chain-type modular robot architectures and lattice-type modular robot architectures, and from the docking-based approach of mobile and hybrid modular robot architectures. Truss-based systems build structural and locomotive capability from repeated strut-and-node elements analogous to structural engineering trusses, while continuum modular structures achieve shape change and motion through distributed, continuous deformation rather than discrete rigid-body connections at all.

### Truss-Based Modular Structures

#### Defining Characteristics

- Composed of rigid **struts** (linear elements) connected at **nodes** (joints), directly borrowing the strut-and-node vocabulary of structural truss engineering
- Some or all struts are actuated (variable-length or telescoping), allowing the overall truss structure to change shape by lengthening or shortening individual struts rather than through discrete module docking or lattice repositioning
- Nodes may be simple rigid connectors or active joints permitting relative rotation between connected struts, depending on whether shape change is achieved primarily through strut length variation, node articulation, or both

#### Structural Efficiency

- Truss geometry is a well-established structural engineering pattern specifically because it achieves high stiffness-to-mass ratios by arranging struts to carry loads primarily in tension or compression along their length, rather than in bending — this structural efficiency is a primary motivation for adopting truss-based modularity in robotics, particularly for large-scale or lightweight deployable structures
- This connects directly to the modularity-versus-integrality performance considerations discussed under modularity versus performance optimization trade-offs: truss modularity is often chosen specifically because its geometric efficiency partially offsets the mass overhead that modular interfaces typically introduce, narrowing the performance gap with integral structures

#### Actuation Approaches

- **Variable-length struts**: linear actuators (see actuator types: electric motors, hydraulic, pneumatic, and soft actuators) embedded within each strut allow its length to change, enabling the overall truss shape to deform
- **Active nodes**: actuated joints at the connection points between struts allow relative angular change, complementing or substituting for strut-length actuation depending on the specific design
- **Tensegrity variants**: a related structural principle where some elements are held in compression (rigid struts) and others in tension (cables or elastic tendons), achieving structural stability through a balance of tension and compression rather than rigid strut-to-strut connections alone — increasingly explored in soft, compliant modular robotic structures

### Truss Structure Diagram (svg_diagram)

```mermaid
flowchart TB
    N1((Node 1)) ---|Strut - Actuated Length| N2((Node 2))
    N2 ---|Strut| N3((Node 3))
    N3 ---|Strut - Actuated Length| N1
    N1 ---|Strut| N4((Node 4))
    N4 ---|Strut - Actuated Length| N2
```

### Continuum Modular Structures

#### Defining Characteristics

- Achieve shape change and motion through continuous, distributed deformation of a flexible body, rather than through discrete rigid modules connected at defined joints — directly extending the soft actuator concepts introduced under actuator types: electric motors, hydraulic, pneumatic, and soft actuators from the individual-actuator level to the whole-structure level
- Lack a well-defined, fixed number of "modules" in the traditional sense; instead, "modularity" in continuum systems often refers to repeated actuation segments along a continuous flexible backbone, each independently controllable but not discretely separable as a standalone unit the way a chain-type or lattice-type module is

#### Actuation Segment Repetition

- A continuum structure is typically built from repeated actuation segments (each segment may use fluidic elastomer chambers, cable-driven tendon routing, or embedded shape memory alloy elements) distributed along the structure's length
- While these segments are not modular in the plug-and-swap sense of discrete robotic modules, they represent a repeated, standardized design pattern replicated along the structure, embodying the reuse benefit of modularity (see benefits of modularity: reuse, scalability, maintainability) even without discrete physical separability

#### Distinction from Discrete Modular Architectures

- Continuum structures deliberately trade the discrete interface benefits established throughout this curriculum (mechanical/electrical/informational interfaces at defined module boundaries, per mechanical, electrical, and informational interface types) for continuous compliance and infinite-DOF-like bending behavior unattainable with discrete rigid joints
- This represents an extreme point on the modularity-versus-integrality spectrum (see modularity versus integrality in system design): a continuum structure's actuation segments cannot typically be independently swapped or field-replaced the way a discrete chain-type joint module can, since the structure is manufactured as a continuous whole rather than assembled from separable parts

### Comparative Positioning

| Architecture | Discreteness of Modularity | Shape Change Mechanism | Structural Basis |
| --- | --- | --- | --- |
| Chain-type | Fully discrete, separable modules | Joint articulation between modules | Rigid links |
| Lattice-type | Fully discrete, separable modules | Local motion between lattice positions | Rigid grid cells |
| Truss-based | Discrete struts/nodes, often actuated | Strut length change and/or node articulation | Rigid struts, efficient load paths |
| Continuum | Repeated segments, not discretely separable | Continuous distributed deformation | Compliant/flexible body |

### When Truss or Continuum Modularity Is Favored

- **Truss-based structures** are favored when large-scale, lightweight, high-stiffness deployable structures are required (e.g., deployable space structures, large reconfigurable support frameworks) where the structural efficiency of truss geometry provides a decisive mass/stiffness advantage over alternative discrete architectures
- **Continuum structures** are favored when the application requires smooth, compliant, high-DOF bending behavior that discrete joints cannot readily approximate (e.g., navigating through narrow, curved passages, or safe compliant interaction with fragile objects or people), accepting the loss of discrete field-serviceability in exchange for this compliance

**Example**

```plaintext
Comparing a truss-based versus continuum approach for a
deployable inspection arm:

Truss-based design:
  12 struts, 3 with variable-length actuation, connected at
  6 nodes (3 passive, 3 active rotational joints)
  Achieves large reach-to-mass ratio via efficient truss
  geometry; individual struts and nodes are field-
  replaceable modules with defined mechanical/electrical
  interfaces (per mechanical, electrical, and informational
  interface types)

Continuum design:
  Single continuous flexible backbone with 6 repeated
  cable-driven actuation segments
  Achieves smooth, continuously curving reach into confined
  irregular spaces beyond what discrete truss joints could
  match; however, a damaged segment typically requires
  replacing the entire continuum backbone assembly, since
  segments are not discretely separable field-replaceable
  units
```

#### Key Points

- Truss-based modular structures use rigid struts connected at nodes, often with actuated variable-length struts and/or active joints, achieving high stiffness-to-mass ratios through efficient structural load paths that partially offset the typical mass overhead of modular interfaces
- Continuum modular structures achieve shape change through continuous, distributed deformation of a flexible body rather than discrete rigid connections, extending soft actuation principles from the individual-actuator scale to the whole-structure scale
- Continuum "modularity" refers to repeated, standardized actuation segments along a continuous structure rather than discretely separable, field-swappable modules in the traditional sense — representing an extreme, compliance-favoring point on the modularity-versus-integrality spectrum
- Truss-based architectures are favored for lightweight, high-stiffness, large-scale deployable structures; continuum architectures are favored for smooth, compliant, high-DOF bending applications where discrete joints cannot adequately approximate the required motion
- Both patterns illustrate that "modularity" in robotics exists on a spectrum of discreteness, from fully separable field-replaceable modules (chain-type, lattice-type, mobile) through partially discrete actuated trusses to fully continuous, non-discrete continuum structures

**Next Steps**

- Tensegrity structure design principles and applications in compliant modular robotics
- Deployable truss structure design for space and large-scale robotic applications
- Continuum robot kinematics and control (constant-curvature and beyond-constant-curvature models)
- Structural optimization methods for truss-based modular robotic systems
- Hybrid truss-continuum designs combining efficient load paths with localized compliance