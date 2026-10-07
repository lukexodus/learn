## Lattice-Based Platforms: M-TRAN and ATRON

### Overview

M-TRAN and ATRON are landmark lattice-type self-reconfigurable modular robot platforms, contrasting with the chain-type architecture of platforms such as PolyBot and CKBot. Lattice-type systems organize modules on a regular grid (typically cubic), with each module occupying a discrete lattice cell and connecting to neighboring cells through multiple docking faces, enabling reconfiguration into a wide range of 3D structures rather than being constrained to a linear chain topology. M-TRAN was developed at Japan's National Institute of Advanced Industrial Science and Technology (AIST) under Satoshi Murata and colleagues; ATRON was developed at the University of Southern Denmark's Maersk McKinney Møller Institute under Henrik Hautop Lund and colleagues.

### M-TRAN: Design and Hybrid Architecture

#### Core Design Philosophy

M-TRAN (Modular TRANsformer) was explicitly designed to offer features of both lattice and linear (chain) types, giving it a hybrid character distinct from a purely lattice-type system: M-TRAN behaves as a lattice-type system for self-reconfiguration and then acts as a string-type robotic system for locomotion. This hybrid design, the 3D shape of the block parts, and parallel joint axes are described as key to realizing a flexible self-reconfigurable robotic system.

#### Module Architecture

Each M-TRAN module has an independent battery, two-degree-of-freedom motion, six-surface-connection capability, and onboard intelligence with inter-module communication. Each actuated joint angle ranges ±90 degrees; when all angles are controlled to 0° or ±90°, all connected module blocks line up into a regular cubic lattice, which is the mechanism by which M-TRAN achieves precise lattice-aligned self-reconfiguration despite using a continuously-actuated rotary joint rather than a discretely-indexed one.

#### Generational Development

- **M-TRAN I**: the original prototype establishing the hybrid lattice/chain concept.
- **M-TRAN II**: the second prototype, with many improvements allowing more versatile whole-body motions and more complex reconfigurations, including a demonstrated metamorphosis from a four-legged walker to a caterpillar-like form.
- **M-TRAN III**: a new prototype developed with an improved, faster and more rigid connection mechanism. Self-reconfiguration experiments using up to 24 modules were undertaken using both centralized and decentralized control, and identical self-reconfiguration behavior was demonstrated when different physical modules were substituted in the initial configuration — a direct empirical validation of the interchangeability principle underlying homogeneous module design.

#### Control and Software

A series of software programs was developed to drive M-TRAN hardware, including a kinematics simulator, a user interface for designing configurations and motion sequences for given tasks, and an automatic motion planner for a regular cluster of M-TRAN modules, all integrated under a host-computer-supervised system. Decentralized control experiments demonstrated a modular structure moving in a given direction as a flow produced by local self-reconfigurations — a distributed, neighbor-driven reconfiguration behavior analogous in spirit to the distributed control patterns seen in CKBot's chain-type architecture, but applied to lattice topology.

#### Locomotion Demonstrations

M-TRAN's hybrid architecture was demonstrated switching between distinct morphological modes for different tasks: in a small-sized configuration it walks in the form of a legged robot, then changes into a snake-like robot to enter narrow spaces — directly paralleling the multi-gait terrain-adaptive reconfiguration philosophy demonstrated by PolyBot, but achieved through M-TRAN's combined lattice/chain hybrid module design.

### ATRON: Design and Spherical Module Architecture

#### Core Design Philosophy

ATRON is a lattice-based self-reconfigurable robot with modules composed of two hemispheres joined by a single revolute joint. Design considerations leading to the ATRON design followed a survey and comparison of approximately fifteen prior self-reconfigurable robot designs, explicitly informed by and evolved from lessons of the M-TRAN system. Notably, even though ATRON modules are minimalistic — having only one actuated degree of freedom — the collective of modules is capable of self-reconfiguring in three dimensions, demonstrating that rich collective reconfiguration behavior does not require high per-module actuation complexity.

#### Physical Module Construction

Each ATRON module is an 11 cm-diameter sphere constructed from two hemispheres, a "north" and "south" half, that rotate relative to each other around the equatorial joint using an onboard motor. Each hemisphere carries a set of male and female connectors allowing modules to hook together and operate in unison, with systems built from as few as one or two modules up to several hundred; the design team manufactured on the order of 100 ATRON units.

Design commentary from contemporaneous researchers (Kurokawa, AIST) noted that ATRON's design is comparatively simple relative to other metamorphic robot designs of the era, though still non-trivial, incorporating on the order of four connection mechanisms and associated electronics per module — an explicit trade-off between per-module mechanical simplicity (single DOF) and per-module connector/electronic complexity (multiple docking faces).

#### Docking Interface

The ATRON module design in later documentation is described as having eight docking interfaces per module (a cube-like arrangement of connection points around the spherical body), enabling flexible lattice connectivity in three dimensions despite each module's single rotational degree of freedom.

#### Development Lineage and HYDRA Project

ATRON was developed within the EU-funded HYDRA project, a collaboration between the Maersk Institute, LEGO, the University of Edinburgh, and the University of Zurich, which additionally developed a related spherical module variant called HYDRON intended for use in fluid environments, while ATRON was created for terrestrial use — illustrating how the core lattice-module design concept was adapted across different operating-environment variants within the same research program.

#### Locomotion and Reconfiguration Demonstrations

ATRON demonstrated walking, rolling, and slithering locomotion modes from the same underlying module collective, with reconfiguration of its individual modules allowing the robot to change its mode of locomotion on command — directly analogous to the multi-gait reconfiguration goals pursued by PolyBot and M-TRAN, achieved here through ATRON's spherical single-DOF lattice module rather than a hinge-chain or hybrid lattice/chain design.

### Comparative Architecture Table

| Aspect | M-TRAN | ATRON |
| --- | --- | --- |
| Institution | AIST (Japan), Murata et al. | University of Southern Denmark (Maersk Institute), Lund et al. |
| Module geometry | Rectangular/block-shaped, cubic-lattice-aligned | Spherical (two hemispheres), 11 cm diameter |
| DOF per module | 2 (two-degree-of-freedom motion) | 1 (single revolute joint at equator) |
| Connection faces | Six-surface-connection capability | Multiple docking interfaces (described as eight in later documentation) |
| Architectural class | Hybrid lattice/chain (explicitly designed for both) | Purely lattice-type |
| Max modules demonstrated | Up to 24 in distributed self-reconfiguration experiments (M-TRAN III) | On the order of 100 units manufactured |
| Key research contribution | Hybrid lattice/chain reconfiguration; validated module interchangeability | Minimalistic single-DOF module achieving full 3D lattice reconfiguration |
| Notable locomotion demonstration | Four-legged walker to caterpillar metamorphosis | Walking, rolling, and slithering from one module collective |

### Architectural Diagram

```mermaid
flowchart TD
    A[Lattice-Type Modular Robot Family] --> B[M-TRAN - AIST]
    A --> C[ATRON - Univ. Southern Denmark]
    B --> B1[M-TRAN I: hybrid lattice/chain concept]
    B1 --> B2[M-TRAN II: 4-legged walker to caterpillar morphosis]
    B2 --> B3[M-TRAN III: improved rigid connector, up to 24 modules]
    B --> B4[2-DOF block modules, 6-surface connection]
    C --> C1[Spherical module: 2 hemispheres, single revolute joint]
    C --> C2[Multiple docking interfaces per module]
    C --> C3[~100 units manufactured]
    C --> C4[Walking, rolling, slithering from one module set]
```

### Illustration: M-TRAN vs. ATRON Module Geometry

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Lattice Module Geometry Comparison (svg_diagram)</text>


<text x="160" y="55" text-anchor="middle" font-size="12" font-weight="bold">M-TRAN (block, 2-DOF)</text>

<rect x="100" y="80" width="60" height="60" fill="`#3498db`" stroke="`#21618c`" stroke-width="2" />

<rect x="160" y="80" width="60" height="60" fill="`#2980b9`" stroke="`#1a5276`" stroke-width="2" transform="skewY(-15) translate(20,-30)" />

<circle cx="160" cy="110" r="5" fill="#333" />

<text x="160" y="175" text-anchor="middle" font-size="10" fill="#555">Cubic block halves, parallel joint axes</text>

<text x="160" y="190" text-anchor="middle" font-size="10" fill="#555">6-surface connection capability</text>



<text x="480" y="55" text-anchor="middle" font-size="12" font-weight="bold">ATRON (sphere, 1-DOF)</text>

<circle cx="480" cy="115" r="55" fill="none" stroke="`#e67e22`" stroke-width="2" />

<path d="M 425 115 A 55 55 0 0 1 535 115" fill="`#e67e22`" opacity="0.5" />

<path d="M 425 115 A 55 55 0 0 0 535 115" fill="`#f39c12`" opacity="0.5" />

<line x1="425" y1="115" x2="535" y2="115" stroke="#333" stroke-width="2" />

<text x="480" y="120" text-anchor="middle" font-size="9">equatorial joint</text>

<text x="480" y="190" text-anchor="middle" font-size="10" fill="#555">Two hemispheres, single revolute joint</text>

<text x="480" y="205" text-anchor="middle" font-size="10" fill="#555">Multiple docking interfaces around body</text>

<text x="320" y="250" text-anchor="middle" font-size="11" fill="#555">Both achieve 3D lattice self-reconfiguration with minimal per-module actuation</text>

</svg>

### Significance and Taxonomic Placement

Both platforms are consistently cited together in comparative modular robotics surveys as the leading examples of the lattice-type (and, in M-TRAN's case, hybrid lattice/chain-type) architectural family, contrasting with the chain-type lineage represented by PolyBot and CKBot. Chirikjian and Murata are credited with developing lattice reconfiguration systems, while Yim developed the chain-based lineage — situating M-TRAN and ATRON as the lattice counterparts to the chain-type case studies. This taxonomic split (chain-type vs. lattice-type vs. hybrid-type) remains the standard classification framework used throughout the self-reconfigurable modular robotics literature for organizing subsequent platforms.

[Inference] Specific quantitative figures such as exact module mass, actuator torque, or precise connector current ratings for either platform were not comprehensively available in the retrieved sources; a fully quantitative specification comparison would require direct consultation of the primary M-TRAN (Murata et al., IEEE/ASME Trans. Mechatronics) and ATRON (Østergaard et al., Autonomous Robots, 2006) publications.

**Key Points**

- M-TRAN uses a hybrid lattice/chain-type architecture with 2-DOF block-shaped modules, six-surface connectivity, and joint angles restricted to 0°/±90° to enable precise cubic-lattice alignment.
- ATRON uses a purely lattice-type architecture with minimalistic single-DOF spherical modules (two hemispheres joined by one revolute joint), achieving full 3D reconfiguration despite the reduced per-module actuation.
- Both platforms demonstrated multi-modal locomotion (walking, snake-like/caterpillar movement, and for ATRON also rolling) from reconfiguration of the same homogeneous module collective.
- M-TRAN III's distributed self-reconfiguration experiments validated true module interchangeability by demonstrating identical reconfiguration outcomes when different physical modules were substituted.
- M-TRAN and ATRON represent the lattice-type (and hybrid) counterpart to the chain-type lineage exemplified by PolyBot and CKBot within the standard chain/lattice/hybrid taxonomy of self-reconfigurable robotics.

**Next Steps**

- Chain-based platforms: PolyBot and CKBot (contrasting architecture)
- Hybrid lattice/chain-type reconfiguration algorithms and metamodule abstractions
- Distributed decentralized control for lattice-based self-reconfiguration
- Cubic lattice coordinate systems and reconfiguration planning algorithms
- Docking connector design for multi-face lattice modules
- Comparative surveys of self-reconfigurable robot taxonomies (chain, lattice, hybrid, mobile)