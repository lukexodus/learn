## Multi-Object and Multi-Part Handling Strategies


### Overview and Scope

Multi-object and multi-part handling covers strategies that let one robot cell move, hold, orient, or assemble more than one item per motion cycle. The end-effector (the tool at the robot flange that contacts the workpiece) and the grasp planner (the software that chooses how and where to contact) must be designed together.

- **Multi-object handling** moves several instances of the same or similar item in one cycle: four bottles, a layer of cartons, eight chocolates, a row of wafers.
- **Multi-part handling** deals with heterogeneous items: kits, assemblies, mixed-SKU totes, or a machine-tending cycle that carries a raw part in and a finished part out.
- **Gang picking (multi-pick)** acquires several items in one approach. **Multi-place** releases several items in one approach.
- **Carry-over buffering** means the tool holds already-acquired items while it acquires more.
- **Hot swap** means a dual-gripper tool unloads one part and loads another in a single machine-door opening.
- **Kitting** means collecting different parts into an ordered set for downstream assembly.

**Key Points**

- The main benefit is fewer long transfer moves per item, which raises throughput without a faster robot.
- The main risk is coupled failure. One bad grasp, one double pick, or one dropped item can spoil the whole cycle unless channels are independently sensed and recoverable.
- Payload mass, center of mass (COM), and inertia change every cycle, so motion limits and grasp margins must be recomputed per cycle.
- Geometry compatibility (pitch, footprint, collision envelope) limits which items can be combined. Grasp planning becomes a combinatorial selection problem on top of single-object grasp quality.

### Throughput Economics

Let $t_{tr}$ be the round-trip transfer time between pick and place zones, $t_p$ the per-pick dwell (approach, engage, verify), $t_d$ the per-place dwell, and $t_{idx}$ the time to index the tool by one channel pitch.

Single-item cycle:

$$T_1=t_{tr}+t_p+t_d$$

Sequential multi-pick with $k$ items (the tool re-indexes between picks and between places):

$$T_k=t_{tr}+k(t_p+t_d)+2(k-1)t_{idx}$$

Simultaneous multi-pick (channels aligned to both pick and place pitch):

$$T_k^{sim}=t_{tr}+t_p+t_d$$

The per-item time saving relative to single picking is:

$$\eta_k=1-\frac{T_k}{kT_1}$$

If each channel succeeds independently with probability $p$, the expected items per cycle is $E[N]=kp$, and the probability that all $k$ succeed is $p^k$.

**Example** (illustrative numbers): $t_{tr}=0.30$ s, $t_p=t_d=0.06$ s, $t_{idx}=0.05$ s, $k=4$, $p=0.97$.

| Mode | Cycle time (s) | Expected items per cycle | Expected items per second |
| --- | --- | --- | --- |
| Single pick | 0.42 | 0.97 | 2.31 |
| Sequential, $k=4$ | 1.08 | 3.88 | 3.59 |
| Simultaneous, $k=4$ | 0.42 | 3.88 | 9.24 |

The probability that all four channels succeed is $0.97^4\approx0.885$. The simultaneous figure ignores the transfer slow-down caused by the heavier payload, and it requires the place pitch to match the tool pitch. Behavior in a real cell varies with payload, acceleration limits, and pneumatic response.

### Taxonomy of Strategies

| Strategy | Mechanism | Strengths | Limitations | Typical use |
| --- | --- | --- | --- | --- |
| Sequential single-pick | One item per cycle | Simple, robust, easy recovery | Lowest throughput | Low-rate, high-variety cells |
| Fixed-pitch multi-channel tool | $k$ channels at constant spacing | Simultaneous pick and place | Requires pitch-matched presentation | Trays, cartons, bottle lanes |
| Variable-pitch multi-channel tool | Pneumatic/servo pitch change | Adapts to different pick and place pitch | More mass, more complexity | Tray-to-pallet repacking, wafers, electronics |
| Zoned vacuum gripper | Foam or cup array with valve zones | Handles varying footprints | Leakage, zone-selection logic | Logistics, cartons, mixed boxes |
| Layer/clamp/fork gripper | Whole pattern acquired at once | Very high pieces per cycle | Needs pre-formed layer | Palletizing, depalletizing |
| Dual-gripper hot swap | Two heads on a rotary or flip axis | Minimizes machine idle time | Two heads' mass | Machine tending, press loading |
| Multi-pocket/magazine tool | Items carried in pockets | Carry-over buffering | Release order (often LIFO) | Small parts, kitting |
| Tool changer/multi-tool | Automatic tool exchange | Specialized tool per part type | Change time per swap | Mixed-part assembly |
| Dual-arm / multi-robot | Parallel or cooperative manipulators | Parallelism, bimanual tasks | Coordination, collision zones | Conveyor lines, assembly |
| Dexterous multi-object in-hand | Multi-finger hand holds several items | Flexible | Research-level reliability | Research, niche handling |
| Singulate-then-pick | Separate items before gripping | Reduces double picks | Extra stage | Bulk feeders, stacked sheets |

### End-Effector Architectures

<br>

(svg_diagram) below illustrates a four-channel fixed-pitch tool that acquired three objects and left one slot idle. Note the COM offset from the tool center point (TCP, the reference point of the tool).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" role="img" aria-label="Four-channel fixed-pitch tool holding three objects">
<title>Fixed-Pitch Four-Channel Tool (svg_diagram)</title>
<rect x="0" y="0" width="640" height="290" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Fixed-Pitch Four-Channel Tool (svg_diagram)</text>
<rect x="110" y="44" width="460" height="34" rx="6" fill="#d0d7de" stroke="#444444" stroke-width="1.5" />
<circle cx="340" cy="54" r="4" fill="#1d4ed8" />
<text x="350" y="57" font-family="sans-serif" font-size="10" fill="#1d4ed8">TCP</text>
<text x="340" y="72" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Tool body, vacuum manifold, per-channel valves</text>
<rect x="157" y="78" width="6" height="40" fill="#666666" />
<polygon points="155,118 165,118 176,134 144,134" fill="#3b82f6" />
<rect x="128" y="134" width="64" height="42" fill="#f4b860" stroke="#8a5a00" />
<text x="160" y="160" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">A</text>
<rect x="277" y="78" width="6" height="40" fill="#666666" />
<polygon points="275,118 285,118 296,134 264,134" fill="#3b82f6" />
<rect x="248" y="134" width="64" height="42" fill="#f4b860" stroke="#8a5a00" />
<text x="280" y="160" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">B</text>
<rect x="397" y="78" width="6" height="40" fill="#666666" />
<polygon points="395,118 405,118 416,134 384,134" fill="#3b82f6" />
<rect x="368" y="134" width="64" height="42" fill="#f4b860" stroke="#8a5a00" />
<text x="400" y="160" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">C</text>
<rect x="517" y="78" width="6" height="40" fill="#666666" />
<polygon points="515,118 525,118 536,134 504,134" fill="#9ca3af" />
<rect x="488" y="134" width="64" height="42" fill="none" stroke="#999999" stroke-dasharray="5,4" />
<text x="520" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#777777">no pick</text>
<text x="160" y="193" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Slot 0</text>
<text x="280" y="193" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Slot 1</text>
<text x="400" y="193" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Slot 2</text>
<text x="520" y="193" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Slot 3</text>
<line x1="110" y1="220" x2="570" y2="220" stroke="#cccccc" />
<circle cx="284" cy="220" r="5" fill="#dc2626" />
<polygon points="340,214 346,220 340,226 334,220" fill="#1d4ed8" />
<text x="292" y="240" text-anchor="end" font-family="sans-serif" font-size="11" fill="#dc2626">payload COM</text>
<text x="332" y="240" text-anchor="start" font-family="sans-serif" font-size="11" fill="#1d4ed8">TCP (tool center)</text>
<line x1="160" y1="262" x2="280" y2="262" stroke="#333333" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="220" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">channel pitch p</text>
</svg>

#### Fixed-Pitch Multi-Channel Tools

- Channels are rigidly mounted at a constant pitch $p$. Suction cups, parallel grippers, or needle heads are all common.
- Pick and place presentation must match $p$ within the per-channel compliance range (often a few millimeters, set by the cup's bellows or a floating mount).
- Each channel normally has independent valving and sensing, so a partial pick remains usable.

#### Variable-Pitch Tools

- Pitch changes by a pneumatic stop set, a servo-driven rail, or a scissor (lazy-tong) linkage. The tool can pick at one pitch and place at another.
- Extra mass and compliance reduce the usable acceleration and add a sag/backlash term to positional error. Verify the repeatability of the pitch mechanism at each setting.

#### Zoned Vacuum Grippers

- A foam or cup array is divided into zones, each with its own valve. The planner opens only the zones that lie fully under the object footprint, so uncovered zones do not leak.
- Flow-limiting or self-closing (check) valves let uncovered cups stay passive and preserve vacuum on covered cups.
- Zone-level pressure or flow sensing serves as a presence sensor and an early leak detector.

#### Multi-Pocket and Magazine Tools

- Items are retained in pockets, sleeves, or fingers so the tool can acquire more items while holding earlier ones.
- Release order constraints follow from geometry. A stacked or tubular magazine is often last-in-first-out (LIFO), so pick order must be the reverse of the place order.

#### Dual-Head (Hot-Swap) Tools

- Two grippers sit on a flip or rotary axis. The robot enters the machine with a raw part in one head, removes the finished part with the other, rotates, and inserts the raw part.
- This reduces machine idle time. For a single-gripper alternative that enters twice, the saving is roughly $\Delta=t_{enter}+t_{exit}+t_{outside}-t_{flip}$, where $t_{outside}$ is the time spent outside the machine to set down the finished part and pick the raw part.

#### Layer, Clamp, and Fork Grippers

- They acquire a formed pattern (a layer of cartons, a row of bags, a bundle of tubes) with clamping plates, fork tines, or a vacuum plate.
- Slip sheets, tier sheets, and layer-forming stations are part of the system. The gripper alone does not define the strategy.

#### Per-Channel Compliance and Sensing

- Independent Z-float (spring or pneumatic stroke) per channel absorbs height variation among items.
- Sensors typically include vacuum pressure/flow, proximity or optical presence, force-torque sensing at the flange, and optional tactile or load cells in the tool.
- Channel-level status should be exposed to the controller as individual signals, not a single "gripper OK" bit.

### Grasp Planning for Multiple Objects

#### Problem Formulation

Given a set of candidate grasps (each a single-object grasp with a score $v_i$, mass $m_i$, and pose), select a subset for one cycle. Let $x_i\in\{0,1\}$ indicate selection, and let $\mathcal{C}$ be the set of conflicting pairs (geometric or kinematic incompatibility):

$$\max_{x}\ \sum_i v_i x_i$$

subject to

$$\sum_i m_i x_i\le M_{max},\qquad x_i+x_j\le1\ \ \forall (i,j)\in\mathcal{C},\qquad x_i\in\{0,1\}$$

Additional constraints typically include tool-channel assignment (each channel used at most once), reachability and joint limits of the robot at the chosen tool pose, and collision-free approach for every held and neighboring object.

#### Combined Payload Properties

For held items with masses $m_i$ and centers $\mathbf{c}_i$, the combined COM is:

$$\mathbf{c}=\frac{\sum_i m_i\mathbf{c}_i}{\sum_i m_i}$$

The combined inertia tensor about that COM follows the parallel-axis theorem, with $\mathbf{d}_i=\mathbf{c}_i-\mathbf{c}$, $\mathbf{E}_3$ the $3\times3$ identity matrix, and each $\mathbf{I}_i$ expressed in a common frame:

$$\mathbf{I}_{tot}=\sum_i\left(\mathbf{I}_i+m_i\left(\|\mathbf{d}_i\|^2\mathbf{E}_3-\mathbf{d}_i\mathbf{d}_i^{T}\right)\right)$$

The translational load transferred to the flange, for tool acceleration $\mathbf{a}$ and gravity vector $\mathbf{g}$, is:

$$\mathbf{f}=\sum_i m_i(\mathbf{g}-\mathbf{a}),\qquad \boldsymbol{\tau}=\sum_i\mathbf{r}_i\times m_i(\mathbf{g}-\mathbf{a})$$

where $\mathbf{r}_i$ is the position of object $i$ relative to the flange. Rotational terms ($\mathbf{I}\dot{\boldsymbol\omega}+\boldsymbol\omega\times\mathbf{I}\boldsymbol\omega$) add to $\boldsymbol\tau$ during fast reorientation.

#### Holding-Force Requirements

For a suction cup with diameter $d$, differential pressure $\Delta P$, and derating efficiency $\eta$ (seal quality, leakage):

$$F_{cup}=\eta\,\Delta P\,\frac{\pi d^2}{4}$$

With safety factor $S$ and acceleration $a$:

- Lifting normal to the cup face: $F_{req}=S\,m\,(g+a)$
- Shear loading (cup face vertical, part hangs on friction with coefficient $\mu$): $F_{req}=\dfrac{S\,m\,(g+a)}{\mu}$

For a friction gripper with $n_c$ contact surfaces and grip force $F_g$ per surface:

$$n_c\,\mu\,F_g\ge S\,m\,(g+a)$$

In a multi-object tool, apply these per object, with each object's own safety factor, and then check the aggregate load at the flange and the tool's mechanical limits.

#### Planning Heuristics

- **Anchor-and-claim search.** Align the tool so one candidate occupies a channel, then claim every other candidate that falls inside a channel tolerance. This is $O(n^2k)$ for $n$ candidates and $k$ channels and works well for fixed-pitch tools.
- **Greedy by score or density.** Sort by grasp quality, add items while constraints hold. It is fast but not optimal.
- **Integer programming.** Solve the subset selection exactly for small to moderate candidate sets, for example with an ILP solver.
- **Rolling horizon on a conveyor.** Plan for the items that will enter the reachable window, commit the first cycle, and replan as new detections arrive.
- **Learned scoring plus combinatorial selection.** Suction or parallel-jaw grasp-quality networks (for example, Dex-Net-style models) score single grasps, and a selection stage combines them. [Inference] Hybrid pipelines of this form are common, while end-to-end learned multi-object grasp planners remain mostly research-stage.

#### Pick Order and Place Order

- Nearest-neighbor or traveling-salesman-style ordering minimizes travel between channel acquisitions in sequential multi-pick.
- For stacked or cluttered items, prefer a clear-top-first order so acquiring one item does not disturb another.
- For magazine tools with LIFO release, choose pick order as the reverse of place order.
- At placement, match the destination geometry (pocket pitch, pallet pattern). If it differs from the pick pitch, a variable-pitch tool or sequential placement is needed.

### Worked Example: Fixed-Pitch Subset Selection

**Example**

The following Python code implements an anchor-and-claim planner for a four-channel, 120 mm pitch suction tool. It also computes the payload COM offset from the TCP and a per-object suction safety factor for a vertical lift.

```python
from dataclasses import dataclass
from math import hypot, pi
from typing import Dict, List, Optional


@dataclass(frozen=True)
class Candidate:
    obj_id: str
    x: float       # mm, world/conveyor frame
    y: float       # mm
    mass: float    # kg
    score: float   # grasp quality in [0, 1]


@dataclass(frozen=True)
class LinearTool:
    n_channels: int = 4
    pitch: float = 120.0         # mm between channel axes
    xy_tol: float = 5.0          # mm, tolerable per-channel misalignment
    max_payload: float = 2.0     # kg, tool/robot payload limit
    cup_diameter: float = 0.030  # m
    vacuum_dp: float = 60_000.0  # Pa, available differential pressure
    efficiency: float = 0.7      # seal/leak derating factor


def plan_multi_pick(cands: List[Candidate], tool: LinearTool):
    """Align the tool so one candidate sits in some slot, then claim every
    other candidate that falls inside a slot tolerance."""
    best = None
    for anchor in cands:
        for slot0 in range(tool.n_channels):
            ox = anchor.x - slot0 * tool.pitch   # slot-0 position
            oy = anchor.y
            assignment: Dict[int, Optional[Candidate]] = {}
            for slot in range(tool.n_channels):
                tx = ox + slot * tool.pitch
                match, best_d = None, tool.xy_tol
                for c in cands:
                    d = hypot(c.x - tx, c.y - oy)
                    if d <= best_d:
                        match, best_d = c, d
                assignment[slot] = match

            # Enforce the payload limit by dropping the lowest-score picks first
            chosen = [c for c in assignment.values() if c is not None]
            while chosen and sum(c.mass for c in chosen) > tool.max_payload:
                worst = min(chosen, key=lambda c: c.score)
                chosen.remove(worst)
                for s, c in assignment.items():
                    if c is worst:
                        assignment[s] = None
            if not chosen:
                continue

            total = sum(c.score for c in chosen)
            if best is None or total > best["score"] + 1e-9:
                best = {"score": total, "origin": (ox, oy), "assignment": assignment}
    return best


def com_offset_from_tcp(plan, tool: LinearTool):
    chosen = [c for c in plan["assignment"].values() if c is not None]
    m = sum(c.mass for c in chosen)
    cx = sum(c.mass * c.x for c in chosen) / m
    cy = sum(c.mass * c.y for c in chosen) / m
    ox, oy = plan["origin"]
    tcp_x = ox + 0.5 * (tool.n_channels - 1) * tool.pitch   # tool centre
    return m, (cx - tcp_x, cy - oy)


def suction_safety_factor(mass: float, tool: LinearTool,
                          accel: float = 5.0, g: float = 9.81) -> float:
    """Vertical-lift check only: cup capacity / (m * (g + a))."""
    area = pi * (tool.cup_diameter / 2) ** 2            # m^2
    capacity = tool.efficiency * tool.vacuum_dp * area  # N per cup
    return capacity / (mass * (g + accel))


if __name__ == "__main__":
    cands = [
        Candidate("A", 100.0, 50.0, 0.40, 0.90),
        Candidate("B", 221.0, 52.0, 0.50, 0.80),
        Candidate("C", 342.0, 49.0, 0.45, 0.85),
        Candidate("D", 470.0, 300.0, 0.40, 0.95),
        Candidate("E", 580.0, 51.0, 0.60, 0.70),
    ]
    tool = LinearTool()
    plan = plan_multi_pick(cands, tool)
    mass, (dx, dy) = com_offset_from_tcp(plan, tool)
    chosen = [c for c in plan["assignment"].values() if c is not None]
    sf_min = min(suction_safety_factor(c.mass, tool) for c in chosen)

    print("Selected objects :", [c.obj_id for c in chosen])
    print("Slot assignment  :", {s: (c.obj_id if c else None)
                                 for s, c in plan["assignment"].items()})
    print(f"Tool origin (mm) : ({plan['origin'][0]:.1f}, {plan['origin'][1]:.1f})")
    print(f"Total mass (kg)  : {mass:.2f}")
    print(f"Plan score       : {plan['score']:.2f}")
    print(f"COM offset from TCP (mm): ({dx:.2f}, {dy:.2f})")
    print(f"Min suction safety factor: {sf_min:.2f}")
```

**Output**

```text
Selected objects : ['A', 'B', 'C']
Slot assignment  : {0: 'A', 1: 'B', 2: 'C', 3: None}
Tool origin (mm) : (100.0, 50.0)
Total mass (kg)  : 1.35
Plan score       : 2.55
COM offset from TCP (mm): (-54.52, 0.41)
Min suction safety factor: 4.01
```

Object D has the highest single score (0.95) but sits far off the pitch line, so it cannot join a multi-pick. Object E lies four pitches from A, which is outside a four-slot tool. The best compatible subset is A, B, and C. The roughly 54.5 mm COM offset from the TCP is why payload identification or per-cycle payload updates matter: the robot's load model must include the offset, or wrist torque and path accuracy suffer. The safety-factor check covers only a vertical lift. A real cell must also check shear, peak acceleration, and worst-case leakage. Behavior will vary with cup type, surface finish, and vacuum supply.

### Sequencing and State Logic

The following flowchart shows how a planner chooses among strategy families depending on presentation and pitch compatibility.

```mermaid
flowchart TD
    A["Objects arrive: how many, how presented?"] --> B{"Pose known and repeatable?"}
    B -- "Yes: tray, layer, fixture" --> C{"Pitch matches tool?"}
    C -- "Yes" --> D["Simultaneous multi-pick with fixed-pitch or zoned tool"]
    C -- "No" --> E["Variable-pitch tool or sequential multi-pick"]
    B -- "No: bulk, conveyor, clutter" --> F{"Vision grasp candidates available?"}
    F -- "Yes" --> G["Candidate clustering and compatible-subset selection"]
    F -- "No" --> H["Singulate first, then single pick"]
    D --> I["Verify per channel: vacuum, weight, vision"]
    E --> I
    G --> I
    H --> I
    I --> J{"All channels OK?"}
    J -- "Yes" --> K["Transfer and place"]
    J -- "Partial" --> L["Place good items, retry or discard flagged items"]
    J -- "No" --> M["Re-pick or recover"]
```

The execution cycle is best modeled as a state machine with explicit partial-success handling:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Plan: candidates received
    Plan --> Approach: subset selected
    Approach --> Engage: aligned within tolerance
    Engage --> Verify: vacuum or grip on
    Verify --> Transfer: all channels OK
    Verify --> Partial: some channels failed
    Partial --> Transfer: release failed channels
    Verify --> Recover: all channels failed
    Recover --> Plan
    Transfer --> Release
    Release --> Idle
```

**Failure modes to handle explicitly**

| Failure | Typical cause | Detection | Response |
| --- | --- | --- | --- |
| Miss | Pose error, no seal | Channel vacuum not reached | Retry channel or skip |
| Double pick | Stacked or nested items | Weight, vision, flow | Return extra item, re-singulate |
| Drop in transit | Acceleration above holding limit, leakage | Vacuum drop, weight change | Stop, log location, recover |
| Skew or shift | Shear load, soft item | Vision check, tactile | Re-grasp or slow motion profile |
| Cross-contamination | Partial items from neighbor channel | Vision, presence | Reject and clean |
| Misplace | Pitch mismatch at place | Post-place vision | Sequential place fallback |

### Verification and Double-Pick Detection

- **Vacuum pressure/flow**: a fully seated cup reaches a deep vacuum quickly, while a leaking or double-sheet situation shows a different flow signature.
- **Weight**: a load cell or force-torque sensor compares measured mass against $k\bar m$ for $k$ items.
- **Vision**: a camera checks the tool (pre-transfer) for unexpected items or occlusions.
- **Ultrasonic or optical double-sheet sensors**: used for flat sheets and films.
- **Motor current or joint torque signature**: a coarse check when no dedicated sensor exists.

**Weight-based count estimation.** With unit mass $\bar m$, unit-to-unit standard deviation $\sigma_m$, and sensor noise $\sigma_s$, the estimated count is $\hat n=\mathrm{round}(m_{meas}/\bar m)$. Assuming independent Gaussian noise, the total standard deviation for $n$ items is $\sigma_n=\sqrt{n\sigma_m^2+\sigma_s^2}$. The approximate misclassification probability (threshold at the midpoint between $n\bar m$ and $(n+1)\bar m$) is:

$$P_{err}\approx2Q\!\left(\frac{\bar m}{2\sigma_n}\right)$$

```python
from math import erfc, sqrt

def estimate_count(m_meas, m_unit, sigma_unit, sigma_sensor):
    n_hat = max(round(m_meas / m_unit), 1)
    sigma = sqrt(n_hat * sigma_unit**2 + sigma_sensor**2)
    p_err = erfc((m_unit / 2) / (sigma * sqrt(2)))   # equals 2*Q(m_unit/(2*sigma))
    return n_hat, p_err
```

For $\bar m=50$ g, $\sigma_m=1.5$ g, $\sigma_s=1$ g, and $n=3$, the error probability is negligible. For $\bar m=10$ g with $\sigma_m=2$ g, the same sensor, and $n=3$, it rises to roughly 16 to 17 percent. Weight-based counting is unsuitable when item mass variation approaches the unit mass. This is a statistical approximation, and real distributions often have heavier tails than Gaussian.

**Per-channel vacuum classification** (thresholds illustrative; tune per cup, part, and supply):

```python
def classify_channel(vac_kpa: float, seated_kpa: float = -45.0, leak_kpa: float = -15.0) -> str:
    if vac_kpa <= seated_kpa:
        return "HELD"
    if vac_kpa >= leak_kpa:
        return "MISS"
    return "LEAK"
```

### Motion and Dynamics With Variable Payloads

- **Update payload parameters per cycle.** Set mass, COM, and inertia in the robot controller before the transfer move. If the controller cannot change them dynamically, use a conservative envelope, which wastes speed.
- **Scale acceleration by payload.** The permissible tool acceleration depends on holding force. Approximately, $a_{max}\le\dfrac{F_{hold}}{S\,m}-g$ for normal-lift suction loading. Lateral limits are lower when the part is held by friction or shear.
- **Check flange and wrist limits.** The offset COM creates a static moment that adds to dynamic loads. Verify the combined load against the robot's rated payload diagram, and against the tool changer's moment rating if one is used.
- **Reduce rotational acceleration** when $\mathbf{I}_{tot}$ is large, which happens with widely spaced items (the $m_i\|\mathbf{d}_i\|^2$ term grows quickly with spacing).
- **Plan with swept-volume awareness.** The tool plus held items is a larger collision body than the tool alone. Include the maximum held-item envelope in collision checking.

### Multi-Part Handling: Kitting, Assemblies, and Mixed Parts

#### Kitting and Part Presentation

- A kit is an ordered set of different parts delivered to an assembly station. The planner decides in what order parts are acquired and how they are oriented in the kit tray.
- Presentation methods include trays with pockets, vibratory or flexible feeders, conveyors with vision, and structured bins. Structured presentation lowers planning complexity at the cost of upstream handling.
- Part identification can use vision classification, barcodes, or RFID, so the cell selects the correct grasp recipe per part.

#### Assembly Sequencing

Assembly order is constrained by a precedence graph, a directed acyclic graph (DAG) where an edge $u\to v$ means part $u$ must be placed before part $v$. A valid sequence is a topological ordering of the DAG. Among valid orderings, choose the one that minimizes tool changes and regrasps. A common cost model is:

$$J=\sum_{j}\left(t^{move}_{j}+\mathbb{1}[\text{tool}_j\ne\text{tool}_{j-1}]\,t_{change}+\mathbb{1}[\text{regrasp}_j]\,t_{regrasp}\right)$$

Sequencing with sequence-dependent setup costs is combinatorial in general, so practical systems use heuristics (greedy, local search) or exact methods only for small assemblies.

#### Gripper Strategies for Mixed Parts

| Approach | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Universal or adaptive gripper | Underactuated fingers, jamming, soft fingers | One tool for many shapes | Lower precision, payload limits |
| Quick-change fingers | Swap jaw sets on one gripper body | Precise per-part contact | Changeover time, finger storage |
| Multi-profile fingers | Stepped jaws, V-grooves, dual-diameter features | No change needed for a part family | Limited range of geometries |
| Multi-tool or tool changer | Dedicated tool per part type | Best per-part performance | Tool-change time, rack complexity |
| Multi-head tool | Two or more tool types on one flange | No change time between types | Extra mass, collision envelope |

Choose by family size and changeover frequency. A small set of part families often suits a multi-head tool, while many families with long production runs suit a tool changer.

#### Hold-and-Mate Operations

In assembly, the robot may keep one part in the gripper while inserting it onto another. Plan the grasp so that the contact region stays free for the mating motion. Compliance devices (remote-center compliance, floating mounts) absorb small misalignments during insertion, and force-torque feedback can detect jamming.

#### Nested, Stacked, and Sheet Parts

- **Nested parts** (cups, trays, molded housings) need de-nesting by air blast, vibration, or a mechanical separator before or during the pick.
- **Stacked sheets** can be separated with air knives, magnetic fanners (for steel sheet), needle grippers, or vibration, and confirmed with a double-sheet sensor.
- Multi-cup suction on stacked sheets is prone to lifting two sheets, so combine low-flow cups, soft lift-off, and a sensing check.

### Machine Tending and Dual-Gripper Hot Swap

In machine tending, door-open time is the constraint. A dual-gripper tool reduces it by holding the raw part in one head while the other head removes the finished part. The sequence is: pick raw part with head A outside the machine, enter, unload finished part with head B, flip, load raw part with head A, exit, and then place the finished part outside. Machine idle time becomes $t_{enter}+t_{unload}+t_{flip}+t_{load}+t_{exit}$. The alternative single-gripper sequence needs two entries and an outside hand-off. Key design points:

- Heads must not interfere with fixture, door, or chuck geometry when the robot is inside.
- The flip axis must be rigid enough that the positional error after rotation stays within the chuck's clamping tolerance.
- Head orientation and mass should be balanced so the flip axis and robot wrist do not exceed their moment ratings.

### Packaging, Logistics, and Palletizing Applications

- **Layer palletizing**: the robot acquires a formed layer (by clamp, fork, or vacuum plate) and places the whole layer. Pieces per cycle are the highest of any strategy, but layer forming and slip-sheet handling are separate stations.
- **Row or multi-pack picking**: bottles, cans, and cartons in lanes are picked in rows using tube grippers, bag grippers, or vacuum heads matched to lane pitch.
- **Food and pharma pick-and-place**: parallel-kinematic (delta) robots with multi-cup or multi-finger heads work on moving conveyors with vision-based tracking. Hygienic design affects tool geometry and materials.
- **Tote and bin picking in warehouses**: zoned suction arrays pick one or several items depending on box size, with learned grasp models and a drop-detection step.
- **Semiconductor and electronics**: dual-blade or batch wafer end-effectors, and multi-nozzle placement heads, transfer many components per cycle with tight pitch and cleanliness requirements.
- **Battery and cell handling**: multi-cell grippers move stacks or arrays with tight alignment tolerance and electrostatic or contamination constraints.

### Dual-Arm and Multi-Robot Coordination

- **Bimanual manipulation** uses two arms holding one large part or performing handover. A closed kinematic chain forms, and internal forces (the component of contact force that does no net work on the object) must be controlled to avoid overstressing the part.
- **Multiple robots on a shared conveyor** need workload balancing. A common pattern assigns items to the downstream robot only if the upstream robot left them, with tracking encoders keeping the shared frame consistent.
- **Safety interlocks** and shared-zone reservations prevent collisions in overlapping workspaces.
- **Handover** (robot to robot or robot to fixture) needs a defined grasp-transfer protocol in which the receiving gripper closes before the releasing gripper opens, and a sensor confirms the state.

### In-Hand and Multi-Finger Multi-Object Grasping

Dexterous hands can, in principle, hold several objects at once, for example several small items in a cupped hand. The grasp must satisfy force closure (the ability to resist arbitrary external wrenches through contact forces) for each object, and finger-force distribution must not release one object when tightening on another. Counting how many objects were actually grasped is itself a perception problem, which research has approached with vision and tactile sensing. [Inference] Industrial deployments of this capability are rare, and most production systems use purpose-built multi-channel tools because they are more predictable.

### Safety, Standards, and Reliability

- **Vacuum loss protection**: use check valves, a local vacuum reservoir, and sensing with an action on loss (stop, hold, or safe drop location). Heavy or hazardous loads may need a mechanical back-up.
- **Drop zones and guarding**: cells should assume a held item can fall anywhere along the path, so keep personnel out of those zones.
- **Functional safety**: safety-related control of grip and vacuum signals can be assessed under ISO 13849-1, and robot cell safety under ISO 10218. Collaborative operation guidance sits in ISO/TS 15066 and related revisions. ISO 14539 defines vocabulary and characteristics for object handling with grippers. Standard editions and scope change over time, so verify the current edition before relying on them.
- **Product safety**: multi-pick multiplies the energy and hazard of a dropped load, so apply the highest loaded mass and worst-case speed in the risk assessment.

### Metrics and Commissioning

**Metrics**

- Items per cycle (mean and distribution) and effective throughput in items per minute.
- Multi-pick yield: the fraction of cycles in which all channels succeed.
- Per-channel pick success, miss, and double-pick rates.
- Mean time to recover after a partial failure.
- Drop rate in transit and misplace rate.

**Commissioning checklist**

1. Calibrate the TCP and each channel offset relative to the tool frame.
2. Verify pitch and repeatability at each pitch setting for variable-pitch tools.
3. Tune vacuum level, cup type, and valve timing against the worst-case item (smallest, roughest, heaviest).
4. Identify payload (mass, COM, inertia) for typical and worst-case combinations, and configure per-cycle payload updates.
5. Set acceleration limits from holding-force calculations with the chosen safety factor.
6. Test failure injection: blocked cup, removed item, double item, vacuum loss.
7. Run a soak test at target speed and record the per-channel statistics.

### Common Pitfalls and Design Guidelines

- Do not assume simultaneous success. Design for partial pick and recovery from day one.
- Keep per-channel sensing and valves independent, so one fault does not disable the whole tool.
- Keep tool mass low. Every gram on the flange reduces available payload and acceleration for the items.
- Match presentation pitch to the tool, or upstream-handle it (lane guides, pocket trays), before adding tool complexity.
- Include the COM offset in payload data. Ignoring it causes wrist overload and path error.
- Plan with the collision envelope of the tool plus held items, not the bare tool.
- Validate holding force against the worst-case combination of speed, orientation, and item surface condition.
- Log per-cycle channel status. It is the data needed to improve the planner and find mechanical wear.

**Conclusion**

Multi-object and multi-part handling trades single-item simplicity for higher throughput by sharing transfer motion among several items. It works when the end-effector architecture (fixed or variable pitch, zoned vacuum, magazine, hot-swap, or layer gripper) matches the presentation and placement geometry, when the grasp planner treats selection as a constrained combinatorial problem, and when sensing and state logic handle partial success. Accurate per-cycle payload modeling (mass, COM, inertia) and holding-force margins keep the higher speed safe. Mixed-part cells add sequencing constraints, tool selection, and changeover costs that are addressed with precedence graphs, multi-profile or quick-change fingers, and multi-head tooling.

**Related Topics**

- Vacuum gripper design: cup selection, flow and pressure sizing, zone valving
- Payload identification and per-cycle payload updates in robot controllers
- Variable-pitch gripper mechanisms and pitch-repeatability analysis
- Conveyor tracking, vision-guided pick-and-place, and delta robot tooling
- Bin-picking and clutter grasp planning with learned grasp-quality models
- Double-pick detection and sheet/stack separation methods
- Assembly sequence planning and precedence-graph optimization
- Tool changers, quick-change fingers, and tool-rack design
- Machine tending cell design and dual-gripper flip-axis engineering
- Palletizing pattern generation and layer-gripper design
- Dual-arm coordination and closed-chain internal-force control
- Functional safety for gripping and vacuum systems