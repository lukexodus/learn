## Cell, Module and Pack Design


### Overview

A battery pack is a hierarchical electromechanical system. **Cells** provide the electrochemical energy storage. **Modules** group cells into manageable, serviceable, and testable building blocks. The **pack** integrates modules with structure, busbars, thermal management, the battery management system (BMS), contactors, fuses, connectors, sensors, and an enclosure into a product that meets electrical, mechanical, thermal, safety, and regulatory requirements.

Pack design is the translation of a mission profile (energy, power, voltage, life, environment) into a physical architecture. A poorly designed pack can waste most of a good cell's capability: uneven current sharing, thermal gradients, high interconnect resistance, weak welds, or inadequate venting paths all reduce usable energy, shorten life, and raise safety risk.

In robotics and automation, packs power AMRs, AGVs, mobile manipulators, legged robots, UAVs, and exoskeletons. They are subject to vibration, shock, frequent fast charging, pulsed loads, regenerative braking, and close proximity to people, so mechanical robustness and safety architecture are primary design drivers, not afterthoughts.

**Key Points**

- Pack design proceeds top-down from requirements (voltage, energy, power, life, safety) to architecture (series/parallel configuration, module partitioning), then bottom-up through cell selection, interconnects, thermal design, and validation.
- Series count sets voltage; parallel count sets capacity and current capability. Both are limited by the cell's ratings and by the load's voltage window.
- Interconnect resistance, current distribution, and thermal uniformity determine how closely the pack approaches the cell's ideal performance.
- Pack-level gravimetric and volumetric energy density are substantially lower than cell-level values because of structure, cooling, electronics, and safety features. [Inference: overhead is commonly 20-40% by mass but varies widely with design.]
- Safety is designed in through layered protection: cell selection, fusing, propagation resistance, venting, BMS cutoffs, and enclosure design.
- Design for manufacturing, service, and end-of-life (assembly method, repairability, recycling) should be considered from the first architecture sketch.

### Hierarchy and Terminology

```mermaid
flowchart TD
    C[Cell: single electrochemical unit] --> M[Module: group of cells in series/parallel with sensing, structure, cooling interface]
    M --> P[Pack: modules + BMS + contactors + fuses + thermal system + enclosure + connectors]
    P --> S[System: pack + charger + load + vehicle/robot integration]
    B[BMS: monitoring, balancing, protection, communication] -.monitors.-> C
    B -.controls.-> P
```

| Level | Contents | Main design concerns |
| --- | --- | --- |
| Cell | Electrodes, separator, electrolyte, casing, terminals, vent | Chemistry, format, ratings, tolerances, safety features |
| Sub-assembly / cell group | Parallel-connected cells (a "parallel block" or "brick") | Current sharing, fusing, weld quality, cell matching |
| Module | Series-connected groups, busbars, frame, sensing harness, thermal interface | Mechanical integrity, thermal uniformity, service unit |
| Pack | Modules, main contactors, pre-charge circuit, fuse, current sensor, BMS, enclosure, cooling | Safety, electrical integration, environmental protection |
| System | Pack, charger, DC/DC, loads, robot chassis | Energy management, communications, functional safety |

### Requirements and Top-Level Architecture

#### Electrical Sizing

The configuration is written $N_s\text{S}\,N_p\text{P}$. Nominal pack values are:

$$V_{pack} = N_s\,V_{cell}, \qquad Q_{pack} = N_p\,Q_{cell}, \qquad E_{pack} = N_s\,N_p\,V_{cell}\,Q_{cell}$$

The pack voltage must stay within the load's window across the full state-of-charge range and under load sag:

$$N_s\,V_{cell,max} \le V_{bus,max}, \qquad N_s\,V_{cell,min} - I_{peak}R_{pack} \ge V_{bus,min}$$

**Example**

A drive system accepts 36 to 60 V. Using a 21700 NMC cell (nominal 3.6 V, 4.2 V max, 3.0 V min):

- $N_s = 13$ gives a maximum of $13 \times 4.2 = 54.6\ \text{V}$ and a minimum of $13 \times 3.0 = 39\ \text{V}$, inside the window with headroom for sag.
- $N_s = 14$ gives a maximum of $58.8\ \text{V}$, leaving only 1.2 V of margin below the 60 V limit, which is too tight for regenerative overshoot.

With 5 Ah cells and a 2.0 kWh target: nominal voltage $13 \times 3.6 = 46.8\ \text{V}$, required capacity $2000/46.8 \approx 42.7\ \text{Ah}$, so $N_p = \lceil 42.7/5 \rceil = 9$. The pack is 13S9P (117 cells), with $E = 13 \times 9 \times 3.6 \times 5 = 2106\ \text{Wh}$.

**Conclusion**: Choose $N_s$ from the voltage window first, then $N_p$ from energy and current requirements, then verify power capability and thermal limits.

#### Current Capability Check

Per-cell current at peak load is:

$$I_{cell} = \frac{I_{peak}}{N_p}$$

and must not exceed the cell's continuous and pulse ratings (derated for temperature and end-of-life).

**Example**

For the 13S9P pack with a 30 A continuous and 60 A peak load (10 s): per-cell continuous current is $30/9 = 3.3\ \text{A}$ (0.67C) and peak is $60/9 = 6.7\ \text{A}$ (1.3C), comfortably inside typical 21700 NMC ratings (for example 10-15 A continuous for power-class cells). Energy-class cells with lower rating (for example 5-8 A) remain acceptable but with less margin at low temperature. [Inference: verify against the specific datasheet.]

#### Derating and Margins

Apply margins for:

- Capacity fade (end-of-life capacity, commonly 80% of initial).
- Resistance growth (often 1.5-2× at end of life).
- Cold operation (capacity and power reduced).
- Manufacturing tolerance in cell capacity and resistance.
- Usable state-of-charge window (for example 5-95%).

#### Series Versus Parallel Trade-Offs

| Choice | Advantages | Disadvantages |
| --- | --- | --- |
| Higher $N_s$ (higher voltage) | Lower current for the same power, smaller conductors and lower $I^2R$ loss | More cells to monitor and balance, higher shock hazard, more stringent insulation and creepage, more complex BMS |
| Higher $N_p$ | Higher capacity and current capability, natural averaging of cell variation within a group, fewer sense channels | More cells in parallel means a single-cell internal short can be fed by the other cells in the group, need for per-cell fusing or careful design; more welds |
| Fewer, larger cells | Fewer connections, simpler assembly, better volumetric efficiency | Larger energy per cell increases the consequence of a single-cell failure; thermal gradients inside cells |
| Many small cells | Granular failure, good cooling surface per energy, flexibility in shape | More interconnects and potential failure points, more assembly effort |

**Safe voltage classes**: systems below about 60 V DC are commonly treated as extra-low voltage (ELV) with reduced shock hazard requirements, while higher voltages (for example 400 V and above) impose isolation monitoring, high-voltage interlock loops, and stricter creepage and clearance rules. [Inference: thresholds depend on the applicable standard and jurisdiction; verify per standard, such as IEC 61140 or IEC 60664-1.]

### Cell Selection for Pack Design

Beyond chemistry, cell-level characteristics that drive pack design include:

| Attribute | Design impact |
| --- | --- |
| Format (cylindrical, prismatic, pouch) | Interconnect method, mechanical support, cooling approach, energy density |
| Terminal design | Weldability (laser, ultrasonic, resistance), bolted busbar connection, thread torque |
| Internal resistance and its variation | Voltage sag, heat, current sharing in parallel groups |
| Capacity tolerance | Matching within a parallel group and across series strings |
| Venting design | Direction of vent (top/bottom), required clearance and gas path |
| Swelling behavior | Compression requirement, expansion gaps, pouch and prismatic cells |
| Thermal conductivity paths | Whether cooling is through side walls, base, or tabs |
| Operating and storage temperature limits | Thermal management requirement |
| Cell-level safety features | Current interrupt device (CID), positive temperature coefficient (PTC) element, vent, shutdown separator |
| Supplier consistency and traceability | Yield, matching, lot control, second-source strategy |

#### Cell Matching and Grading

Cells in a parallel group or a series string should have similar capacity, resistance, and self-discharge. Sorting (grading) by measured capacity and DC resistance reduces imbalance and improves pack life. Mixed lots, ages, or suppliers should not be combined in a single pack.

### Cell Formats and Their Packaging Implications

#### Cylindrical Cells (18650, 21700, 4680 and Others)

- Steel can provides mechanical strength and a known pressure-relief vent (typically at the positive end), with a CID in many designs.
- Mounted in **cell holders** (plastic brackets) that set the spacing, provide insulation, and locate the cells for welding.
- Interconnected with **nickel strips, busbar sheets, or laser-welded foil** to the top and bottom terminals.
- Advantages: mature, inexpensive, flexible in shape, cell-level safety features, good thermal surface area per energy.
- Challenges: large cell counts and many welds; thermal management requires cooling along cell sides or bases; the can is at negative potential in many designs, so insulation and clearance between adjacent cells and the structure matter.

#### Prismatic Cells

- Rigid aluminum or steel case with top terminals and a vent, capacity typically tens to hundreds of Ah.
- Interconnected with **bolted or laser-welded busbars** on the top terminals.
- Require **compression** (end plates and straps) to maintain cell contact and control swelling, with the compression force specified by the manufacturer (often a defined pressure across the large faces).
- Advantages: high volumetric efficiency, fewer cells and connections, easy cooling via a base plate.
- Challenges: terminal torque control and busbar thermal expansion, case potential (some cases are electrically live), swelling, and large energy per cell.

#### Pouch Cells

- Laminated foil casing, flat tabs, light weight and flexible form factor.
- Require **external support and compression** (frames, cooling plates, foam pads) since the pouch does not carry structural load and can swell.
- Tabs welded (ultrasonic or laser) to busbars; tab fatigue under vibration must be managed.
- Advantages: high gravimetric energy density, excellent planar heat removal when sandwiched with cold plates.
- Challenges: puncture vulnerability, sealing edges, swelling, and limited mechanical robustness without careful frame design.

| Format | Cell-to-pack mass efficiency (typical) | Cooling approach | Main mechanical concern |
| --- | --- | --- | --- |
| Cylindrical | Moderate | Side or base cooling via plates or fluid ribbons | Holder design, weld count, vibration at welds |
| Prismatic | High | Base cold plate, between-cell plates | Compression, terminal stress |
| Pouch | High | Sandwich cold plates or fins | Support, swelling, tab fatigue |

[Inference: relative mass efficiency depends strongly on the pack structure chosen.]

### Interconnects and Busbars

Interconnect resistance adds heat, voltage drop, and current imbalance, and every joint is a potential failure point.

#### Joining Methods

| Method | Characteristics | Considerations |
| --- | --- | --- |
| Resistance spot welding | Common for nickel strip on cylindrical cells, low cost, fast | Weld energy control; risk of cell damage or weak welds; limited to thin strip currents |
| Ultrasonic wire bonding | Aluminum or copper wire bonded to terminals; acts as a built-in fuse for each cell | Requires bonding equipment; wire diameter sets fuse rating and current capacity |
| Laser welding | Precise, low heat input, handles dissimilar metals (for example copper-aluminum) with process development | Equipment cost; requires fixture accuracy; good for prismatic busbars and foil interconnects |
| Bolted joints | Serviceable, handles high current | Torque control, joint creep, contact resistance stability, need for anti-rotation and lock features |
| Mechanical spring contacts | Tool-free assembly, used in cell holders | Higher and less stable contact resistance; not for high-current or high-vibration use without qualification |
| Soldering to cell terminals | Generally avoided | Heat damages cells; not recommended |

**Dissimilar metal considerations**: aluminum-to-copper joints risk galvanic corrosion and brittle intermetallic formation; use clad materials, plated busbars, or validated welding processes, and protect against moisture.

#### Busbar Sizing

Conductor cross-section is chosen from current density, allowable temperature rise, and voltage drop. The resistance of a busbar is:

$$R = \rho\,\frac{L}{A}$$

with copper $\rho \approx 1.72\times10^{-8}\ \Omega\cdot\text{m}$ and aluminum $\rho \approx 2.8\times10^{-8}\ \Omega\cdot\text{m}$ at 20 °C (resistance rises about 0.39%/°C for copper).

**Example**

A copper busbar 20 mm wide and 2 mm thick ($A = 40\ \text{mm}^2 = 4\times10^{-5}\ \text{m}^2$), 0.3 m long, carrying 100 A:

$$R = 1.72\times10^{-8} \times \frac{0.3}{4\times10^{-5}} = 1.29\times10^{-4}\ \Omega = 0.129\ \text{m}\Omega$$



$$P = I^2 R = 100^2 \times 1.29\times10^{-4} = 1.29\ \text{W}$$

The heat is modest, but the busbar's temperature rise also depends on its surrounding thermal environment. Current density here is $100/40 = 2.5\ \text{A/mm}^2$, a moderate value for enclosed busbars; practical limits are often quoted in the range of a few A/mm² for continuous loads, depending on cooling. [Inference: verify by thermal test or simulation.]

**Conclusion**: Interconnect design targets should be stated as a resistance budget (for example total pack interconnect resistance below a fraction of the cell resistance) and verified by measurement.

#### Current Distribution in Parallel Groups

In a parallel group, cells share current according to their resistances (plus interconnect resistance to each cell). A cell with lower total path resistance carries more current and heats more, aging faster, which tends to reduce its resistance advantage only slowly and can reinforce imbalance.

For two parallel cells with path resistances $R_1$ and $R_2$, the current split is:

$$\frac{I_1}{I_2} = \frac{R_2}{R_1}$$

**Example**

If one cell's total path resistance is 10% lower than its neighbor's, it carries about 11% more current than the neighbor: $I_1/I_2 = 1/0.9 = 1.11$.

**Design actions**: use symmetrical busbar routing so each cell in a group has equal path length to the terminals; take the pack terminals from the opposite ends of the parallel and series paths (a "diagonal" or "corner" takeoff) to equalize path lengths; and avoid one-sided current entry into a long busbar.

```mermaid
flowchart LR
    subgraph BAD[One-sided takeoff: unequal path lengths]
        B1[Cell 1: shortest path, highest current]
        B2[Cell 2]
        B3[Cell 3]
        B4[Cell 4: longest path, lowest current]
        BT[Pack terminal at end 1]
        B1 --- BT
    end
    subgraph GOOD[Diagonal takeoff: balanced path lengths]
        G1[Cell 1]
        G2[Cell 2]
        G3[Cell 3]
        G4[Cell 4]
        GP[Positive terminal at end 1]
        GN[Negative terminal at end 4]
        GP --- G1
        G4 --- GN
    end
```

### Cell-Level Fusing and Short-Circuit Protection

In parallel groups, an internal short in one cell can be fed by the stored energy of all the parallel cells. **Cell-level fusing** isolates a failed cell.

- **Wire-bond fusing**: thin aluminum or copper wire bonds to each cell terminal double as fuses, sized to carry normal current with margin and to open at a defined short-circuit current. Commonly used in cylindrical-cell packs.
- **Fusible links and stamped fuse elements** in busbar sheets serve the same function for prismatic and pouch cells.
- **Cell CID and PTC** provide internal protection but should not be the sole means of pack-level protection. [Inference: the reliability of internal devices varies with cell design and age.]

The fuse rating must satisfy: normal current well below the fuse's non-operating current, short-circuit current high enough to open the fuse before the cell overheats, and voltage and interrupting capacity adequate for the series string.

**Short-circuit current estimate**

The worst-case external short-circuit current of the pack is limited by total series resistance:

$$I_{sc} \approx \frac{V_{pack}}{R_{pack} + R_{external}}$$

**Example**

A 13S9P pack with $R_{cell} = 25\ \text{m}\Omega$ (21700 NMC) has pack resistance $R_{pack} = 13 \times 0.025/9 = 36\ \text{m}\Omega$, plus interconnects of about $10\ \text{m}\Omega$, so $R_{pack} \approx 46\ \text{m}\Omega$. At $V_{pack} = 54.6\ \text{V}$ the prospective short-circuit current is about $54.6/0.046 \approx 1190\ \text{A}$. The main fuse must interrupt this current at the pack voltage (DC rating and breaking capacity), and the contactor must be able to survive or be protected by the fuse.

**Conclusion**: Specify a DC-rated fuse with interrupting capacity above the prospective short-circuit current, and coordinate it with the contactor and cell-level fuses so the weakest element opens first.

### Module Design

A module is the smallest unit that is easily handled, serviced, tested, and shipped. Its design balances mechanical integrity, thermal management, sensing, and manufacturability.

#### Module Functions

- **Mechanical restraint**: holds cells in position against vibration, shock, and swelling; controls compression for prismatic and pouch cells.
- **Electrical interconnection**: busbars and cell-to-busbar joints.
- **Sensing**: voltage taps for each series group, temperature sensors at representative or worst-case locations, and optionally per-cell sensing in critical designs.
- **Thermal interface**: heat conduction to cooling plates, fins, or air channels; thermal interface materials (TIMs).
- **Isolation and barriers**: electrical insulation, creepage and clearance, thermal barriers between cells or groups.
- **Service and handling features**: lifting points, connectors, labeling, and safe discharge access.

#### Module Sizing

Module size is constrained by:

- **Voltage of a module**: limit below thresholds such as 60 V (for safe handling) or a chosen maximum for assembly safety; a common practice is to choose module voltages that allow safe service.
- **Mass**: within manual handling limits or lift-assist tools (for example under 25 kg for manual handling in many ergonomic guidelines). [Inference: verify against local ergonomics and safety standards.]
- **Stored energy**: limits consequence of a single-module failure and ease of shipping (transport regulation limits on watt-hours per package or per battery).
- **Manufacturing process**: fixture size, weld machine work envelope, curing ovens.

#### Mechanical Design

- Design the structure for **vibration and shock** from the application, following profiles such as IEC 60068-2-6/-2-27, UN 38.3 test levels, or application-specific (AGV, UAV) spectra. Keep the first natural frequency of the module well above the dominant excitation frequencies, and check random vibration response.
- Provide **compression and expansion allowances**: prismatic and pouch cells swell with state of charge and aging (commonly a few percent thickness growth over life), so the structure must apply a controlled compression and accommodate growth through foam pads, springs, or stiff end plates, per cell vendor guidance.
- Control **tolerance stack-up**: cell dimensional tolerances multiplied across a stack of many cells can be tens of millimeters; include compliant elements or adjustable end plates.
- Avoid **single-point stress** on terminals and welds: use supports, strain relief in sensing wires, and busbars with flexible elements (expansion joints or laminated flexible copper) to absorb thermal expansion and assembly tolerance.
- Protect against **foreign object damage and puncture**, especially in pouch and thin-walled cell designs.

#### Electrical Insulation and Clearances

Insulation must withstand the working voltage, transients, and environmental contamination. Key parameters:

| Parameter | Definition | Guidance |
| --- | --- | --- |
| Clearance | Shortest air distance between conductive parts | Set by working voltage, overvoltage category, and altitude (IEC 60664-1) |
| Creepage | Shortest distance along an insulating surface | Set by working voltage, pollution degree, and material group (CTI) |
| Dielectric withstand | Voltage the insulation must survive in test | Specified per applicable standard and pack voltage class |
| Isolation resistance | Resistance between live parts and chassis | Monitored continuously in high-voltage packs (insulation monitoring devices) |

Use insulating films, cell wraps, molded holders, and potting where needed, and confirm that insulation materials are flame-retardant (for example UL 94 V-0 rated plastics) and stable at temperature.

### Thermal Design

Thermal design aims to keep all cells within their temperature window (commonly about 15-35 °C for best life and 0-45 °C for charging limits, per cell datasheet) and to limit the **temperature difference between cells** (often a target of under 3-5 °C across the pack for long life). [Inference: acceptable spread depends on chemistry and life requirement.]

#### Heat Generation

Heat generated in a pack is approximately:

$$Q_{gen} = I^2 R_{pack} + I\,T\,\frac{dV_{oc}}{dT}$$

where the first term is irreversible resistive heating and the second is the reversible entropic heat (positive or negative depending on state of charge and direction of current). For high-rate design, the $I^2R$ term usually dominates.

#### Lumped Thermal Model

The average pack temperature rise under steady power $P_{heat}$ with thermal resistance to ambient $R_{th}$ is:

$$\Delta T = P_{heat}\,R_{th}$$

and the transient response for thermal mass $C_{th}$ (J/K) is:

$$T(t) = T_{amb} + \Delta T_{ss}\left(1 - e^{-t/\tau}\right), \qquad \tau = R_{th}\,C_{th}$$

**Example**

A 2.1 kWh pack of 117 cylindrical cells has mass about 5.5 kg of cells with average specific heat about $900\ \text{J/(kg·K)}$ (typical for Li-ion; [Inference: check cell data]), giving $C_{th} \approx 4950\ \text{J/K}$. With passive cooling the pack has $R_{th} = 1.5\ \text{K/W}$ to ambient. Under a continuous load producing 15 W of heat (for example 30 A through 16 mΩ of effective pack resistance), the steady-state rise is $15 \times 1.5 = 22.5\ \text{K}$, reaching 63% of it in $\tau = 1.5 \times 4950 \approx 7400\ \text{s}$ (about 2 hours). In a 35 °C ambient the cells would approach 57 °C, too hot, so active cooling or a lower $R_{th}$ path is needed.

**Conclusion**: Thermal design requires both steady-state capability (to meet continuous duty) and transient capability (to absorb peaks). Include cold-start heating and hot-environment cooling cases.

#### Cooling Methods

| Method | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Passive (conduction to enclosure) | Heat spreads through frame and housing | Simple, no parasitic power | Limited power, uneven temperature in large packs |
| Forced air | Fans move air through channels between cells | Low cost and mass, simple | Dust and moisture ingress, low heat capacity, temperature gradient along the air path |
| Liquid cold plate | Coolant (water-glycol) through plates in contact with cells | High heat removal, uniform temperature | Pump and plumbing, leak risk, added mass, need for conductivity management |
| Immersion cooling | Cells immersed in dielectric fluid | Excellent uniformity and propagation control | Complexity, fluid cost and compatibility, sealing |
| Phase-change material (PCM) | Material absorbs heat at its melting point | Buffers transients, passive | Added mass, limited capacity, leakage if not contained |
| Heat pipes / vapor chambers | Passive heat spreading | Lightweight spreading | Orientation and cost considerations |
| Heaters (resistive film, PTC) | Raise temperature in cold conditions | Enables cold charging | Energy use, control and safety requirements (independent over-temperature protection) |

#### Thermal Interface Materials

Gap pads, thermal greases, and potting compounds fill air gaps between cells and cold plates. Specify thermal conductivity (W/m·K), compliance (for tolerance and vibration), electrical insulation, long-term stability (pump-out, dry-out), and compatibility with cell surfaces.

#### Temperature Sensing

- Place sensors at **worst-case locations** found by thermal simulation or testing: center of the pack (hardest to cool), near busbars and high-current joints, and near the coolant inlet/outlet.
- Use enough sensors to detect gradients and failures; in safety-critical designs include redundancy and plausibility checks between neighboring sensors.
- Consider temperature sensing on **busbars and terminals**, since joint degradation appears as a local hot spot.

```mermaid
flowchart TD
    A[Define heat load from cell resistance and duty cycle] --> B[Set temperature window and max spread]
    B --> C[Choose cooling method: passive / air / liquid / immersion]
    C --> D[Design thermal paths: cell to plate, plate to coolant, coolant to ambient]
    D --> E[Thermal simulation: steady-state + transient + cold start + hot soak]
    E --> F{Within limits everywhere?}
    F -->|No| G[Adjust interface, flow, cell spacing, or power limits]
    G --> D
    F -->|Yes| H[Prototype + instrumented testing]
    H --> I[Calibrate model and set BMS derating curves]
```

### Thermal Runaway and Propagation Mitigation

A single cell entering thermal runaway can ignite neighbors through conduction, hot gas and particle ejection, and flame impingement. Regulations and customers increasingly require resistance to **thermal propagation**, or at least a defined delay to allow evacuation or intervention. [Inference: specific requirements depend on the applicable standard and application.]

#### Design Strategies

| Strategy | Mechanism |
| --- | --- |
| Cell spacing and air gaps | Reduce conductive heat transfer between cells |
| Thermal barriers (aerogel, mica, ceramic fiber, intumescent materials) | Low-conductivity, high-temperature insulation between cells or groups |
| Heat-absorbing materials (PCM, endothermic fillers, water-based cooling) | Absorb energy from the failing cell |
| Vent path design | Direct hot gas away from neighbors and from occupants, through controlled ports or ducts into a safe region |
| Cell orientation | Ensure cell vents direct gas toward a designated plenum rather than onto adjacent cells |
| Fire-resistant enclosure | Contain flame and particles; maintain integrity to prevent external ignition |
| Cell-level fusing and BMS detection | Detect early signs (temperature rise rate, voltage drop, gas sensors) and disconnect or alert |
| Sectionalization | Divide the pack into compartments so propagation is contained |
| Active suppression | Coolant flooding or fire-suppression agents in higher-energy systems |

#### Venting and Pressure Relief

- Enclosures need **pressure-relief valves or burst membranes** sized for the expected gas generation so that the enclosure does not rupture violently. Gas volume during runaway can be large (on the order of liters per Wh in some reports). [Unverified: gas volumes vary strongly by chemistry and test.]
- Breathable vents (with membranes that pass air but not liquid) equalize pressure during altitude and temperature changes and support the **IP rating** of the enclosure.
- Keep vent exits away from operator positions and electronics.

#### Design Verification

Propagation testing standards include UL 9540A (for stationary energy storage), UN GTR 20 (electric vehicle safety, with a propagation requirement), and customer-specific tests. Test by forcing one cell into runaway (nail penetration, heater, overcharge) and instrumenting neighbors and the enclosure with thermocouples and gas analysis.

### Enclosure and Mechanical Integration

#### Functions

- Structural support and mounting to the robot chassis.
- Protection: ingress (IP rating), impact, crush, puncture.
- Containment of a cell failure and management of vent gas.
- EMC shielding and grounding continuity.
- Thermal path to ambient or cooling circuits.

#### Material Choices

| Material | Strengths | Considerations |
| --- | --- | --- |
| Aluminum (sheet, extrusion, cast) | Good strength-to-weight, thermal conductivity, recyclable | Cost, galvanic compatibility, melting point (about 660 °C) lower than steel under fire |
| Steel | Strength, fire resistance, low cost | Mass, corrosion protection |
| Composites (glass fiber, carbon fiber) | Light weight, design freedom | Thermal management, conductivity, shielding, fire behavior |
| Flame-retardant plastics (PC/ABS, PA, PPS) | Low mass, insulating, moldable | UL 94 rating, heat deflection temperature, structural limits |

#### Sealing and Ingress Protection

- Gasketed or bonded covers with validated compression for the target **IP rating** (for example IP65 to IP67 for washdown or outdoor use).
- **Sealed connectors** and cable glands with strain relief.
- Breather vents to prevent pressure buildup while maintaining dust and water protection.
- **Condensation management**: desiccants, drain features, or conformal coating of the BMS, since moisture cycling in sealed enclosures can cause corrosion and leakage currents.

#### Mounting and Dynamics

- Mount points designed for shock loads (for example AGV collision or drop) with load paths directly into the pack structure, not through cells.
- Consider the **mass and center of gravity** of the pack in the robot's stability, and its effect on structural resonances.
- Provide for **quick-swap** designs in multi-shift operations: handles or rails, guide pins, blind-mate connectors, and latch mechanisms with secondary locks.

### Electrical Architecture of the Pack

```mermaid
flowchart LR
    subgraph PACK[Battery pack]
        CELLS[Cell string: modules in series]
        FUSE[Main fuse]
        CS[Current sensor: shunt or Hall]
        CP[Main contactor positive]
        CN[Main contactor negative]
        PC[Pre-charge resistor + contactor]
        BMS[BMS: cell voltage, temperature, current, isolation monitoring]
        HVIL[Interlock loop]
    end
    CELLS --> FUSE --> CS --> CP --> OUT[Pack positive terminal]
    CELLS --> CN --> OUTN[Pack negative terminal]
    CP -.bypassed at startup by.-> PC
    BMS -.controls.-> CP
    BMS -.controls.-> CN
    BMS -.controls.-> PC
    BMS -.monitors.-> CELLS
    HVIL -.enables.-> BMS
```

#### Main Components

| Component | Role and design notes |
| --- | --- |
| Main fuse | Overcurrent and short-circuit protection; DC-rated; interrupt capacity above prospective short-circuit current |
| Main contactors (positive and negative) | Connect/disconnect the pack; DC-rated with arc-handling capability; dual contactors provide redundancy and isolation; watch for welded contacts (use auxiliary contact feedback) |
| Pre-charge circuit | Limits inrush current into capacitive loads (drive DC-link capacitors) through a resistor before the main contactor closes |
| Current sensor | Shunt (accurate, low cost, needs isolated amplifier) or Hall-effect (isolated, higher drift); accuracy drives state-of-charge and protection performance |
| Service disconnect | Manual interruption for maintenance (plug, switch, or fuse) |
| BMS | Measures cell voltages and temperatures, balances cells, estimates state of charge/health, enforces limits, communicates (CAN or other buses), and controls contactors |
| Isolation monitor | Measures resistance between live conductors and chassis, important for higher-voltage packs |
| HVIL (interlock loop) | A low-voltage loop through connectors and covers that opens the contactors if a connector is unplugged or a cover removed |
| Fuses or breakers for auxiliary circuits | Protect heaters, fans, pumps, and sensor supplies |

#### Pre-Charge Design

When closing the main contactor onto a capacitor $C$, inrush current limited by a pre-charge resistor $R_{pc}$ gives an exponential charge:

$$V_C(t) = V_{pack}\left(1 - e^{-t/(R_{pc}C)}\right)$$

The energy dissipated in the resistor during full charge equals the energy stored in the capacitor:

$$E_R = \tfrac12\,C\,V_{pack}^2$$

**Example**

A 54.6 V pack feeds a drive with $C = 2000\ \mu\text{F}$ and a pre-charge resistor of $R_{pc} = 50\ \Omega$:

- Time constant $\tau = 50 \times 0.002 = 0.1\ \text{s}$; charging to 95% takes about $3\tau = 0.3\ \text{s}$ (pre-charge typically runs to 90-95% of pack voltage before closing the main contactor).
- Peak inrush current $= 54.6/50 = 1.09\ \text{A}$.
- Resistor energy $= 0.5 \times 0.002 \times 54.6^2 \approx 2.98\ \text{J}$, small enough for a modest resistor. [Inference: choose a pulse-rated resistor and check the repetition rate so the resistor does not overheat.]

**Conclusion**: Pre-charge avoids contactor welding, fuse stress, and voltage transients. Monitor the pre-charge progress and time out if the bus does not rise as expected, which indicates a short or fault.

#### Contactor and Fuse Coordination

- Contactors should not be required to interrupt fault currents beyond their breaking rating; the fuse should clear such faults first.
- DC arc extinction is harder than AC; use DC-rated contactors (often hermetically sealed with hydrogen or gas fill) with polarity considerations noted by the manufacturer.
- Monitor contactor health through auxiliary contacts or by voltage checks across the contacts to detect welding before the next closing attempt.

### Battery Management System Integration

The BMS hardware and software are part of pack design, since sensing, balancing, and protection must be physically integrated and validated with the pack.

| Aspect | Design requirement |
| --- | --- |
| Cell voltage sensing | Accurate measurement (commonly within a few mV) of every series group, with sense lines fused (small fuses or current-limiting resistors) and routed to avoid shorts |
| Temperature sensing | NTC thermistors or digital sensors, located per the thermal design, with open/short detection |
| Current sensing | Shunt or Hall sensor with calibration; sampling rate fast enough for short-circuit and pulse detection |
| Balancing | Passive (dissipative resistors) for small imbalance and low cost; active (charge transfer) for large packs or high-imbalance conditions; balancing current sized to the expected imbalance rate |
| Protection | Hardware-based overvoltage, undervoltage, overcurrent, short-circuit, and over-temperature cutoffs independent of the main firmware |
| Communication | CAN, CAN-FD, RS-485, or other buses to the robot controller and charger, including charge current limits and fault reporting |
| Functional safety | Where required, architecture per ISO 13849, IEC 61508, or IEC 62619 functional safety provisions; diagnostics for sensing faults |
| Wake-up and sleep | Low quiescent current for storage; wake on charger detection or command |

**Sense wiring practices**: each sense line has a fuse or resistor near the cell tap so that a harness short cannot draw large current from the cells; connectors should be keyed and mate so a mis-insertion cannot connect the wrong taps; the harness is strain-relieved and protected from abrasion.

**Balancing current estimate**: the required balancing current to correct a capacity mismatch $\Delta Q$ in a time $t$ is:

$$I_{bal} = \frac{\Delta Q}{t}$$

**Example**: To correct 0.5 Ah mismatch (from accumulated self-discharge differences) within 10 hours requires $0.5/10 = 50\ \text{mA}$. Typical passive balancers of 50-200 mA suffice for such a case, but dissipative balancing at 100 mA on a 4.2 V cell generates 0.42 W per cell, which must be removed thermally. [Inference: high-capacity packs with large imbalance may warrant active balancing.]

### Electromagnetic Compatibility and Grounding

- Keep high-current loops small; route positive and negative conductors together (twisted or laminated busbars) to reduce radiated fields and inductance.
- Place the BMS away from high-dV/dt nodes; shield and twist sense and communication wires.
- Provide a defined chassis ground connection (bonded enclosure) and, for higher-voltage packs, separation of pack and chassis potentials with isolation monitoring.
- Filter and protect communication lines (TVS, common-mode chokes) per the surge and transient protection practice.
- Verify immunity of BMS measurement circuits to motor-drive switching noise, since measurement errors can cause false protection trips.

### Manufacturing and Assembly

#### Process Flow

```mermaid
flowchart TD
    A[Incoming cell inspection: voltage, resistance, dimensions, labeling] --> B[Cell grading and matching by capacity / DCIR / OCV]
    B --> C[Cell placement in holders / module frames]
    C --> D[Interconnect joining: weld / bond / bolt]
    D --> E[Electrical test: continuity, resistance, insulation]
    E --> F[BMS and sensing harness installation]
    F --> G[Thermal interface + cooling plate assembly]
    G --> H[Module end-of-line test: capacity check, balancing, hi-pot]
    H --> I[Pack assembly: modules, busbars, contactors, fuses, enclosure]
    I --> J[Pack end-of-line test: functional, BMS, leak test, insulation, charge/discharge]
    J --> K[Labeling, documentation, shipping with UN 38.3 compliance]
```

#### Quality Controls

- **Weld quality**: pull tests, cross-section analysis, electrical resistance checks per weld or sampling, and in-line monitoring of weld energy or laser parameters.
- **Bolted joint control**: torque-angle monitoring, marking of torqued fasteners, and periodic re-torque verification in qualification.
- **Cell handling**: avoid dropped or damaged cells, dimple or dent inspection, and use of insulated tools to prevent short circuits during assembly.
- **Electrical safety during assembly**: cells are live at all times; use insulated covers, shorting-prevention fixtures, and ESD control.
- **Cleanliness**: control conductive debris (metal chips from welding or cutting), which can cause internal shorts in cells or pack-level faults.
- **Traceability**: serial numbers or lot codes for cells, welds, torque records, and test results per pack.
- **End-of-line testing**: capacity test (or a shorter surrogate test calibrated to capacity), internal resistance checks, leakage and insulation resistance, functional test of BMS, contactors, and sensors, and (for liquid cooling) a leak and pressure test.

### Design for Service, Repair and End of Life

- **Serviceability**: modular construction allows replacing a failed module, with connectors, labeling, and a service disconnect. Define whether the pack is field-repairable or return-to-depot.
- **Diagnostics**: access to cell voltages, temperatures, resistance trends, and event logs through a service interface.
- **State-of-health tracking**: record throughput, peak temperatures, and fault events to support warranty and second-life decisions.
- **Disassembly**: fasteners and mechanical joints in place of permanent adhesives or potting where recycling and repair are expected; label materials and chemistry.
- **Transport and storage**: design for safe shipment (UN 38.3 tested packs, state-of-charge limits for air shipment), and provide guidance for storage state of charge and temperature.
- **Regulatory lifecycle**: declarations and data requirements (for example digital battery passport and recycled-content documentation under the EU Battery Regulation where applicable).

### Validation and Testing

| Test | Purpose |
| --- | --- |
| Cell characterization (capacity, DCIR, pulse, temperature) | Establish model parameters and verify supplier data |
| Module and pack capacity and power tests across temperature | Verify energy and power against the specification |
| Thermal tests (steady-state, transient, cold start, hot soak) with instrumented sensors | Validate cooling design and BMS derating curves |
| Vibration and shock | Structural and joint integrity (for example IEC 60068-2-6, -2-27, UN 38.3 profiles, or application-specific) |
| Mechanical crush, drop, and impact | Enclosure and cell protection as required by application |
| Ingress protection (IEC 60529) | Verify IP rating after mechanical and thermal cycling |
| Thermal cycling and humidity | Seal durability, corrosion, TIM stability |
| Electrical abuse (overcharge, over-discharge, external short) | BMS and fuse effectiveness |
| Thermal propagation test | Verify containment and delay |
| Insulation and dielectric withstand tests | Electrical safety |
| EMC tests (emissions and immunity) | Compliance and measurement integrity |
| Cycle life test with real duty profile | Life prediction, resistance growth data |
| BMS and functional safety tests | Fault injection, sensor failure response, contactor control, communication faults |
| Transport tests (UN 38.3) | Legal shipping |

**Applicable standards** (verify current editions and regional adoption): IEC 62619 (industrial lithium batteries), IEC 62133-2, UL 2271, UL 2580, UL 2054, UL 3100 (automated mobile platforms), ISO 3691-4, ISO 12405 series and ISO 6469 (electric vehicle traction batteries and safety, often referenced by analogy), UN ECE R100, UN GTR 20, UL 9540A, IEC 60529, IEC 60664-1, and UN 38.3.

### Worked Example: 48 V, 3 kWh Pack for a Warehouse AMR

**Requirements**: nominal 48 V class, 3 kWh nominal energy, continuous 40 A, peak 120 A for 10 s, operating temperature 0 to 40 °C ambient, IP54 enclosure, indoor use near people, 3000 cycle life target, quick-swap capable, UL 3100 and UN 38.3 compliance.

**Cell and chemistry decision**

Indoor use near people and the long cycle life target point to **LFP** in a prismatic cell format. A 16S configuration gives $16 \times 3.2 = 51.2\ \text{V}$ nominal with a range of about $16 \times 2.8 = 44.8\ \text{V}$ to $16 \times 3.6 = 57.6\ \text{V}$, within the drive's 40 to 60 V window.

**Sizing**

Required capacity: $3000/51.2 \approx 58.6\ \text{Ah}$. Choose a 60 Ah prismatic LFP cell, giving a 16S1P pack: $E = 16 \times 3.2 \times 60 = 3072\ \text{Wh}$. Peak current 120 A corresponds to $2\text{C}$, and continuous 40 A to about $0.67\text{C}$. Check against the chosen cell's continuous and pulse ratings with cold derating at 0 °C (resistance may be about 1.5-2× the 25 °C value). [Inference: verify with the cell datasheet and pulse tests.]

With a cell DCIR of 1.0 mΩ at 25 °C and 2.0 mΩ at 0 °C, pack resistance at 0 °C is $16 \times 0.002 = 32\ \text{m}\Omega$ plus about 4 mΩ interconnect and contactor, so $R_{pack} \approx 36\ \text{m}\Omega$. At 120 A peak the sag is $120 \times 0.036 = 4.3\ \text{V}$, and heat is $120^2 \times 0.036 = 518\ \text{W}$ during the 10 s peak ($\approx 5.2\ \text{kJ}$ total). Continuous heat at 40 A is $40^2 \times 0.036 = 57.6\ \text{W}$ (at cold) or about 35 W at 25 °C conditions.

**Mechanical architecture**

- Two modules of 8S each (25.6 V nominal, 38 kg total estimated for cells, since each 60 Ah prismatic LFP cell is about 1.2 kg [Inference] giving $16 \times 1.2 \approx 19\ \text{kg}$ cells plus structure), allowing service by module and keeping each module voltage below 30 V for safe handling.
- Each module has end plates and tie straps applying the vendor-specified compression, with compressible pads to accommodate swelling.
- Bolted copper busbars (laminated, with insulating film) joining cell terminals, with torque-angle tightening and witness marks; aluminum terminals plated or clad to avoid galvanic mismatch with copper.
- Cell-level fuses are not applicable in a 1P configuration; instead, a main fuse protects the string, and BMS overcurrent detection provides fast cutoff.

**Thermal design**

- Continuous heat of about 35-60 W is modest; passive conduction to an aluminum base plate and enclosure with thermal gap pads between cell bases and the plate is sufficient for normal duty.
- Add a **film heater** on the base plate for charging below about 5 °C (LFP should not be charged near freezing), controlled by the BMS with independent over-temperature protection.
- Place temperature sensors on at least four cells (corners and center) and on the main busbar joints; cell-to-cell spread target under 5 °C.

**Electrical architecture**

- Dual main contactors, main fuse rated for DC and interrupting the prospective short-circuit current of roughly $57.6/0.036 \approx 1600\ \text{A}$ at 25 °C conditions (lower resistance in warm conditions raises this figure, so use the warm, low-resistance case for interrupt rating), pre-charge circuit, shunt-based current sensor, service disconnect on the pack front, and a low-voltage interlock.
- BMS with 16 cell-voltage channels, at least 8 temperature channels, passive balancing at 100-200 mA (more than adequate for a single-cell-per-level LFP string), CAN communication to the robot and charger, and a hardware protection layer independent of firmware.

**Enclosure and integration**

- Aluminum enclosure with gasketed cover meeting IP54, a breather vent with a membrane, and a pressure-relief path directed away from the operator side.
- Internal cell-to-cell thermal barrier sheets (mica or ceramic-fiber composite) and a vent plenum above the cell tops, routing gas through a burst vent on the enclosure side away from the user.
- Quick-swap features: slide rails, blind-mate power and signal connector with HVIL contacts, and a latch with a secondary lock; handles positioned for safe lifting (pack mass about 28 kg estimated, so a lift assist or two-person procedure is advisable).

**Verification plan**

1. Characterize several cells (capacity, DCIR at 0, 25, 40 °C) and set limits.
2. Build an instrumented prototype and run steady-state and transient thermal tests, including cold start with heater.
3. Run vibration and shock profiles for AMR duty and UN 38.3.
4. Run a propagation test by forcing runaway in a cell and confirm that neighbors and enclosure meet the acceptance criteria.
5. Execute BMS fault injection (sensor open, sensor short, contactor weld simulation, communication loss).
6. Run a cycle-life test on the real duty profile and a calendar test; extrapolate capacity and resistance.
7. Complete EMC and IP testing, and compile the UL 3100/IEC 62619 evidence.

**Output**: A 16S1P LFP pack built from two 8S modules with a documented electrical, thermal, mechanical, and safety architecture, sized with margins for temperature and aging, and validated by a defined test plan. Final numbers (resistance, heat, mass, cycle life) must be confirmed by measurement on real cells and prototypes, because results vary with cell lot, assembly quality, and duty cycle.

### Common Pitfalls

- Sizing from nominal capacity and room-temperature resistance, ignoring cold, aging, and sag at peak current.
- Asymmetric busbar routing that overloads the cells nearest the terminal and creates hot spots and imbalance.
- Undersized or unverified interconnects, including insufficient weld qualification or inadequate bolted-joint torque control and creep allowance.
- Ignoring swelling and compression requirements of prismatic and pouch cells, causing premature fade or mechanical damage.
- No cell-level fusing in large parallel groups, so one internal short is fed by many cells.
- Relying on the cell's internal CID or PTC as the only protection.
- Thermal sensors placed at convenient locations instead of worst-case locations, so hot spots go undetected.
- Insufficient thermal barriers and venting design, allowing single-cell failures to propagate and pressurize the enclosure.
- Using AC-rated or inadequately rated contactors and fuses on DC circuits, or omitting pre-charge and contactor weld detection.
- BMS sense wiring without protection, so a harness short becomes a cell short.
- Mixing cells of different lots, ages, or suppliers within a pack.
- Sealing the enclosure without a breather or pressure-relief strategy, leading to condensation or unsafe pressure buildup.
- Neglecting service, transport, and end-of-life requirements until the design is frozen.
- Skipping real-duty-profile validation and relying on datasheet values.

### Tools and Standards

- **Design and simulation tools**: mechanical CAD (for packaging, tolerance stack-up), FEA for structure and vibration, CFD and thermal network tools for cooling, electrical simulation (equivalent circuit models in MATLAB/Simulink, PyBaMM), and busbar current-density and thermal simulation.
- **Manufacturing equipment**: laser and resistance welders, ultrasonic bonders, torque-controlled drivers, cell sorters and grading test systems, end-of-line battery testers, leak test equipment.
- **Measurement equipment**: battery cyclers, environmental chambers, thermal cameras, milliohm meters and micro-ohmmeters for joint resistance, hi-pot and insulation testers, vibration shakers.
- **Standards and references** (verify current editions): IEC 62619, IEC 62133-2, IEC 63056, UL 1973, UL 2054, UL 2271, UL 2580, UL 3100, UL 9540A, ISO 3691-4, ISO 12405-x, ISO 6469-x, UN 38.3, UN GTR 20, UN ECE R100, IEC 60529, IEC 60664-1, IEC 60068 series, IEC 61140, and the EU Battery Regulation (2023/1542).

### Related Topics

- Battery Management System Architecture and Algorithms
- Cell Balancing Methods: Passive and Active
- Battery Thermal Management Design and Simulation
- Thermal Runaway Propagation Testing and Mitigation
- Busbar and High-Current Interconnect Design
- Contactors, Fuses and Pre-Charge Circuit Design
- Battery Enclosure Design, Sealing and Venting
- Battery Pack Manufacturing and End-of-Line Testing
- Functional Safety for Battery Systems
- Second-Life Use and Battery Recycling