## Hybrid Platforms: SMORES and ModRED

### Overview

SMORES and ModRED are modular robot platforms representative of the hybrid-type architectural class within self-reconfigurable robotics — systems that deliberately combine capabilities from more than one of the lattice-type, chain-type, and mobile-type classification categories rather than committing to a single reconfiguration paradigm. Where M-TRAN and ATRON exemplify lattice-based (with M-TRAN also blending chain-type) reconfiguration, and PolyBot and CKBot exemplify chain-based reconfiguration, SMORES and ModRED sit at different points along the hybrid spectrum, each combining structural versatility with independent module mobility or high articulation.

### SMORES: Design and Multi-Mode Reconfiguration

#### Core Design Philosophy

SMORES (Self-assembling MOdular Robot for Extreme Shape-shifting) was introduced to improve the versatility of self-reconfigurable systems, developed at the University of Pennsylvania's GRASP Laboratory under Mark Yim and collaborators. The SMORES system combines the lattice and chain structures by employing suitable self-reconfiguration strategies for each, explicitly positioning it as a hybrid rather than a single-paradigm platform. SMORES modules demonstrate versatility in being capable of self-reconfiguration using lattice, chain, and mobile module reconfiguration modes — a three-way hybrid combining all three of the standard modular robot classification categories in one platform.

#### Module Architecture

SMORES consists of homogeneous modules equipped with four genderless docking ports that initially utilized docking keys as their connection mechanism, later upgraded to electromagnets in the SMORES-EP variant, allowing face-to-face connection between the docking ports of two modules. The genderless connector design directly reflects the any-to-any mating principle central to homogeneous module design, while the four-port arrangement supports SMORES' lattice-type connectivity mode.

#### SMORES-EP: Electropermanent Magnet Upgrade

SMORES-EP represents a design evolution replacing the original mechanical docking-key connector with electropermanent (EP) magnets — a connector strategy that requires only a brief current pulse to switch magnetic state and then holds with no continuous power draw, directly exemplifying the electropermanent latching approach discussed generally in latching and locking mechanism design. This upgrade improved both docking reliability and eliminated the continuous power cost of a purely electromagnetic latch.

#### Mobile Reconfiguration and Parallel Self-Assembly

SMORES modules form kinematic chains capable of a large variety of manipulation and locomotion tasks, yet they can reconfigure using mobile reconfiguration — meaning individual modules can physically drive themselves (via onboard wheels) to new positions and dock, rather than relying solely on the lattice-type "climb over neighbors" or chain-type "rotate into position" reconfiguration strategies used by purely lattice or chain platforms. This mobile self-reconfiguration capability is what most distinguishes SMORES's hybrid architecture from M-TRAN or ATRON.

A framework developed for SMORES-type robots enables efficient parallel self-assembly into tree topologies: a desired kinematic topology is mapped onto a planar pattern with optimal module assignment based on each module's starting location, and the mobile reconfiguration assembly process is then executed in parallel across multiple modules simultaneously (rather than one module reconfiguring at a time), with a dedicated docking controller developed to guarantee docking success. A hybrid control architecture was designed specifically to handle a large number of modules and the complex behavior of each individual module, balancing distributed and coordinated control elements to achieve efficient, robust self-assembly.

#### Demonstrated Capabilities

SMORES-EP hardware demonstrations include self-assembly into an RC-car-like configuration through sequenced docking actions, including the use of a "helping module" to execute a final docking action that the primary assembling modules could not complete alone — an example of cooperative multi-module docking assistance. A separate demonstration reconfigured a walker configuration into a mobile vehicle configuration with an arm, using eleven SMORES-EP modules, directly illustrating the platform's multi-modal morphology-and-function switching capability.

### ModRED: Design and High-Articulation Chain Architecture

#### Core Design Philosophy

ModRED (Modular Robot for Exploration and Discovery) was developed at the University of Nebraska (Omaha and Lincoln campuses) under Prithviraj Dasgupta, Carl Nelson, and collaborators. ModRED is described as a highly dexterous, chain-type modular self-reconfigurable robot (MSR) with 4 degrees of freedom, intended to maneuver in tight spaces and support autonomous locomotion over unstructured and uneven terrain, including extraterrestrial environments such as the surface of the Moon or Mars.

While classified in its primary documentation as chain-type, ModRED's high per-module DOF count (4, versus the single DOF typical of PolyBot or ATRON modules) and its research emphasis on graph-theoretic reconfiguration planning place it within the broader hybrid/high-articulation family of modular platforms explored as successors and contemporaries to the classic chain/lattice split, motivating its inclusion alongside SMORES as a hybrid-oriented case study platform.

#### Module Geometry and Joint Configuration

A related design lineage documented for this general architecture family: a single module has one yaw joint and two pitch joints, with the joint carrying a female connector called the "tail" joint and the joint carrying a male connector called the "head" joint; each joint can rotate ±90° to provide flexibility for locomotion without external assistance. This male/female (gendered) connector approach, in contrast to SMORES's fully genderless design, reflects a design trade-off explored across modular platforms in this space, and drove later design iterations toward symmetrical module structures, since an unsymmetrical structure cannot move when the module ends up upside-down after a fall or terrain interaction — a direct practical consequence of connector/geometry symmetry choices on field robustness.

#### Reconfiguration Planning Research

Subsequent graduate research on ModRED II investigated a graph theory approach to enumeration of kinematics and determination of configuration isomorphism for the platform, deriving kinematic equations for unique configurations used in example configuration analysis. This research emphasized that efficient information sharing between modules, better perception of configuration, and well-structured motion sequencing or docking are critical for successful task achievement — directly connecting to the distributed control and configuration-recognition themes seen across CKBot, M-TRAN, and SMORES research.

### Comparative Architecture Table

| Aspect | SMORES / SMORES-EP | ModRED |
| --- | --- | --- |
| Institution | University of Pennsylvania (GRASP Lab) | University of Nebraska (Omaha / Lincoln) |
| Hybrid classification | Combines lattice, chain, and mobile reconfiguration modes | Primarily chain-type with high per-module articulation |
| Docking ports per module | Four, genderless | Gendered (male "head" / female "tail") in related design lineage |
| Connector technology | Docking keys (original), electropermanent magnets (SMORES-EP) | Mechanical docking connector (design-specific) |
| DOF per module | Not uniformly 1-DOF; supports multiple reconfiguration modes | 4 degrees of freedom per module |
| Key research contribution | Parallel self-assembly framework, mobile reconfiguration, hybrid control architecture | Graph-theoretic reconfiguration planning, configuration isomorphism analysis |
| Target application context | General-purpose shape-shifting and manipulation research | Extraterrestrial/unstructured terrain exploration |

### Architectural Diagram

```mermaid
flowchart TD
    A[Hybrid-Type Modular Robot Platforms] --> B[SMORES / SMORES-EP - UPenn]
    A --> C[ModRED - Univ. Nebraska]
    B --> B1[4 genderless docking ports per module]
    B1 --> B2[Docking keys upgraded to electropermanent magnets]
    B --> B3[Lattice + Chain + Mobile reconfiguration combined]
    B3 --> B4[Parallel self-assembly framework, docking controller]
    B4 --> B5[Demonstrated: walker to vehicle-with-arm, 11 modules]
    C --> C1[4-DOF per module: yaw + 2 pitch joints]
    C1 --> C2[Male head joint / female tail joint connectors]
    C --> C3[Graph-theoretic reconfiguration planning research]
    C3 --> C4[Target: unstructured/extraterrestrial terrain]
```

### Illustration: SMORES Mobile Reconfiguration Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="sans-serif">

<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Mobile Self-Assembly: Parallel Reconfiguration (svg_diagram)</text>



<text x="130" y="55" text-anchor="middle" font-size="11" font-weight="bold">Scattered Start</text>

<rect x="70" y="70" width="35" height="35" rx="4" fill="#3498db" stroke="#21618c" stroke-width="2" />

<circle cx="87" cy="115" r="4" fill="#333" />

<rect x="150" y="90" width="35" height="35" rx="4" fill="#3498db" stroke="#21618c" stroke-width="2" />

<circle cx="167" cy="135" r="4" fill="#333" />

<rect x="90" y="150" width="35" height="35" rx="4" fill="#3498db" stroke="#21618c" stroke-width="2" />

<circle cx="107" cy="195" r="4" fill="#333" />



<line x1="220" y1="140" x2="280" y2="140" stroke="#333" stroke-width="3" marker-end="url(#arrow4)" />

<text x="250" y="125" text-anchor="middle" font-size="10">parallel</text>

<text x="250" y="165" text-anchor="middle" font-size="10">docking</text>



<text x="470" y="55" text-anchor="middle" font-size="11" font-weight="bold">Assembled Tree Topology</text>

<rect x="440" y="90" width="35" height="35" rx="4" fill="#e67e22" stroke="#a04000" stroke-width="2" />

<rect x="490" y="90" width="35" height="35" rx="4" fill="#e67e22" stroke="#a04000" stroke-width="2" />

<rect x="465" y="140" width="35" height="35" rx="4" fill="#e67e22" stroke="#a04000" stroke-width="2" />

<line x1="475" y1="107" x2="490" y2="107" stroke="#333" stroke-width="3" />

<line x1="483" y1="125" x2="483" y2="140" stroke="#333" stroke-width="3" />

<text x="320" y="260" text-anchor="middle" font-size="11" fill="#555">Modules independently mobile, dock in parallel per optimal module-to-position assignment</text>

</svg>

### Significance in the Modular Robotics Taxonomy

The classification methods based on lattice-type, chain-type, and mobile-type became widely adopted as the standard framework for organizing modular robot platforms, and SMORES's explicit combination of all three modes exemplifies the hybrid-type category that emerged as researchers sought to overcome the individual limitations of each pure paradigm — lattice-type systems' typically limited locomotion versus chain-type systems' typically limited large-scale shape-formation, addressed by adding independent mobility. ModRED, while primarily documented as chain-type, contributes to this same broader research push toward higher per-module articulation and more sophisticated reconfiguration planning as a complement to the geometric hybrid strategies used by SMORES.

[Inference] The classification of ModRED as "hybrid" in this chapter reflects its high articulation and reconfiguration-planning research emphasis relative to simpler chain-type platforms, rather than an explicit three-mode hybrid claim comparable to SMORES's documented lattice/chain/mobile combination; readers requiring a strict taxonomic classification of ModRED should consult its primary design publications directly.

**Key Points**

- SMORES combines lattice-type, chain-type, and mobile-type reconfiguration in one platform, using four genderless docking ports later upgraded from mechanical keys to electropermanent magnets in SMORES-EP.
- SMORES's parallel self-assembly framework maps a target kinematic topology onto module starting positions and executes multiple mobile-reconfiguration dockings simultaneously, coordinated by a hybrid control architecture.
- ModRED is a chain-type modular robot with 4 degrees of freedom per module, designed for high dexterity and unstructured/extraterrestrial terrain navigation, with later research applying graph theory to reconfiguration and configuration isomorphism planning.
- SMORES-EP demonstrated multi-module cooperative docking (helping modules) and full morphology transitions (walker to mobile vehicle with arm) using eleven modules.
- Both platforms illustrate how hybrid designs address the individual limitations of pure lattice-type or pure chain-type architectures by combining reconfiguration strategies or maximizing per-module articulation.

**Next Steps**

- Chain-based platforms: PolyBot and CKBot (contrasting pure chain-type architecture)
- Lattice-based platforms: M-TRAN and ATRON (contrasting pure lattice-type architecture)
- Electropermanent magnet connector design for self-reconfigurable robots
- Parallel self-assembly and multi-module coordinated docking algorithms
- Graph-theoretic configuration planning and isomorphism analysis for modular robots
- Mobile-type modular robot reconfiguration strategies and independent module locomotion