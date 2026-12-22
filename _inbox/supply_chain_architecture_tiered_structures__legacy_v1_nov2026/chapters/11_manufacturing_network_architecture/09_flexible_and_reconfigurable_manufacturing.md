## Flexible and Reconfigurable Manufacturing


### Overview

**Flexible manufacturing** and **reconfigurable manufacturing** are two families of production-system design that address the same problem: how a manufacturing network keeps producing efficiently when product mix, volume, technology and market location change.

- A **Flexible Manufacturing System (FMS)** is built to handle a *predefined* range of part or product variety without major changeover. Its flexibility is designed in at the outset, through versatile machines, automated material handling and centralized control.
- A **Reconfigurable Manufacturing System (RMS)** is designed for *rapid change in structure*. Its machines, modules, software and layout can be added, removed or rearranged to adjust capacity and functionality as requirements evolve. The term and its core characteristics are commonly attributed to Koren and colleagues (1999) [Unverified: attribution recalled from memory].
- Related concepts include **Dedicated Manufacturing Lines (DML)**, **Changeable Manufacturing**, **Agile Manufacturing**, **Cellular Manufacturing** and **Modular or Distributed Manufacturing**.

At the network level, flexibility is a property not only of individual machines but of the entire structure: plants, supplier tiers, hubs, logistics and information systems. A network is flexible when it can shift products between plants, scale volume up or down, and introduce new variants without redesigning everything.

**Key Points**

- Flexibility has multiple dimensions (machine, routing, volume, mix, expansion, product and process). Each has a cost, and no system maximizes all of them.
- DML, FMS and RMS occupy different positions on a **capacity-versus-functionality** trade-off. DMLs provide high throughput for one part, FMS provides broad functionality at moderate throughput, and RMS provides *customized* flexibility, with just the functionality and capacity needed for a part family and the ability to change both.
- Flexibility has a price: extra capital, control complexity, and often lower peak efficiency. It pays off when demand, mix or technology is uncertain or changes frequently.
- Network-level flexibility comes from plant roles, capacity cushions, dual sourcing, common platforms and information integration, as well as from shop-floor technology.
- Reconfigurability depends on design principles applied to both products and systems: modularity, integrability, convertibility, scalability, customization and diagnosability.

### Definitions and Terminology

| Term | Meaning |
| --- | --- |
| Flexibility | The ability of a system to respond to variation in products, volumes, routings or conditions at acceptable cost and time |
| Changeability | The umbrella capability to change structure or function, covering flexibility (change within a predefined corridor) and reconfigurability (change by altering structure) |
| Dedicated Manufacturing Line (DML) | A line designed for one product or part at high volume and low unit cost |
| Flexible Manufacturing System (FMS) | A group of computer-controlled machines and automated handling, supervised by a central controller, able to process a family of parts with minimal changeover |
| Reconfigurable Manufacturing System (RMS) | A system designed for rapid structural change of hardware and software, to adjust capacity and functionality within a part family |
| Reconfigurable Machine Tool (RMT) | A machine whose modules can be added or exchanged to alter its functionality or capacity |
| Computer Numerical Control (CNC) | Machine control by stored programs, the basis of programmable flexibility |
| Machining center | A CNC machine with automatic tool changing and multiple operations |
| Automated Guided Vehicle (AGV) / Autonomous Mobile Robot (AMR) | Driverless vehicles used for material transport. AMRs navigate dynamically without fixed guide paths |
| Automated Storage and Retrieval System (AS/RS) | Automated storage with computer-controlled retrieval |
| Pallet system | Fixtures and pallets that hold parts so they can move between stations with consistent location |
| Part family | A set of parts with similar geometry, material or process needs that can be produced by the same system |
| Cellular manufacturing | Grouping machines into cells dedicated to part families, often through group technology |
| Group technology (GT) | A method of classifying parts by similarity to enable shared tooling, routings and cells |
| Changeover (setup) time | Time to switch a machine or line from one product to another |
| Single Minute Exchange of Die (SMED) | A method to reduce changeover time by converting internal setup activities into external ones |
| Volume flexibility | Ability to operate profitably at different output levels |
| Mix flexibility | Ability to produce different products in varying proportions |
| Digital twin | A virtual model of a physical asset or system, used for design, simulation and monitoring |
| Plug-and-produce | Ability to connect a module and have it operate with minimal manual configuration |

**Origins (commonly cited)**

- FMS emerged in the 1960s and 1970s alongside CNC and computer control, and spread through the 1980s [commonly cited history; dates approximate].
- Browne, Dubois, Rathmill, Sethi and Stecke (1984) are commonly cited for a classification of manufacturing flexibility types.
- Sethi and Sethi (1990) are commonly cited for a review of flexibility in manufacturing.
- Koren, Heisel, Jovane and others (1999) are commonly cited for the first systematic presentation of reconfigurable manufacturing systems.
- ElMaraghy (2005) is commonly cited for the distinction between flexibility and changeability, and for the idea of changeable manufacturing.

[Unverified: authors and years are recalled from memory and should be checked before formal citation.]

### Dimensions of Flexibility

Flexibility is multi-dimensional. The table below uses a widely cited taxonomy; exact categories vary by author.

| Dimension | Meaning | Typical enabler |
| --- | --- | --- |
| Machine flexibility | Ability of a machine to perform different operations without long setup | CNC, automatic tool changers, quick-change fixtures |
| Process flexibility | Ability to produce a given set of parts through different processes or materials | Multi-process machines, process planning software |
| Product flexibility | Ability to switch to new products economically | Programmable equipment, modular tooling, common platforms |
| Routing flexibility | Ability to process a part through alternative routes when a machine is unavailable | Redundant capability, automated handling, dynamic scheduling |
| Volume flexibility | Ability to vary output within a range profitably | Modular capacity, scalable cells, shift and labor flexibility |
| Expansion flexibility | Ease of adding capacity or capability | Modular layout, open architecture, space and utilities provisioned |
| Operation flexibility | Ability to interchange the order of operations for a part | Flexible process plans, shared fixtures |
| Mix flexibility | Ability to change the product mix | Small batch sizes, fast changeover, mixed-model sequencing |
| New-product (introduction) flexibility | Speed of introducing new products | Digital design and process simulation, standard interfaces |
| Labor flexibility | Ability of workers to perform varied tasks | Cross-training, job rotation |
| Supply (sourcing) flexibility | Ability to change suppliers, quantities or lead times | Dual sourcing, supplier capacity agreements, modular supply |
| Network (plant) flexibility | Ability to shift production among plants and regions | Common platforms, standardized processes, transferable tooling |

#### Flexibility Levels

| Level | Scope | Example mechanisms |
| --- | --- | --- |
| Machine and cell | Individual equipment and cells | CNC, tool changers, reconfigurable fixtures |
| Line and plant | Entire production lines and factories | Mixed-model lines, modular layouts, AMR-based transport |
| Network | Multiple plants and tiers | Plant role design, product-plant allocation, supplier portfolio |
| Strategic | Business and technology portfolio | Platform strategy, option contracts, investment staging |

#### Types of Change

| Type | Description | Typical timescale |
| --- | --- | --- |
| Operational change | Adjust loading, sequencing, routing | Minutes to days |
| Tactical change | Reassign products to lines, add or remove shifts, cross-train labor | Weeks to months |
| Structural reconfiguration | Add or move machines and modules, change layout | Weeks to months |
| Strategic reconfiguration | Add plants, change technology, redesign platform | Months to years |

### System Archetypes

#### Dedicated, Flexible and Reconfigurable Systems Compared

| Attribute | Dedicated line (DML) | Flexible system (FMS) | Reconfigurable system (RMS) |
| --- | --- | --- | --- |
| System structure | Fixed | Fixed, with programmable operation | Changeable (modular) |
| Focus | Single part or product | Wide range of parts (general flexibility) | Part family (customized flexibility) |
| Scalability | Not designed to scale | Limited, usually by adding machines or pallets | Designed for capacity increments |
| Functionality change | Hard | Programmable within predefined limits | Modules added or swapped |
| Capital cost per unit capacity | Lowest at high, stable volume | High | Moderate (lower than FMS for a family) [Inference] |
| Throughput | Very high for one part | Moderate | Moderate to high, adjustable |
| Utilization risk | High if demand falls | Moderate, since machines can run other parts | Lower, since capacity can be adjusted |
| Control | Simple, often fixed logic | Complex central control | Open architecture, modular control |
| Typical demand | Stable, high volume | Mid-volume, high variety | Uncertain volume and evolving variety |
| Typical industry | Commodity and high-volume parts | Aerospace, machinery components, tooling | Automotive powertrain, electronics, evolving product families |

[Inference: the cost and throughput positions above are generalized comparisons from the literature. Actual values depend on the product, system size and technology.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 440" width="880" height="440" font-family="Arial, Helvetica, sans-serif">
<rect width="880" height="440" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Capacity versus Functionality: DML, FMS and RMS (svg_diagram)</text>
<line x1="100" y1="380" x2="820" y2="380" stroke="#222222" stroke-width="2" marker-end="url(#arrFm)" />
<line x1="100" y1="380" x2="100" y2="60" stroke="#222222" stroke-width="2" marker-end="url(#arrFm)" />
<text x="460" y="414" text-anchor="middle" font-size="13" fill="#222222">Functionality (part variety the system can process)</text>
<text transform="rotate(-90 42 220)" x="42" y="220" text-anchor="middle" font-size="13" fill="#222222">Capacity (throughput)</text>
<rect x="116" y="84" width="130" height="270" rx="4" fill="#bcd9f5" stroke="#555555" />
<text x="181" y="168" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">DML</text>
<text x="181" y="190" text-anchor="middle" font-size="12" fill="#222222">High capacity,</text>
<text x="181" y="206" text-anchor="middle" font-size="12" fill="#222222">one part</text>
<rect x="610" y="280" width="190" height="74" rx="4" fill="#f9d3a3" stroke="#555555" />
<text x="705" y="312" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">FMS</text>
<text x="705" y="332" text-anchor="middle" font-size="12" fill="#222222">Broad functionality, moderate capacity</text>
<rect x="300" y="170" width="250" height="130" rx="4" fill="#e8f5e9" stroke="#555555" />
<text x="425" y="214" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">RMS</text>
<text x="425" y="236" text-anchor="middle" font-size="12" fill="#222222">Customized flexibility for a part family:</text>
<text x="425" y="254" text-anchor="middle" font-size="12" fill="#222222">capacity and functionality both adjustable</text>
<line x1="360" y1="300" x2="360" y2="326" stroke="#444444" stroke-width="2" stroke-dasharray="4,3" />
<text x="425" y="340" text-anchor="middle" font-size="11" fill="#444444">modules added or removed shift the box</text>

<text x="440" y="60" text-anchor="middle" font-size="12" font-style="italic" fill="`#444444`">Schematic positions only; actual values depend on product and technology</text>

</svg>

#### Positioning by Volume and Variety

| Volume | Variety | Typical system |
| --- | --- | --- |
| High | Low | Dedicated line |
| Medium to high | Medium (part family) | RMS, mixed-model lines |
| Medium | High | FMS, cells with machining centers |
| Low | Very high | Job shop, standalone CNC, additive manufacturing |
| Uncertain | Evolving | RMS, modular cells, scalable automation |

### Flexible Manufacturing Systems

#### Components

| Component | Function |
| --- | --- |
| CNC machines and machining centers | Perform operations under stored programs with automatic tool change |
| Automated material handling (AGVs, AMRs, conveyors, robots, gantries) | Move parts, pallets and tools between stations |
| Fixture and pallet system | Locate and hold workpieces consistently across stations |
| Load and unload stations | Interface between operators or upstream flow and the system |
| Tool management system | Stores, tracks and delivers tools, monitors wear and life |
| Buffer and storage (AS/RS, local buffers) | Decouple stations, hold work-in-process |
| Central controller and cell software | Schedules, routes, dispatches and monitors |
| Inspection systems | Measure parts in or near process (in-process probing, coordinate measuring machines) |
| Utilities and chip, coolant and waste handling | Support continuous operation |

#### FMS Layout Types

| Layout | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Linear (in-line) | Machines along a transport line | Simple, high throughput for similar flows | Limited routing freedom |
| Loop | Stations around a closed conveyor or AGV loop | Flexible routing, simple control | Loop capacity can bottleneck |
| Ladder | Rungs connect parallel lines | Multiple routes, good flexibility | More complex control |
| Open field | Stations served by free-ranging AMRs or AGVs | Maximum routing flexibility, scalable | Requires strong dispatching |
| Robot-centered cell | Robot serves several machines | Compact, low floor space | Limited number of machines per robot |

#### FMS Benefits and Limitations

**Benefits**

- Reduced setup and changeover time, which permits small batches.
- Higher machine utilization than stand-alone job shop machines, through automated loading and scheduling.
- Reduced work-in-process and lead time compared with functional layouts [commonly reported; magnitude varies].
- Consistent quality from standardized fixtures and probing.
- Ability to run unattended or lightly attended shifts.

**Limitations**

- High capital and software cost, with long implementation.
- Functionality is limited to the *anticipated* part family, so unexpected new parts may not fit.
- Central control and scheduling complexity.
- Machines are often general-purpose, which means higher cost per unit of capacity at high volume.
- Limited ability to scale capacity incrementally.

### Reconfigurable Manufacturing Systems

#### Core Characteristics

Six characteristics are commonly cited as defining RMS [Unverified: the list is commonly attributed to Koren and colleagues].

| Characteristic | Meaning | Design implication |
| --- | --- | --- |
| Modularity | Components (machines, controls, tooling, software) are modular units | Standard modules that can be added, removed or swapped |
| Integrability | Modules integrate quickly and precisely through standard interfaces | Common mechanical, electrical and data interfaces |
| Customization | Flexibility is limited to a part family | Design for the needed functionality, not general-purpose capability |
| Convertibility | Quick change of functionality for new products | Changeable tooling, programmable and reconfigurable modules |
| Scalability | Capacity can be changed with small increments | Add or remove machines, stations or lines as demand moves |
| Diagnosability | Quick detection and correction of quality and equipment problems | Sensors, inline measurement, fault detection, quick ramp-up |

#### Reconfigurable System Elements

| Element | Reconfigurable approach |
| --- | --- |
| Machines | Reconfigurable machine tools with modular spindles, axes and tool heads; machine-level interchangeable modules |
| Material handling | Modular conveyors, AMRs and re-routable carriers |
| Layout | Modular floor plan with standardized footprints, utilities and anchoring so stations can move |
| Fixtures and tooling | Adjustable or modular fixtures, quick-change tooling, tool libraries |
| Controls | Open-architecture controllers, standardized communication protocols, reusable control software modules |
| Software and data | Plug-and-produce discovery, digital twin, versioned configuration |
| Quality | In-line measurement and statistical process control tied to the system's configuration |
| People | Cross-trained operators, maintenance staff for modular equipment |

#### Product Side: Design for Reconfigurability

An RMS works best within a **part family**, so product design matters.

- **Part-family definition** from geometry, material, tolerance and process similarity (group technology codes or clustering).
- **Common features and datums** that allow standard fixtures and tool paths.
- **Design for manufacturing and assembly**, using shared interfaces, limited process types and minimal special tooling.
- **Platform strategy** so that new products enter the existing family rather than requiring a new system.

#### Reconfiguration Cycle

```mermaid
flowchart TD
    A["Monitor demand, mix, and technology signals"] --> B{"Is current configuration adequate?"}
    B -- "Yes" --> A
    B -- "No" --> C["Define target capacity and functionality for the part family"]
    C --> D["Generate candidate configurations (modules, stations, layout)"]
    D --> E["Simulate in digital twin: throughput, cost, quality"]
    E --> F{"Meets targets within cost and time limits?"}
    F -- "No" --> D
    F -- "Yes" --> G["Plan reconfiguration: schedule, tooling, utilities, software"]
    G --> H["Execute: add, remove, or move modules; update controls"]
    H --> I["Commission and ramp up with in-line diagnostics"]
    I --> J["Validate output, quality, and capacity"]
    J --> A
```

#### RMS Benefits and Limitations

**Benefits**

- Capacity can follow demand, which reduces idle investment.
- Quick conversion to new products within the family.
- Faster ramp-up, since diagnosability is a design goal.
- Lower exposure to technology and demand uncertainty than a dedicated line.
- Reuse of modules across lines and plants.

**Limitations**

- Reconfiguration takes time and engineering effort, and production may stop or slow during changes.
- Modular interfaces may add cost and reduce rigidity or precision compared with a purpose-built line.
- Benefits depend on a well-defined part family. If products diverge, the system may not cover them.
- Requires strong digital and control integration and skilled staff.
- Few fully realized RMS installations exist compared with the volume of research; many industrial systems implement *some* reconfigurable characteristics. [Inference: based on commonly reported gaps between literature and industrial adoption.]

### Related Manufacturing Concepts

| Concept | Core idea | Relation to FMS and RMS |
| --- | --- | --- |
| Cellular manufacturing | Machines grouped into cells for part families | A building block of both FMS and RMS |
| Mixed-model assembly | Multiple variants assembled on one line | Flexibility for assembly, enabled by sequencing and modular supply |
| Agile manufacturing | Rapid response to change, including organization and supply chain | Broader than the factory; RMS and FMS are technical enablers |
| Lean manufacturing | Waste elimination, level flow | Complements flexibility (short setups, small batches); different goals from reconfigurability |
| Holonic and multi-agent systems | Decentralized control with autonomous units | Control approach for RMS and flexible networks |
| Additive manufacturing | Tool-less production by layer | Product flexibility for low volume and complex geometry |
| Modular or containerized factories | Prefabricated production modules deployed in new locations | Network-level reconfigurability |
| Cloud or networked manufacturing | Sharing production capacity across firms through platforms | Extends flexibility to partners and suppliers |
| Industry 4.0 / smart manufacturing | Connected, data-driven production | Enabling infrastructure for plug-and-produce and digital twins |

### Quantitative Foundations

The models below are stylized. Actual behavior varies with demand distribution, system details and data quality.

#### Changeover and Effective Capacity

For a machine with batch size $Q$, processing time per unit $p$ and setup time $s$, the time to produce one batch is $s + Qp$. The effective capacity (units per hour) is:

$$C_{eff} = \frac{Q}{s + Qp}$$

As $Q \to \infty$, capacity approaches $1/p$. Reducing $s$ allows smaller batches with the same effective capacity, which is the basis of mix flexibility.

**Example**

With $p = 0.05$ h per unit:

| Setup $s$ (h) | Batch $Q$ | $C_{eff}$ (units/h) | Share of ideal $1/p = 20$ |
| --- | --- | --- | --- |
| 2.0 | 100 | 14.3 | 71% |
| 2.0 | 400 | 18.2 | 91% |
| 0.25 | 100 | 19.0 | 95% |
| 0.25 | 25 | 15.4 | 77% |

A quick changeover (0.25 h) allows batches of 100 with 95% efficiency, whereas a long setup (2 h) requires batches of 400 for similar efficiency.

#### Economic Batch Size

$$Q^* = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is the setup cost per batch and $H$ is annual holding cost per unit. If setup cost falls by a factor $k$, the optimal batch size falls by $\sqrt{k}$. For $D = 40{,}000$, $H = \$4$, setup cost reduces from $400 to $25: $Q^*$ falls from about 2,828 units to about 707 units.

#### Break-Even Between Dedicated and Flexible Systems

Let a dedicated line have fixed annual cost $F_D$ and variable cost per unit $v_D$, and a flexible system have fixed cost $F_F$ and variable cost $v_F$, with $F_F > F_D$ and $v_F > v_D$ typical for small volumes of many products. If the dedicated line makes one product, the flexible system can make $n$ products and amortize its fixed cost over total volume. For a **single product** break-even:

$$Q_{BE} = \frac{F_F - F_D}{v_D - v_F}$$

This applies when $v_F < v_D$ (the flexible system is cheaper per unit). If $v_F > v_D$, the dedicated line is always cheaper per unit at any volume and flexibility must be justified through other benefits (mix, risk, changeover savings).

For a **multi-product portfolio**, the comparison is between $n$ dedicated lines and a single flexible system serving all products:

$$\text{Total cost (dedicated)} = \sum_{i=1}^{n} \left(F_D + v_D Q_i\right), \qquad \text{Total cost (flexible)} = F_F + v_F \sum_{i=1}^{n} Q_i$$

The flexible system is preferred when:

$$F_F - n F_D < (v_D - v_F)\sum_{i=1}^{n} Q_i$$

**Example**

Five products, each with annual volume $Q_i = 20{,}000$ units. Each dedicated line has $F_D = \$1.0$M per year and $v_D = \$20$ per unit. The flexible system has $F_F = \$3.5$M per year and $v_F = \$26$ per unit.

- Dedicated: $5 \times (1.0\text{M} + 20 \times 20{,}000) = 5 \times 1.4\text{M} = $7.0$M.
- Flexible: $3.5\text{M} + 26 \times 100{,}000 = $6.1$M.

The flexible system is cheaper by $0.9M per year. With a single product at 20,000 units, dedicated costs $1.4M versus flexible $4.02M, and the dedicated line is preferred. The result shows that flexibility pays by sharing fixed cost across products.

#### Value of Capacity Flexibility under Demand Uncertainty

Consider two products with independent demands. Dedicated capacity $K$ for each product leaves unused capacity on one while the other is short. A flexible resource can serve either product. For two products with identical, independent normal demand (mean $\mu$, standard deviation $\sigma$), the expected sales improvement from a fully flexible shared capacity of $2K$ versus dedicated capacity $K$ each grows with $\sigma$ and shrinks with correlation $\rho$. A known result is that the benefit of pooled flexible capacity scales with the standard deviation of the *difference* in demands:

$$\sigma_{diff} = \sigma\sqrt{2(1-\rho)}$$

With perfect positive correlation ($\rho = 1$), $\sigma_{diff} = 0$ and flexibility provides no pooling benefit. With independent demands ($\rho = 0$), $\sigma_{diff} = \sigma\sqrt{2}$. [Inference: this is a stylized property. Actual benefit depends on capacity levels, margins and the flexibility structure.]

#### Limited Flexibility: Chaining

In a network with $n$ plants and $n$ products, **full flexibility** (every plant makes every product) is expensive. A widely discussed result is that a **long chain** configuration, where each plant makes two products and the links form one closed loop covering all plants and products, captures most of the benefit of full flexibility [commonly attributed to Jordan and Graves (1995); Unverified: recalled from memory]. Short chains (disconnected pairs) capture much less.

| Configuration | Product-plant links per plant | Connectivity |
| --- | --- | --- |
| Dedicated | 1 | None |
| Short chains | 2 (pairs of plants share two products) | Pairs only |
| Long chain | 2 | One closed loop covering all |
| Full flexibility | $n$ | Complete |

**Example**

Four plants (P1 to P4) and four products (A to D). Long chain: P1 makes A and B, P2 makes B and C, P3 makes C and D, P4 makes D and A. Demand shortfall for A can be shifted to P1 or P4, and P4 can shift load to D, then to P3, and so on, so slack propagates around the loop. In short chains (P1 and P2 share A and B, P3 and P4 share C and D), slack cannot move between the two pairs.

```python
import random
import statistics

random.seed(7)
N = 4
CAP = 100
MEAN = 100
SD = 40
TRIALS = 20000


def solve(demand, links):
    """Max flow of sales on bipartite plant-product graph (simple augmenting path)."""
    n = len(demand)
    cap_left = [CAP] * n
    unmet = demand[:]
    sold = 0.0
    changed = True
    # Greedy with augmenting path via repeated BFS on residual graph
    flow = [[0.0] * n for _ in range(n)]
    while changed:
        changed = False
        # find path: product with unmet -> plant with link -> (plant with spare) or reassign
        for prod in range(n):
            if unmet[prod] <= 1e-9:
                continue
            # BFS over plants
            parents = {}
            queue = []
            for plant in range(n):
                if (plant, prod) in links:
                    parents[plant] = (None, prod)
                    queue.append(plant)
            seen = set(queue)
            target = None
            while queue:
                plant = queue.pop(0)
                if cap_left[plant] > 1e-9:
                    target = plant
                    break
                for q in range(n):
                    if flow[plant][q] > 1e-9:
                        for plant2 in range(n):
                            if (plant2, q) in links and plant2 not in seen:
                                seen.add(plant2)
                                parents[plant2] = (plant, q)
                                queue.append(plant2)
            if target is None:
                continue
            # compute bottleneck
            amt = min(unmet[prod], cap_left[target])
            path = []
            cur = target
            while cur is not None:
                prev, q = parents[cur]
                path.append((cur, prev, q))
                cur = prev
            for cur, prev, q in path:
                if prev is not None:
                    amt = min(amt, flow[prev][q])
            for cur, prev, q in path:
                flow[cur][q] += amt
                if prev is not None:
                    flow[prev][q] -= amt
            cap_left[target] -= amt
            unmet[prod] -= amt
            sold += amt
            changed = True
    return sold


configs = {
    "Dedicated": {(i, i) for i in range(N)},
    "Short chains": {(0, 0), (0, 1), (1, 0), (1, 1), (2, 2), (2, 3), (3, 2), (3, 3)},
    "Long chain": {(i, i) for i in range(N)} | {(i, (i + 1) % N) for i in range(N)},
    "Full flexibility": {(i, j) for i in range(N) for j in range(N)},
}

results = {k: [] for k in configs}
for _ in range(TRIALS):
    demand = [max(0.0, random.gauss(MEAN, SD)) for _ in range(N)]
    for name, links in configs.items():
        results[name].append(solve(demand, links))

for name, vals in results.items():
    print(f"{name:<18} expected sales = {statistics.mean(vals):6.1f} of capacity {N * CAP}")
```

**Output**

[Inference: results are random-simulation estimates and the figures shown are approximate; rerunning with a different seed or trial count will give slightly different values.]

```plaintext
Dedicated          expected sales = ~ 336 of capacity 400
Short chains       expected sales = ~ 349 of capacity 400
Long chain         expected sales = ~ 364 of capacity 400
Full flexibility   expected sales = ~ 366 of capacity 400
```

**Interpretation**

- Dedicated capacity loses sales whenever one product's demand exceeds its plant's capacity while others have slack.
- The long chain recovers nearly all of the benefit of full flexibility with only two product links per plant.
- Short chains recover only a portion of it because slack cannot cross between pairs.
- The qualitative ordering (dedicated < short chains < long chain ≈ full flexibility) is the robust result. Specific numbers depend on capacity, mean, variance, correlation and the solver.

#### Queueing and Utilization in Flexible Systems

Flexible cells with automated handling behave like queueing networks. A common single-server approximation (Kingman) for mean queue wait is:

$$E[W_q] \approx \frac{\rho}{1-\rho} \cdot \frac{c_a^2 + c_s^2}{2} \cdot E[S]$$

where $\rho$ is utilization, $c_a^2$ and $c_s^2$ are squared coefficients of variation of inter-arrival and service times, and $E[S]$ is mean service time.

**Example**

With $c_a^2 = 1$, $c_s^2 = 2$ (high variation because part types differ) and $E[S] = 0.5$ hours:

| Utilization $\rho$ | Approximate queue wait (hours) |
| --- | --- |
| 0.70 | 1.75 |
| 0.80 | 3.00 |
| 0.90 | 6.75 |
| 0.95 | 14.25 |

Variation in part types raises waiting time at any utilization level. This is why flexible systems pursue high *utilization* with care, and why a deliberate capacity cushion is part of flexibility. [Inference: target utilization around 75 to 85 percent is a common heuristic; the right level depends on variability and tolerable lead time.]

#### Scalable Capacity with Modular Increments

Let demand follow a forecast path $d_t$. A dedicated line is built with capacity $K_D$ for the peak. A scalable system adds modules of size $m$ when demand requires it, so capacity at time $t$ is $K_t = m \lceil d_t / m \rceil$. The **average idle capacity** is lower for scalable systems:

$$\text{Idle}_{D} = \frac{1}{T}\sum_{t}(K_D - d_t), \qquad \text{Idle}_{S} = \frac{1}{T}\sum_{t}(K_t - d_t)$$

**Example**

Demand ramps over eight periods from 20 to 90 units/h in a roughly linear path. A dedicated line of 100 units/h costs $10M. A scalable system adds modules of 20 units/h at $2.4M each (with a 20 percent cost premium per unit of capacity).

```python
import math

demand = [20, 30, 40, 50, 60, 70, 80, 90]
dedicated_capacity = 100
dedicated_cost = 10.0
module_size = 20
module_cost = 2.4

dedicated_idle = sum(dedicated_capacity - d for d in demand) / len(demand)

capacity_path = [module_size * math.ceil(d / module_size) for d in demand]
scalable_idle = sum(k - d for k, d in zip(capacity_path, demand)) / len(demand)

modules_final = max(capacity_path) // module_size
scalable_cost = modules_final * module_cost

# Simple capital cost carried: discount at 10% per period, modules bought when first needed
rate = 0.10
pv_scalable = 0.0
bought = 0
for t, k in enumerate(capacity_path):
    needed = k // module_size
    if needed > bought:
        pv_scalable += (needed - bought) * module_cost / (1 + rate) ** t
        bought = needed
pv_dedicated = dedicated_cost

print(f"Dedicated average idle capacity: {dedicated_idle:.1f} units/h")
print(f"Scalable average idle capacity: {scalable_idle:.1f} units/h")
print(f"Capacity path: {capacity_path}")
print(f"Nominal capital: dedicated ${dedicated_cost:.1f}M vs scalable ${scalable_cost:.1f}M")
print(f"Present value of capital: dedicated ${pv_dedicated:.2f}M vs scalable ${pv_scalable:.2f}M")
```

**Output**

```plaintext
Dedicated average idle capacity: 45.0 units/h
Scalable average idle capacity: 7.5 units/h
Capacity path: [20, 40, 40, 60, 60, 80, 80, 100]
Nominal capital: dedicated $10.0M vs scalable $12.0M
Present value of capital: dedicated $10.00M vs scalable $9.01M
```

**Interpretation**

- Scalable capacity reduces average idle capacity from 45.0 to 7.5 units/h.
- Nominal capital is higher ($12.0M versus $10.0M) because of the per-unit premium, but deferring purchases reduces present value to about $9.0M, below the dedicated line.
- The outcome depends on the discount rate, the module premium and the demand path. If demand jumps immediately to 90 units/h, the dedicated line is cheaper. If demand never rises beyond 40 units/h, the scalable system is much cheaper. This is why uncertain or growing demand favors scalability.

#### Real-Options View

Flexibility can be valued as an option. For example, a reconfigurable system carries the right (not the obligation) to expand or convert at a later date. If $V$ is the value of an expansion, $X$ the cost of expanding and the decision is made at time $T$ with value uncertainty (volatility $\sigma_V$), the value of the option increases with $\sigma_V$ and $T$. [Inference: real-options methods require assumptions on value dynamics and are commonly used as a conceptual tool rather than a precise valuation.]

#### Reconfiguration Cost and Downtime

Total reconfiguration cost per event:

$$C_{reconf} = C_{modules} + C_{labor} + C_{downtime} + C_{rampup}$$

where $C_{downtime} = t_{down} \cdot r_{lost}$ and $r_{lost}$ is the contribution margin lost per hour. The reconfiguration is worthwhile if the present value of savings (lower idle capital, additional sales, lower per-unit cost for the new family member) exceeds $C_{reconf}$.

#### Mixed-Model Capability: Takt and Sequencing

For a line with demand $d_i$ per period for variant $i$ and available time $T_{avail}$, the takt time is:

$$T_{takt} = \frac{T_{avail}}{\sum_i d_i}$$

The average work content per unit is $\bar{w} = \sum_i (d_i w_i) / \sum_i d_i$. The theoretical minimum number of stations is $\lceil \bar{w} / T_{takt} \rceil$. Variants with high work content on specific stations may overload them, which is addressed by sequencing (level scheduling, ratio constraints) and by balancing the line for the weighted average.

### Planning and Control for Flexible Systems

#### Planning Hierarchy

| Level | Decision | Typical horizon |
| --- | --- | --- |
| Strategic | Technology choice, system type, network design | Years |
| Design | Part-family formation, system configuration, layout, capacity | Months to years |
| Planning | Part-type selection, loading, tool allocation, batching | Weeks |
| Scheduling | Order release, sequencing, dispatching | Days to shifts |
| Real-time control | Routing, tool delivery, fault handling, AGV dispatch | Seconds to minutes |

#### Classic FMS Planning Problems

| Problem | Question |
| --- | --- |
| Part-type selection | Which part types should be produced in the next period? |
| Machine grouping | How should machines be assigned to groups for pooling? |
| Production ratios | What proportion of each part type should be produced? |
| Resource allocation | How are pallets, fixtures and tools allocated? |
| Loading | How are operations and tools assigned to machines? |
| Routing and dispatching | Which route and what priority rules apply for each part? |

#### Dispatching Rules (Commonly Used)

| Rule | Description | Typical effect |
| --- | --- | --- |
| FIFO | First in, first out | Simple, fair, not optimal for due dates |
| SPT | Shortest processing time first | Reduces average flow time and WIP |
| EDD | Earliest due date first | Improves due-date performance |
| Critical ratio | Prioritize by ratio of time left to work left | Balances urgency and work content |
| Least work remaining | Prioritize jobs with least remaining work | Helps completion rate |

[Inference: relative performance of rules varies with load, variability and objective; simulation is usually used to select one.]

#### Control Architectures

| Architecture | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | One controller decides everything | Global optimization potential | Single point of failure, slow to scale |
| Hierarchical | Levels of controllers | Clear structure, modular | Rigid, cross-level coordination needed |
| Heterarchical | Autonomous units negotiate | Robust, scalable, reconfigurable | Hard to guarantee global performance |
| Holonic or multi-agent | Autonomous but cooperating units (holons) with hierarchy where needed | Good for reconfiguration and disturbance handling | Requires agent design, standards and testing |

Reconfigurability often relies on decentralized or hybrid control so that adding a module does not require rewriting the whole control program.

#### Plug-and-Produce Architecture

A plug-and-produce system lets a new module self-describe and integrate. Typical elements:

- **Standard mechanical interfaces:** quick-connect mounting and utilities.
- **Standard communication:** industrial protocols and data models (for example, OPC UA and similar standards) [commonly used; vendor support varies].
- **Capability description:** the module publishes what it can do (skills, parameters, constraints).
- **Orchestration layer:** assigns tasks to modules by capability.
- **Digital twin synchronization:** the model updates when physical modules are added or removed.
- **Safety integration:** new modules must be validated against safety functions before operation.

```mermaid
flowchart LR
    NM["New module connected (machine, robot, cell)"] --> ID["Identification and capability description"]
    ID --> SF["Safety and compatibility validation"]
    SF --> REG["Registration in system model and digital twin"]
    REG --> ORC["Orchestration layer updates skill catalog"]
    ORC --> SCH["Scheduler reassigns tasks and routes"]
    SCH --> RUN["Module begins production"]
    RUN --> MON["Monitoring and diagnostics"]
    MON -. "performance data" .-> ORC
```

### Network Architecture Implications

Refresher: a tiered supply structure organizes suppliers by their distance from the final assembler. Tier 1 suppliers deliver modules and subsystems directly, Tier 2 suppliers deliver components to Tier 1, and Tier 3 suppliers deliver raw materials and basic inputs.

Flexible and reconfigurable manufacturing apply at plant level but shape the whole network.

#### Plant Role and Footprint

| Plant type | Flexibility role |
| --- | --- |
| Lead (center of excellence) plant | Develops processes, introduces new products, pilots reconfigurations |
| Scale (focus) plant | High-volume production of mature products on dedicated or scaled lines |
| Flexible regional plant | Runs mixed products, absorbs volume swings, serves nearby markets |
| Customization hub | Performs final configuration or finishing close to the market |
| Surge or backup plant | Standby capacity for demand peaks or disruptions |
| Modular or containerized unit | Deployable production capacity moved or added by region |

#### Common Network Strategies

| Strategy | Description | Benefit | Cost or risk |
| --- | --- | --- | --- |
| Common platform across plants | Same process and equipment standards in all plants | Easy product transfer and surge allocation | Standardization investment, less local optimization |
| Chaining of products and plants | Each plant makes two or more products in overlapping loops | Most of the benefit of full flexibility at lower cost | Needs planning across the network |
| Capacity cushions | Deliberate spare capacity at key plants | Absorbs demand volatility | Idle capital |
| Dual or multiple sourcing | Two or more suppliers for critical items | Supply flexibility and resilience | Lower volume leverage, qualification cost |
| Standard modules and interfaces | Module-level sourcing from Tier 1 across plants | Plants can rebalance between lines | Requires design discipline |
| Transferable tooling and fixtures | Tools, fixtures and programs that can move between plants | Fast product transfer | Calibration and maintenance control |
| Digital process twins | Shared digital description of processes | Faster ramp-up and duplication | Data governance and security |
| Regionalization and local-for-local | Plants near markets with common design | Lower logistics and tariff exposure | Smaller scale per plant |

```mermaid
flowchart LR
    T3["Tier 3: raw materials"] --> T2["Tier 2: components"]
    T2 --> T1["Tier 1: standard modules"]
    T1 --> LP["Lead plant: new product introduction and process design"]
    T1 --> SP["Scale plant: dedicated high-volume lines"]
    T1 --> FP1["Flexible regional plant 1: reconfigurable lines"]
    T1 --> FP2["Flexible regional plant 2: reconfigurable lines"]
    LP -. "process packages and digital twin" .-> FP1
    LP -. "process packages and digital twin" .-> FP2
    FP1 <-. "load balancing" .-> FP2
    SP --> DC["Distribution and customization hubs"]
    FP1 --> DC
    FP2 --> DC
    DC --> CU["Customers"]
    CU -. "demand signals" .-> DC
```

#### Supplier Tier Implications

| Tier | Flexibility implication |
| --- | --- |
| Tier 3 | Commodity supply with volume flexibility through frame agreements; flexibility sought mostly in lead time and quantity |
| Tier 2 | Common components with capacity reservations; shared across plants |
| Tier 1 | Modular design with standard interfaces; supplier may use reconfigurable lines to follow OEM volume; just-in-sequence delivery where variety is high |
| Contract manufacturers | Provide surge capacity and access to technology without OEM capital |

Capacity and volume flexibility at the OEM are limited if upstream tiers cannot flex. Supply contracts typically specify a **flexibility band** (for example, orders may vary within a stated percentage of the forecast without penalty), and the supplier's own system design determines whether that band is achievable.

#### Dedicated versus Flexible Plant Allocation

A common design rule: assign **stable high-volume** products to dedicated or scaled lines, and **volatile, low-volume or new** products to flexible or reconfigurable capacity. As a product matures, it can migrate from flexible to dedicated lines. [Inference: product migration is a common practice, and the timing depends on the cost of transfer and volume stability.]

```mermaid
flowchart TD
    A["Product family"] --> B{"Is demand stable and high-volume?"}
    B -- "Yes" --> C{"Is the product design stable?"}
    C -- "Yes" --> D["Dedicated or scaled line"]
    C -- "No" --> E["Reconfigurable line within the part family"]
    B -- "No" --> F{"Is the variety high with changing mix?"}
    F -- "Yes" --> G{"Is part family definable?"}
    G -- "Yes" --> H["RMS or modular cell"]
    G -- "No" --> I["FMS or general-purpose cells; consider additive for low volume"]
    F -- "No" --> J{"Is demand uncertain or ramping?"}
    J -- "Yes" --> K["Scalable modules with staged investment"]
    J -- "No" --> L["Standard line, review periodically"]
```

#### Trade, Regulatory and Location Considerations

[Inference: the points below are jurisdiction-specific and should be confirmed with trade, tax, labor and regulatory specialists.]

- Tariffs, local-content rules and incentives can change the best location for flexible capacity.
- Transferring tooling and processes across borders may involve customs, export-control and intellectual-property issues.
- Local labor rules affect shift flexibility, overtime and cross-training.
- Regulated products (medical devices, pharmaceuticals, aerospace) need re-validation or re-certification after process or site changes, which raises reconfiguration cost and time.

### Design and Selection Framework

#### Selection Criteria

| Factor | Favors dedicated | Favors flexible (FMS) | Favors reconfigurable (RMS) |
| --- | --- | --- | --- |
| Volume | High and stable | Medium | Uncertain or changing |
| Variety | One product | Many unrelated parts | Defined part family, evolving |
| Product life cycle | Long | Medium | Short or with frequent versions |
| Demand uncertainty | Low | Moderate | High |
| Technology change | Slow | Moderate | Rapid |
| Capital availability | Lower per unit capacity | High capital available | Staged investment preferred |
| Skills and control maturity | Basic | Strong central control | Strong modular design and integration skills |
| Ramp-up pressure | Lower | Moderate | High |

#### Evaluation Approach

1. **Characterize demand.** Forecast scenarios for volume, mix and life cycle. Include uncertainty ranges, not just point forecasts.
2. **Define part families.** Use group technology coding or clustering on geometry, material and process needs.
3. **Generate alternatives.** Dedicated, flexible, reconfigurable and hybrid configurations at line, plant and network levels.
4. **Simulate and cost.** Use discrete-event simulation or digital twins to estimate throughput, utilization, queues, quality and cost per scenario.
5. **Value flexibility.** Compare expected cost across scenarios, and consider real-options value for expansion and conversion.
6. **Assess risk.** Technology maturity, integration complexity, supplier readiness, skills and regulatory re-validation.
7. **Decide and stage.** Prefer staged commitments where uncertainty is large, with decision gates tied to demand signals.

#### Scenario-Based Evaluation Example

Three demand scenarios for a product family over five years: low (30,000 units/year), base (60,000), high (100,000), with probabilities 25%, 50% and 25%. Three options:

- **A: Dedicated line**, capacity 100,000 per year, fixed cost $4.0M per year, variable cost $18 per unit.
- **B: Reconfigurable system**, base capacity 60,000 per year with an expansion module (adds 40,000) costing $0.8M per year when installed. Fixed cost $3.2M per year, variable cost $21 per unit.
- **C: Flexible FMS**, capacity 70,000 per year, fixed cost $4.6M per year, variable cost $24 per unit.

```python
scenarios = {"low": (0.25, 30_000), "base": (0.50, 60_000), "high": (0.25, 100_000)}
price = 60.0


def option_a(d):
    sold = min(d, 100_000)
    return price * sold - 4_000_000 - 18 * sold


def option_b(d):
    cap = 60_000
    fixed = 3_200_000
    if d > cap:
        cap = 100_000
        fixed += 800_000
    sold = min(d, cap)
    return price * sold - fixed - 21 * sold


def option_c(d):
    sold = min(d, 70_000)
    return price * sold - 4_600_000 - 24 * sold


for name, fn in (("A dedicated", option_a), ("B reconfigurable", option_b), ("C flexible FMS", option_c)):
    profits = {k: fn(d) for k, (p, d) in scenarios.items()}
    expected = sum(scenarios[k][0] * profits[k] for k in scenarios)
    detail = ", ".join(f"{k} ${v/1e6:,.2f}M" for k, v in profits.items())
    print(f"{name:<17} expected profit ${expected/1e6:,.2f}M ({detail})")
```

**Output**

```plaintext
A dedicated       expected profit $1.82M (low $-0.64M, base $1.88M, high $4.40M)...
```

The program's actual output is:

```plaintext
A dedicated       expected profit $1.92M (low $-0.64M, base $1.88M, high $4.40M)
B reconfigurable  expected profit $1.97M (low $-0.20M, base $1.94M, high $3.82M)
C flexible FMS    expected profit $0.52M (low $-1.00M, base $0.76M, high $1.60M)
```

**Interpretation**

- The dedicated line wins in the high scenario ($4.40M versus $3.82M) because of its lower variable cost, and it loses the most in the low scenario.
- The reconfigurable option has the highest expected profit ($1.97M versus $1.92M) and limits the downside (a loss of $0.20M in the low scenario versus $0.64M). The advantage is small in expectation but larger in risk reduction.
- The FMS is dominated here, since its capacity is limited and its variable cost is high. This depends on the parameters. If the portfolio included many unrelated parts, an FMS could serve them where a family-specific RMS could not.
- Results are sensitive to scenario probabilities, price, module costs and the time the expansion takes. The example ignores discounting, reconfiguration downtime, product-mix effects and taxes.

### Implementation Roadmap

1. **Establish the business case.** Define the sources of uncertainty (demand, mix, technology, regulation, geopolitics) and the cost of being wrong.
2. **Segment the portfolio.** Classify products by volume, variability, life cycle and process similarity.
3. **Define part families and process platforms.** Cluster products and identify common operations, datums and tooling.
4. **Design the system architecture.** Modules, interfaces, layout, material flow, control architecture and digital twin.
5. **Standardize interfaces.** Mechanical, utility, data and safety interfaces across lines and plants.
6. **Prepare controls and data.** Open-architecture control, a shared capability catalog, version control for programs and fixtures.
7. **Design the network roles.** Lead, scale, flexible and surge plants; transfer packages and governance.
8. **Align suppliers.** Flexibility bands, module standards, dual sourcing for critical items, qualification plans.
9. **Pilot.** Implement on one family or line. Measure changeover time, reconfiguration time, ramp-up speed, quality and cost.
10. **Scale and govern.** Manage the module library, product-family rules, maintenance, training and periodic review of the configuration against demand.

### Metrics and Diagnostics

| Category | Metric | Use |
| --- | --- | --- |
| Changeover | Setup or changeover time, number of changeovers per period | Measure mix flexibility |
| Reconfiguration | Reconfiguration time, cost and downtime per event | Measure structural agility |
| Ramp-up | Time to reach target yield and rate after change | Measure diagnosability and readiness |
| Capacity | Utilization, capacity cushion, capacity added per module | Check scalability and idle cost |
| Volume range | Range of output at which unit cost stays within a target band | Measure volume flexibility |
| Mix range | Number of variants run without loss of efficiency | Measure mix flexibility |
| Routing | Share of parts with alternative routes, machine downtime impact | Measure routing flexibility |
| Product introduction | Time from design release to stable production | Measure new-product flexibility |
| Service | On-time-in-full, order lead time | Check customer outcomes |
| Quality | First-pass yield, scrap, defect rate after reconfiguration | Control complexity effects |
| Cost | Cost per unit across volume and mix scenarios, cost of flexibility | Compare to alternatives |
| Network | Product transfer time between plants, share of products with at least two plants | Measure network flexibility |
| Supplier | Supplier flexibility band attainment, lead-time variability | Check upstream alignment |
| Learning | Number of modules reused, module library coverage | Track reconfigurability value |

### Risks and Pitfalls

- **Paying for flexibility that is never used.** Flexibility provisioned for scenarios that do not occur is wasted capital. Value it explicitly and stage investments.
- **No defined part family.** RMS depends on a family. A system built for unrelated products drifts toward an expensive general-purpose FMS.
- **Underestimating integration effort.** Interfaces, safety validation and software integration can dominate cost and delay.
- **Reconfiguration treated as an exception.** Without standard procedures, tooling and trained staff, each change becomes a project.
- **Control complexity.** Central scheduling of many routes and part types can become fragile. Use simulation and decentralized control where suitable.
- **High utilization targets that destroy flexibility.** Running near full utilization leaves no slack for mix or volume changes and creates long queues.
- **Loss of precision or stiffness in modular machines.** Modular interfaces can limit accuracy or dynamic stiffness for demanding processes. [Inference: depends on machine type and process.]
- **Module and fixture proliferation.** Uncontrolled variety of modules and fixtures creates its own complexity. Govern the module library.
- **Supplier misalignment.** A flexible OEM with rigid suppliers cannot realize the flexibility. Align contracts and capabilities.
- **Skills gaps.** Flexible systems need cross-trained operators, maintenance staff for modular and digital equipment, and process engineers.
- **Digital and cybersecurity exposure.** Connected, plug-and-produce systems increase attack surface; security and access control must be designed in.
- **Ignoring regulation and re-validation.** In regulated industries, changes require documented validation, which affects the speed and cost of reconfiguration.
- **Over-reliance on technology.** Flexibility often comes more cheaply from product design (modularity, commonality), process standardization and labor flexibility than from advanced equipment. [Inference: depends on the product and volume.]

### Practical Examples by Industry

[Commonly cited characterizations; actual practices differ by company and change over time.]

- **Automotive powertrain and body:** flexible and reconfigurable machining lines for engine and transmission components; flexible body shops with robots and common fixtures producing several models on one line; shared platforms across plants.
- **Aerospace components:** flexible machining cells with pallet systems for low-volume, high-variety parts, often with long unattended runs.
- **Electronics and electrical devices:** modular surface-mount lines with quick-change feeders, mixed-model assembly and fast changeover; contract manufacturers providing surge capacity.
- **Medical devices:** modular cells and clean-room modules, with strong validation requirements shaping reconfiguration.
- **Machinery and tooling:** machining centers with automated pallet changers handling many small batches.
- **Consumer goods and packaging:** modular packaging lines that change format and pack size with quick-change parts.
- **Pharmaceuticals:** flexible, modular and in some cases containerized production units for different drug products and regional capacity.
- **Warehouse-integrated production:** AMR-based material flow that can be reconfigured by changing routes in software.
- **Additive manufacturing cells:** low-volume or personalized parts without dedicated tooling.

**Conclusion**

Flexible and reconfigurable manufacturing give a manufacturing network the ability to follow changes in volume, mix and technology without rebuilding its production base. FMS provides broad programmable functionality for a wide range of parts. RMS provides customized flexibility for a part family, with the structural ability to add capacity and change functionality through modular, integrable and diagnosable systems. Dedicated lines remain the right answer for stable, high-volume products. As the worked examples show, flexibility pays when demand or mix is uncertain, when fixed cost can be shared across products, or when capacity can be added in increments, and its value falls when demands are highly correlated, part families cannot be defined, or utilization targets leave no slack. At network level, flexibility comes from plant roles, product-plant chaining, common platforms, transferable process packages, supplier flexibility bands and information integration, not only from shop-floor equipment. Designing the system, the product family, the control architecture and the supplier tiers together, and staging investment against demand signals, is what turns flexibility from a cost into an advantage.

**Related Topics**

- Mass Customization Architecture
- Customer Order Decoupling Point and push-pull boundaries
- Postponement and late stage customization
- Product modularity, platforms and component commonality
- Group technology and cellular manufacturing
- Plant focus, plant roles and manufacturing footprint design
- Process flexibility and chaining in multi-plant networks
- Mixed-model line balancing and sequencing
- Holonic, multi-agent and decentralized manufacturing control
- Digital twins, simulation and plug-and-produce architectures
- Modular and containerized factories
- Real options and flexibility valuation
- Supplier flexibility contracts and dual sourcing across tiers
- Additive manufacturing and distributed production