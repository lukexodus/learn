## PCB Design Principles


### Overview

A printed circuit board (PCB) is the electrical and mechanical backbone of nearly every robotic and automation subsystem: motor drivers, sensor interfaces, safety controllers, fieldbus nodes, power distribution boards, and compute carriers. PCB design is the discipline of turning a schematic into a manufacturable physical structure while preserving **signal integrity (SI)**, **power integrity (PI)**, **electromagnetic compatibility (EMC)**, **thermal performance**, **safety/isolation**, and **manufacturability**.

In robotics the board usually sits in a hostile environment: high-current PWM motor switching (tens of kHz, fast dV/dt edges), long cables acting as antennas, vibration and shock, wide temperature swings, and mixed-signal content such as 16-bit encoders or strain-gauge amplifiers placed beside 48 V inverters. Many failures blamed on "software" or "noise" originate in layout decisions.

**Key Points**

- Layout is part of the circuit: parasitic inductance, capacitance, and resistance of copper are real components.
- Every signal current needs a low-impedance **return path**; most SI/EMI problems are return-path problems.
- Decisions made early (stackup, partitioning, connector placement) are the hardest to change later.
- Design for manufacture, assembly, and test (DFM/DFA/DFT) from the first placement, not as a final check.
- Standards (IPC-2221, IPC-2152, IPC-7351, IPC-6012, IPC-A-610, IPC-2581) give shared vocabulary with fabricators and assemblers.

### Design Workflow

```mermaid
flowchart TD
    A[Requirements: power, signals, environment, standards] --> B[Schematic capture + library verification]
    B --> C[Design rules: stackup, net classes, clearances]
    C --> D[Floorplan: partitioning + connector + critical parts placement]
    D --> E[Power and ground distribution]
    E --> F[Critical routing: high speed, differential, analog]
    F --> G[General routing + copper pours + stitching]
    G --> H[DRC / ERC / SI-PI simulation / thermal review]
    H -->|violations| D
    H --> I[Fabrication + assembly outputs: Gerber / ODB++ / IPC-2581, BOM, pick-and-place]
    I --> J[Prototype bring-up + EMC pre-compliance]
    J -->|respin| C
    J --> K[Release to production]
```

### Schematic-to-Layout Foundations

#### Library and Footprint Quality

- Build footprints to **IPC-7351** land-pattern conventions (density levels A/B/C: most, nominal, least protrusion).
- Verify footprints against the manufacturer's datasheet mechanical drawing, not just the part number. Printing the footprint 1:1 on paper and placing the physical part on it is a cheap, effective check.
- Include courtyard, silkscreen polarity marks, pin-1 indicators, and 3D models for mechanical fit checks.
- Specify thermal pads, paste-mask apertures (window-pane patterns for large pads), and solder-mask-defined vs. non-solder-mask-defined (NSMD) pads deliberately.

#### Net Classes and Constraints

Define net classes before routing so the router and DRC enforce intent:

| Net class | Typical constraints |
| --- | --- |
| Power high-current | Wide traces or pours, multiple vias, thermal relief rules |
| Gate drive | Short, tight loop, low inductance, Kelvin source return |
| Analog sensitive | Guarded, away from switching nodes, single-point reference |
| Differential pair | Controlled impedance, length and skew matching |
| High-voltage | Increased creepage/clearance per working voltage |
| General digital | Default width/clearance |

### Layer Stackup

The stackup determines impedance, return paths, crosstalk, EMI, and cost. A well-chosen stackup often resolves more problems than any amount of rerouting.

#### Stackup Principles

- Place every signal layer adjacent to a solid reference plane (ground or power) to provide a tightly coupled return path.
- Keep the stackup symmetric about the center to avoid warpage during reflow (bow and twist).
- Pair power and ground planes closely (thin dielectric) to gain interplane capacitance and lower plane impedance.
- Use layer counts in even numbers; odd counts are generally not cost-effective and risk warpage.
- Keep dielectric thickness and copper weight consistent with the fabricator's available materials, and request the fabricator's own impedance-calculated stackup.

#### Example: 6-Layer Motor Controller Stackup

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="monospace" font-size="12">
<title>6-Layer Motor Controller Stackup (svg_diagram)</title>
<text x="20" y="22" font-weight="bold">6-Layer Stackup (svg_diagram)</text>
<rect x="120" y="40" width="300" height="18" fill="#c97b2a" />
<text x="430" y="54">L1 TOP: signals + power components (1 oz)</text>
<rect x="120" y="58" width="300" height="22" fill="#6b8e4e" />
<text x="430" y="73">Prepreg ~0.11 mm</text>
<rect x="120" y="80" width="300" height="14" fill="#c97b2a" />
<text x="430" y="91">L2 GND plane (1 oz)</text>
<rect x="120" y="94" width="300" height="30" fill="#6b8e4e" />
<text x="430" y="113">Core ~0.30 mm</text>
<rect x="120" y="124" width="300" height="14" fill="#c97b2a" />
<text x="430" y="135">L3 INNER signals (0.5 oz)</text>
<rect x="120" y="138" width="300" height="40" fill="#8fae6b" />
<text x="430" y="162">Core ~0.64 mm (center)</text>
<rect x="120" y="178" width="300" height="14" fill="#c97b2a" />
<text x="430" y="189">L4 INNER power (0.5 oz)</text>
<rect x="120" y="192" width="300" height="30" fill="#6b8e4e" />
<text x="430" y="211">Core ~0.30 mm</text>
<rect x="120" y="222" width="300" height="14" fill="#c97b2a" />
<text x="430" y="233">L5 GND plane (1 oz)</text>
<rect x="120" y="236" width="300" height="22" fill="#6b8e4e" />
<text x="430" y="251">Prepreg ~0.11 mm</text>
<rect x="120" y="258" width="300" height="18" fill="#c97b2a" />
<text x="430" y="272">L6 BOTTOM: signals + components (1 oz)</text>
<text x="20" y="310">Total ~1.6 mm. Dimensions illustrative; confirm with fabricator.</text>
</svg>

Rationale: L1 and L3 reference L2, L6 references L5, and L2/L5 provide continuous ground. L4 carries the power distribution. Inner-layer heavy copper can be substituted (for example 2 oz) on power layers for high-current boards.

### Component Placement

Placement determines roughly 80% of layout quality; routing is largely a consequence.

#### Placement Order

1. **Fixed mechanical items**: connectors, mounting holes, switches, LEDs, heat sinks, board outline, keep-out zones.
2. **Critical circuits**: power stage, crystals and oscillators, high-speed interfaces, sensitive analog front ends.
3. **ICs with their support**: place decoupling capacitors, pull-ups, termination, and feedback networks adjacent to their pins.
4. **Remaining passives and general logic.**

#### Functional Partitioning

Group circuitry into zones so noisy and quiet circuits do not share return paths:

```mermaid
flowchart LR
    subgraph HV[High-power zone]
        P1[Power input + bulk caps]
        P2[Inverter / H-bridge + gate drivers]
        P3[Current sense shunts]
    end
    subgraph ISO[Isolation barrier]
        I1[Digital isolators / isolated DC-DC]
    end
    subgraph LV[Low-voltage logic zone]
        L1[MCU / FPGA / SoC]
        L2[Memory + clocks]
        L3[Fieldbus PHY: CAN / EtherCAT / RS-485]
    end
    subgraph AN[Analog zone]
        A1[ADC + reference]
        A2[Encoder / sensor front end]
    end
    P3 --> A1
    P2 -.gate signals.-> I1
    I1 -.-> L1
    L1 --> L3
    A1 --> L1
    A2 --> L1
```

#### Placement Rules of Thumb

- Place decoupling capacitors so the current loop (capacitor, power pin, ground pin) has the smallest possible area, with the smallest-value capacitor nearest the pin.
- Keep connectors on one or two board edges to localize cable-borne noise, and put filters (ferrite, common-mode choke, TVS) right at the connector.
- Place switching regulators' input capacitor, switch node, inductor, and diode/synchronous FET in a compact cell; keep the switch node copper small because it radiates.
- Orient polarized parts consistently, and align components on a grid to ease assembly inspection and machine placement.
- Keep tall components and heat-generating parts away from heat-sensitive parts (electrolytics, precision references, temperature sensors).
- Leave clearance for pick-and-place nozzles and rework, typically at least 0.25 mm between courtyards for small passives (follow the assembler's rules).

### Routing Principles

#### Trace Geometry

- Use 45° or arc corners rather than 90° bends for high-frequency signals and to reduce acid traps; at modest frequencies the electrical effect of a right-angle bend is small, but the mechanical/DFM preference remains.
- Keep traces as short and direct as possible, and minimize layer changes on critical nets.
- Use teardrops at pad-trace junctions and via-trace junctions to improve mechanical robustness under vibration and thermal cycling.
- Avoid stubs on high-speed buses; if a via transitions layers, consider back-drilling or blind/buried vias at very high speeds.

#### Return Path Management

High-frequency return current flows directly beneath the signal trace on the adjacent plane, following the path of least **impedance** (inductance), not least resistance.

- Never route a fast signal across a **split or slot** in its reference plane; the return current must detour, creating a large loop that radiates and couples.
- When a signal changes reference planes through a via, place a **stitching via** (ground via) adjacent to the signal via to give the return current a short path.
- Keep analog and digital ground as a single continuous plane in most modern designs; achieve isolation by placement and routing discipline, not by cutting the plane (except across deliberate galvanic isolation barriers).

#### Crosstalk Control

Crosstalk is coupling between adjacent traces through mutual capacitance and mutual inductance. Mitigation:

- Increase spacing: the **3W rule** (center-to-center spacing of at least 3× trace width) reduces coupling substantially; 5W–10W is used for sensitive nets.
- Reduce parallel run lengths; route adjacent layers orthogonally.
- Reduce dielectric height to the reference plane (tighter coupling to the plane lowers coupling to neighbors).
- Insert a grounded guard trace stitched with vias at regular spacing, noting that a poorly stitched guard can make crosstalk worse.

#### Differential Pairs

- Route pair members together with constant spacing and width, and on the same layer.
- Match lengths within the interface's skew budget (intra-pair skew), and match across lanes where required (inter-pair skew).
- Place length-matching meanders (serpentines) close to the source of the mismatch, and keep meander spacing at least 3-4× the trace width to limit self-coupling.
- Maintain a continuous reference plane beneath both traces; use symmetric vias and AC-coupling capacitors placed symmetrically.
- Examples in robotics: CAN / CAN-FD (100-120 Ω differential with common-mode choke), RS-485, EtherCAT/Ethernet (100 Ω differential with magnetics), USB (90 Ω), LVDS camera links, MIPI CSI-2 for vision (100 Ω differential).

### Controlled Impedance

A trace over a reference plane behaves as a transmission line with characteristic impedance $Z_0$. Mismatches at terminations cause reflections whenever the trace is electrically long.

The reflection coefficient at a load is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

A commonly used approximation for surface microstrip impedance (valid for roughly $0.1 < w/h < 2.0$ and $1 < \epsilon_r < 15$) is:

$$Z_0 \approx \frac{87}{\sqrt{\epsilon_r + 1.41}} \ln\left(\frac{5.98\,h}{0.8\,w + t}\right)$$

where $h$ is dielectric height to the reference plane, $w$ is trace width, $t$ is copper thickness, and $\epsilon_r$ is the dielectric constant.

**Example**

For FR-4 with $\epsilon_r \approx 4.3$, $h = 0.2\,\text{mm}$, $t = 0.035\,\text{mm}$ (1 oz), solving for $Z_0 = 50\,\Omega$ gives $w \approx 0.33\,\text{mm}$.

**Conclusion**: This is a first-pass estimate only. Real values depend on solder mask, etch factor (trapezoidal cross-section), the resin-content-dependent $\epsilon_r$, and frequency. Use a 2D field solver or the fabricator's impedance calculator and specify target impedance and tolerance (commonly ±10%) on the fabrication notes.

#### When Is a Trace "Electrically Long"?

A common guideline treats a trace as a transmission line requiring termination when its delay exceeds about one-sixth to one-tenth of the signal rise time $t_r$:

$$\ell_{crit} \approx \frac{t_r \cdot v_p}{6}, \qquad v_p = \frac{c}{\sqrt{\epsilon_{eff}}}$$

The signal's knee frequency is approximated by:

$$f_{knee} \approx \frac{0.35}{t_r}$$

Fast edges matter more than clock frequency: a 1 MHz signal with a 1 ns edge still has content to hundreds of MHz.

#### Termination Strategies

| Strategy | Use case | Notes |
| --- | --- | --- |
| Series (source) | Point-to-point, single driver | Resistor near driver ≈ $Z_0 - R_{out}$ |
| Parallel (end) | Point-to-point, multidrop ends | Dissipates DC power |
| AC termination | Reduce DC power | Series RC at load |
| Differential | LVDS, CAN, RS-485 | Resistor across the pair at the end(s) |

### Power Integrity

#### Power Distribution Network (PDN)

The PDN must supply transient currents with minimal voltage deviation. The **target impedance** is:

$$Z_{target} = \frac{\Delta V_{allowed}}{\Delta I_{transient}}$$

**Example**

A 3.3 V MCU rail allows ±5% ripple (≈ 165 mV peak deviation), but a tighter design budget of 50 mV is chosen. With a 2 A transient load step: $Z_{target} = 0.05 / 2 = 25\,\text{m}\Omega$. The PDN (regulator, bulk capacitors, ceramic capacitors, plane capacitance) must stay below this impedance across the relevant frequency band.

#### Decoupling Strategy

- **Bulk capacitors** (electrolytic/polymer/tantalum, 10-470 µF) handle low-frequency demand near regulators and connectors.
- **Mid-value ceramics** (1-10 µF) bridge the mid-band.
- **Small ceramics** (10-100 nF, 0402/0201) sit immediately at IC power pins for high-frequency demand.
- Keep capacitor loops short: connect pad directly to plane vias, place vias at the capacitor pads (or in the pads where the fabricator supports via-in-pad), and avoid long thin traces to the capacitor.
- Beware **anti-resonance** peaks between capacitors of different values and DC-bias derating of ceramics (an X5R 10 µF capacitor may lose more than half its capacitance at rated DC bias).

#### Via Inductance

A via adds inductance that dominates decoupling effectiveness at high frequency. An approximation:

$$L_{via} \approx 5.08\,h\left[\ln\left(\frac{4h}{d}\right) + 1\right]\ \text{nH}$$

with $h$ (via length) and $d$ (via diameter) in inches.

**Example**

For $h = 0.062\,\text{in}$ (1.6 mm) and $d = 0.012\,\text{in}$ (0.3 mm): $L_{via} \approx 1.27\,\text{nH}$. At 100 MHz, the reactance is $X_L = 2\pi f L \approx 0.8\,\Omega$, which is significant against a milliohm-level target. Use multiple vias in parallel and place capacitors on the layer closest to the plane.

#### Current-Carrying Capacity of Traces

The IPC-2221 empirical relation for temperature rise:

$$I = k \cdot \Delta T^{0.44} \cdot A^{0.725}$$

with $I$ in amperes, $\Delta T$ in °C, cross-sectional area $A$ in mil², and $k = 0.048$ for external layers or $0.024$ for internal layers. IPC-2152 supersedes the IPC-2221 charts with data that accounts for plane proximity and board thermal conductivity, so treat IPC-2221 as conservative for outer layers and optimistic for inner layers.

**Example**

Required: 10 A on an external 1 oz layer with a 20 °C rise. Solving gives $A \approx 256\,\text{mil}^2$. With 1 oz copper (≈ 1.378 mil thick), width ≈ 186 mil ≈ 4.7 mm.

**Conclusion**: In practice, use copper pours, multiple layers stitched with many vias, and thermal simulation rather than relying on a narrow trace. Account for connector and via current limits, and apply derating for ambient temperature and enclosure airflow.

#### Via Current and Stitching

- A standard 0.3 mm plated via typically handles on the order of 1 A with modest rise [Inference: depends on plating thickness, board thickness, and thermal environment]; use arrays of vias for power transitions.
- For high-current layer transitions use via arrays with pitch that does not perforate the copper into a slot-like weakness.

### Grounding

#### Principles

- Use a **solid ground plane** as the primary return and reference; avoid "ground traces."
- Partition by **current flow**, not by splitting planes: keep high-current switching returns away from analog reference returns through placement.
- In motor-drive boards, use a **star or Kelvin connection** for the current-sense shunt: sense traces connect directly to the shunt pads as a differential pair, not via the power return.
- For gate drivers, keep the loop (driver output, gate resistor, MOSFET gate, MOSFET source, driver return) small, and connect the driver return to the **Kelvin source** pin when available.

#### Galvanic Isolation

- Safety and noise isolation (digital isolators, isolated DC-DC converters, optocouplers, isolated gate drivers) require a physical **isolation barrier** with no copper, planes, or components crossing it except the isolator itself.
- Observe **creepage** (surface distance) and **clearance** (air distance) per the applicable standard (for example IEC 60664-1, IEC 61010-1, IEC 62368-1, or IEC 61800-5-1 for adjustable-speed drives), using working voltage, pollution degree, material group (CTI), and overvoltage category.
- Use slots or milled cutouts in the board to increase creepage when space is limited.
- Place a **Y-capacitor** between isolated and non-isolated grounds only where the safety analysis permits; it provides a return path for common-mode noise at the cost of leakage current.

### Mixed-Signal and Analog Layout

- Put the ADC and its reference and analog inputs over a clean, unbroken ground area; route digital lines away from analog inputs and never underneath the analog section.
- Use differential routing, RC anti-alias filters near the ADC pin, and keep reference decoupling tight to the reference pin.
- Orient sensitive traces orthogonally to noisy ones on adjacent layers.
- For high-impedance nodes (electrometer amplifiers, pH probes, piezo sensors), use **guard rings** driven to the node's potential and consider slotting or cleaning to reduce leakage; contaminants and flux residues create leakage currents.
- Avoid thermocouple-like effects: dissimilar metals and temperature gradients near precision amplifiers produce microvolt-level offsets.
- Place precision references away from heat sources and mechanical stress (stress from board flexing shifts reference output; consider slots to isolate).

### Power Electronics and Motor-Drive Layout

#### Hot Loops

The most critical loop in a switching stage is the **commutation loop**: input capacitor, high-side switch, low-side switch, back to the capacitor. Its parasitic inductance $L_{loop}$ causes voltage overshoot:

$$V_{spike} = L_{loop} \frac{di}{dt}$$

**Example**

A 20 nH loop with a 2 A/ns turn-off ($2\times10^{9}$ A/s) produces $V_{spike} = 20\times10^{-9} \times 2\times10^{9} = 40\,\text{V}$, which can exceed the device rating on a 48 V bus. Reduce loop area, place ceramic capacitors directly at the half-bridge, and use a tightly coupled return plane on the adjacent layer to cancel magnetic field (a mirror current in the plane beneath the loop).

#### Practices

- Use the adjacent inner layer as a return plane directly under the power loop to reduce inductance through field cancellation.
- Keep the switch-node copper area small to limit capacitively coupled noise (dV/dt), and do not route sensitive signals beneath it.
- Add snubbers or gate resistors (with optional separate turn-on and turn-off paths) near the devices, tuned with measurement.
- Use thermal vias under exposed pads (typically an array with 0.3 mm drill at 1.0-1.2 mm pitch), spread heat through copper planes, and consider **metal-core (IMS) boards** or **heavy copper (3-6 oz)** for power stages.
- Route phase outputs to terminals with wide copper or bus bars; avoid narrow necks.

### Thermal Design

The steady-state junction temperature follows:

$$T_J = T_A + P_D \left(\theta_{JC} + \theta_{CB} + \theta_{BA}\right)$$

where $P_D$ is dissipated power and the $\theta$ terms are thermal resistances (junction to case, case to board, board to ambient).

- Spread heat with copper area on multiple layers connected by thermal vias.
- Use thermal relief spokes on through-hole pads for solderability, but solid connections on power pads that need current capacity [check assembler capability].
- Separate hot parts (regulators, drivers, FETs) from temperature-sensitive parts (electrolytic capacitors, sensors, crystals).
- Verify with a thermal simulation and thermal-camera testing on the prototype; validate at the maximum specified ambient temperature.

### EMI/EMC Design

Sources in robotics boards: PWM switching edges, switching regulators, clocks and memory buses, cable-driven common-mode currents.

**Core mitigation techniques**

- Minimize current loop areas (radiated emissions scale roughly with loop area × current × frequency²).
- Keep signal edges as slow as the application permits (slew-rate control, series resistors, gate resistors).
- Filter every cable entry: common-mode chokes, ferrite beads, feed-through capacitors, TVS diodes for ESD/EFT/surge.
- Place ESD protection devices **at** the connector, with a short low-inductance path to chassis/ground, before the signal reaches the rest of the circuit.
- Connect cable shields to chassis at the connector with a 360° low-impedance termination; decide deliberately between chassis ground and signal ground connections.
- Stitch ground planes at board edges and around high-speed regions with vias (spacing ≤ λ/20 of the highest frequency of concern).
- Keep high-speed traces inside the board edge (the **20H rule** suggests pulling power planes back from edges to reduce fringing; its benefit is debated and depends on the design [Unverified]).
- Shield cans or partitioned shielding for RF modules and sensitive analog sections.

Plan for pre-compliance scans (near-field probing, LISN-based conducted emissions) early, and design test points and footprints for filter components that can be populated or tuned later.

### Safety, Reliability, and Environment

- **Conformal coating** and underfill protect against humidity, dust, and vibration (mask connector and test points).
- Use **tie-bars/fillets**, corner adhesive, or staking for heavy components under vibration.
- Avoid placing vias or traces where they can be damaged by depaneling (keep traces away from board edges and V-score/tab locations).
- Choose materials by temperature: standard FR-4 Tg ≈ 130-140 °C, high-Tg FR-4 ≥ 170 °C; consider polyimide for extreme ranges, and flex or rigid-flex for articulated joints and cable-free interconnects.
- For functional-safety products (ISO 13849, IEC 61508), document fault-tolerant design: independent channels physically separated, common-cause considerations, and diagnostic coverage. Layout affects common-cause failure (for example, a solder bridge affecting two redundant channels).
- Reliability factors: thermal cycling (CTE mismatch causing solder fatigue), via barrel cracking (keep aspect ratios within fabricator limits, commonly ≤ 8:1 to 10:1), conductive anodic filament (CAF) risk at tight hole-to-hole spacing in humid environments.

### Rigid-Flex and Flex Considerations

- Keep traces perpendicular to bend lines and use curved routing through the bend zone.
- Avoid vias and pads in dynamic bend regions, and stagger traces on adjacent layers (do not stack them like an I-beam).
- Use rolled-annealed copper for dynamic flex and hatched ground planes to maintain flexibility.
- Define minimum bend radius (commonly ≥ 10× thickness for static, ≥ 20× or more for dynamic applications; confirm with the fabricator).

### Design for Manufacturing, Assembly, and Test

#### DFM (Fabrication)

| Parameter | Typical starting guidance |
| --- | --- |
| Minimum trace/space | 0.1-0.15 mm (4-6 mil) standard; finer costs more |
| Minimum drill | 0.2-0.3 mm standard mechanical |
| Annular ring | ≥ 0.125 mm (5 mil) preferred |
| Copper-to-edge | ≥ 0.25-0.5 mm |
| Solder mask dam | ≥ 0.1 mm between pads |
| Aspect ratio (board thickness : drill) | ≤ 8:1 to 10:1 |

Values vary by fabricator and class; use the fabricator's published capability sheet as authoritative. Use **IPC Class 2** for general industrial and **Class 3** for high-reliability (safety, aerospace, medical).

#### Surface Finish

| Finish | Strengths | Cautions |
| --- | --- | --- |
| HASL / lead-free HASL | Low cost, robust | Uneven surface for fine pitch |
| ENIG | Flat, fine-pitch friendly, long shelf life | "Black pad" risk, higher cost |
| ENEPIG | Good for wire bonding and soldering | Cost |
| OSP | Low cost, flat | Shorter shelf life, limited reflow cycles |
| Immersion silver/tin | Flat, good for high-frequency | Handling/tarnish sensitivity |

#### DFA (Assembly)

- Place components on one side where feasible to reduce assembly cost; heavy or large parts on the top side.
- Provide **fiducials** (global and local for fine-pitch), tooling holes, and panel rails.
- Specify panelization (V-score vs. tab-route) and keep components clear of depanelization stress.
- Follow consistent orientation for passives and ICs to minimize tombstoning; balance thermal pads and traces on both ends of small passives.
- Choose solder paste stencil thickness (commonly 0.10-0.13 mm) appropriate for the finest pitch component.

#### DFT (Test)

- Provide test points on key nets (power rails, clocks, reset, communication lines); 1.0-1.27 mm pads for bed-of-nails fixtures, or pogo-pin-friendly locations.
- Include **JTAG/SWD** headers or pads, boundary-scan chains, and UART/debug consoles.
- Add current-measurement jumpers or shunts for power profiling.
- Plan for **ICT** (in-circuit test) or flying probe access, and **functional test** fixtures for production.

### Output and Documentation

A complete release package typically contains:

- Fabrication data: Gerber X2 or ODB++ or IPC-2581, NC drill files, netlist (IPC-356) for electrical test.
- Fabrication drawing: stackup, materials, finish, impedance requirements and tolerance, IPC class, drill chart, board outline, panel requirements.
- Assembly data: BOM with manufacturer part numbers and approved alternates, pick-and-place (centroid) file, assembly drawings, polarity and special instructions.
- Design review records, DRC reports, SI/PI simulation results, and revision history under version control.

### Design Review Checklist

```mermaid
flowchart TD
    A[Schematic review: ratings, derating, protection] --> B[Footprint and pinout verification]
    B --> C[Stackup and impedance confirmed with fabricator]
    C --> D[Placement review: loops, partitions, connectors, thermal]
    D --> E[Routing review: return paths, plane splits, crosstalk]
    E --> F[Power review: PDN impedance, trace/via current, decoupling]
    F --> G[Safety review: creepage, clearance, isolation]
    G --> H[DFM/DFA/DFT checks + fabricator DFM report]
    H --> I[Release]
```

**Checklist highlights**

- Every net routed, no unintended antennas or floating copper; DRC clean with no waived errors without justification.
- No signals cross plane splits; all layer transitions of fast signals have nearby return vias.
- Decoupling placed and connected per the IC datasheet; bulk capacitors on all power entries.
- Connector pinouts verified against mating cable or board (mirror-image errors are common).
- Thermal pad vias and stencil apertures reviewed; hot components within thermal budget.
- Reset, boot-mode, and configuration straps correct; debug access available.
- Silkscreen legible, nonoverlapping pads, with revision, part number, and polarity marks.
- Test points accessible after assembly (including with enclosure and heat sinks in place).

### Worked Example: 48 V Brushless Motor Driver Board

**Requirements**: 48 V bus, 20 A continuous phase current, FOC control with 20 kHz PWM, isolated CAN-FD, dual magnetic encoder, STO (safe torque off) safety input.

**Architecture decisions**

1. **Stackup**: 6 layers (2 oz outer and inner power layers, 1 oz for signal/ground reference); L2 and L5 as solid grounds beneath the power stage and logic.
2. **Partitioning**: power stage on one side of the board, control logic and MCU on the opposite end, isolated CAN transceiver at the edge with an isolation gap and milled slot. Encoder connector and ADC front end located away from the switch nodes.
3. **Power stage**: three half-bridges with ceramic input capacitors immediately adjacent, bulk electrolytics nearby; commutation loops kept on top layer with return on L2; gate drivers placed within a few millimetres of the MOSFET gates with Kelvin source returns.
4. **Current sensing**: low-side shunts with Kelvin sense traces routed as a tight differential pair to amplifiers located close to the ADC, with RC filtering.
5. **Protection**: TVS at the power input, reverse-polarity FET, pre-charge/inrush circuit, hardware overcurrent comparators routed directly to the gate driver disable inputs (independent of firmware).
6. **Thermal**: thermal vias under MOSFET pads to inner copper and bottom-side heat spreader, NTC sensor placed near the hottest FET.
7. **EMC**: common-mode choke and Y-capacitors on CAN, input LC filter on the bus, shield connection at the connector, stitching vias around the power stage, slew-rate-tuned gate resistors.
8. **Safety (STO)**: dual-channel STO circuits physically separated with distinct routing to limit common-cause faults; creepage and clearance checked against the applicable drive standard.

**Output**: The design meets the structural requirements for first-pass prototyping; EMC compliance and thermal margins still require validation by measurement, because simulation cannot capture every parasitic and enclosure effect.

### Common Pitfalls

- Routing a high-speed signal across a plane split or over a reference-plane void.
- Decoupling capacitors placed with long traces or a single shared via.
- Treating "analog ground" and "digital ground" as separate copper islands without a deliberate single connection.
- Ignoring DC-bias derating of ceramic capacitors and voltage derating in general.
- Undersized footprints for connectors and thermal pads; wrong pin-1 orientation.
- Neglecting return current of the high-current path, causing ground bounce that corrupts analog measurements.
- Late consideration of manufacturing (for example, minimum mask dam or via-in-pad needs) leading to respins.
- Test points blocked by heat sinks or enclosures.
- Assuming simulation or rules of thumb replace measurement; validate behavior on hardware and note that results may vary with components, materials, and assembly.

### Tools and Standards

- **EDA tools**: KiCad, Altium Designer, Cadence Allegro/OrCAD, Siemens Xpedition/PADS, Autodesk Fusion/EAGLE.
- **Simulation**: SI/PI field solvers and circuit simulators (for example HyperLynx, Ansys SIwave, Cadence Sigrity, openEMS), thermal solvers, SPICE for circuit behavior.
- **Standards**: IPC-2221 (generic design), IPC-2152 (current capacity), IPC-2141/IPC-2251 (controlled impedance/high-speed), IPC-7351 (land patterns), IPC-6012 (rigid board qualification), IPC-A-600/A-610 (acceptability), IPC-2581 and ODB++ (data exchange), IEC 60664-1 and IEC 61800-5-1 (insulation coordination/drive safety), CISPR 11/32 and IEC 61000-4-x (EMC emissions/immunity).

### Related Topics

- High-Speed Digital Design and Signal Integrity Simulation
- Power Distribution Network Analysis
- Motor Drive and Gate Driver Design
- EMC Compliance Testing and Mitigation
- Thermal Management and Heat Sink Design
- Rigid-Flex and Flexible Circuit Design
- Functional Safety Hardware Architecture (ISO 13849, IEC 61508)
- Design for Manufacturing, Assembly, and Test Processes
- Isolation, Creepage, and Clearance Design
- Sensor Interface and Precision Analog Front-End Design