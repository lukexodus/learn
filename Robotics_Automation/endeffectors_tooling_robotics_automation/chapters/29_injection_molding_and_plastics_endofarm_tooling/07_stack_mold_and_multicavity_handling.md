## Stack Mold and Multi-Cavity Handling


### Overview

A **stack mold** is an injection mold with two (occasionally three or four) cavity levels arranged in series along the clamp axis. A movable **center section** carries cavities on both faces, and the mold therefore has **two parting lines** that open together on every cycle. A single shot of melt is delivered through a **hot runner** system that crosses the center section and feeds both levels. The result is nearly double the output of a single-level mold from one machine, with approximately the same clamp force, because the cavity-pressure forces of the two levels balance each other through the center section.

A **multi-cavity mold** is any mold with more than one cavity on a single parting line. Typical counts are 2 to 8 for general parts, and 16 to 96 or more for thin-wall packaging, closures, pipette tips, and preforms.

The **end-of-arm tooling (EOAT)** for these molds must handle large part counts in a fixed time window. Three constraints dominate:

- **Time:** All cavities open at once, so the robot must service twice the cavities (stack) or many more cavities (high cavitation) in the same mold-open window as a simple mold.
- **Space:** In a stack mold the tool must reach into **two narrow gaps** separated by the center section, with limited clearance on both sides.
- **Order and traceability:** Parts from each cavity and each level often have to stay identified and ordered through to packing.

**Key Points**

- A stack mold roughly doubles output per clamp tonnage, but it doubles the shot volume and plasticizing demand, and it halves the time available per cavity for take-out.
- The two parting lines open **in synchronization**, typically through a mechanical or hydraulic linkage that moves the center section at half the speed of the moving platen. The EOAT must therefore be designed for two gaps at fixed positions.
- Take-out strategies are **dual-gap parallel entry** (fastest), **sequential entry** (simplest), **two robots**, and **drop or chute removal** (no robot in the mold).
- High-cavity tooling relies on **modular station layout**, **pitch-change mechanisms**, **zoned vacuum**, and **per-cavity presence sensing**.
- Cavity identification and mold-protection interlocks must cover **every cavity on every level** before the mold is allowed to close.
- Values and behaviors given here are typical. Verify against the mold design, robot and gripper datasheets, machine interface manual, and trials on real parts.

---

### Stack Mold Fundamentals

#### Concept Comparison

| Aspect | Single-Level Mold | Stack Mold | High-Cavity Single-Level Mold |
| --- | --- | --- | --- |
| Parting lines | 1 | 2 (or more) | 1 |
| Cavities | $n$ | $2n$ (for two levels of $n$) | $2n$ or more |
| Clamp force demand | Projected area of one level | About the projected area of **one level** (forces balance in the stack) | Projected area of **all** cavities (about double) |
| Shot volume demand | $V_{shot}$ | About $2\,V_{shot}$ | About $2\,V_{shot}$ |
| Mold height and machine daylight | Moderate | Large (center section plus two openings) | Moderate |
| Complexity and cost | Lowest | Highest (hot runner crossing center section, synchronization, services) | Moderate |
| Take-out difficulty | Baseline | Two gaps to service in one window | Many stations, large tool, pitch change |
| Typical products | General parts | Thin-wall packaging, closures, lids, disposable medical, high-volume consumer parts | Similar, when machine tonnage allows |

#### Why Stack Molds Make Economic Sense

Clamp force needed to hold a mold closed during injection:

$$F_{clamp}\ge p_{avg}\,A_{proj}$$

where $p_{avg}$ is the average cavity pressure and $A_{proj}$ is the projected area of cavities **on one level** (the opposing forces of the two levels act against each other through the center section). [Inference] Real stack molds are usually sized with additional margin for center-section deflection and uneven pressure between levels.

**Example**

Average cavity pressure $p_{avg}=30\ \text{MPa}$ (30 N/mm²), projected area per level $A_{proj}=40{,}000\ \text{mm}^2$:

$$F_{clamp}\approx 30\times 40{,}000=1.2\times10^{6}\ \text{N}=1200\ \text{kN}$$

**Output:** About 1200 kN (roughly 122 tonnes-force) for a stack mold with two levels. A single-level mold with the same total cavity count would have double the projected area and need about 2400 kN. The stack mold therefore fits a smaller machine, at the cost of larger shot size and mold complexity.

**Output rate comparison**

$$\dot{N}=\frac{3600\cdot n_{total}}{t_{cycle}}$$

**Example**

A single-level 16-cavity mold runs at $t_{cycle}=12\ \text{s}$. A 2 by 16 stack mold of the same part runs at $t_{cycle}=13\ \text{s}$ (stack molds often run slightly longer because of larger shot size and mold-motion time [Inference]):

$$\dot{N}_{single}=\frac{3600\times 16}{12}=4800\ \text{parts/h}$$



$$\dot{N}_{stack}=\frac{3600\times 32}{13}\approx 8862\ \text{parts/h}$$

**Output:** About 1.85 times the output. The robot must handle 32 parts per cycle instead of 16, in a cycle that is 1 s longer, so take-out efficiency becomes a major part of the design.

**Shot and plasticizing demand**

Each shot fills both levels, so shot volume and melt delivery rate scale with total cavity count:

$$\dot{m}_{melt}=\frac{n_{total}\,m_{part}}{t_{cycle}}$$

**Example**

32 cavities, $m_{part}=7.5\ \text{g}$, $t_{cycle}=13\ \text{s}$:

$$\dot{m}_{melt}=\frac{32\times 7.5}{13}\approx 18.5\ \text{g/s}\approx 66\ \text{kg/h}$$

**Output:** About 66 kg/h of melt at the part weight alone (hot runner molds typically add no cold runner scrap). The machine's plasticizing capacity must meet this rate.

---

### Stack Mold Kinematics and Opening Sequence

In a two-level stack mold, the moving platen, center section, and stationary platen are separated by two parting lines. To open both lines equally, the center section must travel **half** the distance of the moving platen:

$$x_{center}=\frac{x_{platen}}{2},\qquad v_{center}=\frac{v_{platen}}{2}$$

This is achieved with a **synchronization mechanism**, for example rack-and-pinion drives, linkage or scissor mechanisms, or hydraulic synchronizing cylinders. [Inference] The exact mechanism is chosen by the mold maker and varies by manufacturer and mold size.

**Required gap (daylight) per parting line**

$$D\ge h_{part}+d_{EOAT}+S_{ejector}+c_{safety}$$

where $h_{part}$ is the part height (in the opening direction), $d_{EOAT}$ is the tool thickness including cups and fittings, $S_{ejector}$ is the ejector travel beyond the mold face, and $c_{safety}$ is the clearance margin.

**Example**

$h_{part}=120\ \text{mm}$, $d_{EOAT}=60\ \text{mm}$, $S_{ejector}=30\ \text{mm}$, $c_{safety}=20\ \text{mm}$:

$$D\ge 120+60+30+20=230\ \text{mm}$$

With a design value of $D=240\ \text{mm}$, the moving-platen stroke needed is:

$$S_{platen}=2D=480\ \text{mm}$$

**Output:** The moving platen must open about 480 mm, and the center section stops 240 mm from each outer platen (at half stroke). The machine's maximum opening stroke and daylight must accommodate the closed stack height plus this travel.

#### Stack Mold Opening Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" font-family="sans-serif" font-size="12">
<title>Open Stack Mold With Dual-Gap EOAT (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-weight="bold">Open Stack Mold With Dual-Gap EOAT (svg_diagram)</text>
<rect x="60" y="40" width="580" height="22" fill="#cfd8dc" stroke="#455a64" />
<text x="70" y="56" fill="#263238">Traverse beam</text>
<rect x="60" y="100" width="90" height="190" fill="#b0bec5" stroke="#37474f" />
<text x="105" y="190" text-anchor="middle">Stationary</text>
<text x="105" y="206" text-anchor="middle">half</text>
<rect x="270" y="100" width="150" height="190" fill="#90a4ae" stroke="#37474f" />
<text x="345" y="185" text-anchor="middle">Center section</text>
<text x="345" y="201" text-anchor="middle">(hot runner, cavities</text>
<text x="345" y="217" text-anchor="middle">on both faces)</text>
<rect x="550" y="100" width="90" height="190" fill="#b0bec5" stroke="#37474f" />
<text x="595" y="190" text-anchor="middle">Moving</text>
<text x="595" y="206" text-anchor="middle">half</text>
<rect x="190" y="62" width="14" height="40" fill="#78909c" stroke="#37474f" />
<rect x="496" y="62" width="14" height="40" fill="#78909c" stroke="#37474f" />
<rect x="190" y="102" width="320" height="10" fill="#78909c" stroke="#37474f" />
<text x="350" y="94" text-anchor="middle" fill="#37474f">Fork tool: two arms, spacing fixed to center section position</text>
<rect x="190" y="112" width="14" height="150" fill="#78909c" stroke="#37474f" />
<rect x="496" y="112" width="14" height="150" fill="#78909c" stroke="#37474f" />
<polygon points="204,130 224,122 224,146 204,152" fill="#4fc3f7" stroke="#0277bd" />
<polygon points="204,190 224,182 224,206 204,212" fill="#4fc3f7" stroke="#0277bd" />
<polygon points="496,130 476,122 476,146 496,152" fill="#4fc3f7" stroke="#0277bd" />
<polygon points="496,190 476,182 476,206 496,212" fill="#4fc3f7" stroke="#0277bd" />
<rect x="150" y="300" width="120" height="0" fill="none" />
<line x1="150" y1="305" x2="270" y2="305" stroke="#2e7d32" stroke-width="2" />
<line x1="420" y1="305" x2="550" y2="305" stroke="#2e7d32" stroke-width="2" />
<text x="210" y="322" text-anchor="middle" fill="#2e7d32">Gap D (level 1)</text>
<text x="485" y="322" text-anchor="middle" fill="#2e7d32">Gap D (level 2)</text>
<text x="350" y="338" text-anchor="middle" fill="#37474f">Blue = vacuum cups. Each gap must fit tool, part, and ejector travel.</text>
</svg>

```mermaid
flowchart TD
    A["Injection, pack, cooling complete on both levels"] --> B["Moving platen opens"]
    B --> C["Synchronization mechanism moves center section at half speed"]
    C --> D["Both parting lines open to full gap D"]
    D --> E{"Interlocks OK? Mold open end, ejectors back, auto mode"}
    E -- "No" --> Z["Hold outside mold, raise alarm"]
    E -- "Yes" --> F{"Take-out strategy"}
    F -- "Dual-gap parallel" --> G["Fork tool enters both gaps together"]
    F -- "Sequential" --> H["Single tool enters gap 1, then gap 2"]
    F -- "Drop / chute" --> I["Ejectors drop parts to chutes or conveyors"]
    G --> J["Grip, ejectors forward, confirm all cavities"]
    H --> J
    I --> K["Confirm parts cleared, optional sensors"]
    J --> L["Exit both gaps, mold area free"]
    K --> L
    L --> M["Mold closes, next shot"]
    L --> N["Deposit parts outside mold"]
```

---

### Take-Out Strategies for Stack Molds

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Dual-gap parallel (fork tool)** | One robot with a two-armed tool enters both gaps simultaneously, grips parts on both levels, exits together | Shortest in-mold time; one robot | Arm spacing is fixed to the center section stop position; heavier tool; needs wide stroke and rigid structure |
| **Sequential single-gap** | A single tool services gap 1, retracts, shifts, services gap 2 | Simple, lighter tool | Roughly doubles in-mold time; only suits long mold-open windows |
| **Two robots** | One robot per gap or per side, working simultaneously | Parallel operation, shorter strokes, independent tool design | Higher cost, coordination, more floor space |
| **Side-entry robot with multi-face tool** | Approaches horizontally, tools on several faces | Fits low-ceiling plants and thin-wall IML cells where top clearance is limited | Different kinematics; tool thickness and stroke must fit the gap |
| **Drop or chute removal** | Ejectors release parts onto chutes or in-mold conveyors, no robot enters | No in-mold time; ideal for robust parts with no cosmetic or ordering requirement | Parts are not oriented or ordered; marks and breakage risk; limited traceability |

**Dual-gap parallel timing (illustrative)**

| Phase | Time (s) | Notes |
| --- | --- | --- |
| Entry (both gaps) | 0.50 | Servo vertical stroke, fork tool |
| Pre-vacuum + contact | 0.15 | Overlapped with final approach |
| Ejectors forward (both levels) | 0.25 | Overlapped with grip |
| Exit | 0.50 | Starts after all-cavity presence confirmed |
| **Approx. in-mold total** | **~1.4** | Compare against actual mold-open dwell |

With the **sequential** approach, entry, grip, and exit repeat for each gap plus a shift between gaps, so in-mold time may approach 2.8 to 3.2 s for similar motions. [Inference] Actual values depend on robot acceleration, stroke, and ejector timing. In-mold time must satisfy:

$$t_{entry}+t_{grip}+t_{eject}+t_{exit}\le t_{window}$$

#### Fork Tool Design Considerations

- **Fixed arm spacing:** The two arms must match the distance between the two gaps. The center section's open position is set by the synchronization mechanism, so spacing is a design constant, with a small adjustment range to accommodate tolerances. Spacing is a function of the center-section thickness $T_{cs}$ and gap $D$:

$$s_{arms}\approx T_{cs}+D$$

where $s_{arms}$ is the center-to-center distance between the two gap midplanes. [Inference] The exact reference points depend on how the tool is dimensioned; confirm against the mold drawing.

- **Thin arm sections:** Each arm must fit inside a gap of width $D$ with its cups and parts. Slim, stiff sections (carbon fiber or deep aluminum sections) are common.
- **Common drive, separate plumbing:** The tool usually has independent vacuum circuits per level, so a failure on one level can be diagnosed and does not collapse the other.
- **Symmetry:** Place the center of mass near the robot axis to limit wrist moments, which matters because the arms straddle a thick center section.
- **Collision safety:** Both arms must stay clear of the center section's hot runner connections, cables, and sync hardware.

---

### Services, Hot Runner, and Center Section Considerations

The center section is a heavy, hot, service-dense component:

- **Hot runner manifold and drops** deliver melt to both faces. Heat radiates into the gaps, so EOAT components near the center section may need thermal shielding.
- **Electrical and fluid services** (heater power, thermocouples, cooling water, ejector hydraulics or air) pass through flexible connections that move with the center section. The EOAT must not snag or crowd them.
- **Ejector systems:** Each level needs its own ejection. Ejectors on the stationary-side level may be driven through the center section, and timing differences between levels affect when parts are available for the tool. [Inference] Ejector architecture differs between stack mold designs, so confirm each level's ejection stroke and timing.
- **Level-to-level variation:** Temperature, pressure drop, and cooling may differ between levels, so part temperature and shrinkage at take-out can also differ. The tool should tolerate both, and process settings may need per-level tuning.
- **Mold thermal growth:** The stack expands under heat, shifting cavity positions slightly relative to the tool. Use lead-in chamfers and compliant contact features.

---

### Multi-Cavity Handling Fundamentals

#### Station Layout

A **station** is one holding element (a cup, gripper, nest, or combination) that serves one cavity. A multi-cavity tool consists of $n$ stations on a common frame. Layout options:

| Layout | Description | Best For |
| --- | --- | --- |
| **Fixed-pitch tool** | Station spacing matches cavity pitch exactly | Parts deposited at the same pitch (for example, onto a conveyor with matching spacing, or straight into a rack that matches the mold) |
| **Variable-pitch tool** | Station spacing changes between pick and place | Tray or rack pitch differs from cavity pitch, or when parts must be compacted for stacking |
| **Grouped tool** | Tool picks a subset of cavities per stroke | Very high cavitation, where one tool cannot fit the entire array |
| **Modular rail-based tool** | Stations clamp to rails or slotted plates | Mold changeovers with different cavity layouts |

#### Pitch Change

Cavity pitch $p_{m}$ is often larger than the downstream pitch $p_{d}$, since molds need space for cooling and mechanics, while trays and racks are compact. A variable-pitch mechanism moves each station from position $x_{i}$ at pick to $x_{i}'$ at place:

$$x_{i}=(i-1)\,p_{m},\qquad x_{i}'=(i-1)\,p_{d},\qquad i=1,\dots,n$$

The travel of station $i$ is:

$$\Delta x_{i}=(i-1)\,(p_{m}-p_{d})$$

**Example**

8 stations in a row, $p_{m}=60\ \text{mm}$, $p_{d}=30\ \text{mm}$:

$$\text{Span at pick}=7\times 60=420\ \text{mm},\qquad \text{Span at place}=7\times 30=210\ \text{mm}$$



$$\Delta x_{8}=7\times(60-30)=210\ \text{mm}$$

**Output:** The outermost station travels 210 mm, and the pitch-change mechanism must complete this within the out-of-mold time:

$$t_{pitch}+t_{deposit}+t_{return}\le t_{cycle}-t_{in\text{-}mold}$$

**Pitch-change mechanisms**

| Mechanism | Principle | Notes |
| --- | --- | --- |
| Scissor (lazy-tong) linkage | Pivoted links scale pitch uniformly | Compact, simple; accuracy depends on joint clearances |
| Cam-slot or guide-rail plate | Each station follows a slot | Repeatable, rigid; fixed to one pitch pair |
| Pneumatic stepped spreaders | Cylinders with stops set discrete pitches | Low cost; limited to preset positions |
| Servo-driven spreading axis | Programmable pitch | Flexible across molds; higher cost and mass |
| Rotary indexing | Rotates stations between layouts | Used when row and column patterns change between pick and place |

[Inference] Pitch-change accuracy is limited by cumulative joint clearance across many stations, so long linkages may need guides or secondary locating features at the deposit point.

#### Handling Large Arrays and Trays

Cycles needed to fill a tray or rack:

$$N_{cycles}=\left\lceil\frac{N_{tray}}{n_{pick}}\right\rceil$$

where $N_{tray}$ is the number of positions and $n_{pick}$ is the number of parts placed per cycle.

**Example**

A 384-position tray, with a 2 by 48 stack mold (96 parts per cycle):

$$N_{cycles}=\left\lceil\frac{384}{96}\right\rceil=4\ \text{cycles per tray}$$

**Output:** The robot fills one tray every four cycles, so the downstream tray exchange (swap, stack, or conveyor index) must complete within the time of one cycle in parallel with filling. Plan buffer positions so tray changes do not stop the robot.

---

### Mass, Moment, and Stiffness for Large Tools

Large tools add mass quickly. Tool mass estimate:

$$m_{EOAT}\approx n\,m_{station}+m_{frame}+m_{plumbing}+m_{coupling}$$

and the payload check:

$$m_{EOAT}+n\,m_{part}\le m_{rated}$$

**Example (dual-gap fork tool for a 2 by 16 stack mold)**

Per level: 16 stations at 0.12 kg each, plus a 1.8 kg plate:

$$m_{level}=16\times 0.12+1.8=3.72\ \text{kg}$$

Two levels: $2\times 3.72=7.44\ \text{kg}$. Add 2.0 kg for the connecting beam and quick-change coupling:

$$m_{EOAT}=7.44+2.0=9.44\ \text{kg}$$

With 32 parts of 15 g each:

$$m_{total}=9.44+32\times 0.015=9.92\ \text{kg}$$

**Output:** About 9.9 kg total. Compare this value against the robot's rated payload and, more importantly, its **moment and inertia limits** at the actual center-of-mass offset. [Inference] Rules of thumb that keep the tool to a fraction of rated payload vary by manufacturer. Use the robot manufacturer's payload and moment charts.

**Stiffness**

Cantilever deflection of each arm affects cup-to-part alignment:

$$\delta=\frac{F\,L^{3}}{3\,E\,I}$$

**Example**

An aluminum arm of length $L=350\ \text{mm}$, $E=69{,}000\ \text{N/mm}^2$, section 30 mm by 12 mm bending about its thin axis ($I=4320\ \text{mm}^4$), with tip load $F=25\ \text{N}$:

$$\delta=\frac{25\times 350^{3}}{3\times 69{,}000\times 4320}\approx 1.2\ \text{mm}$$

**Output:** About 1.2 mm of deflection, which is too large for tight cup-to-part alignment. Use deeper sections, ribs, carbon fiber, or a shorter span. Because arms in a stack mold must be slim to fit the gap, stiffness-to-weight is a central trade-off.

**Natural frequency** governs settling after fast stops:

$$f_{n}=\frac{1}{2\pi}\sqrt{\frac{3EI}{L^{3}\,m_{eff}}}$$

A low $f_{n}$ means the tool is still vibrating when it should be gripping.

---

### Vacuum and Pneumatic Circuit Design for High Station Counts

- **Zoning:** Group stations into zones (for example, per row or per four cavities), each with its own vacuum supply, check valve, and pressure sensor. One failed cup should not collapse the whole tool.
- **Manifold sizing:** Total internal volume affects evacuation time:

$$t_{evac}\approx\frac{V}{Q}\ln\!\left(\frac{p_{0}}{p_{t}}\right)$$

[Inference] This is a lower bound, because real vacuum generators lose flow capacity as vacuum deepens.

- **Generator placement:** Local generators shorten response time but add mass and exhaust. Remote pumps reduce tool mass but lengthen lines.
- **Blow-off:** Timed air pulses release light parts quickly. Distribute blow-off air evenly so parts do not scatter.
- **Hose management:** Large tools carry many lines. Use bundled, flexible, abrasion-resistant routing, away from the hot center section and pinch points.
- **Fail-safe behavior:** Define what happens on loss of air or vacuum, using check valves and reservoirs so parts are not dropped into the mold.

---

### Sensing, Traceability, and Interlocks

**Part-present sensing**

Every cavity on every level must be confirmed before the mold area is declared free:

$$\text{ALL OK}=\bigwedge_{l=1}^{L}\ \bigwedge_{c=1}^{n}\ \text{present}_{l,c}$$

where $L$ is the number of levels and $n$ is the cavities per level.

| Sensing Method | Resolution | Notes |
| --- | --- | --- |
| Vacuum pressure per zone | Zone-level | Cheap; cannot identify which cavity failed |
| Vacuum pressure per cup | Cavity-level | More sensors, more wiring; precise diagnostics |
| Fiber-optic or proximity per station | Cavity-level | Direct presence detection; sensitive to alignment and contamination |
| Vision after take-out | Cavity-level, plus quality | Checks presence, orientation, and defects; adds cycle time or needs a downstream station |
| Weight check | Batch-level | Detects short shots and missing parts in aggregate |

**Cavity identification**

| Scheme | Description |
| --- | --- |
| **Position-based tracking** | Preserve cavity order through the tool, deposit sequence, and tray position, so each tray slot maps to a known cavity and level |
| **Cavity-coded parts** | Molded-in cavity numbers or marks read by vision |
| **Separated lots by level** | Level 1 and level 2 parts go to separate trays or conveyors, helping isolate level-specific defects |
| **Reject by cavity** | Vision or sensors flag a specific cavity, and the robot diverts just that part |

[Inference] Traceability requirements depend on customer and regulatory demands, and are especially strict for medical and automotive parts.

**Interlocks**

- **Mold-area-free** must be signaled only after **both gaps** are clear and all required holds are confirmed.
- **Level-specific diagnostics** should log which level and cavity failed.
- **Retry policy:** Retries may be allowed in some processes, but repeated failures stop the machine.
- **Release verification:** Confirm that parts left the tool at the deposit position.

Machine-robot interfaces commonly follow **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, or **SPI AN-102**. [Inference] Stack molds may require extra or machine-specific signals (for example, center-section position or per-level ejector status). Signal assignments vary by standard version and machine builder, so confirm against the interface manual.

---

### Handling After Take-Out

- **Stacking and nesting:** Thin-wall parts such as cups and lids may be nested directly by the robot. Provide separation (stackers, spacers) to avoid blocking, which is sticking caused by warm parts or static.
- **Conveyor deposit:** Match deposit speed and pitch to the conveyor. Use a spread (pitch-change) to match conveyor lane spacing.
- **Counting and packing:** In-line counters, tray loaders, and box fillers consume parts at a fixed rate. Buffering absorbs the burst from a high-cavity cycle.
- **Cooling:** Parts from two levels may arrive at different temperatures. Provide post-mold cooling or air blowers if needed.
- **IML and insert handling:** Stack molds with in-mold labeling often use dual-function tools that load labels or inserts on each face while unloading finished parts. Both gaps must fit unload and load sides, and placement accuracy applies to every cavity.
- **Reject segregation:** Place rejected parts into a labeled reject bin, per cavity or per level, so quality data stays meaningful.

---

### Safety Considerations

- **Mold protection:** A part left in either gap, or a loaded insert or label out of place, can crush a cavity on closing. With two gaps and many cavities, the chance of an unnoticed miss rises, so presence checking must be thorough.
- **Center section hazards:** The moving center section creates additional crush zones, and it may be hot. Guarding and procedures should address both gaps.
- **Dual-arm tool:** Both arms are inside the mold at once, so any robot fault must retract both safely. Verify that safe retraction paths exist for both gaps.
- **Stored energy:** Loss of air or power can drop parts or move the tool. Define fail-safe states for grippers and vacuum.
- **Heavy tool:** A large tool carries more inertia, so a stop or collision generates higher forces. Verify stopping distances and speed limits.
- **Pinch points:** Between arms and center section, between the tool and ejectors, at pitch-change mechanisms, and at rotating heads.
- **Applicable standards (verify current editions):** ISO 10218-1/-2, ISO 13849-1, ISO 20430, ANSI/PMMI B151.1, and ISO 4414 for pneumatics.

---

### Design Workflow

1. **Collect inputs:** part geometry and cosmetic zones, mold layout (levels, cavity pitch, ejector map), center section position when open, gap size $D$, machine and robot data, target cycle time, downstream packaging pitch.
2. **Choose the take-out strategy:** dual-gap parallel, sequential, two robots, side-entry, or drop removal.
3. **Select the holding method per part:** vacuum, mechanical, or combination, with zoned circuits.
4. **Size holding force and sensing:** use the force formulas with derating, and define presence verification per cavity or zone.
5. **Design the frame:** arm spacing, section depth, ribs, and material, checked against the gap and clearance equation.
6. **Plan pitch change** if the downstream pitch differs from the cavity pitch.
7. **Budget mass and moment** against robot payload and moment charts.
8. **Design pneumatic and vacuum circuits** with zoning, check valves, blow-off, and fail-safe states.
9. **Define the sequence and interlocks,** including mold-area-free logic for both gaps.
10. **Prototype and tune:** often with 3D-printed brackets first, then adjust cup positions, timing, and vacuum.
11. **Validate:** long runs, deliberate fault tests (missing part on each level, loss of vacuum, loss of air), and confirmation that the mold cannot close in those cases.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Parts missed on one level only | Ejector timing difference between levels, tool misalignment, level temperature difference | Check ejector timing per level, re-teach tool, tune per-level process |
| Tool collides with center section | Arm spacing wrong, center section stop position shifted | Verify spacing against mold drawing, add position check before entry |
| Arms deflect, cups miss parts | Insufficient stiffness, overloaded tool | Stiffen arms, reduce mass, slow final approach |
| One cup failure causes multiple drops | No zoning or check valves | Add zoned circuits and check valves |
| Pitch-change misalignment at deposit | Linkage clearance, wear, stack-up of tolerances | Add guides or locating pins at deposit, replace worn joints |
| Parts nest or block in stacks | Warm parts, static, poor release | Longer cooling, ionizers, separation features, blow-off tuning |
| Cavity order scrambled in trays | Sequence logic error, pitch mapping error | Verify mapping, add tray-presence and position checks |
| Intermittent presence faults | Sensor misaim, dirty optics, vibration | Re-aim, clean, secure mounting, add shielding |
| Cycle longer than expected | Sequential entry, slow pitch change, slow vacuum build | Overlap motions, switch to parallel entry, shorten lines, upgrade generators |
| Hose snagging or wear | Poor routing, hot center section nearby | Re-route, add drag chain, shield from heat |
| Level-to-level defect differences | Process imbalance between levels | Tune per level, separate lots by level for diagnosis |

---

### Maintenance and Best Practices

- **Inspect arms, joints, and linkages** for wear and looseness, because tolerance stack-up in large tools degrades placement.
- **Replace cups and pads as complete sets** to maintain consistent hold across all stations.
- **Check zone-level vacuum performance** and clean filters, since a slow zone often indicates a leak or clogged line.
- **Verify arm spacing and alignment** after mold changes, center section service, or collisions.
- **Document each setup:** arm spacing, station layout, pitch settings, vacuum levels, timings, and cavity mapping per mold.
- **Use quick-change couplings** with locating pins and keyed fluid connections for repeatable changeovers.
- **Test the safety chain** regularly, including detection of a missing part on each level and loss of air or vacuum.
- **Standardize components** (cups, fittings, brackets, sensors) across tools to reduce spares and training.
- **Review hose and cable condition** frequently, because large tools have many lines and fatigue is common.
- **Trend per-cavity and per-level reject data** to catch developing problems early.

**Conclusion**

Stack mold and multi-cavity handling is a throughput and coordination problem as much as a gripping problem. The stack mold delivers nearly double the output for the same clamp tonnage, but it presents two narrow gaps, a hot and service-dense center section, and the need to remove twice the parts in the same mold-open window. High-cavity molds add large tools, pitch-change mechanisms, and strict ordering requirements. Reliable designs use stiff, light dual-gap or modular tools, zoned and fail-safe vacuum circuits, per-cavity presence verification across all levels before the mold is released to close, and carefully overlapped motion. The tool, mold, downstream packaging, and machine interface should be developed together.

**Related Topics**

- Take-out robot tooling for molded parts
- Dual-function load and unload tooling for IML and inserts
- Hot runner systems and their effect on part removal
- Pitch-change and variable-spacing gripper mechanisms
- Tray, rack, and stacking systems for high-cavity output
- Vacuum zoning, generators, and fail-safe circuit design
- Lightweight EOAT design with carbon fiber and additive manufacturing
- Part-present sensing, vision inspection, and cavity traceability
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Safety design for molding automation under ISO 10218 and ISO 13849