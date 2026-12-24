## Motor Control Center Organization


### Overview

A **Motor Control Center (MCC)** is a factory-assembled, modular, floor-mounted enclosure lineup that centralizes the control, protection, and distribution of power to multiple motors and other loads. Instead of scattering starters, breakers, and drives across a plant, an MCC groups them in standardized vertical sections fed from a common bus, making installation, maintenance, and expansion more efficient.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, logic, and outputs. In an MCC, the PLC (or a remote I/O node) commands motor starters, drives, and soft starters and reads their status, while the MCC provides the power switching, overcurrent protection, and isolation.

**Key Points**

- An MCC is organized as **sections** (vertical structures) containing **units** (buckets/compartments), tied together by a **horizontal bus**, **vertical bus**, and **wireway**.
- Each unit typically contains a disconnect (breaker or fused switch), a motor starter or drive, control power, and protective and pilot devices.
- Organization is governed by standards such as UL 845 and NEMA ICS 18 (North America), and IEC 61439-1/-2 (international); NEC/NFPA 70 and NFPA 79 apply to installation and machine wiring. Verify the current editions and the manufacturer's data.
- "Intelligent" MCCs integrate smart overload relays, drives, and industrial networks so the PLC can control and diagnose every unit over a fieldbus.
- Ratings, dimensions, and features vary by manufacturer and product line; confirm against catalog and drawing data.

### Physical Organization

#### Structure Hierarchy

| Level | Description |
| --- | --- |
| Lineup | A group of shipping splits joined into one continuous MCC |
| Shipping split | A set of sections transported together |
| Section | A vertical enclosure (commonly about 20 in wide, 90 in high in North America; dimensions vary) containing multiple units |
| Unit / bucket | A removable or fixed compartment housing one load's starter and protection |
| Space factor / "space unit" | A vertical-space measure (commonly 12 in "spaces") used to fit units into a section |

#### Section Anatomy

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="780" height="460" font-family="monospace" font-size="12">
<title>(svg_diagram) MCC Section Layout (Front View, Illustrative)</title>
<rect x="0" y="0" width="780" height="460" fill="#ffffff" stroke="#999999" />
<text x="390" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) MCC Section Layout (Front View, Illustrative)</text>
<rect x="40" y="40" width="300" height="20" fill="#fff3cd" stroke="#000000" />
<text x="190" y="55" text-anchor="middle">Top horizontal wireway</text>
<rect x="40" y="60" width="300" height="60" fill="#e8f0ff" stroke="#000000" />
<text x="60" y="85">Unit 1: Starter (FVNR)</text>
<text x="60" y="103">Breaker + contactor + overload</text>
<rect x="40" y="120" width="300" height="60" fill="#e8f0ff" stroke="#000000" />
<text x="60" y="145">Unit 2: Starter (FVNR)</text>
<text x="60" y="163">Breaker + contactor + overload</text>
<rect x="40" y="180" width="300" height="90" fill="#e6f4ea" stroke="#000000" />
<text x="60" y="210">Unit 3: Variable frequency drive</text>
<text x="60" y="228">Breaker + drive + line reactor (optional)</text>
<rect x="40" y="270" width="300" height="60" fill="#e6f4ea" stroke="#000000" />
<text x="60" y="295">Unit 4: Soft starter</text>
<text x="60" y="313">Breaker + soft starter + bypass</text>
<rect x="40" y="330" width="300" height="60" fill="#f3e8ff" stroke="#000000" />
<text x="60" y="355">Unit 5: Feeder / control power transformer</text>
<text x="60" y="373">Breaker + transformer + panelboard</text>
<rect x="40" y="390" width="300" height="20" fill="#fff3cd" stroke="#000000" />
<text x="190" y="405" text-anchor="middle">Bottom wireway</text>
<rect x="340" y="60" width="22" height="330" fill="#fde8e8" stroke="#000000" />
<text x="351" y="235" transform="rotate(-90 351 235)" text-anchor="middle">Vertical wireway</text>
<rect x="362" y="60" width="26" height="330" fill="#ffe0b2" stroke="#000000" />
<text x="375" y="235" transform="rotate(-90 375 235)" text-anchor="middle">Vertical bus</text>

<text x="420" y="80">Horizontal bus: feeds vertical</text>

<text x="420" y="98">bus in each section (top or middle)</text>

<text x="420" y="130">Units plug onto vertical bus</text>

<text x="420" y="148">via stabs (plug-in units)</text>

<text x="420" y="180">Vertical wireway: control and</text>

<text x="420" y="198">network cables between units</text>

<text x="420" y="240">Ground bus runs full lineup length</text>

<text x="420" y="285">Section height allocates space units;</text>

<text x="420" y="303">unit sizes vary by load and starter type</text>

</svg>

#### Bus System

| Element | Function |
| --- | --- |
| **Horizontal (main) bus** | Runs across the lineup, carrying the incoming supply to every section |
| **Vertical bus** | Runs inside each section, distributing power from the horizontal bus to plug-in units through stabs |
| **Ground bus** | Bonds all sections and units to protective earth (equipment grounding) |
| **Neutral bus** | Provided when 4-wire loads or lighting/panelboard feeders require it |
| **Bus material and bracing** | Copper or aluminum (often tin- or silver-plated); bus ampacity (for example 600 A to 3200 A or more) and short-circuit bracing are manufacturer-rated |

#### Wireways

- **Horizontal wireways** (top and bottom) carry control, power, and network cables between sections.
- **Vertical wireways** provide space for field control wiring and industrial network cabling to each unit, typically with a door for access.
- Segregate power, control, and communication cables within wireways to limit noise, following the manufacturer's guidance and applicable codes.

### Electrical Organization

#### Single-Line Concept

```mermaid
flowchart TD
    UTIL[Utility or upstream switchgear feeder] --> MAIN[Main breaker or main lugs]
    MAIN --> HBUS[Horizontal bus]
    HBUS --> VB1[Vertical bus, Section 1]
    HBUS --> VB2[Vertical bus, Section 2]
    HBUS --> VB3[Vertical bus, Section 3]
    VB1 --> U1[Unit: breaker, contactor, overload to Motor M1]
    VB1 --> U2[Unit: breaker, VFD to Motor M2]
    VB2 --> U3[Unit: breaker, soft starter to Motor M3]
    VB2 --> U4[Unit: feeder breaker to control power transformer]
    VB3 --> U5[Unit: breaker, contactor, overload to Motor M4]
    U4 --> CPT[Control power 120 V AC or 24 V DC supply]
    CPT --> PLC[PLC and remote I/O]
    PLC -. commands and status .-> U1
    PLC -. commands and status .-> U2
    PLC -. commands and status .-> U3
    PLC -. commands and status .-> U5
```

#### Incoming Supply Arrangements

| Arrangement | Description | Use |
| --- | --- | --- |
| Main lugs only (MLO) | Incoming cables land on the horizontal bus with no main device in the MCC | Upstream device provides protection |
| Main breaker / fused main | Protective device in the MCC's first section | Provides local disconnect and protection |
| Double-ended / tie arrangements | Two sources with a tie breaker and interlocking | Higher availability [Inference] usage depends on site design |
| Top vs bottom entry | Incoming conductors enter from above (cable tray, bus duct) or below (conduit) | Site-dependent |

#### Unit (Bucket) Types

| Unit Type | Contents | Typical Application |
| --- | --- | --- |
| **FVNR** (Full-Voltage Non-Reversing) starter | Disconnect, contactor, overload relay, control transformer | Pumps, fans, conveyors |
| **FVR** (Full-Voltage Reversing) starter | Two interlocked contactors | Reversible conveyors, hoists |
| **Two-speed starter** | Contactors for separate windings or consequent-pole | Fans, multi-speed drives |
| **Reduced-voltage starter (autotransformer, wye-delta)** | Additional contactors and transformer or delta configuration | Limiting inrush on large motors |
| **Soft starter** | Solid-state ramp control with optional bypass contactor | Smooth acceleration, reduced mechanical stress |
| **Variable frequency drive (VFD)** | Drive, input protection, optional line/load reactors, bypass | Speed control and energy savings |
| **Feeder unit** | Breaker or fused switch | Non-motor loads, panelboards, downstream distribution |
| **Control power transformer (CPT) / panelboard** | Transformer, secondary protection, distribution | Powering control circuits in the MCC |
| **PLC / I/O unit** | PLC racks or remote I/O with power supply | Local or supervisory control within the lineup |
| **Metering/monitoring unit** | Power meters, network gateways | Energy monitoring, diagnostics |

Units may be **plug-in (withdrawable)**, allowing removal without de-energizing the whole section (subject to the manufacturer's procedure and safety rules), or **fixed-mounted** for larger devices.

### Unit Circuit Composition

A standard combination starter unit contains:

1. **Disconnect/branch protection:** a motor-circuit protector (MCP, an instantaneous-trip breaker), a thermal-magnetic or electronic-trip breaker, or a fused disconnect switch, with a **door-interlocked operating handle**.
2. **Contactor:** switches motor power; rated for the motor's horsepower and duty (NEMA size or IEC AC-3/AC-4 category).
3. **Overload protection:** thermal, electronic, or smart overload relay for motor thermal protection.
4. **Control power source:** individual CPT in each unit (commonly 120 V AC control) or a shared 24 V DC/120 V AC bus from a central source.
5. **Pilot devices:** start/stop pushbuttons, HAND-OFF-AUTO selector, indicating lamps, test/reset.
6. **Terminal blocks:** field wiring connection points, either in the unit or in the vertical wireway (**NEMA Class I/II, Type B/C wiring** classes define what is factory-wired versus field-wired; verify definitions in NEMA ICS 18).
7. **Communication interface:** network-capable overload relay or drive interface for PLC connection.

**Motor branch-circuit protection sizing**

The maximum rating of the branch short-circuit and ground-fault protective device is typically determined from the motor full-load current (FLC) using code multipliers:

$$I_{device,max} = k \times I_{FLC}$$

where $k$ depends on the device type and the code (for example NEC Table 430.52 gives about 250% for an inverse-time breaker and 175% for a time-delay fuse, with allowances to go higher if the motor fails to start). Overload protection is set from the nameplate current, commonly at 115% to 125% of nameplate full-load current depending on service factor and temperature rise, per NEC 430.32. [Inference] Exact multipliers and allowances vary by device type and code edition; confirm in the current code and manufacturer data.

**Full-load current from motor power**

For a three-phase motor, approximate line current:

$$I = \frac{P_{out}}{\sqrt{3}\,V_{LL}\,\eta\,\cos\phi}$$

where $P_{out}$ is the output power in watts, $V_{LL}$ is line-to-line voltage, $\eta$ is efficiency, and $\cos\phi$ is power factor. For sizing under NEC, use the tabulated full-load currents (Tables 430.248/430.250) rather than nameplate values for branch-circuit conductors and protective devices.

### Control Architecture: Conventional vs Intelligent MCC

| Aspect | Conventional MCC | Intelligent MCC |
| --- | --- | --- |
| Control interface | Hardwired: each unit wired to terminal blocks and to PLC I/O | Networked: each unit connects via a fieldbus or industrial Ethernet |
| Devices | Standard overload relays, pilot devices | Smart overloads, networked drives, soft starters, power monitors |
| Wiring | Many multi-conductor cables to PLC I/O panels | A network trunk in the wireway with drop connections |
| Diagnostics | Limited (run/fault contacts) | Motor current, thermal state, fault history, energy data, predictive alerts |
| Commissioning | Point-to-point checking | Network configuration and device parameterization |
| Typical protocols | Discrete I/O | EtherNet/IP, PROFINET, Modbus TCP, DeviceNet, PROFIBUS, and others |
| Considerations | Simple, deterministic | Network design, IP addressing, cybersecurity, firmware management |

```mermaid
flowchart LR
    PLC[PLC] --> SW[Industrial Ethernet switch, redundant ring optional]
    SW --> IO1[MCC unit 1: smart overload]
    SW --> IO2[MCC unit 2: VFD]
    SW --> IO3[MCC unit 3: soft starter]
    SW --> PM[Power meter and gateway]
    PLC -. hardwired safety chain .-> SR[Safety relay]
    SR --> CONT[Contactors in MCC units]
    IDMZ[Supervisory and asset management] -.-> SW
```

### Control Circuit Schemes

**Typical hardwired starter (three-wire control)**

```plaintext
        L1 (control power, e.g., 120 V AC)
|
     [Stop PB, NC]
|
     +---+-----------------+
|                     |
 [Start PB, NO]       [M aux contact, NO] (seal-in)
|                     |
     +----------+----------+
|
         [Overload contact, NC]
|
           (Contactor coil M)
|
               N / L2
```

**PLC-controlled starter**

- The PLC output energizes the contactor coil, typically via an interposing relay or the unit's control circuit through a HAND-OFF-AUTO selector.
- The PLC reads the contactor auxiliary contact (run feedback) and overload trip status (fault feedback) as inputs.
- **Hardwired stop/emergency stop** circuits and safety functions are implemented in certified safety hardware, not solely through standard PLC logic.

### Safety and Protection Features

| Feature | Purpose |
| --- | --- |
| Door-interlocked disconnect | Prevents opening the unit door with the disconnect ON (with a defeat feature for qualified personnel) |
| Lockable operating handle | Supports lockout/tagout (LOTO) at the unit |
| Short-circuit current rating (SCCR) and bus bracing | The lineup must withstand the available fault current at the installation point (for example 42 kA, 65 kA, 100 kA options; manufacturer-rated) |
| Arc-resistant construction (optional) | Directs arc energy away from personnel; per IEEE C37.20.7-style testing concepts and manufacturer options [Inference] applicability depends on the product line |
| Shutters/barriers on vertical bus | Prevent contact with live bus when a unit is removed |
| Ground fault protection | Ground-fault relays or breakers per site design |
| Arc flash labeling and studies | NFPA 70E and NEC 110.16 require field marking; analysis by qualified personnel |
| Remote racking / remote operation options | Reduces exposure during operation [Inference] availability depends on the manufacturer |
| Insulated/isolated bus options | Reduces the chance of bus faults and arc propagation |
| Stored-energy awareness | VFDs and capacitors retain voltage after disconnection; observe discharge wait times and verify absence of voltage |

**NEMA wiring classes and types (ICS 18, conceptual summary)**

| Designation | Meaning |
| --- | --- |
| Class I | Sections/units delivered without interwiring between units; the manufacturer supplies only the unit's own components |
| Class II | Factory-wired to interconnect units and includes diagrams (interwiring and terminal blocks as specified) |
| Type A / B / C | Levels of terminal block provision for field-wired connections: A (no terminal blocks provided in the unit), B (terminals mounted in the unit, with B-D, B-T variants for load terminals), C (terminals aligned in the vertical wireway for master connection) |

[Inference] Exact designations and options should be confirmed in the current NEMA ICS 18 text and the manufacturer's literature.

### Layout and Design Considerations

**Grouping strategy**

- Group units by **process area, motor type, or voltage class** to simplify cable routing and maintenance.
- Place **VFDs** in dedicated sections or units with appropriate ventilation; VFDs produce heat, harmonics, and noise, so consider separation from sensitive control units.
- Locate **feeder and control power transformer units** near the top or an easily accessible section, with the main and tie devices at the start of the lineup.
- Reserve **spare units and spare space** (commonly 10% to 25%) plus spare bus capacity for growth.
- Keep the **bus ampacity** adequate for the sum of connected loads after applying diversity where the code permits.

**Thermal and environmental**

- Total heat dissipation of units and buses determines the required room ventilation or air conditioning; drives and soft starters contribute significant losses.
- Choose the enclosure type for the environment: NEMA 1 (indoor general), NEMA 1A (gasketed), NEMA 12 (dust and drip), NEMA 3R (outdoor walk-in with weather protection), NEMA 4/4X (washdown, corrosive), or IEC IP ratings for IEC assemblies.
- Provide clearance and working space in front of and behind the lineup per NEC 110.26 (depth by voltage and conditions), and consider clear egress and lighting.
- Locate the MCC in an **electrical room** where practical, away from process spray, corrosive vapors, and vibration.

**Cabling and entry**

- Allow for top-entry or bottom-entry conduits, cable tray, or bus duct, and plan trench or floor-opening layout.
- Separate power, control, and network cabling in wireways; use shielded, VFD-rated cable on motor leads, and follow EMC practices.
- Provide adequate **bending space** for large conductors and lug capacity for the incoming cables.

**Selection and coordination**

- Coordinate upstream breaker, MCC main, unit breaker, and overload characteristics so faults clear at the device nearest the fault (selective coordination).
- Consider **Type 2 coordination** (IEC 60947-4-1) for starters, so a short circuit causes no damage beyond light contact welding that can be easily separated, where continuity is important. [Inference] Achievable coordination depends on the tested combination from the manufacturer.
- Verify **SCCR** of each unit and of the whole lineup against the available fault current calculated from the source.

### Documentation and Labeling

- **Lineup elevation drawings:** unit positions, sizes, and identification.
- **Single-line diagram:** source, bus, and unit feeders with ratings.
- **Unit schematics and wiring diagrams:** power and control circuits, terminal numbers, and PLC I/O mapping.
- **Bill of materials, nameplates, and unit tags:** motor tag, load description, breaker/fuse ratings, overload setting.
- **Network drawings and addressing tables** for intelligent MCCs.
- **Arc flash labels and short-circuit ratings** on the lineup.
- **As-built records** kept current after modifications; label spares.

### Installation, Commissioning, and Maintenance

**Commissioning checklist (illustrative)**

1. Inspect shipping damage, verify nameplate and drawings match the order.
2. Check bus joint torque, ground continuity, and mechanical alignment of shipping splits.
3. Verify incoming conductors, terminations, and phase rotation.
4. Perform insulation resistance testing on the bus and conductors (following the manufacturer's test voltage guidance).
5. Verify overload settings and protective device settings against motor nameplates and the coordination study.
6. Test interlocks, control circuits, and the emergency stop chain with the motors disconnected (or uncoupled) first.
7. Bump-test motor rotation before coupling to the load.
8. Verify network communications and PLC feedback signals (run, fault, remote/local) and HMI indications.
9. Record baseline current, temperature (thermography under load), and network diagnostics.

**Maintenance practices**

- Periodic **infrared thermography** of bus joints, lugs, and connections under load.
- Periodic tightening and inspection of connections per the manufacturer's schedule (torque values are product-specific).
- Cleaning and inspection of stabs, shutters, and unit engagement hardware; replace worn parts.
- Exercise and test breakers and overload devices per the maintenance program.
- Firmware and configuration management for smart devices, with backups of parameters.
- Follow **lockout/tagout** and **NFPA 70E** practices; establish an electrically safe work condition before opening units or removing buckets.

**Example**

*Requirement:* A water treatment plant needs an MCC for four 30 hp, 480 V pumps (two duty/standby pairs), a 75 hp blower with a VFD, a 15 kVA panelboard feed, and spare capacity, controlled from a PLC over EtherNet/IP.

*Organization:*

- Section 1: Main breaker, incoming lugs or bus duct entry, power meter unit.
- Section 2: Four FVNR starter units with smart overload relays for the pumps (paired duty/standby).
- Section 3: VFD unit with input breaker, line reactor, and bypass option for the blower.
- Section 4: Feeder unit to the 15 kVA transformer and panelboard; control power transformer unit.
- Section 5: Spare units and a PLC remote I/O rack.
- Vertical wireway carries the EtherNet/IP trunk; a managed switch in the lineup connects all smart devices to the plant PLC.

**Output**

- The PLC starts and stops pumps and the blower drive and reads current, run, fault, and energy data for every unit through the network.
- Hardwired E-stop and interlock circuits remove control power to contactors independent of the PLC.
- Spare units allow future load additions without new sections.

### Common Mistakes

- Undersizing bus ampacity or ignoring SCCR versus the available fault current.
- Omitting spare units, space, and bus capacity for expansion.
- Mixing VFDs and sensitive control units without considering heat and electrical noise.
- Improper overload settings (using tabulated instead of nameplate current, or leaving factory defaults).
- Running unshielded cables or network cables adjacent to VFD motor cables in the same wireway section.
- Failing to verify coordination between upstream and unit protective devices.
- Relying on the PLC alone for emergency stop or safety functions.
- Not updating drawings, labels, and arc flash information after changes.
- Neglecting thermography and connection maintenance, leading to hot joints.
- Removing or inserting plug-in units while energized without following the manufacturer's procedure and safe-work practices.
- Poor network design for intelligent MCCs: duplicate IP addresses, no redundancy where required, and no cybersecurity segmentation.
- Ignoring room ventilation, working clearances, and egress requirements.

**Conclusion**

A motor control center organizes motor starters, drives, feeders, and control power into standardized modular sections fed by horizontal and vertical buses with a common ground, separated by wireways for control and network cabling. Each unit combines a lockable disconnect, branch protection, a contactor or drive, overload protection, and control interfaces, and can be conventional (hardwired) or intelligent (networked for PLC control and diagnostics). Sound design groups loads logically, coordinates protection and short-circuit ratings, manages heat and cabling, reserves growth capacity, and provides safety features such as door interlocks, lockout provisions, and arc-flash mitigation. Requirements differ by jurisdiction, standard edition, and manufacturer, so verify all ratings and procedures against current codes, the manufacturer's documentation, and applicable site safety rules.

**Related Topics**

- Motor starter types: DOL, wye-delta, autotransformer, and soft starters
- Variable frequency drive selection, harmonics, and EMC practice
- Motor branch-circuit protection and overload relay setting per NEC Article 430
- Short-circuit current calculations, SCCR, and protective device coordination
- Arc flash risk assessment and mitigation in MCCs
- Intelligent motor control and industrial network integration (EtherNet/IP, PROFINET)
- Lockout/tagout and safe work practices for MCC maintenance
- Infrared thermography and predictive maintenance of electrical equipment
- Emergency stop circuits, safety relays, and safe torque off in motor control
- MCC specification and procurement (NEMA ICS 18, UL 845, IEC 61439)