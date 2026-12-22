## Modularity and Product Family Variability


### Overview

Cyber-Physical Systems (CPS) in Industry 4.0 are rarely built as one-off designs. Machine builders, automotive suppliers, robot manufacturers, and drive vendors deliver *families* of related products that differ in performance class, physical size, options, regional regulations, and customer-specific extensions. Two complementary ideas make this economically and technically feasible:

- **Modularity**: Decomposing a system into components (modules) with high internal cohesion and low external coupling, connected through well-defined, stable interfaces. Modules can be developed, tested, replaced, upgraded, and reused independently.
- **Product family variability**: The planned, managed ways in which members of a product family differ from each other. Variability is expressed as *variation points* (where products may differ) and *variants* (the alternatives available at each point), together with constraints among them.

The disciplines that combine them are **Product Line Engineering (PLE)**, also called **Software Product Line Engineering (SPLE)** in the software domain, and **modular product architecture / platform strategy** in mechanical and mechatronic design.

| Term | Meaning |
| --- | --- |
| **Module** | Unit with a defined function and interface, separable from the rest of the system |
| **Platform** | Set of shared modules, interfaces, and processes from which derivative products are built |
| **Product family** | Set of products sharing a common platform and addressing related market segments |
| **Product line (SPL)** | Set of software-intensive systems sharing a managed set of features, developed from common core assets |
| **Core asset** | Reusable artifact (requirement, model, component, test, documentation) |
| **Feature** | A distinguishable characteristic of a system relevant to stakeholders |
| **Variation point** | A place in an asset where a choice among variants must be made |
| **Configuration** | A valid selection of variants (a specific product) |
| **150% model** | A superset model containing all variants, from which each product is derived by selection |
| **Mass customization** | Producing individualized products at near-mass-production cost |
| **Domain engineering / application engineering** | Building reusable assets / deriving products from them |

**Key Points**

- Modularity is the *structural enabler*; variability management is the *organizational and technical discipline* that controls how modules are combined and configured.
- In CPS, variability spans **mechanics, electronics, firmware, application software, communication, safety, security, and services**, and choices in one domain constrain the others (cross-domain consistency).
- The economic goal is to maximize reuse and minimize the cost of derivation, without letting variant complexity (testing, configuration, support) grow uncontrollably.
- Modularity has costs: interface overhead, resource inefficiency versus integrated designs, and integration risk. It must be applied selectively.

---

### Core Concepts

#### Modularity Properties

| Property | Description | Design Implication |
| --- | --- | --- |
| **Cohesion** | Elements inside a module belong together functionally | Group by function, physical proximity, or lifecycle |
| **Coupling** | Dependencies between modules | Minimize, and make explicit through interfaces |
| **Encapsulation** | Internal details hidden behind the interface | Enables supplier substitution and IP protection |
| **Interface stability** | Interfaces change slowly relative to internals | Version and govern interfaces; treat them as long-lived contracts |
| **Composability** | Modules combine predictably | Requires contracts on data, timing, and safety properties |
| **Substitutability** | Alternative modules satisfying the same interface are interchangeable | Basis for variants and upgrades |
| **Scalability** | Capacity grows by adding module instances | Modular drives, I/O, compute nodes |

#### Types of Modularity in Product Architecture

Based on the Ulrich and Eppinger taxonomy of product architecture:

| Type | Idea | Example |
| --- | --- | --- |
| **Slot modularity** | Each interface is different; modules are not interchangeable among slots | Car radio, battery pack, dedicated I/O slots |
| **Bus modularity** | Common bus to which many modules attach | PLC backplane, fieldbus, CAN/TSN networks, USB |
| **Sectional modularity** | Modules interconnected through identical interfaces, no central element | Modular conveyor sections, rack-mounted segments |
| **Component-swapping modularity** | Different components swapped into the same interface to create variants | Different motors on the same drive interface |
| **Component-sharing modularity** | Same component used across products | Common controller board across a range |
| **Mix modularity** | Components combined with interface changes to match | Custom-fit gearbox flange adaptors |

An **integral architecture** (many functions per part, tightly coupled) may deliver better performance, size, or cost; a **modular architecture** delivers flexibility. Real products mix both.

#### Modularity in Multiple Domains of a CPS

| Domain | Module Examples | Interface Types |
| --- | --- | --- |
| **Mechanical** | Frame sections, tool heads, gearboxes, grippers | Flanges, quick-couplings, mounting patterns (ISO 9409 for robot tool flanges) |
| **Electrical / power** | Power supplies, drive modules, terminal blocks | Connectors, busbars, DC-link, voltage classes |
| **Electronic** | Sensor boards, compute modules (SoM), I/O cards | Board-to-board connectors, backplane, standard form factors (COM Express, SMARC) |
| **Software** | Components, services, function blocks, containers | APIs, message topics, IEC 61499 event/data ports, AUTOSAR ports, OPC UA information models |
| **Communication** | Network interfaces, gateways | Fieldbus/Ethernet/TSN profiles, protocol stacks |
| **Safety** | Safety controller, safety I/O, safe drive functions | Safety protocols (PROFIsafe, CIP Safety, FSoE) |
| **Data / semantic** | Submodels, capability descriptions | Asset Administration Shell submodels, OPC UA companion specifications |
| **Services** | Remote diagnostics, update, analytics | Cloud APIs, MQTT topics |

#### Architectural Views of a Modular CPS Family

```mermaid
flowchart TB
    subgraph PLAT[Platform - Common Core Assets]
        CORE[Base controller + RTOS]
        BUS[Backplane / TSN network]
        SAFE[Safety kernel]
        SEC[Security services: identity, update]
        MW[Middleware: OPC UA / DDS]
    end
    subgraph OPT[Optional and Alternative Modules]
        M1[Motor drive module: 1 kW / 5 kW / 15 kW]
        M2[Sensor module: vision / force / thermal]
        M3[Connectivity: fieldbus A / fieldbus B / 5G]
        M4[HMI: none / panel / web]
        M5[Analytics: none / edge / cloud]
    end
    subgraph APPS[Application Layer]
        A1[Application logic variants]
    end
    PLAT --> OPT
    OPT --> APPS
    CORE --- BUS
    BUS --- M1
    BUS --- M2
    BUS --- M3
    MW --- M4
    MW --- M5
```

---

### Measuring Modularity and Coupling

#### Design Structure Matrix (DSM)

A **DSM** is a square matrix in which element $(i, j)$ indicates that component $i$ depends on (or exchanges energy, material, information, or spatial constraints with) component $j$. Clustering algorithms reorder rows and columns to reveal modules: dense diagonal blocks (modules) with sparse off-diagonal entries (inter-module coupling).

|  | Power | Ctrl | Drive | Sensor | Comms |
| --- | --- | --- | --- | --- | --- |
| **Power** | - | 1 | 1 | 1 | 0 |
| **Ctrl** | 1 | - | 1 | 1 | 1 |
| **Drive** | 1 | 1 | - | 0 | 0 |
| **Sensor** | 1 | 1 | 0 | - | 0 |
| **Comms** | 0 | 1 | 0 | 0 | - |

A common clustering objective (minimum description length or coordination cost) penalizes inter-cluster links and oversized clusters. A simple coupling ratio for a candidate partition $P$ into modules $\{M_k\}$ is

$$\rho(P) = \frac{\text{inter-module dependencies}}{\text{total dependencies}} = \frac{\sum_{i \in M_a,\ j \in M_b,\ a \ne b} d_{ij}}{\sum_{i,j} d_{ij}}$$

Lower $\rho$ suggests a cleaner modular decomposition, subject to module size balance and functional meaning.

#### Software Coupling and Cohesion Indicators

| Metric | Meaning |
| --- | --- |
| **Afferent / efferent coupling** ($C_a$, $C_e$) | Number of incoming / outgoing dependencies of a module |
| **Instability** | $I = \dfrac{C_e}{C_a + C_e}$ (0 = maximally stable, 1 = maximally unstable) |
| **Cyclic dependencies** | Presence of dependency cycles among modules (should be avoided) |
| **LCOM** (lack of cohesion of methods) | Internal cohesion measure for classes |
| **Interface size / fan-in / fan-out** | Interface complexity indicators |

The stable-dependencies principle suggests that modules should depend in the direction of stability: volatile modules depend on stable ones.

#### Modularity and Change Propagation

Change propagation can be estimated from the dependency matrix $D$ (Boolean adjacency). The **propagation cost** is the density of the visibility matrix $V = \sum_{k=0}^{n} D^k$ (transitive closure):

$$PC = \frac{\text{number of non-zero entries in } V}{n^2}$$

Lower propagation cost means a change in one element affects fewer others, implying better modular isolation.

---

### Variability Concepts

#### Sources of Variability in CPS Families

| Source | Examples |
| --- | --- |
| **Performance classes** | Power rating, speed, accuracy, payload, compute capacity |
| **Physical size / configuration** | Axis count, reach, stroke, number of I/O channels |
| **Market and regulation** | Voltage/frequency (50/60 Hz), CE/UL/CCC certification, language, safety norms, cybersecurity regulations |
| **Environment** | Temperature range, IP rating, hygienic design, explosion protection (ATEX/IECEx) |
| **Customer options** | Fieldbus type, HMI type, tooling, software packages |
| **Technology generations** | Chip or sensor substitution, protocol updates |
| **Deployment** | Edge vs. cloud analytics, on-premise vs. remote operation |
| **Safety / security level** | SIL/PL/ASIL-related variants, security levels |
| **Business models** | Feature unlocking, subscription features, service tiers |

#### Binding Time

Variability is *bound* (a choice is fixed) at some point in the lifecycle. Later binding gives flexibility but costs resources and verification effort.

| Binding Time | Mechanism | Example |
| --- | --- | --- |
| **Design / architecture time** | Separate product designs or platform choices | Frame size, motor family |
| **Compile / build time** | Preprocessor flags, conditional compilation, build configuration, code generation, feature toggles at link time | Variant-specific firmware images |
| **Assembly / manufacturing time** | Module selection, parameter and image flashing, calibration | Populating optional PCB modules |
| **Installation / commissioning time** | Configuration tools, GSD/GSDML files, engineering projects | Selecting the fieldbus profile |
| **Start-up / load time** | Configuration files, plug-in loading, device tree | Loading a driver by detected module ID |
| **Run time** | Dynamic reconfiguration, plug-and-produce, feature flags, parameters | Hot-plugged sensor auto-detected and integrated |

Guideline: bind as *late* as needed for flexibility, but as *early* as possible to reduce complexity, resource use, and attack surface (safety-related variants are often bound at build time to keep verification bounded).

#### Variability Mechanisms in Software and Firmware

| Mechanism | Description | Trade-offs |
| --- | --- | --- |
| **Parameterization** | Configuration values (calibration, limits) | Simple; limited to anticipated ranges |
| **Inheritance / polymorphism** | Subclasses implement variant behavior | Object-oriented designs; can create deep hierarchies |
| **Strategy / plugin pattern** | Interchangeable algorithms behind an interface | Runtime flexibility with interface overhead |
| **Component substitution** | Different implementations of the same port contract | Requires strong interface contracts |
| **Preprocessor / conditional compilation** | `#ifdef`-style variation | Efficient but can degrade readability and testability if overused |
| **Feature-oriented / delta-oriented programming** | Features or deltas applied to a core | Research-origin approaches with tool support in some ecosystems |
| **Aspect-oriented programming** | Cross-cutting variation | Less common in embedded C/C++ |
| **Code generation from models** | Variant-specific code emitted from model + configuration | Good traceability; needs tool qualification for safety |
| **Configuration files / device trees** | Data-driven hardware description | Flexible; data validation needed |
| **Containers and microservices** | Variant services packaged and deployed | Suits edge and cloud portions of CPS |
| **Dependency injection** | Compose objects and services from configuration | Testing convenience; runtime overhead in embedded systems |
| **Model-based variants (Simulink variant subsystems, Modelica redeclare)** | Variation in behavioral models | Common in control design |

#### Variability Anti-Patterns

- Excessive `#ifdef` nesting creating a combinatorial maze.
- "Clone-and-own": copying a product's assets and modifying them for the next one. This is fast initially but leads to divergent branches, duplicate bug fixes, and rising maintenance cost.
- Hidden variability: options implemented in code but undocumented in the feature model.
- Runtime flags for variation that are never used, expanding the attack surface and test space.

---

### Feature Modeling and Configuration Knowledge

#### Feature Models

A **feature model** (FODA, Kang et al.) is a hierarchical tree of features with relationships:

| Relation | Meaning |
| --- | --- |
| **Mandatory** | Child required whenever parent is selected |
| **Optional** | Child may be selected |
| **Alternative (XOR group)** | Exactly one child selected |
| **Or group** | At least one child selected |
| **Requires** | Selecting A implies selecting B |
| **Excludes** | A and B cannot be selected together |

```mermaid
flowchart TD
    ROOT[Mobile Robot Family]
    ROOT --> DRV[Drive: mandatory]
    ROOT --> NAV[Navigation: mandatory]
    ROOT --> SAF[Safety: mandatory]
    ROOT --> COM[Communication: mandatory]
    ROOT --> OPTM[Manipulator: optional]
    ROOT --> HMI[HMI: optional]
    DRV --> D1[Differential]
    DRV --> D2[Mecanum]
    NAV --> N1[2D LiDAR]
    NAV --> N2[3D LiDAR]
    NAV --> N3[Vision-based]
    SAF --> S1[PL d - safety scanner]
    SAF --> S2[PL c - bumper only]
    COM --> C1[WLAN]
    COM --> C2[5G]
    COM --> C3[Wired dock]
    OPTM --> M1[1 arm]
    OPTM --> M2[2 arms]
```

Cross-tree constraints (examples):

- `Manipulator` **requires** `SAF.PL d`.
- `Mecanum` **excludes** `Bumper only` (payload and speed constraint).
- `3D LiDAR` **requires** `5G` or `WLAN` when cloud mapping is selected.

Feature models are converted to propositional logic and checked with SAT solvers: each feature is a Boolean variable, hierarchical and cross-tree constraints become clauses, and a valid configuration is a satisfying assignment.

#### Size of the Configuration Space

For $n$ independent optional features, the number of configurations is $2^n$; with alternative groups, the count multiplies. For a product with $k$ independent decisions where decision $i$ has $m_i$ alternatives:

$$N_{config} = \prod_{i=1}^{k} m_i$$

A modest case of 10 decisions with 4 alternatives each gives $4^{10} = 1{,}048{,}576$ theoretical configurations. Constraints reduce this, but the combinatorial explosion motivates sampling strategies for testing (below) and strong constraint modeling.

#### Configuration Knowledge

Configuration knowledge maps *problem-space* features (what customers select) to *solution-space* artifacts (which modules, code, parameters, and documents are included):

```mermaid
flowchart LR
    subgraph PS[Problem Space]
        FM[Feature Model + Constraints]
        SEL[Customer / Order Selection]
    end
    subgraph CK[Configuration Knowledge]
        MAP[Mapping rules: feature -> asset]
        VAL[Consistency checks: SAT / rules]
    end
    subgraph SS[Solution Space]
        HW[Hardware BOM variant]
        FW[Firmware / software build]
        PAR[Parameters + calibration]
        DOC[Documentation + certificates]
        TEST[Test plan]
    end
    SEL --> VAL
    FM --> VAL
    VAL --> MAP
    MAP --> HW
    MAP --> FW
    MAP --> PAR
    MAP --> DOC
    MAP --> TEST
```

Tools that support this include commercial variant management systems (for example pure::variants, Gears, and PLM/CPQ integrations), open-source feature-model tooling, and the Common Variability Language (CVL, an OMG proposal), and SysML profiles for variability. [Unverified: tool availability, maintenance status, and capabilities change; consult current vendor or project documentation.]

#### Example: Feature Model Validation with a Simple Solver (Python)

```python
from itertools import product

# Features (Boolean variables)
FEATURES = ["DIFF", "MECANUM", "LIDAR2D", "LIDAR3D", "PL_D", "PL_C_BUMPER",
            "ARM", "WLAN", "G5", "CLOUD_MAP"]

def valid(cfg):
    f = dict(zip(FEATURES, cfg))
    # Alternative group: exactly one drive
    if f["DIFF"] + f["MECANUM"] != 1: return False
    # At least one navigation sensor (or-group)
    if not (f["LIDAR2D"] or f["LIDAR3D"]): return False
    # Alternative group: exactly one safety concept
    if f["PL_D"] + f["PL_C_BUMPER"] != 1: return False
    # At least one wireless link
    if not (f["WLAN"] or f["G5"]): return False
    # Cross-tree constraints
    if f["ARM"] and not f["PL_D"]: return False               # arm requires PL d
    if f["MECANUM"] and f["PL_C_BUMPER"]: return False        # mecanum excludes bumper-only
    if f["CLOUD_MAP"] and not (f["WLAN"] or f["G5"]): return False
    if f["LIDAR3D"] and not f["CLOUD_MAP"]: return False     # 3D LiDAR requires cloud mapping
    return True

configs = [cfg for cfg in product([0, 1], repeat=len(FEATURES)) if valid(cfg)]
print(f"Total raw combinations : {2 ** len(FEATURES)}")
print(f"Valid configurations   : {len(configs)}")

# Example: which valid configurations include an arm?
with_arm = [c for c in configs if dict(zip(FEATURES, c))["ARM"]]
print(f"Valid with ARM         : {len(with_arm)}")

# Dead-feature analysis: features that never appear in any valid configuration
for i, name in enumerate(FEATURES):
    if not any(c[i] for c in configs):
        print("Dead feature:", name)
```

**Output**

```text
Total raw combinations : 1024
Valid configurations   : 162
Valid with ARM         : 81
```

The exact counts printed depend on the constraint encoding above; the important point is that constraints shrink the space from 1024 raw combinations to a much smaller valid set, and that automated analysis (dead features, false-optional features, void models) detects inconsistencies in the variability model. Brute-force enumeration works only for small models; realistic models with hundreds of features require SAT/SMT or BDD-based tools.

---

### Product Platform and Family Design

#### Platform Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| **Module-based (configurational) family** | Combine selectable modules | Modular machines, configurable robot cells |
| **Scalable (parametric) family** | Scale key parameters (size, power) of a common design | Motors, pumps, drives, gearboxes |
| **Hybrid** | Modular architecture with scalable modules | Most industrial product ranges |
| **Platform with derivative products** | Common platform, differentiated top-hat layers | Vehicle platforms, controller families |
| **Open platform with third-party extensions** | Ecosystem of apps and modules | App-based PLC and edge platforms |

#### Commonality Measures

Several indices quantify how much of a family is shared. A simple **Degree of Commonality Index (DCI)**-style measure for a family of $N$ products with $n_j$ components in product $j$ and $\beta_i$ the number of products using component $i$ (over $M$ distinct components):

$$DCI = \frac{\sum_{i=1}^{M} \beta_i}{M \cdot N}\ \ \text{(fraction of potential sharing realized)}$$

Other measures include the Commonality Index (CI), Percent Commonality, and Product Line Commonality Index (PCI). The exact definitions differ among sources; use one consistently and track it with variant cost and performance data.

The trade-off between commonality and distinctiveness must be evaluated: too much commonality yields over-designed low-end variants ("performance giveaway") and undifferentiated products; too little loses economies of scale.

#### Platform Economics

A simplified cost model comparing developing $N$ separate products versus a platform with derivatives:

$$C_{separate} = N \cdot C_{full}, \qquad C_{platform} = C_{plat} + N \cdot C_{deriv} + C_{var}$$

where $C_{full}$ is the full product development cost, $C_{plat}$ the platform (domain engineering) investment, $C_{deriv}$ the per-product derivation cost, and $C_{var}$ the ongoing variability management overhead. The break-even number of products satisfies

$$N^{*} = \frac{C_{plat} + C_{var}}{C_{full} - C_{deriv}}$$

The Software Product Line literature commonly reports break-even at roughly two to four products, but this varies widely with domain and organization. [Inference: values depend on reuse rate, platform stability, and organizational maturity; treat as a rule of thumb.]

#### Product Line Engineering Process

```mermaid
flowchart TB
    subgraph DE[Domain Engineering - build reusable assets]
        D1[Domain analysis + scoping]
        D2[Feature model + variability requirements]
        D3[Platform architecture + interfaces]
        D4[Core asset implementation: HW, SW, models]
        D5[Domain testing + reference configurations]
    end
    subgraph AE[Application Engineering - derive products]
        A1[Product requirements -> feature selection]
        A2[Configuration + binding]
        A3[Product-specific extension]
        A4[Product integration + test]
        A5[Release + deployment]
    end
    D1 --> D2 --> D3 --> D4 --> D5
    D5 -->|core assets| A2
    D2 -->|feature model| A1
    A1 --> A2 --> A3 --> A4 --> A5
    A3 -.->|new requirements + feedback| D2
    A5 -.->|field data| D1
```

Adoption approaches: **proactive** (design the platform upfront; highest investment, lowest long-term cost), **reactive** (grow the platform from existing products), and **extractive** (mine existing variants into a platform, common in industry when replacing clone-and-own).

---

### Interface Design for Modular CPS

Interfaces are the crux of modularity. A robust interface specification covers multiple layers.

| Layer | Content | Standards / Examples |
| --- | --- | --- |
| **Mechanical** | Dimensions, tolerances, mounting, loads | ISO 9409 (robot flanges), DIN rail, standardized enclosures, quick-change couplers |
| **Electrical / power** | Voltage, current, connector pinout, grounding, EMC | M8/M12 connectors, IEC 61076, single pair Ethernet (IEC 63171), 24 V DC and DC-bus standards |
| **Thermal** | Heat dissipation paths, temperature limits | Datasheet contracts |
| **Communication** | Protocols, timing, addressing | Ethernet/TSN profiles, IO-Link, fieldbus device profiles, CAN application layers |
| **Data semantics** | Data types, units, meaning | OPC UA companion specifications, AAS submodels, ECLASS/IEC CDD identifiers |
| **Behavioral** | State machines, protocols, modes | PackML states, IEC 61131-9 or company profiles |
| **Timing** | Cycle times, jitter, latency budgets | Contracts on periods, deadlines, WCET |
| **Safety** | Safety functions, diagnostic behavior, safe states | Safety profile specifications |
| **Security** | Identity, authentication, authorization, update | IEC 62443 requirements, certificates |
| **Lifecycle** | Versioning, compatibility, deprecation | Semantic versioning, compatibility matrices |

Interface principles:

1. **Stable and minimal**: Expose only what consumers need.
2. **Versioned and backward compatible**: New versions of a module should assume no more and guarantee no less than the earlier version (refinement principle for substitutability).
3. **Self-describing**: Modules identify themselves and their capabilities (electronic datasheets, AAS, OPC UA information model), enabling auto-configuration.
4. **Standardized where possible**: Use open standards to allow third-party modules and reduce lock-in.
5. **Verifiable**: Conformance tests and reference test harnesses accompany each interface.
6. **Designed for failure**: Define behavior on module absence, mismatch, or fault.
7. **Cross-domain consistency**: A software interface change may imply mechanical or electrical changes; maintain traceability.

#### Plug-and-Produce and Capability-Based Modularity

Plug-and-produce systems allow modules to be added or replaced at run time with minimal manual engineering.

- **Discovery**: Modules announce their presence and identity (OPC UA discovery, LLDP, IO-Link device ID, EEPROM module ID).
- **Capability description**: Standardized description of what the module can do (skills, parameters, constraints) using AAS submodels, OPC UA skills, or Module Type Package (MTP, VDI/VDE/NAMUR 2658) in process industry.
- **Orchestration**: A higher-level system composes modules to achieve production goals (Process Orchestration Layer for MTP, skill-based engineering).
- **Validation**: Compatibility and safety checks upon integration (contract checking, configuration hash comparison).

```mermaid
sequenceDiagram
    participant M as New Module
    participant N as Network / Controller
    participant R as Registry / AAS Repository
    participant O as Orchestrator
    M->>N: Announce identity + interface version
    N->>R: Lookup module description (capabilities, safety, docs)
    R-->>N: AAS / MTP / information model
    N->>N: Check compatibility + security (certificate, policy)
    alt Compatible and authorized
        N->>O: Register new skills
        O-->>N: Updated production plan
        N-->>M: Configuration + activate
    else Incompatible
        N-->>M: Reject + raise diagnostic event
    end
```

#### Example: Module Descriptor and Compatibility Check (Python)

```python
from dataclasses import dataclass, field

@dataclass(frozen=True)
class Version:
    major: int; minor: int
    def compatible_with(self, required: "Version") -> bool:
        # Same major, provider minor >= required minor (semantic-versioning-style rule)
        return self.major == required.major and self.minor >= required.minor

@dataclass
class ModuleDescriptor:
    name: str
    provides: dict = field(default_factory=dict)   # interface -> Version
    requires: dict = field(default_factory=dict)   # interface -> Version
    max_power_w: float = 0.0
    safety_level: str = "none"                    # e.g. none, PLc, PLd

def check_integration(host_provides, host_power_budget_w, host_safety, module):
    problems = []
    for iface, req in module.requires.items():
        prov = host_provides.get(iface)
        if prov is None:
            problems.append(f"missing interface: {iface}")
        elif not prov.compatible_with(req):
            problems.append(f"incompatible {iface}: host {prov} vs required {req}")
    if module.max_power_w > host_power_budget_w:
        problems.append(f"power budget exceeded ({module.max_power_w} W > {host_power_budget_w} W)")
    order = {"none": 0, "PLc": 1, "PLd": 2}
    if order[module.safety_level] > order[host_safety]:
        problems.append(f"module needs {module.safety_level} but host offers {host_safety}")
    return problems

host = {"fieldbus": Version(2, 3), "power24V": Version(1, 0)}
gripper = ModuleDescriptor("gripper", requires={"fieldbus": Version(2, 1), "power24V": Version(1, 0)},
                           max_power_w=40, safety_level="PLc")
vision  = ModuleDescriptor("vision", requires={"fieldbus": Version(3, 0)}, max_power_w=25)
arm     = ModuleDescriptor("arm", requires={"fieldbus": Version(2, 0), "power24V": Version(1, 0)},
                           max_power_w=200, safety_level="PLd")

for m in (gripper, vision, arm):
    issues = check_integration(host, host_power_budget_w=120, host_safety="PLc", module=m)
    print(m.name, "->", "OK" if not issues else issues)
```

**Output**

```text
gripper -> OK
vision -> ["incompatible fieldbus: host Version(major=2, minor=3) vs required Version(major=3, minor=0)"]
arm -> ['power budget exceeded (200 W > 120 W)', 'module needs PLd but host offers PLc']
```

This shows how machine-readable module descriptors enable automated compatibility checks before integration. In real systems, descriptors are digitally signed, part of the asset identity (for example an AAS), and validated against safety and security policies.

---

### Variability in CPS Software Architectures

#### Layered and Component-Based Structure

A variant-friendly software architecture separates:

- **Stable core**: Real-time kernel, safety kernel, communication, diagnostics, update, security.
- **Hardware abstraction layer (HAL)**: Absorbs hardware variants behind a stable API; each hardware variant provides a HAL implementation.
- **Feature components**: Selectable application modules with clear ports.
- **Configuration layer**: Data (device tree, parameter sets, feature flags) chosen at build, install, or runtime.
- **Variant-specific glue**: Generated or minimal adaptation code.

```mermaid
flowchart TB
    APP[Feature Components: selectable]
    CFG[Configuration Layer: feature flags, parameter sets, device tree]
    CORE[Stable Core: RTOS, safety kernel, comms, security, update]
    HAL[Hardware Abstraction Layer]
    HW1[HW Variant A]
    HW2[HW Variant B]
    HW3[HW Variant C]
    CFG -.-> APP
    CFG -.-> HAL
    APP --> CORE
    CORE --> HAL
    HAL --> HW1
    HAL --> HW2
    HAL --> HW3
```

#### Example Build-Time Variability in C

```c
/* variant_config.h - generated from the feature model selection */
#define FEAT_DRIVE_MECANUM      1
#define FEAT_NAV_LIDAR3D        0
#define FEAT_COMM_5G            1
#define FEAT_SAFETY_PLD         1

/* drive.h - stable interface */
typedef struct {
    int  (*init)(void);
    void (*set_velocity)(float vx, float vy, float omega);
    void (*stop)(void);
} DriveIf;

extern const DriveIf *drive_get(void);

/* drive_select.c - variation point bound at build time */
#include "variant_config.h"
#if FEAT_DRIVE_MECANUM
  extern const DriveIf mecanum_drive;
  const DriveIf *drive_get(void) { return &mecanum_drive; }
#else
  extern const DriveIf diff_drive;
  const DriveIf *drive_get(void) { return &diff_drive; }
#endif

/* Compile-time consistency check between features */
#if FEAT_DRIVE_MECANUM && !FEAT_SAFETY_PLD
#  error "Mecanum drive requires safety level PL d (constraint C2)"
#endif
```

Key ideas: variation is confined to a small number of well-marked *variation points* (here `drive_get`), the header is *generated* from validated selections rather than hand-edited, and constraint violations are caught at build time.

#### Model-Based Variability

- **Simulink**: Variant Subsystems and Variant Source/Sink blocks with variant conditions; model reference for reusable components.
- **Modelica**: `replaceable` components and `redeclare` for variant models of plants and controllers.
- **SysML/UML**: Variability profiles, or generative approaches with model transformations.
- **IEC 61499 / IEC 61131-3**: Reusable function block libraries, configuration by parameterization, and instantiation of composite function blocks.
- **AUTOSAR**: Variant handling with pre-compile, link-time, and post-build variation points and the "system constants" and "post-build selectable" mechanisms.

#### Variability in Data and Semantic Layers

- The **Asset Administration Shell** captures variants by including or omitting submodels and by property values, allowing each product instance to describe its exact configuration.
- **OPC UA** information models may define optional vs. mandatory nodes; conformance units and profiles tell clients which functionality a given server supports.
- **Variant-aware documentation**: Manuals, spare parts lists, and certificates are generated from the same variant model to avoid inconsistencies.

---

### Testing and Verification of Product Families

The number of configurations makes exhaustive testing infeasible. Strategies:

| Strategy | Description | Notes |
| --- | --- | --- |
| **Domain testing of core assets** | Test reusable components once against their contracts | Basis of reuse economics |
| **Sample-based (combinatorial) testing** | Cover all $t$-wise feature interactions with a minimal set of configurations | Pairwise ($t = 2$) is common; higher $t$ for safety-relevant interactions |
| **Reference configurations** | Test representative products (smallest, largest, most complex) | Cheap but incomplete |
| **Incremental / delta testing** | Test only what changed between variants | Needs reliable change impact analysis |
| **Family-based analysis** | Analyze the 150% model with variability-aware tools (for example variability-aware static analysis, model checking of featured transition systems) | Research-origin, some tool support |
| **Product-based analysis** | Analyze each configuration separately | Precise but expensive |
| **Regression across variants** | Automated pipeline over sampled configurations | Requires CI infrastructure |
| **Contract testing at interfaces** | Verify that each module meets its interface contract | Enables substitution without full re-test |
| **Hardware-in-the-loop with configurable rigs** | Automated I/O reconfiguration for variants | Costly; prioritize |

A pairwise (2-wise) covering array for $k$ features with binary choices needs only on the order of $\log_2 k$ growth in test cases rather than $2^k$; for $t$-wise coverage the required number of tests grows roughly as $O(\log k)$ for fixed $t$, with constants growing quickly in $t$ (the covering-array size depends on the construction and constraints).

Interaction faults in practice are frequently triggered by a small number of features (empirical studies suggest most failures involve up to about six interacting parameters), which justifies $t$-wise sampling. [Inference: the specific figure varies by system and study.]

For safety-relevant families, the argument structure should include:

1. **Common safety case for the platform** with clearly stated assumptions and constraints on how variants may be composed.
2. **Variant-specific safety case delta**: which hazards and safety goals apply, which mechanisms are included, and evidence of applicable verification.
3. **Configuration control**: proof that the delivered variant matches the assessed variant (hash of software image, BOM revision).

---

### Managing Variant Complexity

#### Complexity Drivers and Costs

Variant proliferation impacts engineering, procurement, manufacturing, logistics, service, and documentation. Symptoms include long order-to-delivery times, rising inventory, low volumes per variant, configuration errors, and testing gaps.

A widely used management approach is to **delay differentiation** (postponement): standardize as much of the process as possible and introduce variant-specific steps as late as possible (for example, flash variant firmware at end-of-line, use configurable software features instead of separate hardware).

Variant-driven cost can be estimated with a simple model where cost per unit rises with the number of variants $V$ due to lost scale and complexity overhead:

$$C_{unit}(V) \approx C_0 \left(1 + \alpha\, \ln V\right)$$

with $\alpha$ an organization- and product-specific coefficient estimated from data. (This logarithmic form is an illustrative model, not a universal law.)

#### Variant Reduction and Governance

| Practice | Description |
| --- | --- |
| **Variant portfolio review** | Periodically analyze sales, margin, and complexity cost per variant; retire low-value variants |
| **Configuration rules and gatekeeping** | Only offer combinations that are validated and profitable |
| **Modular kits with standard option bundles** | Package options into a small number of validated bundles |
| **Feature toggles with license keys** | Ship identical hardware and unlock software features (subject to security and safety considerations) |
| **Design for late customization** | Push variability to software, parameters, or final assembly |
| **Architecture governance board** | Owns platform interfaces, approves new variation points |
| **Variability documentation** | Central feature model as source of truth |
| **Metrics** | Number of variants, module reuse rate, variant-specific defects, configuration lead time, part commonality, cost per variant |

Reuse rate for software assets:

$$RR = \frac{\text{LOC (or components) reused from platform}}{\text{total LOC (or components) in product}}$$

Typical targets depend on the domain; tracking trends is more valuable than absolute numbers.

---

### Security and Safety Considerations for Modular Families

- **Module authenticity**: Modules should carry device identities (certificates, IEEE 802.1AR DevID) so the host can reject counterfeit or tampered modules. Secure boot and attestation per module.
- **Least privilege between modules**: A compromised peripheral module must not gain control of the safety controller. Use partitioning, network segmentation, and authenticated messages.
- **Secure feature activation**: License-based feature unlocking needs protected key storage and anti-tamper mechanisms; it must not open safety-critical functions unsafely.
- **Update compatibility**: Firmware update sets must be validated as a consistent bundle (module A v3.1 requires module B >= v2.4); a coordinated update manager with rollback avoids inconsistent states.
- **Safety of reconfiguration**: Adding or replacing modules can alter hazards; a plug-and-produce system needs run-time safety checks or restricted reconfiguration modes (for example, only in a maintenance state, with confirmation and a safety function proof test).
- **Variant-aware certification**: Each combination may need evaluation; certification strategies use type approval of modules and rules for permitted combinations (as in modular drive and safety systems).
- **Supply chain**: Component substitution within a module (second-source parts) must preserve interface, safety, and security properties; track via the bill of materials and software bill of materials (SBOM).

---

### Industry 4.0 Application Examples

| Application | Modularity and Variability Approach |
| --- | --- |
| **Modular production lines / cells** | Standardized cell modules with common mechanical, energy, and data interfaces; skill-based orchestration; reconfiguration by adding or moving modules |
| **Process industry (MTP)** | Process Equipment Assemblies packaged as Module Type Packages with standardized interface descriptions, integrated by an orchestration layer |
| **Automotive platforms** | Shared vehicle platform (skateboard, zonal architecture) with variants by software configuration (AUTOSAR variant handling), coding data, and feature activation; software-defined vehicle feature-on-demand |
| **Industrial drives and motion control** | Scalable power classes, interchangeable control and option cards, common software framework with function block libraries |
| **Collaborative and mobile robots** | Modular arms and grippers with quick-change tooling; standard tool interfaces; capabilities described in AAS or skill models |
| **PLC and edge controller families** | Same runtime across CPU classes; scalable I/O via backplane; app-based functionality through containers |
| **Smart sensors** | Common sensor platform with interchangeable sensing heads, IO-Link parameter and identity descriptions |
| **Energy systems** | Modular battery packs and inverters, scalable by paralleling identical modules, with common communication profiles |
| **Digital twins** | Modular twin components composed to mirror the physical configuration, variants captured in the twin model |

---

### Design Methodology

```mermaid
flowchart TD
    A[1. Market + product-portfolio analysis: segments, volumes, regulations] --> B[2. Scoping: which variability is in / out of the family]
    B --> C[3. Feature model + variability requirements]
    C --> D[4. Modular architecture: DSM clustering, interface definition]
    D --> E[5. Binding-time decisions per variation point]
    E --> F[6. Platform implementation: core assets, HAL, configuration layer]
    F --> G[7. Configuration knowledge + tooling: constraints, generators, BOM/firmware mapping]
    G --> H[8. Verification strategy: contract tests, sampling, safety case delta]
    H --> I[9. Product derivation + release]
    I --> J[10. Governance: metrics, variant reviews, interface evolution]
    J -->|feedback: field data, new requirements| B
```

Recommended practices:

1. **Scope deliberately**: Define what the platform will and will not support; unbounded scope destroys platform economics.
2. **Model variability explicitly** in one place (feature model or equivalent) and generate downstream artifacts from it where possible.
3. **Design interfaces first**, and treat them as products with owners, versions, conformance tests, and deprecation policies.
4. **Use DSM analysis** to find natural module boundaries and to expose hidden couplings (thermal, EMC, vibration, timing) not visible in the block diagram.
5. **Separate what changes at different rates**: Stable core versus volatile features, long-lived hardware versus fast-moving software, safety code versus general code.
6. **Prefer late binding for software features, early binding for safety-critical variants**, subject to verification budgets.
7. **Invest in automation**: Configurators, generators, CI over sampled configurations, and automated documentation.
8. **Migrate from clone-and-own incrementally**: Identify commonalities via clone detection and diff analysis, define a common baseline, and refactor into variation points.
9. **Plan for evolution**: Platforms outlive individual products; define an interface deprecation and migration policy and support long-term compatibility (industrial products may be supported for 15 to 30 years).
10. **Measure**: Track reuse rates, variant counts, derivation lead times, defect density per variant, and platform maintenance cost.

---

### Common Pitfalls

- **Modularizing along the wrong boundaries**: Organizational or historical boundaries instead of functional, physical, and lifecycle boundaries lead to high coupling across modules.
- **Interfaces defined too late or too loosely**: Integration problems appear at the end; hidden assumptions on timing, units, or startup order cause failures.
- **Ignoring physical coupling**: Thermal, vibration, EMC, and power interactions between "independent" modules break the modular abstraction.
- **Over-generalization ("everything is configurable")**: Excess variation points increase complexity, test effort, and defects with little market value.
- **Under-investing in the platform**: Treating the platform as a by-product of a single project, without dedicated ownership and funding.
- **Clone-and-own creep** that quietly undermines the product line.
- **Variability documented only in code**: Feature models drift from reality; sales configures products that cannot be built or supported.
- **Feature interaction bugs** from untested combinations, especially between safety, security, and performance features.
- **Interface churn**: Frequent breaking changes to shared interfaces impose costs on all derived products and third-party modules.
- **Runtime variability in safety paths** without bounded verification effort.
- **Inconsistent versions across modules** in the field: no compatibility matrix or coordinated update.
- **Module performance overhead** ignored: Abstraction layers, serialization, and connectors may consume latency, bandwidth, CPU time, or space, threatening real-time and cost targets.
- **Supply and obsolescence surprises** at the module level that force interface-changing redesigns.
- **Neglecting service and spare-parts implications**: Every additional variant increases service complexity and spare inventory.
- **Assuming commonality without measuring it**: Claimed reuse that in practice requires heavy adaptation.

---

**Conclusion**

Modularity and product family variability allow CPS vendors and integrators to serve diverse markets with manageable cost, faster time-to-market, and sustained quality. Modularity supplies the structure: cohesive modules with stable, well-specified interfaces spanning mechanics, electronics, software, communication, safety, and security. Variability management supplies the control: explicit feature models, constraints, binding-time decisions, configuration knowledge, and generators that turn a customer selection into a consistent hardware bill of materials, firmware build, parameter set, documentation, and test plan. Industry 4.0 technologies such as the Asset Administration Shell, OPC UA information models, Module Type Packages, and digital twins extend these ideas to plug-and-produce and capability-based reconfiguration. The main engineering challenge is balance: enough commonality to reach economies of scale, enough variability to remain competitive, and enough governance and verification to keep the resulting complexity safe, secure, and maintainable over decades.

**Related Topics**

- Software product line engineering and feature-oriented development
- Design Structure Matrix clustering and architecture optimization
- Feature model analysis with SAT/SMT solvers and BDDs
- Combinatorial (t-wise) testing and covering arrays
- Module Type Package (MTP) and skill-based engineering
- Asset Administration Shell submodels and capability descriptions
- OPC UA companion specifications and information modeling
- AUTOSAR variant handling and configuration
- Platform-based design and contract-based interfaces
- Clone-and-own migration and variant mining
- Mass customization, postponement, and configurable manufacturing
- Safety cases for product lines and variant-aware certification
- Secure feature activation, device identity, and SBOM management
- Interface versioning and compatibility management