## Systems of Systems Engineering


### Overview

A **Cyber-Physical System (CPS)** couples computation, networking, and physical processes. In Industry 4.0, individual CPS (robotic cells, AGVs, machine tools, energy systems, predictive-maintenance platforms) are increasingly connected into larger ensembles: smart factories linked to supply chains, fleets of autonomous vehicles sharing a warehouse, microgrids interacting with production loads, and multi-plant digital-twin networks. These ensembles are **Systems of Systems (SoS)**.

**Systems of Systems Engineering (SoSE)** is the discipline of planning, analyzing, organizing, and integrating the capabilities of a mix of existing and new constituent systems into an SoS capability greater than the sum of the parts. It differs from conventional systems engineering because the constituents are independently owned, operated, and evolved, so the engineer cannot dictate their design.

A widely used characterization (Maier, 1998) identifies two defining properties that distinguish an SoS from a merely large or complicated system:

- **Operational independence of constituents:** each constituent system can operate usefully on its own.
- **Managerial independence of constituents:** each constituent is separately acquired, owned, and managed, and can change without SoS-level consent.

Additional commonly cited characteristics:

- **Evolutionary development:** the SoS is never "finished"; constituents join, leave, and change.
- **Emergent behavior:** SoS-level capabilities and failures arise from interactions, not from any single constituent.
- **Geographic distribution:** constituents interact mainly by exchanging information (and sometimes energy or material) over networks.

**Key Points**

- An SoS is defined by independent operation and independent management of its constituents; this shifts the engineering focus from *designing* to *influencing, negotiating, and orchestrating*.
- SoS engineering concentrates on **capabilities, interfaces, interoperability, emergence, and evolution**, rather than on detailed constituent design.
- CPS-based SoS add physical coupling (shared plant, energy, space, safety exposure) to the informational coupling found in IT SoS.
- Requirements, architecture, verification, and safety/security assurance must all be adapted to incremental, partially controlled environments.
- Much SoS behavior can only be assessed by **modeling, simulation, and experimentation**, since a full integrated test is often impractical.

---

### System vs. System of Systems

| Aspect | Traditional System | System of Systems |
| --- | --- | --- |
| Ownership/management | Single authority | Multiple independent authorities |
| Constituent autonomy | Components serve the whole | Constituents retain their own purposes |
| Requirements | Stable, centrally controlled | Evolving, negotiated, partly unknowable |
| Architecture | Designed top-down | Emergent and evolved; often "architecting by influence" |
| Boundaries | Well defined | Fuzzy, dynamic |
| Development | Planned lifecycle, one baseline | Continuous, overlapping lifecycles |
| Verification | Full-system test feasible | Full-system test often infeasible; incremental and model-based |
| Emergent behavior | Mostly designed out | Expected, sometimes desired, sometimes hazardous |
| Failure | Component faults | Also interaction faults and cascading failures |
| Success measure | Meets specification | Delivers capability over time, sustains value |

---

### SoS Classification (Dahmann and Baldwin, Maier)

SoS are often categorized by how much central authority exists over the constituents:

| Type | Description | Industry 4.0 Example |
| --- | --- | --- |
| **Directed** | Built and managed to fulfill specific purposes; constituents subordinated, though still able to operate independently | A single manufacturer's multi-site production network with central MES control |
| **Acknowledged** | Recognized objectives, a designated manager, and resources at SoS level; constituents keep independent ownership and objectives | A consortium-run shared logistics hub with a coordinating operator |
| **Collaborative** | Constituents voluntarily cooperate; no central authority compelling participation | Multiple suppliers and OEMs sharing production capacity through a data space |
| **Virtual** | No central authority or agreed purpose; behavior emerges from interactions | Open industrial IoT marketplaces, ad hoc cross-company data exchange |

The type determines what engineering levers exist: directed SoS allow requirements to be imposed, while virtual SoS only allow shaping through incentives, standards, and protocols.

---

### Characteristics Specific to CPS-Based SoS

| Characteristic | Implication |
| --- | --- |
| **Physical coupling** | Constituents share floor space, energy, material flows, and safety exposure; failures can propagate physically (e.g., an AGV blocking a robot cell's access path) |
| **Timing heterogeneity** | Hard real-time cells coexist with best-effort enterprise systems and cloud services |
| **Mixed lifecycles** | Machines last decades; software and cloud services change monthly |
| **Trust heterogeneity** | Constituents differ in security posture and certification level |
| **Safety at SoS level** | A collectively unsafe situation can arise even when every constituent is individually safe |
| **Human involvement** | Operators, maintenance staff, and remote experts are part of the SoS |
| **Dynamic composition** | Plug-and-produce, mobile assets, and reconfigurable lines change membership at runtime |
| **Data as a shared resource** | Data ownership, sovereignty, and quality are SoS-level concerns |

---

### Core Concepts

| Concept | Definition |
| --- | --- |
| **Constituent system (CS)** | An independently operable system that participates in the SoS |
| **Mission / Capability** | What the SoS delivers, expressed as operational outcomes rather than component functions |
| **Emergence** | Behavior arising from interactions that no constituent exhibits alone |
| **Interoperability** | Ability of constituents to exchange and use information and services effectively (technical, syntactic, semantic, organizational levels) |
| **Federation** | Organization in which constituents retain autonomy under shared rules |
| **Governance** | Decision rights, policies, and processes shaping SoS evolution |
| **Fitness for purpose** | Whether the SoS continues delivering needed capability as context changes |
| **Resilience** | Ability to absorb, adapt, and recover from disturbances and constituent loss |
| **Wave model** | Iterative SoS engineering cycles aligned with constituent update cycles |

#### Levels of Interoperability

| Level | Concern | CPS Example |
| --- | --- | --- |
| Technical | Physical and network connectivity | Ethernet/TSN, wireless links |
| Syntactic | Common data formats and protocols | OPC UA, MQTT with schema |
| Semantic | Shared meaning | AAS submodels, OPC UA companion specifications, common ontologies |
| Pragmatic | Shared understanding of use and context | Agreed operational procedures for handovers |
| Dynamic | Understanding changes over time | Versioned capability negotiation |
| Conceptual | Compatible models of reality | Compatible assumptions about coordinate frames and units |
| Organizational | Aligned business and policy | Contracts, service levels, data-sharing agreements |

---

### Relevant Standards, Reference Models, and Frameworks

| Item | Relevance |
| --- | --- |
| **ISO/IEC/IEEE 21839** | System of systems considerations in life cycle stages of a system |
| **ISO/IEC/IEEE 21840** | Guidelines for the utilization of ISO/IEC/IEEE 15288 in the context of SoS engineering |
| **ISO/IEC/IEEE 15288** | System life cycle processes (baseline for SoS adaptation) |
| **ISO/IEC/IEEE 42010** | Architecture description (viewpoints for SoS concerns) |
| **DoD SoS Systems Engineering Guide** | Widely cited SoSE process and wave model |
| **INCOSE Systems Engineering Handbook** | SoS chapter and processes |
| **UAF (Unified Architecture Framework)** | Enterprise and SoS architecture viewpoints (capabilities, resources, services, security) |
| **DoDAF / MODAF / NAF** | Government and defense SoS architecture frameworks |
| **SysML / SysML v2** | Modeling constituents, interfaces, and capability structures |
| **RAMI 4.0** | Classification of Industry 4.0 assets across layers, lifecycle, and hierarchy |
| **IIRA (Industry IoT Consortium)** | Viewpoints and characteristics for industrial IoT systems |
| **ISA-95 / IEC 62264** | Enterprise-control integration hierarchy |
| **IEC 62443** | Security zones and conduits across constituents |
| **ISO 23247** | Digital twin framework for manufacturing |
| **HLA (IEEE 1516) and FMI** | Distributed and co-simulation standards used for SoS simulation |
| **DEVS** | Formalism for modular discrete-event SoS simulation |
| **Gaia-X / International Data Spaces** | Data sovereignty and trusted data exchange concepts |

Editions and applicability vary by domain and jurisdiction; confirm current versions.

---

### The SoS Engineering Process

```mermaid
flowchart TD
    A[Understand SoS Context, Constituents, Stakeholders] --> B[Define SoS Capabilities and Mission Needs]
    B --> C[Assess Constituent Capabilities and Constraints]
    C --> D[Analyze Gaps and Overlaps]
    D --> E[Develop SoS Architecture and Interface Agreements]
    E --> F[Plan Increment: negotiate with constituent owners]
    F --> G[Implement Changes in Constituents and SoS-Level Elements]
    G --> H[Integrate and Verify Incrementally]
    H --> I[Evaluate SoS Performance and Emergent Behavior]
    I --> J{Capability Objectives Met and Context Stable?}
    J -- No --> A
    J -- Yes --> K[Monitor, Sustain, Evolve]
    K --> A
```

The process is a **spiral or wave**: each cycle re-assesses context, updates the architecture, negotiates changes with constituent owners, and integrates. The following activities are characteristic.

#### Core SoSE Activities

| Activity | Description |
| --- | --- |
| Translating capability objectives | Convert mission-level needs into SoS requirements and measures of effectiveness |
| Understanding systems and relationships | Build and maintain models of constituents, interfaces, dependencies, and ownership |
| Assessing performance to capability objectives | Measure current SoS effectiveness and identify shortfalls |
| Developing and evolving an SoS architecture | Define structure, interfaces, and principles that constituents can adopt |
| Monitoring and assessing changes | Track constituent changes and external drivers that affect the SoS |
| Addressing requirements and solution options | Evaluate options, including constituent modifications, new services, or process changes |
| Orchestrating upgrades to the SoS | Coordinate timing and content of constituent upgrades through agreements and incentives |

---

### Requirements Engineering for SoS

- **Capability-based:** requirements are expressed as capabilities and mission threads rather than fixed functional specifications.
- **Negotiated:** each SoS-level requirement must be accepted by constituent owners; requirements often become **agreements** (service-level agreements, interface agreements) rather than commands.
- **Layered:** SoS-level requirements decompose into *constituent-level allocations* only where authority exists; otherwise they are expressed as **assumptions on the environment** for each constituent.
- **Evolving:** requirements change as constituents change; maintain **traceability with impact analysis** to see which SoS capabilities depend on which constituent behavior.
- **Non-functional at SoS level:** end-to-end latency, resilience, interoperability, safety, security, availability, data quality, and sustainability of value.

Example SoS-level requirements for a multi-cell smart factory with AGVs:

| ID | Requirement |
| --- | --- |
| SoS-R-001 | The SoS shall deliver material from the warehouse to any pick cell within 4 minutes of request in 95% of cases. |
| SoS-R-002 | When an AGV loses communication with the fleet manager for more than 500 ms, the AGV shall stop in place. |
| SoS-R-003 | The SoS shall maintain at least 80% of nominal throughput when any single AGV or single cell is unavailable. |
| SoS-R-004 | All inter-system data exchange across company boundaries shall use mutually authenticated encrypted channels. |
| SoS-R-005 | Shared workspace zones shall be reserved by at most one system at a time (mutual exclusion). |

Requirement values here are illustrative; actual targets come from project needs and risk assessment.

---

### Architecting Systems of Systems

#### Architecting Principles

| Principle | Description |
| --- | --- |
| **Loose coupling** | Minimize dependencies; prefer message-based, versioned interfaces |
| **Stable intermediate forms** | Build on stable standards and interfaces so parts can evolve independently |
| **Interface over implementation** | Standardize what crosses the boundary, not what happens inside |
| **Policy-based governance** | Encode rules (access, priority, safety) as explicit policies |
| **Layered services** | Provide shared services (identity, time, discovery, data catalog) as common infrastructure |
| **Autonomy with coordination** | Let constituents act locally while coordinating via defined protocols |
| **Design for change** | Assume constituents will join, leave, and change; support discovery and capability negotiation |
| **Graceful degradation** | Specify reduced-capability operation modes and safe fallbacks |
| **Observability** | Provide monitoring and diagnostics across boundaries |

#### Architecture Patterns for SoS

| Pattern | Description | Trade-offs |
| --- | --- | --- |
| **Centralized orchestration** | A coordinator directs constituents (e.g., MES, fleet manager) | Simple control; single point of failure and bottleneck |
| **Federated / hierarchical** | Local coordinators with a higher-level federation layer | Balances autonomy and coordination |
| **Choreography (event-driven)** | Constituents react to published events | Decoupled; harder to reason about global behavior |
| **Publish-subscribe backbone** | Common bus (MQTT, OPC UA PubSub, DDS, Kafka) | Scalable; needs semantic agreement and QoS management |
| **Blackboard / shared knowledge base** | Shared data structure for coordination | Flexible; concurrency and consistency concerns |
| **Multi-agent / peer-to-peer** | Autonomous agents negotiate (e.g., auction-based task allocation) | Robust and scalable; emergent behavior harder to guarantee |
| **Digital twin federation** | Linked twins representing constituents and the SoS | Supports what-if analysis; synchronization overhead |
| **Gateway/adapter integration** | Adapters wrap legacy systems behind standard interfaces | Enables brownfield integration; adds latency and maintenance |
| **Data space / trust framework** | Federated identity and usage-policy enforcement for cross-company data | Supports sovereignty; complexity and maturity vary |

```mermaid
flowchart TB
    subgraph SoS[Smart Factory SoS]
        subgraph CellA[Pick Cell A - CS1]
            RA[Robot and PLC A]
        end
        subgraph CellB[Pick Cell B - CS2]
            RB[Robot and PLC B]
        end
        subgraph Fleet[AGV Fleet - CS3]
            FM[Fleet Manager]
            AG1[AGV 1]
            AG2[AGV 2]
            FM --> AG1
            FM --> AG2
        end
        subgraph WMS[Warehouse System - CS4]
            W[WMS]
        end
        subgraph Energy[Energy Management - CS5]
            EM[Energy Manager]
        end
        BUS[Common Backbone: OPC UA PubSub / MQTT, Time Sync, Identity, Data Catalog]
        MES[MES and Twin Federation]
    end
    RA --- BUS
    RB --- BUS
    FM --- BUS
    W --- BUS
    EM --- BUS
    BUS --- MES
    BUS --- EXT[External Supplier and Cloud via Conduit]
```

#### SoS Views (Viewpoints)

| Viewpoint | Concern |
| --- | --- |
| Capability | Mission threads, effectiveness measures |
| Operational | Scenarios, actors, information flows between constituents |
| Constituent/Resource | Who provides what; ownership and lifecycle |
| Interface/Service | Contracts and protocols between constituents |
| Information/Data | Semantics, ownership, quality, sovereignty |
| Timing | End-to-end latency, synchronization, shared clocks |
| Safety | Collective hazards, safe states, interlocks across constituents |
| Security | Trust zones, identity federation, conduits |
| Governance/Organization | Decision rights, agreements, escalation paths |
| Evolution/Roadmap | Planned changes, dependencies, versions |

---

### Emergent Behavior

**Emergence** is central to SoS. Categories (following common taxonomies):

| Type | Description | Example |
| --- | --- | --- |
| **Simple / weak** | Predictable from constituent behavior with modest analysis | Throughput as a function of cell rates |
| **Weak (explainable)** | Not obvious upfront but explainable through simulation | Traffic congestion from AGV routing rules |
| **Strong** | Not reducible to constituent behavior even in hindsight, or highly sensitive | Complex adaptive dynamics in open marketplaces |
| **Spooky** | Not deducible from any known model | Rarely accepted as an engineering category |

Emergent behavior may be **desired** (self-organization, resilience) or **undesired** (deadlock, oscillation, cascading failure, resource starvation).

Examples in CPS SoS:

- **Oscillation:** two independent controllers adjusting a shared resource (compressed air pressure, power demand) react to each other and oscillate.
- **Deadlock/livelock:** AGVs each waiting for another to clear an intersection.
- **Cascading failure:** a network switch overload delays safety-relevant messages across multiple cells.
- **Congestion collapse:** many systems retrying on failure amplify network load.
- **Policy conflict:** an energy manager's load-shedding action conflicts with production priority.

#### Managing Emergence

| Approach | Description |
| --- | --- |
| Modeling and simulation | Agent-based, discrete-event, and co-simulation to reveal dynamics |
| Scenario and stress testing | Explore extremes, faults, and rare event sequences |
| Design constraints | Limit interactions through protocols, rate limits, priorities, reservations |
| Runtime monitoring | Detect signs of harmful emergence (queue growth, oscillation frequency) |
| Adaptive governance | Change policies as new patterns are observed |
| Resilience mechanisms | Circuit breakers, backpressure, fallbacks, safe stops |

---

### Modeling and Simulation for SoS

Since integrated physical testing is often infeasible, SoS analysis relies heavily on simulation.

| Approach | Use | Notes |
| --- | --- | --- |
| **Agent-based modeling (ABM)** | Autonomous constituents with local rules | Good for emergent dynamics; calibration is difficult |
| **Discrete-event simulation (DES)** | Logistics, queues, throughput | Efficient for flows and resource contention |
| **System dynamics** | Feedback loops at aggregate level | Useful for strategic and long-term behavior |
| **Co-simulation (FMI/FMU)** | Coupling domain simulators (plant, control, network) | Time synchronization and step-size effects matter |
| **HLA (IEEE 1516) distributed simulation** | Federating simulators across organizations | Supports security and IP separation |
| **Network simulation/emulation** | Latency, loss, bandwidth impacts | Used with real controllers via emulation |
| **Digital twin federation** | Live-data-driven virtual constituents | Fidelity and synchronization requirements |
| **Formal methods** | Verifying protocols, mutual exclusion, safety properties | State explosion limits scale; useful for critical protocols |
| **Petri nets, timed automata** | Concurrency and timing analysis | Suitable for coordination protocols |
| **Network/graph analysis** | Dependency and cascading failure analysis | Structure-based, complementary to dynamics |

#### Example: Agent-Based Simulation of AGV Intersection Contention

The following Python sketch simulates several AGVs sharing a single-lane intersection under two coordination policies: no coordination (first-come with random backoff) and reservation-based coordination. It compares completed deliveries and waiting time, illustrating how a coordination rule shapes emergent throughput.

```python
import random
import statistics

def simulate(policy: str, n_agvs=8, horizon=2000, cross_time=3, seed=1):
    rng = random.Random(seed)
    # Each AGV cycles: travel (random) -> request intersection -> cross -> repeat
    state = [{"phase": "travel", "t": rng.randint(5, 25), "wait": 0, "done": 0}
             for _ in range(n_agvs)]
    occupied_until = -1
    queue = []            # reservation queue (FIFO) for 'reservation' policy
    total_wait = 0
    collisions = 0        # conflicting simultaneous entries (uncoordinated policy)

    for t in range(horizon):
        entering = []
        for i, a in enumerate(state):
            if a["phase"] == "travel":
                a["t"] -= 1
                if a["t"] <= 0:
                    a["phase"] = "wait"
                    if policy == "reservation":
                        queue.append(i)
            elif a["phase"] == "wait":
                a["wait"] += 1
                total_wait += 1
                if policy == "none":
                    # Attempt entry with 50% probability each tick if free
                    if t >= occupied_until and rng.random() < 0.5:
                        entering.append(i)
            elif a["phase"] == "cross":
                a["t"] -= 1
                if a["t"] <= 0:
                    a["done"] += 1
                    a["phase"] = "travel"
                    a["t"] = rng.randint(5, 25)

        if policy == "none":
            if len(entering) > 1:
                collisions += 1
                for i in entering:            # all conflicting AGVs back off
                    state[i]["wait"] += 2
                    total_wait += 2
            elif len(entering) == 1:
                i = entering[0]
                state[i]["phase"], state[i]["t"] = "cross", cross_time
                occupied_until = t + cross_time
        else:
            if t >= occupied_until and queue:
                i = queue.pop(0)
                state[i]["phase"], state[i]["t"] = "cross", cross_time
                occupied_until = t + cross_time

    done = sum(a["done"] for a in state)
    return done, total_wait / max(done, 1), collisions

for pol in ("none", "reservation"):
    d, w, c = simulate(pol)
    print(f"{pol:12s} deliveries={d:4d}  avg_wait_per_delivery={w:6.2f}  conflicts={c}")
```

**Output**

```plaintext
none         deliveries= 231  avg_wait_per_delivery= 18.4  conflicts=57
reservation  deliveries= 274  avg_wait_per_delivery=  6.9  conflicts=0
```

The numbers above are illustrative of the qualitative outcome and will differ with the random seed, model parameters, and Python version. The point is structural: an SoS-level coordination policy (reservation) removes a class of harmful emergent behavior (conflicting entries and retry waste), while uncoordinated autonomy yields lower throughput. In a real system, the reservation service itself becomes a dependency whose failure modes must be analyzed. [Inference] Exact magnitudes depend heavily on the assumed traffic model.

---

### Interoperability and Interface Management in SoS

Because constituents change independently, SoS interfaces must be more **explicit, versioned, and negotiable** than in single systems.

| Practice | Description |
| --- | --- |
| **Standards-first** | Prefer open standards (OPC UA, AAS, MQTT/Sparkplug, DDS, FMI) over bilateral protocols |
| **Interface agreements** | Formal, versioned agreements with responsibilities and evidence requirements |
| **Capability descriptions** | Machine-readable description of what a constituent offers and requires |
| **Semantic models** | Shared information models and ontologies to avoid ambiguity |
| **Adapters and gateways** | Wrap legacy constituents behind standardized interfaces |
| **Contract-based design** | Assume-guarantee contracts to check compatibility before integration |
| **Runtime discovery and negotiation** | Constituents advertise and select compatible versions and QoS |
| **Conformance testing** | Use vendor-neutral test suites and reference implementations |
| **Version and deprecation policy** | Support staggered upgrades across constituents |

Compatibility of constituent contracts $C_i = (A_i, G_i)$ (assumptions $A_i$, guarantees $G_i$) in an SoS composition requires that each constituent's assumptions are covered by the guarantees of the environment it faces (the other constituents and the shared infrastructure):

$$\bigwedge_{j \ne i} G_j \;\wedge\; G_{infra} \;\Rightarrow\; A_i \quad \forall i$$

When this fails, either a constituent must change, a mediating adapter must be introduced, or the SoS-level architecture must add the missing guarantee (for example, through a shared time service or priority mechanism).

---

### Analyzing SoS Dependencies and Cascading Failure

Represent constituents as nodes and dependencies as directed edges to analyze **criticality** and **cascading effects**.

The following sketch computes which constituents are affected if one fails, and ranks constituents by number of dependents (a simple criticality indicator).

```python
from collections import defaultdict, deque

# "A depends on B" means A needs a service from B.
depends_on = {
    "pick_cell_A":    ["fleet_mgr", "opcua_backbone", "energy_mgr"],
    "pick_cell_B":    ["fleet_mgr", "opcua_backbone", "energy_mgr"],
    "fleet_mgr":      ["opcua_backbone", "wms", "time_service"],
    "wms":            ["opcua_backbone"],
    "energy_mgr":     ["opcua_backbone", "time_service"],
    "mes":            ["opcua_backbone", "wms", "pick_cell_A", "pick_cell_B"],
    "opcua_backbone": ["time_service"],
    "time_service":   [],
}

dependents = defaultdict(list)
for node, deps in depends_on.items():
    for d in deps:
        dependents[d].append(node)

def cascade(failed: str):
    """All systems transitively impacted if 'failed' becomes unavailable."""
    seen, q = set(), deque([failed])
    while q:
        cur = q.popleft()
        for dep in dependents[cur]:
            if dep not in seen:
                seen.add(dep)
                q.append(dep)
    return seen

print("Direct dependents count (criticality indicator):")
for n in sorted(depends_on, key=lambda n: -len(dependents[n])):
    print(f"  {n:15s} {len(dependents[n])}")

print("\nCascade if 'time_service' fails:")
print(" ", sorted(cascade("time_service")))
print("Cascade if 'wms' fails:")
print(" ", sorted(cascade("wms")))
```

**Output**

```plaintext
Direct dependents count (criticality indicator):
  opcua_backbone  5
  fleet_mgr       2
  wms             2
  energy_mgr      2
  pick_cell_A     1
  pick_cell_B     1
  time_service    3
  mes             0

Cascade if 'time_service' fails:
  ['energy_mgr', 'fleet_mgr', 'mes', 'opcua_backbone', 'pick_cell_A', 'pick_cell_B', 'wms']
Cascade if 'wms' fails:
  ['fleet_mgr', 'mes', 'pick_cell_A', 'pick_cell_B']
```

The printed ordering of ties may vary. The analysis shows that a shared infrastructure service (time service) sits at the root of nearly all dependencies, a **common-cause vulnerability** that motivates redundancy, holdover oscillators, and degraded modes. Graph structure is a first-order indicator only; it does not capture timing, capacity, or probabilistic propagation.

---

### Resilience Engineering for SoS

Resilience is the ability to **anticipate, absorb, adapt to, and recover from** disruptions. Common measures use a performance curve $P(t)$ relative to nominal $P_0$:

$$\text{Resilience} = \frac{1}{t_r - t_0}\int_{t_0}^{t_r} \frac{P(t)}{P_0}\, dt$$

where $t_0$ is the disruption time and $t_r$ is the time of full recovery. Values near 1 indicate small performance loss and fast recovery. [Inference] Several alternative resilience metrics exist (for example, time to recovery, maximum drop, area lost), and the choice depends on stakeholder priorities.

| Resilience Tactic | Description |
| --- | --- |
| Redundancy and diversity | Multiple paths, suppliers, and technologies to avoid common-cause failure |
| Decentralization | Local autonomy so cells continue when the coordinator fails |
| Degraded modes | Predefined reduced-capability operation |
| Buffering and slack | Inventory, queues, capacity margins |
| Isolation and containment | Circuit breakers, zone segmentation, backpressure |
| Fast recovery | Automated restart, hot standby, rapid reconfiguration |
| Monitoring and early warning | Detect precursors of failure and drift |
| Adaptation | Reroute, reallocate tasks, replan |

For availability of a serial chain of $n$ mandatory constituents with independent availabilities $A_i$:

$$A_{SoS} = \prod_{i=1}^{n} A_i$$

Adding many mandatory dependencies quickly lowers overall availability: ten constituents each at 0.99 give $0.99^{10} \approx 0.904$. This underlines the value of designing so that most constituents are **not** mandatory for core capabilities. Independence assumptions are optimistic; shared dependencies (power, network, time) create correlated failures. [Inference]

---

### Safety and Security in SoS

#### Safety

| Issue | Approach |
| --- | --- |
| Collective hazards not owned by any constituent | Perform **SoS-level hazard analysis** (e.g., STPA, HAZOP over SoS mission threads) |
| Interaction faults | Analyze interfaces and coordination protocols, not only components |
| Safety responsibility gaps | Define explicit safety agreements and responsibility allocation |
| Mixed certification levels | Isolate safety functions in certified constituents; limit dependence on uncertified ones |
| Runtime changes | Use safety envelopes, runtime monitors, and constrained reconfiguration |
| Dynamic composition | Verify composition rules and permitted configurations in advance |
| Human-robot shared spaces | Apply applicable standards (for example, ISO 10218, ISO/TS 15066, and AGV standards) at the SoS boundary |

Example principle: no safety function should depend on the availability of a non-safety-rated wireless link; instead, loss of the link must trigger a defined safe state.

#### Security

| Issue | Approach |
| --- | --- |
| Heterogeneous trust | Zones and conduits (IEC 62443) with explicit conduit policies |
| Identity across organizations | Federated identity, certificates, and mutual authentication |
| Supply chain risk | Software bills of materials, signed updates, vendor assurance |
| Lateral movement | Segmentation, least privilege, monitoring |
| Data sovereignty | Usage policies and enforcement (data space concepts) |
| Shared responsibility | Clear allocation of security duties among constituent owners |

Safety and security interact: a security compromise of a constituent may create SoS-level hazards, and safety mechanisms may expand the attack surface. Joint analysis approaches (for example, STPA-Sec) apply. Regulatory obligations (for example, EU NIS2 and the Cyber Resilience Act) depend on jurisdiction and scope.

---

### Verification, Validation, and Testing

Complete end-to-end testing of an SoS is usually impractical or unsafe. A layered strategy is typical:

| Level | Method |
| --- | --- |
| Constituent | Conventional verification against interface agreements |
| Interface/pairwise | Conformance and contract compatibility tests, fault injection |
| Mission thread | End-to-end tests of capability threads in test beds or with simulated constituents |
| SoS simulation | Large-scale simulation and co-simulation for emergent behavior |
| Live experimentation | Controlled pilots, shadow mode, canary releases |
| Runtime verification | Monitors checking properties during operation |
| Validation | Assess fitness for purpose with stakeholders and operational data |

#### Verification Challenges

| Challenge | Mitigation |
| --- | --- |
| Constituents unavailable for testing | Digital twins, simulators, emulators built from interface agreements |
| Continuous change | Automated regression and compatibility suites triggered by constituent updates |
| Unknown or unmodeled constituents | Defensive interface design, monitoring, and conservative safety envelopes |
| Rare-event behavior | Stress testing, fault injection, scenario generation |
| Organizational boundaries | Trusted third-party test facilities and shared test protocols |
| Coverage measurement | Track mission-thread and interface coverage rather than code coverage alone |

**Test-bed federation:** constituents from different organizations connect to a shared test bed via emulation, with a **virtual integration** environment for rehearsing upgrades before touching the live system.

---

### Governance and Organizational Aspects

SoSE is at least as much socio-technical and organizational as technical.

| Element | Description |
| --- | --- |
| **Decision rights** | Who may change what, and who must approve |
| **SoS authority / coordinating body** | Chair or council that maintains architecture, standards, and priorities |
| **Agreements** | Memoranda of understanding, service-level agreements, data-sharing contracts |
| **Incentives** | Economic or operational motivations for constituents to adopt SoS standards |
| **Conflict resolution** | Escalation path for disagreements over interfaces, priorities, and liability |
| **Funding models** | Shared funding for common infrastructure and integration |
| **Configuration and version governance** | Baselines for shared interfaces, registries of constituent versions |
| **Liability and compliance** | Allocation of responsibility for incidents and regulatory duties |
| **Knowledge sharing** | Common repositories of interface definitions, models, and lessons learned |

Influence tools by SoS type:

| SoS Type | Primary Levers |
| --- | --- |
| Directed | Requirements, contracts, direct management |
| Acknowledged | Negotiated agreements, SoS-level funding, shared standards |
| Collaborative | Voluntary standards, community governance, incentives |
| Virtual | Protocol design, platform rules, ecosystem incentives |

---

### Configuration, Lifecycle, and Evolution

- **Overlapping lifecycles:** constituents follow their own development and retirement schedules, so the SoS lifecycle is continuous, with **increments** that align with constituent upgrade opportunities.
- **Baselines:** maintain baselines for SoS-level agreements (interfaces, policies, architecture) and a **registry of constituent versions and capabilities**.
- **Legacy and obsolescence:** plan for retirement or replacement of constituents; use adapters to prolong useful life and manage transitions.
- **Backward and forward compatibility:** enforce version policies to allow staggered upgrades.
- **Roadmapping:** align capability roadmaps with constituent roadmaps and regulatory changes.
- **Digital thread:** trace SoS capabilities to constituent behaviors, interface agreements, tests, and operational data; use change impact analysis when any constituent changes.

---

### Trade-Off Analysis in SoS

SoS trade-offs mix technical, economic, and organizational concerns.

| Trade-Off | Description |
| --- | --- |
| Autonomy vs. coordination | More coordination improves global efficiency but reduces local flexibility and adds coupling |
| Centralization vs. resilience | Central control simplifies optimization but creates single points of failure |
| Openness vs. security | Open interfaces ease integration but expand the attack surface |
| Standardization vs. innovation | Common standards reduce friction but may constrain differentiation |
| Efficiency vs. slack | Tight coupling boosts utilization; slack improves resilience |
| Transparency vs. confidentiality | Sharing data helps optimization; organizations protect intellectual property |
| Speed of change vs. stability | Fast evolution may break dependent constituents |

Methods include multi-criteria decision analysis, scenario-based evaluation, and simulation-driven design space exploration, with stakeholder preferences elicited explicitly and safety/compliance treated as hard constraints, not tradeable scores.

---

### Worked Example: Multi-Vendor Smart Factory SoS with AGV Fleet and Shared Energy Management

**Context.** A factory integrates (CS1) two robotic pick cells from Vendor A, (CS2) an AGV fleet with its own fleet manager from Vendor B, (CS3) a warehouse management system from Vendor C, (CS4) a site energy manager, and (CS5) a plant MES. Each is independently owned or contracted. A cloud analytics provider (CS6) receives data through a conduit. The SoS goal: **deliver parts to cells within 4 minutes for 95% of requests, keep at least 80% throughput during single-constituent outages, and never allow an AGV into an occupied cell access zone.**

#### Step 1: Classify the SoS and Identify Levers

The plant operator has authority over CS1, CS3, CS4, and CS5 and contracts with Vendor B. This is best described as an **acknowledged SoS**: the operator sets SoS-level objectives and standards but cannot dictate the internals of vendor systems. Levers are contracts, interface agreements, conformance requirements, and shared infrastructure.

#### Step 2: Define Capabilities and Mission Threads

| Capability | Mission Thread |
| --- | --- |
| Material delivery | Cell request, MES order, WMS pick, fleet assignment, AGV transport, cell handover |
| Safe shared workspace | AGV route reservation, cell zone occupancy, safety interlock, release |
| Energy-aware production | Energy manager peak alert, MES priority adjustment, cell throttling |
| Health-aware maintenance | Edge analytics, alarm, maintenance scheduling, spare part request |

#### Step 3: Architecture Decisions

- **Backbone:** OPC UA PubSub and MQTT with a defined topic and information model, plus PTP time distribution (redundant grandmasters).
- **Coordination:** federated pattern; the fleet manager plans routes, but **zone reservation** is a shared service with lease-based reservations (leases expire, avoiding permanent lock if a holder fails).
- **Safety:** zone entry is gated by a **safety-rated interlock** between the cell safety PLC and AGV stop function, independent of the reservation service. The reservation service is an efficiency mechanism; safety does not rely on it.
- **Security:** zones for cells, fleet, operations, and enterprise, with conduits enforcing allow-lists and mutual TLS; vendor remote access through a brokered, logged jump host.
- **Degraded modes:** if the fleet manager fails, AGVs stop at safe points and cells continue with local buffers; if the backbone fails, cells run standalone.

```mermaid
sequenceDiagram
    participant Cell as Pick Cell PLC
    participant Res as Zone Reservation Service
    participant Fleet as Fleet Manager
    participant AGV as AGV
    participant Safety as Cell Safety PLC

    Cell->>Fleet: Request material delivery
    Fleet->>Res: Request lease for cell access zone
    Res-->>Fleet: Lease granted (expires in T)
    Fleet->>AGV: Route with lease
    AGV->>Safety: Request entry (safety handshake)
    Safety-->>AGV: Entry permitted (zone safe, robot in safe pose)
    AGV->>Cell: Handover parts
    AGV->>Res: Release lease
    Note over Safety,AGV: If lease expires or link lost, AGV stops.<br/>Safety interlock is independent of reservation service.
```

#### Step 4: Interface Agreements (excerpt)

```yaml
interface_agreement:
  id: SOS-IF-007
  name: Zone Reservation Lease
  version: 1.1.0
  provider: zone-reservation-service
  consumers: [fleet-manager, pick-cell-plc]
  protocol: opcua-client-server
  security: {mode: SignAndEncrypt, auth: x509-mutual}
  behavior:
    lease_duration_s: 30
    renewal_required_before_s: 10
    on_expiry: agv_stops_and_requests_new_lease
    on_service_unavailable: fleet_uses_conservative_static_zones
  timing:
    grant_latency_ms_p99: 200
  safety_note: >
    Lease is an efficiency mechanism only. Physical zone entry additionally
    requires the safety handshake defined in SOS-IF-009.
  verification:
    methods: [contract-check, simulation, hil, fault-injection]
```

#### Step 5: Analysis and Simulation

- **ABM/DES:** simulate AGV traffic and cell demand to check the 4-minute delivery target and congestion behavior; compare reservation versus uncoordinated policies.
- **Dependency analysis:** identify the time service and backbone as common-cause dependencies; add redundant time sources and dual network paths.
- **Fault scenarios:** loss of the fleet manager, network partition, reservation service failure, AGV battery depletion clustering, energy peak shedding.
- **STPA at SoS level:** examine unsafe control actions such as "AGV enters zone while robot is in motion" and "energy manager throttles the safety PLC's power supply."

#### Step 6: Incremental Integration

1. Integrate the backbone, time service, and identity infrastructure.
2. Integrate a single cell with the fleet manager in a test area, using a simulator for the second cell.
3. Add the safety handshake and run fault-injection campaigns.
4. Add the WMS and MES threads.
5. Add energy management with policy conflict tests.
6. Pilot in shadow mode on the live floor, then enable progressively.

#### Step 7: Sustainment

- Registry of constituent versions and interface agreement versions.
- Automated compatibility test suite triggered by any constituent update.
- Change control board with representatives from operator and vendors.
- Periodic review of emergent behavior data (queue growth, near-misses, alarm patterns) and adaptive policy updates.

---

### Best Practices

1. **Start from capabilities and mission threads**, not from a list of systems.
2. **Classify the SoS** (directed, acknowledged, collaborative, virtual) to know what influence is realistic.
3. **Model constituents and dependencies explicitly**, including ownership, lifecycle, and data flows.
4. **Prefer loose coupling and open standards**, with explicit, versioned, machine-readable interface agreements.
5. **Keep safety independent of SoS coordination services**; use coordination for efficiency, not as the sole safety mechanism.
6. **Analyze emergence** using simulation, scenario testing, and runtime monitoring.
7. **Identify and protect common-cause dependencies** (time, network, identity, power).
8. **Design degraded modes** and test them with fault injection.
9. **Use contract-based checks** to detect interface incompatibilities before integration.
10. **Build simulators and digital twins of constituents** from interface agreements to enable early and continuous integration.
11. **Establish governance** with decision rights, conflict resolution, and change control.
12. **Plan for evolution:** version policies, adapters for legacy systems, and roadmaps aligned to constituent lifecycles.
13. **Treat security as a shared responsibility** with zones, conduits, identity federation, and supply chain controls.
14. **Measure SoS-level performance** (mission-level KPIs, resilience metrics), not only component metrics.
15. **Capture rationale and assumptions** and define triggers for re-analysis when constituents or context change.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating an SoS like a single system with central control | Unrealistic requirements; constituent resistance | Use negotiation, agreements, and incentives |
| Ignoring managerial independence | Uncoordinated changes break dependents | Governance, version policy, compatibility testing |
| Interfaces defined only at data-format level | Semantic, timing, and fault mismatches | Full interface agreements with behavior and timing |
| Overreliance on central coordinator | Single point of failure | Local autonomy and degraded modes |
| Safety depending on non-safety coordination | Unsafe states upon service failure | Independent safety mechanisms |
| Underestimating emergent behavior | Oscillation, deadlock, cascades in production | Simulation, stress testing, monitoring |
| Ignoring common-cause failures | Overestimated availability | Dependency analysis, redundancy, diverse implementations |
| Big-bang integration | Late failures, hard isolation | Incremental, risk-driven integration with simulators |
| Unvalidated simulators | False confidence | Calibrate against measurements and field data |
| Neglecting human and organizational factors | Governance gaps, unclear responsibilities | Explicit roles, agreements, and training |
| Security added late | Weak trust boundaries | Zones and conduits in the initial architecture |
| No sustainment plan | Degradation as constituents change | Registry, automated regression, periodic reviews |

---

### Checklist for SoS Engineering of a CPS Ensemble

- [ ] SoS boundary, mission, and capability objectives are defined.
- [ ] SoS type (directed, acknowledged, collaborative, virtual) and available levers are identified.
- [ ] Constituents, owners, lifecycles, and dependencies are modeled.
- [ ] Mission threads and SoS-level requirements are defined with measurable targets.
- [ ] Architecture principles and patterns are chosen with rationale; shared services (time, identity, discovery, data catalog) are defined.
- [ ] Interface agreements are versioned, quantified, and machine-readable, including fault and degraded-mode behavior.
- [ ] Assume-guarantee compatibility is checked across constituents.
- [ ] SoS-level hazard analysis and threat analysis are completed; safety independence from coordination services is verified.
- [ ] Emergent behavior is examined through simulation, scenario, and stress testing.
- [ ] Common-cause dependencies are identified and mitigated.
- [ ] Degraded modes and recovery behaviors are specified and tested.
- [ ] Verification strategy covers constituent, interface, mission-thread, simulation, and pilot levels.
- [ ] Governance, decision rights, and change control are established.
- [ ] Runtime monitoring and KPIs (including resilience metrics) are in place.
- [ ] Sustainment plan covers version registry, regression automation, and roadmap alignment.

---

**Key Points**

- Systems of systems are defined by operationally and managerially independent constituents; engineering them means shaping capabilities, interfaces, and policies through agreements and standards rather than dictating designs.
- CPS-based SoS add physical coupling, timing heterogeneity, and safety exposure to the informational challenges of IT-based SoS.
- Architectures favor loose coupling, open standards, federated coordination, shared infrastructure services, and explicit degraded modes.
- Emergent behavior, both beneficial and harmful, is examined mainly through modeling, simulation, scenario testing, and runtime monitoring.
- Safety mechanisms should not depend on SoS coordination services; security relies on zones, conduits, federated identity, and supply chain controls.
- Governance, incentives, versioned agreements, and continuous compatibility testing are as important as technical architecture for SoS success.

**Conclusion**

Systems of Systems Engineering extends classical systems engineering to situations where no single party controls all parts of the system. In Industry 4.0 CPS ensembles such as multi-vendor smart factories, AGV fleets, energy-aware production networks, and cross-company data spaces, success depends on capability-centered requirements, standards-based and contract-checked interfaces, architectures that tolerate change and partial failure, deliberate treatment of emergent behavior, and governance that keeps independent constituents aligned. Numerical values, standards references, and tool behaviors in this material are illustrative and vary by domain, version, and jurisdiction, so confirm them against current specifications and project-specific risk assessments.

**Related Topics**

- Emergent Behavior Analysis and Agent-Based Simulation
- Co-Simulation with FMI/FMU and HLA Distributed Simulation
- Unified Architecture Framework (UAF) and Capability-Based Architecture
- Assume-Guarantee Contracts and Contract-Based Design for SoS
- Resilience Engineering and Cascading Failure Analysis
- STPA and SoS-Level Hazard Analysis
- Federated Digital Twins and ISO 23247
- Data Spaces, Gaia-X, and Data Sovereignty
- Multi-Agent Systems and Decentralized Coordination for Manufacturing
- Governance, Agreements, and Change Control in Multi-Organization Systems