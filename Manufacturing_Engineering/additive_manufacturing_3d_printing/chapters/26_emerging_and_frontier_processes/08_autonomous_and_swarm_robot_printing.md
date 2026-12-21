## Autonomous and Swarm Robot Printing


### Overview and Scope

**Autonomous printing** is additive manufacturing (AM) in which the system plans, executes, monitors, and corrects deposition with limited human intervention. **Multi-robot (cooperative) printing** uses a small fleet of printing robots coordinated by a central or hierarchical planner. **Swarm robot printing** uses many comparatively simple robots that coordinate through local interaction, often with decentralized control, so that the group's capability scales with its size and tolerates individual failures. Swarm robotics is usually characterized by decentralization, local sensing and communication, scalability, and robustness.

These approaches matter because a conventional printer is limited by its frame. A mobile or multi-robot system can build structures larger than any single machine and can work in parallel. It can also operate on site (construction, repair, remote or hazardous environments) and keep working when individual units fail.

| Paradigm | Typical fleet size | Coordination | Main advantage | Main limitation |
| --- | --- | --- | --- | --- |
| Single mobile printer | 1 | None | Unbounded build envelope | No parallelism, localization error accumulates |
| Cooperative multi-robot cell | 2–20 | Centralized or hierarchical | Parallel deposition, role specialization (print, scan, supply) | Planner is a single point of failure, interference |
| Swarm | 10s–1000s | Decentralized, local rules, stigmergy | Scalability, redundancy | Hard to guarantee geometry and material quality |

[Inference: most published and commercial demonstrations of "swarm printing" are small laboratory fleets with substantial central coordination, not large decentralized swarms.]

```mermaid
flowchart LR
    R["Robotic additive manufacturing"] --> A["Single mobile printer"]
    R --> B["Cooperative multi-robot printing"]
    R --> C["Swarm printing"]
    A --> A1["Wheeled, tracked, legged base"]
    A --> A2["Robot arm on mobile platform"]
    B --> B1["Zone-based parallel printing"]
    B --> B2["Role-specialized fleet: print, scan, supply"]
    C --> C1["Stigmergic construction"]
    C --> C2["Voxel or lattice assembly robots"]
    C --> C3["Field-driven microrobot swarms"]
```

**Key Points**

- Autonomy (sensing, planning, correction) and multiplicity (several robots) are independent properties. A single robot can be highly autonomous, and a fleet can be fully teleoperated.
- The benefit of adding robots is limited by localization accuracy, shared resources, material logistics, and interface quality between regions printed by different robots.
- Numerical values in this reference are order-of-magnitude values, and real systems vary with hardware, material, and site conditions.

### Reference Systems and Milestones

| System | Type | Process and material | Key idea |
| --- | --- | --- | --- |
| Digital Construction Platform (Keating et al., *Science Robotics*, 2017) | Single mobile platform with large and small arms | Spray foam and other on-site deposition | Large-scale, site-specific fabrication from a mobile base with sensing for adaptation |
| Minibuilders (IAAC, Barcelona) | Small fleet of role-specialized robots | Extrusion of a cementitious or similar material | Separate robots for foundation, climbing and layer building [Unverified: exact roles and materials as reported by the developers] |
| TERMES (Werfel, Petersen, and Nagpal, *Science*, 2014) | Decentralized climbing robots | Brick placement (assembly, not extrusion) | Provably correct collective construction from local rules and a precomputed build path |
| Aerial additive manufacturing (Zhang et al., *Nature*, 2022) | Multiple drones | Polyurethane foam and a cementitious material | Deposition drones guided by measurement drones, with closed-loop correction |
| Relative and voxel assembly robots (Jenett, Gershenfeld, and co-workers; NASA ARMADAS concept) | Robots that traverse and assemble a lattice | Discrete lattice voxels | Geometry set by the voxel lattice rather than by robot positioning |
| BEAR (Gongora et al., *Science Advances*, 2020) | Autonomous experimentation platform | Extrusion printing, then robotic testing | Machine-learning loop that designs, prints, and tests without a human |

### System Architecture

A multi-robot printing system can be divided into design, planning, coordination, execution, and sensing layers. A shared model of the as-built state, often called a digital twin, ties them together.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="920" height="470" role="img" aria-label="Layered architecture of a multi-robot printing system">
<title>Layered Architecture of a Multi-Robot Printing System (svg_diagram)</title>
<rect x="0" y="0" width="920" height="470" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Layered Architecture of a Multi-Robot Printing System (svg_diagram)</text>
<rect x="260" y="50" width="400" height="50" rx="4" fill="#2a7fb8" />
<text x="460" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Design layer</text>
<text x="460" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">CAD or BIM model, material model, quality targets</text>
<rect x="260" y="124" width="400" height="50" rx="4" fill="#2a9d8f" />
<text x="460" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Planning layer</text>
<text x="460" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Decomposition, task allocation, scheduling, path planning</text>
<rect x="200" y="198" width="520" height="56" rx="4" fill="#c27c0e" />
<text x="460" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Coordination layer (fleet orchestrator and shared digital twin)</text>
<text x="460" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Conflict resolution, time sync, fault handling, supply logistics</text>
<rect x="75" y="330" width="230" height="56" rx="4" fill="#8e6bbf" />
<text x="190" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Printer robot A</text>
<text x="190" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">mobile base, end effector, local control</text>
<rect x="345" y="330" width="230" height="56" rx="4" fill="#8e6bbf" />
<text x="460" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Printer robot B</text>
<text x="460" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">mobile base, end effector, local control</text>
<rect x="615" y="330" width="230" height="56" rx="4" fill="#a24f93" />
<text x="730" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Scan or supply robot</text>
<text x="730" y="371" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">metrology or material delivery</text>
<line x1="460" y1="100" x2="460" y2="124" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="174" x2="460" y2="198" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="254" x2="190" y2="330" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="254" x2="460" y2="330" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="254" x2="730" y2="330" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="468" y="300" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">tasks, trajectories</text>
<path d="M75,358 L45,358 L45,226 L198,226" fill="none" stroke="#b22222" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="52" y="300" font-family="Arial, sans-serif" font-size="10" fill="#b22222">state and quality</text>
<text x="52" y="313" font-family="Arial, sans-serif" font-size="10" fill="#b22222">feedback</text>
<rect x="75" y="424" width="770" height="32" rx="4" fill="#5c6b73" />
<text x="460" y="445" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Workspace: structure being built, terrain, obstacles, people</text>
<line x1="190" y1="386" x2="190" y2="424" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="460" y1="386" x2="460" y2="424" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="730" y1="386" x2="730" y2="424" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="468" y="410" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">deposit and sense</text>
</svg>

**Key Points**

- Planning outputs (task lists and trajectories) flow downward, and measured state and quality data flow upward. The feedback path is what makes the system autonomous.
- Specialized roles (printing, scanning, material supply) are common in fleets, because each robot can then be simpler and lighter.

### Robot Platforms and Deposition Hardware

#### Locomotion Options

| Locomotion | Strengths | Limitations |
| --- | --- | --- |
| Wheeled or tracked base | Payload capacity, simple control, flat terrain | Slip, uneven ground, poor absolute accuracy without external referencing |
| Legged | Rough terrain access | Complexity, limited payload, vibration |
| Climbing on the printed structure ("print-and-climb") | Build volume bounded by the structure rather than a frame, short supply path | Printed surface must support the robot, so material must have cured enough |
| Aerial (multirotor) | Reaches elevated or inaccessible positions | Low payload, short endurance, wind sensitivity, limited deposition force |
| Cable-driven or relocatable gantry | Large workspace, good accuracy once set up | Setup time, workspace obstructed by cables or frame |
| Modular, reconfigurable robots | Adaptable morphology | Mechanical complexity and reliability |

#### Deposition and Material Logistics

- **End effectors:** fused filament fabrication (FFF) extruders, pellet extruders, pumped cementitious nozzles, spray-foam heads, and arc or welding torches for wire arc additive manufacturing (WAAM). WAAM melts a metal wire with an electric arc to deposit weld beads.
- **Material supply:** onboard storage (limits mass and endurance), tethered hoses or cables (limits reach and creates entanglement between robots), or dedicated "tender" robots that shuttle material to printer robots.
- **Continuity of extrusion:** for any extrusion process the volumetric flow follows bead cross-section times travel speed:

$$Q = w\,h\,v$$

where $w$ is bead width, $h$ is layer height, and $v$ is travel speed. A mobile robot that changes speed on turns must modulate $Q$ in step, or the bead cross-section changes.

### Localization, Registration, and Metrology

A mobile printer's base position is far less accurate than the deposition it must achieve, so systems use **registration**: measuring the robot's pose relative to the structure or a site frame, then correcting the toolpath. Typical sensing options are:

| Method | Typical accuracy (order of magnitude) | Notes |
| --- | --- | --- |
| Wheel odometry and IMU | Drifts continuously, unbounded without correction | Short-term motion estimate only |
| LiDAR or visual SLAM | Centimetre-level (environment dependent) | Needs distinctive features, can drift |
| Ultra-wideband (UWB) beacons | Centimetre-level | Multipath in cluttered sites |
| RTK-GNSS | Centimetre-level outdoors | Needs sky view, unavailable indoors |
| Visual fiducials (markers) | Millimetre to centimetre | Needs line of sight and good lighting |
| Total station or laser tracker | Sub-millimetre to millimetre over tens of metres | Line of sight, setup, usually one target tracked at a time |
| Motion-capture cameras | Sub-millimetre in small volumes | Laboratory volumes, not field-ready |

#### Error Propagation

Dead-reckoning error after distance $d$ since the last absolute fix is often modelled as a random-walk term plus a bias term:

$$\sigma(d) \approx \sqrt{\sigma_0^2 + \epsilon_r^2\,d + \left(\epsilon_b\,d\right)^2}$$

where $\sigma_0$ is the initial registration error, $\epsilon_r$ is the random-walk coefficient (length per square-root length), and $\epsilon_b$ is the dimensionless bias drift fraction. When two robots print adjacent regions, the mismatch at their shared seam for independent errors is:

$$e_{seam} = \sqrt{\sigma_A^2 + \sigma_B^2}$$

For example, two robots each with $\sigma = 2$ mm give $e_{seam} \approx 2.8$ mm. If the seam tolerance is smaller than this, the design needs better registration, more frequent absolute fixes, or an overlap region where one robot corrects to the other's as-built geometry.

#### As-Built Feedback

- **Height registration:** the scanned surface height $z_{meas}$ replaces the nominal layer height, so the next layer is placed on the real surface.
- **Relative registration:** robots measure their own position relative to nearby printed features, which tolerates global drift.
- **Discrete-lattice registration:** voxel assembly systems use passive alignment features that pull parts into position, so placement error need only be smaller than the capture range and does not accumulate.

### Planning and Coordination

#### Decomposition of the Print

| Strategy | Description | Concern |
| --- | --- | --- |
| Spatial zones | Each robot owns a region | Seams between zones, handoff overlap |
| Layer-wise | Robots alternate or share layers | Interlayer time too short or too long for the material |
| Feature-based | Robot assigned to walls, infill, or details | Uneven workload |
| Path-based | Single toolpath split into equal-time pieces | Segment boundaries become joints |

Zones usually need an **overlap or handshake region** where the second robot starts on geometry the first has already scanned. For temperature-sensitive polymers, neighbouring regions must also be deposited within the interval over which fresh material can still bond, because interface bonding is thermally driven.

#### Task Allocation and Scheduling

With $n$ tasks and $m$ robots, a cost matrix $c_{ij}$ (time or energy for robot $i$ to do task $j$) defines the **assignment problem**:

$$\min \sum_{i,j} c_{ij}\,x_{ij} \quad \text{s.t.} \quad \sum_i x_{ij} = 1\ \forall j,\quad x_{ij}\in\{0,1\}$$

The Hungarian algorithm solves the one-task-per-robot case in $O(n^3)$. When robots take several tasks each and the goal is to minimize the finish time (**makespan**), the problem is NP-hard. The **longest-processing-time (LPT)** heuristic sorts tasks by decreasing duration and gives each to the least-loaded robot. Graham (1969) showed its makespan is at most

$$\left(\frac{4}{3} - \frac{1}{3m}\right) C_{opt}$$

so for $m = 3$ the bound is about 1.222 times the optimum. Real print tasks also have **precedence constraints** (a layer depends on the layer below), which form a directed acyclic graph. The critical path through that graph sets a lower bound on makespan regardless of robot count.

Decentralized alternatives include **auction and contract-net** schemes, where robots bid for tasks. The Consensus-Based Bundle Algorithm (Choi, Brunet, and How, *IEEE Transactions on Robotics*, 2009) is a well-known decentralized auction method with convergence to a conflict-free assignment under its stated assumptions.

#### Multi-Robot Path Planning

- **Multi-agent path finding (MAPF)** finds collision-free paths for all robots at once. Conflict-Based Search (Sharon et al., *Artificial Intelligence*, 2015) is a common optimal method.
- **Reservation tables** book space-time cells so two robots never claim the same area simultaneously.
- **Reactive avoidance** methods such as reciprocal velocity obstacles (ORCA, van den Berg et al.) handle local conflicts without global replanning.
- **Print-specific constraints:** robots must avoid driving over uncured material, must not block each other's access to unfinished regions, and (for tethered robots) must not tangle hoses. These are expressed as time-varying keep-out zones around fresh deposits.

#### Throughput Scaling

Ideal speedup is $N$, but shared resources (a supply station, a narrow access corridor) and coordination overhead reduce it. A phenomenological model, the Universal Scalability Law (Gunther), gives a relative capacity:

$$C(N) = \frac{N}{1 + \alpha\,(N-1) + \beta\,N\,(N-1)}$$

where $\alpha$ represents contention for shared resources and $\beta$ the coordination (coherency) cost. [Inference: applying this model to robot fleets is an analogy, and $\alpha$ and $\beta$ must be fitted from trials.] With $\alpha = 0.05$ and $\beta = 0.002$, $C(8) \approx 5.5$ and $C(16) \approx 7.2$. Capacity peaks near $N^* = \sqrt{(1-\alpha)/\beta} \approx 22$ with $C \approx 7.4$, then declines. This illustrates why adding robots without reducing contention gives diminishing returns.

#### Fleet Reliability

If each robot is available with probability $a$ and the job needs at least $k$ of $N$ working, then

$$P(\ge k) = \sum_{i=k}^{N}\binom{N}{i}\,a^{i}(1-a)^{N-i}$$

For $N = 5$, $a = 0.9$, and $k = 3$, $P(\ge 3) \approx 0.991$, so a modestly redundant fleet is much more likely to finish than a single robot with $a = 0.9$. The calculation assumes independent failures, which common causes such as weather, network loss, or shared material defects can violate.

### Control Architectures

| Architecture | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Centralized | One planner assigns and sequences everything | Global optimality, simple conflict handling | Single point of failure, communication dependence |
| Hierarchical | Central planner sets goals, robots plan locally | Balance of optimality and resilience | Interface design between levels |
| Decentralized (auction, consensus) | Robots negotiate peer to peer | Robust to failures, scalable | Weaker guarantees, communication overhead |
| Stigmergic | Robots coordinate through changes to the structure itself | Minimal communication, scalable | Needs a design whose local rules provably yield the target |

**Stigmergy** means indirect coordination through the shared environment: each robot senses the as-built structure and acts on local rules, so the structure itself carries the information. TERMES showed that a precomputed build path plus local height-sensing rules can guarantee correct construction of a target height map.

```mermaid
flowchart TD
    S["Select coordination approach"] --> Q1{"Reliable communication and site localization?"}
    Q1 -->|"Yes"| Q2{"Fleet larger than about 20?"}
    Q1 -->|"No"| D1["Decentralized or stigmergic, with safe-stop on comms loss"]
    Q2 -->|"No"| C1["Centralized or hierarchical planner"]
    Q2 -->|"Yes"| Q3{"Geometry tolerant to local variation?"}
    Q3 -->|"Yes"| D2["Decentralized allocation with local rules"]
    Q3 -->|"No"| H1["Hierarchical: central goals, local execution, fiducials"]
```

#### Communication and Timing

- Wireless mesh, Wi-Fi, or 5G links carry tasks, state, and telemetry. Design for **loss of link**: each robot needs a safe local behavior (finish bead and stop, or hold position).
- Coordinated starts and handoffs need time synchronization (for example Precision Time Protocol where hardware supports it).
- A shared **digital twin** stores the as-built state and planned state, and robots update it after each task.

```mermaid
flowchart TD
    I["Idle"] --> A["Task assigned"]
    A --> N["Navigate to site"]
    N --> R["Register pose against structure"]
    R --> P["Print segment"]
    P --> V["Verify by scan"]
    V -->|"within tolerance"| U["Update digital twin"]
    V -->|"out of tolerance"| W["Rework or compensate"]
    W --> P
    W -->|"repeated failure"| E["Escalate to human"]
    U --> I
```

### Process-Specific Considerations

#### Cementitious Materials

Mobile printing of cement-based mortars is a major application area. The material is a yield-stress fluid whose yield stress rises with rest time (thixotropic build-up), so layer timing controls both buildability and bonding. A common simplification models the yield stress of a layer of age $t$ as:

$$\tau_y(t) = \tau_0 + A_{thix}\,t$$

Under a von Mises criterion, the uniaxial yield stress is $\sqrt{3}\,\tau_y$. Plastic collapse of the bottom layer is avoided when the weight of the stack above is at most that value. With $k$ layers of height $h$ and layer time $t_l$ (so the bottom layer has age about $k\,t_l$):

$$\rho g h k \le \sqrt{3}\left(\tau_0 + A_{thix}\,k\,t_l\right)$$

which gives

$$k_{max} = \frac{\sqrt{3}\,\tau_0}{\rho g h - \sqrt{3}\,A_{thix}\,t_l}$$

when the denominator is positive. If the denominator is zero or negative, the structure gains strength faster than it gains load, and this collapse mode never limits height. This is a plastic-collapse model only. Elastic buckling of slender walls, geometric deformation, and creep also matter, so treat it as a first screening check. An upper limit on layer time (the open time, beyond which a cold joint forms) is also needed.

The consequence for fleets is that **adding robots shortens layer time**, which can push the process below the time the material needs to gain strength. Fleet planning therefore has to respect a window for layer time, not just minimize it (see Example 2).

Further factors are hose logistics for pumped material, and environmental conditions (temperature, wind, humidity) that shift open time and yield-stress growth.

#### Thermoplastic Extrusion (FFF and Pellet)

Large-format cooperative printing of panels or molds uses several extruders on a shared bed or mobile bases working in zones. Bond quality across a seam depends on the thermal history of the interface. Neighbouring zones should be printed within the time that the interface remains above the glass transition (amorphous polymers) or crystallization window (semicrystalline polymers) [Inference: the usable window depends strongly on material, part size, and ambient conditions]. Warping and shrinkage across zones also need to be compensated consistently.

#### Metal Deposition (WAAM)

Robotic WAAM adds heat input, residual stress, and distortion. Coordinating several robots can in principle balance heat input across a part, but interpass temperature control, torch collision avoidance, and fume handling make coordination harder. [Inference: published multi-robot WAAM systems are mostly research or limited industrial cells.]

#### Voxel and Lattice Assembly

Robots place pre-made discrete elements into a lattice. Because geometry is set by the lattice, placement errors are absorbed by the alignment features, which decouples achievable accuracy from robot accuracy. Material properties are those of the pre-made voxels plus their joints, so quality control moves to voxel production and joint design.

#### In-Space and Remote Construction

Robotic fabrication and assembly concepts for orbit and planetary surfaces favor autonomy because communication delay prevents teleoperation. Radiation, vacuum, thermal cycling, and dust all affect mechanisms and material.

#### Microrobot Swarms

Magnetic, acoustic, or optical fields can steer many microscale agents for assembly and patterning. This is an adjacent research area where "robots" are driven by external fields rather than by onboard control, and scale, forces, and materials differ greatly from site-scale systems.

### Sensing, Quality Assurance, and Closed-Loop Correction

- **Geometry sensing:** laser line scanners, depth cameras, or LiDAR measure bead height and width, comparing as-built to as-planned.
- **Process sensing:** flow and pressure sensors, extruder temperature, material temperature or moisture, and thermal cameras.
- **Correction laws:** a simple height correction on the next layer is

$$z_{k+1} = z_{nom,k+1} - K\,e_k \qquad e_k = h_{meas,k} - h_{nom}$$

with gain $0 < K \le 1$. Flow or speed can be adjusted using $Q = w\,h\,v$ so that bead cross-section stays near the target. Aggressive gains amplify sensor noise, so filtering and limits on correction size are standard.

- **Anomaly detection:** machine-learning classifiers can flag voids, slumping, or missed deposition from images. They require labelled data, and performance depends on lighting and material.
- **Autonomous process development:** self-driving laboratories iterate print, test, and Bayesian parameter updates without a human in the loop (as in BEAR). Applying the same loop to a fleet is a research direction.

#### Illustrative Autonomy Scale

This scale is descriptive, not a standard.

| Level | Description |
| --- | --- |
| A0 | Teleoperated; human drives every motion |
| A1 | Pre-programmed toolpaths, no feedback |
| A2 | Sensor-assisted correction of individual robots |
| A3 | Closed-loop fleet coordination with human supervision |
| A4 | Fleet plans, executes, and recovers; humans handle exceptions only |

### Practical Examples

#### Example 1: Balanced Segment Allocation with LPT

This script assigns print segments to a fleet using the LPT heuristic, with a fixed relocation and registration overhead per segment. It ignores precedence constraints, collision avoidance, and supply logistics, so use it only as a first-pass load balancer.

```python
times = [40, 35, 30, 25, 20, 15, 10, 5]   # print minutes per segment
reloc = 3                                  # relocation + registration per segment, min
n = 3                                      # robots

jobs = sorted((t + reloc for t in times), reverse=True)   # LPT order
loads = [0] * n
assign = [[] for _ in range(n)]
for c in jobs:
    i = min(range(n), key=lambda k: loads[k])
    loads[i] += c
    assign[i].append(c)

serial = sum(jobs)
makespan = max(loads)
for i in range(n):
    print(f"robot {i+1}: {assign[i]} -> {loads[i]} min")
print(f"makespan = {makespan} min; single robot = {serial} min")
print(f"speedup = {serial/makespan:.2f}, efficiency = {serial/makespan/n:.2f}")
print(f"lower bound = {serial/n:.1f} min; LPT guarantee <= {(4/3 - 1/(3*n)):.3f} x optimal")
```

**Output**

```text
robot 1: [43, 18, 13] -> 74 min
robot 2: [38, 23, 8] -> 69 min
robot 3: [33, 28] -> 61 min
makespan = 74 min; single robot = 204 min
speedup = 2.76, efficiency = 0.92
lower bound = 68.0 min; LPT guarantee <= 1.222 x optimal
```

The makespan of 74 minutes is within 9% of the 68-minute lower bound. The relocation overhead matters: the 8 segments carry 24 minutes of overhead in total, so more, smaller segments would reduce efficiency.

#### Example 2: Fleet Size versus Layer Time for Cementitious Printing

This script applies the plastic-collapse screening model above to the question "how many robots can share one layer before the material cannot carry the stack?" The inputs are illustrative values, and the model is a simplified screening check.

```python
import math

rho, g = 2200.0, 9.81      # density kg/m^3, gravity m/s^2
h = 0.010                  # layer height, m
tau0 = 1000.0              # initial yield stress, Pa
A = 0.5                    # structuration rate, Pa/s
L = 120.0                  # total path length per layer, m
v = 0.10                   # travel speed per robot, m/s
t_open = 1800.0            # maximum layer time before cold-joint risk, s
c = math.sqrt(3)

per_layer = rho * g * h
t_star = per_layer / (c * A)
print(f"load per layer = {per_layer:.2f} Pa; critical layer time = {t_star:.2f} s")

for N in (1, 2, 4, 6, 8):
    t_l = L / (N * v)                 # ideal split, no relocation or interference
    gain = c * A * t_l
    if per_layer <= gain:
        kmax = "unbounded"
    else:
        k = math.floor(c * tau0 / (per_layer - gain))
        kmax = f"{k} layers ({k * h:.2f} m)"
    joint = "ok" if t_l <= t_open else "cold-joint risk"
    print(f"N={N}: layer time = {t_l:6.1f} s | cold joint: {joint} | stable height: {kmax}")
```

**Output**

```text
load per layer = 215.82 Pa; critical layer time = 249.21 s
N=1: layer time = 1200.0 s | cold joint: ok | stable height: unbounded
N=2: layer time =  600.0 s | cold joint: ok | stable height: unbounded
N=4: layer time =  300.0 s | cold joint: ok | stable height: unbounded
N=6: layer time =  200.0 s | cold joint: ok | stable height: 40 layers (0.40 m)
N=8: layer time =  150.0 s | cold joint: ok | stable height: 20 layers (0.20 m)
```

Below a layer time of about 249 s the material cannot gain strength as fast as the stack gains weight, so adding robots beyond four makes the print height-limited in this model. The practical response is to slow the robots, add dwell time, or use layer-staggered scheduling rather than purely minimizing makespan. Real layer times also include relocation and interference, so the ideal split shown here is optimistic.

#### Example 3: Commissioning a Two-Robot Cooperative Print Cell

**Procedure**

1. Establish a site frame with fixed reference targets and survey them with a total station or laser tracker.
2. Calibrate each robot's tool center point and verify extrusion calibration (flow rate versus commanded speed) on a test bead.
3. Measure each robot's pose error against the reference after representative moves, and fit $\sigma_0$, $\epsilon_r$, and $\epsilon_b$ for the error model.
4. Print a calibration wall with a deliberate overlap seam, scan it, and measure $e_{seam}$ and seam bond strength.
5. Set the layer-time window from material tests (minimum for buildability, maximum for bonding) and encode it as a planner constraint.
6. Run link-loss, obstacle, and emergency-stop drills, and confirm each robot reaches a safe state.
7. Print a full-scale trial with verification scans after each layer, and record intervention counts and seam deviations.

#### Example 4: Local Rule Sketch for a Stigmergic Builder

This pseudocode shows the structure of a TERMES-style rule set. It is a conceptual outline and not an implementation of any published controller.

```plaintext
shared (read-only): target height map T(x, y); precomputed build order and access path
robot state: position p, carrying (bool), local height map h(.) within sensing radius

loop:
    if not carrying:
        go to supply; pick up unit; carrying = true
    else:
        candidates = cells c adjacent to the access path such that
                     h(c) < T(c) and height step from current cell <= climb_limit
        if candidates is empty:
            yield or wander (let other robots proceed)
        else:
            c = candidate with the lowest build-order index
            place unit at c; h(c) += 1; carrying = false
```

The precomputed build order ensures that placing a unit never blocks access to units that still need placing. This is the property that makes correctness provable in the original work.

### Challenges, Failure Modes, and Troubleshooting

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Seam misalignment between robots | Independent localization errors | Overlap regions, relative registration, scan-then-print handoff |
| Cold joints between regions | Neighbouring deposition too far apart in time | Time-window constraints in the scheduler |
| Collapse or slumping | Layer time too short for the material | Layer-time lower bound, slower paths, accelerators |
| Path deadlock | Robots block each other's access | Reservation tables, MAPF with priorities, yielding rules |
| Hose or cable entanglement | Tethered robots with crossing paths | Planner constraints on tether routing, tender robots |
| Robot drives over fresh material | Missing keep-out zones | Time-varying exclusion zones in the planner |
| Localization loss | Occlusion, multipath, GNSS denial | Redundant sensing, fiducials, fallback to relative registration |
| Communication dropout | Interference, range | Local safe behaviour, store-and-forward, mesh links |
| Inconsistent material between robots | Separate mixing or feed systems | Shared supply, calibration of every unit, batch logging |
| Low fleet utilization | Resource contention at supply station | More supply points, tender robots, buffer storage |
| Drift in sensor-based correction | Gain too high or noise | Filtering, bounded corrections, periodic absolute reset |
| Weather disturbance (field or aerial) | Wind, rain, temperature | Environmental limits in the planner, enclosures, hold states |

#### Current Limitations

- **Accuracy:** mobile bases are much less accurate than gantries, so the achievable tolerance is set by the registration system.
- **Material quality:** interface properties between regions made by different robots or at different times are usually weaker or more variable than bulk properties.
- **Certification and standards:** codes for building structures, pressure parts, and aerospace parts rarely cover robot-fleet-printed structures, so qualification is typically case by case.
- **Scale of evidence:** many demonstrations are laboratory-scale, and field data on long-duration, multi-robot production are limited [Inference: based on the published literature to date].
- **Software complexity:** coordinated systems need verification of planning, communication, and fault handling that single-robot systems do not.

### Validation and Metrics

| Metric | Method | Notes |
| --- | --- | --- |
| Geometric deviation | 3D scan versus design | Report maximum and RMS deviation |
| Seam quality | Scan of seam plus mechanical test of seam specimens | Compare with bulk specimens from the same print |
| Interlayer and interface bond strength | Tensile or shear tests on cut specimens, as appropriate to the material | Control specimen orientation and age |
| Localization error | Reference-instrument comparison | Report as a function of distance since last fix |
| Throughput and utilization | Time logs per robot | Separate print time, travel, waiting, and downtime |
| Autonomy | Interventions per hour or per print | Record cause of each intervention |
| Repeatability across robots | Same task on different units | Detects calibration differences |
| Reliability | Mean time between failures, mean time to recover | Include battery and network failures |

**Key Points**

- Report both global geometry and seam or interface quality, because fleet-specific defects concentrate at interfaces.
- Repeat trials, since site conditions (weather, supply batches) add variability that single runs hide.

### Safety, Standards, and Security

- **Machine safety:** industrial robot safety (for example ISO 10218), functional safety of control systems (ISO 13849), and safety requirements for driverless industrial vehicles (ISO 3691-4) may apply, depending on the platform and region. Collaborative operation guidance (ISO/TS 15066) matters where people work near robots.
- **Site hazards:** moving machines, uncured material, high-pressure hoses, hot surfaces, and welding fume. Define exclusion zones and emergency-stop behaviour for the whole fleet.
- **Aerial platforms:** drone operations are governed by national aviation rules that vary by region.
- **Batteries:** lithium battery charging and storage need specific procedures.
- **Cybersecurity:** a networked fleet can be disrupted or misdirected. Industrial security practice (for example the IEC 62443 family) covers authentication, network segmentation, and update control.
- **Terminology:** ISO/ASTM 52900 defines standard AM terms, which helps keep process descriptions unambiguous.

### Frontier Directions

- **Swarms with provable geometry:** decentralized rule sets with guarantees on shape and structural soundness, not only on task completion.
- **Learning-based coordination:** multi-agent reinforcement learning and learned planners for allocation and path planning [Speculation: safety and verification remain open obstacles for deployment].
- **Heterogeneous fleets:** combining printers, scanners, and assemblers with automated material supply.
- **Print farms and factory fleets:** automated part removal, queue scheduling, and mobile robots tending many printers, which is the same coordination problem in a controlled environment.
- **Self-driving process development:** closed-loop parameter optimization extended to fleets and to large-scale materials.
- **In-situ resource use:** autonomous construction from local materials for remote or extraterrestrial sites.

**Conclusion**

Autonomous and swarm robot printing extends additive manufacturing beyond the limits of a fixed frame by using mobile, cooperating robots with onboard or shared sensing and closed-loop control. The main design questions are how to localize accurately enough to join work from different robots, how to decompose and schedule the print under material timing constraints, and how to coordinate the fleet so that it stays safe and productive despite contention and failures. Throughput gains are real but bounded by shared resources and by the material's own time window, as the layer-time analysis for cementitious printing shows. Current systems are mostly small fleets or laboratory demonstrations, and quality at interfaces, certification, and field reliability are the main barriers to wider use.

**Related Topics**

- Large-scale and construction 3D printing (cementitious and foam)
- Wire arc additive manufacturing and robotic metal deposition
- Multi-robot path planning and task allocation algorithms
- SLAM, metrology, and site registration for mobile manipulators
- In-situ monitoring and closed-loop control for additive manufacturing
- Digital twins for additive manufacturing
- Self-driving laboratories and Bayesian optimization of print parameters
- Rheology and buildability of printable cementitious materials
- Discrete lattice and digital material assembly
- Aerial robotics for construction and repair
- Collective construction and stigmergy in swarm robotics
- Functional safety and cybersecurity of robotic fleets