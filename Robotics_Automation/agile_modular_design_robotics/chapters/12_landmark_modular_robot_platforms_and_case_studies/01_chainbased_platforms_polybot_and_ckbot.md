## Chain-Based Platforms: PolyBot and CKBot

### Overview

PolyBot and CKBot are two landmark chain-type modular robot platforms developed by Mark Yim and collaborators, first at Xerox PARC and later at the University of Pennsylvania. Both represent the chain-type architectural family within self-reconfigurable robotics — module strings connected end-to-end forming articulated topologies capable of reconfiguring between distinct locomotion morphologies. They are widely cited reference platforms in the modular robotics research literature for demonstrating self-reconfiguration, distributed control, and multi-modal locomotion using a chain of homogeneous or near-homogeneous 1-DOF modules.

### PolyBot: Design and Evolution

PolyBot was implemented by Yim et al. in 2000 to explore how realistic it is to implement robots using several homogeneous hardware modules, with three generations of PolyBot modules prototyped such that each generation addresses shortcomings discovered in the previous generation. [arxiv](https://arxiv.org/pdf/1702.02934)

#### Generational Development

- **PolyBot G1**: the earliest prototype generation, establishing the basic 1-DOF hinge-module chain concept.
- **PolyBot G2**: the largest functional difference from G1 is that G2 modules have the ability to automatically attach and detach from each other, making the system self-reconfigurable, and these modules are described as stronger and carrying more onboard computation than the first generation. The connection plate on a PolyBot G2 segment is approximately 25 cm² and mates with an adjacent module. [Stanford](http://xenon.stanford.edu/~caesars/rustams/Modular_Robotics)[IEEE Spectrum](https://spectrum.ieee.org/modular-robots)
- **PolyBot G3**: the next generation intended to grapple with robustness and self-repair as aspects of reliability, targeting over 100 modules — an order of magnitude more than any other modular robot at the time. [IEEE Spectrum](https://spectrum.ieee.org/modular-robots)

Each PolyBot module is a single rotational degree-of-freedom (1-DOF) hinge unit; the maximum number of modules used in one connected PolyBot system reported is 32, with each module having 1 DOF. [arxiv](https://arxiv.org/pdf/1702.02934)

#### Self-Reconfiguration and Docking

PolyBot is the first robot to demonstrate sequentially two topologically distinct locomotion modes by self-reconfiguration — a landmark result establishing that a single chain of identical modules could physically reconfigure between fundamentally different gait morphologies rather than being fixed to one locomotion mode. [ResearchGate](https://www.researchgate.net/publication/3847276_PolyBot_a_modular_reconfigurable_robot)

Docking tolerance was an explicit design target for the connector system: PolyBot G2 achieves docking with positional errors tolerating up to 30 mm translational and 5 degrees rotational error, directly applying the self-correcting docking principles common to chain-module connector design — the connector geometry absorbs alignment error during the docking approach rather than requiring precise pre-positioning. [Academia.edu](https://www.academia.edu/29128514/Connecting_and_disconnecting_for_chain_self_reconfiguration_with_PolyBot)

A known scaling challenge documented in the PolyBot literature: as chain length increases, positional inaccuracies due to joint angle errors accumulate, complicating long-range positioning and reliable docking outcomes. This is a direct illustration of how tolerance stack-up (discussed generally in connector durability and alignment tolerance design) compounds across a long kinematic chain of modules, since each joint's small angular error contributes to growing end-effector position uncertainty. [Academia.edu](https://www.academia.edu/29128514/Connecting_and_disconnecting_for_chain_self_reconfiguration_with_PolyBot)

#### Locomotion Modes

PolyBot demonstrated multiple locomotion strategies: after experimentation, the most effective method for short-to-medium chains was found to be forming arcs of circles across the whole robot (a rolling-track-like gait), and a similar spike/hook-equipped variant was used to climb vertical chain-link fences. PolyBot is capable of self-reconfiguration by changing its geometry and locomotion mode depending on terrain type: rolling over flat terrain, an earthworm-like mode to move around obstacles, and a spider-like mode to step over hilly terrain. [Stanford](http://xenon.stanford.edu/~caesars/rustams/Modular_Robotics)[arxiv](https://arxiv.org/pdf/1702.02934)

#### Programming Environment

The same PolyBot team introduced PolyKinetic, a software environment for programming modular self-reconfigurable robots supporting a range of paradigms from posable programming to behavioral coordination. PolyKinetic consists of an XML-based robot scripting language called PARSL (Phase Automata Robot Scripting Language), a PolyBot simulator, and a programming environment, with PARSL allowing users to define robot configurations through module groups and their associated sensors and actuators. [arxiv](https://arxiv.org/pdf/1702.02934)

### CKBot: Design and Distinguishing Features

CKBot ("Connector/Kinematic roBot") was developed as a successor-generation chain-type platform, associated with Mark Yim's later work (University of Pennsylvania) and documented extensively by Park and Yim.

#### Module Architecture

CKBot includes two kinds of units: U-bar units and, separately, an L7 unit. A CKBot L7 unit is geometrically equal to a "Ubot" unit, except that it has only one of the two rotational degrees of freedom that Ubots have — meaning both Ubots and CKBot L7 units partially instantiate the "edge-hinged" modular robot geometric class. This places CKBot in the same general geometric/kinematic taxonomy as PolyBot (G3), M-TRAN, SuperBot, SMORES, and Ubot — all classified as **edge-hinged modular robot units**, distinguished from **central-point-hinged** designs such as Molecubes and Roombots. [PubMed Central](https://pmc.ncbi.nlm.nih.gov/articles/PMC8549976/)[PubMed Central](https://pmc.ncbi.nlm.nih.gov/articles/PMC8549976/)

#### Distributed Control and Fault Tolerance

A defining research contribution of CKBot, distinct from PolyBot's emphasis, was distributed control and communication fault tolerance across the module chain. Configuration recognition, communication fault tolerance, and self-reassembly for CKBot were documented in Park's doctoral thesis work, reflecting CKBot's role as a platform for studying how a chain of modules can autonomously recognize its own topology and recover from communication faults between neighboring units — capabilities directly relevant to the distributed, decentralized control architecture pattern characteristic of homogeneous module design generally. [Academia.edu](https://www.academia.edu/14828626/Self_reconfigurable_modular_robots_and_their_symbolic_configuration_space?uc-g-sw=51919541)

#### Performance Distinction

CKBot holds a specific documented performance distinction in the self-reconfigurable robotics literature: CKBot rolling is recorded as the fastest modular robot system in a comparative table of self-reconfigurable modular systems, achieving on the order of 750 body-lengths-per-time-unit-class performance figures reported by Sastra et al., reflecting CKBot's use of a rolling/tumbling locomotion gait exploiting its chain-loop topology for speed rather than PolyBot's more varied terrain-adaptive gait set. [ResearchGate](https://www.researchgate.net/publication/291787599_Modular_Self-Reconfigurable_Robot_Systems)

### Comparative Architecture Table

| Aspect | PolyBot | CKBot |
| --- | --- | --- |
| Primary institution | Xerox PARC | University of Pennsylvania (ModLab) |
| Module DOF | 1-DOF hinge per module | U-bar (2-DOF-capable) and L7 (1-DOF) unit types |
| Kinematic class | Edge-hinged | Edge-hinged |
| Key research contribution | Multi-mode self-reconfiguration between distinct locomotion topologies; scalability to 100+ modules (G3) | Distributed control, communication fault tolerance, configuration self-recognition |
| Notable performance record | High module-count chain demonstration (up to 32 connected modules documented) | Fastest modular robot system (rolling gait) in comparative surveys |
| Docking tolerance | Up to 30 mm translational / 5° rotational (G2) | [Unverified] — specific published docking tolerance figures for CKBot were not found in available sources and should be verified against primary CKBot publications if required |
| Programming environment | PolyKinetic / PARSL scripting language | Distributed control software emphasizing fault-tolerant communication |

### Architectural Diagram

```mermaid
flowchart TD
    A[Chain-Type Modular Robot Family] --> B[PolyBot - Xerox PARC]
    A --> C[CKBot - U Penn ModLab]
    B --> B1[G1: Basic hinge chain concept]
    B1 --> B2[G2: Self-reconfigurable, automatic docking]
    B2 --> B3[G3: Scalability target 100+ modules]
    B --> B4[PolyKinetic / PARSL programming environment]
    C --> C1[U-bar units]
    C --> C2[L7 units - single DOF variant]
    C --> C3[Distributed control and communication fault tolerance research]
    C --> C4[Rolling gait - fastest recorded modular robot system]
```

### Illustration: Edge-Hinged Chain Module Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Edge-Hinged Chain Module Topology (svg_diagram)</text>

<rect x="60" y="110" width="70" height="40" rx="5" fill="#3498db" stroke="#21618c" stroke-width="2" />
<circle cx="130" cy="130" r="6" fill="#333" />
<rect x="140" y="90" width="70" height="40" rx="5" fill="#3498db" stroke="#21618c" stroke-width="2" transform="rotate(-20 175 110)" />
<circle cx="215" cy="105" r="6" fill="#333" />
<rect x="225" y="70" width="70" height="40" rx="5" fill="#3498db" stroke="#21618c" stroke-width="2" transform="rotate(15 260 90)" />
<circle cx="300" cy="95" r="6" fill="#333" />
<rect x="310" y="100" width="70" height="40" rx="5" fill="#3498db" stroke="#21618c" stroke-width="2" transform="rotate(30 345 120)" />
<circle cx="385" cy="130" r="6" fill="#333" />
<rect x="395" y="130" width="70" height="40" rx="5" fill="#3498db" stroke="#21618c" stroke-width="2" />

<text x="320" y="185" text-anchor="middle" font-size="11" fill="#555">Each module rotates about its hinge axis (edge), forming arbitrary chain curvature</text>

<text x="320" y="205" text-anchor="middle" font-size="11" fill="#555">Applicable to PolyBot G3, CKBot L7/Ubot, M-TRAN, and related edge-hinged designs</text>

</svg>

### Significance in Modular Robotics History

Both platforms sit within the broader taxonomy of chain-type versus lattice-type self-reconfigurable robots, with Chirikjian and Murata developing lattice reconfiguration systems while Yim developed the chain-based system lineage that PolyBot and CKBot both belong to. As foundational chain-type platforms, they established design patterns — genderless/self-aligning docking connectors, distributed neighbor-to-neighbor control, multi-gait reconfiguration — that directly informed the homogeneous module design principles and connector self-correction strategies used throughout subsequent modular robotics research, including successor platforms such as SMORES and Ubot referenced in the comparative modular robotics literature. [ResearchGate](https://www.researchgate.net/publication/291787599_Modular_Self-Reconfigurable_Robot_Systems)

[Inference] Because both platforms originate primarily from peer-reviewed robotics conference literature (ICRA, IROS) spanning roughly 2000–2010, some specific numeric specifications (exact mass, precise actuator torque ratings, exact connector current-carrying capacity) were not comprehensively available in the retrieved sources and would require direct consultation of the original PolyBot and CKBot publications for a fully quantitative specification sheet.

**Key Points**

- PolyBot (Xerox PARC, Yim et al.) progressed through three generations, with G2 introducing automatic self-reconfigurable docking and G3 targeting scalability to over 100 modules.
- PolyBot was the first platform to demonstrate sequential self-reconfiguration between two topologically distinct locomotion modes, and its G2 connector tolerated up to 30 mm translational and 5° rotational docking misalignment.
- CKBot (University of Pennsylvania) emphasized distributed control, communication fault tolerance, and configuration self-recognition across its U-bar and L7 module types, and its rolling gait is recorded as the fastest among comparable modular robot systems.
- Both platforms belong to the edge-hinged kinematic class of chain-type modular robots, alongside later platforms such as M-TRAN, SuperBot, SMORES, and Ubot.
- Chain length in these systems introduces cumulative joint-angle error affecting long-range positioning and docking reliability, a practical illustration of tolerance stack-up in modular chain architectures.

**Next Steps**

- M-TRAN and lattice-type self-reconfigurable robot architectures
- SMORES and Ubot as successor edge-hinged modular platforms
- Distributed control and fault-tolerant communication protocols for chain-type robots
- Genderless connector design in chain-module docking systems
- Configuration space planning and reconfiguration algorithms for chain-type robots
- Multi-gait locomotion control for terrain-adaptive modular robots