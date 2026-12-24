## Double Gripper and Multi-Station Tooling for Cycle Time Reduction


### Scope and Terminology

**End-of-arm tooling (EOAT)**, also called an **end-effector**, is the tooling fixed to a robot flange that physically handles the workpiece. This topic covers EOAT designs that carry more than one **station**, meaning an independently functional grip, vacuum, or tool position with its own actuation or sensing, so that one robot visit does more work.

- **Double gripper (dual gripper):** An EOAT with two stations. The robot can remove one part and deliver another during a single visit to a work position, such as a CNC chuck, a mold, or a pallet.
- **Multi-station tooling:** Three or more stations, or stations with different functions (gripping, blow-off, gauging, inspection, flipping), often on a rotating or indexing head such as a turret.
- **Multi-pick (gang) tooling:** Several identical stations that pick or place multiple items per robot trip, typical in palletizing, case packing, and multi-cavity molding.
- **Pitch:** The center-to-center distance between adjacent stations.
- **Tool center point (TCP):** The reference point of a station, defined in the robot's tool frame. Each station needs its own calibrated TCP.
- **Exchange (swap) time:** The time a production machine is blocked while parts are exchanged, from the end of productive work (cutting, mold open) to the point where the machine is ready to resume.
- **Internal versus external time:** Borrowed from single-minute-exchange-of-die (SMED) practice. *Internal* time is work that must happen while the machine is stopped. *External* time is work that can be done while the machine is productive. Multi-station tooling mainly converts internal time into external time, or divides internal time across several items.

**Key Points**

- Multi-station tooling reduces cycle time in two ways: it moves non-productive handling out of the machine-idle window, and it spreads each robot trip over several parts.
- The benefit scales with the ratio of exchange time to productive time. Short machining or cooling cycles benefit most.
- A double gripper removes the retract, outside-exchange, and re-enter loop that a single gripper needs. Swap-time reductions of roughly 30–50 % are plausible [Inference; strongly cell-dependent].
- **Machine idle time** and **robot occupancy** are different quantities. A double gripper shortens the first much more than the second, so a robot serving several machines can still become the bottleneck.
- Costs include added mass, wrist inertia, width, utilities, and calibration effort. A 180° flip adds tangential and centripetal loads that raise required grip force.
- Multi-pick gains show diminishing returns and are capped by robot payload, wrist moment, and the geometry of the placement pattern.
- Each station needs its own presence sensing, state tracking, and fail-safe holding.
- Times, factors, and masses in this reference are illustrative. Validate them with trials on the real cell.

### Application Landscape

| Domain | Resource being protected | Multi-station approach | Typical effect |
| --- | --- | --- | --- |
| CNC lathe or machining center tending | Spindle cutting time | Double gripper (raw in, finished out in one visit) | Shorter swap, higher utilization |
| Machine-to-machine transfer (operation 1 to operation 2) | Both machines' idle time | Double gripper that unloads machine 1 and loads machine 2 in one pass | Shorter combined wait |
| Injection molding take-out | Mold-open time | Take-out station plus insert or label loading station on one EOAT, multi-cavity cups | Fewer mold entries, shorter open time |
| Palletizing and depalletizing | Robot cycles per item | Multi-case or layer gripper with zoned vacuum | More items per trip |
| Case packing and end-of-line packaging | Line rate | Multi-cup vacuum head, often with pitch change | Higher picks per minute |
| Assembly and kitting | Station takt | Dual-pick head that picks the next part while holding the previous one | Overlapped pick and place |
| Inspection or washing integrated into handling | Separate station time | Multi-function EOAT with blow-off, probe, or camera station | Fewer separate stops |

### Cycle Time Fundamentals

#### Machine Idle Time Model for Tending

For a single gripper, the machine is idle for the entire sequence of entering, unloading, retracting, exchanging the part outside, re-entering, loading, and exiting:

$$t_{swap,s} = t_{in} + t_{unload} + t_{out} + t_{ext} + t_{in}' + t_{load} + t_{exit}$$

For a double gripper, the outside exchange is removed from the idle window and replaced by a short station shift:

$$t_{swap,d} = t_{in} + t_{unload} + t_{shift} + t_{load} + t_{exit}$$

Where $t_{in}$ and $t_{exit}$ are the door-to-chuck approach and retreat times, $t_{ext}$ is the outside exchange (place the finished part, pick the next blank), and $t_{shift}$ is the in-machine station change. If entry and exit are identical in both designs, the saving reduces to:

$$\Delta t = t_{swap,s}-t_{swap,d} = t_{out}+t_{ext}+t_{in}'-t_{shift}$$

Utilization, throughput, and relative gain follow:

$$U=\frac{t_{cut}}{t_{cut}+t_{swap}}$$



$$\dot{N}=\frac{3600}{t_{cut}+t_{swap}}\ \text{parts/h}$$



$$G=\frac{\Delta t}{t_{cut}+t_{swap,d}}$$

For $t_{cut}=90$ s, $t_{swap,s}=18$ s, and $t_{swap,d}=9$ s, utilization rises from $83.3\%$ to $90.9\%$ and throughput rises by $G=9/99\approx 9.1\%$.

(Illustration: where the saved time comes from, using the example values.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>Machine Idle Time, Single vs Double Gripper (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Machine Idle Time, Single vs Double Gripper (svg_diagram)</text>
<text x="8" y="81" font-family="Arial, sans-serif" font-size="11" fill="#111111">Machine, single</text>
<text x="8" y="141" font-family="Arial, sans-serif" font-size="11" fill="#111111">Machine, double</text>
<text x="8" y="201" font-family="Arial, sans-serif" font-size="11" fill="#111111">Robot, double</text>
<rect x="130" y="60" width="450" height="34" fill="#b0bec5" stroke="#455a64" />
<text x="355" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cutting (90 s)</text>
<rect x="580" y="60" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<rect x="590" y="60" width="7.5" height="34" fill="#81c784" stroke="#ffffff" stroke-width="0.5" />
<rect x="597.5" y="60" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<rect x="607.5" y="60" width="30" height="34" fill="#ffb74d" stroke="#ffffff" stroke-width="0.5" />
<rect x="637.5" y="60" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<rect x="647.5" y="60" width="12.5" height="34" fill="#81c784" stroke="#ffffff" stroke-width="0.5" />
<rect x="660" y="60" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<text x="678" y="82" font-family="Arial, sans-serif" font-size="11" fill="#111111">18 s idle</text>
<rect x="130" y="120" width="450" height="34" fill="#b0bec5" stroke="#455a64" />
<text x="355" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cutting (90 s)</text>
<rect x="580" y="120" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<rect x="590" y="120" width="7.5" height="34" fill="#81c784" stroke="#ffffff" stroke-width="0.5" />
<rect x="597.5" y="120" width="5" height="34" fill="#ba68c8" stroke="#ffffff" stroke-width="0.5" />
<rect x="602.5" y="120" width="12.5" height="34" fill="#81c784" stroke="#ffffff" stroke-width="0.5" />
<rect x="615" y="120" width="10" height="34" fill="#64b5f6" stroke="#ffffff" stroke-width="0.5" />
<text x="633" y="142" font-family="Arial, sans-serif" font-size="11" fill="#111111">9 s idle</text>
<rect x="130" y="180" width="30" height="34" fill="#ffb74d" stroke="#e65100" />
<text x="168" y="202" font-family="Arial, sans-serif" font-size="11" fill="#111111">Outside exchange, hidden inside the cutting time (6 s)</text>
<rect x="580" y="180" width="45" height="34" fill="#64b5f6" stroke="#0277bd" />
<text x="633" y="202" font-family="Arial, sans-serif" font-size="11" fill="#111111">Robot in machine</text>
<line x1="580" y1="50" x2="580" y2="240" stroke="#9e9e9e" stroke-dasharray="4 3" />
<line x1="625" y1="50" x2="625" y2="240" stroke="#9e9e9e" stroke-dasharray="4 3" />
<line x1="670" y1="50" x2="670" y2="240" stroke="#9e9e9e" stroke-dasharray="4 3" />
<line x1="130" y1="240" x2="700" y2="240" stroke="#37474f" />
<line x1="130" y1="236" x2="130" y2="244" stroke="#37474f" />
<line x1="580" y1="236" x2="580" y2="244" stroke="#37474f" />
<line x1="625" y1="236" x2="625" y2="244" stroke="#37474f" />
<line x1="670" y1="236" x2="670" y2="244" stroke="#37474f" />
<text x="130" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0 s</text>
<text x="580" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">90 s</text>
<text x="625" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">99 s</text>
<text x="670" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">108 s</text>
<text x="390" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Utilization 83.3 % (single) vs 90.9 % (double); throughput +9.1 %</text>
<rect x="130" y="296" width="12" height="12" fill="#64b5f6" />
<text x="148" y="306" font-family="Arial, sans-serif" font-size="11" fill="#111111">Enter / retract motion</text>
<rect x="290" y="296" width="12" height="12" fill="#81c784" />
<text x="308" y="306" font-family="Arial, sans-serif" font-size="11" fill="#111111">Grip / load and clamp</text>
<rect x="450" y="296" width="12" height="12" fill="#ffb74d" />
<text x="468" y="306" font-family="Arial, sans-serif" font-size="11" fill="#111111">Outside exchange</text>
<rect x="610" y="296" width="12" height="12" fill="#ba68c8" />
<text x="628" y="306" font-family="Arial, sans-serif" font-size="11" fill="#111111">Station shift</text>
</svg>

#### Idle Time Versus Robot Occupancy

A double gripper does not delete the outside exchange. It relocates it to a time when the machine is cutting. The robot is still busy during that period, so **robot occupancy** per machine visit is:

$$t_{occ,s}=t_{swap,s}+t_{trv}$$



$$t_{occ,d}=t_{swap,d}+t_{ext}+t_{trv}$$

where $t_{trv}$ is transit between machines. For one robot serving several identical machines, a simplified upper bound on the number of machines is:

$$N_{max}=\left\lfloor 1+\frac{t_{cut}}{t_{occ}}\right\rfloor$$

This bound assumes evenly staggered machine completions. Real cells usually support fewer machines because completions bunch up and queue [Inference]. If $t_{ext}$ exceeds $t_{cut}$ (very short cuts), the hidden time is no longer hidden and the robot limits throughput.

#### Economics

If a double gripper adds cost $C$ and the cell runs $H$ hours per year with contribution margin $m$ per part, the payback period in months is:

$$P=\frac{C}{(\dot{N}_d-\dot{N}_s)\,H\,m/12}$$

The result only holds if the downstream process and demand can absorb the extra parts. Otherwise the gain is idle machine time rather than output.

#### Levers That Shorten the Swap Itself

- Overlap motions: open the door or chuck while the robot is still approaching, and begin the retreat as the chuck releases.
- Command chuck and vise actions early, using confirmed-position signals rather than fixed timers.
- Present blanks pre-oriented and pre-chamfered so insertion is a single, fast, compliant move.
- Keep the in-machine station shift short with a compact pitch and fast wrist or slide motion.
- Reduce EOAT mass so the robot can use higher acceleration (see the dynamics section).

### Configuration Taxonomy

| Configuration | Mechanism | Stations | Strengths | Limits |
| --- | --- | --- | --- | --- |
| Side-by-side, fixed pitch | Two grippers on one bracket. Robot shifts one pitch between unload and load. | 2 | Simple, no moving EOAT parts, lightweight. | Needs lateral clearance of about one pitch plus gripper width. |
| Back-to-back, wrist flip | Grippers face opposite directions. The robot's last wrist axis rotates 180° to swap which one faces the work position. | 2 | Narrow lateral footprint. | Needs swept clearance for the flip. Adds tangential and centripetal loads. |
| Perpendicular (90°) | Two grippers at right angles. | 2 | Re-orients the part between pick and place. | Larger swept volume and uneven loading. |
| Powered rotary (flip) unit | A rotary actuator on the EOAT swaps stations without moving the robot wrist. | 2 | Swaps in place and decouples from robot wrist limits. | Added mass, cost, and rotary utilities. |
| Linear shuttle (slide) | A slide moves stations between positions. | 2 | Variable pitch is possible. | Adds an actuator, a wear point, and mass. |
| Turret (revolver) head | Indexing head carrying 3–6 stations. | 3–6 | Supports distinct functions per station (unload, inspect, clean, load). | Heavier, complex, and a hose-management challenge. |
| Multi-pick gang gripper, fixed pitch | Several identical stations on a frame. | n | Highest picks per trip for fixed layouts. | Pitch must match both pick and place pattern. |
| Variable-pitch gang gripper | Servo or pneumatic pitch changer. | n | Handles pitch mismatch, such as conveyor to pallet. | More mass, cost, and tuning. |
| Hybrid function stations | Gripper plus blow-off, probe, or vision tag. | 2+ | Combines handling with cleaning or verification in one visit. | Added utilities and sensor wiring. |

(Illustration: three common station layouts, drawn as simplified top or side views.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 240" width="780" height="240" role="img">
<title>Multi-Station EOAT Layouts (svg_diagram)</title>
<rect width="780" height="240" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Multi-Station EOAT Layouts (svg_diagram)</text>
<line x1="260" y1="40" x2="260" y2="230" stroke="#cccccc" />
<line x1="520" y1="40" x2="520" y2="230" stroke="#cccccc" />
<circle cx="130" cy="52" r="12" fill="#cfd8dc" stroke="#37474f" />
<text x="148" y="56" font-family="Arial, sans-serif" font-size="11" fill="#111111">Flange</text>
<rect x="70" y="64" width="120" height="14" fill="#90a4ae" stroke="#37474f" />
<rect x="78" y="78" width="44" height="28" fill="#81c784" stroke="#2e7d32" />
<rect x="80" y="106" width="8" height="40" fill="#455a64" />
<rect x="112" y="106" width="8" height="40" fill="#455a64" />
<rect x="90" y="118" width="20" height="22" fill="#ffb74d" stroke="#e65100" />
<rect x="138" y="78" width="44" height="28" fill="#81c784" stroke="#2e7d32" />
<rect x="140" y="106" width="8" height="40" fill="#455a64" />
<rect x="172" y="106" width="8" height="40" fill="#455a64" />
<rect x="150" y="118" width="20" height="22" fill="#4fc3f7" stroke="#0277bd" />
<line x1="100" y1="160" x2="160" y2="160" stroke="#37474f" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="130" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">pitch p</text>
<text x="130" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Side-by-side</text>
<text x="130" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">shift by one pitch</text>
<path d="M352 70 A38 38 0 0 1 428 70" fill="none" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<text x="390" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">180 deg flip</text>
<rect x="340" y="96" width="36" height="28" fill="#81c784" stroke="#2e7d32" />
<rect x="312" y="98" width="28" height="6" fill="#455a64" />
<rect x="312" y="116" width="28" height="6" fill="#455a64" />
<rect x="318" y="106" width="18" height="8" fill="#ffb74d" stroke="#e65100" />
<rect x="404" y="96" width="36" height="28" fill="#81c784" stroke="#2e7d32" />
<rect x="440" y="98" width="28" height="6" fill="#455a64" />
<rect x="440" y="116" width="28" height="6" fill="#455a64" />
<rect x="444" y="106" width="18" height="8" fill="#4fc3f7" stroke="#0277bd" />
<circle cx="390" cy="110" r="14" fill="#cfd8dc" stroke="#37474f" />
<text x="390" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">J6</text>
<text x="358" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<text x="422" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">B</text>
<text x="390" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">rotation axis J6 (out of page)</text>
<text x="390" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Back-to-back</text>
<text x="390" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">wrist flip swaps stations</text>
<circle cx="650" cy="110" r="72" fill="none" stroke="#9e9e9e" stroke-dasharray="4 3" />
<path d="M650 38 A72 72 0 0 1 701 59" fill="none" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="638" y="48" width="24" height="42" fill="#81c784" stroke="#2e7d32" />
<rect x="638" y="130" width="24" height="42" fill="#81c784" stroke="#2e7d32" />
<rect x="588" y="98" width="40" height="24" fill="#81c784" stroke="#2e7d32" />
<rect x="672" y="98" width="40" height="24" fill="#81c784" stroke="#2e7d32" />
<circle cx="650" cy="110" r="20" fill="#cfd8dc" stroke="#37474f" />
<text x="650" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">S1</text>
<text x="692" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">S2</text>
<text x="650" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">S3</text>
<text x="608" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">S4</text>
<text x="650" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Turret (revolver)</text>
<text x="650" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3 to 6 stations, indexed</text>
</svg>

#### Alternatives to Consider

| Approach | Reduces machine idle time | Cost and complexity | Notes |
| --- | --- | --- | --- |
| Single gripper with outside exchange | No (baseline) | Lowest | Often adequate when the cutting time is long. |
| Double gripper | Yes | Low to moderate | Best first step for most tending cells. |
| Single gripper plus tool changer | Only if changes occur in hidden time | Moderate | Suits operations with different grip needs, but adds change time per swap if done in-cycle. |
| Turret or multi-function head | Yes, for several functions | Moderate to high | Use when more than two functions are needed per visit. |
| Second robot or dual-arm | Yes | High | One arm unloads while the other loads. |
| Machine-integrated loader or pallet pool | Yes | Machine-specific | Often outside the EOAT scope but a valid alternative. |

### Double Gripper Design

#### Operating Sequence (Tending)

1. The robot approaches the machine with **station A** holding the raw blank and **station B** empty.
2. The door opens and the robot enters. Station B closes on the finished part.
3. The chuck or vise releases, and the robot withdraws the finished part a short distance.
4. The robot shifts one pitch (side-by-side), or flips 180° (back-to-back), so station A faces the work position.
5. Station A inserts the blank. The chuck clamps and confirms seating.
6. Station A releases and the robot exits while holding the finished part in B.
7. Outside the machine, and while the machine cuts, the robot places the finished part and picks the next blank.

```mermaid
sequenceDiagram
    participant R as Robot with double gripper
    participant M as Machine
    R->>M: Request door open
    M-->>R: Door open confirmed
    R->>M: Enter, station B grips finished part
    R->>M: Request chuck open
    M-->>R: Chuck open confirmed
    R->>R: Withdraw part, shift or flip so station A faces chuck
    R->>M: Insert raw blank with station A
    R->>M: Request chuck close
    M-->>R: Chuck clamped and part seated
    R->>R: Release station A and exit holding finished part
    R->>M: Robot clear, request door close and cycle start
    Note over R: Hidden time begins, robot places finished part and picks next blank
```

#### Pitch and Envelope Geometry

Adjacent stations must not collide when open, so the minimum pitch for a side-by-side layout is:

$$p \ge w_{open}+c_g$$

where $w_{open}$ is the fully open width of a station (jaws open) and $c_g$ is the clearance between stations. The lateral footprint of the EOAT is then $W_{EOAT}=p+w_{st}$, where $w_{st}$ is the width of one station body, and the opening through which it must pass satisfies:

$$W_{opening}\ge W_{EOAT}+2c$$

For a back-to-back flip, the EOAT sweeps a disk in the plane of rotation. With $h$ the offset from the flip axis to the station mounting face, $L_g$ the gripper length, and $L_p$ the part extension beyond the gripper:

$$R_{sweep}=h+L_g+L_p$$

The flip needs free space of at least $2R_{sweep}$ in that plane plus clearance. If the machine interior cannot provide it, the flip must happen outside the door (which lengthens the time inside the machine only slightly if the flip is fast).

Entry geometry checks to run for each machine type:

- **Lathe:** chuck jaws, turret and tool envelope, tailstock or steady rest, and the door opening.
- **Machining center:** door opening, spindle nose and tool in the tool changer position, fixture height, and vise jaws.
- **Injection mold:** mold daylight, tie-bar spacing, ejector and core-pull positions. Keep a safety margin in the opening, often on the order of 10–20 mm or more [Inference; verify per machine and mold].

#### Station Differentiation

The two stations do not have to be identical.

- **Raw station:** often serrated or hardened jaws for rough surfaces, wide stroke to accept stock variation, and a chuck-friendly orientation.
- **Finished-part station:** soft inserts (for example polyurethane or acetal) or form-fit jaws to protect machined surfaces, and a clean, dedicated path.
- **Contamination control:** keep the raw (dirty) station physically and procedurally separate from the finished (clean) station so coolant and chips are not carried onto finished surfaces. Add blow-off nozzles aimed at the chuck seat and parts.

#### Mass, Inertia, and Stiffness

Adding a station adds mass at a lever arm from the wrist, which increases the static moment and the inertia the robot must accelerate. For the total payload, wrist moment, and wrist inertia:

$$m_{total}=m_{EOAT}+\sum_i m_i$$



$$M=\sum_i m_i\,g\,d_i$$



$$J=J_{EOAT}+\sum_i m_i r_i^2$$

where $m_i$ are the part masses held, $d_i$ the horizontal offsets of the centers of mass, and $r_i$ the distances from the rotation axis. Compare these with the robot's load chart rather than only its nameplate payload, because allowable payload is typically derated with center-of-mass offset and wrist inertia limits. Practical measures:

- Use pocketed, lattice, or additively manufactured brackets, and carbon-fiber or aluminum tubing, but validate strength and wear [Inference].
- Keep both stations close to the flange axis to limit $d_i$ and $r_i$.
- Ensure bracket stiffness. A flexible bracket oscillates after a flip or a shift and adds settling time that can erase the cycle-time benefit.

#### Calibration and Tolerance Budget

Each station needs its own TCP, calibrated against a reference part or fixture, because station-to-station differences in mounting and wear change the placement position. A common planning model combines independent error sources by root-sum-square:

$$\epsilon_{total}=\sqrt{\epsilon_{robot}^2+\epsilon_{station}^2+\epsilon_{grip}^2}$$

where $\epsilon_{robot}$ is robot repeatability, $\epsilon_{station}$ is station-to-station mounting and wear error, and $\epsilon_{grip}$ is the variation of the part's position within the grip [Inference: RSS assumes the errors are independent]. Where the budget is tight (small chuck lead-in, tight fixtures), add a compliance unit or floating insertion element and confirm seating with a sensor.

#### Utilities and Fail-Safe Holding

- **Lines per station:** open and close air (or electric power and signal), vacuum if used, blow-off, and sensors. Two stations roughly double the count.
- **Reduce hose count:** mount a valve island and vacuum generators on the EOAT, use an IO-Link hub, and use multi-way connectors.
- **Rotary joints:** a powered flip unit or a turret needs a rotary union or slip ring for air and signals. Check life, leakage, and torque.
- **Dress pack routing:** keep hoses clear of the swept volume of the flip and rated for repeated bending.
- **Hold on loss of supply:** use self-locking or spring-assisted grippers, check valves, and vacuum reservoirs where a drop would be hazardous. Each station must be considered independently, since a fault in one should not release the other.

### Multi-Station and Multi-Function Tooling

#### Turret and Indexing Heads

A turret carries several stations around a hub that indexes on a servo or pneumatic drive. Typical station roles in a four-station tending head:

- **S1:** unload finished part from the machine.
- **S2:** clean or inspect (blow-off, air gauge, camera, or probe).
- **S3:** load the raw blank.
- **S4:** buffer or dedicated alternate part family.

Design considerations: index time and positional accuracy, locking reliability, balance (to reduce inertia and vibration), and the number of rotary utility passages. Turret heads suit cells that need more than a simple swap per visit; for a plain exchange, a double gripper is usually lighter and cheaper.

#### Multi-Function Stations

An EOAT can include non-gripping stations:

- A blow-off nozzle or high-pressure wash nozzle to clear chips from a chuck seat before loading.
- A contact or air-gauge probe to verify seating or measure a feature.
- A camera or marker for part identification.

Combining these functions into the same visit saves separate stops and handoffs. The trade-off is more utilities and a larger envelope.

#### Injection Molding: Take-Out Plus Insert Loading

For molded parts that need inserts or in-mold labels, a dual-function EOAT combines:

- **Take-out station:** vacuum cups, grippers, or form-fit nests for the molded part and its runner.
- **Loading station:** a magnetic, vacuum, or mechanical holder for inserts or labels.

On a single mold entry, the take-out station removes the molded part while the loading station places the inserts for the next shot. This avoids a second mold entry and shortens the time the mold stays open. The robot and machine must exchange signals so the mold does not close while the EOAT is inside. Hardwired EUROMAP 67 or 73 interfaces and the OPC UA-based EUROMAP 77 are used for this, but the exact signals and revisions vary by machine and vendor, so verify against the machine documentation. Multi-cavity layouts add a pitch-matching requirement between cavities and EOAT stations.

### Multi-Pick Tooling for Palletizing and Material Handling

#### Why Multi-Pick Helps

In palletizing, most of the cycle is travel between the pick point and the pallet. Picking $n$ items per trip divides that travel across items. A general model for the cycle time of an $n$-up gripper is:

$$T(n)=s(n)\,t_{trv}+t_{pick}+t_{place}+(n-1)\,t_x$$

where $t_{trv}$ is the travel time for a single-item cycle, $s(n)\ge 1$ is a slowdown factor for the heavier payload, $t_{pick}$ and $t_{place}$ are the grip and release times, and $t_x$ is the extra time per additional item for sequencing or indexing. The time per item and the throughput are:

$$\tau(n)=\frac{T(n)}{n}$$



$$\dot{N}(n)=\frac{3600}{\tau(n)}\ \text{items/h}$$

The marginal benefit $\tau(n-1)-\tau(n)$ shrinks as $n$ grows, because the shared travel term is already divided by a large $n$, while $t_x$ and the payload slowdown $s(n)$ keep growing. The slowdown factor depends on the robot, its payload, and its acceleration limits [Inference; obtain from the vendor's cycle-time tools or from trials].

#### Payload Limit on the Number of Stations

If the gripper mass grows linearly as $m_g(n)=m_{g0}+n\,\Delta m_g$ and each item has mass $m_{item}$, the payload constraint gives:

$$n_{max}=\left\lfloor\frac{m_{rated}-m_{g0}}{m_{item}+\Delta m_g}\right\rfloor$$

For example, with $m_{g0}=5$ kg, $\Delta m_g=3$ kg, $m_{item}=12$ kg, and $m_{rated}=80$ kg, the limit is $\lfloor 75/15\rfloor=5$ items. Apply a margin to the vendor's load chart and check the wrist moment and inertia, which often limit before the nominal payload does.

#### Gripper Types for Multi-Pick

| Type | Typical use | Notes |
| --- | --- | --- |
| Multi-zone vacuum gripper | Cartons, cases, trays | A **vacuum zone** is a group of cups switched by its own valve. Zoned switching picks one to several items and releases them independently. |
| Clamp (side-squeeze) multi-case gripper | Rigid cases, crates | Adjustable clamping jaws, often with pitch change between stations. |
| Layer gripper | Full pallet layers | Picks an entire layer using vacuum, clamps, or fork-and-clamp. |
| Fork or bag gripper | Bags and sacks | Forks supported beneath the item, with a top clamp. |
| Hybrid (vacuum plus mechanical) | Mixed products | Combines holding methods for security. |
| Integrated slip-sheet gripper | Pallet layers separated by sheets | Handles the sheet in the same EOAT without a tool change. |

#### Pick Pattern Versus Place Pattern

Multi-pick works only if the pallet pattern can be decomposed into groups that match the gripper geometry:

- Match the gripper pitch to the pick pattern (for example a conveyor lane layout) and to the place pattern (the pallet layer layout). A **pitch changer** (pneumatic or servo) bridges a mismatch at the cost of mass and complexity.
- Plan pallet patterns so the last picks of a layer can still be placed with the same gripper, or provide per-zone release so single items can be placed.
- Use pack-pattern software that can handle sequence, collision, and stability constraints.
- Provide two pallet stations or a pallet changeover so the robot can continue working while one pallet is replaced (a cell-level addition to the EOAT-level gain).

#### Holding Security in Multi-Pick

Each item must be secure under the combined inertial loads of the whole motion. Item-to-item and item-to-gripper contact matters, so check the friction or vacuum force per station using the dynamic loads described in the next section. Pay special attention to the outermost stations, which see the largest tangential and centripetal accelerations during rotation of the wrist.

### Dynamic Loads and Sizing

#### Friction Grip Force Per Station

For a friction grip with $n$ friction surfaces, coefficient of friction $\mu$, part mass $m$, effective acceleration $a_{eff}$, and safety factor $S$, the normal force each jaw must apply is:

$$F_g=\frac{m\,a_{eff}\,S}{\mu\,n}$$

Form-fit (geometric) holding reduces the friction that is needed. Friction coefficients depend on surfaces, oil film, and temperature, so validate them by trials.

#### Loads During a Station Flip

For a 180° flip through angle $\theta=\pi$ in time $t_f$ with a symmetric triangular velocity profile (constant acceleration then constant deceleration), the angular acceleration and peak angular velocity are:

$$\alpha=\frac{4\theta}{t_f^2}$$



$$\omega_{pk}=\frac{2\theta}{t_f}$$

A station mass at radius $r$ from the rotation axis sees a tangential acceleration $a_t=r\alpha$ and a centripetal acceleration $a_c=r\omega_{pk}^2$. Because these act in different directions, a conservative scalar bound for the effective acceleration used in the grip force equation is:

$$a_{eff}\le g+a_{lin}+a_t+a_c$$

where $a_{lin}$ is the linear acceleration of the robot at the same time. A faster flip reduces the swap time but increases $a_c$ roughly with the inverse square of $t_f$, so there is a trade-off between cycle time and required grip force. Real robot motion profiles differ from the triangular profile, so use the controller's actual limits where available.

#### Vacuum Stations

For a vacuum cup of effective area $A$ at gauge vacuum $\Delta P$, the theoretical holding force is $F_v=\Delta P\cdot A$, with $A=\pi d^2/4$. In practice, apply a derating factor $\eta$ for leakage, surface condition, and inclination. For a shear load on a vertical face, the vacuum normal force must satisfy $\mu F_{v,total}\ge m\,a_{eff}\,S$. Round the required number of cups up.

### Worked Example

The code below quantifies a tending double gripper (idle time, utilization, payback, and robot occupancy), a multi-pick palletizing comparison, and the loads and wrist check for a 180° flip.

**Example**

```python
import math

G = 9.81

# ---------- Part 1: machine tending, single vs double gripper ----------
single = {"enter": 2.0, "grip_unload": 1.5, "retract": 2.0,
          "outside_exchange": 6.0, "re_enter": 2.0,
          "load_clamp": 2.5, "exit": 2.0}
double = {"enter": 2.0, "grip_unload": 1.5, "station_shift": 1.0,
          "load_clamp": 2.5, "exit": 2.0}
T_CUT = 90.0        # s, machine cutting time
T_TRAVEL = 2.5      # s, robot transit between machines
HOURS = 6000.0      # productive hours per year
MARGIN = 2.5        # contribution per part (currency units)
EXTRA_COST = 4500.0 # added cost of the double gripper (currency units)

def utilization(t_cut, t_swap):
    return t_cut / (t_cut + t_swap)

def parts_per_hour(t_cut, t_swap):
    return 3600.0 / (t_cut + t_swap)

def max_machines(t_cut, t_robot_service):
    return math.floor(1.0 + t_cut / t_robot_service)

swap_s = sum(single.values())
swap_d = sum(double.values())
pph_s = parts_per_hour(T_CUT, swap_s)
pph_d = parts_per_hour(T_CUT, swap_d)

print(f"Single gripper : swap {swap_s:.1f} s, U {utilization(T_CUT, swap_s)*100:.1f} %, {pph_s:.2f} parts/h")
print(f"Double gripper : swap {swap_d:.1f} s, U {utilization(T_CUT, swap_d)*100:.1f} %, {pph_d:.2f} parts/h")
print(f"Throughput gain: {(pph_d / pph_s - 1) * 100:.1f} %")

extra_parts = (pph_d - pph_s) * HOURS
annual_gain = extra_parts * MARGIN
print(f"Extra parts/yr : {extra_parts:,.0f}")
print(f"Annual gain    : {annual_gain:,.0f}")
print(f"Payback        : {EXTRA_COST / (annual_gain / 12.0):.1f} months")

# Robot occupancy: with a double gripper the outside exchange moves into hidden time
occ_s = swap_s + T_TRAVEL
occ_d = swap_d + single["outside_exchange"] + T_TRAVEL
print(f"Machines/robot : single {max_machines(T_CUT, occ_s)}, double {max_machines(T_CUT, occ_d)}")

# ---------- Part 2: palletizing multi-pick ----------
def multi_pick(n, t_travel, t_pick, t_place, t_extra, slow):
    """Cycle time (s) for an n-up gripper. 'slow' derates travel for payload."""
    return t_travel * slow + t_pick + t_place + (n - 1) * t_extra

M_CASE = 12.0   # kg per case
RATED = 80.0    # kg robot rated payload
configs = [     # n, gripper mass (kg), travel slowdown factor
    (1, 8.0, 1.0), (2, 11.0, 1.1), (4, 18.0, 1.2)]

print()
for n, m_grip, slow in configs:
    t = multi_pick(n, 3.0, 0.5, 0.5, 0.6, slow)
    payload = m_grip + n * M_CASE
    status = "OK" if payload <= RATED else "OVER"
    print(f"{n}-up: cycle {t:.2f} s, {t / n:.2f} s/case, "
          f"{3600.0 * n / t:.1f} cases/h, payload {payload:.1f}/{RATED:.1f} kg {status}")

# ---------- Part 3: 180 degree flip loads and wrist check ----------
def flip_loads(theta, t_flip, r):
    alpha = 4.0 * theta / t_flip ** 2     # rad/s^2, triangular velocity profile
    omega = 2.0 * theta / t_flip          # rad/s, peak
    return alpha, omega, r * alpha, r * omega ** 2

alpha, omega, a_t, a_c = flip_loads(math.pi, 0.8, 0.25)
a_eff = G + a_t + a_c                     # conservative scalar bound
m_part, mu, jaws, S = 2.5, 0.15, 2, 2.0
f_jaw = m_part * a_eff * S / (mu * jaws)

print()
print(f"Flip: alpha {alpha:.2f} rad/s^2, omega_peak {omega:.2f} rad/s, "
      f"a_t {a_t:.2f}, a_c {a_c:.2f}, a_eff {a_eff:.2f} m/s^2")
print(f"Grip force during flip: {f_jaw:.1f} N per jaw")

m_total = 6.0 + 2 * m_part                      # EOAT plus two parts
j_total = 0.12 + 2 * m_part * 0.25 ** 2         # EOAT inertia plus two parts at r = 0.25 m
print(f"Payload {m_total:.1f}/16.0 kg, wrist inertia {j_total:.2f}/0.60 kg m^2")
```

**Output**

```text
Single gripper : swap 18.0 s, U 83.3 %, 33.33 parts/h
Double gripper : swap 9.0 s, U 90.9 %, 36.36 parts/h
Throughput gain: 9.1 %
Extra parts/yr : 18,182
Annual gain    : 45,455
Payback        : 1.2 months
Machines/robot : single 5, double 6

1-up: cycle 4.00 s, 4.00 s/case, 900.0 cases/h, payload 20.0/80.0 kg OK
2-up: cycle 4.90 s, 2.45 s/case, 1469.4 cases/h, payload 35.0/80.0 kg OK
4-up: cycle 6.40 s, 1.60 s/case, 2250.0 cases/h, payload 66.0/80.0 kg OK

Flip: alpha 19.63 rad/s^2, omega_peak 7.85 rad/s, a_t 4.91, a_c 15.42, a_eff 30.14 m/s^2
Grip force during flip: 502.3 N per jaw
Payload 11.0/16.0 kg, wrist inertia 0.43/0.60 kg m^2
```

Interpretation of the results:

- The double gripper halves the machine idle time and raises throughput by about 9 %. The payback assumes that downstream demand absorbs the extra parts.
- The robot occupancy calculation shows that the number of machines per robot only rises from 5 to 6, much less than the idle-time reduction suggests, because the outside exchange still occupies the robot.
- The 2-up and 4-up palletizing gripper improve per-case time by roughly 1.6 times and 2.5 times respectively. The gains are less than 2 times and 4 times because of the slowdown factor and the per-item sequencing time. The slowdown factors, gripper masses, and times here are illustrative [Inference].
- A 0.8 s flip raises the required effective acceleration from about 10 m/s² to about 30 m/s², and the required grip force from the same part rises accordingly. Slowing the flip, using V-jaws or form-fit holding, or moving the parts closer to the axis lowers the demand.

### Control and Integration

#### Station State Tracking

The controller must always know what each station holds. A simple per-station state machine prevents errors such as loading a finished part into the chuck or flipping an empty station:

```mermaid
stateDiagram-v2
    [*] --> Empty
    Empty --> HoldingRaw: Raw blank picked, presence OK
    HoldingRaw --> Empty: Loaded and clamp confirmed
    Empty --> HoldingFinished: Finished part gripped, presence OK
    HoldingFinished --> Empty: Placed at outfeed
    HoldingRaw --> Fault: Presence lost
    HoldingFinished --> Fault: Presence lost
    Empty --> Fault: Unexpected part detected
    Fault --> Empty: Operator reset and verification
```

#### Integration Practices

- **Per-station sensing:** gripper position (open, closed, intermediate), part presence (stroke, vacuum level, or optical sensor), and for the machine side, seating confirmation (air gauge, chuck jaw position, or proximity sensor).
- **Overlap with the machine:** issue chuck, door, and coolant commands as early as the confirmed state allows, using handshake signals (door open, chuck open and clamped, cycle start, robot clear) rather than fixed delays. Signal names and meanings are machine-specific.
- **Recovery logic:** the program must handle restarts with parts in one or both stations. Store the station states in non-volatile memory, and define a manual or automated clear-down routine.
- **Hidden-time budgeting:** monitor the outside exchange duration so a slow pick or place does not delay the next swap.
- **Offline simulation:** use robot simulation software to check cycle time, reach, swept volume, and collision for both stations, including the flip. Verify the results with a dry run.
- **Part change-over:** use recipes that store the finger positions, station TCPs, vacuum thresholds, and speed settings for each part family.

### Selection Guide

```mermaid
flowchart TD
    A["Measure baseline: cutting or cooling time, swap time, robot occupancy"] --> B{"Is machine idle time more than about 5 percent of the cycle?"}
    B -- "No" --> C["Keep single gripper and optimize motion paths"]
    B -- "Yes" --> D{"Can the door or mold opening fit two stations?"}
    D -- "No" --> E["Use compact rotary or telescoping double gripper, or reduce pitch"]
    D -- "Yes" --> F{"Are payload and wrist inertia within limits?"}
    F -- "No" --> G["Lighten the frame, use lightweight parts, or select a larger robot"]
    F -- "Yes" --> H{"Several parts per cycle, such as palletizing or multi-cavity?"}
    H -- "Yes" --> I["Multi-pick gang gripper with zone control and pitch change"]
    H -- "No" --> J["Double gripper, side-by-side or back-to-back"]
    E --> F
    G --> F
```

The 5 percent threshold in the flow is a planning heuristic [Inference], not a standard value.

| Situation | Recommended approach |
| --- | --- |
| Short CNC cycle, wide door opening | Side-by-side double gripper with blow-off nozzle and compliance unit. |
| Narrow door, round parts, good wrist range | Back-to-back double gripper with a controlled flip. |
| Several functions per visit (unload, clean, gauge, load) | Turret or multi-function head. |
| Mixed part families, frequent changeover | Double gripper with quick-change fingers, and recipes for TCPs and forces. |
| Molding with inserts or labels | Dual-function take-out plus loading EOAT. |
| High-rate case palletizing | Multi-case gripper with zoned vacuum, and variable pitch if needed. |
| Full-layer palletizing | Layer gripper with integrated slip-sheet handling. |
| Heavy parts near the robot payload limit | Reconsider: use a larger robot, a gantry, or a single-station gripper with a faster outside exchange. |

### Safety and Reliability

- **Fail-safe holding per station:** use self-locking or spring-assisted grippers, vacuum reservoirs and check valves, or non-back-drivable electric mechanisms so a loss of air, vacuum, or power does not drop the part. Evaluate hold time for the specific design.
- **Station interaction:** a fault in one station must not release the other. Also check for pinch points between stations, particularly during a shift or a flip.
- **Swept volume:** guard or risk-assess the full flip envelope. In collaborative cells the EOAT and the workpiece must be part of the risk assessment, not only the robot.
- **Interlocks:** the machine door, spindle, and chuck must be interlocked with robot position so that cutting cannot start while the robot is inside. For molding, the mold must not close while the EOAT is inside the mold area.
- **Standards:** relevant references include ISO 12100 (risk assessment principles), ISO 10218 (industrial robot safety), and ISO/TS 15066 (collaborative operation). ISO 10218 has been revised recently, so verify the current editions, how collaborative requirements are now organized, and local regulations.
- **Sharp or hot items:** cover needles and sharp edges, and consider the temperature of freshly machined or molded parts.
- **Stored energy:** pressurized and spring-loaded elements can move on disconnect. Provide venting and lockout procedures.

### Commissioning and Validation

1. Enter the EOAT mass, center of mass, and inertia in the robot controller, and verify against the load chart.
2. Calibrate the TCP of each station against a reference part, and record the offsets.
3. Dry-run all motions at reduced speed with no parts, checking clearance against the door, chuck, turret, mold halves, ejectors, and tie bars, including the full flip or shift envelope.
4. Verify gripper position, presence, vacuum, and seating sensors, and set their thresholds.
5. Verify fail-safe behavior: loss of air, vacuum, power, and emergency stop, with parts in each station.
6. Run with trial parts at low speed, then ramp to production speed while monitoring drops, vibration, and settling time after the flip or shift.
7. Measure the actual swap time and robot occupancy, and compare with the predicted values.
8. Run an endurance trial and record drop events, jaw and cup wear, vacuum trends, and cycle-time stability.
9. Document the recipes, TCPs, spare parts, and changeover procedures.

### Maintenance and Troubleshooting

**Maintenance considerations**

- Inspect jaws, cups, seals, and sensor mounting at intervals appropriate to the duty. Wear rates vary with abrasives, temperature, and cycle count.
- Check pitch, shuttle, and rotary elements for backlash, play, and leakage.
- Inspect hoses and cables in the sweep zone for fatigue, especially at flip or turret points.
- Re-verify the TCP of each station after a collision, a jaw change, or a major repair.
- Keep spare jaws, cups, sensors, and a calibrated reference part for critical cells.

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Swap time not as short as predicted | Slow door or chuck response, fixed delays, flexible bracket oscillation, or a slow flip. | Replace timers with confirmed signals, stiffen the bracket, tune motion profile, and overlap commands. |
| Robot becomes the bottleneck | Outside exchange longer than the available hidden time, or too many machines per robot. | Shorten the outside exchange, reduce machines per robot, or add a buffer or second station. |
| Part dropped during the flip | Grip force sized for static load only. | Recalculate with $a_t$ and $a_c$, slow the flip, reposition parts closer to the axis, or use form-fit jaws. |
| Station-to-station placement error | TCP miscalibration, wear, or loosened bracket. | Recalibrate each TCP, check fasteners, and add compliance or a sensor check. |
| Finished part contaminated | Cross-contamination from the raw station or coolant carry-over. | Separate the stations, add blow-off, and adjust the path and sequence. |
| Hose snagging or fatigue | Insufficient slack or routing through the swept zone. | Reroute the dress pack, use a rotary union, and use flexible, rated hose. |
| Overload or inertia alarm | EOAT plus two parts exceeds the wrist limits. | Lighten the EOAT, reduce offsets, or select a larger robot. |
| Wrong part in station after a fault | State not tracked or restored. | Implement station state tracking in non-volatile memory and a clear-down routine. |
| Multi-pick items shift in transit | Vacuum zone leak, uneven cup contact, or too much acceleration. | Check seals and filters, adjust cups, and limit acceleration at the outermost stations. |

Symptoms and remedies vary with the specific machine, tooling, and process, so treat this table as a starting point for diagnosis.

### Emerging Practices

- **Servo and electric double grippers:** programmable force and position per station support mixed part families and make presence detection straightforward.
- **Smart end-effectors:** IO-Link sensors, valves, and vacuum generators give per-station diagnostics, wear trending, and automatic recipe changeover.
- **Vision-assisted loading:** cameras guide station placement and locate randomly presented blanks, which places new demands on approach clearances.
- **Additive-manufactured brackets and nests:** lightweight geometries reduce mass and lead time, but strength, wear, and thermal behavior should be validated [Inference].
- **Adaptive pitch and zone control:** servo pitch changers and software-defined vacuum zones let a single gang gripper serve many pallet patterns.
- **Digital twins and simulation:** cycle-time and collision prediction for multi-station tooling before manufacture reduces commissioning iterations.

**Conclusion**

Double-gripper and multi-station tooling reduces cycle time by shifting non-productive work out of the machine-idle window and by spreading each robot trip across several parts. The benefit depends on how large the exchange time is relative to the productive time, and it is limited by robot occupancy, payload, wrist inertia, and the geometry of the machine opening or pallet pattern. A successful design treats the stations as a system: it sizes grip force with the dynamic loads of the shift or flip, calibrates each station's TCP, senses and tracks the state of every station, protects against loss of air, vacuum, or power, and validates the predicted cycle time with measured data on the real cell.

**Related Topics**

- Parallel and Concentric Gripper Mechanics and Force Calculation
- Vacuum Gripper Design and Vacuum Generator Sizing
- Quick-Change Tool Changers and Compliance Devices
- Jaw and Finger Design, Including Additive-Manufactured Fingers
- Rotary Unions, Slip Rings, and Dress Pack Routing for EOAT
- Pitch-Changing and Variable-Pitch Gang Grippers
- Layer Grippers and Slip-Sheet Handling for Palletizing
- Robot Payload, Wrist Moment, and Inertia Load Charts
- Part Presence and Seat Verification Sensing
- Robot-to-Machine Interfaces: EUROMAP 67, EUROMAP 73, EUROMAP 77 (OPC UA), and CNC Door and Chuck Handshakes
- Offline Cycle-Time Simulation and Digital Twins for Robotic Cells
- Safety Standards and Risk Assessment for Robotic Machine Tending